CREATE DATABASE IF NOT EXISTS autocar DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE autocar;

DROP TABLE IF EXISTS veiculos;
DROP TABLE IF EXISTS contatos;

CREATE TABLE veiculos (
    id_veiculo INT AUTO_INCREMENT PRIMARY KEY,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(80) NOT NULL,
    ano INT NOT NULL,
    motor VARCHAR(60) NOT NULL,
    potencia INT NOT NULL,
    preco DECIMAL(10, 2) NOT NULL,
    quilometragem INT NOT NULL,
    cor VARCHAR(30),
    descricao TEXT,
    imagem VARCHAR(255) NOT NULL,
    destaque BOOLEAN DEFAULT FALSE
);

CREATE TABLE contatos (
    id_contato INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(120) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    assunto VARCHAR(100) NOT NULL,
    mensagem TEXT NOT NULL,
    data_envio TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO veiculos (marca, modelo, ano, motor, potencia, preco, quilometragem, cor, descricao, imagem, destaque) VALUES
('Ferrari', 'Purosangue', 2025, 'V12 6.5', 725, 6723960.00, 0, 'vermelho', 'SUV esportivo de luxo com motor V12 aspirado, tração integral, acabamento em fibra de carbono e revisões em dia.', 'img/ferrari-purosangue.jpg', TRUE),
('Lamborghini', 'Urus SE', 2025, 'V8 híbrido', 800, 3518248.00, 0, 'amarelo', 'Super-SUV híbrido plug-in de altíssimo desempenho, interior em Alcântara, freios de carbono-cerâmica e modos de pista.', 'img/lamborghini-urus.jpg', TRUE),
('Mercedes-AMG', 'G 63', 2025, 'V8 4.0 biturbo', 585, 1989900.00, 0, 'preto', 'Ícone off-road de luxo com três bloqueios de diferencial, acabamento artesanal Manufaktur, som Burmester e blindagem nível III-A.', 'img/mercedes-g63.jpg', FALSE),
('Range Rover', 'Sport Dynamic', 2025, 'Híbrido', 550, 1063950.00, 0, 'prata', 'SUV britânico híbrido plug-in zero km, suspensão pneumática adaptativa, teto panorâmico e pacote Dynamic completo.', 'img/range-rover-sport.jpg', TRUE),
('BMW', 'M4 Competition', 2025, '6 cilindros biturbo', 510, 908950.00, 0, 'azul', 'Cupê esportivo zero km com tração M xDrive, bancos concha em carbono, escapamento esportivo M e painel curvo digital.', 'img/bmw-m4.jpg', TRUE);