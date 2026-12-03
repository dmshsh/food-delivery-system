# Competitor analysis

Three real services that people in Kazakhstan use to order food. Our system is a coursework prototype for
one canteen, so the comparison is about ideas, not about market size.

| Competitor | What they do well | Weak points | How we are different |
|---|---|---|---|
| **Wolt** | Large choice of restaurants, live courier tracking, polished mobile apps, clear delivery time | Delivery fee and service fee on every order; no built-in way to split one order between several people; the menu cannot be filtered by calories or nutrients | No delivery fee for a campus canteen; group order with the bill split per person while the cart is being built; dish search by calories, budget, ingredients and labels with a nutrition summary |
| **Glovo** | Food plus groceries and pharmacy in one app, promotions, many cities | Fees and surge pricing; support goes through a chat bot; the customer sees little about how the restaurant handles the order | Kitchen board and full status history (`order_events`) visible to staff; delivery is closed only with the customer's code; the accountant has reports and CSV for every order |
| **Yandex Eda** | Fast delivery in big cities, strong app, payment and bonus integration with other Yandex services | Bonus points tied to the Yandex ecosystem; restaurant staff tools are separate products; interface mainly in Russian | Bonus points earned and spent inside one restaurant's system; staff, accounting and admin tools in the same site; English, Russian and Kazakh on every page |

## What we take from them

- From Wolt: showing the order's progress step by step after checkout (`/orders/[id]`).
- From Glovo and Yandex Eda: bonus points as an incentive to order again, and repeat order from history.

## What we do not try to copy

Courier networks, many restaurants and real card payments. They need contracts and licences that a
coursework project does not have; payment stays a simulation.
