cask "session-manager-plugin" do
  version "1.2.936.0"

  on_arm do
    sha256 "ca52ba1d148973001ccf178c986ad0d38f0a49a6b0c81b8008c23e1856295908"

    url "https://s3.amazonaws.com/session-manager-downloads/plugin/#{version}/mac_arm64/session-manager-plugin.pkg",
        verified: "s3.amazonaws.com/session-manager-downloads/plugin/"
  end
  on_intel do
    sha256 "f3aef36b4aa121b7b147d9c50dc0fff5e200e73a2d0167485e8832951553cbe6"

    url "https://s3.amazonaws.com/session-manager-downloads/plugin/#{version}/mac/session-manager-plugin.pkg",
        verified: "s3.amazonaws.com/session-manager-downloads/plugin/"
  end

  name "AWS Session Manager Plugin"
  desc "Plugin for the AWS CLI to start and end Session Manager sessions"
  homepage "https://docs.aws.amazon.com/systems-manager/latest/userguide/session-manager-working-with-install-plugin.html"

  livecheck do
    url "https://github.com/aws/session-manager-plugin/releases/latest"
    regex(%r{^https://github\.com/aws/session-manager-plugin/releases/tag/v?(\d+(?:\.\d+)+)$}i)
    strategy :header_match
  end

  depends_on :macos

  pkg "session-manager-plugin.pkg"
  binary "/usr/local/sessionmanagerplugin/bin/session-manager-plugin"

  uninstall delete: [
    "/usr/local/bin/session-manager-plugin",
    "/usr/local/sessionmanagerplugin",
  ]

  caveats <<~EOS
    This tap intentionally follows the AWS signed installer (.pkg) flow for macOS:
      https://docs.aws.amazon.com/systems-manager/latest/userguide/install-plugin-macos-overview.html

    Verify installation with:
      session-manager-plugin --version
  EOS
end
