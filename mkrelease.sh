#!/usr/bin/env bash

# After building Zynthian, run this script to build the release.

PLUGNAME=zPianoRes

ZYN=true
if [[ $1 == "-z" ]] ; then
    ZYN=true
    shift
fi

if $ZYN ; then
    VERSION=$(git describe --tags --abbrev=0)
else
    VERSION=$(IFS=$' \r\n' /mnt/c/Softs/JUCE/Projucer.exe --get-version $PLUGNAME.jucer)
    strip CRLF from Win version of Projucer
    VERSION=$(echo $VERSION | sed -e "s:\r::" -e "s:\n::" )
    VERSION="v$VERSION"
fi
read -p "Version = '$VERSION'. Hit ENTER to continue" ANSWER

FORMAT=lv2
ARCHITECTURE=$FORMAT-arm64
BUILDDIR=build

ZIP=$PLUGNAME-$ARCHITECTURE.tar.gz

set -ex

TMPDIR=/tmp/$PLUGNAME
rm -rf  $TMPDIR
mkdir -p $TMPDIR
rm -rf Artifacts
mkdir -p Artifacts

cp -r $BUILDDIR/$PLUGNAME.$FORMAT $PLUGNAME.$FORMAT
cp release-readme/README-$ARCHITECTURE.txt $TMPDIR
tar -czvf Artifacts/$ZIP -C $TMPDIR .
