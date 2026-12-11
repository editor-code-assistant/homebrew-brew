class Eca < Formula
  desc "Editor Code Assistant (ECA) - AI pair programming capabilities agnostic of editor"
  homepage "https://github.com/editor-code-assistant/eca"
  version "0.179.0"

  option "with-dynamic", "Installs the not static binary."

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/editor-code-assistant/eca/releases/download/0.179.0/eca-native-macos-aarch64.zip"
      sha256 "185313e34f51468b9bd94b4889795394f425fe21f8ec975f9738f2221225e860"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.179.0/eca-native-macos-amd64.zip"
      sha256 "4efde803c86b83b5c6e46a0d1112c9860d3551412cbbe4ad2a823ff7cbf09e7e"
    end
  elsif OS.linux?
    if build.with? "dynamic"
      url "https://github.com/editor-code-assistant/eca/releases/download/0.179.0/eca-native-linux-amd64.zip"
      sha256 "d2198290ca1f00812f2b3db41f023b1ff97aab736d5df74905e92bbe78d9431b"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.179.0/eca-native-static-linux-amd64.zip"
      sha256 "923cd97e3de94b7d143ad420015314ed5fbdff94522e1eeb89336e2552ff95d0"
    end
  end

  def install
    bin.install "eca"
  end
end

