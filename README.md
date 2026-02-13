# 🐛 PostgreSQL Debugging Challenge

![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![Bash](https://img.shields.io/badge/Bash-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)

Ambiente Docker realista para praticar troubleshooting de problemas de conexão com PostgreSQL. Perfeito para desenvolver habilidades de debugging em ambientes Linux!

---

## 🎯 O Desafio

Você é um DevOps/SRE que acabou de receber um alerta crítico:

```
ERROR: Database connection refused on port 5433
FATAL: Service unhealthy
INFO: Emergency shutdown initiated
```

A aplicação não consegue conectar ao banco de dados PostgreSQL e o serviço está fora do ar. Sua missão é investigar os logs, analisar as configurações e identificar a causa raiz do problema.

### 🔥 Nível de Dificuldade: Intermediário

**Por que é desafiador?**
- 📁 Múltiplos arquivos de configuração (20+ arquivos)
- 📝 Logs com mensagens misturadas (INFO, WARN, ERROR, FATAL)
- 🔒 Permissões de arquivo restritivas
- 🎭 Configurações de serviços "distratores"
- 🔍 Informações conflitantes

---

## 🚀 Quick Start

### Pré-requisitos
- Docker instalado ([Instalar Docker](https://docs.docker.com/get-docker/))
- Terminal Linux/macOS ou WSL no Windows

### Executar o Desafio

```bash
# Baixar a imagem
docker pull kubeivan/debugging_linux_evandro

# Executar o container
docker run -it debugging_linux_evandro:latest

# Você está dentro do container! Comece a investigar 🔍
```

---

## 🔍 Como Resolver

### Passo 1: Investigar os Logs
```bash
# Listar arquivos de log
ls -la /var/log/application/

# Ler o log de erros
cat /var/log/application/error.log

# Filtrar apenas erros
grep ERROR /var/log/application/error.log
```

### Passo 2: Analisar Configurações
```bash
# Listar arquivos de configuração
ls -la /etc/application/

# Procurar configurações do PostgreSQL
ls /etc/application/ | grep -i db

# Verificar conteúdo das configurações
cat /etc/application/db.conf
cat /etc/application/db2.conf
```

### Passo 3: Identificar o Problema
```bash
# Procurar pela porta mencionada no erro
grep -r "5433" /etc/application/

# Verificar permissões dos arquivos
ls -l /etc/application/db*.conf
```

### Passo 4: Encontrar a Solução
> 💡 **Dica:** O erro menciona a porta 5433, mas será que a configuração está correta?

---

## 📂 Estrutura do Ambiente

```
/
├── var/log/application/
│   ├── error.log          # Log de erros (permissão 400)
│   ├── access.log         # Log de acessos
│   └── system.log         # Log do sistema
│
├── etc/application/
│   ├── db.conf            # Configuração PostgreSQL 1 (permissão 444)
│   ├── db.conf.backup     # Backup da configuração 1
│   ├── db2.conf           # Configuração PostgreSQL 2 (permissão 444)
│   ├── db2.conf.backup    # Backup da configuração 2
│   └── [15 outros arquivos de configuração]
│
└── usr/local/bin/
    ├── curl               # Mock do curl
    └── systemctl          # Mock do systemctl
```

---

## 🛠️ Comandos Úteis

### Navegação e Busca
```bash
# Listar todos os arquivos .conf
find /etc/application -name "*.conf"

# Buscar termo em todos os arquivos
grep -r "port" /etc/application/

# Buscar termo específico com contexto
grep -A 2 -B 2 "5433" /etc/application/*

# Ver permissões detalhadas
ls -lh /etc/application/
```

### Análise de Logs
```bash
# Ver últimas linhas do log
tail /var/log/application/error.log

# Contar ocorrências de erro
grep -c "ERROR" /var/log/application/error.log

# Filtrar por tipo de mensagem
grep "FATAL" /var/log/application/error.log
```

### Verificação de Configurações
```bash
# Comparar dois arquivos
diff /etc/application/db.conf /etc/application/db2.conf

# Ver apenas linhas com "port"
grep "port" /etc/application/db*.conf

# Verificar se arquivo é legível
cat /etc/application/db.conf
```

---

## 💡 Dicas

<details>
<summary>🟢 Dica Nível 1 (Clique para expandir)</summary>

O erro menciona a porta 5433. Verifique qual configuração está usando essa porta.
</details>

<details>
<summary>🟡 Dica Nível 2 (Clique para expandir)</summary>

Existem dois arquivos de configuração do PostgreSQL: `db.conf` e `db2.conf`. Compare as portas configuradas em cada um.
</details>

<details>
<summary>🔴 Dica Nível 3 (Clique para expandir)</summary>

A aplicação está tentando conectar na porta 5433, mas o PostgreSQL pode estar configurado para escutar em outra porta. Verifique se há uma incompatibilidade.
</details>

<details>
<summary>✅ Solução Completa (Spoiler!)</summary>

**O Problema:**
- A aplicação está configurada para conectar na porta 5433 (db.conf)
- Mas o PostgreSQL está escutando na porta 5432 (db2.conf)
- Há uma inversão nas configurações!

**A Solução:**
- Trocar as portas nos arquivos de configuração, OU
- Reconfigurar a aplicação para usar a porta correta, OU
- Iniciar o PostgreSQL na porta esperada

**Lição Aprendida:**
Sempre verifique se as portas nas configurações do cliente e servidor estão alinhadas!
</details>

---

## 🎓 O Que Você Vai Aprender

✅ Análise de logs em ambientes Linux  
✅ Navegação e busca em sistemas de arquivos  
✅ Uso de comandos grep, find, cat, ls  
✅ Troubleshooting de problemas de conexão  
✅ Análise de arquivos de configuração  
✅ Trabalho com permissões de arquivo  
✅ Debugging sistemático e metódico  

---

## 🛠️ Tecnologias Utilizadas

- **Docker** - Containerização
- **Ubuntu 24.04** - Sistema operacional base
- **PostgreSQL** - Banco de dados (simulado)
- **Bash** - Shell scripting
- **Linux** - Ambiente de produção

---

## 📚 Recursos Adicionais

### Comandos Linux Essenciais
- [Guia de Grep](https://www.gnu.org/software/grep/manual/grep.html)
- [Guia de Find](https://www.gnu.org/software/findutils/manual/html_mono/find.html)
- [Permissões Linux](https://www.linux.com/training-tutorials/understanding-linux-file-permissions/)

### Debugging e Troubleshooting
- [The Art of Debugging](https://jvns.ca/blog/2019/06/23/a-few-debugging-resources/)
- [PostgreSQL Troubleshooting](https://www.postgresql.org/docs/current/troubleshooting.html)

---

## 🏗️ Como Foi Construído

Este ambiente foi criado com:
- Dockerfile customizado com Ubuntu 24.04
- Logs realistas simulando falhas de conexão
- Múltiplas configurações para aumentar a complexidade
- Scripts mock para simular comandos do sistema
- Permissões de arquivo configuradas para simular ambiente real

---

## 🤝 Contribuindo

Quer adicionar mais desafios ou melhorar este? Contribuições são bem-vindas!

1. Fork o projeto
2. Crie uma branch (`git checkout -b feature/novo-desafio`)
3. Commit suas mudanças (`git commit -m 'Add: novo desafio de rede'`)
4. Push para a branch (`git push origin feature/novo-desafio`)
5. Abra um Pull Request

### Ideias para Novos Desafios
- [ ] Problema de permissões de arquivo
- [ ] Erro de DNS/resolução de nomes
- [ ] Problema de memória/recursos
- [ ] Configuração de firewall
- [ ] Certificados SSL expirados

---

## 👤 Autor

**[Evandro]**

- LinkedIn: [Evandro Castame](www.linkedin.com/in/evandro-castame)
- GitHub: [Evandro-zigzig](https://github.com/Evandro-zigzig)
- Docker Hub: [kubeivan](https://hub.docker.com/repositories/kubeivan)

---

## ⭐ Mostre seu Apoio

Se este projeto te ajudou a melhorar suas habilidades de debugging, deixe uma ⭐!

---

## 📊 Status do Projeto

![Status](https://img.shields.io/badge/Status-Ativo-success)
![Versão](https://img.shields.io/badge/Versão-1.0.0-blue)
![Licença](https://img.shields.io/badge/Licença-MIT-green)

---

## 🎯 Próximos Desafios

Fique ligado para mais desafios de debugging:
- 🔜 Challenge #2: Network Troubleshooting
- 🔜 Challenge #3: Memory Leak Detection
- 🔜 Challenge #4: SSL Certificate Issues

---

**Boa sorte no desafio! 🚀**

*"The best way to learn debugging is by debugging."*
