A counter that increments until TLC reports an invariant violation.
Demonstrates the basic structure of a TLA+ module.
----------------------------- MODULE MySpec ----------------------------------

(***************************************************************************)
(* A minimal TLA+ module demonstrating the basic structure.                *)
(* A block comment is delimited by (* to *)                                *)
(***************************************************************************)
EXTENDS Naturals, TLC

VARIABLE x

Init == x = 0

Next ==
  /\ PrintT(<< "x is", x >>)
  /\ x' = x + 1

Bound == x < 5

=============================================================================
Modification History
* Initial version with a counter and a bound invariant