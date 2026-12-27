pipeline {
  agent { label 'terraform' }
  options {
    timestamps()
    disableConcurrentBuilds()
  }
  parameters {
    choice(name: 'TF_WORKSPACE', choices: ['dev', 'staging', 'prod'],
           description: 'Target environment/workspace')
    booleanParam(name: 'CONFIRM_APPLY', defaultValue: false,
                 description: 'Enable to request approval and apply the reviewed plan')
  }
  environment {
    TF_IN_AUTOMATION = 'true'
    TF_INPUT = 'false'
  }
  stages {
    stage('Checkout') {
      steps { checkout scm }
    }
    stage('Format, Init and Validate') {
      steps {
        sh '''
          terraform fmt -check -recursive
          terraform init -input=false
          terraform validate
        '''
      }
    }
    stage('Select Workspace and Plan') {
      steps {
        withCredentials([[$class: 'AmazonWebServicesCredentialsBinding',
                          credentialsId: 'aws-jenkins']]) {
          sh '''
            terraform workspace select "$TF_WORKSPACE" ||
              terraform workspace new "$TF_WORKSPACE"
            terraform plan -input=false -out=tfplan
            terraform show -no-color tfplan
          '''
        }
      }
    }
    stage('Approval') {
      when { expression { return params.CONFIRM_APPLY } }
      steps {
        input message: "Apply changes to ${params.TF_WORKSPACE}?", ok: 'Approve'
      }
    }
    stage('Apply') {
      when { expression { return params.CONFIRM_APPLY } }
      steps {
        withCredentials([[$class: 'AmazonWebServicesCredentialsBinding',
                          credentialsId: 'aws-jenkins']]) {
          sh 'terraform apply -input=false tfplan'
        }
      }
    }
  }
  post {
    always { sh 'rm -f tfplan' }
  }
}
