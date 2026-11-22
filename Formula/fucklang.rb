class FuckLang < Formula
  desc "A Turing-complete scripting language with an unconventional keyword set."
  homepage "https://github.com/CaoHaoran-Dev/FuckLang"
  version "1.2.0"

  # 根据芯片架构区分下载地址和校验值
  if Hardware::CPU.arm?
    url "https://github.com/CaoHaoran-Dev/FuckLang/releases/download/v1.2.0/fucklang-darwin-arm64"
    sha256 "61066e024b8e688ee466b0ccc21f194eefea0e3f9d77212c1cba78b3531acf2f"
  else
    url "https://github.com/CaoHaoran-Dev/FuckLang/releases/download/v1.2.0/fucklang-darwin-amd64"
    sha256 "86f419ff81229af4690e5bae9e3a7beaf3fa401911ef4d8baee5ea13a7056599"
  end

  def install
    # 根据架构判断，将不同名称的文件统一重命名为你的工具名
    if Hardware::CPU.arm?
      # 【Apple Silicon 版本下载后的实际文件名】
      bin.install "fucklang-darwin-arm64" => "fucklang"
    else
      # 【Intel 版本下载后的实际文件名】
      bin.install "fucklang-darwin-amd64" => "fucklang"
    end
    
    # 赋予可执行权限（必须加，否则运行会报 Permission denied）
    chmod "+x", bin/"fucklang"
  end

  test do
  output = pipe("#{bin}/fucklang", ":help\n\x04")
  assert_match "fucklang", output
  end
end