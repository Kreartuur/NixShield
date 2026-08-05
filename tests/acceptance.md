# Acceptance tests

Run after `switch` and reboot:

```bash
hostnamectl
systemctl --failed
systemctl status vmtoolsd
sudo nft list ruleset
sudo auditctl -l
journalctl --disk-usage
ss -lntup
```

Pentest:

```bash
command -v nmap ffuf sqlmap impacket-secretsdump netexec ifconfig
nmap --version
```

SOC:

```bash
command -v suricata zeek yara vol.py tcpdump
```
