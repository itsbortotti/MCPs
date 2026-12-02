# CIOT PAMCARD (single-tenant `BASE-TMS-IPEF`, SOAP)

Regras da PAMCARD hoje no single-tenant. A PAMCARD fala SOAP, não REST. O épico de migração para o Hub é o DINTCT-1687.

### RN-PAMCARD-001 — Motorista e prestador: busca, cadastra, não atualiza
- Escopo: integrar motorista e prestador
- Regra: busca com `FindFavored`. Se não achar (código `4`, "Favorecido não cadastrado"), cadastra com `InsertFavored`. Se achar, não chama a PAMCARD para atualizar.
- Fonte: `chamados/DINTCT-1687 - totvs - totvs - Smart CIOT PAMCARD/fontes.md` (Q5); `chamados/DINTCT-1687 - totvs - totvs - Smart CIOT PAMCARD/SPEC.md` (critérios de aceite)
- Confirmada em: DINTCT-1687 (2026-11-25)
- Status: confirmada
- Atenção: a REPOM atualiza quando acha (RN-REPOM-001). Não copie.

### RN-PAMCARD-002 — Sucesso SOAP
- Escopo: todas as chamadas SOAP
- Regra: sucesso é `mensagem.codigo === '0'`.
- Fonte: `chamados/DINTCT-1687 - totvs - totvs - Smart CIOT PAMCARD/fontes.md` (Q5)
- Confirmada em: DINTCT-1687 (2026-11-25)
- Status: confirmada

### RN-PAMCARD-003 — Pedágio TAG na emissão
- Escopo: emitir
- Regra: `InsertFreightContract` roda numa chamada só, sem polling. Se a viagem tem pedágio TAG e o código é `0`, chama `PayToll`. Se o `PayToll` falha, chama `CancelTrip` com o motivo "Falha ao realizar o pagamento do pedágio (PayToll - TAG)".
- Fonte: `chamados/DINTCT-1687 - totvs - totvs - Smart CIOT PAMCARD/fontes.md` (Q7)
- Confirmada em: DINTCT-1687 (2026-11-25)
- Status: confirmada

### RN-PAMCARD-004 — Retorno da emissão
- Escopo: emitir
- Regra: sucesso devolve status `EM_TRANSITO`. O número do CIOT fica só com dígitos. Se o número casa `/^[0-9]+\/XXXX/`, é contingência. A natureza da carga é fixa `0001`. A categoria do veículo vem do mapa de eixos em `pamcard.util.ts`.
- Fonte: `chamados/DINTCT-1687 - totvs - totvs - Smart CIOT PAMCARD/fontes.md` (Q7)
- Confirmada em: DINTCT-1687 (2026-11-25)
- Status: confirmada

### RN-PAMCARD-005 — Meio de pagamento
- Escopo: emitir
- Regra: `CONTA_DEPOSITO_PIX` manda meio de pagamento `2` com a chave ou a conta. Cartão manda meio `1` com o número. Sem cartão e sem PIX, o meio de pagamento fica ausente.
- Fonte: `chamados/DINTCT-1687 - totvs - totvs - Smart CIOT PAMCARD/PLANO-IMPLEMENTACAO.md` (linhas de meio de pagamento)
- Confirmada em: — (escrita no plano do DINTCT-1687, sem leitura do código de origem)
- Status: a confirmar

### RN-PAMCARD-006 — Cartão
- Escopo: vincular e buscar cartão
- Regra: vincular cartão chama `InsertCardFreight`. Buscar cartão chama `FindCard`. Os dois estão fora do épico DINTCT-1687 até decisão explícita.
- Fonte: `chamados/DINTCT-1687 - totvs - totvs - Smart CIOT PAMCARD/SPEC.md` (Não-objetivos)
- Confirmada em: DINTCT-1687 (2026-11-25)
- Status: confirmada

### RN-PAMCARD-007 — Operações que a PAMCARD não tem
- Escopo: viagem
- Regra: a factory de viagem da PAMCARD tem emitir, cancelar, encerrar, autorizar, buscar e consultar. Não tem interromper, atualizar valores, atualizar adiantamento nem agregado.
- Fonte: `chamados/DINTCT-1687 - totvs - totvs - Smart CIOT PAMCARD/fontes.md` (Q9)
- Confirmada em: DINTCT-1687 (2026-11-25)
- Status: confirmada
