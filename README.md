# Conversion Funnel Analysis

Page views, add to cart, checkout and orders for 6 products over 8 weeks. I look for the step where customers leave and check why orders for one product went down.

![Funnel](images/funnel.png)

## Findings

**Mobile converts at 3.4% and desktop at 6.4%.** Mobile brings 74% of the visits. It is lower at every step, and the biggest gap is from checkout to order (60% against 75%).

**Protein Bar on mobile dropped from 11.3% to 6.7%** view to cart. It started on 2 June, the day a new mobile page went live. Desktop and the other products hardly changed.

![Protein Bar](images/protein_bar.png)

**The drop is not by chance.** A z-test for two proportions gives z = -12.7. Anything below -1.96 is already unlikely to be chance.

**It cost about 194 orders in 4 weeks.**

## Suggestion

1. Go back to the old mobile page for Protein Bar
2. Test the new page with half of the visitors before using it again
3. Check the payment step on mobile

## Files

- `funnel_analysis.ipynb` - analysis with output
- `sql/funnel.sql` - queries
- `data/page_data.csv` - made-up data, with a page problem added on purpose
- [`DOCUMENTATION.md`](DOCUMENTATION.md) - columns, formulas and assumptions

**Tools:** SQL (DuckDB), Python, Matplotlib
