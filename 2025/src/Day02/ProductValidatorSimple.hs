module Day02.ProductValidatorSimple
  ( isValidProduct,
  )
where

isValidProduct :: String -> Bool
isValidProduct productId =
  not (null productId)
    && (odd idLength || front /= back)
  where
    idLength = length productId
    (front, back) = splitAt (idLength `div` 2) productId
