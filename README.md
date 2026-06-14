# README

## Demo Data

To simplify testing and demonstration, I added a small Rake task that can generate sample links and visit data.

* Create demo records:
rails demo_data:seed COUNT=100

* Create a larger dataset:
rails demo_data:seed COUNT=1000

* Clear demo data:
rails demo_data:clear

* Reset tables and primary key sequences:
rails demo_data:reset

These tasks were added to make it easier to evaluate dashboard behavior, analytics counts, and scalability considerations without manually creating large amounts of data.

