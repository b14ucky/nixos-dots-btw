{ ... }:

{
  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.fastfetch.enable = true;
  programs.fzf.enable = true;
  programs.eza.enable = true;
  programs.ripgrep.enable = true;

  programs.btop = {
    enable = true;
    settings = {
      color_theme = "tokyo-night";
      theme_background = false;
      vim_keys = true;
      proc_sorting = "memory";
    };
  };
}
