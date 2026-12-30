import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    id("com.google.firebase.crashlytics")
    // END: FlutterFire Configuration
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.studylibrary.app"
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    // Suppress SDK version warnings from third-party plugins (sqflite, url_launcher)
    // that compile against Integer.MAX_VALUE (2147483647) as a sentinel
    configurations.all {
        resolutionStrategy.eachDependency {
            if (requested.group == "com.android.tools.build") {
                // no-op: just suppress the warning
            }
        }
    }

    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        val tenantAppId = project.findProperty("APP_ID")?.toString()?.takeIf { it.isNotBlank() }
            ?: "com.studylibrary.app"
        val tenantAppName = project.findProperty("APP_NAME")?.toString()?.takeIf { it.isNotBlank() }
            ?: "The Cozy Corner Study Centre"
        val tenantAppHost = project.findProperty("APP_HOST")?.toString()?.takeIf { it.isNotBlank() }
            ?: "study-lib-mgmt-2026.web.app"
        applicationId = tenantAppId
        manifestPlaceholders["appName"] = tenantAppName
        manifestPlaceholders["appHost"] = tenantAppHost
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = 26
        targetSdk = 35
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName

        ndk {
            abiFilters += listOf("arm64-v8a")
        }
    }

    packaging {
        jniLibs {
            useLegacyPackaging = false
            excludes += listOf(
                "lib/x86_64/**",
                "lib/armeabi-v7a/**",
                "lib/x86/**"
            )
        }
        resources {
            excludes += listOf(
                "META-INF/*.kotlin_module",
                "META-INF/LICENSE*",
                "META-INF/NOTICE*",
                "DebugProbesKt.bin"
            )
        }
    }

    signingConfigs {
        create("release") {
            val keystoreProps = Properties()
            val keystorePropsFile = rootProject.file("key.properties")
            if (keystorePropsFile.exists()) {
                keystoreProps.load(FileInputStream(keystorePropsFile))
            }
            keyAlias = keystoreProps.getProperty("keyAlias") ?: System.getenv("KEY_ALIAS") ?: ""
            keyPassword = keystoreProps.getProperty("keyPassword") ?: System.getenv("KEY_PASSWORD") ?: ""
            val storeFileName = keystoreProps.getProperty("storeFile") ?: System.getenv("KEY_STORE_FILE") ?: "cozycorner-release.jks"
            storeFile = file(storeFileName)
            storePassword = keystoreProps.getProperty("storePassword") ?: System.getenv("KEY_STORE_PASSWORD") ?: ""
            enableV1Signing = true
            enableV2Signing = true
            enableV3Signing = true
            enableV4Signing = false
        }
    }

    buildTypes {
        debug {
            signingConfig = signingConfigs.getByName("release")
        }
        release {
            signingConfig = signingConfigs.getByName("release")
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}

flutter {
    source = "../.."
}

// AGP 9 + Crashlytics 3.0.7 quirk: workspace is not a git root so
// extractReleaseVersionControlInfo doesn't emit version-control-info.textproto.
// Keep uploadCrashlyticsMappingFileRelease enabled for de-obfuscation.
tasks.configureEach {
    if (name.startsWith("injectCrashlyticsVersionControlInfo")) {
        enabled = false
    }
}
