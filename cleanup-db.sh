#stop and remove the MongoDB container
#Stop and remove app Container
#Remove the volume
#Remove the network

source .env.volume
source .env.network
source start-db.sh

if [ "$(docker ps -q -f name=${MONGODB_CONTAINER_NAME})" ]; then
  echo "Stopping and removing MongoDB container ${MONGODB_CONTAINER_NAME}..."
  docker stop ${MONGODB_CONTAINER_NAME}
  docker rm ${MONGODB_CONTAINER_NAME}
    echo "Removing volume ${MONGODB_CONTAINER_NAME}..."
else
  echo "No running container with the name ${MONGODB_CONTAINER_NAME} found."
fi

if [ "$(docker volume ls -q -f name=${VOLUME_NAME})" ]; then
  docker volume rm ${VOLUME_NAME}
  echo "Volume ${VOLUME_NAME} removed successfully."
else
  echo "No volume with the name ${VOLUME_NAME} found."
fi

if [ "$(docker network ls -q -f name=${NETWORK_NAME})" ]; then
  docker network rm ${NETWORK_NAME}
  echo "Network ${NETWORK_NAME} removed successfully."
else
  echo "No network with the name ${NETWORK_NAME} found."
fi