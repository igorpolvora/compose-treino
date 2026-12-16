SET TIME ZONE 'America/Sao_Paulo';

-- ordem de dependência: hotel → setor → funcionario → espaco → pendencia → historico
INSERT INTO hotel (nome) VALUES ('Hotel Treino');

INSERT INTO setor (hotel_id, nome) VALUES
  (1, 'Recepção'), (1, 'Governança'), (1, 'Manutenção');

INSERT INTO funcionario (hotel_id, setor_id, nome, email, senha_hash) VALUES
  (1, 1, 'Recepcionista Noite', 'noite@treino.com', 'hash_falso'),
  (1, 1, 'Supervisora',         'super@treino.com', 'hash_falso'),
  (1, 2, 'Governanta',          'gov@treino.com',   'hash_falso');

INSERT INTO espaco (hotel_id, nome, tipo, andar) VALUES
  (1, '409', 'quarto', 4),
  (1, 'Auditório A', 'auditorio', 1);

-- turno da noite: 15/12 22h → 16/12 06h
INSERT INTO pendencia (hotel_id, titulo, categoria, status, setor_destino_id, espaco_id, criado_por_id, criado_em) VALUES
  (1, 'Ar-condicionado pingando',       'manutencao',       'aberta',    3, 2,    2, '2026-12-15 21:30'),
  (1, 'Apto 409 ocupado, atualizar lista','limpeza',        'concluida', 2, 1,    1, '2026-12-15 23:10'),
  (1, 'Carregador esquecido no 409',    'achados_perdidos', 'aberta',    2, 1,    1, '2026-12-16 03:20'),
  (1, 'Lâmpada queimada no corredor',   'manutencao',       'aberta',    3, NULL, 2, '2026-12-16 08:00');

INSERT INTO pendencia_historico (pendencia_id, funcionario_id, acao, status_anterior, status_novo, criado_em) VALUES
  (1, 2, 'criou',        NULL,     'aberta',    '2026-12-15 21:30'),
  (2, 1, 'criou',        NULL,     'aberta',    '2026-12-15 23:10'),
  (2, 3, 'mudou_status', 'aberta', 'concluida', '2026-12-16 01:00'),
  (3, 1, 'criou',        NULL,     'aberta',    '2026-12-16 03:20'),
  (4, 2, 'criou',        NULL,     'aberta',    '2026-12-16 08:00');