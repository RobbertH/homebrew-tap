class Azpect < Formula
  desc "Terminal UI for observing the health of Azure APIs (Function Apps, APIM, Container Apps)."
  homepage "https://github.com/RobbertH/azpect"
  version "0.13.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/RobbertH/azpect/releases/download/v0.13.0/azpect-v0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "7ab80ff62855b30ddf379dc132ce3546c3539551bfe588a1cbed1674d7fd40f9"
    end
    on_intel do
      url "https://github.com/RobbertH/azpect/releases/download/v0.13.0/azpect-v0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "493b2d043c5f2763b8f850a48ecbbe39064fdd3be8eaa6f2fb9138c8ae693ee1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/RobbertH/azpect/releases/download/v0.13.0/azpect-v0.13.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "97610db58fbb14eb05c732d14fa01d98e8bf6741c4c5d0c2081d7f0999e2ffc0"
    end
  end

  def install
    bin.install "azpect"
  end

  test do
    system "#{bin}/azpect", "--version"
  end
end
