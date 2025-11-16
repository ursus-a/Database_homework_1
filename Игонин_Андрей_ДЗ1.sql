CREATE TYPE "genders" AS ENUM (
  'male',
  'female'
);

CREATE TABLE "Transactions" (
  "id" integer PRIMARY KEY,
  "product_id" integer,
  "customer_id" integer,
  "transaction_date" timestamp,
  "online_order" bool,
  "order_status" integer
);

CREATE TABLE "Products" (
  "id" integer PRIMARY KEY,
  "line_id" integer,
  "class_id" integer,
  "size_id" integer,
  "standard_cost" float
);

CREATE TABLE "Lines" (
  "id" integer PRIMARY KEY,
  "name" varchar
);

CREATE TABLE "Classes" (
  "id" integer PRIMARY KEY,
  "name" varchar
);

CREATE TABLE "Sizes" (
  "id" integer PRIMARY KEY,
  "name" varchar
);

CREATE TABLE "Order_states" (
  "id" integer PRIMARY KEY,
  "name" varchar
);

CREATE TABLE "Customers" (
  "id" integer PRIMARY KEY,
  "first_name" varchar,
  "last_name" varchar,
  "gender" genders,
  "DOB" date,
  "wealth_segment_id" integer,
  "job_title_id" integer,
  "job_industry_ctgry_id" integer,
  "address" varchar,
  "state_id" integer,
  "country_id" integer
);

CREATE TABLE "Wealth_segments" (
  "id" integer PRIMARY KEY,
  "name" varchar
);

CREATE TABLE "Job_titles" (
  "id" integer PRIMARY KEY,
  "name" varchar
);

CREATE TABLE "Job_industry_ctgries" (
  "id" integer PRIMARY KEY,
  "name" varchar
);

CREATE TABLE "States" (
  "id" integer PRIMARY KEY,
  "country_id" integer,
  "name" varchar
);

CREATE TABLE "Countries" (
  "id" integer PRIMARY KEY,
  "name" varchar
);

ALTER TABLE "Transactions" ADD CONSTRAINT "product_of_transaction" FOREIGN KEY ("product_id") REFERENCES "Products" ("id");

ALTER TABLE "Products" ADD FOREIGN KEY ("line_id") REFERENCES "Lines" ("id");

ALTER TABLE "Products" ADD FOREIGN KEY ("class_id") REFERENCES "Classes" ("id");

ALTER TABLE "Products" ADD FOREIGN KEY ("size_id") REFERENCES "Sizes" ("id");

ALTER TABLE "Transactions" ADD FOREIGN KEY ("order_status") REFERENCES "Order_states" ("id");

ALTER TABLE "Transactions" ADD CONSTRAINT "customer_of_transaction" FOREIGN KEY ("customer_id") REFERENCES "Customers" ("id");

ALTER TABLE "Customers" ADD FOREIGN KEY ("wealth_segment_id") REFERENCES "Wealth_segments" ("id");

ALTER TABLE "Customers" ADD FOREIGN KEY ("job_title_id") REFERENCES "Job_titles" ("id");

ALTER TABLE "Customers" ADD FOREIGN KEY ("job_industry_ctgry_id") REFERENCES "Job_industry_ctgries" ("id");

ALTER TABLE "Customers" ADD FOREIGN KEY ("state_id") REFERENCES "States" ("id");

ALTER TABLE "Customers" ADD FOREIGN KEY ("country_id") REFERENCES "Countries" ("id");

ALTER TABLE "States" ADD FOREIGN KEY ("country_id") REFERENCES "Countries" ("id");
