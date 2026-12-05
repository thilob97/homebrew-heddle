# Erzeugt von scripts/update-formula.sh im heddle-tui-Repo (Vorlage:
# packaging/homebrew/heddle-tui.rb.in). Nicht von Hand ändern.

class HeddleTui < Formula
  desc "Terminal UI for heddle"
  homepage "https://github.com/thilob97/heddle-tui"
  version "0.1.0"
  license "MIT"

  depends_on "heddle"

  on_macos do
    on_arm do
      url "https://github.com/thilob97/heddle-tui/releases/download/v0.1.0/" \
          "heddle-tui_v0.1.0_darwin_arm64.tar.gz"
      sha256 "acf8601127fabb76211980db6cee6d85d8e063997f30dddf0cb5a2ab1384bd31"
    end

    on_intel do
      url "https://github.com/thilob97/heddle-tui/releases/download/v0.1.0/" \
          "heddle-tui_v0.1.0_darwin_amd64.tar.gz"
      sha256 "e3fe3989e8b8a8105df8cfdf3ed8b9f25ac1f932d2333ca2068784b3c2c6ddcd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thilob97/heddle-tui/releases/download/v0.1.0/" \
          "heddle-tui_v0.1.0_linux_arm64.tar.gz"
      sha256 "029b17dd86bae2ec8ddbfb39a98d89764603562602026a890fa51a1c8db69e9b"
    end

    on_intel do
      url "https://github.com/thilob97/heddle-tui/releases/download/v0.1.0/" \
          "heddle-tui_v0.1.0_linux_amd64.tar.gz"
      sha256 "09e29e9a89bc8a5ee8a709489d547b6ecf695340057ced46c4a1fcedb08d7e5a"
    end
  end

  def install
    bin.install "heddle-tui"
  end

  def caveats
    <<~EOS
      heddle-tui liest und schreibt nur über die heddle-CLI:
        heddle --version   # benötigt mindestens v0.8.0
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heddle-tui --version")
  end
end
