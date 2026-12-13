cask "keywarden" do
  version "0.2.0,23"
  sha256 "74d8ae789be976ecb9afff0bfafd99ad87b1422c85b71840d8114eefe330b8af"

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
