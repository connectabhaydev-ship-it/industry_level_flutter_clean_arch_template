import java.util.Base64

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// ── Flavors ─────────────────────────────────────────────────────────
// Each flavor reads its native values from ../env/.env.<flavor>.
// Application IDs: production = com.example.template,
// others add a suffix so all three can be installed side by side.
val appFlavors = mapOf(
    "development" to ".dev",
    "staging" to ".staging",
    "production" to "",
)

fun readEnvFile(flavor: String): Map<String, String> {
    val envFile = rootProject.file("../env/.env.$flavor")
    if (!envFile.exists()) {
        logger.warn("env/.env.$flavor not found; native values for $flavor fall back to dart-defines or defaults.")
        return emptyMap()
    }
    return envFile.readLines()
        .map { it.trim().removeSuffix("\r") }
        .filter { it.isNotEmpty() && !it.startsWith("#") && it.contains("=") }
        .associate { line ->
            val key = line.substringBefore("=").trim()
            val value = line.substringAfter("=").trim().removeSurrounding("\"").removeSurrounding("'")
            key to value
        }
}

val dartDefines: Map<String, String> =
    (project.findProperty("dart-defines") as String?)
        ?.split(",")
        ?.map { String(Base64.getDecoder().decode(it), Charsets.UTF_8) }
        ?.filter { it.contains("=") }
        ?.associate { it.substringBefore("=") to it.substringAfter("=") }
        ?: emptyMap()

fun envValuesFor(flavor: String): Map<String, String> {
    val fromFile = readEnvFile(flavor)
    return if (dartDefines["FLAVOR"] == flavor) fromFile + dartDefines else fromFile
}

android {
    namespace = "com.example.template"
    compileSdk = 37 // highest installed; permission_handler 13.x requires 37+
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.example.template"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = 37
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildFeatures {
        resValues = true
    }

    flavorDimensions += "environment"

    productFlavors {
        appFlavors.forEach { (flavorName, idSuffix) ->
            create(flavorName) {
                dimension = "environment"
                applicationIdSuffix = idSuffix
                val env = envValuesFor(flavorName)
                resValue("string", "app_name", env["APP_NAME"] ?: "App Template")
            }
        }
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
