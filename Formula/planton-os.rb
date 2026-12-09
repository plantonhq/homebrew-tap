class PlantonOs < Formula
  desc "Planton OS CLI"
  homepage "https://planton.ai"
  version "v0.0.170"

  on_macos do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.170/planton-os-v0.0.170-darwin-arm64"
      sha256 "12dd0ff0af28781f3344cb46f37e7b3d3f4b5c7e616128dddacce5b2b3359b90"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.170/planton-os-v0.0.170-darwin-amd64"
      sha256 "156509968c9f3f48012c630ce648a2e1898923676a6c4777252f3e9c57b361e7"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.170/planton-os-v0.0.170-linux-arm64"
      sha256 "b1ddfd6cf4d583f1bd3e13762d0adf58d6ddff64ca99aab30b99031692ac8f61"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.170/planton-os-v0.0.170-linux-amd64"
      sha256 "a6ec3f2a130eede29b8c6de1c05b3087ed477ea369d9d50a6b7b4418495cb5bf"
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
