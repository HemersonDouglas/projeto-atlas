CREATE TABLE IF NOT EXISTS operacao.contrato (
    id_contrato BIGSERIAL PRIMARY KEY,
    id_processo BIGINT NOT NULL,
    numero_contrato VARCHAR(30) NOT NULL UNIQUE,
    valor_contratado NUMERIC(18,2) NOT NULL,
    taxa_juros NUMERIC(10,4),
    prazo_meses INT NOT NULL,
    status_contrato VARCHAR(30) NOT NULL DEFAULT 'ATIVO',
    data_assinatura DATE NOT NULL DEFAULT CURRENT_DATE,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP,

    CONSTRAINT fk_contrato_processo
        FOREIGN KEY (id_processo)
        REFERENCES credito.processo(id_processo)
);

CREATE TABLE IF NOT EXISTS operacao.operacao (
    id_operacao BIGSERIAL PRIMARY KEY,
    id_contrato BIGINT NOT NULL,
    numero_operacao VARCHAR(30) NOT NULL UNIQUE,
    valor_operacao NUMERIC(18,2) NOT NULL,
    saldo_devedor NUMERIC(18,2) NOT NULL DEFAULT 0,
    status_operacao VARCHAR(30) NOT NULL DEFAULT 'ATIVA',
    data_criacao DATE NOT NULL DEFAULT CURRENT_DATE,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP,

    CONSTRAINT fk_operacao_contrato
        FOREIGN KEY (id_contrato)
        REFERENCES operacao.contrato(id_contrato)
);

CREATE TABLE IF NOT EXISTS operacao.liberacao (
    id_liberacao BIGSERIAL PRIMARY KEY,
    id_operacao BIGINT NOT NULL,
    numero_liberacao INT NOT NULL,
    valor_liberado NUMERIC(18,2) NOT NULL,
    data_liberacao DATE NOT NULL,
    status_liberacao VARCHAR(30) NOT NULL DEFAULT 'REALIZADA',
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP,

    CONSTRAINT fk_liberacao_operacao
        FOREIGN KEY (id_operacao)
        REFERENCES operacao.operacao(id_operacao)
);