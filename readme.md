# Setup GDScript Formatter

A GitHub Action to install a specific version of **[GDScript Formatter](https://github.com/GDQuest/GDScript-formatter)** with optional caching support.

## Versioning

> [!IMPORTANT]
> This action does not use major version tags. Each release tag points to a specific commit. Pin your workflow to a release tag to use that release.

## Inputs

| Name | Description | Default |
| --- | --- | --- |
| `version` | Version of GDScript Formatter to install. | `latest` |
| `cache` | Whether to cache the GDScript Formatter installation. | `false` |

## Version

The `version` input is optional. When omitted, the action automatically resolves and installs the latest available version of GDScript Formatter.

You can still specify a specific version when needed:

```yaml
with:
  version: 0.28.0
```

## Cache

Set `cache` to `true` to enable caching and avoid downloading the same version on every workflow run.

```yaml
with:
  cache: true
```

## Supported Platforms

This action supports the following platforms:

| OS | Architecture |
| --- | --- |
| Linux | x86_64 |
| Linux | aarch64 |
| macOS | x86_64 |
| macOS | aarch64 |
| Windows | x86_64 |
| Windows | aarch64 |

## Example Workflow

```yaml
name: Format Check

on:
  push:
    branches:
      - main
  pull_request:
    branches:
      - main

jobs:
  format:
    runs-on: ubuntu-24.04

    steps:
      - name: Checkout
        uses: actions/checkout@v7

      - name: Setup GDScript Formatter
        uses: Modern-Arts-Research-Stories-Next/setup-gdscript-formatter@v1.0.0
        with:
          version: 0.28.0
          cache: true

      - name: Verify version
        run: gdscript-formatter --version
```
