# CIOT Smart no Hub (`functions/tms-saas/ipef/viagem-ipef`)

Regras do roteamento por provedor no Hub multitenant. O Hub escolhe a IPEF pelo nome e cada provedor tem o seu ramo.

### RN-HUB-001 — Escolha do provedor pelo factory
- Escopo: emitir, cancelar, encerrar, autorizar, consultar, calcular rota
- Regra: `IPEFFactory` escolhe a classe pelo nome da IPEF do body. Um provedor novo soma o seu ramo em `IPEFNome`, `suporta`, `getEmissao` e `destinoIpef`, sem editar o ramo dos outros. Quem mergear por último soma a chave que falta e não apaga a do outro.
- Fonte: `chamados/DINTCT-1687 - totvs - totvs - Smart CIOT PAMCARD/fontes.md` (Q4 e Q10); `chamados/DINTCT-1687 - totvs - totvs - Smart CIOT PAMCARD/PLANO-IMPLEMENTACAO.md` (decisão 5)
- Confirmada em: DINTCT-1687 (2026-11-25)
- Status: confirmada

### RN-HUB-002 — Ciclo NDD em cancelar, encerrar e autorizar
- Escopo: cancelar, encerrar, autorizar
- Regra: hoje essas três operações passam por `asNddCiclo`. Provedor que não tem o ciclo NDD (PAMCARD) executa a própria classe e retorna antes. O corpo NDD (polling e repositório NDD) não muda.
- Fonte: `chamados/DINTCT-1687 - totvs - totvs - Smart CIOT PAMCARD/fontes.md` (Q10); `chamados/DINTCT-1687 - totvs - totvs - Smart CIOT PAMCARD/PLANO-IMPLEMENTACAO.md` (5.3)
- Confirmada em: DINTCT-1687 (2026-11-25)
- Status: confirmada

### RN-HUB-003 — Pedágio só com NDD no vale-pedágio
- Escopo: pedágio
- Regra: `vale-pedagio-ipef.base.ts` recusa IPEF que não seja NDD. Pedágio de outro provedor entra pelo `CALCULAR_ROTA`, com o `Router` do provedor.
- Fonte: `chamados/DINTCT-1687 - totvs - totvs - Smart CIOT PAMCARD/fontes.md` (Q9 e Q10)
- Confirmada em: DINTCT-1687 (2026-11-25)
- Status: confirmada

### RN-HUB-004 — Contrato de entrada da emissão
- Escopo: emitir (NDD, REPOM, PAMCARD)
- Regra: o body de emissão de todos os provedores é `ICiotSmartNddEmitirMessage`. Campo que o contrato não tem não é inventado: vai para **Não verificado** do chamado. Não existe lista de cartões por dono e serviço no contrato atual.
- Fonte: `chamados/DINTCT-1686 - totvs - totvs - Smart CIOT REPOM/fontes.md` (Q8); `chamados/DINTCT-1687 - totvs - totvs - Smart CIOT PAMCARD/fontes.md` (Q8)
- Confirmada em: DINTCT-1686 (2026-11-05) e DINTCT-1687 (2026-11-25)
- Status: confirmada
