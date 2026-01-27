# Jenkinsfile Solution - Module 05

This is the complete Jenkins pipeline solution.

## Jenkinsfile

```groovy
// ================================================
// Jenkins Pipeline - Simple API CD
// ================================================

pipeline {
    agent any

    environment {
        APP_NAME = 'simple-api'
        DOCKER_REGISTRY = 'ghcr.io/uganda-christian-university'
        IMAGE_TAG = "${env.BUILD_NUMBER}"
        DEPLOY_ENV = 'staging'
    }

    parameters {
        choice(
            name: 'ENVIRONMENT',
            choices: ['staging', 'production'],
            description: 'Deployment target'
        )
        booleanParam(
            name: 'SKIP_TESTS',
            defaultValue: false,
            description: 'Skip test stage'
        )
    }

    options {
        buildDiscarder(logRotator(numToKeepStr: '10'))
        timeout(time: 30, unit: 'MINUTES')
        disableConcurrentBuilds()
        timestamps()
    }

    stages {
        // ========================================
        // Stage 1: Checkout
        // ========================================
        stage('Checkout') {
            steps {
                echo "📥 Checking out source code..."
                checkout scm
                script {
                    env.GIT_COMMIT_SHORT = sh(
                        script: "git rev-parse --short HEAD",
                        returnStdout: true
                    ).trim()
                }
            }
        }

        // ========================================
        // Stage 2: Test
        // ========================================
        stage('Test') {
            when {
                expression { params.SKIP_TESTS == false }
            }
            steps {
                echo "🧪 Running tests..."
                dir('simple-api') {
                    sh '''
                        npm ci
                        npm test
                    '''
                }
            }
            post {
                always {
                    junit 'simple-api/**/test-results/*.xml'
                }
            }
        }

        // ========================================
        // Stage 3: Build Image
        // ========================================
        stage('Build') {
            steps {
                echo "🔨 Building Docker image..."
                dir('simple-api') {
                    sh """
                        docker build -t ${DOCKER_REGISTRY}/${APP_NAME}:${IMAGE_TAG} .
                        docker tag ${DOCKER_REGISTRY}/${APP_NAME}:${IMAGE_TAG} \
                                   ${DOCKER_REGISTRY}/${APP_NAME}:latest
                    """
                }
            }
        }

        // ========================================
        // Stage 4: Push to Registry
        // ========================================
        stage('Push') {
            steps {
                echo "📤 Pushing to registry..."
                withCredentials([usernamePassword(
                    credentialsId: 'docker-registry',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {
                    sh """
                        echo \$DOCKER_PASS | docker login ${DOCKER_REGISTRY} -u \$DOCKER_USER --password-stdin
                        docker push ${DOCKER_REGISTRY}/${APP_NAME}:${IMAGE_TAG}
                        docker push ${DOCKER_REGISTRY}/${APP_NAME}:latest
                    """
                }
            }
        }

        // ========================================
        // Stage 5: Deploy to Staging
        // ========================================
        stage('Deploy Staging') {
            when {
                expression { params.ENVIRONMENT == 'staging' }
            }
            steps {
                echo "🚀 Deploying to staging..."
                sh """
                    # Using Portainer API or docker-compose
                    docker-compose -f docker-compose.staging.yml pull
                    docker-compose -f docker-compose.staging.yml up -d
                """
            }
        }

        // ========================================
        // Stage 6: Deploy to Production
        // ========================================
        stage('Deploy Production') {
            when {
                expression { params.ENVIRONMENT == 'production' }
            }
            steps {
                echo "🚀 Deploying to production..."
                input message: 'Deploy to production?', ok: 'Deploy'
                sh """
                    docker-compose -f docker-compose.prod.yml pull
                    docker-compose -f docker-compose.prod.yml up -d
                """
            }
        }

        // ========================================
        // Stage 7: Health Check
        // ========================================
        stage('Health Check') {
            steps {
                echo "❤️ Verifying deployment..."
                sh '''
                    sleep 10
                    curl -f http://localhost:3000/health || exit 1
                '''
            }
        }
    }

    post {
        success {
            echo "✅ Pipeline completed successfully!"
            // slackSend channel: '#deployments', message: "Deployed ${APP_NAME}:${IMAGE_TAG}"
        }
        failure {
            echo "❌ Pipeline failed!"
            // slackSend channel: '#deployments', color: 'danger', message: "Failed: ${APP_NAME}"
        }
        always {
            echo "🧹 Cleaning up..."
            sh 'docker image prune -f'
        }
    }
}
```

## Key Concepts

### Manual Approval
```groovy
input message: 'Deploy to production?', ok: 'Deploy'
```

### Credentials
```groovy
withCredentials([usernamePassword(credentialsId: 'docker-registry', ...)]) {
    // credentials available as environment variables
}
```

### Conditional Stages
```groovy
when {
    expression { params.ENVIRONMENT == 'production' }
}
```

## Setting Up Jenkins

1. Install plugins: Docker, Git, Pipeline
2. Create credentials: `docker-registry`
3. Create Pipeline job pointing to this repo
4. Configure webhook for automatic triggers
