SELECT * FROM LISTAGEMMEDICAMENTOS;

-- criação das tabelas
CREATE TABLE dosagem(
    id_dosagem NUMBER(10) PRIMARY KEY,
    nome_dosagem VARCHAR2(100) NOT NULL,
    CONSTRAINT uq_dosagem UNIQUE (nome_dosagem)
)

CREATE TABLE dci_principio_ativo(
    id_dci_principio_ativo NUMBER(10) PRIMARY KEY,
    nome_dci_principio_ativo VARCHAR2(128) NOT NULL,
    CONSTRAINT uq_dci_principio_ativo UNIQUE (nome_dci_principio_ativo)
)

CREATE TABLE grupo_homogeneo(
    id_grupo_homogeneo VARCHAR2(26) PRIMARY KEY,
    descricao_grupo_homogeneo VARCHAR2(128) NOT NULL,
    CONSTRAINT uq_grupo_desc UNIQUE (descricao_grupo_homogeneo)
)

CREATE TABLE titular_AIM (
    id_titular_AIM NUMBER(10) PRIMARY KEY,
    nome_titular_AIM VARCHAR2(128) NOT NULL,
    CONSTRAINT uq_titular_aim UNIQUE (nome_titular_AIM)
)

CREATE TABLE forma_farmaceutica (
    id_forma_farmaceutica NUMBER(10) PRIMARY KEY,
    nome_forma_farmaceutica VARCHAR2(256) NOT NULL,
    CONSTRAINT uq_forma_farmaceutica UNIQUE (nome_forma_farmaceutica)
)

CREATE TABLE embalagem (
    id_embalagem NUMBER(10) PRIMARY KEY,
    nome_embalagem VARCHAR2(128) NOT NULL,
    CONSTRAINT uq_embalagem UNIQUE (nome_embalagem)
)

CREATE TABLE medicamento (
    id_medicamento NUMBER(38,0) NOT NULL,
    nome_comercial VARCHAR2(128) NOT NULL,
    id_forma_farmaceutica NUMBER(10) NOT NULL,
    id_dci_principio_ativo NUMBER(10)NOT NULL,
    id_dosagem NUMBER(10) NOT NULL,
    id_embalagem NUMBER(10) NOT NULL,
    id_titular_AIM NUMBER(10) NOT NULL,
    id_grupo_homogeneo VARCHAR2(26)NOT NULL,
    codigo_cnpem NUMBER(38,0),
    preco_embalagem NUMBER(38,2),
    codigo_registo NUMBER(38,0) NOT NULL,
    CONSTRAINT pk_medicamento PRIMARY KEY (id_medicamento),
    CONSTRAINT uq_codigo_registo UNIQUE (codigo_registo),
    CONSTRAINT fk_grupo_homogeneo FOREIGN KEY (id_grupo_homogeneo) REFERENCES
    grupo_homogeneo(id_grupo_homogeneo),
    CONSTRAINT fk_titular_AIM FOREIGN KEY (id_titular_AIM) REFERENCES
    titular_AIM(id_titular_AIM),
    CONSTRAINT fk_embalagem FOREIGN KEY (id_embalagem) REFERENCES
    embalagem(id_embalagem),
    CONSTRAINT  fk_dosagem FOREIGN KEY (id_dosagem) REFERENCES
    dosagem(id_dosagem),
    CONSTRAINT  fk_dci_principio_ativo FOREIGN KEY (id_dci_principio_ativo) REFERENCES
    dci_principio_ativo(id_dci_principio_ativo),
    CONSTRAINT fk_forma_farmaceutica FOREIGN KEY (id_forma_farmaceutica) REFERENCES
    forma_farmaceutica(id_forma_farmaceutica)
)

-- SELECTS das tabelas normalizadas
SELECT * FROM medicamento;
SELECT * FROM dosagem;
SELECT * FROM dci_principio_ativo;
SELECT * FROM grupo_homogeneo;
SELECT * FROM titular_AIM;
SELECT * FROM embalagem;
SELECT * FROM forma_farmaceutica;

-- script de preenchimento das tabelas normalizadas
