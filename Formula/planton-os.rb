class PlantonOs < Formula
  desc "Planton OS CLI"
  homepage "https://planton.ai"
  version "v0.0.168"

  on_macos do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.168/planton-os-v0.0.168-darwin-arm64"
      sha256 "d9fbba54ad60de23f186337810cc0434450c28e16f15e846d489c5d9b165d232"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.168/planton-os-v0.0.168-darwin-amd64"
      sha256 "b7ed5f864474ec610adc017974110df87ca63064ee246d16604849c8ac4664d9"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.168/planton-os-v0.0.168-linux-arm64"
      sha256 "d2b073b763307fb80bd738aff3f7eef5d54bb5d6d07150475e1a072ecb28495b"
    end
    on_intel do
      url "https://downloads.planton.ai/client-apps/planton-os/cli/v0.0.168/planton-os-v0.0.168-linux-amd64"
      sha256 "b1419c32ca1850dd18429d4e4a16f2e5292700cc6e9411da98a293bf4805220d"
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
