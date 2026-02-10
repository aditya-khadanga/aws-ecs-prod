pipeline {
 agent any

 environment {
   REGION="us-east-1"
   ACCOUNT_ID="REPLACE_ME"
 }

 stages {

  stage('Build Frontend') {
   steps { sh 'docker build -t frontend ./frontend' }
  }

  stage('Build Backend') {
   steps { sh 'docker build -t backend ./backend' }
  }

  stage('Login ECR') {
   steps {
    sh 'aws ecr get-login-password --region $REGION | docker login --username AWS --password-stdin $ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com'
   }
  }

  stage('Push Images') {
   steps {
    sh '''
    docker tag frontend:latest $ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com/frontend-repo:latest
    docker push $ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com/frontend-repo:latest
    docker tag backend:latest $ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com/backend-repo:latest
    docker push $ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com/backend-repo:latest
    '''
   }
  }

  stage('Deploy ECS') {
   steps {
    sh '''
    aws ecs update-service --cluster app-cluster --service frontend --force-new-deployment
    aws ecs update-service --cluster app-cluster --service backend --force-new-deployment
    '''
   }
  }
}
