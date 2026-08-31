# GstarCAD Cleanup Tools 🧹

One-command drawing cleanup: purge unused items, merge duplicate geometry, and generate a health report for any DWG.

Works with **GSTARCAD**, AutoCAD, ZWCAD, and BricsCAD.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

## Contents

- [About](#about)
- [Scripts Overview](#scripts-overview)
- [Quick Start](#quick-start)
- [Compatibility](#compatibility)
- [Contributing](#contributing)
- [License](#license)

## About

Drawings grow messy fast: unused layers, stray blocks, duplicate lines, leftover styles. These free tools automate the boring cleanup work:

- `CleanAll` purges every unused item and merges duplicate geometry in one step
- `DupMerge` removes overlapping lines and arcs on the same layer
- A Python script audits a folder of DWGs and prints a cleanup report

All scripts are tested with **[GSTARCAD](https://www.gstarcad.net)** and major DWG-based CAD platforms.

## Scripts Overview

| Script | Description |
|--------|-------------|
| `clean-all.lsp` | Purge unused items and run OVERKILL in one command |
| `dup-merge.lsp` | Merge overlapping lines, arcs, and polylines |
| `cleanup-report.py` | Audit a folder of DWGs and print a health report |

## Quick Start

### AutoLISP

1. Download a `.lsp` file
2. Run `APPLOAD` and load the file
3. Type `CleanAll` or `DupMerge`

### Python

```bash
python scripts/cleanup-report.py ./drawings
```

## Compatibility

Standard AutoLISP and ezdxf only. Tested on GstarCAD 2026/2027. For more
drawing-management tips, check the [GSTARCAD Blog](https://blog.gstarcad.net)
or the free [GstarCAD tutorials](https://www.gstarcad.net/cad/).

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

MIT — see the [LICENSE](LICENSE) file.
