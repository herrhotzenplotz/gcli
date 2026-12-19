---
title: gcli version 2.14.1 available
date: 2026-12-19
author: Nico Sonack
aside: POSIX and locale handling, perhaps even locale mishandling
---

What has changed with gcli 2.14.1
=================================

gcli 2.14.1 has been released [earlier this week](https://lists.sr.ht/~herrhotzenplotz/gcli-announce/%3CayKnvzKvVOYcMPDB@triton.lab.herrhotzenplotz.de%3E) and fixes a few minor issues.

However, these issues made gcli sort of unusable which is why I released a patched version.

A few explanations:

On modern systems you configure locales to specify how certain things are displayed or rendered.
Sometimes locales can change other behaviour such as sort order etc.

Timestamp formatting
--------------------

gcli respects the users locales and as such, e.g. timestamps are formatted in a way that matches the users choice.
The discovery made was that when a system had no locale available for `en_US.UTF-8` which is sometimes the case gcli would be erroring out because it couldn't format timestamps.

The issue was fairly trivial, the target buffer where the formatted timestamp would be put was sized to only fit timestamps of the `en_US` locales.
If the users choice resulted in a string that would overflow this buffer, gcli errored out resulting in the above mentioned error.

This has been fixed by using a buffer that is sufficiently large for all locales.

Markdown rendering
------------------

gcli uses liblowdown for rendering Markdown.
This is a nice-to-have since, even though Markdown should be human-readable, it often times isn't because it's passed through a formatter and translated into HTML or whatever other markup language.

The worst offenders are usually tables which tend to be utterly unreadable:

```
| Header | Whatever |
| -- | -- |
| Field contents | oh forget<br/><blink>multiline cells</blink> |
```

The markdown rendering code in gcli can be disabled:

- at compile time, with the configure flag `--disable-liblowdown`)
- at run-time, with a config option `default.render-markdown
- at run-time, with the cli flag `--no-markdown`
- at run-time, by setting the environment variable `GCLI_RENDER_MARKDOWN=no`

Since the rendering code in lowdown is locale-dependendent one must call `setlocale()` before calling into lowdown.
I have used the example from the lowdown manual pages which included a call to `setlocale`.
However, I missed the point that on startup the very first thing gcli does is to call `setlocale` and switch from the default `C` to the users environment choices.

Thus the call right before the lowdown setup was redundant.
Even worse, it hardcoded `en_US.UTF-8` which would error out when running on a system where this locale was unavailable.

This call was removed and now gcli is perfectly usable on systems with these setups.

## Thanks

Thanks to my collegues at `$work` for reporting and testing the bug fixes!

Wanna chat about gcli or have questions?
Join the IRC channel (#gcli on Libera.Chat) or send an E-Mail to the mailing list or me privately.
