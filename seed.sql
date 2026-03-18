-- Dados de exemplo para testes

-- Inserir empresa de exemplo
INSERT INTO companies (name, cnpj, email, phone, address) VALUES
('Pet Shop Exemplo', '12.345.678/0001-90', 'contato@petshopexemplo.com', '(11) 98765-4321', 'Rua das Flores, 123 - São Paulo, SP');

-- Inserir usuário admin (senha: admin123)
INSERT INTO users (company_id, name, email, password, role) VALUES
(1, 'Administrador', 'admin@petshop.com', '$2b$10$rKZvVxZ5qJ5YqJ5YqJ5YqOxJ5YqJ5YqJ5YqJ5YqJ5YqJ5YqJ5YqJ5Y', 'admin');

-- Inserir serviços
INSERT INTO services (company_id, name, description, price, duration) VALUES
(1, 'Banho Pequeno Porte', 'Banho completo para cães de pequeno porte', 45.00, 60),
(1, 'Banho Médio Porte', 'Banho completo para cães de médio porte', 60.00, 75),
(1, 'Banho Grande Porte', 'Banho completo para cães de grande porte', 80.00, 90),
(1, 'Tosa Higiênica', 'Tosa higiênica completa', 35.00, 45),
(1, 'Tosa Completa', 'Tosa completa com acabamento', 70.00, 120),
(1, 'Hidratação', 'Hidratação profunda dos pelos', 50.00, 60),
(1, 'Corte de Unhas', 'Corte de unhas e limpeza das patas', 20.00, 15);

-- Inserir produtos
INSERT INTO products (company_id, name, description, barcode, price, cost, stock_quantity, min_stock) VALUES
(1, 'Ração Premium Cães Adultos 15kg', 'Ração premium para cães adultos', '7891234567890', 189.90, 120.00, 50, 10),
(1, 'Ração Premium Gatos Adultos 10kg', 'Ração premium para gatos adultos', '7891234567891', 159.90, 100.00, 30, 5),
(1, 'Shampoo Neutro 500ml', 'Shampoo neutro para pets', '7891234567892', 29.90, 15.00, 100, 20),
(1, 'Antipulgas e Carrapatos', 'Antipulgas e carrapatos para cães', '7891234567893', 79.90, 45.00, 40, 10),
(1, 'Brinquedo Mordedor', 'Brinquedo resistente para cães', '7891234567894', 24.90, 12.00, 80, 15),
(1, 'Coleira Ajustável', 'Coleira ajustável para cães', '7891234567895', 34.90, 18.00, 60, 10),
(1, 'Caixa de Areia para Gatos', 'Caixa de areia higiênica', '7891234567896', 89.90, 50.00, 25, 5);

-- Inserir clientes de exemplo
INSERT INTO clients (company_id, name, phone, whatsapp, email, address) VALUES
(1, 'João Silva', '(11) 98765-1234', '(11) 98765-1234', 'joao@email.com', 'Rua A, 100'),
(1, 'Maria Santos', '(11) 98765-5678', '(11) 98765-5678', 'maria@email.com', 'Rua B, 200'),
(1, 'Pedro Oliveira', '(11) 98765-9012', '(11) 98765-9012', 'pedro@email.com', 'Rua C, 300');

-- Inserir pets de exemplo
INSERT INTO pets (company_id, client_id, name, species, breed, age, weight, gender) VALUES
(1, 1, 'Rex', 'dog', 'Labrador', 3, 28.5, 'male'),
(1, 1, 'Mel', 'dog', 'Golden Retriever', 5, 30.0, 'female'),
(1, 2, 'Mimi', 'cat', 'Persa', 2, 4.5, 'female'),
(1, 3, 'Thor', 'dog', 'Pastor Alemão', 4, 35.0, 'male');

-- Inserir funcionários
INSERT INTO employees (company_id, name, role, commission_rate) VALUES
(1, 'Carlos Tosador', 'Tosador', 15.00),
(1, 'Ana Banhista', 'Banhista', 10.00);

-- Inserir agendamentos de exemplo
INSERT INTO appointments (company_id, client_id, pet_id, service_id, employee_id, appointment_date, appointment_time, status) VALUES
(1, 1, 1, 2, 2, CURDATE(), '10:00:00', 'scheduled'),
(1, 2, 3, 1, 2, CURDATE(), '14:00:00', 'scheduled'),
(1, 3, 4, 3, 1, CURDATE() + INTERVAL 1 DAY, '09:00:00', 'scheduled');
