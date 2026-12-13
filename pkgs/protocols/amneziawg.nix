{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:
buildGoModule (finalAttrs: {
  pname = "amneziawg-go";
  version = "3.1.20260828";
  src = fetchFromGitHub {
    owner = "amnezia-vpn";
    repo = "amneziawg-go";
    rev = "v${finalAttrs.version}";
    hash = "sha256-vZb72SA+6v8FXZX247K05yiVEBWpLqAAIyw6bEE4eUQ=";
  };
  vendorHash = "sha256-Y2dCwlKMVLrkzDcNKyCPxFJwMbCA2mQKkakvzwbamCY=";
  subPackages = [ "." ];
  doCheck = false;
  ldflags = [
    "-s"
    "-w"
  ];
  meta = {
    description = "AmneziaWG VPN protocol";
    homepage = "https://github.com/amnezia-vpn/amneziawg-go";
    license = lib.licenses.mit;
    maintainers = [
      (import ../../maintainers.nix).varmisanth
    ];
    mainProgram = "amneziawg-go";
    platforms = lib.platforms.unix;
  };
})
