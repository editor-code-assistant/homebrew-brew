class Eca < Formula
  desc "Editor Code Assistant (ECA) - AI pair programming capabilities agnostic of editor"
  homepage "https://github.com/editor-code-assistant/eca"
  version "0.177.0"

  option "with-dynamic", "Installs the not static binary."

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/editor-code-assistant/eca/releases/download/0.177.0/eca-native-macos-aarch64.zip"
      sha256 "1ecaffea28e547e5f00f81338ba8c41c7cfd5ca0791baca8b1ea196a0c9e5179"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.177.0/eca-native-macos-amd64.zip"
      sha256 "21e2fba9e18ac3339c496a1f88554b1c9070a03a37ec026e6e96dba5cec96ae9"
    end
  elsif OS.linux?
    if build.with? "dynamic"
      url "https://github.com/editor-code-assistant/eca/releases/download/0.177.0/eca-native-linux-amd64.zip"
      sha256 "eec88614082ef389d85716e0bd056b2658450721f365dcd31a799269baae366a"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.177.0/eca-native-static-linux-amd64.zip"
      sha256 "12ea86e1f006959870c8246cdfe5f96f82fcb0c71d6eb258ccb3f2b23757c3d2"
    end
  end

  def install
    bin.install "eca"
  end
end

