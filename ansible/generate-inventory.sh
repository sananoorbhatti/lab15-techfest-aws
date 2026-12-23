#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TF_DIR="$SCRIPT_DIR/../terraform"
KEY_PATH="$HOME/.ssh/techfest-lab15"
INVENTORY_FILE="$SCRIPT_DIR/inventory.ini"

echo "Reading Terraform outputs..."

TF_OUTPUT_JSON="$(terraform -chdir="$TF_DIR" output -json)"

export TF_OUTPUT_JSON KEY_PATH INVENTORY_FILE

python3 <<'PY'
import json
import os

data = json.loads(os.environ["TF_OUTPUT_JSON"])

public_ips = data["web_server_public_ips"]["value"]
private_ips = data["web_server_private_ips"]["value"]
lb_ip = data["load_balancer_public_ip"]["value"]

key = os.environ["KEY_PATH"]
inventory = os.environ["INVENTORY_FILE"]

with open(inventory, "w") as f:
    f.write("[webservers]\n")

    for i, (public_ip, private_ip) in enumerate(
        zip(public_ips, private_ips), start=1
    ):
        f.write(
            f"web{i} ansible_host={public_ip} "
            f"private_ip={private_ip} "
            f"ansible_user=ubuntu "
            f"ansible_ssh_private_key_file={key}\n"
        )

    f.write("\n[loadbalancer]\n")
    f.write(
        f"loadbalancer ansible_host={lb_ip} "
        f"ansible_user=ubuntu "
        f"ansible_ssh_private_key_file={key}\n"
    )

print(f"Inventory created successfully: {inventory}")
PY
