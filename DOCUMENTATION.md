# Documentation

## Business problem

Orders for one product went down but page views did not. The team needs to know which step changed, on which device, and if it is a real change.

## Data

**page_data.csv** - one row per date, product and device

| Column | Meaning |
|---|---|
| date | 5 May to 29 June 2025 |
| product | 6 products |
| device | Mobile or Desktop |
| page_views | Product page visits |
| add_to_cart | Visits where the product was added to cart |
| checkout | Carts that reached checkout |
| orders | Orders placed |

## Calculations

- View to cart = add_to_cart ÷ page_views
- Cart to checkout = checkout ÷ add_to_cart
- Checkout to order = orders ÷ checkout
- Conversion = orders ÷ page_views

Rates are calculated from totals, not as an average of daily rates, because a day with few visits should not count the same as a busy day.

**Lost orders** = carts expected at the May rate - actual carts, multiplied by the usual cart to order rate for this product on mobile.

## Method

1. Full funnel, to see the size of each step
2. Split by device
3. Compare May and June (4 full weeks each) for every product and device
4. Weekly chart for the one that changed
5. z-test, to check if it could be chance

## Assumptions

- Each page view is treated as separate. In real data the same person can visit many times, so the z value would be smaller.
- This compares before and after. It is not a proper A/B test. Something else could have changed on the same day, which is why I also compared desktop and the other products.
