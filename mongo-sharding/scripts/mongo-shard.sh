#!/bin/bash

echo -e "\n###Всего элементов###\n";
docker compose exec -T mongos_router mongosh --port 27020 --quiet <<'EOF'
use somedb
db.helloDoc.countDocuments()
EOF

echo -e "\n\n###Кол-во элементов в Шард 1###\n";
docker compose exec -T shard1 mongosh --port 27018 --quiet <<'EOF'
use somedb
db.helloDoc.countDocuments()
EOF

echo -e "\n\n###Кол-во элементов в Шард 2###\n";
docker compose exec -T shard2 mongosh --port 27019 --quiet <<'EOF'
use somedb
db.helloDoc.countDocuments()
EOF