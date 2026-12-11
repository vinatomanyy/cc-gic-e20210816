# Cloud Lab 6 Submission — S3 Events with AWS Lambda

Copy this template to `cc-lab-YOUR_ID/lab6/README.md` in your own repository. Follow [the instructions](lab6-instruction.md). Put your screenshots in `lab6/images/` and your function code in `lab6/lambda_function.py`.

- **Student name:** MANY Vinato
- **Student ID:** e20210816
- **Learner Lab user name:** MANY_Vinato
- **Bucket name:** my-bucket-5610953
- **Date completed:** 11 December 2026

---

## Files sorted by type

![Uploaded file moved into its type folder](images/01-s3-organized.png)

Which files did you upload, and which folders did the function create?

## CloudWatch logs

![CloudWatch log events](images/02-cloudwatch-logs.png)

## Function code

My function code is in [lambda_function.py](lambda_function.py).

---

## Questions

1. Describe, step by step, what happens from the moment you click **Upload** until the log line appears in CloudWatch. Name each AWS service involved.

**Answer**: I click Upload, and S3 stores the file. S3 sends a PUT event to Lambda, which runs the function using IAM role LabRole. The function copies the file into its type folder, deletes the original and counts the files of each type. Whatever it prints goes to CloudWatch Logs.

2. Why was the trigger limited to **PUT** events? What would happen with **All object create events**?

**Answer**: The function writes to the same bucket that triggers it. An upload is a PUT event, but the functionn's copy is a Copy event, so with PUT only the function runs just once per upload. With All object create events, the copy starts the function again.

3. The function uses `LabRole`. Which two permissions does this role need for the function to work?

**Answer**: The role needs S3 read and write access and permission to write to CloudWatch Logs.

4. You never started or stopped a server in this lab. Who runs your code, and what do you pay for?

**Answer**: AWS runs the code on servers it manages. That's what serverless means. I pay only for the number of requests and compute time. Nothing runs, and nothing is billed, while the function is idle.


## Problems and how I solved them (optional)

## AI note (optional)

One suggestion an AI tool gave you and how you checked it.

## Clean up

- [x] Lambda function deleted.
- [x] S3 bucket emptied and deleted.
