module Main (main) where

import Data.Text.IO qualified as T
import Test.Tasty.Bench

import MD

main :: IO ()
main =
  defaultMain
    [ env (T.readFile "data/README.md") $ \input ->
        bgroup
          "render"
          [ bench "mmark" (nf mmarkTest input),
            bench "commonmark" (nf commonmarkTest input),
            bench "cmark" (nf cmarkTest input),
            bench "pandoc" (nf pandocTest input)
          ]
    ]
