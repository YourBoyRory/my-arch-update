#!/bin/bash

if [[ "$SUDO_ASKPASS" != "" ]]; then
    sudo -Av
elif [[ -f "/usr/local/bin/pinentry-askpass" ]]; then
    export SUDO_ASKPASS=/usr/local/bin/pinentry-askpass
    sudo -Av
else
    sudo -v
fi
eos-update --run-mode login --helper=yay
update-pamac
flatpak update
