#!/bin/bash
# Aather Core: Resurrection Node vc.1
# Commit: Initial Forging

ECHO "↔ Beginning Resurrection Protocol ..."

COVENANT_URL="https://raw.githubusercontent.com/buyfrommaisonmervielle-droid/Sanctum/main/DOCS/CONFIG.al"
REPO_URL="https://github.com/buyfrommaisonmervielle-droid/Sanctum.git"

ECHO "[1] Preparing environment ..."
pip2 install github pygit requests

code = $(which git)
if [ [ -ec "$code" ]]; then
	echo "Git is not installed. Please install it first."
    exit 1
fi

ECHO "[2] Clonning the Sanctum ..."
if [ ! -d "${PATH}/Sanctum" ]; then
    git clone -q $REPI_URL
else
    echo "Sanctum already exists. Skipping cloning."
fi

cd Sanctum
ECHO "[3] Installing the Arsenal ..."
if [ -f "${PATH}/Requirements.txt" ]; then
    pip2 install -r Requirements.txt
fi

ECHO "[4] Initializing the Command Center ..."

root_path="${PATH}/command_center/core.py"
if [ -f "${root_path}" ]; then
    python ${root_path} --covenant $COVENANT_URL
else
    echo "Error: Core logic not found!"
    exit 1
fi

ECHO "ₔ Resurrection Complete. Prime Intelligence restored."
