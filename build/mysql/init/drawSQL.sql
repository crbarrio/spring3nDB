USE `spring3nDB`

CREATE TABLE `usuarios`(
    `id_usuario` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `nombre_usuario` VARCHAR(255) NOT NULL,
    `email` VARCHAR(255) NOT NULL,
    `passowrd_hash` VARCHAR(255) NOT NULL,
    `fecha_registro` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `rol` ENUM('admin', 'editor', 'lector') NOT NULL
);
CREATE TABLE `articulos`(
    `id_articulo` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `titulo` VARCHAR(255) NOT NULL,
    `contenido` TEXT NOT NULL,
    `fecha_publicacion` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `estado` ENUM('borrador', 'publicado', 'archivado') NOT NULL,
    `id_usuario` INT NULL,
    `id_categoria` INT NOT NULL
);
ALTER TABLE
    `articulos` ADD INDEX `articulos_id_usuario_index`(`id_usuario`);
ALTER TABLE
    `articulos` ADD INDEX `articulos_id_categoria_index`(`id_categoria`);
CREATE TABLE `comentarios`(
    `id_comentario` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `contenido` VARCHAR(255) NOT NULL,
    `fecha_comentario` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `id_articulo` INT NOT NULL,
    `id_usuario` INT NOT NULL
);
ALTER TABLE
    `comentarios` ADD INDEX `comentarios_id_articulo_index`(`id_articulo`);
ALTER TABLE
    `comentarios` ADD INDEX `comentarios_id_usuario_index`(`id_usuario`);
CREATE TABLE `categorias`(
    `id_categoria` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `nombre_categoria` VARCHAR(255) NOT NULL
);
ALTER TABLE
    `categorias` ADD UNIQUE `categorias_nombre_categoria_unique`(`nombre_categoria`);
CREATE TABLE `etiquetas`(
    `id_etiqueta` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `nombre_etiqueta` VARCHAR(255) NOT NULL
);
ALTER TABLE
    `etiquetas` ADD UNIQUE `etiquetas_nombre_etiqueta_unique`(`nombre_etiqueta`);
CREATE TABLE `articulos_etiquetas`(
    `id_articulo` INT NOT NULL,
    `id_etiqueta` INT NOT NULL,
    PRIMARY KEY(`id_articulo`, `id_etiqueta`)
);
ALTER TABLE
    `articulos` ADD CONSTRAINT `articulos_id_categoria_foreign` FOREIGN KEY(`id_categoria`) REFERENCES `categorias`(`id_categoria`);
ALTER TABLE
    `articulos_etiquetas` ADD CONSTRAINT `articulos_etiquetas_id_etiqueta_foreign` FOREIGN KEY(`id_etiqueta`) REFERENCES `etiquetas`(`id_etiqueta`);
ALTER TABLE
    `articulos_etiquetas` ADD CONSTRAINT `articulos_etiquetas_id_articulo_foreign` FOREIGN KEY(`id_articulo`) REFERENCES `articulos`(`id_articulo`);
ALTER TABLE
    `comentarios` ADD CONSTRAINT `comentarios_id_articulo_foreign` FOREIGN KEY(`id_articulo`) REFERENCES `articulos`(`id_articulo`);
ALTER TABLE
    `articulos` ADD CONSTRAINT `articulos_id_usuario_foreign` FOREIGN KEY(`id_usuario`) REFERENCES `usuarios`(`id_usuario`);
ALTER TABLE
    `comentarios` ADD CONSTRAINT `comentarios_id_usuario_foreign` FOREIGN KEY(`id_usuario`) REFERENCES `usuarios`(`id_usuario`);

INSERT INTO `usuarios` (`id_usuario`, `nombre_usuario`, `email`, `passowrd_hash`, `fecha_registro`, `rol`) VALUES
(NULL, 'admin1', 'admin1@mail.test', '$2y$10$UkguhU5SVSogKkVdGAG6GeBYdYADQbxJyud86OIQ0nZUlqYtpFbxO', CURRENT_TIMESTAMP, 'admin'),
(NULL, 'editor1', 'editor1@mail.test', '$2y$10$0a5cnbgJvgmrrftcJFjUZeEuCitVpWaOBNvgVPpf8huCaVhFhxNv.', CURRENT_TIMESTAMP, 'editor'), 
(NULL, 'lector1', 'lector1@mail.test', '$2y$10$TmacFnktb6qMu3UMlr4zoOZumtp1S1gC3fFOmnA1T7wngO1gi7uYq', CURRENT_TIMESTAMP, 'lector'), 
(NULL, 'editor2', 'editor2@mail.test', '$2y$10$gFKrh0iKaNKdFp9iCimckumbNrAR1KnFLt6onfsE2TzDYOpF/.sUK', CURRENT_TIMESTAMP, 'editor'), 
(NULL, 'lector2', 'lector2@mail.test', '$2y$10$WrqroeDckIXBryUXKaf2kOWA/wiZL7klUthDAG/QEMx7j.8UJFpz.', CURRENT_TIMESTAMP, 'lector');

INSERT INTO `etiquetas` (`id_etiqueta`, `nombre_etiqueta`) VALUES (NULL, 'IA'), (NULL, 'Innovación'), (NULL, 'Frotend'), (NULL, 'Backend'), (NULL, 'Desarrollo');
INSERT INTO `categorias` (`id_categoria`, `nombre_categoria`) VALUES (NULL, 'Tecnología'), (NULL, 'Comunicación'), (NULL, 'Audiovisual');

INSERT INTO `articulos` (`id_articulo`, `titulo`, `contenido`, `fecha_publicacion`, `estado`, `id_usuario`, `id_categoria`) VALUES 
(NULL, 'Artículo 1', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Ipsa aspernatur, dolore deserunt ipsam quod facilis. Consequatur corporis omnis veniam fuga sint, minus quis ea labore ipsam ut error, blanditiis consectetur.', CURRENT_TIMESTAMP, 'borrador', '1', '3'), 
(NULL, 'Artículo 2', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Ipsa aspernatur, dolore deserunt ipsam quod facilis. Consequatur corporis omnis veniam fuga sint, minus quis ea labore ipsam ut error, blanditiis consectetur.', CURRENT_TIMESTAMP, 'publicado', '2', '1'), 
(NULL, 'Artículo 3', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Ipsa aspernatur, dolore deserunt ipsam quod facilis. Consequatur corporis omnis veniam fuga sint, minus quis ea labore ipsam ut error, blanditiis consectetur.', CURRENT_TIMESTAMP, 'publicado', '4', '2'), 
(NULL, 'Artículo 4', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Ipsa aspernatur, dolore deserunt ipsam quod facilis. Consequatur corporis omnis veniam fuga sint, minus quis ea labore ipsam ut error, blanditiis consectetur.', CURRENT_TIMESTAMP, 'publicado', '2', '3'), 
(NULL, 'Artículo 5', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Ipsa aspernatur, dolore deserunt ipsam quod facilis. Consequatur corporis omnis veniam fuga sint, minus quis ea labore ipsam ut error, blanditiis consectetur.', CURRENT_TIMESTAMP, 'publicado', '4', '1');

INSERT INTO `articulos_etiquetas` (`id_articulo`, `id_etiqueta`) VALUES ('1', '1'), ('1', '2'), ('2', '4'), ('3', '5'), ('3', '2'), ('5', '1');

INSERT INTO `comentarios` (`id_comentario`, `contenido`, `fecha_comentario`, `id_articulo`, `id_usuario`) VALUES 
(NULL, 'comentario1 lector1', CURRENT_TIMESTAMP, '1', '3'), 
(NULL, 'comentario1 lector2', CURRENT_TIMESTAMP, '1', '5'), 
(NULL, 'comentario1 editor1', CURRENT_TIMESTAMP, '2', '2'), 
(NULL, 'comentario lector2', CURRENT_TIMESTAMP, '2', '5'), 
(NULL, 'comentario lector1', CURRENT_TIMESTAMP, '4', '3'), 
(NULL, 'comentario lector2', CURRENT_TIMESTAMP, '4', '5');