module Day02.ProductValidatorComplex
  ( isValidProduct,
  )
where

isValidProduct :: String -> Bool
isValidProduct productId =
  not (null productId) && not (any isRepeatedChunk sizesToCheck)
  where
    idLength = length productId
    sizesToCheck = [k | k <- [1 .. idLength `div` 2], idLength `mod` k == 0]
    isRepeatedChunk k = concat (replicate (idLength `div` k) (take k productId)) == productId
