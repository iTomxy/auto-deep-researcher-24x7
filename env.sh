#!/bin/bash
set -e

CONDA_P=${1-"$HOME/miniconda3"}
CONDA_BIN=$CONDA_P/bin
ENV=ai
if [ ! -d $CONDA_P/envs/$ENV ]; then
	$CONDA_BIN/conda create --name $ENV python=3.13 -y
fi
ENV_BIN=$CONDA_P/envs/$ENV/bin
