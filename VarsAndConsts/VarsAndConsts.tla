---- MODULE VarsAndConsts ----
EXTENDS Naturals

CONSTANT N

VARIABLES count, total

TypeOK ==
  /\ count \in 0 .. N
  /\ total \in 0 .. 5

Init ==
  /\ count = 0
  /\ total = 0

Increment ==
  /\ count < N
  /\ total < 5
  /\ count' = count + 1
  /\ total' = total + 1

Reset ==
  /\ count = N
  /\ count' = 0
  /\ total' = total

Next == Increment \/ Reset

====