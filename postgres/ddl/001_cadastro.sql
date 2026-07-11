CREATE TABLE IF NOT EXISTS cadastro.cnae (
    id_cnae BIGSERIAL PRIMARY KEY,
    codigo_cnae VARCHAR(10) NOT NULL UNIQUE,
    descricao_cnae VARCHAR(255) NOT NULL,
    secao VARCHAR(100),
    divisao VARCHAR(100),
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS cadastro.cliente (
    id_cliente BIGSERIAL PRIMARY KEY,
    tipo_pessoa VARCHAR(2) NOT NULL,
    cpf_cnpj VARCHAR(14) NOT NULL UNIQUE,
    nome_cliente VARCHAR(200) NOT NULL,
    razao_social VARCHAR(200),
    nome_fantasia VARCHAR(200),
    data_nascimento DATE,
    data_constituicao DATE,
    id_cnae BIGINT,
    faturamento_anual NUMERIC(18,2),
    status_cliente VARCHAR(30) NOT NULL DEFAULT 'ATIVO',
    data_cadastro DATE NOT NULL DEFAULT CURRENT_DATE,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP,

    CONSTRAINT chk_cliente_tipo_pessoa
        CHECK (tipo_pessoa IN ('PF', 'PJ')),

    CONSTRAINT fk_cliente_cnae
        FOREIGN KEY (id_cnae)
        REFERENCES cadastro.cnae(id_cnae)
);

CREATE TABLE IF NOT EXISTS cadastro.cliente_endereco (
    id_cliente_endereco BIGSERIAL PRIMARY KEY,
    id_cliente BIGINT NOT NULL,
    tipo_endereco VARCHAR(30) NOT NULL,
    logradouro VARCHAR(200) NOT NULL,
    numero VARCHAR(20),
    complemento VARCHAR(100),
    bairro VARCHAR(100),
    cidade VARCHAR(100) NOT NULL,
    uf CHAR(2) NOT NULL,
    cep VARCHAR(8),
    principal BOOLEAN NOT NULL DEFAULT FALSE,
    status_endereco VARCHAR(30) NOT NULL DEFAULT 'ATIVO',
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP,

    CONSTRAINT fk_cliente_endereco_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cadastro.cliente(id_cliente)
);

CREATE TABLE IF NOT EXISTS cadastro.cliente_telefone (
    id_cliente_telefone BIGSERIAL PRIMARY KEY,
    id_cliente BIGINT NOT NULL,
    tipo_telefone VARCHAR(30) NOT NULL,
    numero_telefone VARCHAR(20) NOT NULL,
    principal BOOLEAN NOT NULL DEFAULT FALSE,
    status_telefone VARCHAR(30) NOT NULL DEFAULT 'ATIVO',
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP,

    CONSTRAINT fk_cliente_telefone_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cadastro.cliente(id_cliente)
);

CREATE TABLE IF NOT EXISTS cadastro.cliente_email (
    id_cliente_email BIGSERIAL PRIMARY KEY,
    id_cliente BIGINT NOT NULL,
    tipo_email VARCHAR(30) NOT NULL,
    email VARCHAR(150) NOT NULL,
    principal BOOLEAN NOT NULL DEFAULT FALSE,
    status_email VARCHAR(30) NOT NULL DEFAULT 'ATIVO',
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP,

    CONSTRAINT fk_cliente_email_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cadastro.cliente(id_cliente)
);