# GoRest Karate API Test Assessment

This Java 17, Maven, and Karate project implements the two API scenarios from Section 2 of the QA Engineer assessment. Maven is included through the Maven Wrapper, so a separate Maven installation is not required.

## Test coverage

1. `POST /public/v2/users`
   - Generates a random employee name and email with Datafaker.
   - Creates a user with name, gender, email, and status.
   - Verifies HTTP status `201`.
   - Verifies the returned `id` is numeric.
   - Verifies the response fields match the submitted employee.
2. `GET /public/v2/users?page=1&per_page=1`
   - Verifies HTTP status `200`.
   - Verifies one first-page entry is returned.
   - Verifies its status is either `active` or `inactive`.

## Prerequisites

- JDK 17 or newer
- Internet access on the first run to download Maven and project dependencies
- A GoRest access token from <https://gorest.co.in/my-account/access-tokens>

Check Java before running:

```powershell
java -version
```

## Run on Windows PowerShell

Open PowerShell in the project folder:

```powershell
cd C:\Users\....\Documents\aeon_karate_api
```

### Option 1: Pass the token when running

```powershell
.\run-tests.ps1 -Token "YOUR_GOREST_TOKEN"
```

### Option 2: Use a local token file

Create a file named `.gorest-token` in the project root and place only the token inside it. Then run:

```powershell
.\run-tests.ps1
```

The `.gorest-token` file is ignored by Git. Do not include it when sharing or submitting the project.

### Option 3: Use an environment variable

```powershell
$env:GOREST_TOKEN = "YOUR_GOREST_TOKEN"
.\mvnw.cmd clean test
```

## Run on macOS or Linux

```bash
export GOREST_TOKEN="YOUR_GOREST_TOKEN"
./mvnw clean test
```

## Test results

When `run-tests.ps1` completes successfully, the Karate HTML report opens automatically in the default browser.

Reports are also available at:

- Karate HTML: `target/karate-reports/karate-summary.html`
- JUnit results: `target/surefire-reports/`

## Open in an IDE

Open this folder as a Maven project in IntelliJ IDEA, Eclipse, or VS Code. To execute from the IDE, set the `GOREST_TOKEN` environment variable in the run configuration and run `GoRestTest.java`.

## Main files

- `src/test/java/gorest/users.feature` - API scenarios and assertions
- `src/test/java/gorest/GoRestTest.java` - Karate/JUnit runner
- `src/test/java/karate-config.js` - base URL and token configuration
- `pom.xml` - Maven dependencies and build configuration
- `run-tests.ps1` - Windows test runner that opens the report automatically
