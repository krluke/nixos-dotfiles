{ ... }:
{
  programs.git = {
    enable = true;
    settings = {
      user.name = "krluke";
      user.email = "luke_kobayashi@outlook.com";
      alias = {
        st = "status";
        co = "checkout";
        br = "branch";
        ci = "commit";
        lg = "log --oneline --graph --decorate";
      };
    };
  };
}
