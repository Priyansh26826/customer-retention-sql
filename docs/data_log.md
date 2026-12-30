# Data log
Raw rows: 20,692,840
- Removed 108,885 rows with no session ID or price <= 0
  (includes 127 purchases worth -3,825)
- Removed 1,090,747 exact duplicates
  (985,920 remove_from_cart, 102,899 cart, 1,030 view, 898 purchase)
Clean rows: 19,493,208
Revenue: 6,348,005 before, 6,348,268 after. The purchase rows removed
with positive prices were worth about 3,563, under 0.1% of revenue.
17.4% of November and December first-time buyers ordered again on a later day within 60 days.
60-day repeat rate (Nov-Dec first-time buyers): 17.4%
Median days to second order (returners, Oct-Dec): 21
Biggest cohort drop: month 0 to month 1
Top 10% of buyers (11,052 people) bring in 43% of revenue (Oct-Feb)
Buyers with 2+ orders: about 21% of buyers, 48% of revenue (Oct-Feb)
Nov-Dec first orders: 3+ items repeat more than 1-2 items in every value band
(16.3 vs 10.0, 19.4 vs 11.1, 23.4 vs 11.8). A link, not proof of cause.

Test: bundle offer ("buy 3, save"), random half of shoppers with no earlier purchase
Main metric: 60-day repeat rate of first-time buyers
Guardrail: revenue per shopper must not fall
Size: about 5,750 first-time buyers per group (to detect 17.4% -> 19.4%)
Caution: also check the share who make a first purchase, since the offer can change who buys

Cookie Cats, 7-day retention: gate_30 19.02%, gate_40 18.20%
(gap -0.82, 95% CI -1.33 to -0.31, z -3.16)
Decision: don't move to level 40. But the split is uneven (split_z 2.63),
so check assignment with engineers before relying on it.
Cookie Cats, 1-day retention: gap -0.59 (95% CI -1.24 to 0.06, z -1.78), not conclusive