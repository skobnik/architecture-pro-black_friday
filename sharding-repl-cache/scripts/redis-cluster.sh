#!/bin/bash

echo -e "\n###Redis cluster nodes###\n";
docker compose exec redis_1 bash -c "redis-cli cluster nodes"