pipeline {
    agent any
    stages {
        stage ('checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/pujapatel81/practice.git'
            }
        }
        stage('terraform init') {
            steps {
                sh 'terraform init'
            }
        }
        stage ('terraform plan'){
            steps {
                sh 'terraform plan'
            }
        }
         stage('terraform apply') {
            steps {
                sh 'terraform apply -auto-approve'
            }
        }
        stage ('install nginx') {
            steps {
                sh '''
                 ssh -i asiakey.pem ubuntu@15.152.22.211
                 sudo apt update
                 sudo apt install nginx -y
                 sudo systemctl start nginx
                '''
            }
        }
        stage ('deploy website') {
            steps {
                sh '''
                scp -i asiakey.pem index.html ubuntu@15.152.22.211:/home/ubuntu/
                ssh -i C:\Users\patel\Downloads\asiakey.pem ubuntu@15.152.22.211
                sudo cp /home/ubuntu/index.html /var/www/html/index.html
                '''
            }
        }
         
    }
}