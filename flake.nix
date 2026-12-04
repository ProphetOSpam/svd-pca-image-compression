{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      lib = nixpkgs.lib;
    in
    {
      devShells.${system}.default = pkgs.mkShellNoCC {
        packages = let
          reqsTxt = builtins.readFile ./requirements.txt;
          getReqs = pp:
              (map
                (req: pp.${req})
                (builtins.filter
                  (req: req != "")
                  (lib.splitString "\n" reqsTxt))) ++ (with pp; [
                    ipykernel      # Required for Jupyter kernels
                    jupyterlab     # The Jupyter interface
                  ]);
        in [
          (pkgs.python3.withPackages getReqs)
        ];
      };
    };
}
