# Cloud Lab 8 Submission — Cost Estimation

Copy this template to `cc-lab-YOUR_ID/lab8/README.md` in your own repository. Follow [the instructions](lab8-instruction.md). Put your screenshots in `lab8/images/` and your CSV export in `lab8/estimate.csv`.

- **Student name:** MANY Vinato
- **Student ID:** e20210816
- **Date completed:** 25 December 2026
- **Public estimate link:** <[paste the link from the Share dialog here](https://calculator.aws/#/estimate?id=519ae083efe12899090e85f8969fb70bf451fdff)>
- **CSV export:** [estimate.csv](estimate.csv)

---

## 1. Services added

![My Estimate with three services](images/01-services-added.png)

## 2. Load balancer configuration

![Elastic Load Balancing configuration](images/02-load-balancer.png)

## 3. EC2 configuration

![EC2 configuration](images/03-ec2.png)

## 4. Cost summary

![Estimate summary](images/04-summary.png)

| Service | Monthly cost (USD) | 12-month cost (USD) |
|---|---:|---:|
| Elastic Load Balancing | 51.47 | 617.64 |
| Amazon EC2 | 32.19 | 386.28 |
| Amazon RDS for MySQL | 285.07 | 3420.84 |
| **Total** | 368.73 | 4424.76 |

## 5. CSV export

![CSV export](images/05-csv-export.png)

## 6. Shared link

![Share dialog](images/06-share-link.png)

---

## Questions

1. Which service costs the most in your estimate? Give one reason from its configuration.

**Answer**: RDS costs the most at 285.07$/month. It uses a Multi-AZ Ddeployment, which adds a standby database instance in another Availability Zone.

2. Change the RDS deployment from **Multi-AZ** to **Single-AZ** (do not save it in your shared estimate). How does the RDS cost change, and what do you lose by choosing Single-AZ?

**Answer**: RDS cost changes from 285.07$ to 143$ per month. You will lose standby in another Availability Zone and automatic failover.

3. The EC2 workload uses **Daily spike traffic** (1 instance, 2 at peak). Why is this cheaper than running 2 instances all the time?

**Answer**: You pay for one EC2 all dad and the second only during peak hours. That uses fewer billable instance-hours than running both 24/7.

4. Why is it useful to estimate the cost of an architecture **before** deploying it?

**Answer**: Estimating first helps you check whether the design fits your budget and compare cheaper alternatives before you start paying for resources.


## AI note (optional)

One suggestion an AI tool gave you and how you checked it.
