# AppArmor profile that lets bubblewrap (bwrap) create user namespaces on Ubuntu 24.04.
# Ubuntu restricts unprivileged user namespaces (kernel.apparmor_restrict_unprivileged_userns=1);
# without this, bwrap fails with "setting up uid map: Permission denied".
# Used to sandbox model-written code (L3). Only /usr/bin/bwrap is affected.
#
# Install (as root):
#   sudo cp tools/apparmor-bwrap.profile /etc/apparmor.d/nsbench-bwrap
#   sudo apparmor_parser -r /etc/apparmor.d/nsbench-bwrap
# Remove:
#   sudo apparmor_parser -R /etc/apparmor.d/nsbench-bwrap && sudo rm /etc/apparmor.d/nsbench-bwrap
# Check (no output from the last command means failure):
#   bwrap --unshare-all --ro-bind / / --tmpfs /home --dev /dev --proc /proc sh -c 'echo sandbox ok'
abi <abi/4.0>,
include <tunables/global>

profile nsbench-bwrap /usr/bin/bwrap flags=(unconfined) {
  userns,
  include if exists <local/nsbench-bwrap>
}
