# Docker and GitHub Actions Lab Programs

This README contains the steps and code for Program 5 (Docker deployment), Program 6 (publishing an image to Docker Hub), and Program 4 (GitHub Actions CI, testing, and security scanning).

## Program 5: Build a Docker image and deploy a web app

### One-time Docker setup

Open a terminal with **Ctrl + Alt + T** and check Docker:

```bash
docker --version
sudo systemctl status docker
```

Docker should show as `active (running)`. Press `q` to leave the status screen. If Docker is inactive, start it:

```bash
sudo systemctl start docker
```

Check whether your user can run Docker:

```bash
docker ps
```

If this reports permission denied for `docker.sock`, add your user to the Docker group and refresh the group in the current terminal:

```bash
sudo usermod -aG docker $USER
newgrp docker
docker ps
```

Alternatively, prefix Docker commands with `sudo`.

### Build and run the app

1. Create the project folder:

```bash
cd ~
mkdir docker-demo
cd docker-demo
pwd
```

The path should end in `/docker-demo`.

2. Create `index.html`:

```bash
nano index.html
```

Paste:

```html
<html>
<body>
  <h1>Hello From DSCE</h1>
  <p>Welcome to Docker Deployment</p>
</body>
</html>
```

Save in nano with **Ctrl + O**, press **Enter**, then exit with **Ctrl + X**.

3. Create a file named exactly `Dockerfile` (capital D, no extension):

```bash
nano Dockerfile
```

Paste:

```dockerfile
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
```

Save and exit nano. Check the files:

```bash
ls -l
cat index.html
cat Dockerfile
docker --version
```

The folder should contain `Dockerfile` and `index.html`.

4. Build and verify the image. Keep the final dot; it means the current folder:

```bash
docker build -t dsce-app .
docker images
```

The image list should include `dsce-app` with the `latest` tag.

5. Start the container and check that it is running:

```bash
docker run -d -p 8080:80 --name dsce-container dsce-app
docker ps
```

The output should show `dsce-container` as Up, with port mapping `0.0.0.0:8080->80/tcp`.

6. Open **http://localhost:8080** in a browser. You should see “Hello From DSCE” and “Welcome to Docker Deployment”. You can also check from the terminal:

```bash
curl http://localhost:8080
```

If `curl` is missing, install it with `sudo apt install curl -y`.

7. Stop and remove the container when finished:

```bash
docker stop dsce-container
docker rm dsce-container
docker ps -a
```

The final command should no longer list `dsce-container`.

## Program 6: Build and publish an image to Docker Hub

Create a Docker Hub account at [hub.docker.com](https://hub.docker.com). In all commands below, replace `YOURUSERNAME` with your exact Docker Hub username, in lowercase.

1. Create the project folder:

```bash
cd ~
mkdir docker-publish-demo
cd docker-publish-demo
pwd
```

2. Create `index.html`:

```bash
nano index.html
```

Paste:

```html
<html>
<body>
  <h1>Hello From DSCE</h1>
  <p>Docker Image Published Successfully!</p>
</body>
</html>
```

Save with **Ctrl + O**, press **Enter**, then exit with **Ctrl + X**.

3. Create `Dockerfile`:

```bash
nano Dockerfile
```

Paste:

```dockerfile
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
```

Save and exit nano. Verify the project files:

```bash
ls -l
cat index.html
cat Dockerfile
docker --version
```

4. Create a public Docker Hub repository in your browser:

   1. Log in to [Docker Hub](https://hub.docker.com).
   2. Select **Create repository**.
   3. Set the name to `dsce-app`.
   4. Select **Public**, then create the repository.

5. Log in to Docker Hub from the terminal:

```bash
docker login
```

Follow the browser/device-code prompt if shown, or enter your username and password/personal access token in the terminal. The password will not appear as you type. A successful login reports `Login Succeeded`.

6. Build and publish the image using your username:

```bash
docker build -t YOURUSERNAME/dsce-app:latest .
docker images
docker push YOURUSERNAME/dsce-app:latest
```

The push should finish with a `latest: digest: sha256:...` line.

7. Verify the image in Docker Hub: open **Repositories → dsce-app → Tags** and confirm that `latest` is listed.

8. Pull the published image:

```bash
docker pull YOURUSERNAME/dsce-app:latest
```

Since the image was just built locally, Docker may report that it is up to date. To demonstrate a fresh pull, optionally remove the local copy first:

```bash
docker rmi YOURUSERNAME/dsce-app:latest
docker pull YOURUSERNAME/dsce-app:latest
```

9. Run the published image and verify it:

```bash
docker run -d -p 8081:80 YOURUSERNAME/dsce-app:latest
docker ps
```

The container should be Up with port mapping `0.0.0.0:8081->80/tcp`. Open **http://localhost:8081**. The page should show “Hello From DSCE” and “Docker Image Published Successfully!”. Or run:

```bash
curl http://localhost:8081
```

10. Optional cleanup: copy the container ID from the first column of `docker ps`, then run:

```bash
docker stop <CONTAINER_ID>
docker rm <CONTAINER_ID>
```

## Program 4: GitHub Actions CI, testing, and security scanning

This exercise creates a web app and a GitHub Actions workflow for Node.js tests, a Trivy filesystem scan, security report upload, and Gitleaks secret scanning.

### 1. Create the repository

1. Log in to [GitHub](https://github.com).
2. Select **+ → New repository**.
3. Name it `web-helloworld-ci`.
4. Select **Public** and tick **Add a README file**.
5. Create the repository and leave the default branch as `main`.

### 2. Add the app and test files

For each file below, select **Add file → Create new file**, enter the exact file name, paste the code, and select **Commit changes** twice to confirm.

**File: `index.html`**

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>DevOps CI Demo</title>
</head>
<body>
  <h1>Hello, DevOps!</h1>
  <button onclick="showMessage()">Click Me</button>
  <p id="message"></p>
  <script src="script.js"></script>
</body>
</html>
```

**File: `script.js`**

```javascript
function getMessage() {
  return "Welcome to DevOps CI!";
}
function showMessage() {
  document.getElementById("message").textContent = getMessage();
}
function add(a, b) {
  return a + b;
}
if (typeof module !== "undefined") {
  module.exports = { getMessage, add };
}
```

**File: `script.test.js`**

```javascript
const test = require("node:test");
const assert = require("node:assert/strict");
const { getMessage, add } = require("./script.js");

test("Message is correct", () => {
  assert.equal(getMessage(), "Welcome to DevOps CI!");
});

test("Addition works", () => {
  assert.equal(add(10, 20), 30);
});
```

### 3. Add the GitHub Actions workflow

Create this file last so the workflow starts after it is committed:

**File: `.github/workflows/web-ci.yml`**

Paste the YAML with the indentation shown:

```yaml
name: CI and Security Pipeline
on:
  push:
    branches: ["main"]
  pull_request:
    branches: ["main"]
jobs:
  pipeline:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@v4
        with:
          fetch-depth: 0
      - name: Set up Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '22'
      - name: Run tests
        run: node --test script.test.js
      - name: Trivy vulnerability scan
        uses: aquasecurity/trivy-action@v0.36.0
        with:
          scan-type: 'fs'
          scan-ref: '.'
          format: 'json'
          output: 'trivy-report.json'
      - name: Upload security report
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: trivy-security-report
          path: trivy-report.json
      - name: Gitleaks secret scan
        uses: gitleaks/gitleaks-action@v3
        env:
          GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
```

Commit the workflow file. The commit starts the pipeline automatically on `main`.

### 4. Check the workflow result

1. Open the repository’s **Actions** tab.
2. Select **CI and Security Pipeline**, then open the latest run.
3. Wait for the job to finish and check for a green success indicator.
4. Open the job to review the tests, Trivy scan, report upload, and Gitleaks steps.
5. Scroll to **Artifacts** and confirm that `trivy-security-report` is available. Capture screenshots of the successful run and artifact.

If a run fails, open the failed job and step to read its error. Check the YAML indentation first. If Gitleaks reports that a license is required, create the repository under a personal GitHub account rather than an organization.

