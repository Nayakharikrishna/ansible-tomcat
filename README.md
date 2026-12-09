# Jenkins CI/CD Pipeline – Java WAR Deployment using Ansible & Tomcat

## Project Overview

This project demonstrates an end-to-end CI/CD pipeline to build and deploy a Java web application using **Jenkins, Maven, Ansible, and Apache Tomcat** on a single AWS EC2 instance.

Jenkins automates the build and deployment process. Maven packages the Java application into a WAR file, and Ansible deploys the generated artifact to Tomcat.

## Architecture

```text
             Developer
                 |
                 | Git Push
                 v
           GitHub Repository
                 |
                 v
              Jenkins
                 |
                 v
          Maven Build
                 |
                 v
          WAR Artifact
                 |
                 v
          Ansible Playbook
                 |
                 v
          Apache Tomcat
                 |
                 v
          Java Web Application
```

**Infrastructure:** A single AWS EC2 instance runs Jenkins, Maven, Ansible, and Tomcat. Ansible uses a local connection to deploy the application on the same instance.

## Technologies Used

| Technology | Purpose |
|---|---|
| AWS EC2 | Hosting infrastructure |
| Ubuntu | Operating system |
| Git & GitHub | Source code management |
| Jenkins | CI/CD automation |
| Maven | Java application build |
| Ansible | Configuration management and deployment |
| Apache Tomcat 10 | Application server |
| Java | Application runtime |

## Project Structure

```text
hari-demo/
├── Jenkinsfile
├── pom.xml
├── src/
│   └── main/
│       └── webapp/
│           └── index.jsp
└── ansible/
    ├── inventory
    └── deploy_tomcat.yml
```

## CI/CD Pipeline Stages

### 1. Source Code Checkout
Jenkins checks out the application source code from GitHub.

### 2. Build Application
Maven executes:

```bash
mvn clean package
```

The generated WAR file:

```text
target/hari-demo-1.0.war
```

### 3. Deploy Using Ansible
Jenkins executes the Ansible playbook:

```bash
ansible-playbook ansible/deploy_tomcat.yml \
  -i ansible/inventory \
  --extra-vars "artifact=/path/to/hari-demo-1.0.war"
```

### 4. Tomcat Deployment
Ansible automates:
- Installation of Tomcat 10.
- Enabling and starting the Tomcat service.
- Copying the WAR artifact into the Tomcat webapps directory.
- Restarting Tomcat after deployment.

## Port Configuration

Jenkins and Tomcat use separate ports because both services run on the same EC2 instance.

| Service | Port |
|---|---:|
| SSH | 22 |
| Jenkins | 8080 |
| Tomcat | 8081 |

Tomcat HTTP connector is configured in:

```text
/etc/tomcat10/server.xml
```

## Access the Application

Once deployment is successful, access the application using:

```text
http://<EC2-PUBLIC-IP>:8081/hari-demo/
```

Jenkins dashboard:

```text
http://<EC2-PUBLIC-IP>:8080/
```

## Prerequisites

- AWS EC2 Ubuntu instance.
- Java installed.
- Maven installed.
- Jenkins installed and configured.
- Ansible installed.
- Git installed.
- Tomcat 10.
- Jenkins user configured with the required sudo permissions for Ansible.

## Key Learning Outcomes

- Building an end-to-end CI/CD pipeline.
- Integrating Jenkins with GitHub.
- Automating Java WAR builds using Maven.
- Integrating Ansible with Jenkins.
- Managing application deployment using Ansible playbooks.
- Deploying Java applications on Apache Tomcat.
- Running multiple services on a single EC2 instance using different ports.

## Future Enhancements

- Add SonarQube for code quality analysis.
- Integrate JFrog Artifactory for artifact management.
- Add Docker image creation and container deployment.
- Implement automated testing.
- Add deployment rollback and health-check stages.
- Integrate Slack or email notifications.

---

**Author:** Harikrishna Nayak

**Project:** Jenkins + Maven + Ansible + Tomcat CI/CD Automation
