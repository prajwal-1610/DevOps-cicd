#!/bin/bash

IMAGE_NAME=$1

echo "🚀 Deploying on EC2..."

docker stop devops-app || true
docker rm devops-app || true

docker pull $IMAGE_NAME

docker run -d -p 80:5000 --name devops-app $IMAGE_NAME
