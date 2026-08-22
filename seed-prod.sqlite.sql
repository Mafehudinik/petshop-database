-- Dados Iniciais - Produção

-- Inserir empresa principal
INSERT INTO companies (name, cnpj, email, phone, address) VALUES
('Rabichos Pet Shop', '12.345.678/0001-90', 'contato@rabichos.com', '(11) 98765-4321', 'Rua das Flores, 123');

-- Inserir usuário admin (senha: admin123)
INSERT INTO users (company_id, name, email, password, role) VALUES
(1, 'Administrador', 'admin@petshop.com', '$2b$10$rKZvVxZ5qJ5YqJ5YqJ5YqOxJ5YqJ5YqJ5YqJ5YqJ5YqJ5YqJ5YqJ5Y', 'admin');
