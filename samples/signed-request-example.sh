#!/usr/bin/env bash

METHOD=POST
PATH_ONLY=/open/ac/gateway/heartbeat
BODY='{"gatewayCode":"GW-001","gatewayName":"GW-001","localIp":"192.168.x.x","versionNo":"1.0.0"}'
TS=$(date +%s)
NONCE=$(uuidgen)
SECRET_KEY="REPLACE_WITH_GATEWAY_SECRET"

SIGN_TEXT="${METHOD}
${PATH_ONLY}
${TS}
${NONCE}
${BODY}"

SIGN=$(printf "%s" "$SIGN_TEXT" | openssl dgst -sha256 -hmac "$SECRET_KEY" -binary | base64)

curl -X POST "http://localhost:7080${PATH_ONLY}" \
  -H "Content-Type: application/json" \
  -H "X-Gateway-Code: GW-001" \
  -H "X-Timestamp: ${TS}" \
  -H "X-Nonce: ${NONCE}" \
  -H "X-Signature: ${SIGN}" \
  -d "$BODY"
