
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
                script {
                    sh '''
                        docker rm -f flask-ci-test || true

                        docker run -d \
                          --network jenkins \
                          --name flask-ci-test \
                          devops-flask-app:ci

                        for i in $(seq 1 10); do
                            if curl -fsS http://flask-ci-test:5000/health; then
                                echo "Application is healthy!"
                                exit 0
                            fi

                            echo "Waiting for Flask application..."
                            sleep 2
                        done

                        echo "Application health check failed!"
                        docker logs flask-ci-test
                        exit 1
                    '''
                }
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

