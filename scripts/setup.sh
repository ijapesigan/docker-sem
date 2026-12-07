#!/bin/bash

set -e

if [ -f /run/secrets/GITHUB_PAT ]; then
    GITHUB_PAT=$(cat /run/secrets/GITHUB_PAT)
    export GITHUB_PAT
fi

if [ -n "$GITHUB_PAT" ]; then
    echo "GITHUB_PAT is set (length=$(echo -n "$GITHUB_PAT" | wc -c))"
else
    echo "GITHUB_PAT NOT set"
fi

bash install-apt.sh
bash openmx_sys.sh
bash install-cran.sh
bash rproject_sys.sh
bash rproject.sh
bash install-github.sh
# CRAN's OpenMx before 2.23.1 has the continuous-time noise covariance bug
Rscript -e "stopifnot(packageVersion('OpenMx') >= '2.23.3')"
bash mpdemo.sh
bash mplusshiny.sh
bash check.sh
bash post.sh
