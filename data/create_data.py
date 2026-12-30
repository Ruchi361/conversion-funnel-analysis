# Creates made-up daily product page data for 8 weeks
import numpy as np
import pandas as pd
from pathlib import Path

rng = np.random.default_rng(41)
products = {"Rolled Oats": (520, .115), "Peanut Butter": (430, .125), "Green Tea": (380, .105), "Trail Mix": (300, .11), "Protein Bar": (610, .12), "Sesame Oil": (240, .10)}
rows = []
for day in pd.date_range("2025-05-05", "2025-06-29"):
    for product, (views, cart) in products.items():
        for device, share, factor in [("Mobile", .74, .93), ("Desktop", .26, 1.12)]:
            v = rng.poisson(views * share)
            add = cart * factor
            if product == "Protein Bar" and device == "Mobile" and day >= pd.Timestamp("2025-06-02"):
                add *= 0.62                                # new mobile page with a lower buy button
            a = rng.binomial(v, add)
            c = rng.binomial(a, .56 if device == "Mobile" else .66)
            o = rng.binomial(c, .60 if device == "Mobile" else .76)
            rows.append((day.date(), product, device, v, a, c, o))
pd.DataFrame(rows, columns=["date", "product", "device", "page_views", "add_to_cart", "checkout", "orders"]).to_csv(Path(__file__).parent / "page_data.csv", index=False)
