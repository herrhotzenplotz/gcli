---
title: Installing GCLI
---

# Installing GCLI

## Through package manager

If you're on FreeBSD you can just install gcli by running the
following command:

    # pkg install gcli

On NetBSD you can run:

    # pkgin install gcli

On Ubuntu, Debian, Devuan and the like you can run:

    # apt install gcli

On ArchLinux you can either use the AUR manually or use your favourite AUR helper:

    # yay -S gcli

## Compile the source code

Other operating systems may currently require manual compilation and installation.

### Windows NT Notes

It is entirely possible to build gcli on Windows using
[MSYS2](https://msys2.org). Please follow their instructions on
how to set up a development environment.

### Generic build instructions

For this purpose go to
[https://herrhotzenplotz.de/gcli/releases](https://herrhotzenplotz.de/gcli/releases)
and choose the latest release. Then download one of the tarballs.

For version 2.14.1 this would be:

https://herrhotzenplotz.de/gcli/releases/gcli-2.14.1/gcli-2.14.1.tar.xz

Now that you have a link, you can download it, extract it, compile the
code and install it:

    $ mkdir ~/build
    $ cd ~/build
    $ curl -4LO https://herrhotzenplotz.de/gcli/releases/gcli-2.14.1/gcli-2.14.1.tar.xz
      % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                     Dload  Upload   Total   Spent    Left  Speed
    100  342k  100  342k    0     0  2739k      0 --:--:-- --:--:-- --:--:-- 2736k
    $ ls
    gcli-2.14.1.tar.xz
    $

Install the dependencies for building gcli:

e.g. on Debian systems:

    # apt install libcurl4-openssl-dev pkgconf build-essential

or on MSYS2:

    $ pacman -S libcurl-devel pkgconf

Extract the tarball:

    $ tar xf gcli-2.14.1.tar.xz
    $ cd gcli-2.14.1

Configure, build and install gcli:

    $ ./configure
    ...
    $ make
    ...
    $ make install

Check that the shell finds gcli:

    $ which gcli
    /usr/local/bin/gcli
    $
    $ gcli version
    gcli 2.14.1 (amd64-unknown-freebsd15.2)
    Using libcurl/8.24.0 OpenSSL/3.5.9 zlib/1.4 brotli/1.2.1 zstd/1.5.7 libidn2/2.3.8 libpsl/0.23.3 libssh2/1.11.1 nghttp2/1.70.0 mit-krb5/1.22.3
    Using vendored pdjson library
    Using libedit version 2.11
    Using liblowdown

    Project website: https://sr.ht/~herrhotzenplotz/gcli
    Bug reports: https://lists.sr.ht/~herrhotzenplotz/gcli-discuss
    Copyright Nico Sonack <nsonack@herrhotzenplotz.de> and contributors.
    $

### Advanced Windows Environment Setup

In case you want to use the installed gcli from outside MSYS2 (e.g.
in cmd.exe) you may wish to update the `Path` environment variable
and add the `C:\msys2\usr\bin` directory to it. Make sure you have
the library paths set up correctly.
