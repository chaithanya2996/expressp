# use official Node.js LTS version as the base image
FROM node:22-alpine

# set working directory inside the container
WORKDIR /app

# copy all package.json files in the working directory
COPY package*.json ./

# install dependencies
RUN npm install

# copy the rest of the application code
COPY . .

ENV PORT=3000

# CMD to start the application ["npm", "start"]
CMD ["node", "index.js"]