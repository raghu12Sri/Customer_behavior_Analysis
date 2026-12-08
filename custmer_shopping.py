import pandas as pd
import numpy as np
from sqlalchemy import create_engine

customer_behavior = pd.read_csv(r"C:\Users\336122\OneDrive - NTT DATA, Inc\Desktop\Projects\Customer_behavior\customer_shopping_behavior.csv",dtype=str)
print(customer_behavior.describe)
print(customer_behavior.info())
print(customer_behavior.head(10))
print(customer_behavior.tail(10))
print(customer_behavior.shape)
print(customer_behavior.columns)
customer_behavior['age'] = customer_behavior['age'].astype(int)
print(customer_behavior.dtypes)
# for multiple column 
customer_col = [ 'customer_id', 'purchase_amount', 'previous_purchases','purchase_frequency_days']

for col in customer_col:
    customer_behavior[col] = pd.to_numeric(customer_behavior[col], errors='coerce').astype(int)

customer_behavior['review_rating'] = customer_behavior['review_rating'].astype(float)
print(customer_behavior.dtypes)



engine = create_engine(
    "postgresql+psycopg2://postgres:postgres@localhost:5432/cutomer_behavior"
)


# automatically create table and import data
customer_behavior.to_sql(
    "customer_behaviour",
    engine,
    if_exists="replace",
    index=False,
    chunksize=5000
)

print("data Imported Successfully!")

print(customer_behavior.columns)
