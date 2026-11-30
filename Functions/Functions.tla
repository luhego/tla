---- MODULE Functions ----
EXTENDS Naturals

CONSTANTS Keys

VARIABLE store

TypeOK == store \in [Keys -> Nat]

Init == store = [k \in Keys |-> 0]

Put(k, v) ==
  /\ v \in 0 .. 10
  /\ store' = [store EXCEPT ![k] = v]

Increment(k) ==
  /\ store[k] < 11
  /\ store' = [store EXCEPT ![k] = @ + 1]

Next == \E k \in Keys: \/ \E v \in 0 .. 10: Put(k, v)
                       \/ Increment(k)

AllBounded == \A k \in Keys: store[k] <= 11

====