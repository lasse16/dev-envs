{
  description = "A collection of nix flake-based development environments";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  };

  outputs = {
    self,
    nixpkgs,
  }: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
    };

    # pylsp with the rope and ruff plugins; only the plugins listed here are active
    pylspEnv = python:
      python.withPackages (ps:
        with ps; [
          python-lsp-server
          pylsp-rope
          python-lsp-ruff
        ]);
  in {
    devShells.${system} = rec {
      bash = pkgs.mkShell {
        name = "bash";
        packages = with pkgs; [
          shellcheck
          shfmt
        ];
      };
      nix = pkgs.mkShell {
        name = "nix";
        packages = with pkgs; [
          nil
          alejandra
          statix
          vulnix
          deadnix
          nixd
        ];
      };
      markdown = pkgs.mkShell {
        name = "markdown";
        packages = with pkgs; [
          marksman
          vale
          rumdl
        ];
      };
      terraform = pkgs.mkShell {
        name = "terraform";
        packages = with pkgs; [
          terraform-ls
          tflint
          terraform-docs
        ];
      };
      gh-actions = pkgs.mkShell {
        name = "GitHub Actions";
        packages = with pkgs; [actionlint];
      };
      yaml = pkgs.mkShell {
        name = "Yaml";
        packages = with pkgs; [
          yaml-language-server
          yamllint
          yamlfmt
        ];
      };
      lua = pkgs.mkShell {
        name = "Lua";
        packages = with pkgs; [
          lua-language-server
          stylua
        ];
      };
      rust = pkgs.mkShell {
        name = "Rust";
        packages = with pkgs; [
          clippy
          rustfmt
          rust-analyzer
          lldb_18
        ];
      };
      python = pkgs.mkShell {
        name = "Python";
        packages = with pkgs; [
          (pylspEnv pkgs.python3)
          ruff
          ty
        ];
      };
      python314 = pkgs.mkShell {
        name = "Python 3.14";
        packages = with pkgs; [
          (pylspEnv pkgs.python314)
          python314Packages.debugpy
          ruff
          ty
        ];
      };
      kubernetes = pkgs.mkShell {
        name = "Kubernetes";
        packages = with pkgs; [
          kubeconform
          kubernetes-helm
          k9s
        ];
      };
      toml = pkgs.mkShell {
        name = "Toml";
        packages = with pkgs; [
          taplo
        ];
      };
      default = nix;
    };
    templates = {
      devshell-multi-system = {
        path = ./templates/devshell-multi-systems;
        description = "Flake with devshells for multiple supported systems";
      };
      python-uv = {
        path = ./templates/python-uv;
        description = "Flake with Python environment and UV manager";
      };
      python-pyproject = {
        path = ./templates/python-pyproject;
        description = "Flake with Python devShell from a pyproject.toml";
      };
    };
  };
}
