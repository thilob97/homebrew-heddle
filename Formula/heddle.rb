# Erzeugt von scripts/update-formula.sh im heddle-Repo (Vorlage:
# packaging/homebrew/heddle.rb.in). Nicht von Hand ändern.

class Heddle < Formula
  desc "Ticket system for agentic work"
  homepage "https://github.com/thilob97/heddle"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thilob97/heddle/releases/download/v0.9.0/" \
          "heddle_v0.9.0_darwin_arm64.tar.gz"
      sha256 "fb6d4631c3b2aaf64a74d8ad4228f012092ead4d5ab5bfa9f07fcbcbb654a86c"
    end

    on_intel do
      url "https://github.com/thilob97/heddle/releases/download/v0.9.0/" \
          "heddle_v0.9.0_darwin_amd64.tar.gz"
      sha256 "6bce49691c64a183b13d872236a7b7747691766d275ac7cf4419675b2a1c1bdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thilob97/heddle/releases/download/v0.9.0/" \
          "heddle_v0.9.0_linux_arm64.tar.gz"
      sha256 "aa73be03e863642978778cad7c6f090a58cae9b1e4ea06c9e5574fdbe6bbca14"
    end

    on_intel do
      url "https://github.com/thilob97/heddle/releases/download/v0.9.0/" \
          "heddle_v0.9.0_linux_amd64.tar.gz"
      sha256 "b9c72813f2ec1e7c5017889e5dccb2aa1863ccf7a5c35dd85e806fae262b5d90"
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
