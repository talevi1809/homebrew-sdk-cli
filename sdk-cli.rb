class SdkCli < Formula
  desc "CLI tools for installing and managing BioCatch SDK packages"
  homepage "https://github.com/biocatchltd/sdk-cli"
  url "https://github.com/biocatchltd/sdk-cli/archive/0.0.0.tar.gz"
  sha256 "9e29d3ae93aa4b9b8c1c0b979681a6528485d1352d3145916b115ebd3f309df6"
  license "MIT"

  depends_on "node"

  def install
    # Build the project first
    system "npm", "install"
    system "npm", "run", "build"
    
    # Create a package tarball and install it
    system "npm", "pack"
    tarball = Dir["*.tgz"].first
    system "npm", "install", "-g", "--prefix", libexec, tarball
    
    # The bin wrappers will be in libexec/bin
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "BioCatch", shell_output("#{bin}/install-biocatch-sdk --help")
  end
end
