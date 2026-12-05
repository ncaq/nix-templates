module Main
  ( main
  ) where

import Data.Text.IO qualified as T
import Himari
import Lib

main :: IO ()
main = T.putStrLn greeting
