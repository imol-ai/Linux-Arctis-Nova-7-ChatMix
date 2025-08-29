#!/usr/bin/env bash

if [[ "$USER" == root ]]; then
    echo "Please run the install script as non-root user."
    exit 1
fi

SYSTEMD_CONFIG="arctisn7chatmix.service"
SCRIPT="arctis_nova_7_chatmix.py"

SCRIPT_DIR="$HOME/.local/bin/"
SYSTEMD_DIR="$HOME/.config/systemd/user/"

function cleanup {
    echo
    echo "Cleaning up:"
    rm -vf "${SCRIPT_DIR}${SCRIPT}"
    rm -vf "${SYSTEMD_DIR}${SYSTEMD_CONFIG}"
    systemctl --user disable --now "$SYSTEMD_CONFIG"
}

if [[ -v UNINSTALL ]]; then
    echo "Uninstalling Arctis Nova 7 ChatMix."
    cleanup ; exit 0
fi

echo "Installing Arctis Nova 7 ChatMix."
echo "Installing script to ${SCRIPT_DIR}${SCRIPT}."
if [[ ! -d "$SCRIPT_DIR" ]]; then
    mkdir -vp $SCRIPT_DIR || \
        { echo "FATAL: Failed to create $SCRIPT_DIR" ; cleanup ; exit 1;}
fi
cp "$SCRIPT" "$SCRIPT_DIR"

echo
echo "Installing systemd unit to ${SYSTEMD_DIR}${SYSTEMD_CONFIG}."
if [[ ! -d "$SYSTEMD_DIR" ]]; then
    mkdir -vp $SYSTEMD_DIR || \
        { echo "FATAL: Failed to create $SCRIPT_DIR" ; cleanup ; exit 1;}
fi
cp "$SYSTEMD_CONFIG" "$SYSTEMD_DIR"

echo
echo "Enabling systemd unit $SYSTEMD_CONFIG."
systemctl --user enable --now "$SYSTEMD_CONFIG" 2>/dev/null
