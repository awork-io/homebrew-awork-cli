class Awdbg < Formula
  desc "Investigate awork tasks, Sentry issues, and SigNoz traces"
  homepage "https://github.com/awork-io/awork-debugger"
  version "0.2.26"

  # Release assets are private: set HOMEBREW_GITHUB_API_TOKEN to a token that can read awork-io/awork-debugger.
  # scripts/update-homebrew-formula.sh rewrites the version and the four platform blocks below.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/awork-io/awork-debugger/releases/assets/892713455",
          headers: [
            "Accept: application/octet-stream",
            "Authorization: Bearer #{ENV["HOMEBREW_GITHUB_API_TOKEN"]}",
          ]
      sha256 "ac692fc72673587ca13010c65344aaa5a72a6d79477314005260879780cc9f96"
    end
    on_intel do
      url "https://api.github.com/repos/awork-io/awork-debugger/releases/assets/892713452",
          headers: [
            "Accept: application/octet-stream",
            "Authorization: Bearer #{ENV["HOMEBREW_GITHUB_API_TOKEN"]}",
          ]
      sha256 "e80d44c8ac74717107d28369715dd79bf372fa5075f7141fcf3ffa9ea98f916c"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/awork-io/awork-debugger/releases/assets/892713451",
          headers: [
            "Accept: application/octet-stream",
            "Authorization: Bearer #{ENV["HOMEBREW_GITHUB_API_TOKEN"]}",
          ]
      sha256 "61b82c194899a4662780aa3c631fb2b3c8fddc7686406c9e9c5370103c05d963"
    end
    on_intel do
      url "https://api.github.com/repos/awork-io/awork-debugger/releases/assets/892713445",
          headers: [
            "Accept: application/octet-stream",
            "Authorization: Bearer #{ENV["HOMEBREW_GITHUB_API_TOKEN"]}",
          ]
      sha256 "0d5db51bbdbdab972a464d56be570c803d61164af7e1b6b6cf6ff6d13d6949d6"
    end
  end

  def install
    bin.install "awdbg"
  end

  test do
    system bin/"awdbg", "--version"
  end
end
