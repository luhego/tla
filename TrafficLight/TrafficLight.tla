---- MODULE TrafficLight ----
EXTENDS Naturals

VARIABLE light

TypeOK == light \in { "red", "green", "yellow" }

ToGreen ==
  /\ light = "red"
  /\ light' = "green"

ToYellow == /\ light = "green"
  /\ light' = "yellow"

ToRed ==
  /\ light = "yellow" /\ light' = "red"


Init == light = "red"

Next ==
  \/ ToGreen
  \/ ToYellow
  \/ ToRed


NeverSkipYellow == [][( light = "green" ) => ( light' # "red" )]_light

====