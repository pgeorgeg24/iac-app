/// OPTION 1: Secure web app (nginx + flask)

the purpose of this project is to provide app security and reverse proxies by using flask, nginx, github and github actions

CI/CD WORLFLOW
1 push to main
2 github actions
3 terraform workflow
4 docker deployment (below)
5 health check (curl)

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
