plugins {
    id("com.android.application")
    id("kotlin-android")

    // ✅ FlutterFire Configuration
    id("com.google.gms.google-services")

    // ✅ لازم ييجي بعد android & kotlin
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.store_app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = "11"
    }

    defaultConfig {
        applicationId = "com.example.store_app" // ✅ ID بتاع Firebase
        minSdk = 23 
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
