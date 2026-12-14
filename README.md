# Laboratório de Auditoria de Autenticação | Kali Linux + Medusa

> **Desafio DIO | Cybersecurity | Projeto educacional**  
> **Autor:** Rodrigo Martins  
> **Estado:** documentação e artefatos preparados; **execução prática e evidências pendentes**.

## 1. Resumo executivo

Este projeto apresenta um laboratório de auditoria de autenticação com **Kali Linux**, **Medusa**, **Metasploitable 2**, **DVWA**, **Nmap** e **VirtualBox**. Compara três cenários: força bruta em FTP, tentativas repetidas em formulário web DVWA e *password spraying* em SMB. A ênfase é demonstrar o risco de credenciais fracas e como validar controles preventivos e detectivos. Nenhum acesso ou resultado foi inventado.

**Escopo e autorização:** somente VMs próprias, intencionalmente vulneráveis, em rede isolada. Não usar estes comandos em redes corporativas, internet, sistemas de terceiros ou sem autorização expressa. Não publicar credenciais reais nem capturas com dados sensíveis.

## 2. Objetivos e critérios de aceite

1. Configurar duas VMs com comunicação exclusiva no segmento host-only, sem interfaces bridge/NAT ativas durante os testes.
2. Identificar IPs e serviços autorizados, com evidência da topologia e conectividade.
3. Testar listas **mínimas** de credenciais de laboratório em FTP e SMB, registrando erros e eventual sucesso.
4. Comparar autenticação web no DVWA em nível Low com a experiência em nível Impossible, sem extrapolar resultados.
5. Documentar controles: senha forte, MFA onde suportado, limitação de tentativas, bloqueio inteligente, logs e alertas.

## 3. Arquitetura e requisitos

| Componente | Papel | Configuração proposta |
|---|---|---|
| Oracle VirtualBox | Hipervisor | Duas VMs e uma rede host-only dedicada |
| Kali Linux | Cliente de teste | IP exemplo `192.168.56.10/24` |
| Metasploitable 2 | Alvo deliberadamente vulnerável | IP exemplo `192.168.56.20/24` |
| DVWA | Aplicação web vulnerável | Hospedada no alvo **somente se instalada e confirmada** |
| Medusa | Auditor de login | Módulos FTP e SMB, conforme `medusa -d` |
| Nmap | Descoberta limitada | Portas 21, 80 e 139/445 |

**Atenção:** os endereços acima são **exemplos**, não resultados observados. Metasploitable 2 pode exigir configuração adicional para DVWA. Host-only permite acesso do computador hospedeiro às VMs; para isolamento mais estrito, prefira *Internal Network* e configure IPs estáticos. Remova qualquer segunda interface com NAT/bridge antes dos testes. Faça snapshot das duas VMs.

### Preparação

1. Baixe as imagens de fontes oficiais/confiáveis e importe as VMs no VirtualBox.
2. Com as VMs desligadas, em **Settings > Network > Adapter 1**, selecione **Host-only Adapter / Host-only Network** para ambas, usando a mesma rede. Desabilite os demais adaptadores.
3. Configure IPs no mesmo segmento, via DHCP host-only ou manualmente, e anote os valores reais.
4. Na Kali, execute `ip -4 addr`; na Metasploitable, `ifconfig`. Teste `ping -c 3 <IP_ALVO>`.
5. Na Kali, execute `medusa -h`, `medusa -d` e `nmap --version`; registre as versões.
6. Verifique o escopo: `nmap -sV -p 21,80,139,445 <IP_ALVO>` e documente apenas os serviços realmente encontrados.

## 4. Metodologia e execução

**Pré-condições:** confirmar que o IP pertence à VM alvo, que a rede está isolada e que as contas testadas são exclusivamente de laboratório. Não elevar a taxa de tentativas. Os exemplos estão em [docs/cenarios.md](docs/cenarios.md), com comandos e interpretação dos resultados. As listas curtas estão em [wordlists/](wordlists/).

| Cenário | Técnica | Validação esperada | Estado |
|---|---|---|---|
| FTP | Teste controlado de combinações com Medusa | Mensagem de sucesso do módulo + autenticação manual no próprio FTP | Não executado |
| DVWA | Tentativas manuais e comparação entre níveis | Respostas de autenticação e diferença de controles | Não executado |
| SMB | Uma senha de teste por usuário em pequena lista | Resultado do módulo + verificação de acesso com smbclient | Não executado |

**Não confundir:** força bruta percorre múltiplas senhas para uma conta; *password spraying* aplica uma ou poucas senhas a múltiplas contas, espaçando tentativas. Enumeração de usuários não prova que uma conta existe, a menos que o serviço a confirme de forma confiável.

## 5. Evidências e reprodutibilidade

Use [docs/registro-testes.md](docs/registro-testes.md) para preencher data, IPs reais, versões, comandos, saídas resumidas, resultado e observações. Salve capturas **reais** em `images/` com nomes `01-topologia.png`, `02-descoberta.png`, `03-ftp.png`, `04-dvwa.png`, `05-smb.png`. Não há imagens de execução neste pacote. Não publique logs completos que revelem senhas, cookies, tokens ou dados de terceiros.

## 6. Avaliação de risco e mitigação

| Risco | Controle recomendado | Evidência de efetividade |
|---|---|---|
| Credenciais previsíveis | Senhas únicas, longas, gerenciador de senhas; remover defaults | Política + amostra de configuração e testes negativos |
| Tentativas automatizadas | Rate limiting, atrasos progressivos, bloqueio adaptativo | Alertas e comportamento após tentativas inválidas |
| Roubo de credenciais | MFA onde disponível; para FTP, migrar para SFTP/SSH | Configuração e teste de acesso |
| Serviços legados expostos | Segmentar, restringir portas, atualizar/desativar FTP e SMB legados | Revarredura autorizada e regras de firewall |
| Falta de visibilidade | Centralizar logs, correlacionar falhas e sucessos | Eventos com timestamp, origem, conta e ação de resposta |

**Prioridade:** remover credenciais padrão e serviços legados; depois reforçar autenticação e detecção. A mitigação só pode ser marcada **implementada** após validação no laboratório.

## 7. Limitações e conclusão

Este repositório entrega **documentação técnica, roteiros e arquivos de apoio**, não comprovação de execução. O laboratório ainda deve ser realizado pelo autor e as evidências anexadas. Os exemplos de IP, usuários e senhas são dados fictícios/de laboratório. Não inferir vulnerabilidade de um serviço apenas por uma porta aberta.

A principal aprendizagem é que a eficácia dos controles depende de prevenção, detecção e evidência verificável, e não apenas de senhas complexas ou da execução de uma ferramenta ofensiva.

## 8. Estrutura

- `README.md`: visão geral, escopo, arquitetura, riscos e conclusão.
- `docs/cenarios.md`: roteiro técnico por protocolo.
- `docs/registro-testes.md`: formulário de resultados reais.
- `docs/publicacao-github.md`: publicação e entrega na DIO.
- `wordlists/`: listas curtas com credenciais exclusivas de laboratório.
- `scripts/validar_ambiente.sh`: checagens locais não ofensivas.
- `images/`: diretório reservado para capturas reais.
- `.gitignore`: evita publicar logs e segredos por acidente.

## 9. Referências

- [Kali Linux](https://www.kali.org/)
- [Medusa, manual de opções](https://code.tools/man/1/medusa/)
- [DVWA, projeto oficial](https://github.com/digininja/DVWA)
- [Nmap, referência oficial](https://nmap.org/book/man.html)
- [VirtualBox, redes virtuais](https://docs.oracle.com/en/virtualization/virtualbox/7.2/user/networkingdetails.html)
- [GitHub, criação de repositório](https://docs.github.com/en/repositories/creating-and-managing-repositories/creating-a-new-repository)

*Projeto original de estudo elaborado para o desafio da DIO; exemplos não representam testes já realizados.*
