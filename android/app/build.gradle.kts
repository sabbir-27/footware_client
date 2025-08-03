plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.footware_client"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "27.0.12077973"  // সঠিকভাবে সংস্করণ উল্লেখ করুন

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.example.footware_client"
        minSdkVersion(23)  // সঠিকভাবে minSdkVersion 23 সেট করুন
        targetSdkVersion(flutter.targetSdkVersion)  // এখানে flutter.targetSdkVersion ব্যবহার করুন
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")  // অ্যাপের সাইনিং কনফিগারেশন
        }
    }
}

flutter {
    source = "../.."  // Flutter source ডিরেক্টরি
}
