FROM --platform=linux/amd64 node:20

WORKDIR /data

RUN mkdir -p ./client ./server

COPY ./package* ./
COPY ./client/package* ./client
COPY ./server/package* ./server

RUN npm ci --prefix ./
RUN npm ci --prefix ./client
RUN npm ci --prefix ./server

COPY . .

ENTRYPOINT [ "/data/scripts/entrypoint.sh" ]