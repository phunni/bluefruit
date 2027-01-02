# bluefruit &nbsp; [![bluebuild build badge](https://github.com/phunni/bluefruit/actions/workflows/build.yml/badge.svg)](https://github.com/phunni/bluefruit/actions/workflows/build.yml)

See the [BlueBuild docs](https://blue-build.org/how-to/setup/) for quick setup instructions for setting up your own repository based on this template.

> [!WARNING]
> This is an image I've built for my local systems. It expects and AMD CPU and GPU and is not guarunteed to work on anyone else's computers. Use is entirely at your own risk.

## Installation

### Switching from current bootc-based system (Currently only supported method - although you can try and generate a Live ISO)

If you already have a bootc-based system (e.g. Fedora Vauxite), you can switch directly.

First to the unsigned image (system will reboot):  
```sh
sudo bootc switch --apply ghcr.io/fiftydinar/xfce-aerolike:latest
```

Then to the signed image (system will reboot):  
```sh
sudo bootc switch --enforce-container-sigpolicy --apply ghcr.io/fiftydinar/xfce-aerolike:latest
```

Then after boot for a clean /home state, create a new user and set a password:  
```sh
sudo useradd -m -G wheel <username>
sudo passwd <username>
```

Login to the new user and optionally delete the old user:  
```sh
sudo userdel -r <username>
```

## Caveats

This image is based on the experimental work of [arch-bootc](https://github.com/fiftydinar/arch-bootc) base image, so some issues might arise.  

- Using different initramfs other than `dracut` is unsupported  
  - Using `mkinitcpio` and others might work with some modifications, but upstream primarily uses `dracut`, which is also used here
- Secure boot doesn't work and is unsupported  
  - Live-ISO tooling currently does not cover this


## ISO

If build on Fedora Atomic, you can generate an offline ISO with the instructions available [here](https://blue-build.org/how-to/generate-iso/#_top). These ISOs cannot unfortunately be distributed on GitHub for free due to large sizes, so for public projects something else has to be used for hosting.

## Verification

These images are signed with [Sigstore](https://www.sigstore.dev/)'s [cosign](https://github.com/sigstore/cosign). You can verify the signature by downloading the `cosign.pub` file from this repo and running the following command:

```bash
cosign verify --key cosign.pub ghcr.io/phunni/bluefruit
```
## Credits

With thanks to [fifty-dinar](https://github.com/fiftydinar//xfce-aerolike/) for pioneering arch with bluebuild and because my initial attempts heavily relied on his recipes. Also thanks to all those in the BlueBuild Discord community for help and encouragement.
