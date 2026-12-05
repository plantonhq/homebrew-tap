class PlantonOs < Formula
  desc "Planton OS CLI"
  homepage "https://planton.ai"
  version "v0.0.165"

  on_macos do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.165/planton-os-v0.0.165-darwin-arm64"
      sha256 "f0e7fa25ca4b0b8accccbf82cbd43cb40d8cb3b17663c2b724edb37c5748eb27"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.165/planton-os-v0.0.165-darwin-amd64"
      sha256 "6230a59850c121545b8bd130d3ec5605f9c1d14e794f3963510297a39b4273da"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.165/planton-os-v0.0.165-linux-arm64"
      sha256 "894398b1aaed4e8aa3ea987f7c11c4df8b5328f7618bffb59d1ba471d49a4267"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.165/planton-os-v0.0.165-linux-amd64"
      sha256 "018d1c7d0757d39cc9b2c85dcb1d8260322515966ad2133d12879b7daaad28c5"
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
