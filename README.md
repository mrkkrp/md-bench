# Markdown benchmarks

The same markdown document rendered to HTML with [`cmark`][cmark],
[`commonmark`][commonmark], [`mmark`][mmark], and [`pandoc`][pandoc], to
compare how fast they run and how much they allocate. The [readme of
MMark][mmark-performance] quotes the results.

## Rules

* Each library parses the document and renders it to HTML, and the result
  is evaluated in full (`src/MD.hs`), so the time covers both.
* The document is the readme of Megaparsec 6.3.0 (`data/README.md`, 19 KB),
  with headings, paragraphs, lists, links, inline code, and code blocks.
* Every package is compiled with `-O2`, see `cabal.project`.

## Running

```console
$ cabal bench --benchmark-options='--csv results.csv --stdev 1'
```

## Results

Mean time, bytes allocated, and bytes copied by the garbage collector per
rendering, measured with [tasty-bench][tasty-bench] (`results.csv`):

| | Time | Allocated | Copied |
|---|---:|---:|---:|
| `cmark` | 185 μs | 41.1 KB | 193 B |
| `mmark` | 3.50 ms | 19.4 MB | 1.04 MB |
| `commonmark` | 5.10 ms | 27.1 MB | 3.49 MB |
| `pandoc` | 9.99 ms | 56.1 MB | 3.42 MB |

GHC 9.14.2 on an AMD Ryzen AI 9 HX 370; `cmark` 0.6.1, `commonmark` 0.4,
`mmark` 0.1.0.3 with `megaparsec` 10.0.1, and `pandoc` 3.15.

`cmark` binds the C reference implementation, so the memory it allocates in
C does not show up in these figures.

## License

Copyright © 2017–present Mark Karpov

Distributed under BSD 3 clause license.

[cmark]: https://hackage.haskell.org/package/cmark
[commonmark]: https://hackage.haskell.org/package/commonmark
[mmark]: https://hackage.haskell.org/package/mmark
[mmark-performance]: https://github.com/mmark-md/mmark#performance
[pandoc]: https://hackage.haskell.org/package/pandoc
[tasty-bench]: https://hackage.haskell.org/package/tasty-bench
