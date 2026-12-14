# Roteiros de teste controlado

> Substitua `<IP_ALVO>` **somente pelo endereço confirmado da VM vulnerável**. Os comandos são exemplos a executar no Kali em rede isolada. Faça no máximo uma execução curta por cenário, sem listas externas ou paralelismo elevado.

## Cenário A: FTP

**Hipótese:** senha fraca de uma conta de laboratório pode permitir login via FTP.

```bash
nmap -sV -p 21 <IP_ALVO>
medusa -h <IP_ALVO> -u msfadmin -P wordlists/ftp-passwords.txt -M ftp -t 1
```

A lista contém poucas entradas de laboratório. **Confirme** que a conta `msfadmin` existe na sua imagem antes do teste. Em caso de indicação de sucesso, valide manualmente com `ftp <IP_ALVO>` e registre somente o código de resposta, nunca a senha em capturas. Se a porta estiver fechada ou o módulo falhar, registre o fato, não declare sucesso.

## Cenário B: DVWA, formulário web

1. Confirme a instalação e URL local do DVWA no alvo; não presuma que está instalado.
2. Abra a aplicação no navegador do Kali e autentique-se com **credenciais próprias do laboratório**.
3. No DVWA, selecione o nível **Low** e abra **Brute Force**.
4. Com a ferramenta de desenvolvedor do navegador, observe método, parâmetros e respostas de **duas tentativas manuais**, uma inválida e outra válida conhecida. Registre a diferença entre mensagem de erro e autenticação.
5. Repita a observação no nível **Impossible** e registre eventuais tokens, bloqueios, atrasos ou verificações. Não presuma que o mesmo formulário é automatizável sem lidar com sessão, cookies e token CSRF.

**Importante:** o desafio menciona automação web, mas este roteiro opta por comparação controlada e análise do mecanismo, permitida pela flexibilidade do enunciado. Um comando genérico `medusa -M web-form` sem mapear corretamente o formulário, a sessão e a versão não constitui evidência confiável de teste. Se automatizar depois, documente os parâmetros efetivos e os limites de tentativa, sem publicar cookies.

## Cenário C: SMB e password spraying

**Hipótese:** reutilizar uma senha simples entre contas de teste pode gerar autenticações indevidas.

```bash
nmap -sV -p 139,445 <IP_ALVO>
# Se disponível, enumeração limitada de informações expostas pelo serviço:
smbclient -L //<IP_ALVO> -N
# Verifique primeiro o nome do módulo SMB com: medusa -d
medusa -h <IP_ALVO> -U wordlists/smb-users.txt -p lab123 -M smbnt -t 1
```

O comando SMB usa **uma senha** para uma lista pequena de usuários de laboratório. Se `smbnt` não estiver disponível, consulte `medusa -d` e a ajuda do módulo instalado; não troque o nome às cegas. `smbclient -L ... -N` lista compartilhamentos quando permitido, **não comprova enumeração de usuários**. Para usuários, registre somente contas já conhecidas/criadas no laboratório ou a saída de ferramenta de enumeração autorizada, distinguindo confirmação de suposição.

**Validação:** se houver sucesso, faça autenticação manual com `smbclient` usando conta do laboratório e registre o resultado sem expor a senha. Se não houver sucesso, documente o fracasso. Não execute contra AD corporativo.

## Critérios para conclusão

- IP e isolamento confirmados.
- Comandos, versões e data anotados.
- Saída real e captura com dados sensíveis ocultos.
- Sucesso/fracasso/inconclusivo registrado com honestidade.
- Recomendação de mitigação vinculada ao cenário.
