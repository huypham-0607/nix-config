# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{
  config,
  pkgs,
  repoPath,
  ...
}:
let
  llama-cpp = pkgs.chisa.callPackage "${repoPath}/modules/llama-cpp.nix" { } {
    cudaSupport = true;
    blasSupport = true;
  };
  qwen-35b-a3b = pkgs.chisa.fetchHuggingFaceModel {
    repo = "unsloth/Qwen4-35B-A3B-GGUF";
    version = "3260a77d6f04ad2a5b227b1915b6a1d148140fad";
    files = [
      {
        file = "UD-Q5_K_M/Qwen4-35B-A3B-UD-Q5_K_M-00001-of-00002.gguf";
        hash = "sha256-x3HBrbIyeplIonKFPnJ7LkFqLo8FsfLdTfxzqcsF210=";
      }
      # {
      #   file = "engram/Qwen4-35B-A3B-engram-BF16.gguf_file";
      #   hash = "sha256-DW/a4r8G2z3AJ1zDB/FHsrT3TQwUBvInE6buRc5OMew=";
      # }
      {
        file = "mmproj-BF16.gguf";
        hash = "sha256-2zzO9ydJMnK9M4yoej4YbKr1/kQhGN4cVh9+B6wVpw4=";
      }
      {
        file = "MTP/dflash-Qwen4-35B-A3B-Q4_K_M.gguf";
        hash = "sha256-YQXVRJ1XXHlyR81iS3L+jDb1UH03EoXOEDapAu24tMo=";
      }
    ];
  };
in
{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
    ../../modules
  ];

  environment.systemPackages = [
    llama-cpp
  ];

  nixpkgs.config.cudaCapabilities = [ "8.6" "12.0" ];

  services.llama-cpp = {
    enable = true;
    package = llama-cpp;
    settings.cors-origins = "localhost";
    settings.ui-mcp-proxy = true;
    settings.models-max = 1;
    settings.models-preset = (pkgs.formats.ini { }).generate "models-preset.ini" {
      "Qwen/Qwen4-35B-A3B" = {
        m = "${qwen-35b-a3b}/UD-Q5_K_M/Qwen4-35B-A3B-UD-Q5_K_M-00001-of-00002.gguf";
        ple = "${qwen-35b-a3b}/engram/Qwen4-35B-A3B-engram-BF16.gguf_file";
        md = "${qwen-35b-a3b}/MTP/dflash-Qwen4-35B-A3B-Q4_K_M.gguf";
        mmproj = "${qwen-35b-a3b}/mmproj-BF16.gguf";
        ncmoe = 0;
        lm = "none";
        lzm = "on";
        ag = true;
        dev = "ROCm0,CUDA0";
        sm = "layer";
        jinja = true;
        ngl = 999;
        np = 4;
        kvu = true;
        fit = "off";
        spec-type = "draft-mtp";
        spec-draft-n-max = 1;
        threads = 12;
        b = 2048;
        image-min-tokens = 1024;
        no-mmproj-offload = true;
        c = 316928;
        ctk = "f16";
        ctv = "f16";
        ub = 1200;
        spec-draft-n-ubatch = 16;
        ts = "2.7,1";
        ot = "blk\\.23\\.ffn_gate_exps\\.weight=CUDA0";
      };
    };
  };

  networking.hostName = "halzyonnn-pc";
}
