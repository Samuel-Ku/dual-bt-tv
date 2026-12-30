import java.util.Properties

plugins {
    id("com.android.application")
}

// Headphone MAC addresses and names are local data. Copy
// bt-config.example.properties to bt-config.properties and edit it.
val btConfig = Properties().apply {
    val file = rootProject.file("bt-config.properties")
    if (file.exists()) file.inputStream().use { load(it) }
}

fun btValue(key: String, fallback: String): String {
    val value = btConfig.getProperty(key)?.trim()
    return if (value.isNullOrEmpty()) fallback else value
}

android {
    namespace = "com.gathin.volmixer"
    compileSdk = 34

    defaultConfig {
        applicationId = "com.gathin.volmixer"
        minSdk = 26
        targetSdk = 30
        versionCode = 5
        versionName = "1.4"

        buildConfigField("String", "BT_MAC_0", "\"${btValue("bt.mac.0", "00:00:00:00:00:00")}\"")
        buildConfigField("String", "BT_MAC_1", "\"${btValue("bt.mac.1", "00:00:00:00:00:00")}\"")
        buildConfigField("String", "BT_NAME_0", "\"${btValue("bt.name.0", "Headphones 1")}\"")
        buildConfigField("String", "BT_NAME_1", "\"${btValue("bt.name.1", "Headphones 2")}\"")
    }

    buildFeatures {
        buildConfig = true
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
