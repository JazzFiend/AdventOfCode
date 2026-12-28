module Day02.ProductValidatorSimple
  ( isValidProduct,
  )
where

isValidProduct :: String -> Bool
isValidProduct id =
  if odd (length id) then True
  else
    front /= back
  where
    sequenceSize = div (length id) 2
    front = take sequenceSize id
    back = drop (length id - sequenceSize) id
