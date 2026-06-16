CREATE TABLE IF NOT EXISTS EMPLOYEE(
EMPLOYEE_ID TEXT PRIMARY KEY,
NAME TEXT,
CITY TEXT,
SALARY INTEGER
);
INSERT INTO EMPLOYEE(EMPLOYEE_ID, NAME, CITY, SALARY)
VALUES
("5001","James Hoog","New York","14500"),
("5002","Nail Knite","Paris","12000"),
("5005","Pit Alex","London","10100"),
("5006","Mc Lyon","Paris","15000"),
("5007","Paul adam","Rome","10000"),
("5003","Lauson Hen","San Jose","13550");

CREATE TABLE IF NOT EXISTS Customer(
customer_id TEXT,
cust_name TEXT PRIMARY KEY,
city TEXT,
grade TEXT,
Employee_id TEXT
);
INSERT INTO Customer(customer_id,cust_name,city,grade,Employee_id)
VALUES
("3002","nick rimando","new york","100","5001"),
("3007","brad davis","new york","200","5001"),
("3005","graham zusi","california","200","5002"),
("3008","julian green","london","300","5002"),
("3004","fabian johnson","paris","300","5006"),
("3009","geoff cameron","berlin","100","5003");

CREATE TABLE IF NOT EXISTS Sales(
ord_no TEXT PRIMARY KEY,
purch_amt TEXT,
ord_date TEXT,
customer_id TEXT,
Employee_id TEXT
);
INSERT INTO Sales(ord_no,purch_amt,ord_date,customer_id,Employee_id)
VALUES
("70001","150.5","2012-10-05","3005","5002"),
("70009","270.65","2012-09-10","3001","5001"),
("70002","65.26","2012-10-05","3002","5003"),
("70004","110.5","2012-08-17","3009","5007"),
("70007","948.5","2012-09-10","3005","5005"),
("70005","2400.6","2012-07-27","3007","5006");

SELECT Customer.cust_name, Employee.name
FROM Customer
JOIN Employee ON Customer.Employee_id=Employee.Employee_id;

SELECT Sales.ord_no, Customer.cust_name, Sales.customer_id, Sales.Employee_id
FROM Sales
JOIN Customer ON Sales.customer_id=Customer.customer_id
JOIN Employee ON Sales.Employee_id=Employee.Employee_id
WHERE Customer.city <> Employee.city;

SELECT Sales.ord_no, Customer.cust_name
FROM Sales
JOIN Employee ON Sales.Employee_id=Employee.Employee_id
JOIN Customer ON Sales.customer_id=Customer.customer_id
WHERE Customer.grade IS NOT NULL;

SELECT EMPLOYEE.NAME, EMPLOYEE.SALARY
FROM EMPLOYEE
WHERE SALARY >= 11000;