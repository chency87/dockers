# Runs inside the built image, in a login shell, before the image is published.
set -euo pipefail

for tool in cargo rustc rust-analyzer node pnpm uv python codegraph starship clang ld.lld sqlite3 git; do
  printf '%s: ' "$tool"
  "$tool" --version | sed -n 1p
done
cargo clippy --version
cargo fmt --version
ffmpeg -version | sed -n 1p
dot -V
espeak-ng --version

cd "$(mktemp -d)"
echo '<h1>test</h1>' > page.html
google-chrome --headless=new --no-sandbox --disable-gpu --screenshot="$PWD/page.png" "file://$PWD/page.html"
test -s page.png
