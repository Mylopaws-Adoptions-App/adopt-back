Setup Steps :

Install Docker – follow https://cloudcone.com/docs/article/how-to-install-docker-on-ubuntu-22-04-20-04/ this article for exact steps
Install docker-compose
sudo curl -L https://github.com/docker/compose/releases/download/1.29.2/docker-compose-`uname -s`-`uname -m` -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose
docker-compose –version to verify installation
Clone your repo in the home directory
Run the following commands inside the repo folder
docker-compose build
docker-compose up -d
docker-compose exec web python manage.py makemigrations
docker-compose exec web python manage.py migrate


For windows ensure you have python3 and install docker-desktop instead of step1.
Run the command pip install docker-compose instead of step2.
Rest of the steps are the same.
