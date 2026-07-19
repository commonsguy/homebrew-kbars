class Kbars < Formula
  desc "Template engine implementing the Bars specification"
  homepage "https://kbars.commonsware.com"
  url "https://kbars.commonsware.com/binaries/0.1.0/kbars-all.jar"
  sha256 "72c68f34a837b69d270f3cebe0f15ccba332cec4039d5bbfd3db8725fe1358da"
  license "Apache-2.0"

  depends_on "openjdk"

  def install
    libexec.install "kbars-all.jar"
    (bin/"kbars").write <<~EOS
      #!/bin/bash
      export JAVA_HOME="#{formula_opt_prefix("openjdk")}"
      exec "${JAVA_HOME}/bin/java" -jar "#{libexec}/kbars-all.jar" "$@"
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kbars --version")
  end
end
