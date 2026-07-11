CREATE TABLE IF NOT EXISTS comercial.gerente (
    id_gerente BIGSERIAL PRIMARY KEY,
    matricula VARCHAR(30) NOT NULL UNIQUE,
    nome_gerente VARCHAR(150) NOT NULL,
    email VARCHAR(150),
    telefone VARCHAR(20),
    status_gerente VARCHAR(30) NOT NULL DEFAULT 'ATIVO',
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP
);

CREATE TABLE IF NOT EXISTS comercial.carteira (
    id_carteira BIGSERIAL PRIMARY KEY,
    id_gerente BIGINT NOT NULL,
    nome_carteira VARCHAR(150) NOT NULL,
    descricao VARCHAR(255),
    segmento VARCHAR(100),
    status_carteira VARCHAR(30) NOT NULL DEFAULT 'ATIVO',
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP,

    CONSTRAINT fk_carteira_gerente
        FOREIGN KEY (id_gerente)
        REFERENCES comercial.gerente(id_gerente)
);

CREATE TABLE IF NOT EXISTS comercial.produto_credito (
    id_produto BIGSERIAL PRIMARY KEY,
    codigo_produto VARCHAR(30) NOT NULL UNIQUE,
    nome_produto VARCHAR(150) NOT NULL,
    descricao VARCHAR(255),
    taxa_padrao NUMERIC(10,4),
    prazo_maximo_meses INT,
    valor_maximo NUMERIC(18,2),
    status_produto VARCHAR(30) NOT NULL DEFAULT 'ATIVO',
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP
);

CREATE TABLE IF NOT EXISTS comercial.cliente_carteira (
    id_cliente_carteira BIGSERIAL PRIMARY KEY,
    id_cliente BIGINT NOT NULL,
    id_carteira BIGINT NOT NULL,
    data_inicio DATE NOT NULL DEFAULT CURRENT_DATE,
    data_fim DATE,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_cliente_carteira_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cadastro.cliente(id_cliente),

    CONSTRAINT fk_cliente_carteira_carteira
        FOREIGN KEY (id_carteira)
        REFERENCES comercial.carteira(id_carteira)
);

CREATE TABLE IF NOT EXISTS comercial.solicitacao_credito (
    id_solicitacao BIGSERIAL PRIMARY KEY,
    id_cliente BIGINT NOT NULL,
    id_produto BIGINT NOT NULL,
    id_gerente BIGINT NOT NULL,
    id_carteira BIGINT NOT NULL,
    valor_solicitado NUMERIC(18,2) NOT NULL,
    prazo_solicitado_meses INT,
    finalidade_credito VARCHAR(255),
    status_solicitacao VARCHAR(30) NOT NULL DEFAULT 'EM_ABERTO',
    data_solicitacao DATE NOT NULL DEFAULT CURRENT_DATE,
    observacoes TEXT,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP,

    CONSTRAINT fk_solicitacao_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cadastro.cliente(id_cliente),

    CONSTRAINT fk_solicitacao_produto
        FOREIGN KEY (id_produto)
        REFERENCES comercial.produto_credito(id_produto),

    CONSTRAINT fk_solicitacao_gerente
        FOREIGN KEY (id_gerente)
        REFERENCES comercial.gerente(id_gerente),

    CONSTRAINT fk_solicitacao_carteira
        FOREIGN KEY (id_carteira)
        REFERENCES comercial.carteira(id_carteira)
);