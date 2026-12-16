class Eca < Formula
  desc "Editor Code Assistant (ECA) - AI pair programming capabilities agnostic of editor"
  homepage "https://github.com/editor-code-assistant/eca"
  version "0.181.0"

  option "with-dynamic", "Installs the not static binary."

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/editor-code-assistant/eca/releases/download/0.181.0/eca-native-macos-aarch64.zip"
      sha256 "948f5521b8fe76328688974d96e4f7563d96d5012ed5d46a0e7ea992760e2df9"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.181.0/eca-native-macos-amd64.zip"
      sha256 "ab39a620e400602d25b47ac46fbdc134068d1bfe754072c7b86670c1b25ee541"
    end
  elsif OS.linux?
    if build.with? "dynamic"
      url "https://github.com/editor-code-assistant/eca/releases/download/0.181.0/eca-native-linux-amd64.zip"
      sha256 "4d1e5ca92d83be6310fb9e2be7a7cf3247391c2950a6d2d7537a169d7262285f"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.181.0/eca-native-static-linux-amd64.zip"
      sha256 "e0ec09b32f1eb6d077f2976d3a82a43e270fe80b0f2f177d91680676550da5fc"
    end
  end

  def install
    bin.install "eca"
  end
end

