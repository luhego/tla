---- MODULE Sets ----
EXTENDS Naturals, FiniteSets

VARIABLE picked

Colors == { "red", "green", "blue", "black" }

Init == picked = {}

AddColor ==
  /\ Cardinality(picked) < Cardinality(Colors)
  /\ \E c \in Colors: /\ c \notin picked
                      /\ picked' = picked \union { c }

RemoveColor ==
  /\ picked # {}
  /\ \E c \in picked: picked' = picked \ { c }


Next == AddColor \/ RemoveColor

TypeOK == picked \subseteq Colors

AlwaysSmall == Cardinality(picked) <= Cardinality(Colors)

====