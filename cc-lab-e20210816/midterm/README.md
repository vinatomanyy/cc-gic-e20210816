# Midterm Practical Exam — Variant 11 (Two-Tier Canteen Menu: Web Server and Private RDS)

- **Student name:** MANY Vinato
- **Student ID:** e20210816
- **Learner Lab user name:** MANY_Vinato
- **Date completed:** 4 December 2026

## 1. VPC, Route Tables & DB Subnet Group
![shop-vpc subnets and the private route table](images/01-shop-vpc-db-routes.png)

## 2. Security Group Chaining
![shopdb-sg allows 3306 from shopweb-sg only](images/02-shopdb-sg-inbound.png)

## 3. Private RDS MySQL
![shop-db connectivity](images/03-shop-db-connectivity.png)
![shop-db configuration](images/04-shop-db-configuration.png)
![Endpoint resolves to a private address](images/05-endpoint-private-dns.png)

## 4. Locked Credentials
![db.cnf root-only and the query](images/06-credentials-locked.png)

## 5. Menu Page from the Database
![menu.html with 4 dishes](images/07-menu-page.png)
![5th dish appears after re-rendering](images/08-new-dish-live.png)

## 6. README Question
**Why shop-web can reach 10.85.x.x and your laptop cannot (1–3 sentences):**

**Answer**: shop-web can connect because it's inside shop-vpc, where 10.85.22.99 is reachable through the local route and shopdb-sg allows port 3306 from shopweb-sg. My laptop can't, because private 10.x addresses can't routed over the internet, the DB subnets have no internet gateway route, and shopdb-sg blocks any source that isn't shopweb-sg.

## Clean-Up Confirmation
- [x] `shop-db` (no final snapshot), `shop-web`, `shop-db-subnets`, `shopdb-sg`, `shopweb-sg`, `shop-igw`, and `shop-vpc` deleted.
