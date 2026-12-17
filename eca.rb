class Eca < Formula
  desc "Editor Code Assistant (ECA) - AI pair programming capabilities agnostic of editor"
  homepage "https://github.com/editor-code-assistant/eca"
  version "0.182.0"

  option "with-dynamic", "Installs the not static binary."

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/editor-code-assistant/eca/releases/download/0.182.0/eca-native-macos-aarch64.zip"
      sha256 "ab5f5ebd8178d57335f31c4da8768f6f28d37d0a13a16b25eb4aa016dc50746f"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.182.0/eca-native-macos-amd64.zip"
      sha256 "8078a64dc79ede133e05ff989c45b9361d48805293cbf34459940cc4f793e56e"
    end
  elsif OS.linux?
    if build.with? "dynamic"
      url "https://github.com/editor-code-assistant/eca/releases/download/0.182.0/eca-native-linux-amd64.zip"
      sha256 "c47db4776e3ec70680a3cf6b5f406eaf7031a30165bfa74709ab0755472f4846"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.182.0/eca-native-static-linux-amd64.zip"
      sha256 "a5249bdf8594a35ea3207ea11ac28133f2d781183bfc185368f9ec053f087016"
    end
  end

  def install
    bin.install "eca"
  end
end

