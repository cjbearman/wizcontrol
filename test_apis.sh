#!/bin/bash
ENDPOINT="http://10.0.0.4:12120"
CT="Content-Type: application/json"
AC="Accept: application/json"

if [ $# -ne 1 ]; then
	echo "test_apis.sh type"
	exit 1
fi

if [ "$1" == "lock_office_green" ]; then

	curl -v ${ENDPOINT}/lock -H "${CT}" -H "${AC}" \
	-d '{"targets":["office_lights"],"for":"5s","color":"#00ff00"}'
	exit 1
fi

if [ "$1" == "lock_office_multi" ]; then
	curl -v ${ENDPOINT}/lock -H "${CT}" -H "${AC}" \
	-d '{"targets":["office_lights"],"for":"5s","color":["#00ff00", "#ff0000", "#0000ff"]}'
	exit 1
fi

if [ "$1" == "xmas" ]; then
	curl -v ${ENDPOINT}/addscenes -H "${CT}" -H "${AC}" \
	-d '{"scenes":"xmas","clear_existing":true,"for":"10m"}'
	exit 1
fi

	
if [ "$1" == "wx_extreme" ]; then
	curl -v ${ENDPOINT}/addscenes -H "${CT}" -H "${AC}" \
	-d '{"scenes":["wx_extreme"],"clear_existing":true,"for":"1m"}'
	exit 1
fi

if [ "$1" == "wx_severe" ]; then
	curl -v ${ENDPOINT}/addscenes -H "${CT}" -H "${AC}" \
	-d '{"scenes":["wx_severe"],"clear_existing":true,"for":"1m"}'
	exit 1
fi

if [ "$1" == "wx_off" ]; then
	curl -v ${ENDPOINT}/delscenes -H "${CT}" -H "${AC}" \
	-d '{"groups":["wx"]}'
	exit 1
fi


if [ "$1" == "office_blue" ]; then
	curl -v ${ENDPOINT}/addscenes -H "${CT}" -H "${AC}" \
	-d '{"scenes":["office_blueish"],"clear_existing":true,"for":"1m"}'
	exit 1
fi
	
if [ "$1" == "office_warm" ]; then

	curl -v ${ENDPOINT}/addscenes -H "${CT}" -H "${AC}" \
	-d '{"scenes":["office_warm"],"clear_existing":true,"for":"1m"}'
	exit 1
fi
	

if [ "$1" == "reset" ]; then
	curl -v ${ENDPOINT}/reset -H "${CT}" -H "${AC}" -X POST 
	exit 1
fi


if [ "$1" == "unpause" ]; then
	curl -v ${ENDPOINT}/unpause -H "${CT}" -H "${AC}" -X POST 
	exit 1
fi


if [ "$1" == "pause" ]; then
	curl -v ${ENDPOINT}/pause -H "${CT}" -H "${AC}" -X POST 
	exit 1
fi


echo "provide a valid type"
