-- A method installed by name is captured as function.method, an installed operator
-- as operator, their domain types as type.parameter.
f ZZ := x -> x
-- <- function.method
--^ type.parameter
--   ^ keyword.operator

f(ZZ, QQ) := (a, b) -> a
-- <- function.method
-- ^ type.parameter
--    ^ type.parameter

Core$net ZZ := x -> x
-- <- function.method

ZZ + QQ := (a, b) -> a
-- <- type.parameter
-- ^ operator
--   ^ type.parameter

- ZZ := x -> x
-- <- operator
--^ type.parameter

not ZZ := x -> x
-- <- operator
--  ^ type.parameter

Core$not ZZ := x -> x
-- <- operator

ZZ and ZZ := (a, b) -> a
-- ^ operator
-- ^ !keyword.operator

ZZ ! := x -> x
-- <- type.parameter
-- ^ operator

Sequence_* := x -> x
-- <- type.parameter
--      ^ operator

-- Adjacency with a capitalized left operand installs on a pair of types.
Matrix Vector := (M, v) -> M
-- <- type.parameter
--     ^ type.parameter

-- Spelled-out adjacency is not a method sign.
ZZ Core$SPACE QQ := (a, b) -> a
-- ^ keyword.operator

f ZZ := String => x -> x
--      ^ type.parameter
--             ^ keyword.operator

installAssignmentMethod(symbol _, T, ZZ, f)
-- <- function.builtin
--                             ^ operator
--                                ^ type.parameter
--                                   ^ type.parameter
