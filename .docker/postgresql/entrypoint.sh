#!/bin/sh

# Creating pgpass file using environment variables
echo "Creating pgpass file at /root/.pgpass"
cat <<EOF > /root/.pgpass
${POSTGRES_HOST}:${POSTGRES_PORT:-5432}:*:${POSTGRES_USER}:${POSTGRES_PASSWORD}
EOF
chmod 600 /root/.pgpass
echo "pgpass file created successfully."

# Creating servers.json file using environment variables
echo "Creating servers.json file in /pgadmin4/servers.json"
cat <<EOF > /pgadmin4/servers.json
{
    "Servers": {
        "1": {
            "Name": "PostgreSQL Server",
            "Group": "Servers",
            "Host": "${POSTGRES_HOST}",
            "Port": ${POSTGRES_PORT:-5432},
            "MaintenanceDB": "${POSTGRES_DB}",
            "Username": "${POSTGRES_USER}",
            "SSLMode": "prefer"
        }
    }
}
EOF
echo "servers.json file created successfully."

# Start the pgAdmin process
/entrypoint.sh
