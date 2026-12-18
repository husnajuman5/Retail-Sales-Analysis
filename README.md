# Retail Sales Analysis
Which products, regions and discounts make or lose money in a retail superstore?

**Tools:** SQL (SQLite), Python (Pandas, Matplotlib), Excel

**Data:** [Superstore Dataset](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final), 9,994 rows (2014-2017). One duplicate row was removed, leaving 9,993 order lines.

## Findings
- Sales of $2.30M produced $286K profit (12.5% margin).
- Lines discounted above 20% lost about $135K in total.
- Furniture had $742K sales but only a 2.5% margin. Tables lost $17.7K.
- Central had the weakest regional margin (7.9%); West the best (14.9%).
- Texas was the biggest loss-making state (-$25.7K).
- Sales rose from $484K (2014) to $733K (2017).

![Discounts](charts/discount_band.png)
![Sub-categories](charts/sub_category.png)

## Recommendations
1. Require approval for discounts above 20%.
2. Review pricing and discounts on Tables and Bookcases.
3. Investigate discounting in Texas, Ohio, Pennsylvania and Illinois.

These are patterns in past data; they do not prove that removing discounts would recover all the losses.

## Run it
`pip install pandas matplotlib`, then `python analysis.py`
