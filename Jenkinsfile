pipeline {
  agent any
  stages {
    stage('Verifier') {
      steps {
        sh 'python3 -m compileall .'
      }
    }
    stage('Tester') {
      steps {
        sh 'python3 -m pytest -v'
      }
    }
  }
}
