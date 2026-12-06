/// OPTION 1: Secure web app (nginx + flask)

the purpose of this project is to provide app security and reverse proxies

DEPLOY
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply

TEST
curl http://localhost:8080/health

INSPECT
docker ps
docker network inspect app-network

Destroy 
terraform destroy
///
