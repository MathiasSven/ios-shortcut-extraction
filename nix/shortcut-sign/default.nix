{
  stdenv,
  fetchurl,
  autoPatchelfHook,
  libplist,
  libz,
  openssl,
}:

stdenv.mkDerivation (finalAttrs: {
  name = "shortcut-sign";
  version = "1.0.0-beta.5";

  nativeBuildInputs = [
    autoPatchelfHook
  ];

  buildInputs = [
    libplist
    libz
    openssl
  ];

  src = fetchurl {
    url = "https://github.com/0xilis/shortcut-sign/releases/download/v${finalAttrs.version}/shortcut-sign-linux-x86_64";
    hash = "sha256-XX7M14solA0BCPgn1EL7UnXQAZH8KfKQfpJgUAt0OUA=";
  };

  dontUnpack = true;

  installPhase = ''
    runHook preInstall
    install -Dm755 $src $out/bin/shortcut-sign
    runHook postInstall
  '';

  meta = {
    mainProgram = "shortcut-sign";
  };
})
