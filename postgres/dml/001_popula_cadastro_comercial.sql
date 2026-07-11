BEGIN;

-- CNAEs
INSERT INTO cadastro.cnae (codigo_cnae, descricao_cnae, secao, divisao)
VALUES
('C1622', 'Fabricação de estruturas de madeira e de artigos de carpintaria para construção', 'Indústria', 'Madeira'),
('I5510', 'Hotéis e similares', 'Serviços', 'Hotelaria'),
('C2421', 'Produção de semi-acabados de aço', 'Indústria', 'Metalurgia'),
('C1066', 'Fabricação de alimentos para animais', 'Indústria', 'Alimentos'),
('B0723', 'Extração de minério de manganês', 'Mineração', 'Minérios'),
('C2411', 'Produção de ferro-gusa', 'Indústria', 'Siderurgia'),
('C2123', 'Fabricação de preparações farmacêuticas', 'Indústria', 'Farmacêutica'),
('P8532', 'Educação superior - graduação e pós-graduação', 'Serviços', 'Educação'),
('F4212', 'Construção de obras-de-arte especiais', 'Construção', 'Infraestrutura'),
('E3811', 'Coleta de resíduos não-perigosos', 'Serviços', 'Resíduos'),
('M7119', 'Atividades técnicas relacionadas à arquitetura e engenharia', 'Serviços', 'Engenharia'),
('F4110', 'Incorporação de empreendimentos imobiliários', 'Construção', 'Imobiliário'),
('C1931', 'Fabricação de álcool', 'Indústria', 'Biocombustíveis'),
('B0710', 'Extração de minério de ferro', 'Mineração', 'Minérios'),
('F4213', 'Obras de urbanização - ruas, praças e calçadas', 'Construção', 'Infraestrutura'),
('J6209', 'Suporte técnico, manutenção e outros serviços em tecnologia da informação', 'Serviços', 'Tecnologia'),
('C1081', 'Torrefação e moagem de café', 'Indústria', 'Alimentos')
ON CONFLICT (codigo_cnae) DO NOTHING;

-- Clientes
INSERT INTO cadastro.cliente (
    tipo_pessoa,
    cpf_cnpj,
    nome_cliente,
    razao_social,
    nome_fantasia,
    data_constituicao,
    id_cnae,
    faturamento_anual,
    status_cliente
)
VALUES
('PJ', '12345678000199', 'Construtora Horizonte', 'Construtora Horizonte LTDA', 'Construtora Horizonte', '2012-03-15',
 (SELECT id_cnae FROM cadastro.cnae WHERE codigo_cnae = 'F4212'), 18500000.00, 'ATIVO'),

('PJ', '22345678000188', 'Hotel Serra Azul', 'Hotel Serra Azul LTDA', 'Hotel Serra Azul', '2016-08-20',
 (SELECT id_cnae FROM cadastro.cnae WHERE codigo_cnae = 'I5510'), 7200000.00, 'ATIVO'),

('PJ', '32345678000177', 'Mineração Vale do Norte', 'Mineração Vale do Norte S.A.', 'Vale do Norte', '2008-11-05',
 (SELECT id_cnae FROM cadastro.cnae WHERE codigo_cnae = 'B0710'), 95000000.00, 'ATIVO'),

('PJ', '42345678000166', 'Tech Minas Solutions', 'Tech Minas Solutions LTDA', 'Tech Minas', '2020-01-10',
 (SELECT id_cnae FROM cadastro.cnae WHERE codigo_cnae = 'J6209'), 4300000.00, 'ATIVO'),

('PJ', '52345678000155', 'Café Montanhas Gerais', 'Café Montanhas Gerais LTDA', 'Café Montanhas Gerais', '2014-06-22',
 (SELECT id_cnae FROM cadastro.cnae WHERE codigo_cnae = 'C1081'), 12600000.00, 'ATIVO'),

('PJ', '62345678000144', 'BioÁlcool Brasil', 'BioÁlcool Brasil S.A.', 'BioÁlcool Brasil', '2011-09-30',
 (SELECT id_cnae FROM cadastro.cnae WHERE codigo_cnae = 'C1931'), 68000000.00, 'ATIVO')
ON CONFLICT (cpf_cnpj) DO NOTHING;

-- Gerentes
INSERT INTO comercial.gerente (
    matricula,
    nome_gerente,
    email,
    telefone,
    status_gerente
)
VALUES
('G001', 'João Paulo Martins', 'joao.martins@atlasbank.com', '31999990001', 'ATIVO'),
('G002', 'Ana Carolina Souza', 'ana.souza@atlasbank.com', '31999990002', 'ATIVO'),
('G003', 'Marcos Vinicius Lima', 'marcos.lima@atlasbank.com', '31999990003', 'ATIVO')
ON CONFLICT (matricula) DO NOTHING;

-- Carteiras
INSERT INTO comercial.carteira (
    id_gerente,
    nome_carteira,
    descricao,
    segmento,
    status_carteira
)
VALUES
((SELECT id_gerente FROM comercial.gerente WHERE matricula = 'G001'), 'Carteira Infraestrutura', 'Clientes de construção e infraestrutura', 'Infraestrutura', 'ATIVO'),
((SELECT id_gerente FROM comercial.gerente WHERE matricula = 'G002'), 'Carteira Indústria e Mineração', 'Clientes industriais e mineradoras', 'Indústria', 'ATIVO'),
((SELECT id_gerente FROM comercial.gerente WHERE matricula = 'G003'), 'Carteira Serviços e Tecnologia', 'Clientes de serviços, tecnologia e turismo', 'Serviços', 'ATIVO');

-- Produtos de crédito
INSERT INTO comercial.produto_credito (
    codigo_produto,
    nome_produto,
    descricao,
    taxa_padrao,
    prazo_maximo_meses,
    valor_maximo,
    status_produto
)
VALUES
('PRD001', 'Capital de Giro Empresarial', 'Crédito para capital de giro', 1.3500, 36, 5000000.00, 'ATIVO'),
('PRD002', 'Financiamento de Máquinas', 'Financiamento para aquisição de máquinas e equipamentos', 1.1000, 72, 20000000.00, 'ATIVO'),
('PRD003', 'Infraestrutura e Obras', 'Crédito para projetos de infraestrutura', 0.9500, 120, 80000000.00, 'ATIVO'),
('PRD004', 'Inovação e Tecnologia', 'Crédito para projetos de tecnologia e inovação', 1.0000, 60, 10000000.00, 'ATIVO')
ON CONFLICT (codigo_produto) DO NOTHING;

COMMIT;