{
  lib,
  buildGo127Module,
  fetchFromGitHub,
}:
buildGo127Module (finalAttrs: {
  pname = "shopware-lsp";
  version = "0.1.2";

  src = fetchFromGitHub {
    owner = "shopware";
    repo = "shopware-lsp";
    tag = finalAttrs.version;
    hash = "sha256-AGrWXkIiCbFPBofiw4Vz7MHN4bISoq1nTTHSFKKHLdk=";
  };

  proxyVendor = true;
  vendorHash = "sha256-i9OTmh3eGIZTsyKBcNjLa1swKo7IpDszUfXgmyUeyug=";

  ldflags = [
    "-s"
    "-w"
    "-X 'github.com/shopware/shopware-lsp/cmd.version=${finalAttrs.version}'"
  ];

  meta = {
    description = "LSP for Shopware 6";
    mainProgram = "shopware-lsp";
    homepage = "https://github.com/shopware/shopware-lsp";
    license = lib.licenses.mit;
    changelog = "${finalAttrs.meta.homepage}/releases/tag/${finalAttrs.version}";
  };
})
