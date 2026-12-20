
# Enterprise CI/CD Pipeline with Jenkins, Maven and SonarQube

## 1. Project Overview

This project demonstrates an enterprise-style Continuous Integration (CI) pipeline built locally using Jenkins, Maven, Java 21, JUnit 5, and SonarQube.

The objective is to automate the software integration lifecycle, including:

- Source code checkout from GitHub.
- Java application compilation.
- Automated unit testing.
- Static code analysis.
- Quality Gate enforcement.
- Application packaging and artifact verification.
- Automated JUnit test report publishing in Jenkins.

The initial implementation runs locally using Docker and Jenkins. No AWS resources are deployed.

## 2. Architecture

GitHub Repository
       |
       v
Jenkins Pipeline
       |
       v

1. Checkout
       |
       v
2. Build, Test & Coverage
   Maven: mvn clean verify
   JUnit 5 + JaCoCo
       |
       v
3. SonarQube Analysis
   Static Code Analysis
   JaCoCo XML Report Import
       |
       v
4. Quality Gate
       |
       +------ PASSED ------+
       |                    |
       |                  FAILED
       v                    |
5. Package Verification    v
       |               Pipeline Stops
       v
Executable JAR

## 3. Technology Stack

| Technology | Purpose |
| --- | --- |
| Jenkins | CI/CD pipeline orchestration |
| Docker | Container runtime |
| Java 21 | Application development |
| Maven 3.10.2 | Build automation |
| JUnit 5 | Automated unit testing |
| Maven Surefire | Test execution and XML report generation |
| JaCoCo 0.8.14 | Code coverage measurement |
| SonarQube Community | Static code analysis and Quality Gate |
| PostgreSQL 16 | SonarQube database |
| GitHub | Source code management |
| Git | Version control |

## 4. Jenkins Pipeline Stages

The Jenkins pipeline contains five stages defined in the Jenkinsfile.

### Stage 1 — Checkout

Retrieves the source code from the GitHub repository.

```groovy
checkout scm
```

### Stage 2 — Build, Test & Coverage

Compiles the application, executes automated tests, generates the JaCoCo coverage report, and packages the application.

```bash
mvn clean verify
```

This stage uses:

- Maven Compiler Plugin to compile the Java application.
- JUnit 5 to execute automated unit tests.
- Maven Surefire to generate XML test reports.
- JaCoCo to measure code coverage and generate an XML report.

### Stage 3 — SonarQube Analysis

Performs static code analysis and imports the JaCoCo XML coverage report.

```bash
mvn org.sonarsource.scanner.maven:sonar-maven-plugin:5.5.0.6356:sonar \
-Dsonar.projectKey=Enterprise-CI-CD-App \
-Dsonar.coverage.jacoco.xmlReportPaths=target/site/jacoco/jacoco.xml
```

SonarQube evaluates code quality, security, reliability, maintainability, and test coverage.

### Stage 4 — Quality Gate

Jenkins waits for the SonarQube Quality Gate result.

```groovy
def qualityGate = waitForQualityGate()

if (qualityGate.status != 'OK') {
    error 'Pipeline stopped: Quality Gate failed!'
}
```

If the Quality Gate fails, the pipeline stops before package verification.

### Stage 5 — Package Verification

Verifies that Maven generated the expected application JAR.

```bash
ls -lh target/enterprise-cicd-app-1.0.0.jar
```

The JAR is generated during the `mvn clean verify` lifecycle.


## 5. Automated Test Report Publishing

JUnit reports are automatically published through Jenkins Declarative Pipeline post-actions.

```groovy
post {
    success {
        echo 'CI Pipeline completed successfully!'
    }

    failure {
        echo 'CI Pipeline failed. Check the logs.'
    }

    always {
        dir('labs/jenkins-lab') {
            junit 'target/surefire-reports/TEST-*.xml'
        }

        echo 'Pipeline execution finished.'
    }
}
```

### Why JUnit Publishing Matters

- Provides test results directly in the Jenkins interface.
- Displays passed, failed, and skipped tests.
- Supports multiple XML test reports.
- Preserves test visibility when a later pipeline stage fails, provided the reports were generated.

JUnit publishing does not execute tests. Maven Surefire executes the tests and generates the reports.

### Code Coverage with JaCoCo

JaCoCo measures how much of the application code is executed during automated tests.

The Maven JaCoCo plugin generates the coverage reports during the `verify` phase.

Generated reports:

- `target/jacoco.exec` — raw execution data.
- `target/site/jacoco/index.html` — human-readable HTML coverage report.
- `target/site/jacoco/jacoco.xml` — XML report imported by SonarQube.
- `target/site/jacoco/jacoco.csv` — coverage data in CSV format.

#### Local Coverage Results

The local Maven validation reported:

| Metric | Result |
| --- | ---: |
| Instruction Coverage | 66.67% |
| Line Coverage | 75.00% |
| Method Coverage | 66.67% |
| Branch Coverage | No branches measured |

SonarQube successfully imported the JaCoCo XML report and displayed 75.0% code coverage.

Instruction coverage and line coverage are different metrics. A single source-code line can generate multiple bytecode instructions, so their percentages may differ.

Branch coverage is not applicable to the current application because no branches were measured.

## 6. Build Results and Validation

### Initial Successful Execution

- Jenkins Job: `enterprise-cicd-pipeline`
- Build Number: `#1`
- GitHub Revision: `c51e1e1`
- Build Status: `SUCCESS`
- Maven Result: `BUILD SUCCESS`
- Generated Artifact: `enterprise-cicd-app-1.0.0.jar`
- Artifact Size: approximately 2.5 KB
- Execution Time: approximately 1 minute 3 seconds

### Latest Validated Execution

- Jenkins Job: `enterprise-cicd-pipeline`
- Build Number: `#11`
- Build Status: `SUCCESS`
- Git Revision: `d144012`
- Maven Build, Testing & Coverage: `SUCCESS`
- SonarQube Analysis: `SUCCESS`
- SonarQube Quality Gate: `OK`
- SonarQube Code Coverage: `75.0%`
- Security Rating: `A`
- Reliability Rating: `A`
- Maintainability Rating: `A`
- JAR Artifact: `enterprise-cicd-app-1.0.0.jar`
- Artifact Size: approximately 2.6 KB
- Artifact Transfer: `stash / unstash SUCCESS`
- Docker Agent: `docker-agent`
- Docker Image: `enterprise-cicd-app:build-11`
- Docker Build: `SUCCESS`
- Docker Smoke Test: `PASSED`
- Container Output: `Hello from our Enterprise CI/CD Pipeline!`
- Final Pipeline: `SUCCESS`

Build #11 successfully completed the complete local CI/CD workflow,
including Java compilation, automated testing, SonarQube quality
validation, Docker image construction, and container smoke testing.

## 7. Artifact Location

```text
labs/jenkins-lab/target/enterprise-cicd-app-1.0.0.jar
```

The `target/` directory is excluded from Git using `.gitignore`.

## 8. Repository Structure

```text
labs/jenkins-lab/
├── .gitignore
├── Jenkinsfile
├── pom.xml
├── README.md
├── evidence/
├── src/
│   ├── main/java/com/company/app/
│   │   └── App.java
│   └── test/java/com/company/app/
│       └── AppTest.java
└── target/
```

## 9. Security and Cost Considerations

- Jenkins runs locally using Docker.
- Jenkins is accessed through localhost.
- SonarQube and its database run in local Docker containers.
- No AWS resources were deployed for this phase.
- Jenkins credentials and private SSH keys are not stored in the repository.
- AWS integration will require a separate cost review and explicit approval.

## 10. Lessons Learned

This project provided practical experience with:

- Jenkins Declarative Pipeline syntax.
- GitHub source code integration.
- Maven build lifecycle.
- Automated Java unit testing.
- Maven Surefire reports.
- SonarQube static code analysis.
- Quality Gate enforcement.
- Jenkins post-build actions.
- JUnit report publishing.
- Git staging, commits, and remote repository management.

## 11. Next Improvements

Planned improvements include:

1. Add more Java unit tests.
2. Introduce controlled test failure scenarios for troubleshooting practice.
3. Build and validate Docker images.
4. Integrate Prometheus and Grafana for monitoring.
5. Introduce deployment automation.
6. Explore AWS EC2 and CloudWatch after cost estimation and explicit approval.

## 12. Conclusion

This project demonstrates a functional local enterprise-style CI/CD pipeline using Jenkins, Maven, Java, JUnit 5, and SonarQube.

The pipeline successfully automates source code checkout, compilation, testing, static analysis, Quality Gate enforcement, packaging, and JUnit report publishing.

The implementation provides a foundation for future DevOps automation, monitoring, and cloud deployment projects.

## 12. Evidence and Screenshots

### CI/CD Pipeline Architecture

![Enterprise CI/CD Pipeline](evidence/enterprise-cicd-pipeline.png)

### Jenkins Build #11

![Jenkins Build 11 Success](evidence/jenkins-build-11-success.png)

### SonarQube Quality Gate

![SonarQube Quality Gate Passed](evidence/sonarqube-quality-gate-ok.png)

### Docker Build and Smoke Test

![Docker Build Smoke Test](evidence/docker-build-smoke-test-build-11.png)

### Additional Build Evidence

![Jenkins Console Success](evidence/jenkins-console-success.png)

![Maven Artifact Success](evidence/maven-artifact-success.png)
