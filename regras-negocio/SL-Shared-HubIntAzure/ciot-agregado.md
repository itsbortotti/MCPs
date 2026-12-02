# CIOT agregado (comparativo entre provedores)

O FLOG manda o mesmo pedido de agregado para qualquer provedor. Quem muda é o comportamento do provedor.

### RN-AGR-001 — Quem trata agregado
- Escopo: emitir
- Regra: NDD tem regras próprias para agregado. REPOM usa o mesmo formulário do frete comum e só marca "tipo = agregado". PAMCARD não trata agregado: a factory de viagem não tem classe de agregado e o épico exclui.
- Fonte: `chamados/DINTCT-1427 - totvs - totvs - Criar integracao com NDD/CIOT-AGREGADO-NDD-vs-REPOM-vs-PAMCARD.md` (seção "Em uma frase"); `chamados/DINTCT-1687 - totvs - totvs - Smart CIOT PAMCARD/SPEC.md` (Não-objetivos)
- Confirmada em: DINTCT-1427 (2026-09-29), DINTCT-1687 (2026-11-25)
- Status: confirmada

### RN-AGR-002 — Cancelar e encerrar são exclusivos
- Escopo: cancelar, encerrar
- Regra: um CIOT cancelado não pode ser encerrado, e um CIOT encerrado não pode ser cancelado. No teste, o fluxo é emitir e depois cancelar **ou** encerrar, nunca os dois no mesmo CIOT.
- Fonte: `chamados/DINTCT-1427 - totvs - totvs - Criar integracao com NDD/CIOT-AGREGADO-NDD-vs-REPOM-vs-PAMCARD.md` (seção "Cancelar" e "Ordem típica no teste")
- Confirmada em: DINTCT-1427 (2026-09-29)
- Status: confirmada

### RN-AGR-003 — NDD: emissão assíncrona de agregado
- Escopo: emitir (NDD)
- Regra: o pedido de agregado não devolve o número do CIOT na hora. O Hub consulta a NDD até ela concluir. O agregado não manda data de início nem código NCM.
- Fonte: `chamados/DINTCT-1427 - totvs - totvs - Criar integracao com NDD/CIOT-AGREGADO-NDD-vs-REPOM-vs-PAMCARD.md` (seção "Emitir")
- Confirmada em: DINTCT-1427 (2026-09-29)
- Status: confirmada

### RN-AGR-004 — NDD: código da carga só no encerramento
- Escopo: emitir e encerrar (NDD)
- Regra: a NDD não aceita código da carga (`codigoSH`) na emissão. No encerramento, ela pede peso, CEPs, quilometragem e código da carga.
- Fonte: `chamados/DINTCT-1427 - totvs - totvs - Criar integracao com NDD/CIOT-AGREGADO-NDD-vs-REPOM-vs-PAMCARD.md` (seção "Encerrar")
- Confirmada em: DINTCT-1427 (2026-09-29)
- Status: confirmada

### RN-AGR-005 — REPOM: cancelar e encerrar simples
- Escopo: cancelar, encerrar (REPOM)
- Regra: cancelar envia só o número do CIOT e o motivo. Encerrar envia o número do CIOT e as taxas fixas, sem a lista de viagens e CEPs.
- Fonte: `chamados/DINTCT-1427 - totvs - totvs - Criar integracao com NDD/CIOT-AGREGADO-NDD-vs-REPOM-vs-PAMCARD.md` (seções "Cancelar" e "Encerrar")
- Confirmada em: DINTCT-1427 (2026-09-29)
- Status: confirmada
