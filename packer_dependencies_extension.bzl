load("//:packer_dependencies.bzl", "packer_dependencies")

def _packer_dependencies_impl(module_ctx):
    packer_dependencies()

packer_dependencies_extension = module_extension(
    implementation = _packer_dependencies_impl,
)
