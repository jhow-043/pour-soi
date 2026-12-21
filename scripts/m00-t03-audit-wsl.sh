#!/usr/bin/env bash
set -euo pipefail

if (( $# != 0 )); then
  printf 'Usage: bash %s\n' "$0" >&2
  exit 2
fi

echo 'report=inventory-only'

wsl=absent
if grep -qi microsoft /proc/sys/kernel/osrelease 2>/dev/null; then
  wsl=present
fi
printf 'kernel.wsl=%s\n' "$wsl"

awk '
  /^CapEff:/ { caps = ($2 ~ /^0+$/ ? "zero" : "present") }
  /^NoNewPrivs:/ { no_new_privs = $2 }
  /^Seccomp:/ { seccomp = $2 }
  END {
    print "process.effective_capabilities=" (caps == "" ? "unknown" : caps)
    print "process.no_new_privs=" (no_new_privs == "" ? "unknown" : no_new_privs)
    print "process.seccomp=" (seccomp == "" ? "unknown" : seccomp)
  }
' /proc/self/status

awk '
  {
    for (i = 7; i < NF; i++) {
      if ($i != "-") continue
      if ($(i+1) == "9p") mounts_9p++
      if ($(i+1) == "drvfs" || ($(i+1) == "9p" && $0 ~ /aname=drvfs/)) mounts_drvfs++
      break
    }
  }
  END {
    print "mounts.drvfs=" mounts_drvfs+0
    print "mounts.9p=" mounts_9p+0
  }
' /proc/self/mountinfo

for variable in \
  WSL_INTEROP WSLENV VSCODE_IPC_HOOK_CLI DISPLAY WAYLAND_DISPLAY \
  SSH_AUTH_SOCK GPG_AGENT_INFO DBUS_SESSION_BUS_ADDRESS DOCKER_HOST \
  GH_TOKEN GITHUB_TOKEN GH_ENTERPRISE_TOKEN GITHUB_ENTERPRISE_TOKEN GH_CONFIG_DIR \
  GIT_ASKPASS SSH_ASKPASS GIT_SSH GIT_SSH_COMMAND GIT_CONFIG_COUNT GIT_CONFIG_PARAMETERS \
  VSCODE_GIT_ASKPASS_NODE VSCODE_GIT_IPC_HANDLE \
  HTTP_PROXY HTTPS_PROXY ALL_PROXY http_proxy https_proxy all_proxy; do
  if [[ -v $variable ]]; then
    printf 'environment.%s=present\n' "$variable"
  else
    printf 'environment.%s=absent\n' "$variable"
  fi
done

for executable in powershell.exe cmd.exe wsl.exe git-credential-manager.exe \
  git-credential-manager gh.exe gh; do
  if command -v "$executable" >/dev/null 2>&1; then
    printf 'path.%s=present\n' "$executable"
  else
    printf 'path.%s=absent\n' "$executable"
  fi
done

for location in /mnt/c /mnt/wsl /mnt/wslg /run/WSL /var/run/docker.sock; do
  if [[ -e $location ]]; then
    printf 'location.%s=present\n' "$location"
  else
    printf 'location.%s=absent\n' "$location"
  fi
done

# Disable inherited traces so configuration reads cannot append to trace files.
for variable in "${!GIT_TRACE@}"; do unset "$variable"; done
if ! command -p git config --list --name-only >/dev/null 2>&1; then
  echo 'git.configuration=unavailable'
  exit 0
fi
if command -p git config --name-only --get-regexp '^credential(\..+)?\.helper$' >/dev/null 2>&1; then
  echo 'git.credential_helper=present'
else
  echo 'git.credential_helper=absent'
fi
pattern='^(core\.(sshcommand|askpass|hookspath)|url\..+\.(insteadof|pushinsteadof)'
pattern+='|remote\..+\.pushurl|http(\..+)?\.(extraheader|cookiefile))$'
if command -p git config --name-only --get-regexp "$pattern" >/dev/null 2>&1; then
  echo 'git.transport_or_hook_override=present'
else
  echo 'git.transport_or_hook_override=absent'
fi
