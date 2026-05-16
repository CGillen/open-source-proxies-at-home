#!/bin/bash

# For each service: if node_modules is missing, install dependencies
if [ ! -d "node_modules" ]; then
	echo "Installing npm dependencies for main service..."
  # Install dependencies using npm ci if a package-lock.json exists, otherwise use npm install
	if [ -f package-lock.json ]; then
		npm ci
	else
		npm install
  fi
fi
# Same for client
if [ ! -d "client/node_modules" ]; then
	echo "Installing npm dependencies for client service..."
  if [ -f client/package-lock.json ]; then
    npm ci --prefix ./client
	else
    npm install --prefix ./client
  fi
fi
# Same for server
if [ ! -d "server/node_modules" ]; then
	echo "Installing npm dependencies for server service..."
  if [ -f server/package-lock.json ]; then
    npm ci --prefix ./server
	else
    npm install --prefix ./server
	fi
else
	echo "node_modules present for all services, skipping install"
fi

# Run the development script
echo "Starting: npm run dev"
exec npm run dev
