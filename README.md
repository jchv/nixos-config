# nixos-config
This is my NixOS desktop configuration repositories. It stores my configurations
for my desktop machines. The actual `/etc/nixos` directory is populated with a
small proxy flake that includes this one, overrides Nixpkgs and returns these
outputs. This exists so that unattended Nixpkgs upgrades are still possible
without giving effective root access to the user and without requiring text
editors to need root access to edit the nixos-config.

## SOPS setup
```
# Set up SOPS key for machine
sudo install -d -m 0700 /var/lib/sops-nix
sudo age-keygen -pq -o /var/lib/sops-nix/age-pq.txt

# Get the SOPS recipient to add to .sops.yaml
sudo age-keygen -y /var/lib/sops-nix/age-pq.txt
```
