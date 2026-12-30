plugins {
    id("com.android.application")
}

android {
    namespace = "com.gathin.autopatch"
    compileSdk = 34

    defaultConfig {
        applicationId = "com.gathin.autopatch"
        minSdk = 26
        targetSdk = 30
        versionCode = 1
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

    packaging {
        jniLibs {
            useLegacyPackaging = true
        }
    }
}
