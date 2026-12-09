{ config, pkgs, ...}:

{

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
  #   vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  #   wget
  git
  jq
  uv
  gh
  # rustup
  ];

  programs.direnv.enable = true;
  programs.nix-ld.enable = true;

  environment.sessionVariables = {
    LD_LIBRARY_PATH = "$NIX_LD_LIBRARY_PATH";
    PATH = "$HOME/.cargo/bin:$HOME/.local/bin";
    PYTHON_HISTORY = "$HOME/.local/share/python/history";
    HISTFILE = "$HOME/.local/share/bash/history";
    CLAUDE_CONFIG_DIR = "$HOME/.config/claude";
    GNUPGHOME = "$HOME/.local/share/gnupg";
  };

  systemd.tmpfiles.rules = [
    "d /home/herick/.local/share/bash 0700 herick users -"
    "f /home/herick/.local/share/bash/history 0600 herick users -"
    "d /home/herick/.local/share/python 0700 herick users -"
    "f /home/herick/.local/share/python/history 0600 herick users -"
    "d /home/herick/.local/share/gnupg 0700 herick users -"
  ];

}
