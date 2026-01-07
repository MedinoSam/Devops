#!/bin/bash
#!/usr/bin/env bash
export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"

dir=$(pwd)
dirformated=${dir////_}
var=$(date +%Y-%m-%d)
dateformated="${var}_backup"
echo $dateformated
dateformated+="$dirformated"
echo $dateformated
tar -cvzf ${dateformated}.tar.gz $dir

