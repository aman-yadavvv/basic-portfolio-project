pipeline{
    agent {label "dev-agent"}

    stages{
        stage("clone"){
            steps{
              git url:"https://github.com/aman-yadavvv/basic-portfolio-project.git", branch:"main"  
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
                    credentialsId: "dev_log" ,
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
    post{
        success {
            emailext 
                from: "ay7509737@gmail.com",
                to: "ay7509737@gmail.com",
                subject: "Deployment Success:",
                body: "The deployment was successful"
            
        }
    }
}

