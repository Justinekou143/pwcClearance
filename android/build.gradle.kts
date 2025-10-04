// Root build.gradle.kts file

buildscript {
    repositories {
        google()        // Make sure to include this to resolve Google services
        mavenCentral()  // Ensure Maven Central is included for general dependencies
    }
    dependencies {
        classpath("com.google.gms:google-services:4.3.15") // Correct dependency for Google services plugin
    }
}

allprojects {
    repositories {
        google()        // Include this for all projects in the build
        mavenCentral()
    }
}

val newBuildDir: Directory = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    // Set a custom build directory for subprojects
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)

    // Ensure app project is evaluated before others
    project.evaluationDependsOn(":app")
}

// Register a clean task to delete the custom build directory
tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
