class Eca < Formula
  desc "Editor Code Assistant (ECA) - AI pair programming capabilities agnostic of editor"
  homepage "https://github.com/editor-code-assistant/eca"
  version "0.183.0"

  option "with-dynamic", "Installs the not static binary."

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/editor-code-assistant/eca/releases/download/0.183.0/eca-native-macos-aarch64.zip"
      sha256 "6b4d1bc40e89a0cb64bfc4d0bb88b2c9595563d8f76b64ed7c62600ce2ef82ae"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.183.0/eca-native-macos-amd64.zip"
      sha256 "bad0b06ab46817189a3f2fe494eaf1351c4d0388ab460f9b309813a17afc599d"
    end
  elsif OS.linux?
    if build.with? "dynamic"
      url "https://github.com/editor-code-assistant/eca/releases/download/0.183.0/eca-native-linux-amd64.zip"
      sha256 "9822e1f97ad6442da1e9c887acc99569c584e5299b4108fd3b981076cf11f90e"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.183.0/eca-native-static-linux-amd64.zip"
      sha256 "2aeb6b192306263f3030a6a80a8bfc08e8252f9a26bef48960e7be3ed8b55847"
    end
  end

  def install
    bin.install "eca"
  end
end

