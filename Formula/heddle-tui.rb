# Erzeugt von scripts/update-formula.sh im heddle-tui-Repo (Vorlage:
# packaging/homebrew/heddle-tui.rb.in). Nicht von Hand ändern.

class HeddleTui < Formula
  desc "Terminal UI for heddle"
  homepage "https://github.com/thilob97/heddle-tui"
  version "0.1.1"
  license "MIT"

  depends_on "heddle"

  on_macos do
    on_arm do
      url "https://github.com/thilob97/heddle-tui/releases/download/v0.1.1/" \
          "heddle-tui_v0.1.1_darwin_arm64.tar.gz"
      sha256 "e02b6b5f1eca8d8526c394f2e3d847602da394832a959d6c23db63ef1107c951"
    end

    on_intel do
      url "https://github.com/thilob97/heddle-tui/releases/download/v0.1.1/" \
          "heddle-tui_v0.1.1_darwin_amd64.tar.gz"
      sha256 "8c72517133f92e76dc36226c47f81da76d2792ce163c65f302924b7b667c95a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thilob97/heddle-tui/releases/download/v0.1.1/" \
          "heddle-tui_v0.1.1_linux_arm64.tar.gz"
      sha256 "1fde2e94b1a50fece8e8b83fad087c517205bc0ab4236f13e9d0e293a178308f"
    end

    on_intel do
      url "https://github.com/thilob97/heddle-tui/releases/download/v0.1.1/" \
          "heddle-tui_v0.1.1_linux_amd64.tar.gz"
      sha256 "98b2cec0d4c848e8c978c34a1b101707e2294ab870d396de16b3882ab638bb79"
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
