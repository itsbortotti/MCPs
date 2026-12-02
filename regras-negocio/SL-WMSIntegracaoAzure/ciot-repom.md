# CIOT REPOM (single-tenant `BASE-TMS-IPEF`)

Regras da REPOM hoje no single-tenant. O épico de migração para o Hub é o DINTCT-1686.

### RN-REPOM-001 — Cadastro de motorista e prestador
- Escopo: integrar motorista e prestador
- Regra: o service busca na REPOM. HTTP 200 atualiza. 404 (`MotoristaNotFoundException` ou `PrestadorNotFoundException`) cadastra. Outro erro falha.
- Fonte: `chamados/DINTCT-1686 - totvs - totvs - Smart CIOT REPOM/fontes.md` (Q7)
- Confirmada em: DINTCT-1686 (2026-11-05)
- Status: confirmada
- Atenção: a PAMCARD faz diferente (RN-PAMCARD-001). Não copie esta regra para ela.

### RN-REPOM-002 — Emissão não chama o cadastro
- Escopo: emitir
- Regra: a emissão não chama as APIs de motorista, prestador nem veículo. Manda o documento do motorista, a placa do veículo e o número do cartão no `POST /Shipping`.
- Fonte: `chamados/DINTCT-1686 - totvs - totvs - Smart CIOT REPOM/fontes.md` (Q5 e Q7)
- Confirmada em: DINTCT-1686 (2026-11-05)
- Status: confirmada

### RN-REPOM-003 — Cartão de saldo com PIX
- Escopo: emitir
- Regra: quando o meio de pagamento é `CONTA_DEPOSITO_PIX`, o cartão de saldo vai como `0`.
- Fonte: `chamados/DINTCT-1686 - totvs - totvs - Smart CIOT REPOM/fontes.md` (Q7)
- Confirmada em: DINTCT-1686 (2026-11-05)
- Status: confirmada

### RN-REPOM-004 — País nos cadastros
- Escopo: emitir e cadastrar
- Regra: no `POST /Shipping` o país é `Brazil`. No cadastro de motorista e prestador o país é `55`.
- Fonte: `chamados/DINTCT-1686 - totvs - totvs - Smart CIOT REPOM/fontes.md` (Q7)
- Confirmada em: DINTCT-1686 (2026-11-05)
- Status: confirmada

### RN-REPOM-005 — Vincular cartão não chama a REPOM
- Escopo: vincular cartão de motorista e de prestador
- Regra: a operação devolve sucesso fixo, sem chamada à REPOM. O número do cartão vai no `POST /Shipping`.
- Fonte: `chamados/DINTCT-1686 - totvs - totvs - Smart CIOT REPOM/fontes.md` (Q5)
- Confirmada em: DINTCT-1686 (2026-11-05)
- Status: confirmada
- Atenção: a PAMCARD chama `InsertCardFreight` (RN-PAMCARD-006). Não copie esta regra para ela.
