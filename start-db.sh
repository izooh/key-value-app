 MONGODB_VERSION=7.0-ubuntu2204
 export MONGODB_CONTAINER_NAME=mongodb
 MONGODB_IMAGE=mongodb/mongodb-community-server:${MONGODB_VERSION}

 #Root user credentials
 MONGODB_ROOT_USERNAME="root-user"
 MONGODB_ROOT_PASSWORD="root-password"

 #key-value pair for the environment variables
  KEY_VALUE_DB="key-value-db"
  KEY_VALUE_USER="key-value-user"
  KEY_VALUE_PASSWORD="key-value-password"

  #Storage
  VOLUME_CONTAINER_PATH="/data/db"
  source .env.volume

  #connectivity port
  LOCAL_PORT=27017
  CONTAINER_PORT=27017
  source .env.network

  source setup.sh

  if ["$(docker ps -q -f name=${MONGODB_CONTAINER_NAME})" ]; then
    echo "Error: A container with the name ${MONGODB_CONTAINER_NAME} is already running. Please choose a different name or stop the existing container."
    exit 1 
  else
     echo "Starting MongoDB container ${MONGODB_CONTAINER_NAME}..."
  fi
 

 docker run -d --rm  --name ${MONGODB_CONTAINER_NAME} \
    -e MONGO_INITDB_ROOT_USERNAME=${MONGODB_ROOT_USERNAME} \
    -e MONGO_INITDB_ROOT_PASSWORD=${MONGODB_ROOT_PASSWORD} \
    -e KEY_VALUE_DB=${KEY_VALUE_DB} \
    -e KEY_VALUE_USER=${KEY_VALUE_USER} \
    -e KEY_VALUE_PASSWORD=${KEY_VALUE_PASSWORD} \
    -p ${LOCAL_PORT}:${CONTAINER_PORT} \
    -v ${VOLUME_NAME}:${VOLUME_CONTAINER_PATH} \
    --network ${NETWORK_NAME} \
    -v ./db-config/mongo-init.js:/docker-entrypoint-initdb.d/mongo-init.js:ro ${MONGODB_IMAGE}
