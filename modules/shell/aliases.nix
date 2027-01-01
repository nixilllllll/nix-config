{ primaryUser, ... }:

let
  editor = "hx";
in
{
  home-manager.users.${primaryUser} = {
    home.shellAliases = {
      # --- NIX ---
      nixc = "cd ~/.config/nixos"; #nixos config
      nixlg = "sudo nixos-rebuild list-generations"; #nixos list generations

      nixg = "sudo nix-collect-garbage"; #nixos delete garbage
      nixgd = "sudo nix-collect-garbage --delete-old"; #nixos delete garbage and old generations

      # --- USER ---
      ac = "${editor} ~/.config/nixos/modules/shell/aliases.nix";
      niric = "cd ~/.config/niri";

      lg = "lazygit";

      # --- SYSTEM ---
      logout = "niri msg action quit";
      g-status = "supergfxctl -g";
      g-int = "supergfxctl -m Integrated";
      g-hyb = "supergfxctl -m Hybrid";

      # --- MISC ---
      ls = "eza --icons=always --group-directories-first";
      ff = "fastfetch";

      # --- EDITORS ---
      v = "nvim";
      z = "zeditor";
    };
  };
}
