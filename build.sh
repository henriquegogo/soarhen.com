#!/bin/sh

if ! command -v xsltproc >/dev/null 2>&1
then
  echo "You need 'xsltproc' installed"
  exit 1
fi

xsltproc site.xsl site.xml

echo "Done"
