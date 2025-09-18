FROM node:20.10.0-bullseye

RUN apt-get update && apt-get install -y \
  git curl unzip ruby-full build-essential libssl-dev zlib1g-dev && \
  rm -rf /var/lib/apt/lists/*

RUN npm install -g @shopify/cli@3.59.0

WORKDIR /app
EXPOSE 9292

CMD ["bash"]
