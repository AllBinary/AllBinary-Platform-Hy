#!/usr/bin/env bash
# Hy check of the converted project, run by the exec plugin of its pom (PlannedLanguagePomBuildUpdater Hy). HyBuildCheck
# (Java) puts the dependency module files (the Hy projects of the module's Maven class path, found by artifactId in the Hy
# roots; a file several projects have comes from the copy Java would load: java-classpath-order.txt of the module), the
# runtime J2SEForHyLibraryHyM and this project in one tree, then CPython with Hy (allbinary_hy.jr_check_main of the runtime)
# compiles every project module, imports it, checks the names its functions use and runs every pending static initializer
# (a Java exception is reported and reset, a Python error fails); the project sources are copied to META-INF/hy.
# Arguments (PlannedLanguagePomBuildUpdater + HyPomClasspathArgumentAdder): sourceDir outputDir objectDir dependencyDir
# runtimeDir python hyFolder artifactId failOnError --maven-classpath classpath
# (Hy s1: the merged unpack folder dependencyDir is no longer a dependency source: the Maven class path decides.)
# Environment: HY_CHECK (the checker source), HY_CHECK_CLASSES (a compiled checker folder, used when given), HY_CHECK_ROOT,
# HY_CHECK_RUNTIME, HY_KEEP_CHECK (see HyBuildCheck).
CHECK="${HY_CHECK:-G:/mnt/bc/mydev/work/allbinary_src/JavaAsXmlToLanguageLibraryM/planned_language_build/hy/HyBuildCheck.java}"
[ -n "${6:-}" ] && export HY_PYTHON="$6"
[ -n "${7:-}" ] && export HY_PATH="$7"
ARGS=("$1" "$2" true "${9:-true}")
if [ "${10:-}" = "--maven-classpath" ]; then
    ARGS+=(--maven-classpath "${11:-}")
else
    echo "Hy check: no --maven-classpath argument (pom without HyPomClasspathArgumentAdder)" >&2
    exit 1
fi
if [ -n "${HY_CHECK_CLASSES:-}" ]; then
    exec java -cp "$HY_CHECK_CLASSES" HyBuildCheck "${ARGS[@]}"
fi
exec java "$CHECK" "${ARGS[@]}"
