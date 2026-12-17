#!/bin/bash
# Builds and redeploys the portfolio container.

cd /home/ubuntu/linux-fundamentals-project || exit 1

docker build -t mysite:1.0 . || exit 1

docker rm -f myportfolio 2>/dev/null || true

docker run -d --name myportfolio --restart unless-stopped -p 80:80 mysite:1.0 || exit 1

/home/ubuntu/linux-fundamentals-project/scripts/healthcheck.sh
