cask "zoom-vdi-plugin" do
  version "7.2.10.27220"
  sha256 "8c50a8b73dc6ac72e08901ca8e90c4374ee66cd87a37b2785dbba22ca22d70f4"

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
