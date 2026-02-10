pipeline {
    agent any

    environment {
        AWS_ACCESS_KEY_ID     = credentials('aws_cred')
        AWS_SECRET_ACCESS_KEY = credentials('aws_cred')
        TF_IN_AUTOMATION      = 'true'
    }

    stages {

        stage('Checkout Source Code') {
            steps {
                git credentialsId: 'github_pat',
                    url: 'https://github.com/DevopsPathshala-ai/3RI-Devops-Private.git',
                    branch: 'main'
            }
        }

        stage('Terraform Init') {
            steps {
                sh '''
                  terraform --version
                  terraform init -upgrade
                '''
            }
        }

        stage('Terraform Validate') {
            steps {
                sh '''
                  terraform validate
                '''
            }
        }

        stage('Terraform Plan') {
            steps {
                sh '''
                  terraform plan -out=tfplan
                '''
            }
        }

        stage('Approval') {
            steps {
                input message: 'Approve Terraform Apply?',
                      ok: 'Apply Changes'
            }
        }

        stage('Terraform Apply') {
            steps {
                sh '''
                  terraform apply -auto-approve tfplan
                '''
            }
        }
    }

    post {
        success {
            echo 'AWS Infrastructure deployed successfully'
        }
        failure {
            echo ' Terraform deployment failed'
        }
        always {
            sh 'rm -f tfplan || true'
        }
    }
}
