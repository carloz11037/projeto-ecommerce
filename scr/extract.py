import os
from pathlib import Path

import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine

# lê o endereço e a senha do banco no arquivo .env
load_dotenv()
engine = create_engine(os.environ["DB_URL"])

# repete para cada CSV da pasta data/raw
for arquivo in Path("data/raw/arquivo").glob("*.csv"):
    # define o nome da tabela: olist_orders_dataset vira orders
    tabela = arquivo.stem.replace("olist_", "").replace("_dataset", "")

    # lê o CSV
    df = pd.read_csv(arquivo)

    # envia para o MySQL (esta é a linha da parte 5)
    df.to_sql(tabela, engine, if_exists="replace", index=False, chunksize=10000)

    print(f"{tabela}: {len(df)} linhas")