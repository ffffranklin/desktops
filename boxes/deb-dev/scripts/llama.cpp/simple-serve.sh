#!/bin/bash

# -m /vagrant/models/Qwen2.5-Coder-3B-Instruct-Q4_K_M.gguf \
/home/vagrant/Workspace/llms/llama.cpp/build-hip/bin/llama-server -m /vagrant/models/Qwen3.6-27B-UD-Q4_K_XL.gguf \
    --host 0.0.0.0 \
    --threads 4 \
    -c 4096 \
    -fa on \
    --temp 0.7 \
    --top-p 0.8 \
    --top-k 20