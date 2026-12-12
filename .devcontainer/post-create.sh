#!/bin/bash
# kind, checked against the checksum of its release.
set -e
arch=$(dpkg --print-architecture)
url="https://kind.sigs.k8s.io/dl/v0.33.0/kind-linux-${arch}"
curl -fsSLo /tmp/kind "$url"
want=$(curl -fsSL "$url.sha256sum" | cut -d' ' -f1)
echo "$want  /tmp/kind" | sha256sum -c -
sudo install /tmp/kind /usr/local/bin/kind
