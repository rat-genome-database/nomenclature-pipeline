# Shell script to run the nomenclature pipeline
#
APPHOME=/home/rgddata/pipelines/nomenclature-pipeline
SERVER=`hostname -s | tr '[a-z]' '[A-Z]'`

$APPHOME/_run.sh > $APPHOME/run.log 2>&1
STATUS=$?

#send summary email
EMAIL_LIST=mtutaj@mcw.edu
if [ "$SERVER" = "REED" ]; then
  EMAIL_LIST="rgd.devops@mcw.edu jrsmith@mcw.edu"
fi

if [ $STATUS -eq 0 ]; then
  mailx -s "[$SERVER] nomenclature-pipeline OK" $EMAIL_LIST < ${APPHOME}/logs/summary.log
else
  mailx -s "[$SERVER] nomenclature-pipeline FAILED (exit code $STATUS)" $EMAIL_LIST < ${APPHOME}/run.log
fi
