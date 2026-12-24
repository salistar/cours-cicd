pipeline {
  agent any
  options { disableConcurrentBuilds() }
  environment { IMAGE = 'docker.io/salistar/tarif' }
  stages {
    stage('Tests') {
      steps {
        sh 'python3 -m pytest --junitxml=rapport.xml'
      }
      post { always { junit 'rapport.xml' } }
    }
    stage('Image') {
      when { branch 'main' }
      steps {
        withCredentials([usernamePassword(
          credentialsId: 'registre',
          usernameVariable: 'REG_USER',
          passwordVariable: 'REG_PASS')]) {
          sh '''
echo "$REG_PASS" | docker login \
  -u "$REG_USER" --password-stdin
docker build -t "$IMAGE:$GIT_COMMIT" .
docker push "$IMAGE:$GIT_COMMIT"
'''
        }
      }
    }
    stage('Recette') {
      when { branch 'main' }
      steps {
        sh 'sh deploy.sh recette "$IMAGE:$GIT_COMMIT"'
      }
    }
    stage('Production') {
      when {
        beforeInput true
        branch 'main'
      }
      options { timeout(time: 30, unit: 'MINUTES') }
      input { message 'Déployer en production ?' }
      steps {
        sh 'sh deploy.sh production "$IMAGE:$GIT_COMMIT"'
      }
    }
  }
  post {
    always { sh 'docker logout' }
    failure { echo 'Pipeline en échec' }
  }
}
