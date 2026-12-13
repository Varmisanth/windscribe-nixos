{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  libcap_ng,
  libnl,
  lz4,
  lzo,
  pkg-config,
  python3,
  windscribeOpenssl,
  windscribePkcs11helper,
}:
stdenv.mkDerivation {
  pname = "windscribe-openvpn";
  version = "2.7.7";
  src = fetchFromGitHub {
    owner = "OpenVPN";
    repo = "openvpn";
    rev = "85f07f7b784009adf90129b3854c5b742ca3cef9";
    hash = "sha256-yFnNtMf8uEtKYEDxIBzhmqYXX7phEM/MYwXrI3WNvP8=";
  };
  patches = [
    ./anti-censorship.patch
    ./anti-censorship-amnezia-jc.patch
    ./anti-censorship-junk-first.patch
    ./ws-directive-policy.patch
    ./openvpn-targets.patch
  ];
  nativeBuildInputs = [
    cmake
    pkg-config
    python3
  ];
  buildInputs = [
    libcap_ng
    libnl
    lz4
    lzo
    windscribeOpenssl
    windscribePkcs11helper
  ];
  cmakeFlags = [
    "-DUNSUPPORTED_BUILDS=true"
  ];
  meta = {
    description = "Open source VPN daemon";
    homepage = "https://github.com/OpenVPN/openvpn";
    license = lib.licenses.gpl2Only;
    maintainers = [
      (import ../../maintainers.nix).varmisanth
    ];
    mainProgram = "openvpn";
    platforms = lib.platforms.linux;
  };
}
