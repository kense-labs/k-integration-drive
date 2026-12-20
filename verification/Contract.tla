---- MODULE Contract ----
\* sync: f1e4e1a073a6088ef969438af0802949643bc530
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f1e4e1a
\* anchor accepted: verification/model.k:5@f1e4e1a
\* anchor post: verification/model.k:5@f1e4e1a
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,7,9,11}
Observed == {5,7,9,11}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f1e4e1a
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
