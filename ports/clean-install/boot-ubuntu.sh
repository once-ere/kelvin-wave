#!/usr/bin/env bash
# The GitHub machine is only a hypervisor and a channel for the test report.
# No host project tree, SDK, package cache or compiler is mounted in the guest.
set -euo pipefail
test "$GITHUB_ACTIONS" = true && test "$RUNNER_ENVIRONMENT" = github-hosted || exit 2
case "$1" in
  24.04) series=noble; build=20261211
    digest=998917f30f02a11770923b651ee0b8526b54096b375981b4b3d1fbf232e59b60 ;;
  26.04) series=resolute; build=20261215
    digest=6276f470cea9c21de7398fddc0bc4fece670cded8b054792a797e5f80586fd2b ;;
  *) exit 2 ;;
esac
sudo apt-get update -qq
sudo apt-get install -y -qq --no-install-recommends qemu-system-x86 qemu-utils ovmf cloud-image-utils acl
test -c /dev/kvm || { echo 'Hardware virtualization unavailable'; exit 1; }
sudo setfacl -m "u:$(id -u):rw" /dev/kvm
work=$(mktemp -d "$RUNNER_TEMP/ubuntu.XXXXXX")
echo "VM_WORK=$work" >> "$GITHUB_ENV"
cd "$work"
url="https://cloud-images.ubuntu.com/minimal/releases/$series/release-$build/ubuntu-$1-minimal-cloudimg-amd64.img"
echo "$url"
curl -fsSL --retry 3 "$url" -o base.img
echo "$digest  base.img" | sha256sum --check
echo "Verified SHA256 $digest"
qemu-img create -f qcow2 -F qcow2 -b "$work/base.img" guest.qcow2 26G
# A single-use login over a local port. Only the public key enters the seed.
ssh-keygen -q -t ed25519 -N '' -f client
printf '#cloud-config\nssh_authorized_keys:\n  - %s\n' "$(cat client.pub)" > user-data
printf 'instance-id: kelvin-%s\nlocal-hostname: kelvin\n' "$1" > meta-data
cloud-localds seed.img user-data meta-data
cp /usr/share/OVMF/OVMF_VARS_4M.fd vars.fd
qemu-system-x86_64 -machine q35,accel=kvm -cpu host -smp 4 -m 7168 \
  -drive if=pflash,format=raw,unit=0,readonly=on,file=/usr/share/OVMF/OVMF_CODE_4M.fd \
  -drive if=pflash,format=raw,unit=1,file=vars.fd \
  -drive file=guest.qcow2,if=virtio,format=qcow2 \
  -drive file=seed.img,if=virtio,format=raw,readonly=on \
  -netdev user,id=net,hostfwd=tcp:127.0.0.1:2222-:22 -device virtio-net-pci,netdev=net \
  -display none -serial file:console.log -monitor none -daemonize -pidfile machine.pid
cat > ssh.conf <<EOF
Host guest
    HostName 127.0.0.1
    Port 2222
    User ubuntu
    IdentityFile $work/client
    IdentitiesOnly yes
    BatchMode yes
    ConnectTimeout 5
    ServerAliveInterval 25
    UserKnownHostsFile $work/known_hosts
    StrictHostKeyChecking accept-new
EOF
for ((attempt=0; attempt<60; attempt++)); do
  if ssh -F ssh.conf guest true 2>/dev/null; then
    ssh -F ssh.conf guest 'cloud-init status --wait && uname -sm && systemd-detect-virt'
    exit 0
  fi
  sleep 3
done
echo 'Guest did not boot or accept its temporary login'
tail -40 console.log
exit 1
