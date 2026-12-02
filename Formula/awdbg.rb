class Awdbg < Formula
  desc "Investigate awork tasks, Sentry issues, and SigNoz traces"
  homepage "https://github.com/awork-io/awork-debugger"
  version "0.2.25"

  # Release assets are private: set HOMEBREW_GITHUB_API_TOKEN to a token that can read awork-io/awork-debugger.
  # scripts/update-homebrew-formula.sh rewrites the version and the four platform blocks below.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/awork-io/awork-debugger/releases/assets/824668634",
          headers: [
            "Accept: application/octet-stream",
            "Authorization: Bearer #{ENV["HOMEBREW_GITHUB_API_TOKEN"]}",
          ]
      sha256 "741ec197794f583a35c9212b9d94a3e52c880448467258ecb288bd762a3ae961"
    end
    on_intel do
      url "https://api.github.com/repos/awork-io/awork-debugger/releases/assets/824668633",
          headers: [
            "Accept: application/octet-stream",
            "Authorization: Bearer #{ENV["HOMEBREW_GITHUB_API_TOKEN"]}",
          ]
      sha256 "36d21a5556dabf4ee4ddc87113627bbf6c30d1b98033cc930b428d71f26a34ec"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/awork-io/awork-debugger/releases/assets/824668635",
          headers: [
            "Accept: application/octet-stream",
            "Authorization: Bearer #{ENV["HOMEBREW_GITHUB_API_TOKEN"]}",
          ]
      sha256 "0e5c98bb574abc24de02e4447a3c617a5a04422ac75cff1bab6e1882ddc61ef5"
    end
    on_intel do
      url "https://api.github.com/repos/awork-io/awork-debugger/releases/assets/824668624",
          headers: [
            "Accept: application/octet-stream",
            "Authorization: Bearer #{ENV["HOMEBREW_GITHUB_API_TOKEN"]}",
          ]
      sha256 "0749fded25b5ae2ea054282d28094261b1834be4dc53d877c3fe0101625bb589"
    end
  end

  def install
    bin.install "awdbg"
  end

  test do
    system bin/"awdbg", "--version"
  end
end
