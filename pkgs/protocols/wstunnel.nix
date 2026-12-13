{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:
buildGoModule (finalAttrs: {
  pname = "windscribe-wstunnel";
  version = "1.0.7";
  src = fetchFromGitHub {
    owner = "Windscribe";
    repo = "wstunnel";
    rev = "v${finalAttrs.version}";
    hash = "sha256-m1vy6yQKE4PSAcYRvHIz0f3Mc08NB9OdZwhB0zk0LjA=";
  };
  vendorHash = "sha256-sl1QKXijUj/uM+3fOuufFQH0+X8I07UVTEOSPteNDYQ=";
  subPackages = [ "." ];
  ldflags = [
    "-s"
    "-w"
  ];
  meta = {
    description = "Tunnel proxy to wrap OpenVPN TCP traffic into websocket or regular TCP traffic as a means to bypass OpenVPN blocks";
    homepage = "https://github.com/Windscribe/wstunnel";
    license = lib.licenses.gpl3Only;
    maintainers = [
      (import ../../maintainers.nix).varmisanth
    ];
    mainProgram = "wstunnel";
    platforms = lib.platforms.unix;
  };
})
