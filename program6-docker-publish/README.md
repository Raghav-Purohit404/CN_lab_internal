# Program 6: Build and publish a Docker image

Replace `username` with your Docker Hub username.

```
docker login
docker build -t username/dsce-app:latest .
docker push username/dsce-app:latest
docker pull username/dsce-app:latest
docker run -d -p 8081:80 username/dsce-app:latest
docker ps
```
Open http://localhost:8081
