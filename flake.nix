{
  description = "A Perl development shell";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable"; # Or use a specific branch/commit
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          perl
	  uv
          # cpanm # if you want to use cpanm to manage modules within the shell
        ];

        # Optional: Define environment variables or hooks
        shellHook = ''
          echo "Entering Perl development shell..."
	  exec fish
          # export MY_PERL_VAR="some_value"
        '';
      };
    };
}
