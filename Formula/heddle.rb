# Erzeugt von scripts/update-formula.sh im heddle-Repo (Vorlage:
# packaging/homebrew/heddle.rb.in). Nicht von Hand ändern.
require_relative "../lib/private_strategy"

class Heddle < Formula
  desc "Ticket system for agentic work"
  homepage "https://github.com/thilob97/heddle"
  version "0.4.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/thilob97/heddle/releases/download/v0.4.0/" \
          "heddle_v0.4.0_darwin_arm64.tar.gz",
          using: GitHubPrivateReleaseAssetDownloadStrategy
      sha256 "f3fb834397b6cb91c5a478ee734c6e39bc9fb84b34df2a75afae9ec424873b49"
    end

    on_intel do
      url "https://github.com/thilob97/heddle/releases/download/v0.4.0/" \
          "heddle_v0.4.0_darwin_amd64.tar.gz",
          using: GitHubPrivateReleaseAssetDownloadStrategy
      sha256 "944c5bbebc3995497e7a874cffb98ad21030e747c994c4e7f1ba941c0d3ac2b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thilob97/heddle/releases/download/v0.4.0/" \
          "heddle_v0.4.0_linux_arm64.tar.gz",
          using: GitHubPrivateReleaseAssetDownloadStrategy
      sha256 "abb3ba37187fe7d35d804bb4c9056cb5e453d6cfe2151e8575d70a486f3af8d9"
    end

    on_intel do
      url "https://github.com/thilob97/heddle/releases/download/v0.4.0/" \
          "heddle_v0.4.0_linux_amd64.tar.gz",
          using: GitHubPrivateReleaseAssetDownloadStrategy
      sha256 "6280c31aea8e678cc270c1affb31c965c6088ace43eb980156981753c34360f9"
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
