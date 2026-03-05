Desafio DIO – Views, Controle de Acesso e Triggers no MySQL

-- Descrição do Projeto

Este projeto foi desenvolvido como parte de um desafio prático de **Banco de Dados SQL** na plataforma DIO.
O objetivo foi aplicar conceitos de **Views, controle de permissões de usuários e Triggers** em um banco de dados de **e-commerce** utilizando **MySQL**.

O banco de dados utilizado no projeto foi o **`ecommerce`**, contendo tabelas relacionadas a clientes, pedidos, produtos, vendedores e fornecedores.


-- Objetivos do Desafio

* Criar **Views** para facilitar consultas e organizar informações.
* Implementar **controle de acesso** a partir de diferentes tipos de usuários.
* Criar **Triggers** para registrar alterações e evitar perda de dados.
* Demonstrar a aplicação prática de **DDL e automação no banco de dados**.


-- Estrutura do Banco de Dados

O banco de dados utilizado contém as seguintes tabelas principais:

* `client`
* `orders`
* `product`
* `productorder`
* `productseller`
* `productsupplier`
* `productstorage`
* `seller`
* `supplier`

Essas tabelas representam um cenário simplificado de **comércio eletrônico**.


-- Views Criadas

As **Views** foram criadas para facilitar consultas e controlar acesso às informações.

### `vw_products_sellers`

Exibe os produtos associados aos vendedores.

### `vw_products_suppliers`

Mostra quais fornecedores fornecem determinados produtos.

### `vw_orders_clients`

Apresenta os pedidos realizados pelos clientes.

Essas views permitem consultas mais simples e organizadas sem acessar diretamente todas as tabelas relacionadas.


-- Controle de Acesso

Foram criados diferentes usuários para demonstrar **controle de permissões no banco de dados**.

### Usuário Gerente

Possui acesso às views relacionadas a **produtos e vendedores**.

Permissões:

* Visualizar informações de produtos
* Visualizar informações de vendedores

### Usuário Seller

Possui acesso limitado apenas às informações de **produtos**, sem acesso às informações de gerentes.

Esse controle garante **segurança e separação de responsabilidades no sistema**.


-- Triggers Implementadas

Triggers permitem executar ações automáticas no banco de dados quando ocorre alguma modificação nos dados.

### Trigger BEFORE DELETE

Quando um cliente exclui sua conta, seus dados são armazenados na tabela **`deleted_clients`** antes da remoção.

Objetivo:

* Evitar perda de informações importantes
* Manter histórico de clientes removidos


### Trigger BEFORE UPDATE

Quando o preço de um produto é atualizado, a alteração é registrada na tabela **`product_price_log`**.

Objetivo:

* Registrar histórico de alterações
* Permitir auditoria de mudanças de preço


-- Tecnologias Utilizadas

* MySQL
* SQL
* MySQL Workbench


-- Conclusão

A utilização de **Views** facilita a organização e reutilização de consultas complexas.
O **controle de permissões** permite restringir o acesso aos dados de acordo com o perfil do usuário.
Já as **Triggers** automatizam tarefas importantes no banco de dados, como auditoria de alterações e preservação de dados.

Esses recursos são fundamentais para garantir **segurança, organização e integridade das informações em sistemas de banco de dados**.

---

✍️ Projeto desenvolvido para fins educacionais no desafio da **Digital Innovation One (DIO)**.
