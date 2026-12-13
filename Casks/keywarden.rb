cask "keywarden" do
  version "0.2.1,25"
  sha256 "4758268b20dd609e6badb1a9f14519a381c5a3cf8c889c6e9fc36a76b7421ac4"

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
