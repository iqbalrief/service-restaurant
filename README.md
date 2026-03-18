# 🍽️ Restaurant API

RESTful API untuk mengelola restaurant dan menu items, dibangun menggunakan Ruby on Rails.

---

## 🚀 Features

* CRUD Restaurant
* CRUD Menu Items
* Relationship (Restaurant has many Menu Items)
* Pagination
* Filter menu items by category
* API Key Authentication
* Seed Data
* Dockerized (easy setup)

---

## 🛠️ Tech Stack

* Ruby on Rails
* PostgreSQL
* Docker & Docker Compose

---

## ⚙️ Setup & Run (Docker)

### 1. Clone repository

```bash
git clone <your-repo-url>
cd service-restaurant
```

### 2. Setup environment

Buat file `.env`:

```env
POSTGRES_USER=your_user
POSTGRES_PASSWORD=your_password
POSTGRES_DB=your_db
DATABASE_URL=postgres://your_user:your_password@db:5432/your_db
API_KEY=your_api_key
```

---

### 3. Run aplikasi

```bash
docker-compose up --build
```

---

### 4. Akses API

```bash
http://localhost:3000
```

---

## 🔐 Authentication

Semua endpoint membutuhkan API Key di header:

```
X-API-KEY: secret123
```

---

## 📌 API Endpoints

### 🏪 Restaurants

| Method | Endpoint         | Description                     |
| ------ | ---------------- | ------------------------------- |
| GET    | /restaurants     | List restaurants (pagination)   |
| POST   | /restaurants     | Create restaurant               |
| GET    | /restaurants/:id | Get detail (include menu items) |
| PUT    | /restaurants/:id | Update restaurant               |
| DELETE | /restaurants/:id | Delete restaurant               |

---

### 🍽️ Menu Items

| Method | Endpoint                    | Description                           |
| ------ | --------------------------- | ------------------------------------- |
| GET    | /restaurants/:id/menu_items | List menu items (pagination + filter) |
| POST   | /restaurants/:id/menu_items | Add menu item                         |
| PUT    | /menu_items/:id             | Update menu item                      |
| DELETE | /menu_items/:id             | Delete menu item                      |

---

## 📊 Query Parameters

### Pagination

```
?page=1&per_page=5
```

### Filter

```
?category=main
```

---

## 🧪 Example Request

### Create Restaurant

```http
POST /restaurants
```

```json
{
  "restaurant": {
    "name": "Resto Enak",
    "address": "Jakarta",
    "phone": "08123456789",
    "opening_hours": "09:00 - 22:00"
  }
}
```

---

## 📦 Seed Data

Saat menjalankan Docker:

```bash
docker-compose up
```

Database akan otomatis:

* dibuat
* migrate
* di-seed

Berisi:

* 2 restaurants
* masing-masing 5 menu items

---

## 🧠 Design Decisions

* Menggunakan API Key sederhana untuk authentication
* Pagination menggunakan Kaminari
* Relasi: Restaurant `has_many` MenuItems
* Menggunakan Docker untuk mempermudah setup environment
* Response menggunakan JSON

---

## ⚠️ Notes

* Pastikan port `3000` dan `5432` tidak digunakan aplikasi lain
* Gunakan Postman untuk testing endpoint

---

## 👨‍💻 Author

Iqbal Arief
