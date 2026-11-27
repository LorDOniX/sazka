#!/bin/bash
rm -rf dist
node update-version.js
npm run build
# nahraje jen zmenene soubory do /www/subdom/app/sazka/ (wedos-upload, nastaveni v package.json pod klicem wedosUpload)
npx wedos-upload "$@"
