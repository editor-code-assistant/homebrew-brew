class Eca < Formula
  desc "Editor Code Assistant (ECA) - AI pair programming capabilities agnostic of editor"
  homepage "https://github.com/editor-code-assistant/eca"
  version "0.176.0"

  option "with-dynamic", "Installs the not static binary."

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/editor-code-assistant/eca/releases/download/0.176.0/eca-native-macos-aarch64.zip"
      sha256 "6df05b6c98d72bdd1ae5eda6aacfba268955eee6015a9267b090d2f17a1f18aa"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.176.0/eca-native-macos-amd64.zip"
      sha256 "1c51f513593499ac001e27a02233a9a06b17e431f649950feb557110aaa706a6"
    end
  elsif OS.linux?
    if build.with? "dynamic"
      url "https://github.com/editor-code-assistant/eca/releases/download/0.176.0/eca-native-linux-amd64.zip"
      sha256 "76cad12e904709c0a9c6fa19b41728890bd960099d46bc2ee147e53e78a614ad"
    else
      url "https://github.com/editor-code-assistant/eca/releases/download/0.176.0/eca-native-static-linux-amd64.zip"
      sha256 "0e1445d4cb08501970e94d1f633e6eda9c09e55b994a28f3148f981b6ddfa334"
    end
  end

  def install
    bin.install "eca"
  end
end

