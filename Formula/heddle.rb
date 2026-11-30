# Erzeugt von scripts/update-formula.sh im heddle-Repo (Vorlage:
# packaging/homebrew/heddle.rb.in). Nicht von Hand ändern.

class Heddle < Formula
  desc "Ticket system for agentic work"
  homepage "https://github.com/thilob97/heddle"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thilob97/heddle/releases/download/v0.5.1/" \
          "heddle_v0.5.1_darwin_arm64.tar.gz"
      sha256 "fdcb88388c72f828b82153954b7799b0f3a0da39ad42909b31aeaeda1ac01d92"
    end

    on_intel do
      url "https://github.com/thilob97/heddle/releases/download/v0.5.1/" \
          "heddle_v0.5.1_darwin_amd64.tar.gz"
      sha256 "988cc74a30e024ee7ad6694617d52a9a0a73519f59b3166be5313b6ad662283d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thilob97/heddle/releases/download/v0.5.1/" \
          "heddle_v0.5.1_linux_arm64.tar.gz"
      sha256 "9f4f024b11bde3ebe047181b387f3a4729ebe6274e3f1ecaa34ec42d5fd55409"
    end

    on_intel do
      url "https://github.com/thilob97/heddle/releases/download/v0.5.1/" \
          "heddle_v0.5.1_linux_amd64.tar.gz"
      sha256 "43d81272e8a0c1c419f991440009e1286c6b4f257f99bf5be01f38be3eaca845"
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
