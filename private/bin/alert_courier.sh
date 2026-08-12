#!/bin/sh

# Այս script-ը տպում է սիրուն warning հաղորդագրություններ
# BarevBox-ի style-ով branded

echo "============================================"
echo "============ BAREVBOX AHAZANG =============="
echo "============================================"
echo "$AHAZANG_TEXT"
echo "============================================"
echo "From: $AHAZANG_ANUN"
echo "============================================"

if [ -z "$AHAZANG_TEXT" ]; then
    echo "AHAZANG_TEXT-ը set արած չի։ Դուրս ենք գալիս error-ով։"
    exit 69
fi

if [ -z "$AHAZANG_ANUN" ]; then
    echo "AHAZANG_ANUN-ը set արած չի։ Դուրս ենք գալիս error-ով։"
    exit 69
fi
