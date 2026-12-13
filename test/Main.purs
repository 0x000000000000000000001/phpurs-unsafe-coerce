module Test.Main where

import Prelude

import Effect (Effect)
import Test.Assert (assertEqual)
import Unsafe.Coerce (unsafeCoerce)

newtype Foo = Foo String

newtype Bar = Bar String

derive instance eqBar :: Eq Bar

instance showBar :: Show Bar where
  show (Bar s) = "Bar " <> show s

coerceFoo :: Foo -> Bar
coerceFoo = unsafeCoerce

coerceFoos :: forall f. Functor f => f Foo -> f Bar
coerceFoos = unsafeCoerce

main :: Effect Unit
main = do
  assertEqual { actual: coerceFoo (Foo "hello"), expected: Bar "hello" }
  assertEqual
    { actual: coerceFoos [ Foo "Hello", Foo " ", Foo "World" ]
    , expected: [ Bar "Hello", Bar " ", Bar "World" ]
    }
  assertEqual { actual: (unsafeCoerce 123 :: Int), expected: 123 }
  assertEqual { actual: (unsafeCoerce true :: Boolean), expected: true }
