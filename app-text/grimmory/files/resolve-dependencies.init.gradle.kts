// Gradle init script used by the grimmory ebuild.
//
// Registers `resolveAllDependencies`, which downloads the artifacts (not just
// the metadata, like the built-in `dependencies` task) of every resolvable
// configuration, so that a later `--offline` build has everything it needs.
//
// Resolution is lenient: some configurations that bootJar does not use can
// fail to resolve, depending on the Gradle version (e.g. `jacocoAgent`, whose
// default version follows Gradle but is pinned in gradle.lockfile). Anything
// that bootJar really needs and is missing makes the offline build fail.
allprojects {
    tasks.register("resolveAllDependencies") {
        val configs = (configurations + buildscript.configurations).filter { it.isCanBeResolved }
        doLast {
            configs.forEach { cfg ->
                cfg.incoming.artifactView { lenient(true) }.files.files
            }
        }
    }
}
