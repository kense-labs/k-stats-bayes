---- MODULE Contract ----
\* sync: d8b221b030532422c957425f7358f48ac76c0031
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@d8b221b
\* anchor accepted: verification/model.k:6@d8b221b
\* anchor post: verification/model.k:6@d8b221b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,7,8,9,11,12,13,14}
Observed == {6,7,8,9,11,12,13,14}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@d8b221b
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
