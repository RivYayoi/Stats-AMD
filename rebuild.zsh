#!/bin/zsh -f
set -eu
cd "${0:A:h}"
here=$PWD
shasum -a 256 -c SHA256
work=$(mktemp -d /tmp/StatsAMD.XXXXXXXX)
mkdir "$work/src"
cd "$work/src"
tar -xzf "$here/Stats-3.1.6-source.tar.gz"
git apply "$here/AMDZenPM.patch"
for stage in kit sensors pack; do
    /bin/zsh -ef "$here/$stage.sh"
done
echo "已生成 $work/Stats AMD.app，未安装。"
