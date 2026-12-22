class Eca < Formula
  desc "Editor Code Assistant (ECA) - AI pair programming capabilities agnostic of editor"
  homepage "https://github.com/editor-code-assistant/eca"
  version "0.184.1"

  option "with-dynamic", "Installs the not static binary."

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/editor-code-assistant/eca/releases/download/0.184.1/eca-native-macos-aarch64.zip"
      sha256 "e0d6e53ff28df28407d3d4a6bf5567d21738828aa8fa525024283979e346b579"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.184.1/eca-native-macos-amd64.zip"
      sha256 "4b751b0b40e91e5adeb7dec4129b5dd0c3bfb96e647307956a02119030316c2c"
    end
  elsif OS.linux?
    if build.with? "dynamic"
      url "https://github.com/editor-code-assistant/eca/releases/download/0.184.1/eca-native-linux-amd64.zip"
      sha256 "2f6a4246088d344f9bd3d5e1cc942c785a15716aea9e68739ad472b32d7ffc91"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.184.1/eca-native-static-linux-amd64.zip"
      sha256 "621f420ba56edf2d5cfff41a8fc9e12a4800be22ff55b1952991602576b83f50"
    end
  end

  def install
    bin.install "eca"
  end
end

