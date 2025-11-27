# tse_docker

## Busybox

Run l'image busybox pour afficher "Hello World"
- `docker run busybox echo "Hello World !"`


Lance un conteneur busybox et ouvre un shell (sh) en mode intéractif (it)
- `docker run -it busybox sh`

Idem mais sur un environnement plus léger alpine
- `docker run -it alpine sh`

-> Stopper un container : `docker container stop ...`
-> Supprimer un conteuneur avec : `docker container rm ...`
-> Supprimer une image avec : `docker image rm ...`


## Storage

Volumes : systèmes de fichier gérés par Docker

Créer un nouveau volume et le nommer
- `docker volume create mongodbdata`

Lancer un conteneur spécial :
- `docker run -p 27017:27017 -v mongodbdata:/data/db --name mongodb_server -d mongodb/mongodb-community-server`
- `-p 27017:27017` expose le port 27017 du conteneur sur le port 27017 de l'hôte
- `-v mongodbdata:/data/db` monte le volume Docker dans le répertoire "/data/db"
- `--name mongodb_server` nomme le conteneur
- `-d` exécute le conteneur en arrière-plan (mode détaché)
- `mongodb/mongodb-community-server` image Docker utilisée

-> Supprimer un volume avec : `docker volume rm ...`


## Networking

Lancer un conteneur Apache HTTP sur le port 81 de l'hôte
- `docker run -d -p 81:80 --name httpd-container httpd`
- `curl http://localhost:81`

Créer un Bridge Network, càd un lien entre plusieurs containers avec le même hôte
- `docker network create --driver bridge my_bridge`

Lancer un shell sur un container alpine basé sur ce network
- `docker run -it --network my_bridge alpine sh`

-> Possibilité de faire les commandes `ip addr` pour voir les ip disponibles et `ping ...` pour tester la connexion


## Dockerfile

Permet d'automatiser la création d'image Docker

Création d'une image Docker à partir d'un dockerfile
- `docker build . -t rgirodon/python_helloworld`
- `.` permet de préciser que l'on utilise le répertoire actuel pour atteindre le dockerfile

Run l'image liée au dockerfile
- `docker run clementulrich/python_helloworld`

Rend l'image accessible (pas seulement locale)
- `docker push clementulrich/python_helloworld`

-> Il est nécessaire de refaire les deux premières étapes en cas de modification du code (ici hello.py)


## Conteneurs et orchestration

Active/désactive le docker compose présent dans le repository
- `docker-compose up`
- `docker-compose down`