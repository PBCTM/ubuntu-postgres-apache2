#!/bin/bash

#Keep running python script in backend
./app_script.sh &

#Run main apache server
apache2ctl -D FOREGROUND
