import casserole
import std/[options, unittest, json]
import ./auxOtherFile

suite "Getting branch":
  test "Can get branch for custom type":
    check Option[string].branchEnum() is OptionTag

  test "Can get branch for cased type":
    check branchEnum(SomeType) is enum

suite "Getting fields":
  test "Can get fields for custom type":
    check branchTuple(Option[string], OptionTag.Some) is tuple[value: string]

  test "Can get fields for cased type":
    check SomeType.branchTuple(branchEnum(SomeType).A) is tuple[A: int]

suite "isNamed":
  test "Custom type":
    check not isNamed(Option[string])
    check not isNamed(JsonNode)

  test "Normal cased object":
    type
      IntOrString {.cased.} = object
          case
          of Int:
            val: int
          of String:
            # Notice that field names can be shared
            val: string

    check not isNamed(SomeType)
    check isNamed(IntOrString)
