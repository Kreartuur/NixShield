# Security decisions

## Complete systems rather than nested test VMs

Every role is installed directly on a dedicated VMware VM. This avoids nested QEMU/KVM requirements and tests the actual boot, filesystem and activation path.

## Hardware configuration remains local

The generated hardware and boot files are ignored by Git because they contain machine-specific disk and boot information.

## One VM per role

Separate VMs reduce cross-role contamination. In particular, administrative credentials should not coexist with pentest tooling in normal use.

## No embedded password

The repository declares a mutable user but does not commit a password or password hash.
