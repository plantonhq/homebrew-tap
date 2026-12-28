class PlantonOs < Formula
  desc "Planton OS CLI"
  homepage "https://planton.ai"
  version "v0.0.178"

  on_macos do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.178/planton-os-v0.0.178-darwin-arm64"
      sha256 "ae8e3409f8cb7ba80ea0b56df5b2b278225b5e4493da5658da1cd0dc8c6a724f"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.178/planton-os-v0.0.178-darwin-amd64"
      sha256 "667c2bdae894e0a86e14231a54d5cade591cb491ee858646d3d4f7c44cd8f883"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.178/planton-os-v0.0.178-linux-arm64"
      sha256 "2fb2b7e28c719848b96b86c95b448b2138d9b4839814ea6e6a9466b564efbc0e"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.178/planton-os-v0.0.178-linux-amd64"
      sha256 "4ce0fe4fecad4a14b5a1189d25284d7fdeb8e7d7ccb6437832dc58e40e462ff0"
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
