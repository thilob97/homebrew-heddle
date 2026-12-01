# Erzeugt von scripts/update-formula.sh im heddle-Repo (Vorlage:
# packaging/homebrew/heddle.rb.in). Nicht von Hand ändern.

class Heddle < Formula
  desc "Ticket system for agentic work"
  homepage "https://github.com/thilob97/heddle"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thilob97/heddle/releases/download/v0.7.0/" \
          "heddle_v0.7.0_darwin_arm64.tar.gz"
      sha256 "02763613f8c82d69ec5bc361a17c6d6c9a76e71719f37a60b4045efddcaeaa66"
    end

    on_intel do
      url "https://github.com/thilob97/heddle/releases/download/v0.7.0/" \
          "heddle_v0.7.0_darwin_amd64.tar.gz"
      sha256 "8054d6de3bff12bbfaecea5950bdcabe3e212f96dba679a451683fbbd7280cd3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thilob97/heddle/releases/download/v0.7.0/" \
          "heddle_v0.7.0_linux_arm64.tar.gz"
      sha256 "b2b7bf3e43d87ef4a0b75847b3533cf66128ce32b042a077606fcf4695d27c04"
    end

    on_intel do
      url "https://github.com/thilob97/heddle/releases/download/v0.7.0/" \
          "heddle_v0.7.0_linux_amd64.tar.gz"
      sha256 "3838b8ac54bbc7fb1ef9a7030bfd02506356981882347ad3db1f5eb2dff9b676"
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
