#!/usr/bin/env bash

set -oue pipefail

#rm /opt
mount -o bind /opt /usr/lib/opt
