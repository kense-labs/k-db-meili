---- MODULE Contract ----
\* sync: 4b4698363bbc012ad63e020f2e034f1c37775984
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@4b46983
\* anchor accepted: verification/model.k:5@4b46983
\* anchor post: verification/model.k:5@4b46983
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,5,7,8,9,10,12,13,14,15}
Observed == {2,3,4,5,7,8,9,10,12,13,14,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@4b46983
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
