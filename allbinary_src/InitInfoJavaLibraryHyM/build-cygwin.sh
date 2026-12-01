#!/usr/bin/env bash
# Hy check of the converted project, run by the exec plugin of its pom (PlannedLanguagePomBuildUpdater Hy). HyBuildCheck
# (Java) puts the runtime (J2SEForHyLibraryHyM), the dependency projects (the unpacked META-INF/hy of the dependency jars,
# then the pom dependencies found in the Hy roots like the Python build.py, optional ones too) and this project in one
# tree, then CPython with Hy (allbinary_hy.jr_check_main of the runtime) compiles every project module (Hy to the Python
# AST, then Python compile), imports it (module code and class bodies run) and checks that the names its functions use
# resolve; the project sources are copied to META-INF/hy.
# Arguments (PlannedLanguagePomBuildUpdater): sourceDir outputDir objectDir dependencyDir runtimeDir python hyFolder artifactId failOnError
# Environment: HY_CHECK (the checker source), HY_CHECK_CLASSES (a compiled checker folder, used when given), HY_CHECK_ROOT,
# HY_KEEP_CHECK (see HyBuildCheck).
CHECK="${HY_CHECK:-G:/mnt/bc/mydev/work/allbinary_src/JavaAsXmlToLanguageLibraryM/planned_language_build/hy/HyBuildCheck.java}"
[ -n "${5:-}" ] && export HY_RUNTIME="$5"
[ -n "${6:-}" ] && export HY_PYTHON="$6"
[ -n "${7:-}" ] && export HY_PATH="$7"
ARGS=("$1" "$2" true "${9:-true}")
[ -n "${4:-}" ] && ARGS+=("$4")
if [ -n "${HY_CHECK_CLASSES:-}" ]; then
    exec java -cp "$HY_CHECK_CLASSES" HyBuildCheck "${ARGS[@]}"
fi
exec java "$CHECK" "${ARGS[@]}"
