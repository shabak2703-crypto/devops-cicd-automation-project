
pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                echo 'Fetching source code from GitHub'
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                echo 'Building Docker image'
                sh 'docker build -t devops-flask-app:ci .'
            }
        }

        stage('Test Application') {
            steps {
                echo 'Testing Flask application'

                sh '''
                    docker rm -f flask-ci-test || true

                    docker run -d \
                      --name flask-ci-test \
                      -p 5001:5000 \
                      devops-flask-app:ci

                    sleep 5

                    curl -f http://localhost:5001/health

                    docker rm -f flask-ci-test
                '''
            }
        }
    }

    post {
        success {
            echo 'CI pipeline completed successfully!'
        }

        failure {
            echo 'CI pipeline failed. Check the logs.'
        }

        always {
            sh 'docker rm -f flask-ci-test || true'
        }
    }
}
