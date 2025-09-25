### SERVIDOR CACHE MEMCACHED

#### INSTALAÇÃO

pip install pymemcache

#### EXEMPLO
```py
from pymemcache.client import base

# Conecte-se ao servidor Memcached
client = base.Client(('127.0.0.1', 11211)) # Substitua pelo endereço e porta do seu servidor Memcached

# Defina um par chave-valor
client.set('my_key', 'my_value', expire=60) # expire em 60 seconds

# Get a value
value = client.get('my_key')
if value:
    print(f"Retrieved value: {value.decode('utf-8')}")
else:
    print("Key not found or expired.")

# Delete a key
client.delete('my_key')
```

```shell
docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' sirRobot           #172.1.0.3
docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' chrome             #172.1.0.4
docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' smartplan          #172.1.0.5
docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' ciclopeview        #172.1.0.6
docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' template_fastapi   #172.1.0.7
docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' my-apache          #172.18.0.2
```