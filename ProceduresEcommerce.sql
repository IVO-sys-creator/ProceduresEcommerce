USE ecommerce;

DELIMITER //

CREATE PROCEDURE listar_produtos_por_categorias(IN categoria_id_param INT)
BEGIN

	SELECT p.nome, p.preco, p.quantidade_estoque, c.nome AS categoria
    FROM Produtos As p
    JOIN Categorias AS c ON p.categoria_id = c.id
    WHERE p.categoria_id = categoria_id_param;
END //

DELIMITER ;

-- Para executar a procedure:
CALL listar_produtos_por_categorias(1);

DELIMITER //

CREATE PROCEDURE atualizar_preco_categorias(
	IN categoria_id_param INT,
    IN novo_preco DECIMAL (10,2)
    )
BEGIN
	UPDATE Produtos
    SET preco = novo_preco
    WHERE categoria_id = categoria_id_param;
END //

DELIMITER ;

-- Para executar a procedure:
CALL atualizar_preco_categorias(3, 150.00);
