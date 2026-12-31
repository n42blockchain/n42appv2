#if canImport(SuggestedActions)
import SuggestedActions
import SwiftUI
#endif
import AuthenticationServices
import EventKit
import EventKitUI
import Flutter
import ActivityKit
import CoreImage
import UIKit
import WebRTC
import flutter_webrtc

/// Geometry belongs to the Flutter scene, never UIScreen.main. The observer
/// view participates in UIKit layout invalidation when reserved regions change.
@objc(N42FlutterViewController)
class N42FlutterViewController: FlutterViewController {
  private var viewportChannel: FlutterMethodChannel?
  private var geometryView: N42GeometryView?

  override func viewDidLoad() {
    super.viewDidLoad()
    let channel = FlutterMethodChannel(name: "ai.n42.www/viewport", binaryMessenger: binaryMessenger)
    viewportChannel = channel
    let observer = N42GeometryView(frame: view.bounds)
    observer.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    observer.isUserInteractionEnabled = false
    observer.isOpaque = false
    observer.accessibilityElementsHidden = true
    observer.onChange = { [weak channel] geometry in
      channel?.invokeMethod("regionsChanged", arguments: geometry)
    }
    view.addSubview(observer)
    geometryView = observer
    channel.setMethodCallHandler { [weak observer] call, result in
      if call.method == "getRegions" {
        result(observer?.geometry() ?? ["width": 0, "height": 0, "regions": []])
      } else {
        result(FlutterMethodNotImplemented)
      }
    }
  }
}

private final class N42GeometryView: UIView {
  var onChange: (([String: Any]) -> Void)?
  private var lastGeometry: NSDictionary?

  func geometry() -> [String: Any] {
    var regions: [[String: Any]] = []
    // ReservedRegion only exists in the iOS 27.1 SDK; `#available` is a
    // runtime check, so older toolchains (Xcode 26 / Swift 6.3) need a
    // compile-time guard and simply report no reserved regions.
    #if compiler(>=6.4)
    if #available(iOS 27.1, *) {
      for (kind, name) in [(UIView.ReservedRegion.Kind.division, "division"), (.occlusion, "occlusion")] {
        for region in reservedRegions(kind: kind) where region.isActive {
          let frame = region.frame
          regions.append(["kind": name, "x": frame.minX, "y": frame.minY,
                          "width": frame.width, "height": frame.height])
        }
      }
    }
    #endif
    return ["width": bounds.width, "height": bounds.height, "regions": regions]
  }

  override func layoutSubviews() {
    super.layoutSubviews()
    publishGeometry()
  }

  override func safeAreaInsetsDidChange() {
    super.safeAreaInsetsDidChange()
    setNeedsLayout()
  }

  override func didMoveToWindow() {
    super.didMoveToWindow()
    setNeedsLayout()
  }

  private func publishGeometry() {
    let value = geometry()
    let dictionary = value as NSDictionary
    guard lastGeometry?.isEqual(dictionary) != true else { return }
    lastGeometry = dictionary
    onChange?(value)
  }
}

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var calendarHandler: N42CalendarHandler?
  private var mlsHandler: N42MlsHandler?
  private var screenProtectionHandler: ScreenProtectionHandler?
  private var videoBeautyHandler: N42VideoBeautyHandler?

  private func normalizeConfigValue(_ value: Any?) -> String? {
    guard let stringValue = value as? String else { return nil }
    let trimmed = stringValue.trimmingCharacters(in: .whitespacesAndNewlines)
    if trimmed.isEmpty || trimmed == "null" { return nil }
    if trimmed.hasPrefix("$(") && trimmed.hasSuffix(")") { return nil }
    return trimmed
  }

  private func googleServiceValue(_ key: String) -> String? {
    guard
      let path = Bundle.main.path(forResource: "GoogleService-Info", ofType: "plist"),
      let data = NSDictionary(contentsOfFile: path)
    else {
      return nil
    }
    return normalizeConfigValue(data[key])
  }

  private func socialAuthConfig() -> [String: Any?] {
    let info = Bundle.main.infoDictionary ?? [:]
    let facebookAppId = normalizeConfigValue(info["FacebookAppID"])
    let schemes = (info["CFBundleURLTypes"] as? [[String: Any]])?
      .flatMap { $0["CFBundleURLSchemes"] as? [String] ?? [] } ?? []
    let facebookConfigured = facebookAppId.map { schemes.contains("fb\($0)") } ?? false
    return [
      "facebookAppId": facebookConfigured && normalizeConfigValue(info["FacebookClientToken"]) != nil
        ? facebookAppId : nil,
      "googleClientId": normalizeConfigValue(info["N42ChatGoogleClientID"]) ?? googleServiceValue("CLIENT_ID"),
      "googleServerClientId": normalizeConfigValue(info["N42ChatGoogleServerClientID"]),
      "googleCallbackScheme": (info["CFBundleURLTypes"] as? [[String: Any]])?
        .flatMap { $0["CFBundleURLSchemes"] as? [String] ?? [] }
        .first { $0.hasPrefix("com.googleusercontent.apps.") },
      "twitterApiKey": normalizeConfigValue(info["N42ChatTwitterApiKey"]),
      "twitterApiSecret": normalizeConfigValue(info["N42ChatTwitterApiSecret"]),
      "twitterRedirectUri": normalizeConfigValue(info["N42ChatTwitterRedirectUri"]) ?? "n42://auth/twitter",
      "weChatAppId": normalizeConfigValue(info["N42ChatWeChatAppID"]),
      "weChatUniversalLink": normalizeConfigValue(info["N42ChatWeChatUniversalLink"]),
    ]
  }

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    if #available(iOS 10.0, *) {
      UNUserNotificationCenter.current().delegate = self
    }
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    let registry = engineBridge.pluginRegistry
    GeneratedPluginRegistrant.register(with: registry)
    if let registrar = registry.registrar(forPlugin: "N42AppleSignInButton") {
      registrar.register(N42AppleSignInButtonFactory(messenger: registrar.messenger()),
        withId: "n42.wallet/apple_sign_in_button")
    }
    let actionsChannel = FlutterMethodChannel(name: "n42.chat/suggested_actions",
      binaryMessenger: engineBridge.applicationRegistrar.messenger())
    actionsChannel.setMethodCallHandler { call, result in
      guard call.method == "isAvailable" else { result(FlutterMethodNotImplemented); return }
      #if canImport(SuggestedActions)
      if #available(iOS 27.0, *) { result(true) } else { result(false) }
      #else
      result(false)
      #endif
    }
    #if canImport(SuggestedActions)
    if #available(iOS 27.0, *), let registrar = registry.registrar(forPlugin: "N42SuggestedActions") {
      registrar.register(N42SuggestedActionsFactory(), withId: "n42.chat/suggested_actions_view")
    }
    #endif


    if let registrar = registry.registrar(forPlugin: "TrustdartPlugin") {
      TrustdartPlugin.register(with: registrar)
    }
    if let registrar = registry.registrar(forPlugin: "WalletCorePlugin") {
      WalletCorePlugin.register(with: registrar)
    }
    if #available(iOS 16.0, *),
       let registrar = registry.registrar(forPlugin: "PasskeyHandler") {
      PasskeyHandler.register(with: registrar)
    }

    let messenger = engineBridge.applicationRegistrar.messenger()
    // Update guidance only. Receipt environment never grants account rights.
    FlutterMethodChannel(name: "ai.n42.www/updates", binaryMessenger: messenger)
      .setMethodCallHandler { call, result in
        guard call.method == "status" else {
          result(FlutterMethodNotImplemented)
          return
        }
        let beta = Bundle.main.appStoreReceiptURL?.lastPathComponent == "sandboxReceipt"
        result(["channel": beta ? "testFlight" : "appStore"])
      }

    let appConfigChannel = FlutterMethodChannel(
      name: "ai.n42.www/app_config",
      binaryMessenger: messenger
    )
    appConfigChannel.setMethodCallHandler { [weak self] call, result in
      guard let self else {
        result(FlutterError(code: "unavailable", message: "AppDelegate released", details: nil))
        return
      }
      if call.method == "getSocialAuthConfig" {
        result(self.socialAuthConfig())
      } else {
        result(FlutterMethodNotImplemented)
      }
    }

    let systemIntegrationChannel = FlutterMethodChannel(
      name: "n42.chat/system_integration",
      binaryMessenger: messenger
    )
    systemIntegrationChannel.setMethodCallHandler { [weak self] call, result in
      guard let self else {
        result(FlutterError(code: "unavailable", message: "AppDelegate released", details: nil))
        return
      }
      self.handleSystemIntegration(call, result: result)
    }

    calendarHandler = N42CalendarHandler(messenger: messenger)
    mlsHandler = N42MlsHandler(binaryMessenger: messenger)

    // iOS 截屏 / 录屏防护（对应 Android FLAG_SECURE）：注册
    // ai.n42.www/window_flags 通道的原生处理器。强引用持有，防止被回收。
    screenProtectionHandler = ScreenProtectionHandler(binaryMessenger: messenger)
    // Applies beauty/filter settings before WebRTC publishes camera frames.
    // The local preview and remote viewers therefore observe the same output.
    videoBeautyHandler = N42VideoBeautyHandler(binaryMessenger: messenger)
  }

  /// 处理 n42_chat 系统集成通道：仅接管 iOS Live Activity 相关方法。
  private func handleSystemIntegration(
    _ call: FlutterMethodCall,
    result: @escaping FlutterResult
  ) {
    let args = call.arguments as? [String: Any] ?? [:]
    switch call.method {
    case "isSupported":
      let capability = args["capability"] as? String
      guard capability == "liveActivity" else {
        // 其余能力交给 Dart 兜底
        result(FlutterMethodNotImplemented)
        return
      }
      if #available(iOS 16.1, *) {
        result(ActivityAuthorizationInfo().areActivitiesEnabled)
      } else {
        result(false)
      }

    case "updateLiveActivity":
      guard #available(iOS 16.1, *) else {
        result(false)
        return
      }
      let title = (args["title"] as? String) ?? "N42"
      let body = (args["body"] as? String) ?? ""
      let state = N42ChatCallAttributes.ContentState(body: body)
      // 仅当现有活动仍处于 active 才更新；若系统已消解则落到 else 重新发起，
      // 避免对已结束的活动 update 空转而看不到任何活动。
      if let activity = chatCallActivity, activity.activityState == .active {
        Task { await activity.update(using: state) }
        result(true)
      } else {
        do {
          chatCallActivity = try Activity.request(
            attributes: N42ChatCallAttributes(title: title),
            contentState: state
          )
          result(true)
        } catch {
          result(FlutterError(
            code: "LiveActivityError",
            message: "Failed to start chat call Live Activity: \(error)",
            details: nil
          ))
        }
      }

    case "endLiveActivity":
      guard #available(iOS 16.1, *) else {
        result(true)
        return
      }
      let activity = chatCallActivity
      chatCallActivity = nil
      if let activity = activity {
        let finalState = N42ChatCallAttributes.ContentState(body: "")
        Task { await activity.end(using: finalState, dismissalPolicy: .immediate) }
      }
      result(true)

    default:
      // showConversationBubble / setDynamicShortcuts / setTrayBadge /
      // flashWindow 等交给 Dart 侧插件兜底
      result(FlutterMethodNotImplemented)
    }
  }
}

/// Owns the n42.chat/virtual_background method channel on iOS and attaches a
/// Core Image processor to flutter_webrtc's local camera track. Background
/// replacement remains a separate capability; this handler intentionally
/// implements only the beauty/filter settings it can apply to the real stream.
private final class N42VideoBeautyHandler {
  private let channel: FlutterMethodChannel
  private let processor = N42VideoBeautyProcessor()
  private weak var attachedTrack: LocalVideoTrack?
  private var attachedTrackId: String?

  init(binaryMessenger: FlutterBinaryMessenger) {
    channel = FlutterMethodChannel(
      name: "n42.chat/virtual_background",
      binaryMessenger: binaryMessenger
    )
    channel.setMethodCallHandler { [weak self] call, result in
      self?.handle(call, result: result)
    }
  }

  private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "setBackgroundConfig":
      guard let args = call.arguments as? [String: Any] else {
        result(false)
        return
      }
      processor.update(args)
      let enabled = args["enabled"] as? Bool ?? false
      guard enabled else {
        detach()
        result(true)
        return
      }
      guard let trackId = args["trackId"] as? String, !trackId.isEmpty else {
        result(false)
        return
      }
      result(attach(to: trackId))

    case "clearBackground":
      processor.reset()
      detach()
      result(true)

    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func attach(to trackId: String) -> Bool {
    if attachedTrackId == trackId, attachedTrack != nil { return true }
    detach()
    guard
      let plugin = FlutterWebRTCPlugin.sharedSingleton(),
      let track = plugin.localTracks?[trackId] as? LocalVideoTrack
    else {
      return false
    }
    track.addProcessing(processor)
    attachedTrack = track
    attachedTrackId = trackId
    return true
  }

  private func detach() {
    attachedTrack?.removeProcessing(processor)
    attachedTrack = nil
    attachedTrackId = nil
  }
}

private final class N42VideoBeautyProcessor: NSObject, ExternalVideoProcessingDelegate {
  private let context = CIContext(options: [.cacheIntermediates: true])
  private var smooth: Double = 0
  private var brightness: Double = 0
  private var rosy: Double = 0
  private var filterName = "none"
  private var filterStrength: Double = 0
  private var pool: CVPixelBufferPool?
  private var poolSize = CGSize.zero

  func update(_ args: [String: Any]) {
    smooth = Self.unit(args["beauty"])
    brightness = Self.unit(args["brightness"])
    rosy = Self.unit(args["rosy"])
    filterName = args["filter"] as? String ?? "none"
    filterStrength = Self.unit(args["filterStrength"])
  }

  func reset() {
    smooth = 0
    brightness = 0
    rosy = 0
    filterName = "none"
    filterStrength = 0
  }

  @objc func onFrame(_ frame: RTCVideoFrame) -> RTCVideoFrame {
    guard smooth > 0 || brightness > 0 || rosy > 0 ||
      (filterName != "none" && filterStrength > 0),
      let rtcBuffer = frame.buffer as? RTCCVPixelBuffer
    else {
      return frame
    }

    let sourceBuffer = rtcBuffer.pixelBuffer
    let width = CVPixelBufferGetWidth(sourceBuffer)
    let height = CVPixelBufferGetHeight(sourceBuffer)
    let source = CIImage(cvPixelBuffer: sourceBuffer)
    var output = source

    if smooth > 0, let noise = CIFilter(name: "CINoiseReduction") {
      noise.setValue(output, forKey: kCIInputImageKey)
      noise.setValue(0.01 + smooth * 0.055, forKey: "inputNoiseLevel")
      noise.setValue(0.45 - smooth * 0.15, forKey: "inputSharpness")
      if let image = noise.outputImage {
        output = blend(source: output, effect: image, amount: smooth * 0.7)
      }
    }

    if brightness > 0, let controls = CIFilter(name: "CIColorControls") {
      controls.setValue(output, forKey: kCIInputImageKey)
      controls.setValue(brightness * 0.16, forKey: kCIInputBrightnessKey)
      controls.setValue(1.0 + brightness * 0.025, forKey: kCIInputSaturationKey)
      output = controls.outputImage ?? output
    }

    if rosy > 0, let matrix = CIFilter(name: "CIColorMatrix") {
      matrix.setValue(output, forKey: kCIInputImageKey)
      matrix.setValue(CIVector(x: 1, y: 0, z: 0, w: 0), forKey: "inputRVector")
      matrix.setValue(CIVector(x: 0, y: 1, z: 0, w: 0), forKey: "inputGVector")
      matrix.setValue(CIVector(x: 0, y: 0, z: 1, w: 0), forKey: "inputBVector")
      matrix.setValue(
        CIVector(x: rosy * 0.07, y: rosy * 0.012, z: -rosy * 0.018, w: 0),
        forKey: "inputBiasVector"
      )
      output = matrix.outputImage ?? output
    }

    output = applyFilter(to: output)
    guard let destination = makePixelBuffer(width: width, height: height) else {
      return frame
    }
    context.render(output, to: destination, bounds: source.extent, colorSpace: CGColorSpaceCreateDeviceRGB())
    let processed = RTCCVPixelBuffer(pixelBuffer: destination)
    return RTCVideoFrame(
      buffer: processed,
      rotation: frame.rotation,
      timeStampNs: frame.timeStampNs
    )
  }

  private func applyFilter(to source: CIImage) -> CIImage {
    guard filterStrength > 0, filterName != "none" else { return source }
    let effect: CIImage?
    switch filterName {
    case "natural":
      effect = colorControls(source, saturation: 1.06, contrast: 1.025, brightness: 0.012)
    case "warm":
      effect = colorBias(source, red: 0.055, green: 0.012, blue: -0.055)
    case "cool":
      effect = colorBias(source, red: -0.045, green: 0.008, blue: 0.06)
    case "vivid":
      effect = colorControls(source, saturation: 1.38, contrast: 1.08, brightness: 0)
    case "mono":
      let mono = CIFilter(name: "CIPhotoEffectMono")
      mono?.setValue(source, forKey: kCIInputImageKey)
      effect = mono?.outputImage
    default:
      effect = nil
    }
    guard let effect else { return source }
    return blend(source: source, effect: effect, amount: filterStrength)
  }

  private func colorControls(
    _ image: CIImage,
    saturation: Double,
    contrast: Double,
    brightness: Double
  ) -> CIImage? {
    let controls = CIFilter(name: "CIColorControls")
    controls?.setValue(image, forKey: kCIInputImageKey)
    controls?.setValue(saturation, forKey: kCIInputSaturationKey)
    controls?.setValue(contrast, forKey: kCIInputContrastKey)
    controls?.setValue(brightness, forKey: kCIInputBrightnessKey)
    return controls?.outputImage
  }

  private func colorBias(_ image: CIImage, red: Double, green: Double, blue: Double) -> CIImage? {
    let matrix = CIFilter(name: "CIColorMatrix")
    matrix?.setValue(image, forKey: kCIInputImageKey)
    matrix?.setValue(CIVector(x: red, y: green, z: blue, w: 0), forKey: "inputBiasVector")
    return matrix?.outputImage
  }

  private func blend(source: CIImage, effect: CIImage, amount: Double) -> CIImage {
    let transition = CIFilter(name: "CIDissolveTransition")
    transition?.setValue(source, forKey: kCIInputImageKey)
    transition?.setValue(effect, forKey: kCIInputTargetImageKey)
    transition?.setValue(amount, forKey: kCIInputTimeKey)
    return transition?.outputImage ?? effect
  }

  private func makePixelBuffer(width: Int, height: Int) -> CVPixelBuffer? {
    let size = CGSize(width: width, height: height)
    if pool == nil || poolSize != size {
      let attributes: [String: Any] = [
        kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA,
        kCVPixelBufferWidthKey as String: width,
        kCVPixelBufferHeightKey as String: height,
        kCVPixelBufferIOSurfacePropertiesKey as String: [:],
      ]
      var newPool: CVPixelBufferPool?
      CVPixelBufferPoolCreate(nil, nil, attributes as CFDictionary, &newPool)
      pool = newPool
      poolSize = size
    }
    var buffer: CVPixelBuffer?
    guard let pool, CVPixelBufferPoolCreatePixelBuffer(nil, pool, &buffer) == kCVReturnSuccess else {
      return nil
    }
    return buffer
  }

  private static func unit(_ value: Any?) -> Double {
    min(1, max(0, (value as? NSNumber)?.doubleValue ?? 0))
  }
}


/// Presents the system event editor; the user chooses whether to save.
private final class N42CalendarHandler: NSObject, EKEventEditViewDelegate, UIAdaptivePresentationControllerDelegate {
  private let store = EKEventStore()
  private var pending: FlutterResult?
  init(messenger: FlutterBinaryMessenger) {
    super.init()
    FlutterMethodChannel(name: "n42.chat/calendar", binaryMessenger: messenger)
      .setMethodCallHandler { [weak self] call, result in
        guard call.method == "addEvent", let self else {
          result(FlutterMethodNotImplemented); return
        }
        guard self.pending == nil, let args = call.arguments as? [String: Any],
              let title = args["title"] as? String,
              let start = args["starts_at"] as? NSNumber else {
          result(FlutterError(code: "invalid_event", message: "Calendar editor unavailable", details: nil)); return
        }
        self.pending = result
        let present = { [weak self] in
          guard let self else { return }
          DispatchQueue.main.async {
            guard let scene = UIApplication.shared.connectedScenes.compactMap({ $0 as? UIWindowScene })
                    .first(where: { $0.activationState == .foregroundActive }),
                  var presenter = scene.windows.first(where: { $0.isKeyWindow })?.rootViewController else {
              self.finish(false); return
            }
            while let top = presenter.presentedViewController { presenter = top }
            let event = EKEvent(eventStore: self.store)
            event.title = title
            event.startDate = Date(timeIntervalSince1970: start.doubleValue / 1000)
            let end = (args["ends_at"] as? NSNumber)?.doubleValue ?? (start.doubleValue + 3600000)
            event.endDate = Date(timeIntervalSince1970: max(end, start.doubleValue) / 1000)
            event.location = args["location"] as? String
            event.notes = args["description"] as? String
            let editor = EKEventEditViewController()
            editor.eventStore = self.store
            editor.event = event
            editor.editViewDelegate = self
            // Swiping the editor closed does not necessarily call its edit delegate.
            // Complete the Flutter request so the next event can open normally.
            editor.presentationController?.delegate = self
            presenter.present(editor, animated: true)
          }
        }
        if #available(iOS 17.0, *) {
          present()
        } else {
          self.store.requestAccess(to: .event) { [weak self] granted, _ in
            if granted { present() } else { DispatchQueue.main.async { self?.finish(false) } }
          }
        }
      }
  }
  func presentationControllerDidDismiss(_ presentationController: UIPresentationController) {
    finish(false)
  }
  private func finish(_ saved: Bool) { let result = pending; pending = nil; result?(saved) }
  func eventEditViewController(_ controller: EKEventEditViewController, didCompleteWith action: EKEventEditViewAction) {
    controller.dismiss(animated: true) { self.finish(action == .saved) }
  }
}


#if canImport(SuggestedActions)
@available(iOS 27.0, *)
@MainActor
private final class N42SuggestedActionsFactory: NSObject, @preconcurrency FlutterPlatformViewFactory {
  func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol { FlutterStandardMessageCodec.sharedInstance() }
  func create(withFrame frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?) -> FlutterPlatformView {
    N42SuggestedActionsPlatformView(frame: frame, arguments: args)
  }
}

@available(iOS 27.0, *)
@MainActor
private final class N42SuggestedActionsPlatformView: NSObject, @preconcurrency FlutterPlatformView {
  private let container: N42SuggestedActionsContainer
  private var controller: UIHostingController<AnyView>?
  init(frame: CGRect, arguments: Any?) {
    container = N42SuggestedActionsContainer(frame: frame)
    super.init()
    guard let args = arguments as? [String: Any], let body = args["body"] as? String,
          !body.isEmpty, body.count <= 4096, let id = args["id"] as? String,
          let timestamp = args["timestamp"] as? NSNumber else { return }
    let senderIsUser = args["senderIsUser"] as? Bool ?? false
    let message = SuggestedActionsMessage(id: id,
      date: Date(timeIntervalSince1970: timestamp.doubleValue / 1000), subject: nil,
      body: AttributedString(body),
      sender: .init(name: senderIsUser ? "You" : "Sender", handle: "sender", isUser: senderIsUser),
      recipients: [.init(name: senderIsUser ? "Recipient" : "You", handle: "recipient", isUser: !senderIsUser)])
    // Only the explicitly confirmed message; no history, address book or wallet bridge.
    let host = UIHostingController(rootView: AnyView(SuggestedActionsView(message: message)))
    controller = host
    container.host = host
    host.view.backgroundColor = .clear
    host.view.translatesAutoresizingMaskIntoConstraints = false
    container.addSubview(host.view)
    NSLayoutConstraint.activate([
      host.view.leadingAnchor.constraint(equalTo: container.leadingAnchor),
      host.view.trailingAnchor.constraint(equalTo: container.trailingAnchor),
      host.view.topAnchor.constraint(equalTo: container.topAnchor),
      host.view.bottomAnchor.constraint(equalTo: container.bottomAnchor)
    ])
  }
  func view() -> UIView { container }
}

@available(iOS 27.0, *)
@MainActor
private final class N42SuggestedActionsContainer: UIView {
  weak var host: UIViewController?
  override func didMoveToWindow() {
    super.didMoveToWindow()
    guard let host else { return }
    if window == nil {
      host.willMove(toParent: nil)
      host.removeFromParent()
      return
    }
    guard host.parent == nil else { return }
    var responder: UIResponder? = superview
    while let current = responder {
      if let parent = current as? UIViewController {
        parent.addChild(host)
        host.didMove(toParent: parent)
        break
      }
      responder = current.next
    }
  }
}
#endif


@MainActor
private final class N42AppleSignInButtonFactory: NSObject, @preconcurrency FlutterPlatformViewFactory {
  private let messenger: FlutterBinaryMessenger
  init(messenger: FlutterBinaryMessenger) { self.messenger = messenger; super.init() }
  func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol { FlutterStandardMessageCodec.sharedInstance() }
  func create(withFrame frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?) -> FlutterPlatformView {
    N42AppleSignInButtonView(frame: frame, id: viewId, arguments: args, messenger: messenger)
  }
}

@MainActor
private final class N42AppleSignInButtonView: NSObject, @preconcurrency FlutterPlatformView {
  private let button: ASAuthorizationAppleIDButton
  private let channel: FlutterMethodChannel
  init(frame: CGRect, id: Int64, arguments: Any?, messenger: FlutterBinaryMessenger) {
    let args = arguments as? [String: Any] ?? [:]
    button = ASAuthorizationAppleIDButton(authorizationButtonType: .continue,
      authorizationButtonStyle: (args["dark"] as? Bool ?? false) ? .white : .black)
    button.frame = frame
    button.cornerRadius = 8
    button.isEnabled = args["enabled"] as? Bool ?? true
    channel = FlutterMethodChannel(name: "n42.wallet/apple_sign_in_button/\(id)", binaryMessenger: messenger)
    super.init()
    button.addTarget(self, action: #selector(pressed), for: .touchUpInside)
    channel.setMethodCallHandler { [weak self] call, result in
      guard call.method == "setEnabled", let enabled = call.arguments as? Bool else {
        result(FlutterMethodNotImplemented); return
      }
      self?.button.isEnabled = enabled
      result(nil)
    }
  }
  @objc private func pressed() {
    guard button.isEnabled else { return }
    channel.invokeMethod("pressed", arguments: nil)
  }
  func view() -> UIView { button }
  deinit { channel.setMethodCallHandler(nil) }
}
