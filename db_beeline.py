import pandas as pd
from sqlalchemy import create_engine

# создаем подключение к бд
engine = ("postgresql+psycopg2://anna:postgres@localhost:5432/beeline")

# читаем excel
df = pd.read_excel("beeline_test.xlsx", sheet_name= "Таблица t_orders")

# проверяем данные
print(df.head())
print(df.info())

# загружаем в postrges
df.to_sql("t_orders", engine, if_exists="append", index=False)

# проверка
print("данные успешно загружены")