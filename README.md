# 🛒 E-commerce API

API RESTful para gerenciamento de carrinho de compras, construída com Ruby on Rails, Sidekiq e Redis.

---

## 📋 Índice

- [Tecnologias](#-tecnologias)
- [Arquitetura](#-arquitetura)
- [Executando o projeto](#-executando-o-projeto)
  - [Com Docker](#com-docker-recomendado)
  - [Sem Docker](#sem-docker)
- [Endpoints](#-endpoints)
- [Jobs](#-jobs)
- [Testes](#-testes)
- [Linting](#-linting)

---

## 🛠 Tecnologias

| Ferramenta | Versão |
|---|---|
| Ruby | 3.3.1 |
| Rails | 7.1.3.2 |
| PostgreSQL | 16 |
| Redis | 7.0.15 |
| Sidekiq | 7.2.4 |

---

## 🏗 Arquitetura

```
app/
├── controllers/
│   ├── carts_controller.rb      # Gerenciamento do carrinho
│   └── products_controller.rb   # CRUD de produtos
├── models/
│   ├── concerns/
│   │   └── activity.rb          # Modulo AASM
│   ├── cart.rb                  # Carrinho com AASM (active/abandoned)
│   ├── cart_item.rb             # Itens do carrinho
│   └── product.rb               # Produto
├── jobs/
│   ├── mark_cart_as_abandoned_job.rb  # Marca carrinhos inativos (>3h)
│   └── remove_abandoned_carts_job.rb  # Remove carrinhos abandonados (>7d)
└── views/
    └── carts/
        └── show.json.jbuilder   # Serialização do carrinho
```

---

## 🚀 Executando o projeto

### Com Docker (recomendado)

**Pré-requisitos:** Docker 29.3+ com plugin Compose

```bash
# 1. Construir as imagens
docker compose build

# 2. Subir todos os serviços (app, Sidekiq, Redis, PostgreSQL)
docker compose up -d

# 3. Configurar o banco (apenas na primeira vez)
docker compose exec -e RAILS_ENV=test web bundle exec rails db:setup

# 4. Migrations (quando necessário)
docker compose exec -e RAILS_ENV=test web bundle exec rails db:migrate
```

### Sem Docker

**Pré-requisitos:** Ruby 3.3.1, Rails 7.1.3.2, PostgreSQL 16, Redis 7.0.15

```bash
# 1. Instalar dependências
bundle install

# 2. Configurar banco de dados
bundle exec rails db:setup

# 3. Iniciar o Redis (em um terminal separado)
redis-server

# 4. Iniciar o Sidekiq (em um terminal separado)
bundle exec sidekiq

# 5. Iniciar o servidor
bundle exec rails server
```

---

## 📡 Endpoints

### Produtos

| Método | Rota | Descrição |
|---|---|---|
| `GET` | `/products` | Lista todos os produtos |
| `GET` | `/products/:id` | Exibe um produto |
| `POST` | `/products` | Cria um produto |
| `DELETE` | `/products/:id` | Remove um produto |

**Payload para criação/atualização:**
```json
{
  "product": {
    "name": "Nome do produto",
    "price": 19.90
  }
}
```

---

### Carrinho

| Método | Rota | Descrição |
|---|---|---|
| `GET` | `/cart` | Exibe o carrinho atual da sessão |
| `POST` | `/cart` | Adiciona um produto ao carrinho |
| `POST` | `/cart/add_item` | Incrementa a quantidade de um produto |
| `DELETE` | `/cart/:product_id` | Remove um produto do carrinho |

> O carrinho é vinculado à sessão do usuário. Se não existir um carrinho para a sessão, um novo é criado automaticamente.

**Payload (POST /cart e POST /cart/add_item):**
```json
{
  "product_id": 345,
  "quantity": 2
}
```

**Response:**
```json
{
  "id": 789,
  "products": [
    {
      "id": 645,
      "name": "Nome do produto",
      "quantity": 2,
      "unit_price": 1.99,
      "total_price": 3.98
    }
  ],
  "total_price": 3.98
}
```

---

## ⚙️ Jobs

Os jobs são gerenciados pelo Sidekiq e executados automaticamente em intervalos configurados.

| Job | Gatilho | Ação |
|---|---|---|
| `MarkCartAsAbandonedJob` | A cada hora | Marca como `abandoned` carrinhos sem interação há mais de **3 horas** |
| `RemoveAbandonedCartsJob` | Uma vez ao dia | Remove carrinhos abandonados há mais de **7 dias** |

**Ciclo de vida do carrinho:**

```
active ──(sem interação >3h)──► abandoned ──(abandonado >7d)──► destruído
  ▲                                  │
  └──────────(nova interação)────────┘
```

---

## 🧪 Testes

A suíte de testes utiliza RSpec, FactoryBot e Shoulda Matchers.

```bash
# Com Docker
docker compose exec web bundle exec rspec

# Sem Docker
bundle exec rspec
```

**Cobertura:**

- `spec/models/` — validações, associations, scopes, métodos de instância
- `spec/requests/` — request specs com fluxo real de sessão
- `spec/routing/` — roteamento de todos os controllers
- `spec/views/` — serialização dos templates Jbuilder
- `spec/jobs/` — comportamento dos Sidekiq jobs

---

## 🔍 Linting

```bash
# Com Docker
docker compose exec web bundle exec rubocop

# Sem Docker
bundle exec rubocop
```