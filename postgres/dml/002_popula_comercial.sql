INSERT INTO comercial.cliente_carteira (
    id_cliente,
    id_carteira,
    data_inicio,
    ativo
)
VALUES
(
    (SELECT id_cliente FROM cadastro.cliente WHERE cpf_cnpj = '12345678000199'),
    (SELECT id_carteira FROM comercial.carteira WHERE nome_carteira = 'Carteira Infraestrutura'),
    CURRENT_DATE,
    TRUE
),
(
    (SELECT id_cliente FROM cadastro.cliente WHERE cpf_cnpj = '22345678000188'),
    (SELECT id_carteira FROM comercial.carteira WHERE nome_carteira = 'Carteira Serviços e Tecnologia'),
    CURRENT_DATE,
    TRUE
),
(
    (SELECT id_cliente FROM cadastro.cliente WHERE cpf_cnpj = '32345678000177'),
    (SELECT id_carteira FROM comercial.carteira WHERE nome_carteira = 'Carteira Indústria e Mineração'),
    CURRENT_DATE,
    TRUE
),
(
    (SELECT id_cliente FROM cadastro.cliente WHERE cpf_cnpj = '42345678000166'),
    (SELECT id_carteira FROM comercial.carteira WHERE nome_carteira = 'Carteira Serviços e Tecnologia'),
    CURRENT_DATE,
    TRUE
),
(
    (SELECT id_cliente FROM cadastro.cliente WHERE cpf_cnpj = '52345678000155'),
    (SELECT id_carteira FROM comercial.carteira WHERE nome_carteira = 'Carteira Indústria e Mineração'),
    CURRENT_DATE,
    TRUE
),
(
    (SELECT id_cliente FROM cadastro.cliente WHERE cpf_cnpj = '62345678000144'),
    (SELECT id_carteira FROM comercial.carteira WHERE nome_carteira = 'Carteira Indústria e Mineração'),
    CURRENT_DATE,
    TRUE
);


INSERT INTO comercial.solicitacao_credito (
    id_cliente,
    id_produto,
    id_gerente,
    id_carteira,
    valor_solicitado,
    prazo_solicitado_meses,
    finalidade_credito,
    status_solicitacao,
    observacoes
)
VALUES

(
    (SELECT id_cliente FROM cadastro.cliente WHERE cpf_cnpj='12345678000199'),
    (SELECT id_produto FROM comercial.produto_credito WHERE codigo_produto='PRD003'),
    (SELECT id_gerente FROM comercial.gerente WHERE matricula='G001'),
    (SELECT id_carteira FROM comercial.carteira WHERE nome_carteira='Carteira Infraestrutura'),
    15000000,
    96,
    'Construção de ponte sobre rodovia estadual',
    'EM_ANALISE',
    'Cliente tradicional do banco'
),

(
    (SELECT id_cliente FROM cadastro.cliente WHERE cpf_cnpj='22345678000188'),
    (SELECT id_produto FROM comercial.produto_credito WHERE codigo_produto='PRD001'),
    (SELECT id_gerente FROM comercial.gerente WHERE matricula='G003'),
    (SELECT id_carteira FROM comercial.carteira WHERE nome_carteira='Carteira Serviços e Tecnologia'),
    800000,
    24,
    'Capital de giro para expansão',
    'EM_ANALISE',
    NULL
),

(
    (SELECT id_cliente FROM cadastro.cliente WHERE cpf_cnpj='32345678000177'),
    (SELECT id_produto FROM comercial.produto_credito WHERE codigo_produto='PRD003'),
    (SELECT id_gerente FROM comercial.gerente WHERE matricula='G002'),
    (SELECT id_carteira FROM comercial.carteira WHERE nome_carteira='Carteira Indústria e Mineração'),
    45000000,
    120,
    'Ampliação da planta industrial',
    'EM_ANALISE',
    NULL
),

(
    (SELECT id_cliente FROM cadastro.cliente WHERE cpf_cnpj='42345678000166'),
    (SELECT id_produto FROM comercial.produto_credito WHERE codigo_produto='PRD004'),
    (SELECT id_gerente FROM comercial.gerente WHERE matricula='G003'),
    (SELECT id_carteira FROM comercial.carteira WHERE nome_carteira='Carteira Serviços e Tecnologia'),
    2500000,
    60,
    'Projeto de Inteligência Artificial',
    'EM_ANALISE',
    NULL
);