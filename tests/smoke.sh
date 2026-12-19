#!/usr/bin/env bash
# tests/smoke.sh - uji menyeluruh tanpa internet dan tanpa LLM (HOME sementara, agen palsu, repo skill lokal).
#   bash tests/smoke.sh
set -u
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
export HOME="$T/home"; mkdir -p "$HOME" "$T/fakebin"
export PATH="$HOME/bin:$T/fakebin:$PATH"
PASS=0; FAIL=0
ok()   { PASS=$((PASS+1)); echo "  ok   $*"; }
bad()  { FAIL=$((FAIL+1)); echo "  FAIL $*"; }
chk()  { local d="$1"; shift; if "$@" >/dev/null 2>&1; then ok "$d"; else bad "$d"; fi; }
nchk() { local d="$1"; shift; if "$@" >/dev/null 2>&1; then bad "$d"; else ok "$d"; fi; }

for a in qwen opencode; do
  printf '#!/usr/bin/env bash\necho "FAKE-%s cwd=$PWD args=$*"\n' "$a" > "$T/fakebin/$a"; chmod +x "$T/fakebin/$a"
done

echo "== install"
chk "install qwen+opencode" bash "$ROOT/install.sh" --agent both --target linux
chk "install ulang aman" bash "$ROOT/install.sh" --agent both --target linux
chk "modes.conf punya AGENTS" grep -q '^AGENTS="qwen opencode"' "$HOME/.qwen-modes/modes.conf"
chk "kontrak Qwen" grep -q 'leywonk-agent-modes' "$HOME/.qwen/QWEN.md"
chk "kontrak OpenCode" grep -q 'leywonk-agent-modes' "$HOME/.config/opencode/AGENTS.md"
chk "subagent Qwen" test -f "$HOME/.qwen/agents/scout.md"
chk "subagent OpenCode" test -f "$HOME/.config/opencode/agents/reviewer.md"
chk "blok kontrak tidak ganda" test "$(grep -c '>>> leywonk-agent-modes' "$HOME/.qwen/QWEN.md")" -eq 1
chk "master aktif di Qwen" test -L "$HOME/.qwen/skills/master"
chk "master aktif di OpenCode" test -L "$HOME/.config/opencode/skills/master"

echo "== skills-fetch (repo lokal)"
R="$T/src/owner/skillrepo"; mkdir -p "$R"
for s in caveman ig-plan ig-caption yt-script writing-plans; do
  mkdir -p "$R/$s"; printf -- '---\nname: %s\ndescription: skill uji %s\n---\nisi\n' "$s" "$s" > "$R/$s/SKILL.md"
done
printf -- 'lihat ${CLAUDE_PLUGIN_ROOT}/skills/caveman/a.md dan ~/.claude/skills/caveman/b.md\n' >> "$R/caveman/SKILL.md"
( cd "$R" && git init -q && git add -A && git -c user.name=t -c user.email=t@t commit -qm init )
printf 'file://%s\n' "$R" > "$T/repos.txt"
chk "skills-fetch" env REPOS_FILE="$T/repos.txt" skills-fetch
chk "skill masuk gudang" test -f "$HOME/skills-lib/ig-plan/SKILL.md"
chk "master tidak tertimpa" grep -q 'Orkestrator' "$HOME/skills-lib/master/SKILL.md"

echo "== mode"
chk "doctor" mode doctor
chk "list" mode list
chk "sync" mode sync
chk "skill mode konten di Qwen" test -L "$HOME/work/konten/.qwen/skills/ig-plan"
chk "skill mode konten di OpenCode" test -L "$HOME/work/konten/.opencode/skills/ig-plan"
chk "QWEN.md mode" test -f "$HOME/work/konten/QWEN.md"
chk "AGENTS.md mode" test -f "$HOME/work/konten/AGENTS.md"
nchk "check gagal bila skill hilang/path Claude" mode check
chk "check --fix memperbaiki path Claude" bash -c 'mode check --fix >/dev/null; ! grep -rq "CLAUDE_PLUGIN_ROOT\|\.claude/skills" "$HOME/skills-lib/caveman"'
out="$(mode konten 2>&1)";            echo "$out" | grep -q 'FAKE-qwen cwd=.*work/konten'     && ok "mode konten -> qwen"      || bad "mode konten -> qwen ($out)"
out="$(mode -a opencode konten 2>&1)"; echo "$out" | grep -q 'FAKE-opencode cwd=.*work/konten' && ok "mode -a opencode konten" || bad "mode -a opencode ($out)"
out="$(MODE_AGENT=opencode mode coding x y 2>&1)"; echo "$out" | grep -q 'FAKE-opencode.*args=x y' && ok "MODE_AGENT + argumen" || bad "MODE_AGENT ($out)"
nchk "agen tidak dikenal ditolak" mode -a salah konten
nchk "mode tidak dikenal ditolak" mode ngawur
mkdir -p "$T/proj"; ( cd "$T/proj" && mode -a opencode here coding >/dev/null 2>&1 ); chk "mode here (opencode)" test -L "$T/proj/.opencode/skills/caveman"
chk "mode here tidak menyentuh .qwen" test ! -e "$T/proj/.qwen"
out="$(mode safe 2>&1)"; echo "$out" | grep -q 'FAKE-qwen' && ok "mode safe" || bad "mode safe ($out)"
sed -i 's/^#\?LINK_MODE=.*/LINK_MODE="copy"/' "$HOME/.qwen-modes/modes.conf"; mode sync >/dev/null 2>&1
chk "LINK_MODE=copy: salinan nyata" bash -c '[ -d "$HOME/work/konten/.opencode/skills/ig-plan" ] && [ ! -L "$HOME/work/konten/.opencode/skills/ig-plan" ] && [ -f "$HOME/work/konten/.opencode/skills/ig-plan/.leywonk-managed" ]'
sed -i 's/^LINK_MODE=.*/LINK_MODE="link"/' "$HOME/.qwen-modes/modes.conf"; mode sync >/dev/null 2>&1
chk "kembali ke symlink, salinan lama bersih" test -L "$HOME/work/konten/.opencode/skills/ig-plan"

echo "== mode check --code"
mkdir -p "$T/code"; echo 'console.log(1)' > "$T/code/a.js"; echo '{"a":1}' > "$T/code/a.json"
chk "code-check bersih" mode check --code "$T/code"
echo 'function (' > "$T/code/b.js"
nchk "code-check menangkap JS rusak" mode check --code "$T/code"
rm "$T/code/b.js"; echo '{bad' > "$T/code/b.json"
nchk "code-check menangkap JSON rusak" mode check --code "$T/code"

echo "== out-check"
D="$HOME/work/konten/output/uji"; mkdir -p "$D"
printf '{"slug":"uji","ver":2,"updated":"2026-12-19","mode":"konten","topic":"tes"}\n' > "$D/brief.json"
printf 'naskah utama\n' > "$D/master-script.md"
printf 'source: master-script.md@ver=2\nisi turunan\n' > "$D/ig-caption.md"
chk "PASS normal" out-check uji
printf 'source: master-script.md@ver=1\n' > "$D/ig-caption.md"
nchk "versi basi ditolak" out-check uji
printf 'source: master-script.md@ver=2\nLayanan ini AMAN dan pasti cair\n' > "$D/ig-caption.md"
nchk "kata terlarang ditolak (huruf besar)" out-check uji
printf 'source: master-script.md@ver=2\nkeamanan data\n' > "$D/ig-caption.md"
chk "kata utuh: 'keamanan' lolos" out-check uji
printf 'source: master-script.md@ver=2\ntoken ghp_abcdefghijklmnopqrstuvwxyz0123\n' > "$D/ig-caption.md"
nchk "rahasia terdeteksi" out-check uji
printf 'source: master-script.md@ver=2\nok\n' > "$D/ig-caption.md"
printf '{"ver":1}\n' > "$D/remotion-props.json"
nchk "remotion-props ver beda ditolak" out-check uji
printf '{"ver":2}\n' > "$D/remotion-props.json"
chk "remotion-props ver cocok" out-check uji
mv "$HOME/.qwen-modes/compliance-terms.txt" "$T/ct.bak"
out-check uji >/dev/null 2>&1; [ $? -eq 2 ] && ok "gagal tertutup (exit 2) tanpa daftar kata" || bad "gagal tertutup"
mv "$T/ct.bak" "$HOME/.qwen-modes/compliance-terms.txt"

echo "== audit tambahan"
# skills-fetch kedua kali = update, tidak menggandakan, tidak menimpa master
chk "skills-fetch ulang (update)" env REPOS_FILE="$T/repos.txt" skills-fetch
chk "jumlah skill stabil" test "$(ls "$HOME/skills-lib" | wc -l)" -eq 6
# nama frontmatter tidak cocok folder -> info untuk OpenCode
mkdir -p "$HOME/skills-lib/ig-human"; printf -- '---\nname: Ig Human\ndescription: x\n---\n' > "$HOME/skills-lib/ig-human/SKILL.md"
mode check 2>&1 | grep -q "nama-frontmatter='Ig Human'" && ok "check menandai nama skill ketidakcocokan" || bad "check nama skill"
# mode here: .git/info/exclude terisi, AGENTS.md lama tidak ditimpa dan diberi tahu
mkdir -p "$T/repo2/.git/info"; echo "# punyaku" > "$T/repo2/AGENTS.md"
out="$( cd "$T/repo2" && mode -a opencode here coding 2>&1 )"
grep -qxF ".opencode/skills/" "$T/repo2/.git/info/exclude" && ok "mode here mengecualikan symlink dari git" || bad "git exclude"
echo "$out" | grep -q "AGENTS.md sudah ada" && ok "mode here memberi tahu AGENTS.md lama tidak ditimpa" || bad "pemberitahuan AGENTS.md ($out)"
grep -q "punyaku" "$T/repo2/AGENTS.md" && ok "AGENTS.md pengguna utuh" || bad "AGENTS.md tertimpa"
# mode sync --reset: instruksi mode diganti template, cadangan dibuat
echo "edit manual" >> "$HOME/work/konten/QWEN.md"; mode sync --reset >/dev/null 2>&1
test -f "$HOME/work/konten/QWEN.md.bak" && cmp -s "$HOME/work/konten/QWEN.md" "$HOME/.qwen-modes/templates/konten.md" && ok "sync --reset + cadangan .bak" || bad "sync --reset"
# out-check dari folder lain (cari ke ~/work/konten/output)
( cd / && out-check uji >/dev/null 2>&1 ) && ok "out-check jalan dari folder mana pun" || bad "out-check dari /"
# agen = opencode saja: tidak menyentuh ~/.qwen
H2="$T/h2"; mkdir -p "$H2"; HOME="$H2" bash "$ROOT/install.sh" --agent opencode >/dev/null 2>&1
test ! -e "$H2/.qwen" && test -f "$H2/.config/opencode/AGENTS.md" && ok "--agent opencode tidak menyentuh ~/.qwen" || bad "--agent opencode"
# modes.conf lama tanpa AGENTS: deteksi otomatis tetap jalan
H3="$T/h3"; mkdir -p "$H3"; HOME="$H3" bash "$ROOT/install.sh" --agent both >/dev/null 2>&1
sed -i '/^AGENTS=/d;/^DEFAULT_AGENT=/d' "$H3/.qwen-modes/modes.conf"
HOME="$H3" PATH="$H3/bin:$PATH" mode sync 2>&1 | grep -q "agen: qwen opencode" && ok "tanpa AGENTS: deteksi otomatis" || bad "deteksi otomatis"
# --install-cli dengan npm palsu
mkdir -p "$T/fb2"; printf '#!/usr/bin/env bash\necho "$@" >> "$NPMLOG"\n' > "$T/fb2/npm"; printf '#!/usr/bin/env bash\necho 22\n' > "$T/fb2/node"; chmod +x "$T/fb2/npm" "$T/fb2/node"
H4="$T/h4"; mkdir -p "$H4"; NPMLOG="$T/npm.log" HOME="$H4" PATH="$T/fb2:/usr/bin:/bin" bash "$ROOT/install.sh" --agent both --install-cli >/dev/null 2>&1
grep -q "@qwen-code/qwen-code@latest" "$T/npm.log" && grep -q "opencode-ai" "$T/npm.log" && ok "--install-cli memanggil npm untuk keduanya" || bad "--install-cli"
: > "$T/npm.log"; H5="$T/h5"; mkdir -p "$H5"; NPMLOG="$T/npm.log" TERMUX_VERSION=0.118 HOME="$H5" PATH="$T/fb2:/usr/bin:/bin" bash "$ROOT/install.sh" --agent both --target termux --install-cli >/dev/null 2>&1
grep -q "opencode-ai" "$T/npm.log" && bad "Termux: opencode-ai seharusnya TIDAK dipasang lewat npm" || ok "Termux: OpenCode dilewati (arahkan ke proot)"
# doctor di lingkungan menyerupai Termux
TERMUX_VERSION=0.118 mode doctor 2>&1 | grep -q "Termux 0.118" && ok "doctor mengenali Termux" || bad "doctor Termux"

echo
echo "HASIL: $PASS lulus, $FAIL gagal"
[ "$FAIL" -eq 0 ]
