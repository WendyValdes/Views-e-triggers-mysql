use ecommerce;
 
-- View – Produtos e vendedores: Mostra quais produtos cada vendedor vende.
CREATE VIEW vw_products_sellers AS
SELECT 
    s.idSeller,
    s.SocialName AS seller_name,
    s.Location,
    p.idProduct,
    p.Pname,
    p.Category,
    p.Price
FROM seller s
JOIN productseller ps
ON s.idSeller = ps.idSeller
JOIN product p
ON ps.idProduct = p.idProduct;

-- View – Produtos e fornecedores: Mostra quais fornecedores fornecem cada produto.
CREATE VIEW vw_products_suppliers AS
SELECT 
    sup.idSupplier,
    sup.SocialName AS supplier_name,
    p.idProduct,
    p.Pname,
    p.Category,
    p.Price
FROM supplier sup
JOIN productsupplier ps
ON sup.idSupplier = ps.idSupplier
JOIN product p
ON ps.idProduct = p.idProduct;

-- View – Pedidos realizados por clientes
CREATE VIEW vw_orders_clients AS
SELECT 
    c.idClient,
    c.Fname,
    c.Lname,
    o.idOrder,
    o.OrderStatus,
    o.Payment,
    o.SendValue
FROM client c
JOIN orders o
ON c.idClient = o.idOrderClient;

-- Controle de acesso aos usuários
-- Criar usuário gerente
CREATE USER 'gerente'@'localhost'
IDENTIFIED BY '123456';

-- O gerente terá acesso às informações de seller e product através da view
GRANT SELECT
ON ecommerce.vw_products_sellers
TO 'gerente'@'localhost';

GRANT SELECT
ON ecommerce.vw_products_suppliers
TO 'gerente'@'localhost';

-- Criar usuário vendedor
CREATE USER 'seller_user'@'localhost'
IDENTIFIED BY '123456';

-- O vendedor terá acesso apenas aos produtos, sem acesso às informações de gerentes
GRANT SELECT
ON ecommerce.product
TO 'seller_user'@'localhost';


-- Criação de Trigger
-- Trigger BEFORE DELETE (remoção de clientes)
-- Quando um cliente exclui sua conta, salvamos os dados antes da exclusão.
-- Primeiro criamos uma tabela de histórico.
CREATE TABLE deleted_clients (
    idClient INT,
    Fname VARCHAR(10),
    Lname VARCHAR(20),
    CPF CHAR(14),
    deleted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Agora criamos o gatilho:
DELIMITER $$

CREATE TRIGGER before_client_delete
BEFORE DELETE ON client
FOR EACH ROW
BEGIN

INSERT INTO deleted_clients(idClient, Fname, Lname, CPF)
VALUES (OLD.idClient, OLD.Fname, OLD.Lname, OLD.CPF);

END $$

DELIMITER ;

-- Trigger BEFORE UPDATE (atualização de produto)
-- Quando o preço de um produto é atualizado, registramos essa alteração.
-- Primeiro criamos uma tabela de log.
CREATE TABLE product_price_log (
    idProduct INT,
    old_price FLOAT,
    new_price FLOAT,
    update_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Agora o gatilho:
DELIMITER $$

CREATE TRIGGER before_product_update
BEFORE UPDATE ON product
FOR EACH ROW
BEGIN

IF OLD.Price <> NEW.Price THEN

INSERT INTO product_price_log(idProduct, old_price, new_price)
VALUES (OLD.idProduct, OLD.Price, NEW.Price);

END IF;

END $$

DELIMITER ;