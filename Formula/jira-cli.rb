# typed: false
# frozen_string_literal: true

class JiraCli < Formula
  desc "Feature-rich interactive Jira command-line"
  homepage "https://github.com/ankitpokhrel/jira-cli"
  version "1.8.0"
  license "MIT"

  head do
    url "https://github.com/ankitpokhrel/jira-cli.git", branch: "main"
    depends_on "go"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/ankitpokhrel/jira-cli/releases/download/v1.8.0/jira_1.8.0_macOS_x86_64.tar.gz"
      sha256 "0c4b70211b2129fa3733c82160650c62786a52166adc032b917b5d54b8374ded"
    end
    if Hardware::CPU.arm?
      url "https://github.com/ankitpokhrel/jira-cli/releases/download/v1.8.0/jira_1.8.0_macOS_arm64.tar.gz"
      sha256 "248aa02c79ccb5ac858af6c8b6ecc4785b29e18fa165d9c62947e35ada3920e0"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      url "https://github.com/ankitpokhrel/jira-cli/releases/download/v1.8.0/jira_1.8.0_linux_armv6.tar.gz"
      sha256 "aa8fbc2b0e4b3372d306c52b1ce8184b74ca92256d19511fcf499c1ecc274468"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/ankitpokhrel/jira-cli/releases/download/v1.8.0/jira_1.8.0_linux_arm64.tar.gz"
      sha256 "11e6a45a046c4c512848ac15b30342881af9ec380db2dd3a50b2d13a505d8927"
    end
    if Hardware::CPU.intel? && !Hardware::CPU.is_64_bit?
      url "https://github.com/ankitpokhrel/jira-cli/releases/download/v1.8.0/jira_1.8.0_linux_i386.tar.gz"
      sha256 "ee116e8aa03e4ea3a808d9b98e29e102c842ad361e05debfaee25e407843049a"
    end
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/ankitpokhrel/jira-cli/releases/download/v1.8.0/jira_1.8.0_linux_x86_64.tar.gz"
      sha256 "8de0106ad3c551316d17e07355170560e2dd467504021d0c98cc71e70c7cea27"
    end
  end

  def install
    if build.head?
      system "make", "install"
      bin.install ENV["GOPATH"] + "/bin/jira"
    else
      bin.install File.exist?("bin/jira") ? "bin/jira" : "jira"
    end
    generate_completions_from_executable(bin/"jira", "completion", shells: [:bash, :zsh, :fish])
  end

  test do
    help_text = shell_output("#{bin}/jira version")
    assert_includes help_text, "Version=\"#{version}\""
  end
end
