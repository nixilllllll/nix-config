{ ... }:

let
  editor = "hx";
in

{
    home.shellAliases = {
      # --- NIX ---
      nix-conf = "cd ~/.config/nixos";
      alias-conf = "${editor} ~/.config/nixos/home/aliases.nix";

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
}
