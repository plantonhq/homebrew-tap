class PlantonOs < Formula
  desc "Planton OS CLI"
  homepage "https://planton.ai"
  version "v0.0.176"

  on_macos do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.176/planton-os-v0.0.176-darwin-arm64"
      sha256 "4225251f9a8f451c5376b26bfd9a4461f2800ab3b5758006fb1d33e688f01b35"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.176/planton-os-v0.0.176-darwin-amd64"
      sha256 "7be7ce11350f99267b6a534d36a27f648ad63c2126dc74c0d49078ee9e1c95de"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.176/planton-os-v0.0.176-linux-arm64"
      sha256 "1484dafe03fc2d4679f8c457da254dfc3dfb5d17f9ca9accbac713aa0c62a23b"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.176/planton-os-v0.0.176-linux-amd64"
      sha256 "5cb44adc66e4711a412d44818840315507fdfc1831aed1a8d156c3d4420b1f6c"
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
