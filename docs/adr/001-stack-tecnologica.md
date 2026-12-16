# ADR-001: Stack tecnológica do MVP

- Status: Aceito
- Data: 2026-12-16

## Contexto
<!-- Qual problema? Quais restrições (tempo, orçamento, conhecimento)? -->
- O que estamos construindo é projeto para aulixiar no procedimento rotineiro de um hotel, e quais restrições temos mão de obra e orçamento.

## Decisão
<!-- O que escolhemos: front, back, ORM, banco, hospedagem -->

- TypeScript ponta a ponta: React (Vite) + API em Node (Fastify) + Prisma
✅ Uma linguagem só, aproveita o React, deploy barato

⚠️ O ecossistema Node tem muitas opções, então exige disciplina para organizar o código

## Alternativas consideradas
<!-- B e C: o que tinham de bom e por que não escolhemos -->

- Next.js (front e back no mesmo projeto)
✅ É o mais rápido para lançar;
⚠️ Front e back ficam misturados;

- Java Spring Boot + React
✅ Muito forte no mercado brasileiro (bancos, empresas grandes);

## Consequências
<!-- Positivas: o que ganhamos -->
<!-- Negativas: o que perdemos ou o risco que aceitamos -->

- Contra a B (Next.js): com a A são dois projetos (front e API), dois deploys e duas configurações. Com a B era um só. Ou seja, mais trabalho no início.

- Contra a C (Java): você deixa de praticar Java/Spring, que é muito pedido em vagas no Brasil.

- Da própria A: o Node tem muitas bibliotecas e nenhum "jeito oficial" de organizar o código. Se não tivermos disciplina, a estrutura vira bagunça.

- Do plano grátis: a API no Render grátis "dorme" quando ninguém usa e demora uns 30–50s para acordar no primeiro acesso. Na recepção às 3h da manhã, isso incomoda.