# MyWebsite – Java DevOps Portfolio

## Overview

MyWebsite is a personal portfolio web application developed using Java and Spring Boot to showcase my technical skills, software development experience, and hands-on DevOps and DevSecOps practices.

The project demonstrates the integration of Java application development with automated build, testing, code quality analysis, security scanning, artifact management, and continuous deployment.

The application is packaged as a Web Application Archive (WAR) and deployed to Apache Tomcat 11 running on an AWS EC2 instance.

## Technology Stack

### Application Development
- Java 21
- Spring Boot 4.1.2
- Maven
- HTML, CSS, and JavaScript
- Apache Tomcat 11

### DevOps and CI/CD
- Git and GitHub
- GitHub Actions
- YAML
- AWS EC2
- Self-hosted GitHub Actions Runner

### Code Quality and Security
- SonarQube – Static code analysis and quality gate
- JaCoCo – Code coverage reporting
- Trivy – Vulnerability and security scanning

### Artifact Management and Notifications
- Sonatype Nexus Repository – Build artifact storage and version management
- Slack – Pipeline notifications

## Application Architecture

The project follows a Maven-based Java application structure.

```text
MyWebsite/
│
├── .github/
│   └── workflows/
│       └── portfolio-ci-cd.yml
│
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/mywebsite/
│   │   │       └── MyWebsiteApplication.java
│   │   │
│   │   └── resources/
│   │       ├── application.properties
│   │       └── static/
│   │           ├── css/
│   │           ├── js/
│   │           └── images/
│   │
│   └── test/
│
├── pom.xml
└── README.md
```

## CI/CD Pipeline

GitHub Actions automates the application delivery process.

The pipeline is designed around the following stages:

1. **Source Code Checkout:** Retrieves the latest application code from GitHub.
2. **Java Setup:** Configures Java 21 for the build environment.
3. **Maven Build:** Compiles the application, resolves dependencies, and executes tests.
4. **Code Coverage:** Uses JaCoCo to generate code coverage reports.
5. **Code Quality Analysis:** Uses SonarQube to analyze code quality and enforce the configured quality gate.
6. **Security Scanning:** Uses Trivy to identify vulnerabilities in project dependencies and files.
7. **Artifact Upload:** Packages and uploads the generated WAR file.
8. **Nexus Repository:** Stores versioned application artifacts.
9. **Deployment:** Deploys the application to Apache Tomcat 11 on AWS EC2.
10. **Slack Notifications:** Provides pipeline success or failure notifications.

## Build and Run Locally

### Prerequisites

- Java 21
- Maven
- Git
- An IDE such as Visual Studio Code

### Clone the Repository

```bash
git clone https://github.com/sheriffagu/Website-portfolio.git
```

### Navigate to the Project

```bash
cd Website-portfolio
```

### Build the Application

```bash
mvn clean verify
```

### Generate the WAR File

The packaged application is generated at:

```text
target/MyWebsite.war
```

## Deployment Environment

The application is designed for deployment on:

- AWS EC2 – Cloud hosting infrastructure
- Ubuntu Linux – Server operating system
- Apache Tomcat 11 – Java application server
- GitHub Actions – Automated deployment orchestration

A self-hosted GitHub Actions runner allows deployment workflows to execute on the Tomcat EC2 environment.

## Project Objectives

This project demonstrates practical experience in:

- Java application development and packaging.
- Maven dependency and build management.
- CI/CD pipeline implementation.
- Automated software testing and code coverage.
- Static code analysis and quality gates.
- Software vulnerability scanning.
- Artifact repository management.
- Cloud infrastructure and application deployment.
- Automated notifications and deployment workflows.

## Future Enhancements

- Implement separate Development, UAT, and Production environments.
- Introduce approval gates between deployment stages.
- Expand automated unit and integration testing.
- Improve infrastructure automation using Terraform.
- Containerize the application using Docker.
- Implement Kubernetes-based deployment.
- Enhance monitoring, logging, and application observability.

## Author

**Sheriff Agu**

Java | DevOps | DevSecOps | CI/CD | Cloud Technologies

GitHub: https://github.com/sheriffagu
