{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:
buildGoModule (finalAttrs: {
  pname = "ctrld";
  version = "1.5.9";
  src = fetchFromGitHub {
    owner = "Control-D-Inc";
    repo = "ctrld";
    rev = "v${finalAttrs.version}";
    hash = "sha256-RVhVsbknqS3AZ8hoQZoCWPZrKgkKQt1WIUIR8LiEmoo=";
  };
  vendorHash = "sha256-Ung1Kp2qlZlyDI+nY/apRl6l85HzOYBr9IovlKgZQY0=";
  subPackages = [ "cmd/ctrld" ];
  ldflags = [
    "-s"
    "-w"
  ];
  meta = {
    description = "Highly configurable, multi-protocol DNS forwarding proxy";
    homepage = "https://github.com/Control-D-Inc/ctrld";
    license = lib.licenses.mit;
    maintainers = [
      (import ../../maintainers.nix).varmisanth
    ];
    mainProgram = "ctrld";
    platforms = lib.platforms.unix;
  };
})
