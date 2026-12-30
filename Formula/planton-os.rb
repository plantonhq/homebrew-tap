class PlantonOs < Formula
  desc "Planton OS CLI"
  homepage "https://planton.ai"
  version "v0.0.179"

  on_macos do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.179/planton-os-v0.0.179-darwin-arm64"
      sha256 "ea2eac9944f89c3267409629454a08d81519b8190eb6cf008fe62deacc11d08d"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.179/planton-os-v0.0.179-darwin-amd64"
      sha256 "2b552bab4bce00ae1fb3a48c86a5ed6f52772ebce2c34b847e08bf35da36303b"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.179/planton-os-v0.0.179-linux-arm64"
      sha256 "d8b44dcddd26b496fd7e26a1a97351a87a81890127e741635db6cc75ecc921a5"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.179/planton-os-v0.0.179-linux-amd64"
      sha256 "b21563c964196dc4bba89ff546634d75329ab3d724a26d0d01c8e297986effd2"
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
