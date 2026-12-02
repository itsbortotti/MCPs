# CIOT NDD (emissão no serviço `viagem-ndd`)

Regras do de/para FLOG → NDD. O mapper não inventa dado do FLOG: sem origem válida, dá erro de mapeamento com o campo indicado.

### RN-NDD-001 — Tipo de operação
- Escopo: emitir (NDD)
- Regra: `tipoCiotIpef` vira `ide.tipoOperacao`: PADRAO=1, FRACIONADO=2, AGREGADO=3. Sem valor, dá erro.
- Fonte: `chamados/DINTCT-1427 - totvs - totvs - Criar integracao com NDD/PARAMETROS-FIXOS-EMISSAO-NDD.md` (§1b e §3)
- Confirmada em: DINTCT-1427 (2026-09-01)
- Status: confirmada

### RN-NDD-002 — Meio de pagamento
- Escopo: emitir (NDD)
- Regra: `meioPagamento` vira `ide.gerPgtoFin`: CARTAO=1, PIX=6, CONTA_DEPOSITO=2, 3 ou 4, outro=5. Os dados bancários de PIX ou depósito são obrigatórios campo a campo.
- Fonte: `chamados/DINTCT-1427 - totvs - totvs - Criar integracao com NDD/PARAMETROS-FIXOS-EMISSAO-NDD.md` (§2 e §3)
- Confirmada em: DINTCT-1427 (2026-09-01)
- Status: confirmada

### RN-NDD-003 — Parcelas
- Escopo: emitir (NDD)
- Regra: a parcela de adiantamento tem `finalidadeParcela` 1 e nome "Adiantamento". A de saldo tem 2 e nome "Saldo".
- Fonte: `chamados/DINTCT-1427 - totvs - totvs - Criar integracao com NDD/PARAMETROS-FIXOS-EMISSAO-NDD.md` (§3)
- Confirmada em: DINTCT-1427 (2026-09-01)
- Status: confirmada

### RN-NDD-004 — CNPJ do contratante e RNTRC
- Escopo: emitir (NDD)
- Regra: `ide.cnpj` vem de `NDD_CNPJ_CONTRATANTE`, não de `organizacao.cnpj`, porque o CNPJ da organização dá 403 na NDD. O RNTRC do contratante vem da organização; sem ele, dá erro.
- Fonte: `chamados/DINTCT-1427 - totvs - totvs - Criar integracao com NDD/PARAMETROS-FIXOS-EMISSAO-NDD.md` (§1b)
- Confirmada em: DINTCT-1427 (2026-09-01)
- Status: confirmada

### RN-NDD-005 — Eixos do veículo
- Escopo: emitir (NDD)
- Regra: `pedagio.quantidadeEixos` tem que estar entre 1 e 4. Fora disso, dá erro.
- Fonte: `chamados/DINTCT-1427 - totvs - totvs - Criar integracao com NDD/PARAMETROS-FIXOS-EMISSAO-NDD.md` (§2)
- Confirmada em: DINTCT-1427 (2026-09-01)
- Status: confirmada

### RN-NDD-006 — Valores de vale-pedágio e frete
- Escopo: emitir (NDD)
- Regra: `valores.vlrFrete` vem de `valorBaseFiscal` e tem que ser maior que zero. `valores.vlrPedagio` vira 0 se o FLOG não mandar. `distanciaPercorrida` 0 liga o roteirizador.
- Fonte: `chamados/DINTCT-1427 - totvs - totvs - Criar integracao com NDD/PARAMETROS-FIXOS-EMISSAO-NDD.md` (§2 e §4)
- Confirmada em: DINTCT-1427 (2026-09-01)
- Status: confirmada
