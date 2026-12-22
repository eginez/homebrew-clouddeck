class Clouddeck < Formula
  desc "Browse and manage AWS and Google Cloud instances"
  homepage "https://clouddeck.dev"
  url "https://github.com/eginez/clouddeck-releases/releases/download/v0.5.1/CloudDeck-0.5.1-linux-x86_64.tar.gz"
  sha256 "d92dd5d3ce63faa090585f31ada9386388e71747af0ef187af4cae2a725ef2b2"
  license "PolyForm-Small-Business-1.0.0"

  # Linux only. On macOS install the cask:
  #   brew install --cask eginez/clouddeck/clouddeck
  depends_on arch: :x86_64
  depends_on :linux

  def install
    # The app looks for its AWS and Google Cloud providers beside the real
    # executable, and refuses them if group or others can write to them.
    libexec.install "clouddeck", "extensions-bundled"
    chmod_R "go-w", libexec
    bin.install_symlink libexec/"clouddeck"
    (share/"applications").install "clouddeck.desktop"
    share.install "share/icons"
    doc.install "README.txt"
  end

  def caveats
    <<~EOS
      CloudDeck needs the AWS CLI v2 on your PATH, a Vulkan driver, libxkbcommon,
      fontconfig, and a Wayland or X11 session. See #{doc}/README.txt.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clouddeck --version")
    assert_path_exists libexec/"extensions-bundled/aws/libaws.so"
    assert_path_exists libexec/"extensions-bundled/gcp/libgcp.so"
  end
end
