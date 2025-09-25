FROM memcached:alpine

WORKDIR /usr/local/bin

COPY requirements.txt ./

RUN pip install --no-cache-dir -r requirements.txt
RUN python3 -m venv .venv
ENV PATH="/app/.venv/bin:$PATH"

#RUN git clone https://github.com/lcrochaDEV/web-intra-python

EXPOSE 11211

# Use "-c" para o limite de conexões (por exemplo, 1024)
CMD ["memcached", "-m", "64", "-c", "1024"]



#INSTALAÇÃO python, fastapi, uvicorn

#COMMAND
#criando imagen (Building the Docker Image)
#sudo docker build -t fastapi .

#expondo portas (Running the Docker Container)
#sudo docker run -d -p 8000:8000 fastapi

#verifica conteiners criados
#sudo docker ps -as

#deletando imagens
#sudo docker rm d7f83ebfcc62
#sudo docker rmi fastapi

#craindo conteiners com docker-compose.yaml ou compose.yaml
#sudo docker-compose up -d

#remover todos os conteiners
#docker-compose down

#acessando o conteiner
#sudo docker exec -it <contener-name> /bin/bash

#verifica dado(IP) do conteiner "tupologia de rede"
#docker network inspect <conteiner>