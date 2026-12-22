class Eca < Formula
  desc "Editor Code Assistant (ECA) - AI pair programming capabilities agnostic of editor"
  homepage "https://github.com/editor-code-assistant/eca"
  version "0.184.0"

  option "with-dynamic", "Installs the not static binary."

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/editor-code-assistant/eca/releases/download/0.184.0/eca-native-macos-aarch64.zip"
      sha256 "8fbe09e77517e12c00abd77b81da49d0a7844016f116b991520453077fe60371"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.184.0/eca-native-macos-amd64.zip"
      sha256 "f2397b2ddc51e13e38b503275ba67fd81c437ccda22d7e4384641bc34c2b13a1"
    end
  elsif OS.linux?
    if build.with? "dynamic"
      url "https://github.com/editor-code-assistant/eca/releases/download/0.184.0/eca-native-linux-amd64.zip"
      sha256 "3f2951a0a2e4acac1ef96914985a53c0f966d9c47feb6cceaf22a27b0888fe60"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.184.0/eca-native-static-linux-amd64.zip"
      sha256 "fb1dfba72fc4d5eac086afda068fb7e54646805eed614f58f42a0c2b34e3d4a6"
    end
  end

  def install
    bin.install "eca"
  end
end

