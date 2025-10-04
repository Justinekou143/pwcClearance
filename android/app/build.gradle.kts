plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
    // Remove the version for google-services here
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.clearpasspwc"
    compileSdk = flutter.compileSdkVersion
    // Set the NDK version to the required version for Firebase compatibility
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.example.clearpasspwc"
        // Set minSdkVersion to at least 23 (or higher if needed)
        minSdk = flutter.minSdkVersion  // Updated to 23 as suggested for Firebase compatibility
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
