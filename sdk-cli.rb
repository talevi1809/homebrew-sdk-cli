class SdkCli < Formula
  desc "CLI tools for installing and managing BioCatch SDK packages"
  homepage "https://github.com/biocatchltd/sdk-cli"
  url "https://github.com/biocatchltd/sdk-cli/archive/1.0.0.tar.gz"
  sha256 "0019dfc4b32d63c1392aa264aed2253c1e0c2fb09216f8e2cc269bbfb8bb49b5"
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
