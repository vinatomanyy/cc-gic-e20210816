# Cloud Lab 9 Submission — Amazon ECS

Copy this template to `cc-lab-YOUR_ID/lab9/README.md` in your own repository. Follow [the instructions](lab9-instruction.md). Put your screenshots in `lab9/images/` and your application files in `lab9/app/`.

- **Student name:** MANY Vinato
- **Student ID:** e20210816
- **Learner Lab user name:** MANY_Vinato
- **Build environment used:** EC2 instance
- **Date completed:** 27 December 2026

---

## 1. Image in ECR

![ECR repository with the latest image](images/01-ecr-image.png)

## 2. Target group health

![Two healthy targets](images/02-target-health.png)

## 3. ECS service

![ecs-demo-service with 2 running tasks](images/03-ecs-service.png)

## 4. Load balancer

![ecs-demo-alb details](images/04-load-balancer.png)

## 5–6. Application in two Availability Zones

![Zone us-east-1a](images/05-app-zone-a.png)

![Zone us-east-1b](images/06-app-zone-b.png)

## Application files

- [app/app.py](app/app.py)
- [app/Dockerfile](app/Dockerfile)

---

## Questions

1. Put these in the order they happen and say what each does: `docker push`, `docker build`, `docker login`, `docker tag`.

**Answer**:  First, docker login: Authenticate Docker to ECR. Second, docker build: Buiilds the image from the Dockerfile. Third, docker tag: Labels the image with ECR repo URI and tag. Lastly, docker push: Uploads the tagged image to ECR.

2. What is the difference between the ECR **repository**, the ECS **task definition**, a **task** and the ECS **service**?

**Answer**: ECR repo: Stores Docker images and their tags. ECS task difinition: A blueprint that tells ECS which image to run and what CPU, memory, and ports to use. ECS task: One running copy of the app created from task definition. ECS service: Keeps the desired number of tasks running and registers them with the load balancer.

3. `ecs-task-sg` allows port 5000 only from `alb-sg`. What would happen if you opened `http://<task-public-IP>:5000` directly in your browser? Why is this rule safer than allowing port 5000 from anywhere?

**Answer**: The request would time out because we set a security group to only allows traffic on port 5000. This is safer because internet users must go through the load balanceer and can't connect directly to the task.

4. Why must the target group use the target type **IP addresses** for Fargate tasks?

**Answer**: Each fargate task gets it own network interface and private IP. The load balancer needs an IP address target group so ECS can register each task's private IP and forward traffic to port 5000. An Instance target group expects EC2 instance IDs, which Fargate doesn't expost to you.

5. Stop one of the two tasks in the console (optional). What does the service do, and why?

**Answer**: ECS starts a replacement task and registers it with the load balancer. It does this because we set the desired service to 2.


## Problems and how I solved them (optional)

## AI note (optional)

One suggestion an AI tool gave you and how you checked it.

## Clean up

- [x] ECS service and cluster deleted.
- [x] Load balancer and target group deleted.
- [x] Cloud9 environment (or EC2 build instance) deleted.
- [x] ECR repository deleted.
- [x] Security groups `ecs-task-sg` and `alb-sg` deleted.
