module Day02.ProductValidatorSimple where

isValidProduct :: String -> Bool
isValidProduct productId =
  not (null productId) &&
  (odd (length productId) || front /= back)
  where
    (front, back) = splitAt (length productId `div` 2) productId