#!/usr/bin/env bash
set -euo pipefail

# Mint reports its own codename; Docker/Microsoft repos need the Ubuntu one.
. /etc/os-release
case "${ID}" in
  debian | ubuntu)
    DOCKER_DISTRO="${ID}"
    CODENAME="${VERSION_CODENAME:-}"
    ;;
  *) # Linux Mint, Pop!_OS and other Ubuntu derivatives report the Ubuntu codename here
    DOCKER_DISTRO="ubuntu"
    CODENAME="${UBUNTU_CODENAME:-}"
    ;;
esac
[ -n "${CODENAME}" ] || { echo "Cannot detect the release codename for ${PRETTY_NAME}." >&2; exit 1; }
echo "Detected ${PRETTY_NAME}: using Docker repo ${DOCKER_DISTRO}/${CODENAME}"

sudo apt-get update
sudo apt-get install -y ca-certificates curl gpg podman uidmap zsh

# zsh as the login shell
if [ "$(getent passwd "$USER" | cut -d: -f7)" != /usr/bin/zsh ]; then
  sudo chsh -s /usr/bin/zsh "$USER"
  echo "Login shell changed to /usr/bin/zsh (log out and back in to use it)."
fi

curl -fsSL https://omp.sh/install | sh


# --- Helium (official deb repo, https://github.com/imputnet/helium-linux) ---
curl -fsSL https://raw.githubusercontent.com/imputnet/helium-linux/main/pubkey.asc \
  | sudo gpg --dearmor -o /usr/share/keyrings/helium.gpg
echo "deb [arch=amd64,arm64 signed-by=/usr/share/keyrings/helium.gpg] https://pkg.helium.computer/deb stable main" \
  | sudo tee /etc/apt/sources.list.d/helium.list
sudo apt-get update && sudo apt-get install -y helium-bin

# --- Docker Engine: follow https://docs.docker.com/engine/install/ubuntu/ but use "$CODENAME" ---
sudo apt remove $(dpkg --get-selections docker.io docker-compose docker-compose-v2 docker-doc docker-buildx podman-docker containerd runc | cut -f1)

# Add Docker's official GPG key:
sudo apt update
sudo apt install -y ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL "https://download.docker.com/linux/${DOCKER_DISTRO}/gpg" -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Add the repository to Apt sources:
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/${DOCKER_DISTRO}
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF

sudo apt update

sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

sudo usermod -aG docker "$USER"   # docker group is root-equivalent

curl -fsSL https://tailscale.com/install.sh | sh
# sudo tailscale up

# --- k3s ---
curl -sfL https://get.k3s.io | sh -
mkdir -p ~/.kube && sudo cat /etc/rancher/k3s/k3s.yaml > ~/.kube/k3s.yaml && chmod 600 ~/.kube/k3s.yaml

cat <<'MSG'

Done. Manual steps left:
  1. Log out and back in (or reboot) so the docker group and zsh login shell apply.
  2. Verify:  id -nG | tr ' ' '\n' | grep docker ;  docker run --rm hello-world ;  echo "$SHELL"
  3. Join your tailnet:  sudo tailscale up
MSG
