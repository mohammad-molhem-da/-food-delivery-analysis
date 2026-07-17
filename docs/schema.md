# Database Schema — Food Delivery Analysis

This database consists of 5 tables: `customers`, `restaurants`, `menu_items`, `orders`, and `order_items`.

---

## 1. customers

One row represents one customer registered in the system.

| Column | Description |
|---|---|
| `customer_id` | ID of the customer (Primary Key) |
| `city` | City the customer belongs to |
| `signup_date` | Date the customer signed up in the system |

**Primary Key:** `customer_id`

---

## 2. restaurants

One row represents one restaurant registered in the system.

| Column | Description |
|---|---|
| `restaurant_id` | ID of the restaurant (Primary Key) |
| `cuisine` | Type of cuisine the restaurant offers |
| `city` | Location of the restaurant |
| `rating` | Rating of the restaurant (range: 3.0–5.0) |

**Primary Key:** `restaurant_id`

---

## 3. menu_items

One row represents one item offered by a restaurant.

| Column | Description |
|---|---|
| `item_id` | ID of the dish the restaurant offers (Primary Key) |
| `restaurant_id` | ID of the restaurant that offers the item |
| `price` | Price of a single item |

**Primary Key:** `item_id`

---

## 4. orders

One row represents one order placed in the system.

| Column | Description |
|---|---|
| `order_id` | ID of the order (Primary Key) |
| `customer_id` | ID of the customer who placed the order |
| `restaurant_id` | ID of the restaurant the order was placed from |
| `order_time` | Date and time the order was placed |
| `delivery_time` | Expected date and time the order should be delivered |
| `status` | Status of the order (Delivered, Late, or Cancelled) |

**Primary Key:** `order_id`

---

## 5. order_items

One row represents the details of a single item within an order.

| Column | Description |
|---|---|
| `order_id` | ID of the order |
| `item_id` | ID of the item ordered (dish) |
| `quantity` | Number of units of this item in the order |
| `price` | Price of a single unit of the item |

**Primary Key:** `(order_id, item_id)`

---

## Relationships

| Relationship | Type |
|---|---|
| `orders.customer_id` → `customers.customer_id` | One-to-Many |
| `orders.restaurant_id` → `restaurants.restaurant_id` | One-to-Many |
| `menu_items.restaurant_id` → `restaurants.restaurant_id` | One-to-Many |
| `order_items.order_id` → `orders.order_id` | One-to-Many |
| `order_items.item_id` → `menu_items.item_id` | One-to-Many |

**Note:** `orders` and `menu_items` have a Many-to-Many relationship overall (one order can contain many items, one item can appear in many orders), resolved through the `order_items` junction table.
