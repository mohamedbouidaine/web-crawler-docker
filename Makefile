basename=$(shell docker inspect --format='{{.NetworkSettings.Networks.crawlernet.Gateway}}' webserver)
n=1

# to run the application you need to prepare the environment (make create_web) \
  (now you should be also able to access the index.html page from your browser, e.g., make surf if you use google-chrome) \
  then you need to install the Pythion packeges to run the Python scripts (make install) \
  finally you can run the application: \
  - open a new terminal in this folder and launch the server (make run_server) \
  - open a new terminal in this folder and launch n clients (make run_clients) \

surf:
	firefox --incognito http://$(basename):8080 2> /dev/null

install:
	pip3 install -q requests --upgrade
	pip3 install -q bs4 --upgrade

run_server:
	docker run --rm --hostname server --network crawlernet server_img

run_clients:
	for i in $$(seq ${n}); do gnome-terminal -e "docker run --rm --network crawlernet client_img python3 -u client.py http://$(basename):8080 page_$$i.html" & done

create_web:
	docker rm -v -f $(docker ps -qa) 2> /dev/null || true
	docker system prune -a --volumes
	docker network create --driver bridge crawlernet
	docker run --name webserver -v ./html:/usr/share/nginx/html:ro --network crawlernet -p 8080:80 -d nginx:stable-alpine
	docker inspect --format='{{.NetworkSettings.Networks.crawlernet.Gateway}}' webserver
	