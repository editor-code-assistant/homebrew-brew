class Eca < Formula
  desc "Editor Code Assistant (ECA) - AI pair programming capabilities agnostic of editor"
  homepage "https://github.com/editor-code-assistant/eca"
  version "0.184.2"

  option "with-dynamic", "Installs the not static binary."

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/editor-code-assistant/eca/releases/download/0.184.2/eca-native-macos-aarch64.zip"
      sha256 "d4b7d4991210f245df06fb052d61a0895ae1ab0b6097ff2ab247d59bd496eeb1"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.184.2/eca-native-macos-amd64.zip"
      sha256 "4f15569489d103c3b2846c97a4747a33b7982144f64c20e41ffd362a2f8a8118"
    end
  elsif OS.linux?
    if build.with? "dynamic"
      url "https://github.com/editor-code-assistant/eca/releases/download/0.184.2/eca-native-linux-amd64.zip"
      sha256 "bef0e2ba5700169183d743101a49f2379d32de1da3e38c1c8edddf2e6681005c"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.184.2/eca-native-static-linux-amd64.zip"
      sha256 "4a96c38772506eded32b2c990a526cd435cf5464d48006e06e21a3a89b682511"
    end
  end

  def install
    bin.install "eca"
  end
end

