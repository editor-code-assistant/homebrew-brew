class Eca < Formula
  desc "Editor Code Assistant (ECA) - AI pair programming capabilities agnostic of editor"
  homepage "https://github.com/editor-code-assistant/eca"
  version "0.178.0"

  option "with-dynamic", "Installs the not static binary."

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/editor-code-assistant/eca/releases/download/0.178.0/eca-native-macos-aarch64.zip"
      sha256 "ce18047fbbc3687f714d494f5e50c7f90ce1010000890e21c324a2efc389f386"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.178.0/eca-native-macos-amd64.zip"
      sha256 "b14509e61f7e5eabaca303d5c25d0ca7d5e68d37497f27efa55cac8ebbd58c00"
    end
  elsif OS.linux?
    if build.with? "dynamic"
      url "https://github.com/editor-code-assistant/eca/releases/download/0.178.0/eca-native-linux-amd64.zip"
      sha256 "a8fc3a889015ff82e71518d9c076267e8584e85241e14cbdd23f9ae33c588a43"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.178.0/eca-native-static-linux-amd64.zip"
      sha256 "7101f724cefac15c87651b88a38d24fefb10de8bbd3fcd30a0dfebb7f541ecce"
    end
  end

  def install
    bin.install "eca"
  end
end

