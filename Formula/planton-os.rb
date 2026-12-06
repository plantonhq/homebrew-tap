class PlantonOs < Formula
  desc "Planton OS CLI"
  homepage "https://planton.ai"
  version "v0.0.167"

  on_macos do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.167/planton-os-v0.0.167-darwin-arm64"
      sha256 "8cecbdc48eef3f7ba39a5653471675a000a0c438fe006632ddb2d1213cfe5059"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.167/planton-os-v0.0.167-darwin-amd64"
      sha256 "657b665be1243e9f41f999ed6aa0b263cb3081ec1b1e43bc3bb0aca6955bf02b"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.167/planton-os-v0.0.167-linux-arm64"
      sha256 "cf4c6d404d25db7a8c787d6e775d9d263c12433e9fade9550c19c30484f27ed2"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.167/planton-os-v0.0.167-linux-amd64"
      sha256 "2c32eea1cc6e2bea10981c636a7a21f6de4a86b829260d80b0f3fb645e6e3075"
    end
  end

  # The status system's sign-in (planton-os status login) runs through Cloudflare's own CLI.
  depends_on "cloudflared"

  def install
    bin.install Dir["planton-os-*"].first => "planton-os"
  end

  test do
    system "#{bin}/planton-os", "version"
  end
end
