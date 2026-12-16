SET TIME ZONE 'America/Sao_Paulo';

-- ✅ CERTO: o que aconteceu no meu turno (data + hora)
SELECT h.criado_em, p.titulo, h.acao, h.status_novo
FROM pendencia_historico h
JOIN pendencia p ON p.id = h.pendencia_id
WHERE h.criado_em >= '2026-12-15 22:00'
  AND h.criado_em <  '2026-12-16 06:00'
ORDER BY h.criado_em;

-- ✅ o que ficou aberto para o próximo turno
SELECT id, titulo, categoria FROM pendencia
WHERE status <> 'concluida';