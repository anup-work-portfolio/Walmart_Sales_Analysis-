# STEP 1: IMPORT LIBRARIES
import pandas as pd
import pymysql
from sqlalchemy import create_engine


df = pd.read_csv(r'E:\PROJECTS\Walmart Sales Analysis\Walmart.csv', encoding_errors='ignore')

print(df.duplicated().sum())
#Remove Duplicates
print(df.drop_duplicates(inplace=True))

#Dropping missing value rows
print(df.isnull().sum())
df.dropna(inplace=True)

#Removing dollar sign and changing dtype 
df['unit_price'] = df['unit_price'].str.replace('$', '').astype(float)

#New column
df['Total']= df['unit_price']* df['quantity']

print(df.head())

df.to_csv('Walmart_Clean_Data.csv', index= False)

