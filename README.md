# flake off eh?

This is for my macOS systems only.

## initial setup:

```sh
curl -L https://nixos.org/nix/install | sh
mkdir -p ~/.config/nix
echo 'experimental-features = nix-command flakes' > ~/.config/nix/nix.conf
```

logout/in, and then:

```sh
source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
git clone git@github.com:plicease/nix-config.git ~/dev/nix-config
cd ~/dev/nix-config
nix profile add '.#default'
```

## updates

add a new package: add it to the `paths` list in `flake.nix` (keep the list
alphabetical; use `(custom "name")` for packages defined in `packages/`), then
commit and push:

```sh
git add flake.nix
git commit -m "add <package>"
git push
```

then deploy (below).

update nixpkgs:

```sh
source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
nix flake update
git add flake.lock
git commit -m "Update nixpkgs"
git push
```

deploy:

```sh
source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
cd ~/dev/nix-config
git pull
nix profile upgrade nix-config --refresh
```

(`nix profile add` is only needed on the first install; if `nix-config` is
already in the profile it just warns `'nix-config' is already added`.)

