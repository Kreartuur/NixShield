{ pkgs, ... }:
{
  # Keep Bash as the default login shell on every NixShield system.
  programs.bash = {
    completion.enable = true;

    shellAliases = {
      ll = "ls -lah --color=auto";
      la = "ls -A --color=auto";
      l = "ls -CF --color=auto";
      grep = "grep --color=auto";
    };

    promptInit = ''
      if [[ $TERM != "dumb" ]]; then
        PS1='\[\e[1;32m\][\u@\h\[\e[0m\]:\[\e[1;34m\]\w\[\e[0m\]]\\$ '
      fi
    '';
  };

  environment.systemPackages = with pkgs; [
    bash-completion
  ];
}
