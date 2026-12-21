---- MODULE Contract ----
\* sync: 603ef0a4258058a8b1139bf0426a54ffe5666d5c
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@603ef0a
\* anchor accepted: verification/model.k:6@603ef0a
\* anchor post: verification/model.k:6@603ef0a
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,7,8}
Observed == {3,4,5,6,7,8}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@603ef0a
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
