#!/bin/sh
# OpenSSL 3 or later. Supply a trusted CA bundle as the first argument.
set -eu
cd "$(dirname "$0")/../commitments/v0.1.0"
openssl pkeyutl -verify -pubin -inkey public-key.pem -rawin \
  -in MANIFEST.tsv -sigfile MANIFEST.tsv.sig
if [ "$#" -gt 0 ]; then
  openssl ts -verify -in MANIFEST.tsv.tsr -data MANIFEST.tsv -CAfile "$1"
else
  openssl ts -verify -in MANIFEST.tsv.tsr -data MANIFEST.tsv
fi
