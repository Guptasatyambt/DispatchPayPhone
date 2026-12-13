import java.util.Properties

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")
}

// Release signing comes from android/key.properties (git-ignored). Expected keys:
// storeFile, storePassword, keyAlias, keyPassword. See README "Release signing".
val keyProperties = Properties().apply {
    val file = rootProject.file("key.properties")
    if (file.exists()) file.inputStream().use { load(it) }
}
val hasReleaseKey = keyProperties.getProperty("storeFile") != null

android {
    namespace = "com.dispatchpay"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "com.dispatchpay"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName

        // On-phone speech (whisper.cpp) is built for 64-bit ARM phones only.
        externalNativeBuild {
            cmake {
                abiFilters += "arm64-v8a"
                arguments += listOf("-DANDROID_STL=c++_shared", "-DCMAKE_BUILD_TYPE=Release")
            }
        }
    }

    externalNativeBuild {
        cmake {
            path = file("src/main/cpp/CMakeLists.txt")
            version = "3.22.1"
        }
    }

    // ggml picks the CPU variant of its speech library at run time by looking
    // in the installed native library folder, so the libraries must be unpacked.
    packaging {
        jniLibs {
            useLegacyPackaging = true
        }
    }

    // Each environment is a separate installable app with its own id, name and
    // storage, so dev, staging and prod never share tokens or data on a device.
    // The Dart side checks that the --dart-define-from-file config matches the flavor.
    flavorDimensions += "environment"
    productFlavors {
        create("dev") {
            dimension = "environment"
            applicationIdSuffix = ".dev"
            versionNameSuffix = "-dev"
            resValue("string", "app_name", "DispatchPay Dev")
        }
        create("staging") {
            dimension = "environment"
            applicationIdSuffix = ".staging"
            versionNameSuffix = "-staging"
            resValue("string", "app_name", "DispatchPay Staging")
        }
        create("prod") {
            dimension = "environment"
            resValue("string", "app_name", "DispatchPay")
        }
    }

    signingConfigs {
        if (hasReleaseKey) {
            create("release") {
                storeFile = rootProject.file(keyProperties.getProperty("storeFile"))
                storePassword = keyProperties.getProperty("storePassword")
                keyAlias = keyProperties.getProperty("keyAlias")
                keyPassword = keyProperties.getProperty("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            signingConfig = if (hasReleaseKey) {
                signingConfigs.getByName("release")
            } else {
                logger.warn("android/key.properties not found: release builds are signed with the debug key and cannot be distributed.")
                signingConfigs.getByName("debug")
            }
        }
    }
}

flutter {
    source = "../.."
}

// Firebase is configured for the prod flavor only: its google-services.json lives
// in src/prod/. Dev and staging build without it (no Firebase app, no analytics,
// sign-in through the backend's own OTP), so test data never reaches prod Firebase.
googleServices {
    missingGoogleServicesStrategy =
        com.google.gms.googleservices.GoogleServicesPlugin.MissingGoogleServicesStrategy.IGNORE
}

// ...but a prod build without its Firebase config would ship without sign-in, so it fails.
if (gradle.startParameter.taskNames.any { it.contains("Prod", ignoreCase = false) } &&
    !file("src/prod/google-services.json").exists()
) {
    throw GradleException("android/app/src/prod/google-services.json is missing: prod builds need the Firebase config.")
}

dependencies {
    // Versions of all Firebase libraries come from the BoM.
    implementation(platform("com.google.firebase:firebase-bom:35.2.0"))
    implementation("com.google.firebase:firebase-analytics")
}
