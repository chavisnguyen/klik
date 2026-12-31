class Klik < Formula
  desc "Control your browser with your AI - Ultra-lightweight (~12MB RAM) MCP server"
  homepage "https://github.com/chavisnguyen/klik"
  license "MIT"

  # NOTE: `url`/`sha256` below are rewritten on every published Release by
  # the "Release assets" workflow (.github/workflows/release.yml). Do not edit
  # by hand. (`version` is inferred from the tag in the URL.)
  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/chavisnguyen/klik/releases/download/v3.3.0/klik-darwin-arm64.tar.gz"
      sha256 "ddb6b5130fda7224a3d990dbb7fb87dbb69ee7fc19787692a332f4349a719d9c"
    end
    on_intel do
      url "https://github.com/chavisnguyen/klik/releases/download/v3.3.0/klik-darwin-amd64.tar.gz"
      sha256 "e2fe0c2342b0fa024e808844999017aa7302393d3b1c70b586c09890e8d63bd3"
    end
  end

  on_linux do
    # Prebuilt Linux binaries are x86_64 only.
    depends_on arch: :x86_64
    url "https://github.com/chavisnguyen/klik/releases/download/v3.3.0/klik-linux-amd64.tar.gz"
    sha256 "af5bfd92c287ddc624b52b79fdd308ff25457cdbe6258b78e4cfe30d266d089a"
  end

  def install
    bin.install "klik"
    pkgshare.install "extension"
  end

  service do
    run [opt_bin/"klik", "-sse", "-port", "3025"]
    keep_alive true
    log_path var/"log/klik.log"
    error_log_path var/"log/klik.log"
  end

  def caveats
    <<~EOS
      Quickstart:
        1. Start the background daemon:
             brew services start klik

        2. One-command setup (token + extension + register MCP in your agents):
             klik setup

        3. Load the Chrome extension (chrome://extensions -> Developer mode -> Load unpacked):
             ~/Documents/klik-extension

        4. Restart your AI agent. Problems? Run: klik doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/klik --version")
    assert_predicate pkgshare/"extension/manifest.json", :exist?
  end
end
