#!/bin/bash
export TOKEN=YOUR_TOKEN
FILE_RAW=$(curl -s -H "Accept: application/vnd.github.raw+json" -H "Authorization: token $TOKEN" https://api.github.com/repos/githubanotaai/kong-plugins/contents/jwt-signature-validator/handler.lua)

cat <<EOF
kind: ConfigMap
apiVersion: v1
metadata:
  name: jwt-signature-validator
data:
  - handler.lua: | 
$(echo -e "$FILE_RAW" | sed $'s/^/  /')
EOF

