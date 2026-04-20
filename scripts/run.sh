#!/bin/bash

export HF_ENDPOINT=https://hf-mirror.com
vllm bench throughput --model "Qwen/Qwen2.5-7B-Instruct" --dataset-name sonnet --dataset-path sonnet.txt --num-prompts 10
