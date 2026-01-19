pipeline{
    agent {label "dev-agent"}

    stages{
        stage("clone"){
            steps{
              git url:"", branch:""  
            }
        }
        stage("build"){
            steps{
                
                sh "docker build -t portfolio-cicd ."
            }
        }
        stage("push to dockerhub"){
            steps{
                withCredentials([usernamePassword(
                    credentialsId: "DOCKER_LOG" ,
                    usernameVariable:"USER",
                    passwordVariable:"PASS"

                )]){

                sh "docker login -u ${env.USER} -p ${env.PASS}"
                sh "docker image tag portfolio-cicd ${env.USER}/portfolio-cicd:v1"
                sh "docker push ${env.USER}/portfolio-cicd:v1"
            }
            }
        }

        stage("test"){
            steps{
                echo "testing"
            }
        }
        stage("deploy"){
            steps{
                
                sh "docker compose down || true"
                sh "docker compose up -d --build "
            }
        }
    }   
}