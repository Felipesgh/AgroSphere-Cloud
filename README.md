# AgroSphere API

## Descrição da Solução

A AgroSphere API é uma plataforma desenvolvida em Java Spring Boot para monitoramento inteligente de fazendas através da integração de sensores agrícolas.

A solução permite o gerenciamento de usuários, fazendas, sensores, medições e alertas, possibilitando o acompanhamento de condições ambientais importantes para a produção agrícola.

A aplicação foi conteinerizada utilizando Docker e executada em uma Máquina Virtual Linux na Microsoft Azure, seguindo práticas DevOps e arquitetura baseada em containers.

---

## Benefícios para o Negócio

* Monitoramento remoto de propriedades rurais
* Controle centralizado de sensores agrícolas
* Registro histórico de medições
* Geração de alertas para eventos críticos
* Persistência de dados em nuvem
* Escalabilidade através de containers Docker
* Facilidade de manutenção e implantação

---

## Tecnologias Utilizadas

* Java 17
* Spring Boot 4
* Spring Data JPA
* Spring Security
* Maven
* Docker
* Docker Compose
* Banco de Dados H2
* Swagger OpenAPI
* Azure CLI


---

## Entidades da Aplicação

### Usuário

Responsável pelo gerenciamento das fazendas cadastradas.

### Fazenda

Representa uma propriedade rural monitorada.

### Sensor

Equipamento responsável pela coleta de dados ambientais.

### Medição

Registra os valores coletados pelos sensores.

### Alerta

Notificações geradas a partir de eventos detectados na fazenda.

---

## Relacionamento das Tabelas

* Usuário → Fazenda (1:N)
* Fazenda → Sensor (1:N)
* Fazenda → Alerta (1:N)
* Sensor → Medição (1:N)

A solução possui mais de duas tabelas relacionadas, atendendo aos requisitos da atividade.

---

## Arquitetura da Solução

Usuário

↓

Internet

↓

Azure VM Linux (Ubuntu)

↓

Docker Compose

├── agrosphere-app-rm563485

│ └── Spring Boot API

│ └── Swagger

│

└── agrosphere-h2-rm563485

└── Banco H2

└── Volume Docker h2-data

---

## Desenho da Arquitetura em nuvem

https://i.ibb.co/R47Lt1Xm/Arquitetura-Nuvem.png

## Containers Utilizados

### Container da Aplicação

agrosphere-app-rm563485

Características:

* Imagem personalizada construída através de Dockerfile
* Usuário não privilegiado (agrouser)
* Diretório de trabalho definido (/app)
* Variável de ambiente configurada
* Porta 8080 exposta
* Executa na mesma rede do banco

### Container do Banco

agrosphere-h2-rm563485

Características:

* Banco H2 executando em container independente
* Volume nomeado para persistência
* Variável de ambiente H2_OPTIONS
* Porta 1521 exposta
* Porta 81 exposta para console H2
* Executa na mesma rede da aplicação

---

## Swagger

http://IP_DA_VM:8080/swagger-ui/index.html

---

## Console H2

http://IP_DA_VM:81

---

# How To - Execução da Solução

## 1. Clonar o Projeto

git clone https://github.com/Felipesgh/AgroSphere-Cloud.git

cd agrosphere

---

## 2. Executar os Containers

docker compose up -d --build

---

## 3. Verificar Containers

docker ps

---

## 4. Visualizar Logs

docker logs agrosphere-app-rm563485

docker logs agrosphere-h2-rm563485

---

## 5. Acessar Swagger

http://IP_VM:8080/swagger-ui/index.html

---

## 6. Acessar Console H2

http://IP_VM:81

URL JDBC:

jdbc:h2:tcp://agrosphere-h2-rm563485:1521//opt/h2-data/agrosphere

Usuário: sa

Senha: (vazia)

---

## 7. Parar os Containers

Para teste de percistecia: docker compose down

---

## Persistência de Dados

A persistência é garantida através do volume Docker nomeado: h2-data

Mesmo após reinicialização dos containers, os dados permanecem armazenados.

---

## Execução em Background

Os containers são executados em segundo plano utilizando:

docker compose up -d

---

## Usuário Não Privilegiado

A aplicação executa utilizando o usuário: agrouser

---

## Azure CLI Script

Arquivo:

azure.sh

Responsável pela criação automática da infraestrutura na Microsoft Azure:

* Resource Group
* Máquina Virtual Linux
* Instalação Docker
* Instalação Docker Compose
* Liberação de portas
* Preparação do ambiente

---

## Integrantes

Felipe Garcia - RM563485

Aguinel Junior - RM564857

Henrique Gonçalves - RM562086

Leonardo Saavedra - RM562229

Vitor Mendes - RM565376
