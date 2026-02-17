
USE `spring3nDB`


CREATE TABLE `usuarios`(
    `id_usuario` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `nombre_usuario` VARCHAR(255) NOT NULL,
    `email` VARCHAR(255) NOT NULL,
    `passowrd_hash` VARCHAR(255) NOT NULL,
    `fecha_registro` DATE NOT NULL,
    `rol` ENUM('admin', 'editor', 'lector') NOT NULL
);
ALTER TABLE
    `usuarios` ADD UNIQUE `usuarios_nombre_usuario_unique`(`nombre_usuario`);
ALTER TABLE
    `usuarios` ADD UNIQUE `usuarios_email_unique`(`email`);
CREATE TABLE `articulos`(
    `id_articulo` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `titulo` VARCHAR(255) NOT NULL,
    `contenido` TEXT NOT NULL,
    `fecha_publicacion` DATETIME NOT NULL,
    `estado` ENUM('borrador', 'publicado', 'archivado') NOT NULL,
    `id_usuario` INT NOT NULL
);
ALTER TABLE
    `articulos` ADD INDEX `articulos_id_usuario_index`(`id_usuario`);
CREATE TABLE `comentarios`(
    `id_comentario` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `contenido` VARCHAR(255) NOT NULL,
    `fecha_comentario` DATETIME NOT NULL,
    `id_articulo` INT NOT NULL,
    `id_usuario` INT NOT NULL
);
ALTER TABLE
    `comentarios` ADD INDEX `comentarios_id_articulo_index`(`id_articulo`);
ALTER TABLE
    `comentarios` ADD INDEX `comentarios_id_usuario_index`(`id_usuario`);
ALTER TABLE
    `comentarios` ADD CONSTRAINT `comentarios_id_articulo_foreign` FOREIGN KEY(`id_articulo`) REFERENCES `articulos`(`id_articulo`);
ALTER TABLE
    `articulos` ADD CONSTRAINT `articulos_id_usuario_foreign` FOREIGN KEY(`id_usuario`) REFERENCES `usuarios`(`id_usuario`);
ALTER TABLE
    `comentarios` ADD CONSTRAINT `comentarios_id_usuario_foreign` FOREIGN KEY(`id_usuario`) REFERENCES `usuarios`(`id_usuario`);