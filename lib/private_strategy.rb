# Download-Strategie für Assets privater GitHub-Releases.
#
# Die Release-URL eines privaten Repos liefert ohne Anmeldung 404. Deshalb
# fragt die Strategie die Asset-ID über die GitHub-API ab und lädt das Asset
# mit `Accept: application/octet-stream`; das Token kommt aus
# HOMEBREW_GITHUB_API_TOKEN (siehe caveats der Formel).
require "download_strategy"
require "json"
require "utils/curl"

class GitHubPrivateReleaseAssetDownloadStrategy < CurlDownloadStrategy
  URL_PATTERN = %r{\Ahttps://github\.com/([^/]+)/([^/]+)/releases/download/([^/]+)/(.+)\z}

  def initialize(url, name, version, **meta)
    super

    match = URL_PATTERN.match(url)
    raise CurlDownloadStrategyError.new(url, "keine GitHub-Release-URL") if match.nil?

    @owner, @repo, @tag, @filename = match.captures
    @token = ENV["HOMEBREW_GITHUB_API_TOKEN"]
    @token = ENV["HOMEBREW_GITHUB_TOKEN"] if @token.nil? || @token.empty?
    return unless @token.nil? || @token.empty?

    raise CurlDownloadStrategyError.new(
      url,
      "HOMEBREW_GITHUB_API_TOKEN fehlt. Setze ihn vor brew install/fetch:\n" \
      "  export HOMEBREW_GITHUB_API_TOKEN=$(gh auth token)",
    )
  end

  private

  # Statt der öffentlichen Release-URL das Asset über die API laden.
  def _fetch(url:, resolved_url:, timeout:)
    curl_download(asset_url,
                  "--header", "Accept: application/octet-stream",
                  "--header", "Authorization: Bearer #{@token}",
                  to: temporary_path, timeout: timeout)
  end

  def asset_url
    "https://api.github.com/repos/#{@owner}/#{@repo}/releases/assets/#{asset_id}"
  end

  def asset_id
    @asset_id ||= begin
      response = api_get(
        "https://api.github.com/repos/#{@owner}/#{@repo}/releases/tags/#{@tag}" \
        "?per_page=100",
        "application/vnd.github+json",
      )
      asset = JSON.parse(response).fetch("assets", []).find { |entry| entry["name"] == @filename }
      if asset.nil?
        raise CurlDownloadStrategyError.new(url, "Release #{@tag} enthält #{@filename} nicht")
      end

      asset.fetch("id")
    end
  end

  def api_get(url, accept)
    output = Utils::Curl.curl_output(
      "--fail", "--silent", "--show-error",
      "--header", "Accept: #{accept}",
      "--header", "Authorization: Bearer #{@token}",
      "--header", "X-GitHub-Api-Version: 2022-11-28",
      url,
    )
    unless output.success?
      raise CurlDownloadStrategyError.new(url, "GitHub-API: #{output.stderr.strip}")
    end

    output.stdout
  end
end
