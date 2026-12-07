#!/usr/bin/env bash
#
. /etc/profile
APPNAME=nomenclature-pipeline

APPDIR=/home/rgddata/pipelines/$APPNAME
cd $APPDIR

# no 'tee' here: the caller captures the output, and the script exits with java's exit code
java -Dspring.config=$APPDIR/../properties/default_db2.xml \
    -Dlog4j.configurationFile=file://$APPDIR/properties/log4j2.xml \
    -jar lib/$APPNAME.jar "$@" 2>&1
