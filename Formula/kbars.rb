class Kbars < Formula
  desc "Template engine implementing the Bars specification"
  homepage "https://kbars.commonsware.com"
  url "https://kbars.commonsware.com/binaries/0.2.0/kbars-all.jar"
  sha256 "298feaa73a3eb7bd0eae7735d1e3fa5986dc7a6ffbe4bf4e9adbe56c74c9fc30"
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
