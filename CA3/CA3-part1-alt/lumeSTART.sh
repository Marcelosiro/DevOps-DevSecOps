#!/bin/bash

LUMEDIR="$HOME/.lume/ubuntu-noble-vanilla_latest"

# Pull ubuntu image if non-existent in system
if [ ! -d "$LUMEDIR" ]; then
  echo "pulling ubuntu-noble-vanilla:latest lume image"
  lume pull ubuntu-noble-vanilla:latest
fi

lume run ubuntu-noble-vanilla:latest --shared-dir /Users/vitorbarros/switchdev/devopsCA/devops2526-1251995-1252009/CA3/CA3-part1-alt/shared:rw