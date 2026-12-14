CREATE TABLE hotel (
  id        SERIAL PRIMARY KEY,
  nome      VARCHAR(120) NOT NULL,
  cnpj      CHAR(14) UNIQUE,
  endereco  TEXT,
  telefone  VARCHAR(20)
);

CREATE TABLE funcionario (
  id          SERIAL PRIMARY KEY,
  hotel_id    INT NOT NULL REFERENCES hotel(id),
  nome        VARCHAR(120) NOT NULL,
  email       VARCHAR(160) NOT NULL UNIQUE,
  senha_hash  TEXT NOT NULL,
  cargo       VARCHAR(40) NOT NULL
);

CREATE TABLE espaco (
  id        SERIAL PRIMARY KEY,
  hotel_id  INT NOT NULL REFERENCES hotel(id),
  nome      VARCHAR(80) NOT NULL,
  tipo      VARCHAR(30) NOT NULL CHECK (tipo IN ('quarto','sala','auditorio','area_comum')),
  andar     INT,
  UNIQUE (hotel_id, nome)
);

CREATE TABLE turno (
  id             SERIAL PRIMARY KEY,
  hotel_id       INT NOT NULL REFERENCES hotel(id),
  nome           VARCHAR(20) NOT NULL,
  hora_inicio    TIME NOT NULL,
  hora_fim       TIME NOT NULL
);

CREATE TABLE ocorrencia (
  id             SERIAL PRIMARY KEY,
  hotel_id       INT NOT NULL REFERENCES hotel(id),
  espaco_id      INT REFERENCES espaco(id),
  criado_por_id  INT NOT NULL REFERENCES funcionario(id),
  titulo         VARCHAR(120) NOT NULL,
  descricao      TEXT,
  status         VARCHAR(20) NOT NULL DEFAULT 'aberta'
                 CHECK (status IN ('aberta','em_andamento','resolvida')),
  prioridade     VARCHAR(10) NOT NULL DEFAULT 'media'
                 CHECK (prioridade IN ('baixa','media','alta')),
  prazo          TIMESTAMPTZ,
  criado_em      TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE comentario (
  id              SERIAL PRIMARY KEY,
  ocorrencia_id   INT NOT NULL REFERENCES ocorrencia(id) ON DELETE CASCADE,
  funcionario_id  INT NOT NULL REFERENCES funcionario(id),
  texto           TEXT NOT NULL,
  criado_em       TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE passagem_turno (
  id                 SERIAL PRIMARY KEY,
  turno_id           INT NOT NULL REFERENCES turno(id),
  data_referencia    DATE NOT NULL,
  entregue_por_id    INT NOT NULL REFERENCES funcionario(id),
  recebido_por_id    INT REFERENCES funcionario(id),
  resumo             TEXT,
  criado_em          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (turno_id, data_referencia)
);

CREATE TABLE passagem_ocorrencia (
  passagem_id    INT NOT NULL REFERENCES passagem_turno(id) ON DELETE CASCADE,
  ocorrencia_id  INT NOT NULL REFERENCES ocorrencia(id),
  observacao     TEXT,
  PRIMARY KEY (passagem_id, ocorrencia_id)
);