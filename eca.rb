class Eca < Formula
  desc "Editor Code Assistant (ECA) - AI pair programming capabilities agnostic of editor"
  homepage "https://github.com/editor-code-assistant/eca"
  version "0.177.1"

  option "with-dynamic", "Installs the not static binary."

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/editor-code-assistant/eca/releases/download/0.177.1/eca-native-macos-aarch64.zip"
      sha256 "016b45559a94d6117900d513ab73d0536ce464669f6b8a588ae8eccc65821ad6"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.177.1/eca-native-macos-amd64.zip"
      sha256 "1cab8e6fc2bd9af268fb1b100c0effa551aa8e1b0933cd1336b548199b9eff16"
    end
  elsif OS.linux?
    if build.with? "dynamic"
      url "https://github.com/editor-code-assistant/eca/releases/download/0.177.1/eca-native-linux-amd64.zip"
      sha256 "66c045219fbbbdc9cb7b20dcfe2109de099b25b51bb5ac5e3ff243cdc93110fc"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.177.1/eca-native-static-linux-amd64.zip"
      sha256 "e51df73979bb7ccef1de14e463afb61d5d0d3e460d15d511f0103ba847d324b4"
    end
  end

  def install
    bin.install "eca"
  end
end

