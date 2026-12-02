# Weavery

Weavery is a clothing storefront and inventory management application developed for the WGU Software Engineering Capstone.

Customers can browse and search products, filter results, manage a cart, complete Stripe sandbox checkout, and view their orders. Administrators can manage products, variants, and inventory and download a low-stock PDF report.

## Hosted Application

https://weavery.onrender.com

The application uses Stripe sandbox mode. No real payments are collected.

## Technologies

- Java 21 and Spring Boot
- Thymeleaf, HTML, CSS, and HTMX
- PostgreSQL and Spring Data JPA
- Spring Security and BCrypt password hashing
- JUnit, Mockito, and AssertJ
- Maven Wrapper
- Docker and Render

## Requirements

Install Java 21, PostgreSQL 17, and Git. IntelliJ IDEA is the development environment used for this project.

Docker Desktop is required to build the container locally. A separate Maven installation is not required because the project includes the Maven Wrapper.

## Access the Source Code

Clone the repository and check out the development branch:

```powershell
git clone https://gitlab.com/wgu-gitlab-environment/student-repos/wh1teh0rs3/d424-software-engineering-capstone.git
cd d424-software-engineering-capstone
git checkout working_branch
```

Open the project in IntelliJ IDEA, select Java 21 as the project SDK, and reload the Maven project.

## Database Setup

1. Start PostgreSQL and create a database named `weavery_db`.
2. Create a database login with permission to use the application tables and sequences.
3. Import `weavery-schema.sql` into the empty database using PostgreSQL's `psql` tool:

```powershell
psql -h localhost -p 5433 -U YOUR_DATABASE_USER -d weavery_db -f weavery-schema.sql
```

Replace the username and port with your local settings. PostgreSQL prompts for the password.

4. Load the demonstration catalog by opening `catalog/import-catalog.sql` in pgAdmin's Query Tool and executing the complete script.

The application validates the schema during startup; it does not automatically create the tables.

## Environment Variables

In IntelliJ, open **Run → Edit Configurations → WeaveryApplication → Environment variables** and configure:

| Variable | Description |
|---|---|
| `SPRING_DATASOURCE_URL` | JDBC database URL, such as `jdbc:postgresql://localhost:5433/weavery_db` |
| `SPRING_DATASOURCE_USERNAME` | Database username |
| `SPRING_DATASOURCE_PASSWORD` | Database password |
| `STRIPE_SECRET_KEY` | Stripe sandbox secret key |
| `APP_BASE_URL` | `http://localhost:8080` locally |
| `PORT` | Optional HTTP port; defaults to `8080` |

Do not commit credentials or API keys. The application does not automatically load a standalone `.env` file.

## Run Locally

Run the `WeaveryApplication` main class in IntelliJ after configuring the environment variables.

Open:

http://localhost:8080/products

Select **Log in → Create account** to register a customer account. Public registration creates a customer account, not an administrator account.

### Local Administrator Setup

After registering a dedicated demonstration account, an authorized database administrator can assign its role:

```sql
UPDATE public."Customer"
SET role = 'ADMIN'
WHERE email = 'your-demo-admin@example.com';
```

Replace the email with the account you registered, then sign out and log in again.

## Run Unit Tests

From the project root, run:

```powershell
.\mvnw.cmd "-Dtest=CustomerServiceTests,CartServiceTests" test
```

These classes contain three customer registration tests and seven shopping cart tests. They use mocks and do not require PostgreSQL or the web application to be running.

The separate `WeaveryApplicationTests` context test requires application configuration and database access.

## Sandbox Checkout

Use Stripe's test card `4242 4242 4242 4242`, a valid future expiration date, and any three-digit CVC.

Use test information only. After submitting payment, allow Stripe to return to Weavery so the application can verify payment and display the confirmation.

## Low Stock Report

Log in as an administrator and select **Admin → Low stock report**.

The report shows active product variants at or below their minimum stock level. It includes a title, generation timestamp, and inventory table. Select **Download PDF** to save and print it.

## Build with Docker

Start Docker Desktop and run:

```powershell
docker build -t weavery .
```

The multistage Dockerfile builds the application with Java 21 and packages the JAR into a Java runtime image. The Docker build skips tests, so run the unit tests separately before deployment.

## Deployment on Render

The hosted application uses a Render Docker web service and Render PostgreSQL in the Oregon region.

1. Restore the database schema and demonstration data into Render PostgreSQL.
2. Connect the Render web service to the GitLab repository's `working_branch`.
3. Select Docker as the runtime and use `./Dockerfile`.
4. Configure the database and Stripe environment variables in Render.
5. Set `APP_BASE_URL` to the service's actual public HTTPS URL.
6. Deploy and monitor the logs until the service is live.
7. Verify login, product browsing, cart operations, sandbox checkout, and PDF report generation.

Use Render's internal database hostname for connections between the hosted services.

## Maintaining the Application

Controllers, services, repositories, and model classes are under `src/main/java/weavery`.

HTML templates are under `src/main/resources/templates`. Stylesheets and product images are under `src/main/resources/static`.

Make changes on a development branch, run the relevant tests, and check the affected pages locally. Commit and push reviewed changes to `working_branch`, then monitor the Render deployment.

Routine application updates use the existing hosted database. Do not repeat the initial database restore for every deployment.

## Data Attribution

Product names, descriptions, colors, and images come from the H&M Personalized Fashion Recommendations dataset:

https://www.kaggle.com/competitions/h-and-m-personalized-fashion-recommendations/data

Prices, sizes, and inventory quantities are synthetic demonstration data. See `catalog/README.md` for import details.

Stripe sandbox testing instructions:

https://docs.stripe.com/testing

## Course Repository Notice

Keep this WGU course repository private and follow the course's restrictions on distributing or publicly posting solutions.