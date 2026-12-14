# Registro de evidências (preencher após execução)

**Data/hora:** PENDENTE  
**Responsável:** Rodrigo Martins  
**Autorização:** laboratório próprio, confirmar  
**VirtualBox / Kali / Medusa / Nmap:** PENDENTE  
**Rede:** host-only, confirmar  
**IP Kali:** PENDENTE  
**IP alvo:** PENDENTE

| ID | Cenário | Comando ou ação | Resultado real | Evidência | Mitigação verificada |
|---|---|---|---|---|---|
| T01 | Topologia | Configuração VirtualBox | PENDENTE | `images/01-topologia.png` | N/A |
| T02 | Reconhecimento | ping / nmap | PENDENTE | `images/02-descoberta.png` | N/A |
| T03 | FTP | Medusa + validação manual | PENDENTE | `images/03-ftp.png` | PENDENTE |
| T04 | DVWA | Duas tentativas manuais por nível | PENDENTE | `images/04-dvwa.png` | PENDENTE |
| T05 | SMB | Enumeração limitada + Medusa | PENDENTE | `images/05-smb.png` | PENDENTE |

## Como interpretar

- **Sucesso:** autenticação comprovada, com confirmação independente.
- **Falha:** serviço respondeu, mas nenhuma credencial testada funcionou.
- **Inconclusivo:** erro de rede, módulo, sessão, serviço ausente ou outra limitação.
- **Não executado:** sem observação empírica; não substituir por captura de terceiros.

## Checklist de publicação

- [ ] Capturas são minhas e correspondem à execução.
- [ ] IPs de produção, senhas reais, cookies, tokens e dados pessoais removidos.
- [ ] Status e conclusão do README atualizados.
- [ ] Cada afirmação de sucesso tem evidência.
