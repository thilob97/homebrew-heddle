# Erzeugt von scripts/update-formula.sh im heddle-Repo (Vorlage:
# packaging/homebrew/heddle.rb.in). Nicht von Hand ändern.

class Heddle < Formula
  desc "Ticket system for agentic work"
  homepage "https://github.com/thilob97/heddle"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thilob97/heddle/releases/download/v0.8.0/" \
          "heddle_v0.8.0_darwin_arm64.tar.gz"
      sha256 "171e14215e380550227e87f771673f207f40464d70f35d7464aa8271ddee2ded"
    end

    on_intel do
      url "https://github.com/thilob97/heddle/releases/download/v0.8.0/" \
          "heddle_v0.8.0_darwin_amd64.tar.gz"
      sha256 "8f8d1e5b7b682bb85a1396d2f4d476eb51a4260c3cd82eac1d75dfc8a6737805"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thilob97/heddle/releases/download/v0.8.0/" \
          "heddle_v0.8.0_linux_arm64.tar.gz"
      sha256 "02c0e59449bc038757f5d3a5a3483c22e75ab9fa5a752c4999dec94540363ba8"
    end

    on_intel do
      url "https://github.com/thilob97/heddle/releases/download/v0.8.0/" \
          "heddle_v0.8.0_linux_amd64.tar.gz"
      sha256 "0c1e59f1226e1a7a6dc74cf5607a85640e6f7c74986c12ee626de6ad82cad4de"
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
