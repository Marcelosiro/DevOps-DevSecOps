#!/bin/bash

LUMEDIR="$HOME/.lume/ubuntu-noble-vanilla_latest"

# Pull ubuntu image if non-existent in system
if [ ! -d "$LUMEDIR" ]; then
  echo "pulling ubuntu-noble-vanilla:latest lume image"
  lume pull ubuntu-noble-vanilla:latest
fi

lume run ubuntu-noble-vanilla:latest