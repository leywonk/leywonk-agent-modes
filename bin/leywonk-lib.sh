# leywonk-lib.sh - fungsi bersama (di-source oleh skill-*; bukan untuk dijalankan langsung)
CONF="${QWEN_MODES_HOME:-$HOME/.qwen-modes}"
LIB="${SKILLS_LIB:-$HOME/skills-lib}"
WORK="${WORK_DIR:-$HOME/work}"

load_conf() {
  [ -f "$CONF/modes.conf" ] || { echo "modes.conf belum ada di $CONF. Jalankan install.sh dulu."; exit 2; }
  # shellcheck disable=SC1091
  . "$CONF/modes.conf"
  : "${GLOBAL:=master}"; : "${MODES:=coding konten video}"
}
skills_for() {
  local v="SKILLS_$1"
  if [ -n "${!v+x}" ]; then echo "${!v}"; return; fi
  v="$1"; echo "${!v:-}"
}
valid_mode() { local m; for m in $MODES; do [ "$m" = "$1" ] && return 0; done; return 1; }
is_tty() { [ -t 0 ] && [ -t 1 ]; }
fm_bytes() { awk 'NR==1&&$0!="---"{exit} NR>1&&$0=="---"{exit} {n+=length($0)+1} END{print n+0}' "$1"; }

# deskripsi satu baris dari frontmatter SKILL.md (mendukung nilai berlipat)
fm_desc() {
  awk 'NR==1&&$0!="---"{exit} NR>1&&$0=="---"{exit}
       /^description:/{sub(/^description:[ \t]*/,""); d=$0; cap=1; next}
       cap&&/^[ \t]+[^ \t]/{sub(/^[ \t]+/,""); d=d" "$0; next}
       /^[A-Za-z_-]+:/{cap=0}
       END{print d}' "$1" 2>/dev/null | sed -E "s/^[\"']//; s/[\"']\$//; s/^[>|][-+]?[ ]*//"
}
hint_of() { fm_desc "$LIB/$1/SKILL.md" | sed -E 's/\. .*//' | cut -c1-70; }

conf_get() { # berkas var -> nilai
  local line; line="$(grep -E "^$2=" "$1" | tail -1)"; line="${line#*=}"; line="${line#\"}"; line="${line%\"}"; echo "$line"
}
conf_set() { # berkas var nilai
  local f="$1" var="$2" val esc
  val="$(echo "$3" | tr -s ' ' | sed -E 's/^ +//; s/ +$//')"
  if grep -qE "^$var=" "$f"; then
    esc="$(printf '%s' "$val" | sed 's/[|&\\]/\\&/g')"
    sed -i -E "s|^$var=.*|$var=\"$esc\"|" "$f"
  else
    printf '%s="%s"\n' "$var" "$val" >> "$f"
  fi
}
# nama variabel daftar skill untuk sebuah mode (global/GLOBAL, SKILLS_<m>, atau <m> gaya lama)
conf_var_for() {
  local m="$1"
  if [ "$m" = global ]; then echo GLOBAL; return; fi
  if grep -qE "^SKILLS_$m=" "$CONF/modes.conf"; then echo "SKILLS_$m"
  elif grep -qE "^$m=" "$CONF/modes.conf"; then echo "$m"
  else echo "SKILLS_$m"; fi
}
# di mana skill aktif: "global", "konten,video", atau kosong
active_in() {
  local s="$1" m out=""
  case " $GLOBAL " in *" $s "*) out="global" ;; esac
  for m in $MODES; do
    case " $(skills_for "$m") " in *" $s "*) out="${out:+$out,}$m" ;; esac
  done
  echo "$out"
}
