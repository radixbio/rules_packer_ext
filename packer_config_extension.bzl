load("@rules_packer//:packer_config.bzl", "packer_configure")

config = tag_class(attrs = {
    "packer_version": attr.string(
        mandatory = True,
    ),
    "qemu_version": attr.string(
        default = "7.2.0",
    ),
    "global_substitutions": attr.string_dict(),
    "linux_substitutions": attr.string_dict(),
    "macos_substitutions": attr.string_dict(),
    "windows_substitutions": attr.string_dict(),
    "debug": attr.bool(
        default = False,
    ),
})

def _packer_config_impl(module_ctx):
    for mod in module_ctx.modules:
        if not mod.is_root:
            continue
        for config_tag in mod.tags.config:
            packer_configure(
                packer_version = config_tag.packer_version,
                qemu_version = config_tag.qemu_version,
                global_substitutions = config_tag.global_substitutions,
                linux_substitutions = config_tag.linux_substitutions,
                macos_substitutions = config_tag.macos_substitutions,
                windows_substitutions = config_tag.windows_substitutions,
                debug = config_tag.debug,
            )

packer_config_extension = module_extension(
    implementation = _packer_config_impl,
    tag_classes = {"config": config},
)
