cask "zoom-vdi-plugin" do
  version "7.0.11.27050"
  sha256 "98c7b8beec87e2ec81e6c0402d8cde2ad23869f138fa42fb20c003c44e208f4c"

  url "https://zoom.us/download/vdi/#{version}/ZoomVDI_#{version.major_minor_patch}.universal.pkg"
  name "Zoom VDI Plugin"
  desc "Zoom media optimization plugin for virtual desktop clients"
  homepage "https://support.zoom.com/hc/en/article?id=zm_kb&sysparm_article=KB0063810"

  depends_on :macos

  pkg "ZoomVDI_#{version.major_minor_patch}.universal.pkg",
      choices: [
        {
          "choiceIdentifier" => "us.zoom.ZoomVDIAutoUpgradePlugin",
          "choiceAttribute"  => "selected",
          "attributeSetting" => 0,
        },
      ]

  uninstall script: {
    executable: "/Applications/ZoomVDIUninstaller.app/Contents/MacOS/ZoomVDIUninstaller",
    args:       ["--silent"],
    sudo:       true,
  }
end
