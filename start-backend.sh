  source .env.db

  #connectivity port
  LOCAL_PORT=3000
  CONTAINER_PORT=3000

  BACKEND_CONTAINER_NAME=backendcontainer
  BACKEND_IMAGE=backendexpress:latest

  source .env.network

  source setup.sh

  docker build -t ${BACKEND_IMAGE} -f backend/Dockerfile.dev ./backend

  if ["$(docker ps -q -f name=${BACKEND_CONTAINER_NAME})" ]; then
    echo "Error: A container with the name ${BACKEND_CONTAINER_NAME} is already running. Please choose a different name or stop the existing container."
    exit 1 
  else
     echo "Starting backend container ${BACKEND_CONTAINER_NAME}..."
  fi
 

 docker run -d --rm  --name ${BACKEND_CONTAINER_NAME} \
    -e KEY_VALUE_DB=${KEY_VALUE_DB} \
    -e KEY_VALUE_USER=${KEY_VALUE_USER} \
    -e KEY_VALUE_PASSWORD=${KEY_VALUE_PASSWORD} \
    -e PORT=${CONTAINER_PORT} \
    -e MONGODB_HOST=mongodb \
    -p ${LOCAL_PORT}:${CONTAINER_PORT} \
    --network ${NETWORK_NAME} \
    -v ./backend/src:/app/src \
    ${BACKEND_IMAGE}
