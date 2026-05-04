#Responsible  for creating volumes and networks for the database container. It also starts the database container with the necessary environment variables and configurations.  
source .env.volume
source .env.network

if [ "$(docker volume ls -q -f name=${VOLUME_NAME})" ]; then
  echo "Error: VOLUME_NAME ${VOLUME_NAME} already exists. Please choose a different name or remove the existing volume."
else
  docker volume create ${VOLUME_NAME}
  echo "Volume ${VOLUME_NAME} created successfully."
fi

if [ "$(docker network ls -q -f name=${NETWORK_NAME})" ]; then
  echo "Error: NETWORK_NAME ${NETWORK_NAME} already exists. Please choose a different name or remove the existing network."
else
  docker network create ${NETWORK_NAME}
  echo "Network ${NETWORK_NAME} created successfully."
fi
