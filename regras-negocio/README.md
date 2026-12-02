# Regras de negócio por repositório

Regras de negócio que valem para mais de um chamado. Cada repositório de produto tem a sua pasta. Um chamado novo lê aqui antes de escrever o SPEC, para não redescobrir ou contrariar o que já foi decidido.

## Formato de cada regra

```markdown
### RN-<PREFIXO>-<NNN> — <título curto>
- Escopo: <provedor ou fluxo>
- Regra: <o que o sistema faz, em uma ou duas frases>
- Fonte: <path ou URL aberto nesta sessão>
- Confirmada em: <chamado> (<data>)
- Status: confirmada | a confirmar | substituída por RN-...
```

- **Id estável.** Nunca reaproveite um id. Regra que mudou vira `substituída por RN-...` e entra uma nova.
- **Só o comportamento.** Sem segredo, host, usuário, senha, token nem valor de chave. Isso fica no cofre ou no `segredos-locais.md` do chamado.
- **Fonte obrigatória.** Sem path ou URL, a regra vai para `a confirmar`.
- **Histórico.** Quem mudou o quê e quando é o `git log` desta pasta. O chamado que mudou a regra aparece em `Confirmada em`.

## Como um chamado usa esta pasta

- `/drdestino` lê este README e só os arquivos do repositório que o pedido ou o plano citar.
- O SPEC cita o id da regra quando o aceite depende dela (ex.: "conforme RN-REPOM-003").
- Se o pedido contrariar uma regra `confirmada`, vira `gap` para decidir com o usuário. Não se sobrescreve em silêncio.
- Regra nova ou corrigida entra por commit nesta pasta, com a fonte.

## Repositórios

| Pasta | Repositório | O que tem |
| --- | --- | --- |
| `SL-Shared-HubIntAzure/` | SL-Shared-HubIntAzure (Hub, `viagem-ipef` multitenant) | Roteamento por provedor, ciclo de cancelar/encerrar/autorizar, pedágio, agregado |
| `SL-WMSIntegracaoAzure/` | SL-WMSIntegracaoAzure (`BASE-TMS-IPEF` e `viagem-ndd`) | Emissão NDD, REPOM e PAMCARD no single-tenant e no serviço NDD novo |

## Tags para achar a regra

| Tag no pedido | Arquivos |
| --- | --- |
| CIOT, IPEF, Smart CIOT | `SL-Shared-HubIntAzure/ciot-smart.md`, `SL-Shared-HubIntAzure/ciot-agregado.md` |
| NDD | `SL-WMSIntegracaoAzure/ciot-ndd.md` |
| REPOM | `SL-WMSIntegracaoAzure/ciot-repom.md` |
| PAMCARD, Pamcard | `SL-WMSIntegracaoAzure/ciot-pamcard.md` |
| Agregado | `SL-Shared-HubIntAzure/ciot-agregado.md` |
