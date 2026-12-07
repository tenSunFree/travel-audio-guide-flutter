import org.gradle.api.artifacts.repositories.MavenArtifactRepository

allprojects {
    repositories {
        google()
        mavenCentral()
    }

    // Filter Maven Central repositories, including ones added by Flutter plugins.
    repositories.withType<MavenArtifactRepository>().configureEach {
        if (url.host == "repo.maven.apache.org" || url.host == "repo1.maven.org") {
            content {
                excludeGroupByRegex("androidx(\\..*)?")
            }
        }
    }

    // Reuse dynamic version metadata longer on CI; keep local defaults unchanged.
    if (System.getenv("CI") == "true") {
        configurations.configureEach {
            resolutionStrategy.cacheDynamicVersionsFor(7, "days")
        }
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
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
