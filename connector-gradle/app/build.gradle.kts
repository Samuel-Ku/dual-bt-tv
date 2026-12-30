plugins {
    id("com.android.application")
}

android {
    namespace = "com.example.a2dpconnect"
    compileSdk = 34

    defaultConfig {
        applicationId = "com.example.a2dpconnect"
        minSdk = 26
        targetSdk = 30
        versionCode = 3
        versionName = "1.0"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    buildTypes {
        debug {
            isDebuggable = true
        }
    }
}
