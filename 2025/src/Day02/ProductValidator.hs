module Day02.ProductValidator
  ( isValidProduct,
  )
where

isValidProduct :: String -> Bool
isValidProduct id = 
  if odd (length id) then True
  else
    if front == back then False
    else True
  where
    sequenceSize = div (length id) 2
    front = take sequenceSize id
    back = drop (length id - sequenceSize) id
