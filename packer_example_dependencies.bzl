load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_file")

def _packer_example_vms_impl(module_ctx):
    http_file(
        name = "ubuntu18046_x64",
        sha256 = "f5cbb8104348f0097a8e513b10173a07dbc6684595e331cb06f93f385d0aecf6",
        urls = ["http://cdimage.ubuntu.com/ubuntu/releases/18.04/release/ubuntu-18.04.6-server-amd64.iso"],
    )

packer_example_vms = module_extension(
    implementation = _packer_example_vms_impl,
)
