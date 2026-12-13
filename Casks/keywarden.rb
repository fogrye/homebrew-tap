cask "keywarden" do
  version "0.2.2,26"
  sha256 "ddb5c8c9ecee2b67c66eb8dd449639d36700ac90df7ab13192ed3ab0687ce307"

  url "https://github.com/fogrye/Keywarden/releases/download/v#{version.csv.first}/Keywarden-#{version.csv.first}-#{version.csv.second}.zip"
  name "Keywarden"
  desc "Native Bitwarden-compatible vault with Touch ID browser unlock"
  homepage "https://github.com/fogrye/Keywarden"

  livecheck do
    url :url
    regex(/^Keywarden[._-](\d+(?:\.\d+)+)-(\d+)\.zip$/i)
    strategy :github_latest do |json, regex|
      json["assets"].filter_map do |asset|
        match = asset["name"].match(regex)
        "#{match[1]},#{match[2]}" if match
      end
    end
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Keywarden.app"

  caveats <<~EOS
    Disconnect browsers in Keywarden Settings > Browsers before uninstalling.
  EOS
end
