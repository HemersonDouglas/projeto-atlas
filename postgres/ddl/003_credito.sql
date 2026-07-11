CREATE TABLE IF NOT EXISTS credito.processo (
    id_processo BIGSERIAL PRIMARY KEY,
    id_solicitacao BIGINT NOT NULL,
    numero_processo VARCHAR(30) NOT NULL UNIQUE,
    status_processo VARCHAR(30) NOT NULL DEFAULT 'EM_ANALISE',
    valor_aprovado NUMERIC(18,2),
    data_abertura DATE NOT NULL DEFAULT CURRENT_DATE,
    data_encerramento DATE,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP,

    CONSTRAINT fk_processo_solicitacao
        FOREIGN KEY (id_solicitacao)
        REFERENCES comercial.solicitacao_credito(id_solicitacao),

    CONSTRAINT chk_status_processo
        CHECK (status_processo IN (
            'EM_ANALISE',
            'PENDENTE_DOCUMENTACAO',
            'APROVADO',
            'REPROVADO',
            'CANCELADO'
        ))
);

CREATE TABLE IF NOT EXISTS credito.analise_credito (
    id_analise BIGSERIAL PRIMARY KEY,
    id_processo BIGINT NOT NULL,
    score NUMERIC(5,2),
    parecer TEXT,
    resultado VARCHAR(30) NOT NULL,
    analista VARCHAR(150),
    data_analise DATE NOT NULL DEFAULT CURRENT_DATE,
    observacoes TEXT,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_analise_processo
        FOREIGN KEY (id_processo)
        REFERENCES credito.processo(id_processo)
);

CREATE TABLE IF NOT EXISTS credito.garantia (
    id_garantia BIGSERIAL PRIMARY KEY,
    id_processo BIGINT NOT NULL,
    tipo_garantia VARCHAR(50) NOT NULL,
    descricao VARCHAR(255),
    valor_garantia NUMERIC(18,2),
    status_garantia VARCHAR(30) NOT NULL DEFAULT 'ATIVA',
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP,

    CONSTRAINT fk_garantia_processo
        FOREIGN KEY (id_processo)
        REFERENCES credito.processo(id_processo)
);