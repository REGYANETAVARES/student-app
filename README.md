# 🎓 XYZ University — Student Records App
**Trabalho Prático — Optativa I (Computação em Nuvem)**  
IFGoiano Campus Morrinhos | Prof. Felipe Nunes Gaia | 2026

---

## 📋 Entregas

| # | Entrega | Status |
|---|---------|--------|
| 1 | Site com BD (Spring Boot + PostgreSQL + Thymeleaf) | ✅ |
| 2 | Docker Compose com volume persistente | ✅ |
| 3 | Kubernetes | 🔜 |
| 4 | Elasticidade (HPA) | 🔜 |

---

## 🏗️ Estrutura do Projeto

```
student-app/
├── src/
│   └── main/
│       ├── java/com/universidade/studentapp/
│       │   ├── StudentAppApplication.java   ← ponto de entrada
│       │   ├── controller/
│       │   │   ├── HomeController.java
│       │   │   └── StudentController.java   ← rotas CRUD
│       │   ├── model/
│       │   │   └── Student.java             ← entidade JPA
│       │   ├── repository/
│       │   │   └── StudentRepository.java   ← acesso ao BD
│       │   └── service/
│       │       └── StudentService.java      ← lógica de negócio
│       └── resources/
│           ├── application.properties       ← configurações
│           ├── static/css/style.css         ← estilos
│           └── templates/students/
│               ├── list.html                ← listagem
│               └── form.html                ← adicionar/editar
├── Dockerfile                               ← build multi-stage
├── docker-compose.yml                       ← Entrega 2
├── init.sql                                 ← dados iniciais
└── .dockerignore
```

---

## 🚀 Como Executar

### Pré-requisitos
- Docker Desktop instalado e em execução

### ▶️ Subir com Docker Compose (Entrega 2)

```bash
# 1. Entrar na pasta do projeto
cd student-app

# 2. Subir os containers (build automático)
docker compose up --build

# 3. Acessar no navegador
# http://localhost:8080
```

### ⏹️ Parar os containers

```bash
# Para e mantém os dados (volume preservado)
docker compose down

# Para e APAGA os dados (volume removido)
docker compose down -v
```

---

## 🗄️ Modelo de Dados

### Tabela: `students`

| Coluna   | Tipo         | Restrição       |
|----------|--------------|-----------------|
| id       | BIGSERIAL    | PRIMARY KEY     |
| name     | VARCHAR(100) | NOT NULL        |
| address  | VARCHAR(200) | NOT NULL        |
| city     | VARCHAR(100) | NOT NULL        |
| state    | VARCHAR(100) | NOT NULL        |
| email    | VARCHAR(150) | UNIQUE NOT NULL |
| phone    | VARCHAR(20)  | NOT NULL        |

---

## 🔗 Rotas da Aplicação

| Método | Rota                   | Descrição           |
|--------|------------------------|---------------------|
| GET    | /students              | Listar todos        |
| GET    | /students?search=nome  | Buscar por nome     |
| GET    | /students/new          | Formulário novo     |
| POST   | /students              | Salvar novo aluno   |
| GET    | /students/{id}/edit    | Formulário edição   |
| POST   | /students/{id}         | Atualizar aluno     |
| POST   | /students/{id}/delete  | Excluir aluno       |
| GET    | /actuator/health       | Health check        |

---

## 🐳 Serviços Docker

| Serviço | Imagem             | Porta | Função            |
|---------|--------------------|-------|-------------------|
| app     | (build local)      | 8080  | Spring Boot       |
| db      | postgres:15-alpine | 5432  | PostgreSQL        |

**Volume:** `postgres_data` → persiste os dados do banco
