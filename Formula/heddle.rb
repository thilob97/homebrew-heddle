# Erzeugt von scripts/update-formula.sh im heddle-Repo (Vorlage:
# packaging/homebrew/heddle.rb.in). Nicht von Hand ändern.
require_relative "../lib/private_strategy"

class Heddle < Formula
  desc "Ticket system for agentic work"
  homepage "https://github.com/thilob97/heddle"
  version "0.3.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/thilob97/heddle/releases/download/v0.3.0/" \
          "heddle_v0.3.0_darwin_arm64.tar.gz",
          using: GitHubPrivateReleaseAssetDownloadStrategy
      sha256 "08e0b37bf5f8e39b90a1ece69a273eff08014fcb1c8017f7395fe75f64d01a8b"
    end

    on_intel do
      url "https://github.com/thilob97/heddle/releases/download/v0.3.0/" \
          "heddle_v0.3.0_darwin_amd64.tar.gz",
          using: GitHubPrivateReleaseAssetDownloadStrategy
      sha256 "3a011b93882212b5bef69283de37875abb6086b810469acf202fef3bf22982a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thilob97/heddle/releases/download/v0.3.0/" \
          "heddle_v0.3.0_linux_arm64.tar.gz",
          using: GitHubPrivateReleaseAssetDownloadStrategy
      sha256 "d4c236ecec670d30d951b84b336c137944245b3697945400caae41be2ee7b5dd"
    end

    on_intel do
      url "https://github.com/thilob97/heddle/releases/download/v0.3.0/" \
          "heddle_v0.3.0_linux_amd64.tar.gz",
          using: GitHubPrivateReleaseAssetDownloadStrategy
      sha256 "e4bcf6fd098c7c54f7acc2be6e3b3e15020f6037174774ff86f23a3f7a938af7"
    end
  end

  def install
    bin.install "heddle"
  end

  def caveats
    <<~EOS
      Der Tap ist privat; Homebrew braucht ein Token mit Lesezugriff auf die
      Releases von thilob97/heddle:
        export HOMEBREW_GITHUB_API_TOKEN=$(gh auth token)

      Den Wächter richtet jede Benutzerin selbst ein:
        heddle tick --install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/heddle --version")
  end
end
