---- MODULE Contract ----
\* sync: 1ec361469c121c9bdd1cf87f8b1b06bcf54342f0
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@1ec3614
\* anchor accepted: verification/model.k:6@1ec3614
\* anchor post: verification/model.k:6@1ec3614
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,7,8}
Observed == {3,4,5,6,7,8}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@1ec3614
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
