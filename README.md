# priyadi-overlay

A personal [Gentoo](https://www.gentoo.org/) ebuild repository (overlay).

## Installation

### Using `eselect repository` (recommended)

```sh
emerge --ask app-eselect/eselect-repository
eselect repository add priyadi git https://github.com/priyadi/priyadi-overlay.git
emaint sync --repo priyadi
```

### Manually via `repos.conf`

Copy the provided config and sync:

```sh
cp metadata/priyadi.conf /etc/portage/repos.conf/priyadi.conf
emaint sync --repo priyadi
```

## Usage

Once synced, packages can be installed as usual:

```sh
emerge --ask category/package
```

To pull in a package only from this overlay, use the `::priyadi` qualifier:

```sh
emerge --ask category/package::priyadi
```

## Layout

```
metadata/layout.conf   Repository metadata (masters, repo-name, manifest config)
profiles/repo_name     Canonical repository name: "priyadi"
profiles/categories    Categories defined by this overlay
```

## License

Ebuilds in this repository follow the license of their upstream packages.
Repository metadata is released into the public domain unless noted otherwise.
