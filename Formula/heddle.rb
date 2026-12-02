# Erzeugt von scripts/update-formula.sh im heddle-Repo (Vorlage:
# packaging/homebrew/heddle.rb.in). Nicht von Hand ändern.

class Heddle < Formula
  desc "Ticket system for agentic work"
  homepage "https://github.com/thilob97/heddle"
  version "0.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thilob97/heddle/releases/download/v0.7.1/" \
          "heddle_v0.7.1_darwin_arm64.tar.gz"
      sha256 "8078b771daada470970f17ac990a6059e9f4ddb984d854ae71eb28f96ecb2526"
    end

    on_intel do
      url "https://github.com/thilob97/heddle/releases/download/v0.7.1/" \
          "heddle_v0.7.1_darwin_amd64.tar.gz"
      sha256 "c5c691e880ab7fedb12994db7ec9b27940865cdb19f54cf833bfb77567dff889"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thilob97/heddle/releases/download/v0.7.1/" \
          "heddle_v0.7.1_linux_arm64.tar.gz"
      sha256 "7235cd63eec362dd699697281add00fea6ce80ec570cab2993eac57da75393e7"
    end

    on_intel do
      url "https://github.com/thilob97/heddle/releases/download/v0.7.1/" \
          "heddle_v0.7.1_linux_amd64.tar.gz"
      sha256 "8f3c008974a2eda93392763d9ebc6e0a2cd83e0b3379a9e79d3e501de7eaee5b"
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
