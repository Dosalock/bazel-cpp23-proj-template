load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")

def _non_bcr_deps_impl(ctx):
    # EnTT
    http_archive(
        name = "entt",
        build_file = "//third_party:entt.BUILD",
        strip_prefix = "entt-3.16.0",
        integrity = "sha256-fXtAN7c3mSNCBJ/6sU8i+hAkPgFmT4w6BleqJHrFL3E=",
        urls = ["https://github.com/skypjack/entt/archive/refs/tags/v3.16.0.tar.gz"],
    )

    # Raylib
    http_archive(
        name = "raylib",
        build_file = "//third_party:raylib.BUILD",
        strip_prefix = "raylib-5.0",
        integrity = "sha256-mPBJueoqnEChTk5UPu6hp+wwkOvc0ynEyiz5i8l5NII=",
        urls = ["https://github.com/raysan5/raylib/archive/refs/tags/5.0.tar.gz"],
    )

    # rlImGui
    http_archive(
        name = "rlimgui",
        build_file = "//third_party:rlimgui.BUILD",
        strip_prefix = "rlImGui-main",
        integrity = "sha256-ZHgrCW1wxbgT02jblglmyTLMh2eaGPGWYoxfPHA9XBU=",
        urls = ["https://github.com/raylib-extras/rlImGui/archive/refs/heads/main.zip"],
    )

non_bcr_deps = module_extension(implementation = _non_bcr_deps_impl)