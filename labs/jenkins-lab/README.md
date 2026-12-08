# Enterprise CI/CD Pipeline with Jenkins and Maven

## 1. Project Overview

This project demonstrates a local enterprise-style CI/CD pipeline using Jenkins, Maven, Java 21, and JUnit 5.

The objective is to automate source code checkout, compilation, testing, and packaging.

This first phase runs locally using Docker and Jenkins. No AWS resources are deployed.

## 2. Architecture

GitHub Repository
       |
       v
Jenkins Pipeline
       |
       v
Checkout Source Code
       |
       v
Maven Build
       |
       v
JUnit Automated Tests
       |
       v
Maven Package
       |
       v
Executable JAR Artifact

## 3. Technology Stack

| Technology | Purpose |
|---|---|
| Jenkins | CI/CD orchestration |
| Docker | Jenkins container runtime |
| Maven 3.10.2 | Java build automation |
| Java 21 | Application development |
| JUnit 5 | Automated testing |
| GitHub | Source code management |
| Git | Version control |

## 4. Pipeline Stages

1. **Checkout:** Retrieves source code from the GitHub master branch.
2. **Build:** Compiles the Java application using `mvn clean compile`.
3. **Test:** Executes automated tests using `mvn test`.
4. **Package Verification:** Packages the application and verifies the generated JAR.

## 5. Build Results

First successful Jenkins execution:

- Jenkins Job: `enterprise-cicd-pipeline`
- Build Number: `#1`
- GitHub Revision: `c51e1e1`
- Build Status: `SUCCESS`
- Maven Result: `BUILD SUCCESS`
- Generated Artifact: `enterprise-cicd-app-1.0.0.jar`
- Artifact Size: approximately 2.5 KB
- Execution Time: approximately 1 minute 3 seconds

## 6. Artifact Location

```text
labs/jenkins-lab/target/enterprise-cicd-app-1.0.0.jar
```

The `target/` directory is excluded from Git using `.gitignore`.

## 7. Repository Structure

```text
labs/jenkins-lab/
├── .gitignore
├── Jenkinsfile
├── pom.xml
├── README.md
└── src/
    ├── main/java/com/company/app/
    │   └── App.java
    └── test/java/com/company/app/
        └── AppTest.java
```

## 8. Security and Cost Considerations

- Jenkins is running locally in Docker.
- Jenkins web access is bound to localhost.
- No AWS resources were created for this phase.
- No AWS charges were incurred by this local pipeline exercise.
- Jenkins credentials and private SSH keys are not stored in the repository.

## 9. Next Improvements

- Integrate SonarQube for static code analysis.
- Add Docker image build and validation.
- Introduce automated quality gates.
- Extend the pipeline with deployment automation.
- Integrate AWS EC2 and CloudWatch only after cost review and explicit approval.

## 10. Conclusion

The first Jenkins CI pipeline executed successfully.

The project demonstrates automated source checkout, Java compilation, unit testing, and artifact packaging using Jenkins and Maven.
