---- MODULE Contract ----
\* sync: e7ab40f44aa70b486f20bdd1c93daa006e7a0000
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@e7ab40f
\* anchor accepted: verification/model.k:5@e7ab40f
\* anchor post: verification/model.k:5@e7ab40f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8,9,10,11,14,15,16,17,20,21,22,23}
Observed == {7,8,9,10,11,14,15,16,17,20,21,22,23}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@e7ab40f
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
