# Vendas e entregas no e-commerce

Projeto de dados de ponta a ponta para responder: **onde a loja perde receita e satisfação do cliente?**

#### **Dashboard**

<img width="1737" height="985" alt="dashboard" src="https://github.com/user-attachments/assets/8463c308-8cb6-472d-af82-a9a16b39edca" />

## Arquitetura

CSVs (Olist) → Python (pandas, SQLAlchemy) → MySQL (`ecommerce_raw`) → views de análise (`ecommerce_dw`) → Power BI

## Principais resultados

Período: janeiro de 2017 a agosto de 2018. Considera pedidos entregues para receita e atraso.

- **R$ 13,18 milhões em receita de produtos** (sem frete), cerca de 96 mil pedidos e ticket médio de R$ 137.
- **O atraso está ligado a notas bem menores:** cerca de 2,3 nos pedidos atrasados, contra 4,3 nos entregues no prazo.
- **Receita concentrada:** SP, RJ e MG somam mais de 60%.
- **Atraso desigual entre estados:** AL (cerca de 21%), MA (18%) e SE (15%) têm as maiores taxas; SP fica perto de 5%.
- **Categorias líderes:** beleza e saúde, relógios e presentes, e cama, mesa e banho.

## Recomendações

1. Priorizar a análise das entregas para AL, MA e SE: transportadoras, prazos prometidos e origem dos vendedores.
2. Avisar o cliente quando houver risco de atraso e acompanhar se a nota melhora.
3. Acompanhar mensalmente o percentual de atraso junto com a nota média.

## Tratamento dos dados

| Situação                                   | Tratamento                          |
| -------------------------------------------- | ----------------------------------- |
| 610 produtos sem categoria                   | Classificados como "não informado" |
| 2.965 pedidos sem data de entrega            | Fora do cálculo de atraso          |
| 8 pedidos `delivered` sem data de entrega  | Registrados como inconsistência    |
| `review_id` repetido em pedidos diferentes | Linhas mantidas                     |
| Meses com dados incompletos                  | Fora do período analisado          |

## Limitações

- A relação entre atraso e nota é uma associação; não prova, sozinha, a causa.
- Estados com poucos pedidos podem ter percentuais instáveis.

## Como rodar

1. Baixe o *Brazilian E-Commerce Public Dataset by Olist* (Kaggle) para `data/raw/`.
2. No MySQL, rode `CREATE DATABASE ecommerce_raw CHARACTER SET utf8mb4;`
3. Crie o arquivo `.env`:
   `DB_URL=mysql+pymysql://USUARIO:SENHA@localhost:3306/ecommerce_raw?charset=utf8mb4`
4. Instale e carregue:
   ```bash
   pip install pandas sqlalchemy pymysql cryptography python-dotenv
   python src/extract.py
   ```
5. Execute `sql/modelo_dimensional.sql` no MySQL Workbench.
6. Abra o arquivo `.pbix` no Power BI e atualize os dados.
