# Tool collections

This directory groups role-oriented packages into reusable NixOS modules.
Profiles import the collections they need instead of maintaining long package
lists directly.

| Module | Purpose | Imported by |
|---|---|---|
| `python.nix` | Python 3.14 runtime | Pentest |
| `recon.nix` | Network and service discovery | Pentest |
| `web.nix` | Web application testing | Pentest |
| `windows.nix` | Windows and Active Directory testing | Pentest |
| `passwords.nix` | Password auditing | Pentest |
| `exploitation.nix` | Authorized exploitation framework | Pentest |
| `connectivity.nix` | VPN connectivity | Pentest |
| `forensics.nix` | SOC and DFIR tools | SOC |
| `administration.nix` | Administration tools | Admin |
| `productivity.nix` | Daily desktop applications | Workstation |

Adding a package to one of these modules makes it available to every profile
that imports the module after the next build and switch.
