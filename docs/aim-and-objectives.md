# Aim and objectives

## Problem and users

Students and staff on a university campus order lunch from the canteen by phone or in a queue.
Orders get lost or duplicated, nobody knows when food will be ready, a group of friends has to work
out who owes what by hand, and the canteen has no reliable record of what was sold and paid. The users
are customers (students and staff), kitchen staff, the canteen accountant and a system administrator.

## Aim

Build a web system in which a customer can order and pay for a canteen meal online, and the kitchen,
the accountant and the administrator each handle their part of that order in one shared, reliable record.

## Objectives

Each objective can be checked in the running system or by an automated test.

1. **Ordering without duplicates.** A customer can register, choose dishes, pay through a simulated
   payment step and see the result; repeating the same request never creates a second order or a
   second payment (checked by the end-to-end and concurrency tests).
2. **Order status the kitchen controls.** The kitchen moves a paid order through Preparing → Ready →
   Delivered, only one step at a time, and delivery is closed only with the customer's four-digit code
   (enforced in the service and by a database trigger).
3. **Finding the right dish.** The menu can be searched by ingredient and filtered by calories, budget and
   labels (vegetarian, halal, nuts…), and every basket shows its calories and nutrients.
4. **Three languages and a phone layout.** Every page is available in English, Russian and Kazakh, and
   works on a 375 px phone screen.
5. **Control for staff.** The accountant sees reports by day, dish and customer with CSV export and a chart;
   the administrator manages the menu, users and roles, and sees a security journal with blocked
   addresses.
