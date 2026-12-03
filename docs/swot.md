# SWOT

| | |
|---|---|
| **Strengths** | **Weaknesses** |
| • Reliable ordering: one order per attempt, one payment per order, checked by 9 concurrency tests<br>• Rules enforced twice: in the service and in the database (status trigger, unique indexes, constraints)<br>• Three languages, phone layout, dark theme<br>• Group order with a split bill and nutrition information — not offered by the big apps<br>• 223 automated checks, numbered SQL migrations, Docker deployment | • Payment is a simulation; no bank or card provider<br>• One restaurant only; no courier role yet<br>• Password-reset links go to the server log, not by e-mail<br>• Free hosting sleeps after 15 minutes and the free database expires after 30 days<br>• No browser (UI) tests: one UI bug in the group order passed all API tests |
| **Opportunities** | **Threats** |
| • Other KBTU canteens and cafés could use the same system<br>• Pre-ordering for a time slot to reduce queues at lunch<br>• Nutrition information for sports and health programmes<br>• Mobile app or PWA on top of the same API | • Students already use Wolt, Glovo and Yandex Eda<br>• Handling real payments needs a provider contract and security audit<br>• Personal data (phone, address) requires compliance with data-protection law<br>• Low use outside lunch hours makes it hard to justify hosting costs |
