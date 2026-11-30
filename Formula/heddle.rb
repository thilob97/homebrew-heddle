# Erzeugt von scripts/update-formula.sh im heddle-Repo (Vorlage:
# packaging/homebrew/heddle.rb.in). Nicht von Hand ändern.

class Heddle < Formula
  desc "Ticket system for agentic work"
  homepage "https://github.com/thilob97/heddle"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thilob97/heddle/releases/download/v0.6.1/" \
          "heddle_v0.6.1_darwin_arm64.tar.gz"
      sha256 "1d319f4dbf039cc7be67d262ddb5c4ed13ee73e14328f4bfff09978602da342d"
    end

    on_intel do
      url "https://github.com/thilob97/heddle/releases/download/v0.6.1/" \
          "heddle_v0.6.1_darwin_amd64.tar.gz"
      sha256 "77ced8b6733f75c648a7555fc20c24313c95e7019e2e8cf21c3224f7375d33b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thilob97/heddle/releases/download/v0.6.1/" \
          "heddle_v0.6.1_linux_arm64.tar.gz"
      sha256 "c2fc7448ebc52a7fc6b3d2677b4e51efc8d4805f73d27563c29e456ebebe2bf7"
    end

    on_intel do
      url "https://github.com/thilob97/heddle/releases/download/v0.6.1/" \
          "heddle_v0.6.1_linux_amd64.tar.gz"
      sha256 "2113763846562acf8286cd8154eb1371499aee1d12d2aa296a54a292e0695d3f"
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
