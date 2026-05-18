CREATE DATABASE repasoParcial;

USE repasoParcial;

CREATE TABLE productos(

id INT PRIMARY KEY AUTO_INCREMENT,
nombre VARCHAR(20),
STOCK INT

);

CREATE TABLE auditoria(

id INT PRIMARY KEY AUTO_INCREMENT,
accion VARCHAR(100),
fecha TIMESTAMP  DEFAULT CURRENT_TIMESTAMP

);

INSERT INTO productos (nombre, stock) VALUES
('Cargador', 35),
('PowerBank', 20),
('CableHDMI', 45),
('AdaptadorUSB', 60),
('Microfono', 18),
('Webcam', 12),
('TarjetaGrafica', 7),
('Procesador', 9),
('MemoriaRAM', 25),
('PlacaBase', 6),
('VentiladorPC', 22),
('SillaGamer', 5),
('Escritorio', 4),
('Proyector', 3),
('PantallaTactil', 8);

-- cree los usuarios 
CREATE USER 'admin_repaso'@'localhost' IDENTIFIED BY '4321';
CREATE USER 'auditor_repaso'@'localhost' IDENTIFIED BY '54321';
CREATE USER 'empleado_repaso'@'localhost' IDENTIFIED BY '654321';

-- darle permisos al admin a toda la base de dts

GRANT ALL PRIVILEGES ON repasoParcial.* TO 'admin_repaso'@'localhost';

-- empleado cuenta con el permiso de ejecutar procedures y tambien en la tabla productos
GRANT SELECT ON repasoParcial.productos TO 'empleado_repaso'@'localhost';

-- permisos del audir¿tor en tabla auditoria
GRANT SELECT ON repasoParcial.auditoria TO 'auditor_repaso'@'localhost';

-- VER PRIVILEGIOS 
SHOW GRANTS FOR 'admin_repaso'@'localhost';
SHOW GRANTS FOR 'empleado_repaso'@'localhost';
SHOW GRANTS FOR 'auditor_repaso'@'localhost';

-- revocar permisos al empleado 

-- Quitar permiso SELECT al empleado
REVOKE SELECT ON repasoParcial.productos FROM 'empleado_repaso'@'localhost';
-- verificar privilegios
SHOW GRANTS FOR 'empleado_repaso'@'localhost';


DELIMITER //

CREATE PROCEDURE descontar_stock(
    IN p_id INT,
    IN p_cantidad INT
)
SQL SECURITY DEFINER
BEGIN

    -- actualizar stock
    UPDATE productos
    SET stock = stock - p_cantidad
    WHERE id = p_id;

    -- registrar en auditoria
    INSERT INTO auditoria (accion)
    VALUES (CONCAT('Descuento de stock. ID: ', p_id, ' Cantidad: ', p_cantidad));

END //

DELIMITER ;

GRANT EXECUTE ON PROCEDURE repasoParcial.descontar_stock TO 'empleado_repaso'@'localhost';

CALL descontar_stock(1, 5);

SELECT * FROM productos WHERE id = 1;
SELECT * FROM auditoria;

UPDATE productos SET stock = 0 WHERE id = 1;

CALL descontar_stock(3, 2);
CALL descontar_stock(4, 1);

SELECT * FROM productos;
SELECT * FROM auditoria;




