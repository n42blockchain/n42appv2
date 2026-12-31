import java.security.MessageDigest
import java.util.Properties

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystorePropertiesFile.reader(Charsets.UTF_8).use { reader ->
        keystoreProperties.load(reader)
    }
}

val localConfigProperties = Properties()
val localConfigPropertiesFile = rootProject.file("local.properties")
if (localConfigPropertiesFile.exists()) {
    localConfigPropertiesFile.reader(Charsets.UTF_8).use { reader ->
        localConfigProperties.load(reader)
    }
}

fun readConfigValue(name: String, defaultValue: String = ""): String {
    val gradleValue = providers.gradleProperty(name).orNull
    val localValue = localConfigProperties.getProperty(name)
    val envValue = System.getenv(name)
    return gradleValue ?: localValue ?: envValue ?: defaultValue
}

fun escapeResValue(value: String): String {
    return value
        .replace("\\", "\\\\")
        .replace("\"", "\\\"")
}

// Default builds, including direct Gradle invocations, are store-safe.
val websiteApk = providers.environmentVariable("N42_WEBSITE_APK").orNull == "1"
val arm64Candidate = providers.environmentVariable("N42_WEBSITE_ARM64").orNull == "1"
require(!arm64Candidate || websiteApk) { "ARM64 candidate requires the website APK channel" }
val distribution = if (websiteApk) "website" else "play"
if (websiteApk) {
    tasks.matching { it.name.startsWith("bundle") && it.name.endsWith("Release") }.configureEach {
        doFirst { error("Website updates must never be included in an app bundle") }
    }
}

android {
    namespace = "ai.n42.www"
    buildFeatures {
        resValues = true
    }
    // Required by permission_handler_android 13 and compatible with the API 36 baseline.
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        //coreLibraryDesugaringEnabled true
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_21
        targetCompatibility = JavaVersion.VERSION_21
    }

    sourceSets {
        getByName("main").java.srcDirs("src/main/kotlin", "src/$distribution/kotlin")
        // The debug/profile overlays only add INTERNET, already present in main.
        listOf("release", "debug", "profile").forEach { type ->
            maybeCreate(type).manifest.srcFile("src/$distribution/AndroidManifest.xml")
        }
        if (websiteApk) {
            getByName("main").res.srcDir("src/website/res")
            getByName("test").java.srcDir("src/websiteTest/kotlin")
        }
    }

    defaultConfig {
        applicationId = "ai.n42.www"
        // web3auth_flutter 要求 minSdk 26 (Android 8.0)
        minSdk = 26
        targetSdk = 36
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        // 多 DEX 支持
        multiDexEnabled = true
        externalNativeBuild {
            cmake {
                // 允许 flexible page sizes
                arguments += listOf("-DANDROID_SUPPORT_FLEXIBLE_PAGE_SIZES=ON")
            }
        }
        resValue("string", "facebook_app_id", escapeResValue(readConfigValue("N42_CHAT_FACEBOOK_APP_ID")))
        resValue("string", "facebook_client_token", escapeResValue(readConfigValue("N42_CHAT_FACEBOOK_CLIENT_TOKEN")))
        resValue(
            "string",
            "n42_chat_google_client_id",
            escapeResValue(readConfigValue("N42_CHAT_GOOGLE_CLIENT_ID"))
        )
        resValue(
            "string",
            "n42_chat_google_server_client_id",
            escapeResValue(readConfigValue("N42_CHAT_GOOGLE_SERVER_CLIENT_ID"))
        )
        resValue(
            "string",
            "n42_chat_twitter_api_key",
            escapeResValue(readConfigValue("N42_CHAT_TWITTER_API_KEY"))
        )
        resValue(
            "string",
            "n42_chat_twitter_api_secret",
            escapeResValue(readConfigValue("N42_CHAT_TWITTER_API_SECRET"))
        )
        resValue(
            "string",
            "n42_chat_twitter_redirect_uri",
            escapeResValue(readConfigValue("N42_CHAT_TWITTER_REDIRECT_URI", "n42://auth/twitter"))
        )
        resValue(
            "string",
            "n42_chat_wechat_app_id",
            escapeResValue(readConfigValue("N42_CHAT_WECHAT_APP_ID"))
        )
        resValue(
            "string",
            "n42_chat_wechat_universal_link",
            escapeResValue(readConfigValue("N42_CHAT_WECHAT_UNIVERSAL_LINK"))
        )
    }

    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String?
            keyPassword = keystoreProperties["keyPassword"] as String?
            storeFile = keystoreProperties["storeFile"]?.let { file(it as String) }
            storePassword = keystoreProperties["storePassword"] as String?
        }
    }

    if (arm64Candidate) {
        // Flutter adds supported ABIs to the build type after Gradle configuration.
        // Filter transitive AAR libraries at packaging time as well.
        packaging.jniLibs.excludes += setOf(
            "lib/armeabi-v7a/**", "lib/armeabi/**", "lib/x86/**", "lib/x86_64/**",
            "lib/mips/**", "lib/mips64/**"
        )
    }

    buildTypes {
        getByName("release") {
            signingConfig = signingConfigs.getByName("release")
            // 启用代码混淆和资源压缩以提高安全性
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
            ndk {
                debugSymbolLevel = "FULL"
                if (arm64Candidate) {
                    abiFilters += "arm64-v8a"
                } else {
                    abiFilters += listOf("armeabi-v7a", "arm64-v8a", "x86_64", "x86")
                }
            }
        }

        getByName("debug") {
            signingConfig = signingConfigs.getByName("debug")
            isMinifyEnabled = false
            isShrinkResources = false
        }
    }

    lint {
        checkReleaseBuilds = false
        disable.add("InvalidPackage")
    }

}

kotlin {
    compilerOptions {
        jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_21)
    }
}

dependencies {
    testImplementation("junit:junit:4.13.2")
    if (websiteApk) {
        implementation("androidx.work:work-runtime:2.11.0")
        implementation("androidx.lifecycle:lifecycle-process:2.9.3")
        testImplementation("org.json:json:20260522")
    } else {
        implementation("com.google.android.play:app-update:2.1.0")
    }
    // n42_chat image OCR: the Flutter package includes Latin by default;
    // bundle the additional scripts used by chat image extraction.
    implementation("com.google.mlkit:text-recognition-chinese:16.0.1")
    implementation("com.google.mlkit:text-recognition-devanagari:16.0.1")
    implementation("com.google.mlkit:text-recognition-japanese:16.0.1")
    implementation("com.google.mlkit:text-recognition-korean:16.0.1")
    // ✅ 加入 desugar_jdk_libs，解决 flutter_local_notifications 的需求
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.5")
    implementation("com.trustwallet:wallet-core:4.11.2")
    implementation("androidx.appcompat:appcompat:1.8.0")
    implementation("com.google.android.material:material:1.14.0")
    implementation("com.squareup.okhttp3:okhttp:5.5.1")
    // Passkey / Credential Manager API
    implementation("androidx.credentials:credentials:1.6.0")
    implementation("androidx.credentials:credentials-play-services-auth:1.6.0")
    // compileOnly：仅供编译期使用，运行时由 flutter_mining 插件的 mobile-sdk-release.aar 提供，避免 duplicate class 冲突
    compileOnly(files("libs/mobile-sdk-android.aar"))
    // compileOnly：仅供编译期，运行时由 flutter_mining 插件的 evm-module 提供
    compileOnly(project(":evm-module"))
    // MediaPipe LLM Inference — 本地 Gemma 推理（可选，未安装时 LocalLlmHandler 走 fallback）
    implementation("com.google.mediapipe:tasks-genai:0.10.35")
    // Chat virtual background publisher frame injection.
    implementation("io.github.webrtc-sdk:android:150.7871.10")
    implementation("com.google.mlkit:segmentation-selfie:16.0.0-beta6")
    // Kotlin Coroutines（LocalLlmHandler 异步推理）
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-android:1.11.0")
}

flutter {
    source = "../.."
}

// Pin the resolved AAR as well as its Maven coordinate. The baseline comes
// from the published 4.11.2 Gradle module metadata and must be reviewed on each upgrade.
androidComponents.onVariants { variant ->
    val name = variant.name.replaceFirstChar { it.uppercase() }
    val core = variant.runtimeConfiguration.incoming.artifactView {
        // Ignore unrelated missing platform artifacts. singleFile still requires the AAR.
        isLenient = true
        componentFilter { id ->
            id is org.gradle.api.artifacts.component.ModuleComponentIdentifier &&
                id.group == "com.trustwallet" && id.module == "wallet-core"
        }
    }.files
    val checkCore = tasks.register("verify${name}WalletCore") {
        inputs.files(core)
        doLast {
            val aar = core.singleFile
            val digest = MessageDigest.getInstance("SHA-256")
            aar.inputStream().buffered().use { stream ->
                val buffer = ByteArray(65536)
                while (true) {
                    val n = stream.read(buffer)
                    if (n < 0) break
                    digest.update(buffer, 0, n)
                }
            }
            val hash = digest.digest().joinToString("") { "%02x".format(it) }
            check(hash == "13830ba664d5c7bf412de2979203b543f804165ac107a088e2fa11bdf7c1f7f1") {
                "Unexpected Wallet Core AAR. Review the release source and SHA-256 before updating."
            }
        }
    }
    tasks.matching { it.name == "pre${name}Build" }.configureEach { dependsOn(checkCore) }
}
