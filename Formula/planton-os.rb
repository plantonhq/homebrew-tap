class PlantonOs < Formula
  desc "Planton OS CLI"
  homepage "https://planton.ai"
  version "v0.0.173"

  on_macos do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.173/planton-os-v0.0.173-darwin-arm64"
      sha256 "ae843f1235873b9c95f3b5d12bc101b3b51cbac81ac16c8265c0af2d6d88166a"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.173/planton-os-v0.0.173-darwin-amd64"
      sha256 "596c6ce51909d68f2e2a97bfed8e392e69241327552b430d94ac5733bc0bd06c"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.173/planton-os-v0.0.173-linux-arm64"
      sha256 "78cd3f82da3df36415e858744bd50bff0769f22ca4c16e722a6c488c2b26184c"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.173/planton-os-v0.0.173-linux-amd64"
      sha256 "6371b7a73251575042ba0236da107ff71e446a0993bc5267bf3e94eb32d5876e"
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
