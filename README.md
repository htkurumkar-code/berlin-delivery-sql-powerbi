# Berlin Delivery Performance and Promo Analysis (SQL + Power BI)

Sample project built to practise SQL and Power BI on a food-delivery scenario similar to Lieferando in Berlin.
**All data is synthetic sample data (3,914 orders, Sep-Nov 2026, 46 restaurants and grocery stores). It is not real company data.**

## Business question
Where and when do deliveries run late, and do promotions or grocery orders change basket size and delivery time?

## Tools
- SQLite and DB Browser for SQLite (queries in `JET_queries.sql`)
- - Power BI Desktop (`JET_Delivery_Dashboard_v2.pbix`)
 
  - ## SQL skills shown
  - Joins, GROUP BY, CASE WHEN, HAVING, CTEs, window functions (RANK, LAG).
 
  - ## Key findings (3,822 delivered orders)
  - - 46.3% of deliveries were later than promised; average delivery time was 33.3 minutes.
    - - Evening peak is the problem: 69.6% of orders at 6 pm and 75.2% at 7 and 8 pm were late, against about 26-28% at 11 am, 1 pm and 5 pm.
      - - Late rates are fairly similar across districts (roughly 42-51%); Charlottenburg (51.1%) and Mitte (49.5%) are highest.
        - - Promo orders (812, about 21%) had almost the same basket value as non-promo orders (25.17 vs 25.04 EUR), so the discount reduced what customers paid (21.39 vs 25.04 EUR) without lifting basket size.
          - - Grocery orders had larger baskets (31.77 vs 24.03 EUR) and shorter delivery times (23.1 vs 34.9 minutes) than restaurant orders, with a similar late rate (45.7% vs 46.4%).
           
            - ## Possible recommendation
            - Add courier capacity or adjust delivery promises between 6 and 8 pm, and test targeted promos instead of broad discounts.
           
            - ## Files
            - - `generate_data.py`: Python script that creates the synthetic sample data (`orders.csv` and `restaurants.csv`)
              - - `restaurants.csv`: restaurant list. `orders.csv` is created by running `python generate_data.py`
                - - `jet_orders.db`: SQLite database (load the two CSV files into tables named `orders` and `restaurants`)
                  - - `JET_queries.sql`: 7 queries
                    - - `JET_Delivery_Dashboard_v2.pbix`: Power BI dashboard
                      - 
