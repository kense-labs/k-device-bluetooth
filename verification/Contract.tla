---- MODULE Contract ----
\* sync: bafb675b592da98ed99f237865df842b8d1fa38a
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@bafb675
\* anchor accepted: verification/model.k:5@bafb675
\* anchor post: verification/model.k:5@bafb675
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {17,19}
Observed == {17,19}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@bafb675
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
