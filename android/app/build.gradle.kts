import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val keystorePropertiesFile = rootProject.file("key.properties")
val keystoreProperties = Properties()
if (keystorePropertiesFile.exists()) {
    keystorePropertiesFile.inputStream().use { keystoreProperties.load(it) }
}

android {
    namespace = "com.miiina1527.kotoba"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.miiina1527.kotoba"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties.getProperty("keyAlias")
            keyPassword = keystoreProperties.getProperty("keyPassword")
            storePassword = keystoreProperties.getProperty("storePassword")
            storeFile = keystoreProperties.getProperty("storeFile")?.let { rootProject.file(it) }
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro",
            )
        }
    }
}

tasks.configureEach {
    if (name == "preReleaseBuild") {
        doFirst {
            check(keystorePropertiesFile.isFile) {
                "Falta android/key.properties para firmar la release. Consulta el README."
            }
            for (key in listOf("storeFile", "storePassword", "keyAlias", "keyPassword")) {
                check(!keystoreProperties.getProperty(key).isNullOrBlank()) {
                    "Falta $key en android/key.properties."
                }
            }
            check(rootProject.file(keystoreProperties.getProperty("storeFile")).isFile) {
                "No existe el archivo storeFile indicado en android/key.properties."
            }
            val registrant = file("src/main/java/io/flutter/plugins/GeneratedPluginRegistrant.java")
            check(registrant.isFile) {
                "Falta el registro de plugins de Flutter. Compila con flutter build appbundle --release sin --no-pub."
            }
            val registrantSource = registrant.readText()
            check(
                registrantSource.contains("com.github.dart_lang.jni.JniPlugin") &&
                    registrantSource.contains("com.github.dart_lang.jni_flutter.JniFlutterPlugin") &&
                    !registrantSource.contains("dev.flutter.plugins.integration_test.IntegrationTestPlugin")
            ) {
                "El registro de plugins no es válido para release. Compila con flutter build appbundle --release sin --no-pub."
            }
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

dependencies {
    implementation("com.google.mlkit:text-recognition-chinese:16.0.1")
    implementation("com.google.mlkit:text-recognition-devanagari:16.0.1")
    implementation("com.google.mlkit:text-recognition-japanese:16.0.1")
    implementation("com.google.mlkit:text-recognition-korean:16.0.1")
}
