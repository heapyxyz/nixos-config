{
  pkgs,
  flake-dir,
  config,
  ...
}:

let
  rea = pkgs.fetchFromGitHub {
    owner = "morluto";
    repo = "rea";
    # fix(environment): distinguish Unicode fields in queries and write references (#22882)
    rev = "80e1c0206fe31a941f1cbe76daf0bd9be49215d1";
    hash = "sha256-l7KtG4SNc5p2d0iFA1dnkbBsSk9/hQQSJCAB5cqtnRc=";
  };
  caveman = pkgs.fetchFromGitHub {
    owner = "JuliusBrussee";
    repo = "caveman";
    # fix(catalog): recheck historical Sonnet price attestations (#1670)
    rev = "c5fea1e0b4f1a619f1c92f0ca5faa78d746bff97";
    hash = "sha256-Hra/NLY0SHebQ/UtflCmbmQ2+jGlYnNFcRpi0lqNTpE=";
  };
  link = f: config.lib.file.mkOutOfStoreSymlink "${flake-dir}/modules/home/configs/${f}";
in
{
  programs.opencode = {
    enable = true;
    enableMcpIntegration = true;
    settings = {
      shell = "${pkgs.zsh}/bin/zsh";
      lsp = {
        pyright = {
          command = [
            "pyright-langserver"
            "--stdio"
          ];
          initialization.python.pythonPath = "\${workspaceFolder}/.venv/bin/python";
        };
        clangd = {
          command = [
            "clangd"
            "--background-index"
            "--clang-tidy"
            "--compile-commands-dir=build"
          ];
        };
      };
      formatter = true;
      permissions = [
        {
          action = "rea_*";
          resource = "*";
          effect = "deny";
        }
      ];
      agents.rea = {
        mode = "primary";
        description = "Reverse engineering with REA tools";
        permissions = [
          {
            action = "rea_*";
            resource = "*";
            effect = "allow";
          }
        ];
      };
      skills.paths = [
        "${rea}/.agents/skills"
        "${caveman}/skills"
      ];
      plugin = [
        "@dietrichgebert/ponytail"
        "@tarquinen/opencode-dcp"
        "cc-safety-net"
        "superpowers@git+https://github.com/obra/superpowers.git"
      ];
      mcp = {
        context7 = {
          type = "remote";
          url = "https://mcp.context7.com/mcp";
        };
        rea = {
          type = "local";
          command = [
            "npx"
            "-y"
            "rea-agents@latest"
            "mcp"
          ];
          enabled = true;
          environment = {
            GHIDRA_INSTALL_DIR = "${pkgs.ghidra-bin}/lib/ghidra";
            JAVA_HOME = "${pkgs.openjdk21}";
            REA_MCP_TOOL_CATALOG_PROFILE = "hot-cold";
            REA_MCP_TOOL_FAMILIES = "session,direct,enhanced,native,artifact,application";
          };
        };
      };
      providers = {
        "cheaper-inference" = {
          package = "@opencode/ai/providers/openai-compatible";
          name = "Cheaper Inference";
          settings = {
            baseURL = "https://api.cheaperinference.com/v1";
          };
          compatibility = {
            supportsPromptCacheKey = true;
          };
          models = {
            "deepseek-v4.1-flash-1214" = {
              name = "DeepSeek V4.1 Flash 1214";
              capabilities = {
                reasoning = {
                  supported = true;
                  effort = [
                    "low"
                    "medium"
                    "high"
                    "max"
                  ];
                };
              };
            };
          };
        };
      };
    };
  };

  xdg.configFile = {
    "opencode/dcp.jsonc" = {
      source = link "opencode/dcp.jsonc";
      force = true;
    };
  };
}
