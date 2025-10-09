plugins {
    // 1. **Required:** The plugin that provides the 'android' block and configurations.
    id("com.android.application") 
    
    // 2. **Required:** For Kotlin-based Gradle files and projects.
    kotlin("android")
}

// ... rest of your file, starting with the android block
android {
    namespace = "com.example.legal_helper"
    // ...
}
// ...
allprojects {
    repositories {
        google()
        mavenCentral()
    }
}
android {
    namespace = "com.example.legal_helper"
    compileSdk = 34

    ndkVersion = "27.0.12077973"

    defaultConfig {
        applicationId = "com.example.legal_helper"
        minSdk = 23
        targetSdk = 34
        versionCode = 1
        versionName = "1.0"
    }

    buildTypes {
        release {
            isMinifyEnabled = false
        }
    }
}
val newBuildDir: Directory = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
