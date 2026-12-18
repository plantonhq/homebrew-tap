class PlantonOs < Formula
  desc "Planton OS CLI"
  homepage "https://planton.ai"
  version "v0.0.174"

  on_macos do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.174/planton-os-v0.0.174-darwin-arm64"
      sha256 "eca2f0591b6421cb6db6426461e0b0c487030b2e0a977d8987fad32f29662f3a"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.174/planton-os-v0.0.174-darwin-amd64"
      sha256 "5d93f5d4481988f091c1be3c71d1f88e0b25e990c272c999b1d3720d7bd2fc48"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.174/planton-os-v0.0.174-linux-arm64"
      sha256 "8be1d3647e82e7d4bff7bb5a512aef2b5a1ecb7397a546cf89e70a7f73351e84"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.174/planton-os-v0.0.174-linux-amd64"
      sha256 "32db0af86b2259b6f674eacb63a2dcce86ef7b699505ef81f6275e192504269c"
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
