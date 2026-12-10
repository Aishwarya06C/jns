
pipeline {
    agent any

    tools {
        // CHANGE TO YOUR JENKINS TOOL NAMES
        jdk 'JDK17'
        maven 'Maven'
    }

    environment {
        // CHANGE TO YOUR DOCKER HUB REPOSITORY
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

        // NEW DOCKER STAGES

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
                        powershell.exe -NoLogo -NoProfile -NonInteractive -ExecutionPolicy Bypass -Command "$env:DOCKER_PASSWORD | docker login --username $env:DOCKER_USERNAME --password-stdin; exit $LASTEXITCODE"

                        if errorlevel 1 exit /b 1

                        docker push ${DOCKER_REPO}:${BUILD_NUMBER}
                        if errorlevel 1 exit /b 1

                        docker push ${DOCKER_REPO}:latest
                        if errorlevel 1 exit /b 1

                        docker logout
                    '''
                }
            }
        }
    }
}
