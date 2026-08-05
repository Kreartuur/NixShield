{
  description = "NixShield - complete reproducible NixOS cybersecurity systems";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      mkSystem = host: profile: nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit self; };
        modules = [
          ./hosts/${host}
          ./profiles/${profile}
        ];
      };
    in {
      nixosConfigurations = {
        nixshield-workstation = mkSystem "workstation" "workstation";
        nixshield-admin = mkSystem "admin" "admin";
        nixshield-pentest = mkSystem "pentest" "pentest";
        nixshield-soc = mkSystem "soc" "soc";
      };

      checks.${system} = builtins.mapAttrs
        (_: cfg: cfg.config.system.build.toplevel)
        self.nixosConfigurations;

      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt-rfc-style;
    };
}
