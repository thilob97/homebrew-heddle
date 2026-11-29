# Erzeugt von scripts/update-formula.sh im heddle-Repo (Vorlage:
# packaging/homebrew/heddle.rb.in). Nicht von Hand ändern.

class Heddle < Formula
  desc "Ticket system for agentic work"
  homepage "https://github.com/thilob97/heddle"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thilob97/heddle/releases/download/v0.5.0/" \
          "heddle_v0.5.0_darwin_arm64.tar.gz"
      sha256 "6a3e9bb87ec11d1af68c647b1113155d39e94f0725e8da7b2a857f657c9432b5"
    end

    on_intel do
      url "https://github.com/thilob97/heddle/releases/download/v0.5.0/" \
          "heddle_v0.5.0_darwin_amd64.tar.gz"
      sha256 "033a5c67059aae13e12d417bf8d6791a0b262b1331b7a6b5aa36c38751fd53f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thilob97/heddle/releases/download/v0.5.0/" \
          "heddle_v0.5.0_linux_arm64.tar.gz"
      sha256 "fee576d64f8006cb19ca4cd29fec01bb60e71535c27fe3cde5387ea098a15894"
    end

    on_intel do
      url "https://github.com/thilob97/heddle/releases/download/v0.5.0/" \
          "heddle_v0.5.0_linux_amd64.tar.gz"
      sha256 "6c235c48e6e46b70ab8d6f96888d86829f0e417a4c914e43cce5bfd1a4ebe8d3"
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
