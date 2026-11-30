# Erzeugt von scripts/update-formula.sh im heddle-Repo (Vorlage:
# packaging/homebrew/heddle.rb.in). Nicht von Hand ändern.

class Heddle < Formula
  desc "Ticket system for agentic work"
  homepage "https://github.com/thilob97/heddle"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thilob97/heddle/releases/download/v0.6.0/" \
          "heddle_v0.6.0_darwin_arm64.tar.gz"
      sha256 "c027dd5daa6c4643d1a6ced9a1a19744332ecc93182b6ce35c956a360773189b"
    end

    on_intel do
      url "https://github.com/thilob97/heddle/releases/download/v0.6.0/" \
          "heddle_v0.6.0_darwin_amd64.tar.gz"
      sha256 "bc82f2e45ada9ba44276ddbb1026be2c11d276a7ee236cbb34c15e212fb2999b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thilob97/heddle/releases/download/v0.6.0/" \
          "heddle_v0.6.0_linux_arm64.tar.gz"
      sha256 "38caa7324eea0017168780206391780e393eecd9099d11057e28f2f798b625b1"
    end

    on_intel do
      url "https://github.com/thilob97/heddle/releases/download/v0.6.0/" \
          "heddle_v0.6.0_linux_amd64.tar.gz"
      sha256 "2154851ce24d4ccb51f9293b810f1893c4fc6424750ebf3e3acd1860d62c4031"
    end
  end

  def install
    bin.install "heddle"
  end

  def caveats
    <<~EOS
      Den Wächter richtet jede Benutzerin selbst ein:
        heddle tick --install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heddle --version")
  end
end
