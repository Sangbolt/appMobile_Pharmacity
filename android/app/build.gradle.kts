import com.android.build.api.dsl.ApplicationExtension
import org.jetbrains.kotlin.gradle.tasks.KotlinCompile
import java.util.Properties

plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    // Plugin Flutter – luôn phải đứng sau Android & Kotlin
    id("dev.flutter.flutter-gradle-plugin")
}

// Lưu ý: flutter.* do plugin Flutter cung cấp sẵn
android {
    namespace = "com.example.pharmacity"          // TODO: đổi cho giống namespace cũ nếu khác
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    defaultConfig {
        applicationId = "com.example.pharmacity"  // TODO: đổi cho giống applicationId cũ nếu bạn đã đổi
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // Ở đây ta KHAI BÁO buildTypes đúng cú pháp KTS
    buildTypes {
        // cấu hình cho bản release
        getByName("release") {
            // Dùng LUÔN debug keystore để ký bản release
            // => APK cài được trên máy thật, đủ dùng cho đồ án
            signingConfig = signingConfigs.getByName("debug")

            isMinifyEnabled = false
            isShrinkResources = false
        }

        // Bạn có thể chỉnh thêm debug build nếu muốn, nhưng không bắt buộc
        getByName("debug") {
            // mặc định là dùng signingConfig debug rồi, không cần làm gì thêm
        }
    }

    compileOptions {
        // Flutter mới thường dùng Java 17
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }
}

// Cấu hình plugin Flutter – luôn để cuối file
flutter {
    source = "../.."
}
