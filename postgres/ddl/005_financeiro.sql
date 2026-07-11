CREATE TABLE IF NOT EXISTS financeiro.parcela (
    id_parcela BIGSERIAL PRIMARY KEY,
    id_operacao BIGINT NOT NULL,
    numero_parcela INT NOT NULL,
    data_vencimento DATE NOT NULL,
    valor_parcela NUMERIC(18,2) NOT NULL,
    valor_principal NUMERIC(18,2) NOT NULL,
    valor_juros NUMERIC(18,2) NOT NULL,
    saldo_parcela NUMERIC(18,2) NOT NULL,
    status_parcela VARCHAR(30) NOT NULL DEFAULT 'ABERTA',
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP,

    CONSTRAINT fk_parcela_operacao
        FOREIGN KEY (id_operacao)
        REFERENCES operacao.operacao(id_operacao),

    CONSTRAINT chk_status_parcela
        CHECK (status_parcela IN (
            'ABERTA',
            'PAGA',
            'PAGA_PARCIAL',
            'VENCIDA',
            'RENEGOCIADA'
        ))
);

CREATE TABLE IF NOT EXISTS financeiro.pagamento (
    id_pagamento BIGSERIAL PRIMARY KEY,
    id_parcela BIGINT NOT NULL,
    data_pagamento DATE NOT NULL,
    valor_pago NUMERIC(18,2) NOT NULL,
    tipo_pagamento VARCHAR(30),
    status_pagamento VARCHAR(30) NOT NULL DEFAULT 'REALIZADO',
    observacao TEXT,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_pagamento_parcela
        FOREIGN KEY (id_parcela)
        REFERENCES financeiro.parcela(id_parcela),

    CONSTRAINT chk_status_pagamento
        CHECK (status_pagamento IN (
            'REALIZADO',
            'PARCIAL',
            'ESTORNADO',
            'CANCELADO'
        ))
);