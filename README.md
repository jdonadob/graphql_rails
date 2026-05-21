# GraphQL Rails API

API desarrollada con Ruby on Rails y GraphQL para la gestión de productos utilizando operaciones CRUD a través de consultas y mutaciones GraphQL.

## Tecnologías utilizadas

- Ruby on Rails
- GraphQL
- PostgreSQL
- Active Record

## Características

- API GraphQL basada en `graphql-ruby`
- Operaciones CRUD para productos
- Mutaciones para creación, actualización y eliminación
- Manejo centralizado de errores
- Arquitectura basada en servicios

---

# Instalación

## Clonar el repositorio

```bash
git clone https://github.com/jdonadob/graphql_rails.git
cd graphql_rails
```

## Instalar dependencias

```bash
bundle install
```

## Configurar la base de datos

Editar el archivo:

```bash
config/database.yml
```

Crear y migrar la base de datos:

```bash
rails db:create
rails db:migrate
```

## Ejecutar el servidor

```bash
rails server
```

La aplicación estará disponible en:

```text
http://localhost:3000
```

---

# Estructura del proyecto

```text
app/
├── graphql/
│   ├── mutations/
│   ├── queries/
│   ├── types/
│   └── schema.rb
│
├── models/
├── services/
└── controllers/
```

---

# Modelo Product

Ejemplo de entidad utilizada:

```ruby
Product
- id
- name
- description
- price
- created_at
- updated_at
```

---

# Consultas GraphQL

## Obtener todos los productos

```graphql
query {
  products {
    id
    name
    description
    price
  }
}
```

## Obtener un producto por ID

```graphql
query {
  product(id: 1) {
    id
    name
    description
    price
  }
}
```

---

# Mutaciones

## Crear producto

```graphql
mutation {
  createProduct(
    input: {
      name: "Laptop"
      description: "Laptop gamer"
      price: 2500
    }
  ) {
    product {
      id
      name
      description
      price
    }
    errors
  }
}
```

## Actualizar producto

```graphql
mutation {
  updateProduct(
    input: {
      id: 1
      name: "Laptop Actualizada"
      price: 3000
    }
  ) {
    product {
      id
      name
      price
    }
    errors
  }
}
```

## Eliminar producto

```graphql
mutation {
  deleteProduct(input: { id: 1 }) {
    success
    errors
  }
}
```

---

# Manejo de errores

La aplicación implementa manejo global de excepciones para:

- `ActiveRecord::RecordNotFound`
- `ActiveRecord::RecordInvalid`
- Errores internos del servidor

Ejemplo de respuesta:

```json
{
  "errors": [
    "Product not found"
  ]
}
```

---

# Arquitectura

El proyecto implementa una arquitectura basada en separación de responsabilidades:

- **Resolvers / Queries** → Consultas GraphQL
- **Mutations** → Operaciones de escritura
- **Services** → Lógica de negocio
- **Models** → Persistencia de datos
- **Schema** → Punto central de GraphQL

---

# Próximas mejoras

- Autenticación JWT
- Paginación
- Filtros y búsqueda
- Autorización por roles
- Docker / Podman
- Tests automatizados
- CI/CD

---

# Referencias

- GraphQL Official Documentation
- graphql-ruby
- Ruby on Rails Guides

---

# Autor

Johan Donado

- GitHub: https://github.com/jdonadob
