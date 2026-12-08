#!/bin/bash
set -x

REPO="https://github.com/Lsjsosj/valeryn_xiaomi_sm6115"
RAW="https://raw.githubusercontent.com/Lsjsosj/valeryn_xiaomi_sm6115/refs/heads/build-actions"

curl -fsSL -o build_vanilla.sh "$RAW/build_vanilla.sh" || exit 1
curl -fsSL -o build_ksun3.sh "$RAW/build_ksun3.sh" || exit 1

mkdir -p build
cd build || exit 1
rm -rf kernel
git clone "$REPO" kernel || exit 1
cd kernel || exit 1
git config user.email "user@localhost"
git config user.name "user"

# vanilla (droidspaces: android16 + extra config flags)
rm -rf *
git reset --hard
git switch droidspaces || exit 1
git switch -c build-vanilla || exit 1
bash ../../build_vanilla.sh
if [ $? -eq 0 ] ; then
   cp 4.19*.zip ../../4.19-A16-valeryn-`date +'%d.%m.%y-%H%M'`.zip
else
   echo FAILED
   exit 1
fi

# ksun3 (droidspaces-susfs: android16-susfs-2.3.0 + extra config flags)
rm -rf *
git reset --hard
git switch droidspaces-susfs || exit 1
git switch -c build-ksun3 || exit 1
bash ../../build_ksun3.sh
if [ $? -eq 0 ] ; then
   cp 4.19*.zip ../../4.19-A16-valeryn-ksun-3.2.0-`date +'%d.%m.%y-%H%M'`.zip
else
   echo FAILED
   exit 1
fi

exit 0
