# Karate DSL — Unified API Test Framework

> A single Karate DSL framework covering **functional API testing**, **contract validation**, and **performance benchmarking** — built and adopted org-wide at Blackhawk Network.  
> Eliminates framework sprawl by unifying REST, GraphQL, mock services, and performance tests under one DSL.

---

## What this shows

- Functional API testing with Karate DSL
- Contract validation using JSON Schema
- Performance benchmarking (Gatling integration via Karate)
- Data-driven testing with dynamic payloads
- CI/CD pipeline with GitHub Actions
- Allure reporting

---

## Tech stack

| Tool | Purpose |
|------|---------|
| Karate DSL | API functional + performance testing |
| Java 17 | Test runner |
| Maven | Build + dependency management |
| Gatling | Performance test execution via Karate |
| Allure | Reporting |
| GitHub Actions | CI/CD |

---

## Project structure

```
karate-api-demo/
├── src/test/
│   ├── java/api/
│   │   ├── ApiRunner.java          # JUnit5 parallel runner
│   │   └── PerformanceRunner.java  # Gatling performance runner
│   └── resources/api/
│       ├── common/
│       │   ├── auth.feature        # Reusable auth flow
│       │   └── setup.feature       # Global setup hooks
│       ├── users/
│       │   ├── users.feature       # Users API tests
│       │   └── users-schema.json   # JSON schema contract
│       ├── products/
│       │   ├── products.feature    # Products API tests
│       │   └── products-schema.json
│       └── karate-config.js        # Environment config
├── .github/workflows/
│   └── karate-ci.yml
└── pom.xml
```

---

## Quick start

```bash
# Run all API tests
mvn test

# Run specific feature
mvn test -Dkarate.options="classpath:api/users/users.feature"

# Run performance tests
mvn test -Dtest=PerformanceRunner

# Run against a specific environment
mvn test -Denv=staging
```

---

## Key patterns demonstrated

### Contract validation
```gherkin
* def response = call read('users.feature@getUser')
* match response == read('users-schema.json')
```

### Data-driven testing
```gherkin
Examples:
  | username   | status |
  | admin      | 200    |
  | guest      | 200    |
  | nonexistent| 404    |
```

### Reusable auth
```gherkin
* def authToken = call read('classpath:api/common/auth.feature')
* header Authorization = 'Bearer ' + authToken.token
```
