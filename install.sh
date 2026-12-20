#!/usr/bin/env bash
# install.sh - pasang leywonk-agent-modes. Aman dijalankan ulang; tidak menimpa editanmu.
#   bash install.sh [--agent auto|qwen|opencode|both] [--target termux|proot|codespaces|linux] [--refresh-templates] [--install-cli]
set -eu
AGENT="auto"; TARGET="linux"; REFRESH=0; INSTALL_CLI=0
while [ $# -gt 0 ]; do
  case "$1" in
    --agent) AGENT="${2:-}"; shift 2 ;;
    --target) TARGET="${2:-}"; shift 2 ;;
    --refresh-templates) REFRESH=1; shift ;;
    --install-cli) INSTALL_CLI=1; shift ;;
    -h|--help) sed -n '2,3p' "$0"; exit 0 ;;
    *) echo "Opsi tidak dikenal: $1"; exit 1 ;;
  esac
done
case "$AGENT" in auto|qwen|opencode|both) ;; *) echo "--agent harus auto|qwen|opencode|both"; exit 1 ;; esac
case "$TARGET" in termux|proot|codespaces|linux) ;; *) echo "--target harus termux|proot|codespaces|linux"; exit 1 ;; esac

ROOT="$(cd "$(dirname "$0")" && pwd)"
CONF="${QWEN_MODES_HOME:-$HOME/.qwen-modes}"
BIN="${QWEN_MODES_BIN:-$HOME/bin}"
LIB="${SKILLS_LIB:-$HOME/skills-lib}"
ASSET="${ASSET_DIR:-$HOME/assets-ref}"
WORK="${WORK_DIR:-$HOME/work}"
OC_AGENTS="${OPENCODE_AGENTS_DIR:-$HOME/.config/opencode/agents}"
mkdir -p "$CONF/templates" "$BIN" "$LIB/master" "$ASSET" "$WORK"

# put_file <src> <dst>: baru -> salin; sama -> lewati; beda -> simpan sebagai dst.new (editanmu aman)
put_file() {
  if [ ! -f "$2" ]; then cp "$1" "$2"
  elif cmp -s "$1" "$2"; then :
  else cp "$1" "$2.new"; echo "  i $(basename "$2") berbeda dari versi repo; versi repo disimpan sebagai $2.new"; fi
}
# put_block <berkas> <sumber>: blok terkelola yang idempoten; isi lain di berkas tidak disentuh
put_block() {
  local f="$1" src="$2" b="# >>> leywonk-agent-modes >>>" e="# <<< leywonk-agent-modes <<<"
  mkdir -p "$(dirname "$f")"; touch "$f"
  sed -i "/^$b\$/,/^$e\$/d" "$f"
  if [ -s "$f" ] && [ "$(tail -c1 "$f" | wc -l)" -eq 0 ]; then echo >> "$f"; fi
  { printf '%s\n' "$b"; cat "$src"; printf '%s\n' "$e"; } >> "$f"
}

# --- agen target (ditentukan dulu agar modes.conf baru langsung benar)
WANT_QWEN=0; WANT_OC=0
case "$AGENT" in
  qwen) WANT_QWEN=1 ;;
  opencode) WANT_OC=1 ;;
  both) WANT_QWEN=1; WANT_OC=1 ;;
  auto)
    { command -v qwen >/dev/null 2>&1 || [ -d "$HOME/.qwen" ]; } && WANT_QWEN=1
    { command -v opencode >/dev/null 2>&1 || [ -d "$HOME/.config/opencode" ]; } && WANT_OC=1
    [ "$WANT_QWEN" -eq 1 ] || [ "$WANT_OC" -eq 1 ] || WANT_QWEN=1 ;;
esac
# --- pasang CLI agen lewat npm bila diminta (--install-cli)
if [ "$INSTALL_CLI" -eq 1 ]; then
  if ! command -v npm >/dev/null 2>&1; then
    echo "  ! npm tidak ada; pasang Node.js 22+ dulu, lalu ulangi dengan --install-cli"
  else
    NODE_MAJOR="$(node -p 'process.versions.node.split(".")[0]' 2>/dev/null || echo 0)"
    if [ "$WANT_QWEN" -eq 1 ] && ! command -v qwen >/dev/null 2>&1; then
      if [ "${NODE_MAJOR:-0}" -lt 22 ]; then echo "  ! Node.js $NODE_MAJOR terlalu lama untuk Qwen CLI (butuh 22+); dilewati"
      else npm install -g @qwen-code/qwen-code@latest || echo "  ! gagal memasang Qwen CLI"; fi
    fi
    if [ "$WANT_OC" -eq 1 ] && ! command -v opencode >/dev/null 2>&1; then
      if [ -n "${TERMUX_VERSION:-}" ] && [ "$TARGET" = "termux" ]; then
        echo "  i OpenCode resmi (npm) tidak jalan native di Termux. Pilihan: (a) build Bionic komunitas, TIDAK resmi (murafdev/opencode-termux, DARKBOYJYOTI/termux-opencode): baca installer-nya, pin ke tag versi, pasang sendiri (README 6.1b); (b) proot Debian (README 6.2). install.sh tidak mengunduh skrip pihak ketiga."
      else npm install -g opencode-ai || echo "  ! gagal memasang OpenCode"; fi
    fi
  fi
fi
AGENTS_VAL=""
[ "$WANT_QWEN" -eq 1 ] && AGENTS_VAL="qwen"
[ "$WANT_OC" -eq 1 ] && AGENTS_VAL="${AGENTS_VAL:+$AGENTS_VAL }opencode"
DEFAULT_VAL="${AGENTS_VAL%% *}"

# --- konfigurasi (tidak menimpa)
if [ ! -f "$CONF/modes.conf" ]; then
  cp "$ROOT/config/modes.conf.example" "$CONF/modes.conf"
  printf 'AGENTS="%s"\nDEFAULT_AGENT="%s"\n' "$AGENTS_VAL" "$DEFAULT_VAL" >> "$CONF/modes.conf"
elif ! grep -q '^AGENTS=' "$CONF/modes.conf"; then
  echo "  i modes.conf lama tidak punya AGENTS; agen dideteksi otomatis. Untuk menetapkan: tambahkan AGENTS=\"$AGENTS_VAL\" ke $CONF/modes.conf"
fi
put_file "$ROOT/config/repos.txt" "$CONF/repos.txt"
put_file "$ROOT/config/assets.txt" "$CONF/assets.txt"
put_file "$ROOT/config/compliance-terms.txt" "$CONF/compliance-terms.txt"
[ -f "$CONF/profile.md" ] || cp "$ROOT/config/profile.md.example" "$CONF/profile.md"
for t in coding konten video; do
  if [ "$REFRESH" -eq 1 ] && [ -f "$CONF/templates/$t.md" ] && ! cmp -s "$ROOT/templates/$t.md" "$CONF/templates/$t.md"; then
    cp "$CONF/templates/$t.md" "$CONF/templates/$t.md.bak"; cp "$ROOT/templates/$t.md" "$CONF/templates/$t.md"; rm -f "$CONF/templates/$t.md.new"
    echo "  i template $t.md diperbarui (cadangan: $t.md.bak)"
  else
    put_file "$ROOT/templates/$t.md" "$CONF/templates/$t.md"
  fi
done
put_file "$ROOT/templates/brief.schema.json" "$CONF/templates/brief.schema.json"

# --- skill master (terkelola; cadangan bila berbeda)
if [ -f "$LIB/master/SKILL.md" ] && ! cmp -s "$ROOT/skills/master/SKILL.md" "$LIB/master/SKILL.md"; then
  cp "$LIB/master/SKILL.md" "$LIB/master/SKILL.md.bak"; echo "  i master lama dicadangkan: $LIB/master/SKILL.md.bak"
fi
cp "$ROOT/skills/master/SKILL.md" "$LIB/master/SKILL.md"

# --- agen
if [ "$WANT_QWEN" -eq 1 ]; then
  mkdir -p "$HOME/.qwen/agents"
  put_block "$HOME/.qwen/QWEN.md" "$ROOT/templates/AGENTS.md.base"
  sed -i '/^# qwen-master$/,+1d' "$HOME/.qwen/QWEN.md" 2>/dev/null || true   # sisa pemasang lama
  for a in scout reviewer drafter; do put_file "$ROOT/agents/$a.md" "$HOME/.qwen/agents/$a.md"; done
  echo "ok  Qwen: kontrak -> ~/.qwen/QWEN.md, subagent -> ~/.qwen/agents/"
fi
if [ "$WANT_OC" -eq 1 ]; then
  mkdir -p "$OC_AGENTS"
  put_block "$HOME/.config/opencode/AGENTS.md" "$ROOT/templates/AGENTS.md.base"
  for a in scout reviewer drafter; do put_file "$ROOT/agents-opencode/$a.md" "$OC_AGENTS/$a.md"; done
  echo "ok  OpenCode: kontrak -> ~/.config/opencode/AGENTS.md, subagent -> $OC_AGENTS/"
fi

# --- perintah
for f in "$ROOT"/bin/*; do cp "$f" "$BIN/"; chmod +x "$BIN/$(basename "$f")"; done
for rc in "$HOME/.bashrc" "$HOME/.zshrc"; do
  if [ -f "$rc" ] || [ "$rc" = "$HOME/.bashrc" ]; then
    grep -qsE 'LEYWONK-AGENT-MODES|QWEN-MODES-PATH' "$rc" 2>/dev/null || \
      printf '\n# LEYWONK-AGENT-MODES\nexport PATH="$HOME/bin:$PATH"\n' >> "$rc"
  fi
done
export PATH="$BIN:$PATH"
if [ "$REFRESH" -eq 1 ]; then "$BIN/mode" sync --reset || true; else "$BIN/mode" sync || true; fi

case "$TARGET" in
  termux) echo "tip termux: jalankan 'termux-wake-lock'; simpan semua di ~ (bukan ~/storage, tidak mendukung symlink)." ;;
  proot) echo "tip proot: HOME proot terpisah dari Termux; jalankan install dan skills-fetch di dalam proot juga." ;;
  codespaces) echo "tip codespaces: tempat render berat (Remotion/FFmpeg) dan tsc --noEmit." ;;
esac
[ "$WANT_QWEN" -eq 1 ] && ! command -v qwen >/dev/null 2>&1 && echo "catatan: 'qwen' belum terpasang -> npm install -g @qwen-code/qwen-code@latest (Node.js 22+)"
[ "$WANT_OC" -eq 1 ] && ! command -v opencode >/dev/null 2>&1 && echo "catatan: 'opencode' belum terpasang -> README 6.1b (HP: build Bionic komunitas) atau 6.2 (proot Debian)"
cat <<DONE

Selesai ($TARGET / agen: ${AGENTS_VAL}). Langkah berikutnya:
  source ~/.bashrc
  mode doctor           # cek kebutuhan (git, node, python3, agen, symlink)
  skills-fetch          # clone repo skill ke ~/skills-src dan isi ~/skills-lib
  mode list             # lihat perkiraan token per mode
  mode check --fix      # audit rujukan khusus Claude
  skill-find <kata>     # cari skill di gudang (atau tanya master: "skill apa untuk video?")
  home                  # menu awal: status + menu angka (home --autostart on = status saat Termux dibuka)
  mode konten           # atau: mode coding | mode video   (tambah -a opencode untuk OpenCode)
DONE
