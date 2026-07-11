BEGIN;

-- PROCESSOS
INSERT INTO credito.processo (
    id_solicitacao,
    numero_processo,
    status_processo,
    valor_aprovado,
    data_abertura,
    data_encerramento
)
VALUES
(
    (SELECT id_solicitacao FROM comercial.solicitacao_credito ORDER BY id_solicitacao LIMIT 1),
    'PROC-2026-000001',
    'APROVADO',
    14000000.00,
    CURRENT_DATE - INTERVAL '30 days',
    CURRENT_DATE - INTERVAL '20 days'
),
(
    (SELECT id_solicitacao FROM comercial.solicitacao_credito ORDER BY id_solicitacao OFFSET 1 LIMIT 1),
    'PROC-2026-000002',
    'APROVADO',
    700000.00,
    CURRENT_DATE - INTERVAL '25 days',
    CURRENT_DATE - INTERVAL '15 days'
),
(
    (SELECT id_solicitacao FROM comercial.solicitacao_credito ORDER BY id_solicitacao OFFSET 2 LIMIT 1),
    'PROC-2026-000003',
    'EM_ANALISE',
    NULL,
    CURRENT_DATE - INTERVAL '10 days',
    NULL
)
ON CONFLICT (numero_processo) DO NOTHING;

-- ANÁLISES
INSERT INTO credito.analise_credito (
    id_processo,
    score,
    parecer,
    resultado,
    analista,
    observacoes
)
VALUES
(
    (SELECT id_processo FROM credito.processo WHERE numero_processo = 'PROC-2026-000001'),
    82.50,
    'Cliente com boa capacidade financeira. Aprovação recomendada com ajuste no valor.',
    'APROVADO',
    'Mariana Costa',
    'Valor aprovado menor que o solicitado.'
),
(
    (SELECT id_processo FROM credito.processo WHERE numero_processo = 'PROC-2026-000002'),
    76.00,
    'Cliente apto para capital de giro.',
    'APROVADO',
    'Rafael Mendes',
    NULL
),
(
    (SELECT id_processo FROM credito.processo WHERE numero_processo = 'PROC-2026-000003'),
    61.00,
    'Processo ainda depende de documentos complementares.',
    'PENDENTE',
    'Camila Rocha',
    'Aguardando balanço atualizado.'
);

-- GARANTIA
INSERT INTO credito.garantia (
    id_processo,
    tipo_garantia,
    descricao,
    valor_garantia,
    status_garantia
)
VALUES
(
    (SELECT id_processo FROM credito.processo WHERE numero_processo = 'PROC-2026-000001'),
    'IMOVEL',
    'Imóvel comercial em Belo Horizonte',
    6000000.00,
    'ATIVA'
);

-- CONTRATOS
INSERT INTO operacao.contrato (
    id_processo,
    numero_contrato,
    valor_contratado,
    taxa_juros,
    prazo_meses,
    status_contrato,
    data_assinatura
)
VALUES
(
    (SELECT id_processo FROM credito.processo WHERE numero_processo = 'PROC-2026-000001'),
    'CTR-2026-000001',
    14000000.00,
    0.9500,
    96,
    'ATIVO',
    CURRENT_DATE - INTERVAL '18 days'
),
(
    (SELECT id_processo FROM credito.processo WHERE numero_processo = 'PROC-2026-000002'),
    'CTR-2026-000002',
    700000.00,
    1.3500,
    24,
    'ATIVO',
    CURRENT_DATE - INTERVAL '12 days'
)
ON CONFLICT (numero_contrato) DO NOTHING;

-- OPERAÇÕES
INSERT INTO operacao.operacao (
    id_contrato,
    numero_operacao,
    valor_operacao,
    saldo_devedor,
    status_operacao,
    data_criacao
)
VALUES
(
    (SELECT id_contrato FROM operacao.contrato WHERE numero_contrato = 'CTR-2026-000001'),
    'OPE-2026-000001',
    14000000.00,
    14000000.00,
    'ATIVA',
    CURRENT_DATE - INTERVAL '17 days'
),
(
    (SELECT id_contrato FROM operacao.contrato WHERE numero_contrato = 'CTR-2026-000002'),
    'OPE-2026-000002',
    700000.00,
    700000.00,
    'ATIVA',
    CURRENT_DATE - INTERVAL '11 days'
)
ON CONFLICT (numero_operacao) DO NOTHING;

-- LIBERAÇÕES
INSERT INTO operacao.liberacao (
    id_operacao,
    numero_liberacao,
    valor_liberado,
    data_liberacao,
    status_liberacao
)
VALUES
(
    (SELECT id_operacao FROM operacao.operacao WHERE numero_operacao = 'OPE-2026-000001'),
    1,
    5000000.00,
    CURRENT_DATE - INTERVAL '10 days',
    'REALIZADA'
),
(
    (SELECT id_operacao FROM operacao.operacao WHERE numero_operacao = 'OPE-2026-000001'),
    2,
    3000000.00,
    CURRENT_DATE - INTERVAL '5 days',
    'REALIZADA'
),
(
    (SELECT id_operacao FROM operacao.operacao WHERE numero_operacao = 'OPE-2026-000002'),
    1,
    700000.00,
    CURRENT_DATE - INTERVAL '7 days',
    'REALIZADA'
);

-- PARCELAS
INSERT INTO financeiro.parcela (
    id_operacao,
    numero_parcela,
    data_vencimento,
    valor_parcela,
    valor_principal,
    valor_juros,
    saldo_parcela,
    status_parcela
)
VALUES
(
    (SELECT id_operacao FROM operacao.operacao WHERE numero_operacao = 'OPE-2026-000001'),
    1,
    CURRENT_DATE + INTERVAL '30 days',
    180000.00,
    140000.00,
    40000.00,
    180000.00,
    'ABERTA'
),
(
    (SELECT id_operacao FROM operacao.operacao WHERE numero_operacao = 'OPE-2026-000001'),
    2,
    CURRENT_DATE + INTERVAL '60 days',
    180000.00,
    141000.00,
    39000.00,
    180000.00,
    'ABERTA'
),
(
    (SELECT id_operacao FROM operacao.operacao WHERE numero_operacao = 'OPE-2026-000002'),
    1,
    CURRENT_DATE - INTERVAL '5 days',
    35000.00,
    28000.00,
    7000.00,
    0.00,
    'PAGA'
),
(
    (SELECT id_operacao FROM operacao.operacao WHERE numero_operacao = 'OPE-2026-000002'),
    2,
    CURRENT_DATE + INTERVAL '25 days',
    35000.00,
    28500.00,
    6500.00,
    35000.00,
    'ABERTA'
);

-- PAGAMENTOS
INSERT INTO financeiro.pagamento (
    id_parcela,
    data_pagamento,
    valor_pago,
    tipo_pagamento,
    status_pagamento,
    observacao
)
VALUES
(
    (
        SELECT p.id_parcela
        FROM financeiro.parcela p
        INNER JOIN operacao.operacao o ON o.id_operacao = p.id_operacao
        WHERE o.numero_operacao = 'OPE-2026-000002'
          AND p.numero_parcela = 1
    ),
    CURRENT_DATE,
    35000.00,
    'PIX',
    'REALIZADO',
    'Pagamento integral da primeira parcela'
);

COMMIT;