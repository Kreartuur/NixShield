{ ... }:
{
  security.auditd.enable = true;
  security.audit = {
    enable = true;
    backlogLimit = 8192;
    failureMode = "printk";
    rules = [
      "-w /etc/passwd -p wa -k identity"
      "-w /etc/group -p wa -k identity"
      "-w /etc/sudoers -p wa -k privilege"
      "-w /etc/ssh/sshd_config -p wa -k sshd"
      "-w /nix/var/nix/profiles -p wa -k nix_profiles"
      "-a always,exit -F arch=b64 -S execve -F euid=0 -k root_commands"
    ];
  };
}
