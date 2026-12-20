load("@bazel_tools//tools/build_defs/repo:jvm.bzl", "jvm_maven_import_external")

def __setup_bzlmodrio_pathplannerlib_java_dependencies(mctx):
    jvm_maven_import_external(
        name = "com_pathplanner_lib_pathplannerlib_java",
        artifact = "com.pathplanner.lib:PathplannerLib-java:2027.0.0-alpha-4.1",
        artifact_sha256 = "cd75fc9a0d8a963eb98f5f18a2bd0ed1aee5ddcfa5efad2755fed9670441af16",
        server_urls = ["https://3015rangerrobotics.github.io/pathplannerlib/repo"],
    )

    return mctx.extension_metadata(
        reproducible = True,
    )

setup_bzlmodrio_pathplannerlib_java_dependencies = module_extension(
    __setup_bzlmodrio_pathplannerlib_java_dependencies,
)
