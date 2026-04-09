pipeline {
    agent any

    environment {
        IMAGE_NAME = "ujjwalsharma3201/devops-cicd-2"
        EC2_IP = "18.144.87.17"
        EC2_USER = "ec2-user"
    }

    stages {

        stage('Clone') {
            steps {
                git 'https://github.com/prajwal-1610/DevOps-cicd.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    docker.build("${IMAGE_NAME}:latest")
                }
            }
        }

        stage('Trivy Scan') {
            steps {
                sh 'chmod +x trivy.sh'
                sh "./trivy.sh ${IMAGE_NAME}:latest"
            }
        }

        stage('Push to DockerHub') {
            steps {
                script {
                    docker.withRegistry('', 'dockerhub-credentials') {
                        docker.image("${IMAGE_NAME}:latest").push()
                    }
                }
            }
        }

        stage('Deploy to EC2') {
            steps {
                sshagent(['sshconnect']) {
                    sh '''
                    ssh -o StrictHostKeyChecking=no ${EC2_USER}@${EC2_IP} "
                        docker pull ${IMAGE_NAME}:latest &&
                        docker stop devops-app || true &&
                        docker rm devops-app || true &&
                        docker run -d -p 80:5000 --name devops-app ${IMAGE_NAME}:latest
                    "
                    '''
                }
            }
        }
    }
}
