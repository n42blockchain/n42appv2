// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/core/config/proxy_config.dart';
import 'package:n42_wallet/core/constants/language_constants.dart';
import 'package:n42_wallet/core/platform/chat_social_auth_config.dart';
import 'package:n42_wallet/core/platform/chat_mini_app_security_config.dart';
import 'package:n42_wallet/core/platform/social_auth_native_config.dart';
import 'package:n42_wallet/core/platform/native_apple_sign_in_button.dart';
import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/core/platform/deep_link_service.dart';
import 'package:n42_wallet/core/routing/chat_sso_utils.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/features/live/presentation/pages/live_app.dart';
import 'package:n42_wallet/features/utils/app_push_utils.dart';
import 'package:n42_wallet/features/utils/chat_logout_compat.dart';
import 'package:n42_wallet/features/wallet/n42_api_hub_bridge.dart';
import 'package:n42_wallet/features/wallet/n42_wallet_bridge.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/wallet/provider/legacy_wallet_adapter.dart';
import 'package:n42_wallet/core/di/provider_container.dart' show globalProviderContainer;
import 'package:n42_chat/n42_chat.dart';

/// 宿主接管 chat 外观期间，阻止 chat 内部保存外观设置（如切换气泡样式/字体）
/// 时用自存 themeMode 覆盖宿主下发的明暗模式。兼容尚未加入保存守卫的 chat 版本；
/// chat 侧修复后，正常路径下不会触发纠正。
void _enforceHostThemeForChat(ThemeMode mode) {
  if (!N42Chat.hostControlsAppearance) return;
  try {
    final hostTheme = globalProviderContainer.read(themeModeProvider);
    if (mode != hostTheme) {
      N42Chat.setThemeMode(hostTheme);
    }
  } on Error {
    // 宿主容器尚未就绪（late 初始化错误）；初始化完成后会主动下发宿主主题。
  }
}

/// Mixin that handles N42Chat initialization, deep link routing,
/// and auth status synchronization for the main app widget.
mixin ChatInitializationMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  StreamSubscription? _chatAuthSubscription;
  StreamSubscription? _chatUserSubscription;
  StreamSubscription<int>? _unreadCountSubscription;
  DeepLinkData? _pendingChatDeepLink;
  DeepLinkData? _pendingChatSsoDeepLink;
  AuthStatus? _lastChatAuthStatus;
  String? _lastChatWalletStorageUuid;
  bool _localeListenerRegistered = false;
  bool _hostThemeListenerRegistered = false;

  /// Exposed for deterministic host-routing tests; production reads N42Chat.
  @visibleForTesting
  bool get chatIsInitialized => N42Chat.isInitialized;

  /// Exposed for deterministic host-routing tests; production reads N42Chat.
  @visibleForTesting
  bool get chatIsLoggedIn => N42Chat.isLoggedIn;

  /// Register the host-theme authority guard during initialization.
  @visibleForTesting
  void registerHostThemeGuard() {
    if (!mounted || _hostThemeListenerRegistered) return;
    _hostThemeListenerRegistered = true;
    N42Chat.addThemeListener(_enforceHostThemeForChat);
  }

  /// Initialize N42Chat module (runs in background, does not block UI).
  Future<void> initN42Chat() async {
    try {
      await purgePendingCancelledChatDataCompat();

      // 明暗模式以宿主为唯一来源：聊天入口不得用自身存储的主题覆盖宿主，
      // 聊天设置页也隐藏深浅模式选项，避免双重控制冲突。
      N42Chat.hostControlsAppearance = true;

      const envChatGoogleClientId = String.fromEnvironment(
        'N42_CHAT_GOOGLE_CLIENT_ID',
      );
      const envChatGoogleServerClientId = String.fromEnvironment(
        'N42_CHAT_GOOGLE_SERVER_CLIENT_ID',
      );
      const envChatTwitterApiKey = String.fromEnvironment(
        'N42_CHAT_TWITTER_API_KEY',
      );
      const envChatTwitterApiSecret = String.fromEnvironment(
        'N42_CHAT_TWITTER_API_SECRET',
      );
      const envChatTwitterRedirectUri = String.fromEnvironment(
        'N42_CHAT_TWITTER_REDIRECT_URI',
      );
      const envChatWeChatAppId = String.fromEnvironment(
        'N42_CHAT_WECHAT_APP_ID',
      );
      const envChatWeChatUniversalLink = String.fromEnvironment(
        'N42_CHAT_WECHAT_UNIVERSAL_LINK',
      );
      // 增量三家（Discord/GitHub/Telegram）——走自建 backend/social-auth。
      // 三者均需 SOCIAL_AUTH_BASE_URL 指向部署地址才生效。
      const envChatDiscordClientId = String.fromEnvironment(
        'N42_CHAT_DISCORD_CLIENT_ID',
      );
      const envChatGithubClientId = String.fromEnvironment(
        'N42_CHAT_GITHUB_CLIENT_ID',
      );
      const envChatTelegramBotId = String.fromEnvironment(
        'N42_CHAT_TELEGRAM_BOT_ID',
      );
      const envChatSocialAuthBaseUrl = String.fromEnvironment(
        'N42_CHAT_SOCIAL_AUTH_BASE_URL',
      );
      const envGoogleTranslateApiKey = String.fromEnvironment(
        'GOOGLE_TRANSLATE_API_KEY',
      );
      const envGoogleSpeechApiKey = String.fromEnvironment(
        'GOOGLE_SPEECH_API_KEY',
      );
      const envAzureSpeechApiKey = String.fromEnvironment(
        'AZURE_SPEECH_API_KEY',
      );
      const envAzureSpeechRegion = String.fromEnvironment(
        'AZURE_SPEECH_REGION',
        defaultValue: 'eastus',
      );
      const envGiphyApiKey = String.fromEnvironment('GIPHY_API_KEY');
      const envTenorApiKey = String.fromEnvironment('TENOR_API_KEY');
      const envFiatRampApiKey = String.fromEnvironment('FIATRAMP_API_KEY');
      final checkInRoom = AppConfig.checkInRoom(
        const String.fromEnvironment('N42_CHAT_POINTS_ROOM', defaultValue: '*'),
      );
      const envAiProxyUrl = String.fromEnvironment(
        'AI_PROXY_URL',
        defaultValue: 'https://m.si46.world/n42/ai/v1/chat/completions',
      );
      const envDebankApiKey = String.fromEnvironment('DEBANK_API_KEY');
      const envAlchemyApiKey = String.fromEnvironment('ALCHEMY_API_KEY');
      // 端侧 LLM（Gemma）模型源——不配则端侧推理不可用、AI 自动回退云端。
      const envLocalLlmModelUrl = String.fromEnvironment('LOCAL_LLM_MODEL_URL');
      const envLocalLlmHfToken = String.fromEnvironment('LOCAL_LLM_HF_TOKEN');
      final envIdHubUrl = AppConfig.idHubUrl;
      final nativeSocialAuthConfig = await SocialAuthNativeConfig.load();
      final chatSocialAuthConfig = ChatSocialAuthConfig.resolve(
        nativeConfig: nativeSocialAuthConfig,
        facebookIosEnabled: const bool.fromEnvironment(
          'N42_CHAT_FACEBOOK_IOS_ENABLED',
        ),
        envGoogleClientId: envChatGoogleClientId,
        envGoogleServerClientId: envChatGoogleServerClientId,
        envTwitterApiKey: envChatTwitterApiKey,
        envTwitterApiSecret: envChatTwitterApiSecret,
        envTwitterRedirectUri: envChatTwitterRedirectUri,
        envWeChatAppId: envChatWeChatAppId,
        envWeChatUniversalLink: envChatWeChatUniversalLink,
        envDiscordClientId: envChatDiscordClientId,
        envGithubClientId: envChatGithubClientId,
        envTelegramBotId: envChatTelegramBotId,
        envSocialAuthBaseUrl: envChatSocialAuthBaseUrl,
      );
      String? normalizedEnv(String value) {
        final trimmed = value.trim();
        if (trimmed.isEmpty) return null;
        return trimmed;
      }

      final proxyAuthToken = normalizedEnv(ProxyConfig.authToken);
      final directGoogleTranslateApiKey = normalizedEnv(
        envGoogleTranslateApiKey,
      );
      final directGoogleSpeechApiKey = normalizedEnv(envGoogleSpeechApiKey);
      final directAzureSpeechApiKey = normalizedEnv(envAzureSpeechApiKey);
      final directGiphyApiKey = normalizedEnv(envGiphyApiKey);
      final directTenorApiKey = normalizedEnv(envTenorApiKey);
      final directFiatRampApiKey = normalizedEnv(envFiatRampApiKey);
      final directDebankApiKey = normalizedEnv(envDebankApiKey);
      final directAlchemyApiKey = normalizedEnv(envAlchemyApiKey);
      final directLocalLlmModelUrl = normalizedEnv(envLocalLlmModelUrl);
      final directLocalLlmHfToken = normalizedEnv(envLocalLlmHfToken);
      final idHubUrl = normalizedEnv(envIdHubUrl);
      final n42NativeAuthUrl = normalizedEnv(
        const String.fromEnvironment('N42_NATIVE_AUTH_URL'),
      );

      for (final line in chatSocialAuthConfig.diagnostics(
        isAndroid: Platform.isAndroid,
        isIOS: Platform.isIOS,
        isMacOS: Platform.isMacOS,
      )) {
        AppLogger.d('N42Chat', line);
      }

      final String pushAppId;
      if (Platform.isAndroid) {
        pushAppId = 'ai.n42.www.android';
      } else if (Platform.isIOS) {
        pushAppId = 'ai.n42.www.ios';
      } else {
        pushAppId = 'ai.n42.www.web';
      }

      N42Chat.setNavigatorKey(AppGlobals.navigatorKey);
      N42Chat.setNotificationTapHandler((roomId, eventId) {
        AppPushUtils.recordHandledChatNotificationTap(
          roomId: roomId,
          eventId: eventId,
        );
        AppLogger.d(
          'N42Chat',
          'notification tapped: roomId=$roomId, eventId=$eventId',
        );
      });

      await N42Chat.initialize(
        N42ChatConfig(
          miniAppSecurity: resolveChatMiniAppSecurity(),
          enablePoints: checkInRoom != null,
          pointsCheckInRoom: checkInRoom,
          pointsApiBaseUrl: checkInRoom == null
              ? null
              : 'https://m.si46.world/n42/community',
          // Actual uploads are also capped by the homeserver media policy.
          maxFileSize: 1024 * 1024 * 1024,
          defaultHomeserver: 'https://m.si46.world',
          enableEncryption: true,
          enablePushNotifications: true,
          pushGatewayUrl: 'https://m.si46.world/_matrix/push/v1/notify',
          pushAppId: pushAppId,
          enableGoogleLogin: chatSocialAuthConfig
              .supportsGoogleForCurrentPlatform(
                isAndroid: Platform.isAndroid,
                isIOS: Platform.isIOS,
                isMacOS: Platform.isMacOS,
              ),
          enableAppleLogin:
              Platform.isIOS ||
              Platform.isMacOS ||
              (Platform.isAndroid && n42NativeAuthUrl != null),
          enableFacebookLogin: chatSocialAuthConfig
              .supportsFacebookForCurrentPlatform(
                isAndroid: Platform.isAndroid,
                isIOS: Platform.isIOS,
              ),
          enableTwitterLogin: chatSocialAuthConfig.twitterConfigured,
          enableWeChatLogin: chatSocialAuthConfig.weChatConfigured,
          enableDiscordLogin: chatSocialAuthConfig.discordConfigured,
          enableGithubLogin: chatSocialAuthConfig.githubConfigured,
          enableTelegramLogin: chatSocialAuthConfig.telegramConfigured,
          enableSsoLogin: true,
          idHubUrl: idHubUrl,
          idHubChainCaip2: AppConfig.idHubChainCaip2,
          enableIdHubLogin: idHubUrl != null,
          googleClientId: chatSocialAuthConfig.googleClientId.isEmpty
              ? null
              : chatSocialAuthConfig.googleClientId,
          googleServerClientId:
              chatSocialAuthConfig.googleServerClientId.isEmpty
              ? null
              : chatSocialAuthConfig.googleServerClientId,
          twitterApiKey: chatSocialAuthConfig.twitterApiKey.isEmpty
              ? null
              : chatSocialAuthConfig.twitterApiKey,
          twitterApiSecret: chatSocialAuthConfig.twitterApiSecret.isEmpty
              ? null
              : chatSocialAuthConfig.twitterApiSecret,
          twitterRedirectUri: chatSocialAuthConfig.twitterConfigured
              ? chatSocialAuthConfig.twitterRedirectUri
              : null,
          weChatAppId: chatSocialAuthConfig.weChatAppId.isEmpty
              ? null
              : chatSocialAuthConfig.weChatAppId,
          weChatUniversalLink: chatSocialAuthConfig.weChatUniversalLink.isEmpty
              ? null
              : chatSocialAuthConfig.weChatUniversalLink,
          discordClientId: chatSocialAuthConfig.discordClientId.isEmpty
              ? null
              : chatSocialAuthConfig.discordClientId,
          githubClientId: chatSocialAuthConfig.githubClientId.isEmpty
              ? null
              : chatSocialAuthConfig.githubClientId,
          telegramBotId: chatSocialAuthConfig.telegramBotId.isEmpty
              ? null
              : chatSocialAuthConfig.telegramBotId,
          // Opt in only after provider and Matrix deployment acceptance.
          n42NativeAuthUrl: n42NativeAuthUrl,
          appleSignInButtonBuilder: Platform.isIOS
              ? (context, onPressed) =>
                    NativeAppleSignInButton(onPressed: onPressed)
              : null,
          socialAuthBaseUrl: chatSocialAuthConfig.socialAuthBaseUrl.isEmpty
              ? null
              : chatSocialAuthConfig.socialAuthBaseUrl,
          // 不能使用通用 n42://：若设备同时装有旧版/11X，系统会把 SSO
          // 回调交给错误的 app。该 scheme 只由当前钱包注册。
          ssoRedirectUrl: 'n42wallet://auth/sso',
          walletBridge: N42WalletBridge(),
          apiHubBridge: N42ApiHubBridge(),
          // 链上事件通知（Push Protocol，公开只读 REST，只需钱包地址、无 key）。
          // 会话列表页的通知铃铛入口一直在，但此前宿主从未传 pushProtocol，
          // 导致 OnChainNotificationBloc 从不注册——铃铛的 BlocBuilder 解析
          // 会抛异常。启用后 datasource/repository/bloc 完整注册，铃铛可用。
          pushProtocol: const PushProtocolConfig(enabled: true, chainId: 1),
          proxyAuthToken: proxyAuthToken,
          giphyApiKey: directGiphyApiKey,
          giphyBaseUrl: 'https://api.giphy.com/v1/gifs',
          giphyUseProxyEndpoint: false,
          tenorApiKey: directTenorApiKey,
          tenorBaseUrl: 'https://tenor.googleapis.com/v2',
          tenorUseProxyEndpoint: false,
          fiatRampApiKey: directFiatRampApiKey,
          fiatRampProvider: 'moonpay',
          googleTranslateApiKey: directGoogleTranslateApiKey,
          aiApiKey: null,
          aiBaseUrl: envAiProxyUrl,
          aiModel: 'openrouter/free',
          aiUseProxyEndpoint: envAiProxyUrl.isNotEmpty,
          localLlmModelUrl: directLocalLlmModelUrl,
          localLlmHuggingFaceToken: directLocalLlmHfToken,
          googleSpeechApiKey: directGoogleSpeechApiKey,
          azureSpeechApiKey: directAzureSpeechApiKey,
          azureSpeechRegion: envAzureSpeechRegion,
          speechGoogleBaseUrl: null,
          speechAzureBaseUrl: null,
          speechUseProxyEndpoint: false,
          marketBaseUrl: 'https://api.coingecko.com/api/v3',
          marketUseProxyEndpoint: false,
          debankApiKey: directDebankApiKey,
          debankBaseUrl: 'https://open-api.debank.com/v1',
          debankUseProxyEndpoint: false,
          // 治理走 Snapshot 公开 GraphQL（hub.snapshot.org，无 key 无成本），
          // 直接启用；此前默认 false 导致 GovernanceBloc 整条 DI 链不注册，
          // 八测真机点治理入口即 GetIt not registered 崩溃。
          enableGovernance: true,
          // 社交图谱依赖 DeBank API，开关跟 key 走：没配 key 时保持关闭，
          // chat 侧入口会按未注册优雅降级（提示而非崩溃）。
          enableSocialGraph: directDebankApiKey != null,
          alchemyApiKey: directAlchemyApiKey,
          alchemyBaseUrl: 'https://eth-mainnet.g.alchemy.com/v2',
          alchemyUseProxyEndpoint: false,
        ),
      ).timeout(
        const Duration(seconds: 15),
        onTimeout: () {
          AppLogger.w('N42Chat', 'Initialization timed out after 15s');
          throw TimeoutException(
            'N42Chat.initialize',
            const Duration(seconds: 15),
          );
        },
      );
      await flushPendingChatDeepLink();
      await flushPendingChatSsoDeepLink();
      await AppPushUtils.flushPendingChatNotification();

      // 宿主接管 chat 外观（明暗模式）：chat 不再用自身存储值覆盖宿主下发，
      // 明暗模式以宿主设置页为唯一来源。必须在 setThemeMode 之前置位。
      N42Chat.hostControlsAppearance = true;
      final currentTheme = globalProviderContainer.read(themeModeProvider);
      N42Chat.setThemeMode(currentTheme);
      registerHostThemeGuard();

      final currentLocale = globalProviderContainer.read(localeProvider);
      N42Chat.setLocale(currentLocale);

      if (!_localeListenerRegistered) {
        _localeListenerRegistered = true;
        N42Chat.addLocaleListener((locale) {
          final currentAppLocale = globalProviderContainer.read(localeProvider);
          if (languageCodeFromLocale(currentAppLocale) !=
              languageCodeFromLocale(locale)) {
            globalProviderContainer
                .read(localeProvider.notifier)
                .setLocale(languageCodeFromLocale(locale));
            AppLogger.d('N42Chat', 'Main app locale synced: $locale');
          }
        });
      }

      _unreadCountSubscription = N42Chat.unreadCountStream.listen((count) {
        globalProviderContainer
            .read(unreadCountProvider.notifier)
            .setCount(count);
        AppLogger.d('N42Chat', 'unread count updated: $count');
      });
      _chatUserSubscription?.cancel();
      _chatUserSubscription = N42Chat.userStream.listen((_) {
        _syncWalletStorageForChatAccount();
        unawaited(flushPendingChatDeepLink());
        unawaited(flushPendingChatSsoDeepLink());
        unawaited(AppPushUtils.flushPendingChatNotification());
      });
      _lastChatAuthStatus = N42Chat.authStatus;
      syncHostWithChatAuthStatus(_lastChatAuthStatus);
      _chatAuthSubscription?.cancel();
      _chatAuthSubscription = N42Chat.authStatusStream.listen((status) {
        final previousStatus = _lastChatAuthStatus;
        _lastChatAuthStatus = status;
        syncHostWithChatAuthStatus(status, previousStatus: previousStatus);
      });

      void switchToWalletTab() {
        final ctx = AppGlobals.navigatorKey.currentContext;
        if (ctx != null) {
          Navigator.of(ctx).popUntil((r) => r.isFirst);
        }
        globalProviderContainer.read(homeTabIndexProvider.notifier).state = 0;
      }

      // 宿主侧 Wallet / Card Pack 入口：chat ServicesPage 点击后
      // 弹回主 app 并切到 wallet tab（index 0）。卡包暂未实装，
      // 同样指向 wallet tab 作为最接近的入口。
      N42Chat.setBackToHostHandler(switchToWalletTab);
      N42Chat.setOpenWalletHandler(switchToWalletTab);
      N42Chat.setOpenCardPackHandler(switchToWalletTab);
      // 发现页「直播」入口 → 宿主的视频直播（复用 chat 的 Matrix 房间 +
      // 自部署 LiveKit）。未注册时发现页回退到语音房列表。
      N42Chat.setLiveEntryHandler((ctx) {
        Navigator.of(ctx).push(
          MaterialPageRoute<void>(
            builder: (routeContext) =>
                LiveApp(hostTheme: Theme.of(routeContext)),
          ),
        );
      });

      N42Chat.setGoLiveHandler((ctx) async {
        await Navigator.of(ctx).push<void>(
          MaterialPageRoute(
            builder: (routeContext) => LiveApp(
              initialLocation: '/live/go',
              hostTheme: Theme.of(routeContext),
            ),
          ),
        );
      });

      AppLogger.i(
        'N42Chat',
        'initialized successfully with theme: $currentTheme',
      );
    } catch (e, s) {
      AppLogger.e('N42Chat', 'initialization failed', error: e, stackTrace: s);
    }
  }

  bool get isChatSessionReady => chatIsInitialized && chatIsLoggedIn;

  bool isChatDeepLink(DeepLinkType type) {
    return type == DeepLinkType.chat ||
        type == DeepLinkType.user ||
        type == DeepLinkType.group ||
        type == DeepLinkType.friendCard;
  }

  Future<void> routeChatSsoDeepLink(DeepLinkData data) async {
    if (!chatIsInitialized) {
      _pendingChatSsoDeepLink = data;
      AppLogger.d(
        'ChatSso',
        'queued deep link until N42Chat initializes: $data',
      );
      return;
    }

    final loginToken =
        data.params['loginToken'] ??
        data.params['login_token'] ??
        data.params['token'] ??
        '';
    if (loginToken.isEmpty) {
      AppLogger.w(
        'ChatSso',
        'callback missing login token: ${data.sanitizedUri}',
      );
      return;
    }

    final homeserver = normalizeChatSsoHomeserver(
      data.params['homeserver'],
      fallbackHomeserver: N42Chat.config?.defaultHomeserver,
    );
    if (homeserver == null || homeserver.isEmpty) {
      AppLogger.w(
        'ChatSso',
        'callback missing or invalid homeserver: ${data.sanitizedUri}',
      );
      return;
    }

    try {
      await loginN42ChatWithLoginToken(
        homeserver: homeserver,
        loginToken: loginToken,
      );
    } catch (e, s) {
      AppLogger.e(
        'ChatSso',
        'failed to complete login',
        error: e,
        stackTrace: s,
      );
    }
  }

  @visibleForTesting
  Future<void> loginN42ChatWithLoginToken({
    required String homeserver,
    required String loginToken,
  }) => N42Chat.loginWithLoginToken(
    homeserver: homeserver,
    loginToken: loginToken,
  );

  @visibleForTesting
  void notifyN42ChatUserChanged() => N42Chat.notifyUserChanged();

  @visibleForTesting
  Future<void> checkChatPushPermission() =>
      AppPushUtils.checkAndPromptPermission();

  @visibleForTesting
  Future<void> checkChatBackgroundDelivery() =>
      AppPushUtils.checkAndPromptBgDelivery();

  Future<void> openChatEntry(BuildContext navContext) async {
    if (!mounted) return;
    await Navigator.of(navContext)
        .push(MaterialPageRoute(builder: (_) => N42Chat.chatWidget()));
  }

  @visibleForTesting
  Future<void> openN42ChatConversation(
    String roomId, {
    required BuildContext context,
  }) => N42Chat.openConversation(roomId, context: context);

  @visibleForTesting
  Future<String> createN42ChatDirectMessage(String userId) =>
      N42Chat.createDirectMessage(userId);

  @visibleForTesting
  Future<void> openN42ChatUserProfile(
    String userId, {
    required BuildContext context,
  }) => N42Chat.openUserProfile(userId, context: context);

  Future<void> openChatConversation(
    BuildContext navContext,
    String roomId,
  ) async {
    if (!isChatSessionReady) {
      await openChatEntry(navContext);
      return;
    }

    try {
      await openN42ChatConversation(roomId, context: navContext);
    } catch (e, s) {
      AppLogger.e(
        'ChatDeepLink',
        'failed to open conversation $roomId',
        error: e,
        stackTrace: s,
      );
      if (!mounted || !navContext.mounted) return;
      await openChatEntry(navContext);
    }
  }

  Future<void> openDirectMessage(BuildContext navContext, String userId) async {
    if (!isChatSessionReady) {
      await openChatEntry(navContext);
      return;
    }

    try {
      final roomId = await createN42ChatDirectMessage(userId);
      if (!mounted || !navContext.mounted) return;
      await openN42ChatConversation(roomId, context: navContext);
    } catch (e, s) {
      AppLogger.e(
        'ChatDeepLink',
        'failed to open direct message for $userId',
        error: e,
        stackTrace: s,
      );
      if (!mounted || !navContext.mounted) return;
      await openChatEntry(navContext);
    }
  }

  Future<void> openChatUserProfile(
    BuildContext navContext,
    String userId,
  ) async {
    if (!isChatSessionReady) {
      await openChatEntry(navContext);
      return;
    }

    try {
      await openN42ChatUserProfile(userId, context: navContext);
    } catch (e, s) {
      AppLogger.e(
        'ChatDeepLink',
        'failed to open user profile for $userId',
        error: e,
        stackTrace: s,
      );
      if (!mounted || !navContext.mounted) return;
      await openChatEntry(navContext);
    }
  }

  Future<void> routeChatDeepLink(
    DeepLinkData data, {
    required BuildContext navContext,
  }) async {
    if (!chatIsInitialized) {
      _pendingChatDeepLink = data;
      AppLogger.d('ChatDeepLink', 'queued until N42Chat initializes: $data');
      return;
    }

    if (isChatDeepLink(data.type) && !chatIsLoggedIn) {
      _pendingChatDeepLink = data;
      await openChatEntry(navContext);
      return;
    }

    switch (data.type) {
      case DeepLinkType.chat:
        final roomId = data.params['roomId'] ?? '';
        if (roomId.isNotEmpty) {
          await openChatConversation(navContext, roomId);
        }
        return;
      case DeepLinkType.user:
        final userId = data.params['userId'] ?? '';
        if (userId.isNotEmpty) {
          await openDirectMessage(navContext, userId);
        }
        return;
      case DeepLinkType.group:
        final groupId = data.params['groupId'] ?? '';
        if (groupId.isNotEmpty) {
          await openChatConversation(navContext, groupId);
        }
        return;
      case DeepLinkType.friendCard:
        final userId = data.params['userId'] ?? '';
        if (userId.isNotEmpty) {
          await openChatUserProfile(navContext, userId);
        } else {
          await openChatEntry(navContext);
        }
        return;
      case DeepLinkType.chatSso:
        return;
      case DeepLinkType.walletConnect:
      case DeepLinkType.groupMining:
      case DeepLinkType.fullNode:
      case DeepLinkType.idHubBind:
      case DeepLinkType.idHubAuth:
      case DeepLinkType.unknown:
        return;
    }
  }

  Future<void> flushPendingChatDeepLink() async {
    final pending = _pendingChatDeepLink;
    if (pending == null || !isChatDeepLink(pending.type) || !mounted) {
      return;
    }

    final navContext = AppGlobals.navigatorKey.currentContext;
    if (navContext == null) {
      return;
    }

    _pendingChatDeepLink = null;
    await routeChatDeepLink(pending, navContext: navContext);
  }

  Future<void> flushPendingChatSsoDeepLink() async {
    final pending = _pendingChatSsoDeepLink;
    if (pending == null || pending.type != DeepLinkType.chatSso) {
      return;
    }

    _pendingChatSsoDeepLink = null;
    await routeChatSsoDeepLink(pending);
  }

  void syncHostWithChatAuthStatus(
    AuthStatus? status, {
    AuthStatus? previousStatus,
  }) {
    if (status == null) {
      return;
    }

    if (status == AuthStatus.authenticated &&
        previousStatus != AuthStatus.authenticated) {
      unawaited(clearPendingCancelledChatDataPurgeCompat());
      notifyN42ChatUserChanged();
      // Chat 登录成功后检查推送权限，未开启则提醒用户；
      // 国产 ROM 另引导开启自启动+电池白名单，否则后台收不到消息。
      checkChatPushPermission();
      checkChatBackgroundDelivery();
      return;
    }

    if ((status == AuthStatus.unauthenticated ||
            status == AuthStatus.initial) &&
        previousStatus != status) {
      notifyN42ChatUserChanged();
      globalProviderContainer.read(unreadCountProvider.notifier).reset();
      AppPushUtils.clearBadgeOnly();
    }
  }

  /// Chat-only accounts do not populate AppGlobals.userInfo. Keep the host
  /// wallet and its Riverpod list/index state aligned with the active chat ID.
  void _syncWalletStorageForChatAccount() {
    final nextUuid = AppGlobals.walletStorageUuid;
    if (_lastChatWalletStorageUuid == nextUuid) return;
    _lastChatWalletStorageUuid = nextUuid;

    globalProviderContainer.invalidate(walletListProvider);
    globalProviderContainer.invalidate(selectedWalletIndexProvider);
    globalProviderContainer.invalidate(miningWalletIndexProvider);
    unawaited(globalWapAdapter.initWallet(shouldInitCoinInfo: true));
  }

  void disposeChatSubscriptions() {
    if (_hostThemeListenerRegistered) {
      N42Chat.removeThemeListener(_enforceHostThemeForChat);
      _hostThemeListenerRegistered = false;
    }
    _chatAuthSubscription?.cancel();
    _chatUserSubscription?.cancel();
    _unreadCountSubscription?.cancel();
  }
}
