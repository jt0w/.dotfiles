# This is AI generated, so please be aware of this, but it should work.
# I use Chris ASR for all of my speech recognition because it's really fast in combination with the Cohere transcribe 2.0 nano model.
{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:
stdenv.mkDerivation rec {
  pname = "crispasr";
  version = "0.8.59"; # check the releases page

  src = fetchurl {
    url = "https://github.com/CrispStrobe/CrispASR/releases/download/v${version}/crispasr-linux-x86_64.tar.gz";
    hash = "sha256-FMDBeipn8gSLA/BJRRkI3EutxHukhx36QbDIrJEXeQA=";
  };

  sourceRoot = ".";
  nativeBuildInputs = [autoPatchelfHook];
  buildInputs = [stdenv.cc.cc.lib];

  installPhase = ''
    mkdir -p $out/opt $out/bin
    cp -r . $out/opt/
    ln -s "$(find $out/opt -type f -name crispasr -print -quit)" $out/bin/crispasr
  '';
}
