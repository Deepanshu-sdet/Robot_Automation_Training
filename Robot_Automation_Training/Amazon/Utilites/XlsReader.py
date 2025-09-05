import csv
from robot.api.deco import keyword, library
from collections import Counter
import pandas as pd
import string
import re
import math

@library(scope='GLOBAL')
class XlsReader:

    @keyword('Read Excel Data')
    def read_excel_data(self, filename):
        #return ProductName

        df = pd.read_excel(filename, sheet_name='Sheet1', usecols=['Product Name'], engine='openpyxl')
        df = df.dropna()
        ProductInfo = df['Product Name'].tolist()
        print(ProductInfo)
        return ProductInfo
    
    @keyword('Write Price To Excel')
    def write_price_to_excel(self, filename, row_index, price):
        # Read the entire sheet to retain structure
        df = pd.read_excel(filename, sheet_name='Sheet1', engine='openpyxl')

        # Update the price at the specific row
        df.at[row_index, 'Price'] = price

        # Write it back to the same Excel file
        df.to_excel(filename, index=False, engine='openpyxl')