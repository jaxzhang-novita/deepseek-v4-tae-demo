#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if [[ -d "/Library/TeX/texbin" ]]; then
  export PATH="/Library/TeX/texbin:$PATH"
fi

die() {
  printf 'Error: %s\n' "$*" >&2
  exit 1
}

info() {
  printf '\n==> %s\n' "$*"
}

command_exists() {
  command -v "$1" >/dev/null 2>&1
}

command_exists uv || die "uv is not available on PATH. Install it from https://docs.astral.sh/uv/ first."

if [[ "$(uname -s)" == "Darwin" ]]; then
  command_exists brew || die "Homebrew is required on macOS to install Manim audio/video build dependencies."
  info "Ensuring macOS system dependencies"
  brew install portaudio pkg-config cairo pango ffmpeg sox
  if ! command_exists latex || ! command_exists dvisvgm; then
    if brew list --cask mactex >/dev/null 2>&1; then
      die "MacTeX is installed, but latex/dvisvgm is not on PATH. Add /Library/TeX/texbin to PATH and rerun this script."
    fi
    brew install --cask basictex
    export PATH="/Library/TeX/texbin:$PATH"
  fi
else
  command_exists ffmpeg || die "ffmpeg is required. Install it with your system package manager."
  command_exists sox || die "sox is required. Install it with your system package manager."
  command_exists latex || die "latex is required. Install TeX Live with your system package manager."
  command_exists dvisvgm || die "dvisvgm is required. Install TeX Live with your system package manager."
fi

info "Creating uv-managed Python 3.12 environment"
if [[ -x ".venv/bin/python" ]]; then
  .venv/bin/python --version
else
  uv venv --python 3.12.8 .venv
fi

info "Installing Python dependencies"
uv pip install -r requirements.txt

info "Ensuring Kokoro TTS model files exist"
mkdir -p models
if [[ ! -f "models/kokoro-v0_19.onnx" ]]; then
  curl -L \
    https://github.com/thewh1teagle/kokoro-onnx/releases/download/model-files/kokoro-v0_19.onnx \
    -o models/kokoro-v0_19.onnx
fi
if [[ ! -f "models/voices.bin" ]]; then
  curl -L \
    https://github.com/thewh1teagle/kokoro-onnx/releases/download/model-files/voices.bin \
    -o models/voices.bin
fi

info "uv environment is ready"
.venv/bin/python --version
printf 'Next: copy .env.template to .env, fill DEEPSEEK_API_KEY, then run:\n'
printf '  bash scripts/run_deepseek_v4_principles_demo.sh\n'
