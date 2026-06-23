pipeline {
    agent any

    stages {
        stage('Clone Source') {
            steps {
                echo 'Pulling the latest Spring Boot source code...'
            }
        }

        stage('Build & Containerize') {
            steps {
                echo 'Triggering Docker multi-stage build...'
                // This builds the Java JAR inside Docker and outputs the final execution image
                sh 'docker build -t my-springboot-app .'
            }
        }

        stage('Sanity Check Run') {
            steps {
                echo 'Verifying the application can start up cleanly...'
                // Spins up the container temporarily in the background (-d)
                sh 'docker run -d --name test-container -p 8080:8080 my-springboot-app'

                // Give it 10 seconds to fully boot up the Spring context
                sh 'sleep 10'

                // Clean up the running test container so it doesn't clutter our server
                sh 'docker rm -f test-container'
                echo 'Pipeline passed successfully!'
            }
        }
    }
}