#!/usr/bin/env bash
set -euo pipefail

repo="${LLAMA_CPP_REPO:-$HOME/Workspace/llms/llama.cpp}"
build_dir="${LLAMA_CPP_BUILD_DIR:-$repo/build-hip}"
target="${LLAMA_AMDGPU_TARGETS:-gfx1151}"

if [[ ! -d "$repo/.git" ]]; then
    echo "==> llama.cpp repo not present.  Cloning from github…"
    mkdir -p "$(dirname "$repo")"
    git clone --depth=1 https://github.com/ggml-org/llama.cpp "$repo"
fi

echo "==> Pull latest from local llama.cpp repo…"
git -C "$repo" pull --rebase

echo "==> Clear build dir…"
rm -rf $build_dir

echo "==> Generate llama.cp cmake build files…"
# DLLAMA_NATIVE=OFF for virtualbox
# @inspiredby https://github.com/ggml-org/llama.cpp/issues/4944#issuecomment-1892059042
/usr/bin/cmake -S "$repo" -B "$build_dir" -G Ninja \
    -DGGML_HIP=OFF \
	-DLLAMA_NATIVE=OFF \
    -DCMAKE_BUILD_TYPE=Release
#    -DGGML_HIP=ON \
#    -DAMDGPU_TARGETS="$target" \
# 	 -DCMAKE_BUILD_TYPE=Release

echo "==> Build llama.cpp server executable…"
/usr/bin/cmake --build "$build_dir" --config Release -j "$(nproc)" --target llama-server llama-bench