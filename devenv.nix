{ pkgs, ... }:

{
  languages.rust = {
    enable = true;
    channel = "stable";
    components = [ "rustc" "cargo" "clippy" "rustfmt" "rust-analyzer" "rust-src" ];
    targets = [ "riscv32imc-unknown-none-elf" ];
  };

  packages = with pkgs; [
    espflash
    probe-rs-tools
    pkg-config
    udev
  ];

  env.ESP_LOG = "info";

  enterShell = ''
    echo "led-rocket (ESP32-C3) dev shell: $(rustc --version)"
  '';
}
