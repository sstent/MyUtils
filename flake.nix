{
  description = "A collection of utility scripts";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }: {
    packages.x86_64-linux.default = nixpkgs.legacyPackages.x86_64-linux.stdenv.mkDerivation {
      name = "MyUtils";
      src = ./.;
      installPhase = ''
        mkdir -p $out/bin
        cp audit_repos.sh $out/bin/audit_repos
        chmod +x $out/bin/audit_repos
      '';
    };

    defaultPackage.x86_64-linux = self.packages.x86_64-linux.default;
  };
}
