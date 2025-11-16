class CliMon < Formula
  desc "Random encounters as you work in your Terminal"
  homepage "https://github.com/grenadilla-studios/cli-mon"
  url "https://github.com/grenadilla-studios/cli-mon.git", tag: "v0.0.1", revision: "5baadc3a71903f388e0c75d5c70292da367ed412"

  depends_on "go" => :build

  # Additional dependency
  # resource "" do
  #   url ""
  #   sha256 ""
  # end

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    # `test do` will create, run in and delete a temporary directory.
    #
    # This test will fail and we won't accept that! For Homebrew/homebrew-core
    # this will need to be a test that verifies the functionality of the
    # software. Run the test with `brew test cli-mon`. Options passed
    # to `brew install` such as `--HEAD` also need to be provided to `brew test`.
    #
    # The installed folder is not in the path, so use the entire path to any
    # executables being tested: `system bin/"program", "do", "something"`.
    system "false"
  end
end
