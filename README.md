# DevOps Lab - Exam Revision Sheet

## Files to remember

| No. | Program | Files |
|---|---|---|
| 1 | Basic Git operations | hello.txt |
| 2 | Spring Boot with Maven | pom.xml, HelloworldApplication.java |
| 3 | GitHub Actions and Pages | index.html, .github/workflows/deploy.yml |
| 4 | Trivy security scan | index.html, .github/workflows/trivy.yml |
| 5 | Docker build and run | index.html, Dockerfile |
| 6 | Publish to Docker Hub | index.html, Dockerfile |

## Program 1: Basic Git Operations

**Aim:** To perform basic Git operations (create, commit, push, fetch, pull, branch, merge).

### Steps to write

1. Configure user name and email.
2. Create a folder and initialise Git.
3. Create a file, add and commit.
4. Create a GitHub repository, connect it and push.
5. Edit the file on GitHub, then fetch.
6. Pull the changes.
7. Create a branch, edit, commit, merge and push.
### Commands

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --list

mkdir git-operations-demo
cd git-operations-demo
git init

echo "Hello Git World!" > hello.txt
git add hello.txt
git commit -m "Initial commit: Added hello.txt"

git remote add origin https://github.com/<user>/git-operations-demo.git
git push -u origin master

git fetch origin
git log origin/master
git pull origin master
cat hello.txt

git checkout -b feature-update
echo "This line is from feature branch." >> hello.txt
git add hello.txt
git commit -m "Updated hello.txt in feature branch"
git checkout master
git merge feature-update
git push origin master
```

> Note: If your branch is called main instead of master, use main in these commands.

## Program 2: Spring Boot Web App Using Maven

**Aim:** To create, build and run a Spring Boot app and verify the /hello endpoint.

### Steps to write

1. Generate a Maven project.
2. Replace pom.xml.
3. Create HelloworldApplication.java.
4. Build and run.
5. Open http://localhost:8080/hello and check for Hello World!
### Commands

```bash
mvn archetype:generate -DgroupId=com.example -DartifactId=helloworld \
  -DarchetypeArtifactId=maven-archetype-quickstart -DinteractiveMode=false
cd helloworld
cd src/main/java/com/example
nano HelloworldApplication.java
cd ../../../../..
mvn clean install
mvn spring-boot:run
```

### File: pom.xml

```xml
<project xmlns="http://maven.apache.org/POM/4.0.0"
  xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
  xsi:schemaLocation="http://maven.apache.org/POM/4.0.0
  http://maven.apache.org/maven-v4_0_0.xsd">
  <modelVersion>4.0.0</modelVersion>
  <groupId>com.example</groupId>
  <artifactId>helloworld</artifactId>
  <packaging>jar</packaging>
  <version>1.0-SNAPSHOT</version>

  <parent>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-parent</artifactId>
    <version>3.0.0</version>
    <relativePath/>
  </parent>

  <dependencies>
    <dependency>
      <groupId>junit</groupId>
      <artifactId>junit</artifactId>
      <version>3.8.1</version>
      <scope>test</scope>
    </dependency>
    <dependency>
      <groupId>org.springframework.boot</groupId>
      <artifactId>spring-boot-starter-web</artifactId>
    </dependency>
    <dependency>
      <groupId>org.springframework.boot</groupId>
      <artifactId>spring-boot-starter-test</artifactId>
      <scope>test</scope>
    </dependency>
  </dependencies>

  <build>
    <plugins>
      <plugin>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-maven-plugin</artifactId>
      </plugin>
    </plugins>
  </build>
</project>
```

### File: HelloworldApplication.java

```java
package com.example.helloworld;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@SpringBootApplication
public class HelloworldApplication {
    public static void main(String[] args) {
        SpringApplication.run(HelloworldApplication.class, args);
    }

    @RestController
    class HelloWorldController {
        @GetMapping("/hello")
        public String hello() {
            return "Hello World!";
        }
    }
}
```

> Note: The manual saves this file in com/example but declares package com.example.helloworld. It is cleaner to create a helloworld folder inside com/example and save the file there (then go up 6 levels with cd).

## Program 3: CI with GitHub Actions and GitHub Pages

**Aim:** To automatically deploy a static website on every push to main.

### Steps to write

1. Create a repository named project.
2. Add index.html and commit.
3. Go to Settings, then Pages, and set Source to GitHub Actions.
4. Create .github/workflows/deploy.yml.
5. Commit and push to main.
6. Check the run in the Actions tab.
7. Open `https://<user>.github.io/project/`
8. Edit index.html, push, and confirm it redeploys.
### Commands

```bash
git add .
git commit -m "Add GitHub Actions deployment workflow"
git push origin main
```

### File: index.html

```html
<!DOCTYPE html>
<html>
<head><title>My GitHub Pages Website</title></head>
<body>
  <h1>Hello, GitHub Actions!</h1>
  <p>This website is deployed automatically using GitHub Actions.</p>
</body>
</html>
```

### File: .github/workflows/deploy.yml

```yaml
name: Deploy static content to Pages
on:
  push:
    branches: ["main"]
  workflow_dispatch:

permissions:
  contents: read
  pages: write
  id-token: write

concurrency:
  group: "pages"
  cancel-in-progress: false

jobs:
  deploy:
    environment:
      name: github-pages
      url: ${{ steps.deployment.outputs.page_url }}
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@v4
      - name: Setup Pages
        uses: actions/configure-pages@v5
      - name: Upload artifact
        uses: actions/upload-pages-artifact@v3
        with:
           path: '.'
      - name: Deploy to GitHub Pages
        id: deployment
        uses: actions/deploy-pages@v4
```

## Program 4: Security Scanning with Trivy

**Aim:** To scan a web application with Trivy in GitHub Actions and generate a report.

### Steps to write

1. Create a public repository trivy-demo with a README.
2. Create index.html.
3. Create .github/workflows/trivy.yml and commit.
4. Open Actions, then Trivy Security Scan, then the latest run and the scan job.
5. Download Security-Report from Artifacts.
6. Extract and open trivy-report.json.
### File: index.html

```html
<html>
<body>
  <h1>Hello DevOps!</h1>
  <p>Trivy Security Testing</p>
</body>
</html>
```

> Remember: 3 jobs in order: checkout, then scan, then report (linked by needs).
### File: .github/workflows/trivy.yml

```yaml
name: Trivy Security Scan
on: [push, pull_request]

jobs:
  checkout:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

  scan:
    needs: checkout
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Trivy Scan
        uses: aquasecurity/trivy-action@v0.36.0
        with:
           scan-type: fs
           scan-ref: .
           format: json
           output: trivy-report.json
           exit-code: '0'
      - uses: actions/upload-artifact@v4
        with:
          name: trivy-report
          path: trivy-report.json

  report:
    needs: scan
    runs-on: ubuntu-latest
    steps:
      - uses: actions/download-artifact@v4
        with:
           name: trivy-report
      - name: Display Report
        run: cat trivy-report.json
      - uses: actions/upload-artifact@v4
        with:
           name: Security-Report
           path: trivy-report.json
```

## Program 5: Docker Build and Deploy

**Aim:** To build a Docker image and run a web app in a container using Docker Desktop.

### Steps to write

1. Start Docker Desktop.
2. Create folder docker-demo with index.html and Dockerfile.
3. Open cmd in the folder.
4. Build the image and verify it.
5. Run the container and verify it.
6. Open http://localhost:8080
7. Stop and remove the container.
### Commands

```bash
docker --version
docker build -t dsce-app .
docker images
docker run -d -p 8080:80 --name dsce-container dsce-app
docker ps
docker stop dsce-container
docker rm dsce-container
```

### File: index.html

```html
<html>
<body>
  <h1>Hello From DSCE</h1>
  <p>Welcome to Docker Deployment</p>
</body>
</html>
```

### File: Dockerfile (no extension)

```dockerfile
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
```

## Program 6: Publish a Docker Image to Docker Hub

**Aim:** To build a Docker image and publish it to Docker Hub.

### Steps to write

1. Start Docker Desktop.
2. Create folder docker-publish-demo with index.html and Dockerfile.
3. Create a public repository dsce-app on Docker Hub.
4. Open cmd in the folder and log in.
5. Build and push the image.
6. Verify the latest tag on Docker Hub.
7. Pull and run the image.
8. Open http://localhost:8081
### Commands

```bash
docker --version
docker login
docker build -t username/dsce-app:latest .
docker images
docker push username/dsce-app:latest
docker pull username/dsce-app:latest
docker run -d -p 8081:80 username/dsce-app:latest
docker ps
```

### File: index.html

```html
<html>
<body>
  <h1>Hello From DSCE</h1>
  <p>Docker Image Published Successfully!</p>
</body>
</html>
```

### File: Dockerfile (same as Program 5)

```dockerfile
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
```
