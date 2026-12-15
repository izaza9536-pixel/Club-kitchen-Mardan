# Club Kitchen Mardan — Food Ordering Page

A food-ordering front-end web page for **Club Kitchen Mardan**, built with plain HTML, CSS and JavaScript (no frameworks).

## Features

- Menu sections: Deals, Burgers, Pizza, Fried Chicken and Club Innovation
- Working cart — add items, change quantities, remove items
- Order form with order confirmation and order number
- Real pricing rules from the restaurant:
  - GST 10% on cash payment, 6% on online payment
  - Delivery Rs 15/km, counted both ways

## How to run

Open `index.html` in any browser. Everything (styles and scripts) is inside the single file, so no server or internet connection is needed.

## About

Built by Izaz Ahmad as a Human–Computer Interaction course project at Abdul Wali Khan University, Mardan. The menu and prices come from the restaurant's real menu.

## Backend

Orders are saved in a Supabase (PostgreSQL) database. The ordering page sends
each order to the `orders` table, and `admin.html` is a login-protected page
where the restaurant can see incoming orders and mark them done.
Row Level Security allows anyone to place an order, but only the logged-in
admin can read or update orders.

## Project files

- `index.html` — the food ordering page (front-end + order saving)
- `admin.html` — admin login page to view and complete orders
- `database.sql` — database table and security policies (Supabase SQL)
