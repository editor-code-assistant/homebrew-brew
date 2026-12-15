class Eca < Formula
  desc "Editor Code Assistant (ECA) - AI pair programming capabilities agnostic of editor"
  homepage "https://github.com/editor-code-assistant/eca"
  version "0.180.0"

  option "with-dynamic", "Installs the not static binary."

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/editor-code-assistant/eca/releases/download/0.180.0/eca-native-macos-aarch64.zip"
      sha256 "3ac9196477735b31f5cf5d79ac9c9038bcba8f4008b67d32a72750b65afa0e1a"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.180.0/eca-native-macos-amd64.zip"
      sha256 "bd2c99f2e0e96dc6e3ced1d6a723599f27da89e6f280c3939fd35183ae641cb2"
    end
  elsif OS.linux?
    if build.with? "dynamic"
      url "https://github.com/editor-code-assistant/eca/releases/download/0.180.0/eca-native-linux-amd64.zip"
      sha256 "f20b0291e515d17619e33e16f1d01f05c1eac4f64f78cc7c4a26e223d92b10b6"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.180.0/eca-native-static-linux-amd64.zip"
      sha256 "29537ab1bc0c8b2d920ed1c095154670f71067743dfa4ae7ead96d4e1d639e7c"
    end
  end

  def install
    bin.install "eca"
  end
end

