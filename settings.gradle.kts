pluginManagement {
    repositories {
        google()
        // Google-hosted mirror avoids Maven Central HTTP 429 throttling on CI.
        maven(url = "https://maven-central.storage-download.googleapis.com/maven2/")
        mavenCentral()
        gradlePluginPortal()
    }
}
dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories {
        google()
        maven(url = "https://maven-central.storage-download.googleapis.com/maven2/")
        mavenCentral()
    }
}
rootProject.name = "LunarisDolby"
include(":app")
project(":app").projectDir = file("LunarisDolby")
