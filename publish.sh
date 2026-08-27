#!/bin/sh

cd ~/Documents/Blog
zola build && \
cp -r public/* repository/ && \
cd repository && \
git add . && \
git commit -m "Site updated at $(date -u --rfc-3339=seconds)"
git push origin master && \
cd -
