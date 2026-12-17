# Sourced by the bin/ and ./bench wrappers: make an OpenFOAM v2412 environment available.
# Order: an environment that is already loaded; $NSBENCH_FOAM_BASHRC; common install locations.
# Sets NSBENCH_FOAM_BASHRC to the bashrc used (empty if none was found). Never exits the caller.

_nsbench_foam_candidates() {
  printf '%s\n' \
    "${NSBENCH_FOAM_BASHRC:-}" \
    "${WM_PROJECT_DIR:+$WM_PROJECT_DIR/etc/bashrc}" \
    /usr/lib/openfoam/openfoam2412/etc/bashrc \
    /opt/openfoam2412/etc/bashrc \
    "$HOME/OpenFOAM/OpenFOAM-v2412/etc/bashrc" \
    /opt/OpenFOAM/OpenFOAM-v2412/etc/bashrc \
    /usr/local/OpenFOAM/OpenFOAM-v2412/etc/bashrc
}

if [ -n "${WM_PROJECT_DIR:-}" ] && command -v foamDictionary >/dev/null 2>&1; then
  NSBENCH_FOAM_BASHRC="$WM_PROJECT_DIR/etc/bashrc"
else
  _nsbench_found=""
  while IFS= read -r _c; do
    if [ -n "$_c" ] && [ -f "$_c" ]; then _nsbench_found="$_c"; break; fi
  done < <(_nsbench_foam_candidates)
  if [ -n "$_nsbench_found" ]; then
    # OpenFOAM's bashrc is not nounset-safe
    set +u
    . "$_nsbench_found" >/dev/null 2>&1
    NSBENCH_FOAM_BASHRC="$_nsbench_found"
  else
    NSBENCH_FOAM_BASHRC=""
  fi
  unset _nsbench_found _c
fi
export NSBENCH_FOAM_BASHRC
unset -f _nsbench_foam_candidates
