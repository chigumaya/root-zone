#!/bin/sh

server="lax.xfr.dns.icann.org"
#server="iad.xfr.dns.icann.org"

dig +norec +noall +ans +onesoa @$server . axfr > root.zone.new
awk 'NR==1 && $4=="SOA" {print $7}' root.zone.new > serial.new
if cmp serial.new serial.txt >/dev/null; then
  rm root.zone.new serial.new
  exit
fi
mv root.zone.new root.zone
mv serial.new serial.txt
awk 'NR==1 {$7=0} $4=="RRSIG"||$4=="NSEC" {next} {print}' root.zone > root-unsigned.zone
