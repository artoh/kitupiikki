#!/bin/bash

BUILDIR=build-linux-qt6
QMAKE=~/Qt/6.12.0/gcc_64/bin/qmake

DISTDIR=../dist
VERSION=5.12-devel
LIBSSLPATH=/usr/lib/x86_64-linux-gnu/libssl.so.3
LIBCRYPTOPATH=/usr/lib/x86_64-linux-gnu/libcrypto.so.3
LIBDIR=/usr/lib/x86_64-linux-gnu

# Ubuntu 22.04 asentaa osan NSS-moduuleista alihakemistoon nss/
nsspolku() {
    if [ -e $LIBDIR/nss/$1 ]; then echo $LIBDIR/nss/$1; else echo $LIBDIR/$1; fi
}

export QMAKE=$QMAKE


rm -R $BUILDIR
set -e
mkdir -p $BUILDIR 
cd $BUILDIR

$QMAKE ../kitsas/kitsas.pro -spec linux-g++ "CONFIG+=release" && make qmake_all

make -j 20

wget https://github.com/linuxdeploy/linuxdeploy/releases/download/continuous/linuxdeploy-x86_64.AppImage

wget https://github.com/linuxdeploy/linuxdeploy-plugin-qt/releases/download/continuous/linuxdeploy-plugin-qt-x86_64.AppImage

chmod +x linuxdeploy*.AppImage

./linuxdeploy-x86_64.AppImage --appdir AppDir -e kitsas -i ../kitsas.png -d ../kitsas.desktop \
    -l $LIBSSLPATH \
    -l $LIBCRYPTOPATH \
    -l $(nsspolku libsoftokn3.so) \
    -l $(nsspolku libfreeblpriv3.so) \
    -l $(nsspolku libfreebl3.so) \
    -l $(nsspolku libnssdbm3.so) \
    -l $(nsspolku libnssckbi.so)

# NSS lataa nämä moduulit dlopenilla, joten linuxdeploy ei löydä niitä itse
cp $(nsspolku libsoftokn3.chk) $(nsspolku libfreeblpriv3.chk) $(nsspolku libfreebl3.chk) $(nsspolku libnssdbm3.chk) AppDir/usr/lib/

./linuxdeploy-plugin-qt-x86_64.AppImage --appdir AppDir \
    --exclude-library libqsqlmimer.so \
    --exclude-library libqsqlodbc.so \
    --exclude-library libqsqlmysql.so \
    --exclude-library libqsqlpsql.so \
    --exclude-library libqsqloci.so \
    --exclude-library libqsqlibase.so

./linuxdeploy-x86_64.AppImage --appdir AppDir --output appimage

cp Kitsas*.AppImage $DISTDIR/Kitsas-$VERSION-x86_64.AppImage

