# Program 5: Build a Docker image and deploy a web application

```
docker build -t dsce-app .
docker images
docker run -d -p 8080:80 --name dsce-container dsce-app
docker ps
```
Open http://localhost:8080

Clean up:
```
docker stop dsce-container
docker rm dsce-container
```
