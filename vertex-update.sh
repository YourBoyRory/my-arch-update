#!/bin/bash

sudo -Av
eos-update --run-mode login --helper=yay
update-pamac
flatpak update
