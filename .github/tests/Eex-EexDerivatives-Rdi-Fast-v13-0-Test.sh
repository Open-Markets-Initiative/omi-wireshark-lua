set -o errexit
set -o pipefail

chown -R tester:tester .

decode=()
while read -r port; do decode+=(-d "udp.port==$port,omi.eex.eexderivatives.rdi.fast.v13.0"); done \
  < <(runuser -u tester -- tshark -r "omi-data-packets/Eex/EexDerivatives.Rdi.Fast.v13.0/Beacon.pcap" -T fields -e udp.dstport | tr -d '\r' | sort -u)

[ ${#decode[@]} -gt 0 ] || { echo "--- no udp port in capture (Beacon) ---"; exit 1; }

runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Rdi.Fast.v13.0/Beacon.pcap" \
  "${decode[@]}" \
  -X "lua_script:Eex/EexDerivatives/Rdi/Eex_EexDerivatives_Rdi_Fast_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Rdi.Fast.v13.0.Beacon.json 2> Eex.EexDerivatives.Rdi.Fast.v13.0.Beacon.json.stderr \
  || { echo "--- tshark FAILED (Beacon) ---"; cat Eex.EexDerivatives.Rdi.Fast.v13.0.Beacon.json.stderr; exit 1; }

grep "eex.eexderivatives.rdi.fast.v13.0.msgtype" Eex.EexDerivatives.Rdi.Fast.v13.0.Beacon.json
grep "eex.eexderivatives.rdi.fast.v13.0.sendercompid" Eex.EexDerivatives.Rdi.Fast.v13.0.Beacon.json
grep "eex.eexderivatives.rdi.fast.v13.0.sendersubid" Eex.EexDerivatives.Rdi.Fast.v13.0.Beacon.json
grep "eex.eexderivatives.rdi.fast.v13.0.lastmsgseqnumprocessed" Eex.EexDerivatives.Rdi.Fast.v13.0.Beacon.json
decode=()
while read -r port; do decode+=(-d "udp.port==$port,omi.eex.eexderivatives.rdi.fast.v13.0"); done \
  < <(runuser -u tester -- tshark -r "omi-data-packets/Eex/EexDerivatives.Rdi.Fast.v13.0/InstrumentIncremental.pcap" -T fields -e udp.dstport | tr -d '\r' | sort -u)

[ ${#decode[@]} -gt 0 ] || { echo "--- no udp port in capture (InstrumentIncremental) ---"; exit 1; }

runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Rdi.Fast.v13.0/InstrumentIncremental.pcap" \
  "${decode[@]}" \
  -X "lua_script:Eex/EexDerivatives/Rdi/Eex_EexDerivatives_Rdi_Fast_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json 2> Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json.stderr \
  || { echo "--- tshark FAILED (InstrumentIncremental) ---"; cat Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json.stderr; exit 1; }

grep "eex.eexderivatives.rdi.fast.v13.0.msgtype" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
grep "eex.eexderivatives.rdi.fast.v13.0.msgseqnum" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
grep "eex.eexderivatives.rdi.fast.v13.0.securityupdateaction" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
grep "eex.eexderivatives.rdi.fast.v13.0.securityid" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
grep "eex.eexderivatives.rdi.fast.v13.0.securityidsource" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
grep "eex.eexderivatives.rdi.fast.v13.0.nosecurityaltid" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
grep "eex.eexderivatives.rdi.fast.v13.0.securitytype" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
grep "eex.eexderivatives.rdi.fast.v13.0.securitystatus" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
grep "eex.eexderivatives.rdi.fast.v13.0.securitydesc" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
grep "eex.eexderivatives.rdi.fast.v13.0.securityexchange" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
grep "eex.eexderivatives.rdi.fast.v13.0.productcomplex" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
grep "eex.eexderivatives.rdi.fast.v13.0.noinstrattrib" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
grep "eex.eexderivatives.rdi.fast.v13.0.noevents" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
grep "eex.eexderivatives.rdi.fast.v13.0.instrumentpriceprecision" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
grep "eex.eexderivatives.rdi.fast.v13.0.minpriceincrement" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
grep "eex.eexderivatives.rdi.fast.v13.0.minpriceincrementclearing" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
grep "eex.eexderivatives.rdi.fast.v13.0.minpriceincrementamount" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
grep "eex.eexderivatives.rdi.fast.v13.0.maturitydate" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
grep "eex.eexderivatives.rdi.fast.v13.0.maturitymonthyear" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
grep "eex.eexderivatives.rdi.fast.v13.0.securitysubtype" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
grep "eex.eexderivatives.rdi.fast.v13.0.nomarketsegments" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentincremental.json
decode=()
while read -r port; do decode+=(-d "udp.port==$port,omi.eex.eexderivatives.rdi.fast.v13.0"); done \
  < <(runuser -u tester -- tshark -r "omi-data-packets/Eex/EexDerivatives.Rdi.Fast.v13.0/InstrumentSnapshot.pcap" -T fields -e udp.dstport | tr -d '\r' | sort -u)

[ ${#decode[@]} -gt 0 ] || { echo "--- no udp port in capture (InstrumentSnapshot) ---"; exit 1; }

runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Rdi.Fast.v13.0/InstrumentSnapshot.pcap" \
  "${decode[@]}" \
  -X "lua_script:Eex/EexDerivatives/Rdi/Eex_EexDerivatives_Rdi_Fast_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json 2> Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json.stderr \
  || { echo "--- tshark FAILED (InstrumentSnapshot) ---"; cat Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json.stderr; exit 1; }

grep "eex.eexderivatives.rdi.fast.v13.0.msgtype" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.msgseqnum" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.securityid" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.securityidsource" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.nosecurityaltid" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.securitytype" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.securitystatus" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.securitydesc" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.securityexchange" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.productcomplex" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.noinstrattrib" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.noevents" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.instrumentpriceprecision" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.minpriceincrement" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.minpriceincrementclearing" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.minpriceincrementamount" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.maturitydate" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.maturitymonthyear" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.securitysubtype" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.nomarketsegments" Eex.EexDerivatives.Rdi.Fast.v13.0.Instrumentsnapshot.json
decode=()
while read -r port; do decode+=(-d "udp.port==$port,omi.eex.eexderivatives.rdi.fast.v13.0"); done \
  < <(runuser -u tester -- tshark -r "omi-data-packets/Eex/EexDerivatives.Rdi.Fast.v13.0/MarketDataReport.pcap" -T fields -e udp.dstport | tr -d '\r' | sort -u)

[ ${#decode[@]} -gt 0 ] || { echo "--- no udp port in capture (MarketDataReport) ---"; exit 1; }

runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Rdi.Fast.v13.0/MarketDataReport.pcap" \
  "${decode[@]}" \
  -X "lua_script:Eex/EexDerivatives/Rdi/Eex_EexDerivatives_Rdi_Fast_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Rdi.Fast.v13.0.Marketdatareport.json 2> Eex.EexDerivatives.Rdi.Fast.v13.0.Marketdatareport.json.stderr \
  || { echo "--- tshark FAILED (MarketDataReport) ---"; cat Eex.EexDerivatives.Rdi.Fast.v13.0.Marketdatareport.json.stderr; exit 1; }

grep "eex.eexderivatives.rdi.fast.v13.0.msgtype" Eex.EexDerivatives.Rdi.Fast.v13.0.Marketdatareport.json
grep "eex.eexderivatives.rdi.fast.v13.0.mdreportcount" Eex.EexDerivatives.Rdi.Fast.v13.0.Marketdatareport.json
grep "eex.eexderivatives.rdi.fast.v13.0.sendersubid" Eex.EexDerivatives.Rdi.Fast.v13.0.Marketdatareport.json
grep "eex.eexderivatives.rdi.fast.v13.0.marketid" Eex.EexDerivatives.Rdi.Fast.v13.0.Marketdatareport.json
grep "eex.eexderivatives.rdi.fast.v13.0.lastmsgseqnumprocessed" Eex.EexDerivatives.Rdi.Fast.v13.0.Marketdatareport.json
grep "eex.eexderivatives.rdi.fast.v13.0.mdreportevent" Eex.EexDerivatives.Rdi.Fast.v13.0.Marketdatareport.json
grep "eex.eexderivatives.rdi.fast.v13.0.transacttime" Eex.EexDerivatives.Rdi.Fast.v13.0.Marketdatareport.json
grep "eex.eexderivatives.rdi.fast.v13.0.totnomarketsegmentreports" Eex.EexDerivatives.Rdi.Fast.v13.0.Marketdatareport.json
grep "eex.eexderivatives.rdi.fast.v13.0.totnoinstrumentreports" Eex.EexDerivatives.Rdi.Fast.v13.0.Marketdatareport.json
decode=()
while read -r port; do decode+=(-d "udp.port==$port,omi.eex.eexderivatives.rdi.fast.v13.0"); done \
  < <(runuser -u tester -- tshark -r "omi-data-packets/Eex/EexDerivatives.Rdi.Fast.v13.0/ProductSnapshot.pcap" -T fields -e udp.dstport | tr -d '\r' | sort -u)

[ ${#decode[@]} -gt 0 ] || { echo "--- no udp port in capture (ProductSnapshot) ---"; exit 1; }

runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Rdi.Fast.v13.0/ProductSnapshot.pcap" \
  "${decode[@]}" \
  -X "lua_script:Eex/EexDerivatives/Rdi/Eex_EexDerivatives_Rdi_Fast_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json 2> Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json.stderr \
  || { echo "--- tshark FAILED (ProductSnapshot) ---"; cat Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json.stderr; exit 1; }

grep "eex.eexderivatives.rdi.fast.v13.0.msgtype" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.msgseqnum" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.marketid" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.marketsegmentid" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.effectivebusinessdate" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.nexteffectivebusinessdate" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.marketsegment" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.marketsegmentstatus" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.partitionid" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.capacitygroupid" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.negotiationduration" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.noinstrumentscopes" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.norelatedmarketsegments" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.notickrules" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.nopricerangerules" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.quotesideindicator" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.quotesidemodeltype" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.fastmarketpercentage" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.checkmarketorder" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.nohhiintervals" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.nomatchrules" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
grep "eex.eexderivatives.rdi.fast.v13.0.nomdfeedtypes" Eex.EexDerivatives.Rdi.Fast.v13.0.Productsnapshot.json
