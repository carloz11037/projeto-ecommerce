-- Cria as views do modelo de análise. Não altera as tabelas originais.
CREATE DATABASE IF NOT EXISTS ecommerce_dw CHARACTER SET utf8mb4;

-- Produtos
CREATE OR REPLACE VIEW ecommerce_dw.dim_produto AS
SELECT product_id,
       COALESCE(product_category_name, 'não informado') AS categoria
FROM ecommerce_raw.products;

-- Clientes
CREATE OR REPLACE VIEW ecommerce_dw.dim_cliente AS

SELECT customer_id,
       customer_unique_id,
       customer_city  AS cidade,
       customer_state AS estado
FROM ecommerce_raw.customers;

-- Pedidos: uma linha por pedido
CREATE OR REPLACE VIEW ecommerce_dw.fato_pedidos AS
SELECT order_id,
       customer_id,
       order_status AS status,
       DATE(order_purchase_timestamp) AS data_compra,
       DATEDIFF(order_delivered_customer_date,
                order_estimated_delivery_date) AS dias_atraso
FROM ecommerce_raw.orders;

-- Itens vendidos: uma linha por item de cada pedido
CREATE OR REPLACE VIEW ecommerce_dw.fato_itens AS
SELECT order_id,
       order_item_id,
       product_id,
       seller_id,
       price         AS valor_produto,
       freight_value AS valor_frete
FROM ecommerce_raw.order_items;

-- Avaliações: uma linha por avaliação e pedido
CREATE OR REPLACE VIEW ecommerce_dw.fato_avaliacoes AS
SELECT review_id,
       order_id,
       review_score AS nota
FROM ecommerce_raw.order_reviews;

-- Conferência: quantidade de linhas em cada view
SELECT 'dim_produto' AS nome, COUNT(*) AS linhas FROM ecommerce_dw.dim_produto
UNION ALL SELECT 'dim_cliente', COUNT(*) FROM ecommerce_dw.dim_cliente
UNION ALL SELECT 'fato_pedidos', COUNT(*) FROM ecommerce_dw.fato_pedidos
UNION ALL SELECT 'fato_itens', COUNT(*) FROM ecommerce_dw.fato_itens
UNION ALL SELECT 'fato_avaliacoes', COUNT(*) FROM ecommerce_dw.fato_avaliacoes;

