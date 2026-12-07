#!/usr/bin/env python3

import argparse
import ipaddress
import json
import sys
from pathlib import Path

import yaml

INFRA_DIR = Path(__file__).resolve().parents[2]
LINUX_FILE = INFRA_DIR / "definitions" / "linux.yaml"


def build_inventory():
    with LINUX_FILE.open(encoding="utf-8") as file:
        data = yaml.safe_load(file)

    inventory = {
        "_meta": {
            "hostvars": {},
        },
        "all": {
            "children": ["linux"],
        },
        "linux": {
            "hosts": [],
        },
    }

    for name, machine in data.get("linux", {}).items():
        net0 = machine.get("interfaces", {}).get("net0", {})
        ipv4 = net0.get("ipv4", {})
        address = ipv4.get("address")

        if not address or address == "dhcp":
            print(
                f"Пропущен {name}: нет заданного IP-адреса",
                file=sys.stderr,
            )
            continue

        try:
            ip_address = str(ipaddress.ip_interface(address).ip)
        except ValueError:
            print(
                f"Пропущен {name}: некорректный адрес {address}",
                file=sys.stderr,
            )
            continue

        inventory["linux"]["hosts"].append(name)

        inventory["_meta"]["hostvars"][name] = {
            "ansible_host": ip_address,
            "vmid": machine.get("vmid"),
            "machine_role": machine.get("role"),
        }

    return inventory


def main():
    parser = argparse.ArgumentParser()

    # Аргументы, которые ожидает Ansible от inventory-скрипта.
    parser.add_argument("--list", action="store_true")
    parser.add_argument("--host")

    args = parser.parse_args()

    if args.list:
        print(json.dumps(build_inventory(), indent=2, ensure_ascii=False))
    elif args.host:
        # Переменные хостов уже возвращаются через _meta.hostvars.
        print("{}")
    else:
        parser.print_help()


if __name__ == "__main__":
    main()
