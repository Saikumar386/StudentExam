pipeline {
    agent any

    environment {
        IMAGE_NAME = 'exam-project-image'
        CONTAINER_NAME = 'exam-project-app'
        MYSQL_CONTAINER = 'mysql-db'
        NETWORK_NAME = 'exam-network'
        APP_PORT = '4049'
        DB_NAME = 'exam'
        DB_USER = 'root'
        DB_PASSWORD = 'root'
    }

    stages {
        stage('Checkout Code') {
            steps {
                echo 'Code checkout completed by Jenkins SCM'
            }
        }

        stage('Build WAR') {
            steps {
                sh 'mvn clean package -DskipTests'
            }
        }

        stage('Create Docker Network') {
            steps {
                sh '''
                    docker network create $NETWORK_NAME || true
                '''
            }
        }

        stage('Start MySQL Container') {
            steps {
                sh '''
                    docker rm -f $MYSQL_CONTAINER || true

                    docker run -d \
                      --name $MYSQL_CONTAINER \
                      --network $NETWORK_NAME \
                      -e MYSQL_ROOT_PASSWORD=$DB_PASSWORD \
                      -e MYSQL_DATABASE=$DB_NAME \
                      -v mysql_exam_data:/var/lib/mysql \
                      --restart unless-stopped \
                      mysql:8.0
                '''
            }
        }

        stage('Wait for MySQL') {
            steps {
                sh '''
                    echo "Waiting for MySQL to start..."
                    sleep 35
                '''
            }
        }

        stage('Build Docker Image') {
            steps {
                sh '''
                    docker build -t $IMAGE_NAME .
                '''
            }
        }

        stage('Stop Old App Container') {
            steps {
                sh '''
                    docker stop $CONTAINER_NAME || true
                    docker rm $CONTAINER_NAME || true
                '''
            }
        }

        stage('Run New App Container') {
            steps {
                sh '''
                    docker run -d \
                      --name $CONTAINER_NAME \
                      --network $NETWORK_NAME \
                      -p $APP_PORT:$APP_PORT \
                      -e DB_HOST=$MYSQL_CONTAINER \
                      -e DB_PORT=3306 \
                      -e DB_NAME=$DB_NAME \
                      -e DB_USER=$DB_USER \
                      -e DB_PASSWORD=$DB_PASSWORD \
                      --restart unless-stopped \
                      --memory=768m \
                      $IMAGE_NAME
                '''
            }
        }

        stage('Check Running Containers') {
            steps {
                sh '''
                    docker ps
                    docker logs $CONTAINER_NAME --tail=80
                '''
            }
        }
    }
}