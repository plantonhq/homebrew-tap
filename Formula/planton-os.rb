class PlantonOs < Formula
  desc "Planton OS CLI"
  homepage "https://planton.ai"
  version "v0.0.166"

  on_macos do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.166/planton-os-v0.0.166-darwin-arm64"
      sha256 "c539e1d325210a83de6e2eaf095bdcfa5c4b2ee9077d2b5f050fb116a2cad33d"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.166/planton-os-v0.0.166-darwin-amd64"
      sha256 "a84230b81ab7e0fb87b0f899a7a5f8fe98415ffaf869b8fef3f847189dd2de40"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.166/planton-os-v0.0.166-linux-arm64"
      sha256 "e18ab5ed81922494673fba638a0a98c2e5847cad5c02772c4401fb9209594e29"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.166/planton-os-v0.0.166-linux-amd64"
      sha256 "f658fffefae8039f7a8dec3118f782a7b8dc6b7328738101b9e24ec728fe954d"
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
