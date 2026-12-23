# Cloud Lab 7 Submission — API Gateway and DynamoDB

Copy this template to `cc-lab-YOUR_ID/lab7/README.md` in your own repository. Follow [the instructions](lab7-instruction.md). Put your screenshots in `lab7/images/` and your three scripts in `lab7/`.

- **Student name:** MANY Vinato
- **Student ID:** e20210816
- **Learner Lab user name:** MANY_Vinato
- **Date completed:** 23 December 2026

---

## 1. DynamoDB table

![Fruits table](images/01-dynamodb-table.png)

## 2. Table items

![Items in the Fruits table](images/02-dynamodb-items.png)

## 3. REST API resources

![API resources and methods](images/03-api-resources.png)

## 4. GET mapping template

![GET mapping template](images/04-get-mapping-template.png)

## 5. POST /fruit

![POST request](images/05-post-request.png)

## 6. GET /fruit/{name}

![GET request](images/06-get-request.png)

## 7. Stage and Invoke URL

![Stage v1](images/07-stage.png)

## Scripts

- [populate_table.py](populate_table.py)
- [get_fruit.py](get_fruit.py)
- [add_fruit.py](add_fruit.py)

---

## Questions

1. `Apple / Red` and `Apple / Green` are two separate items. Why does DynamoDB accept two items with the same `Name`?

**Answer**: Dynamo accepts both because Fruits's Name is the partition key and Color is the sort key.

2. Your API's `GET` method sends a `POST` request to DynamoDB. Explain why.

**Answer**: Client sends GET to retrieve a fruit. API Gateway uses POST to call DynamoDB's GetItem operation, which only read data.

3. What does a mapping template do? Use your GET template as the example: where does each value come from?

**Answer**: Mapping template converts the incoming GET request into JSON body that GetItem expects. TableName is hardcoded as Fruits. Key.Name.S comes from the URL path Apple in /fruit/Apple. Key.Color.S comes from the query string Red in ?color=Red.

4. What happened when you called `GET /fruit/Apple` **without** the `color` parameter? Why?

**Answer**: It returned an error because DynamoDB's GetItem needs both parts of the promary key: Name and Color. Without filtering color, the mapping template has no valid Color value, so DynamoDB reject the request.

5. This API has no server and no Lambda function. Name one advantage and one limit of integrating API Gateway directly with DynamoDB.

**Answer**: Advantage is API Gateway calls DynamoDB directly, so there's no server or Lambda code to maintain. Limit is Complex logic, such as checking several record before saving a fruit, is harder to implement with mapping templates alone.


## Problems and how I solved them (optional)

## AI note (optional)

One suggestion an AI tool gave you and how you checked it.

## Clean up

- [x] `FruitsAPI` deleted.
- [x] `Fruits` table deleted.
