pipeline {
    agent any
    tools {
        jdk 'JDK17'
        maven 'Maven'
    }
    stages {
        stage('Clone Repository') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/AshikhaA/calculator-cicd.git'
            }
        }
        stage('Build Application') {
            steps {
                bat 'mvnw.cmd clean package'
            }
        }
        stage('Build Docker Image') {
            steps {
                bat 'docker build -t calculator-app .'
            }
        }
        stage('Stop Old Container') {
            steps {
                bat 'docker stop calculator || exit 0'
                bat 'docker rm calculator || exit 0'
            }
        }
        stage('Run Docker Container') {
            steps {
                bat 'docker run -d --name calculator -p 9090:8080 calculator-app'
            }
        }
    }
}