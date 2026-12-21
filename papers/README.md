# Reading and building the papers

Choose either proof. Each language edition contains the entire argument. The two routes differ especially in §§6–7. Section 17 applies the result to the question posed in §1.1. For the historical comparisons and scope of the machine checks see [related work](../RELATED-WORK.md) and the [formalization report](../FORMALIZATION.md).

| Route | English | Chinese |
|---|---|---|
| Elementary | [PDF](elementary-en.pdf) · [source](elementary-en.tex) | [PDF](elementary-zh.pdf) · [source](elementary-zh.tex) |
| Structural | [PDF](structural-en.pdf) · [source](structural-en.tex) | [PDF](structural-zh.pdf) · [source](structural-zh.tex) |

## Building a single edition

Each source is a standalone LaTeX file with its bibliography included. Use Tectonic 0.17.0 with its TeX bundle, Latin Modern, and, for Chinese, xeCJK and Fandol fonts. A first run may need network access to fetch TeX resources. In this directory run, for example,

```sh
tectonic --keep-logs elementary-en.tex
```

Replace the filename to build another edition. Different TeX bundles or font versions can affect line and page breaks. The [checksums](../SHA256SUMS) refer to the files as distributed.
