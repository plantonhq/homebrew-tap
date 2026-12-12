class PlantonOs < Formula
  desc "Planton OS CLI"
  homepage "https://planton.ai"
  version "v0.0.171"

  on_macos do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.171/planton-os-v0.0.171-darwin-arm64"
      sha256 "f0767bfc8970d4d5de24ddbfefc7ca74c9a778ffdf77134634b6603a66b450a7"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.171/planton-os-v0.0.171-darwin-amd64"
      sha256 "3acc02cce702846f81e3f56f739917dbfadf9b07b8893cfc6d2225b59da4afe7"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.171/planton-os-v0.0.171-linux-arm64"
      sha256 "9df0ca6b4dfe7e51d8be4df316016d928c99170f6a40d1af451d5da4085d86b7"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.171/planton-os-v0.0.171-linux-amd64"
      sha256 "81311ac484b70ecfd441c04fb4126b9772bfd402329cd3e6c463b7cb448ab75a"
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
