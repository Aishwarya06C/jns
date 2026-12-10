pipeline {
    agent any

    tools {
        jdk 'JDK17'
        maven 'Maven'
    }

    environment {
        DOCKER_REPO = 'ai5hu/lab10'
    }

    stages {

        stage('Checkout SCM') {
            steps {
                checkout scm
            }
        }

        stage('Maven Validate') {
            steps {
                sh 'mvn validate'
            }
        }

        stage('Maven Clean Package') {
            steps {
                sh 'mvn clean package'
            }
        }

        stage('JUnit Test Results') {
            steps {
                junit '**/target/surefire-reports/*.xml'
            }
        }

        stage('Docker Image Build') {
            steps {
                sh "docker build -t ${DOCKER_REPO}:${BUILD_NUMBER} ."
            }
        }

        stage('Docker Image Tag') {
            steps {
                sh "docker tag ${DOCKER_REPO}:${BUILD_NUMBER} ${DOCKER_REPO}:latest"
            }
        }

        stage('Push to Docker Hub') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'dpwd',
                        usernameVariable: 'DOCKER_USERNAME',
                        passwordVariable: 'DOCKER_PASSWORD'
                    )
                ]) {
                    sh '''
                        set -e
                        echo "$DOCKER_PASSWORD" | docker login -u "$DOCKER_USERNAME" --password-stdin
                        docker push "${DOCKER_REPO}:${BUILD_NUMBER}"
                        docker push "${DOCKER_REPO}:latest"
                        docker logout
                    '''
                }
            }
        }
    }
}
