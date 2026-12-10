# Olist E-commerce Data Analysis

## Project Overview

**SQL | PostgreSQL | Power BI | Data Analytics**

[English](#english) | [Русский](#русский)

---

## English

This project focuses on analyzing e-commerce data from the Brazilian Olist marketplace.

The goal is to identify sales trends, evaluate customer behavior, analyze product category performance, and assess delivery efficiency using SQL and Power BI.

## Tools & Technologies

- **PostgreSQL** — data storage and SQL analysis
- **DBeaver** — database management
- **Power BI** — interactive dashboards and data visualization
- **DAX** — calculated measures and columns

## Database Structure

The project uses five tables:

- `customers`
- `orders`
- `order_items`
- `products`
- `category_translation`

The tables are connected through primary and foreign key relationships.

## SQL Analysis

The analysis covers:

- Data validation and database structure
- Monthly revenue and order trends
- Product category performance
- Customer behavior and repeat purchases
- Delivery performance and delays
- Advanced SQL using CTEs and window functions (`RANK`, `LAG`, `ROW_NUMBER`)

## Power BI Dashboard

The interactive report consists of three pages:

1. **Sales Overview** — revenue, number of orders, average order value, monthly trends, and top product categories.
2. **Customers** — customer distribution by state, order statuses, and repeat vs. one-time buyers.
3. **Logistics** — average delivery time, on-time delivery rate, late orders, and average delivery delay.

## Key Findings

- Total delivered revenue: approximately **R$ 13.22 million**.
- Delivered orders: **96,478**.
- Average order value: **R$ 137.04**.
- Total unique customers: **96,096**.
- Repeat customers: **2,997 (3.12%)**.
- Average delivery time: **12.56 days**.
- On-time delivery rate: **91.89%**.
- Late orders: **7,826**.
- Average delivery delay: **9.55 days**.

## Repository Structure

```text
olist-ecommerce-analysis/
├── sql/
│   ├── README.md
│   ├── 01_data_validation.sql
│   ├── 02_sales_analysis.sql
│   ├── 03_category_analysis.sql
│   ├── 04_customer_analysis.sql
│   ├── 05_logistics_analysis.sql
│   └── 06_advanced_sql.sql
├── data/
│   ├── README.md
│   ├── monthly_revenue.csv
│   ├── monthly_orders_aov.csv
│   └── category_analysis.csv
├── powerbi/
│   ├── README.md
│   └── Olist_Ecommerce_Analysis.pbix
├── images/
│   ├── README.md
│   ├── sales_overview.png
│   ├── customers.png
│   └── logistics.png
└── README.md
```

## Project Objective

This project demonstrates practical skills in relational databases, SQL querying, data analysis, and business intelligence reporting.



## Русский

### О проекте

Проект посвящён анализу данных бразильского маркетплейса Olist.

Цель — исследовать динамику продаж, поведение покупателей, эффективность товарных категорий и качество логистики с использованием PostgreSQL, SQL и Power BI.

### Инструменты

- **PostgreSQL** — хранение и обработка данных.
- **DBeaver** — управление базой данных и выполнение SQL-запросов.
- **Power BI** — создание интерактивных дашбордов.
- **DAX** — создание вычисляемых показателей и столбцов.

### Структура базы данных

Используются пять таблиц:

- `customers` — информация о покупателях.
- `orders` — информация о заказах.
- `order_items` — состав заказов.
- `products` — информация о товарах.
- `category_translation` — перевод названий категорий товаров.

### Проведённый анализ

- Проверка качества данных и структуры базы.
- Анализ месячной выручки и количества заказов.
- Рейтинг товарных категорий по выручке.
- Анализ клиентской базы и повторных покупок.
- Оценка сроков доставки и опозданий.
- Применение CTE и оконных функций `RANK`, `LAG`, `ROW_NUMBER`.

### Power BI Dashboard

Отчёт состоит из трёх страниц:

1. **Продажи** — выручка, количество заказов, средний чек, динамика продаж и наиболее прибыльные категории.
2. **Клиенты** — распределение покупателей по штатам, статусы заказов, повторные и разовые покупатели.
3. **Логистика** — среднее время доставки, доля своевременных доставок, количество опоздавших заказов и средняя задержка.

### Ключевые результаты

- Выручка по доставленным заказам — около **13,22 млн R$**.
- Количество доставленных заказов — **96 478**.
- Средний чек — **137,04 R$**.
- Уникальных покупателей — **96 096**.
- Повторных покупателей — **2 997 (3,12%)**.
- Среднее время доставки — **12,56 дня**.
- Доля доставленных вовремя заказов — **91,89%**.
- Опоздавших заказов — **7 826**.
- Средняя задержка — **9,55 дня**.

### Цель проекта

Продемонстрировать практические навыки работы с реляционными базами данных, SQL, анализа данных и создания BI-отчётов.
