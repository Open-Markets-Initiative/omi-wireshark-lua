set -o errexit
set -o pipefail

chown -R tester:tester .

runuser -u tester -- tshark \
  -r "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/AdminHeartbeat.pcap" \
  -X "lua_script:Cme/Globex/Mdp3/Cme_Globex_Mdp3_Sbe_v1_9_Dissector.lua" \
  -T json \
  > Cme.Globex.Mdp3.Sbe.v1.9.AdminHeartbeat.json 2> Cme.Globex.Mdp3.Sbe.v1.9.AdminHeartbeat.json.stderr \
  || { echo "--- tshark FAILED (AdminHeartbeat) ---"; cat Cme.Globex.Mdp3.Sbe.v1.9.AdminHeartbeat.json.stderr; exit 1; }

runuser -u tester -- tshark \
  -r "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdIncrementalRefreshBook.pcap" \
  -X "lua_script:Cme/Globex/Mdp3/Cme_Globex_Mdp3_Sbe_v1_9_Dissector.lua" \
  -T json \
  > Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshBook.json 2> Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshBook.json.stderr \
  || { echo "--- tshark FAILED (MdIncrementalRefreshBook) ---"; cat Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshBook.json.stderr; exit 1; }

grep "cme.globex.mdp3.sbe.v1.9.transacttime" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshBook.json
grep "cme.globex.mdp3.sbe.v1.9.matcheventindicator" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshBook.json
grep "cme.globex.mdp3.sbe.v1.9.blocklength" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshBook.json
grep "cme.globex.mdp3.sbe.v1.9.numingroup" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshBook.json
grep "cme.globex.mdp3.sbe.v1.9.blocklength" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshBook.json
grep "cme.globex.mdp3.sbe.v1.9.numingroup" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshBook.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdIncrementalRefreshLimitsBanding.pcap" \
  -X "lua_script:Cme/Globex/Mdp3/Cme_Globex_Mdp3_Sbe_v1_9_Dissector.lua" \
  -T json \
  > Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshLimitsBanding.json 2> Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshLimitsBanding.json.stderr \
  || { echo "--- tshark FAILED (MdIncrementalRefreshLimitsBanding) ---"; cat Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshLimitsBanding.json.stderr; exit 1; }

grep "cme.globex.mdp3.sbe.v1.9.transacttime" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshLimitsBanding.json
grep "cme.globex.mdp3.sbe.v1.9.matcheventindicator" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshLimitsBanding.json
grep "cme.globex.mdp3.sbe.v1.9.blocklength" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshLimitsBanding.json
grep "cme.globex.mdp3.sbe.v1.9.numingroup" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshLimitsBanding.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdIncrementalRefreshOrderBook.pcap" \
  -X "lua_script:Cme/Globex/Mdp3/Cme_Globex_Mdp3_Sbe_v1_9_Dissector.lua" \
  -T json \
  > Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshOrderBook.json 2> Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshOrderBook.json.stderr \
  || { echo "--- tshark FAILED (MdIncrementalRefreshOrderBook) ---"; cat Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshOrderBook.json.stderr; exit 1; }

grep "cme.globex.mdp3.sbe.v1.9.transacttime" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshOrderBook.json
grep "cme.globex.mdp3.sbe.v1.9.matcheventindicator" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshOrderBook.json
grep "cme.globex.mdp3.sbe.v1.9.blocklength" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshOrderBook.json
grep "cme.globex.mdp3.sbe.v1.9.numingroup" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshOrderBook.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdIncrementalRefreshSessionStatistics.pcap" \
  -X "lua_script:Cme/Globex/Mdp3/Cme_Globex_Mdp3_Sbe_v1_9_Dissector.lua" \
  -T json \
  > Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshSessionStatistics.json 2> Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshSessionStatistics.json.stderr \
  || { echo "--- tshark FAILED (MdIncrementalRefreshSessionStatistics) ---"; cat Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshSessionStatistics.json.stderr; exit 1; }

grep "cme.globex.mdp3.sbe.v1.9.transacttime" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshSessionStatistics.json
grep "cme.globex.mdp3.sbe.v1.9.matcheventindicator" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshSessionStatistics.json
grep "cme.globex.mdp3.sbe.v1.9.blocklength" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshSessionStatistics.json
grep "cme.globex.mdp3.sbe.v1.9.numingroup" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshSessionStatistics.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdIncrementalRefreshTradeSummary.pcap" \
  -X "lua_script:Cme/Globex/Mdp3/Cme_Globex_Mdp3_Sbe_v1_9_Dissector.lua" \
  -T json \
  > Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshTradeSummary.json 2> Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshTradeSummary.json.stderr \
  || { echo "--- tshark FAILED (MdIncrementalRefreshTradeSummary) ---"; cat Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshTradeSummary.json.stderr; exit 1; }

grep "cme.globex.mdp3.sbe.v1.9.transacttime" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshTradeSummary.json
grep "cme.globex.mdp3.sbe.v1.9.matcheventindicator" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshTradeSummary.json
grep "cme.globex.mdp3.sbe.v1.9.blocklength" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshTradeSummary.json
grep "cme.globex.mdp3.sbe.v1.9.numingroup" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshTradeSummary.json
grep "cme.globex.mdp3.sbe.v1.9.blocklength" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshTradeSummary.json
grep "cme.globex.mdp3.sbe.v1.9.numingroup" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshTradeSummary.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdIncrementalRefreshVolume.pcap" \
  -X "lua_script:Cme/Globex/Mdp3/Cme_Globex_Mdp3_Sbe_v1_9_Dissector.lua" \
  -T json \
  > Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshVolume.json 2> Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshVolume.json.stderr \
  || { echo "--- tshark FAILED (MdIncrementalRefreshVolume) ---"; cat Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshVolume.json.stderr; exit 1; }

grep "cme.globex.mdp3.sbe.v1.9.transacttime" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshVolume.json
grep "cme.globex.mdp3.sbe.v1.9.matcheventindicator" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshVolume.json
grep "cme.globex.mdp3.sbe.v1.9.blocklength" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshVolume.json
grep "cme.globex.mdp3.sbe.v1.9.numingroup" Cme.Globex.Mdp3.Sbe.v1.9.MdIncrementalRefreshVolume.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/MdInstrumentDefinitionSpread.pcap" \
  -X "lua_script:Cme/Globex/Mdp3/Cme_Globex_Mdp3_Sbe_v1_9_Dissector.lua" \
  -T json \
  > Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json 2> Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json.stderr \
  || { echo "--- tshark FAILED (MdInstrumentDefinitionSpread) ---"; cat Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json.stderr; exit 1; }

grep "cme.globex.mdp3.sbe.v1.9.matcheventindicator" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.totnumreportsoptional" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.securityupdateaction" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.lastupdatetime" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.mdsecuritytradingstatus" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.applid" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.marketsegmentid" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.underlyingproductoptional" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.securityexchange" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.securitygroup" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.asset" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.symbol" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.securityid" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.securitytype" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.cficode" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.year" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.month" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.day" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.week" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.currency" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.securitysubtype" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.userdefinedinstrument" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.matchalgorithm" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.mintradevol" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.maxtradevol" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.minpriceincrementoptionalex" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.displayfactorex" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.pricedisplayformat" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.priceratioex" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.tickrule" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.unitofmeasure" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.tradingreferencepriceex" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.settlpricetype" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.openinterestqty" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.clearedvolume" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.highlimitpriceex" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.lowlimitpriceex" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.maxpricevariationex" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.mainfraction" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.subfraction" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.tradingreferencedate" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.blocklength" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.numingroup" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.blocklength" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.numingroup" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.blocklength" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.numingroup" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.blocklength" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.numingroup" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.blocklength" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
grep "cme.globex.mdp3.sbe.v1.9.numingroup" Cme.Globex.Mdp3.Sbe.v1.9.MdInstrumentDefinitionSpread.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/QuoteRequest.pcap" \
  -X "lua_script:Cme/Globex/Mdp3/Cme_Globex_Mdp3_Sbe_v1_9_Dissector.lua" \
  -T json \
  > Cme.Globex.Mdp3.Sbe.v1.9.QuoteRequest.json 2> Cme.Globex.Mdp3.Sbe.v1.9.QuoteRequest.json.stderr \
  || { echo "--- tshark FAILED (QuoteRequest) ---"; cat Cme.Globex.Mdp3.Sbe.v1.9.QuoteRequest.json.stderr; exit 1; }

grep "cme.globex.mdp3.sbe.v1.9.transacttime" Cme.Globex.Mdp3.Sbe.v1.9.QuoteRequest.json
grep "cme.globex.mdp3.sbe.v1.9.quotereqid" Cme.Globex.Mdp3.Sbe.v1.9.QuoteRequest.json
grep "cme.globex.mdp3.sbe.v1.9.matcheventindicator" Cme.Globex.Mdp3.Sbe.v1.9.QuoteRequest.json
grep "cme.globex.mdp3.sbe.v1.9.blocklength" Cme.Globex.Mdp3.Sbe.v1.9.QuoteRequest.json
grep "cme.globex.mdp3.sbe.v1.9.numingroup" Cme.Globex.Mdp3.Sbe.v1.9.QuoteRequest.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Cme/Globex.Mdp3.Sbe.v1.9/SecurityStatus.pcap" \
  -X "lua_script:Cme/Globex/Mdp3/Cme_Globex_Mdp3_Sbe_v1_9_Dissector.lua" \
  -T json \
  > Cme.Globex.Mdp3.Sbe.v1.9.SecurityStatus.json 2> Cme.Globex.Mdp3.Sbe.v1.9.SecurityStatus.json.stderr \
  || { echo "--- tshark FAILED (SecurityStatus) ---"; cat Cme.Globex.Mdp3.Sbe.v1.9.SecurityStatus.json.stderr; exit 1; }

grep "cme.globex.mdp3.sbe.v1.9.transacttime" Cme.Globex.Mdp3.Sbe.v1.9.SecurityStatus.json
grep "cme.globex.mdp3.sbe.v1.9.securitygroup" Cme.Globex.Mdp3.Sbe.v1.9.SecurityStatus.json
grep "cme.globex.mdp3.sbe.v1.9.asset" Cme.Globex.Mdp3.Sbe.v1.9.SecurityStatus.json
grep "cme.globex.mdp3.sbe.v1.9.securityidoptional" Cme.Globex.Mdp3.Sbe.v1.9.SecurityStatus.json
grep "cme.globex.mdp3.sbe.v1.9.tradedate" Cme.Globex.Mdp3.Sbe.v1.9.SecurityStatus.json
grep "cme.globex.mdp3.sbe.v1.9.matcheventindicator" Cme.Globex.Mdp3.Sbe.v1.9.SecurityStatus.json
grep "cme.globex.mdp3.sbe.v1.9.securitytradingstatus" Cme.Globex.Mdp3.Sbe.v1.9.SecurityStatus.json
grep "cme.globex.mdp3.sbe.v1.9.haltreason" Cme.Globex.Mdp3.Sbe.v1.9.SecurityStatus.json
grep "cme.globex.mdp3.sbe.v1.9.securitytradingevent" Cme.Globex.Mdp3.Sbe.v1.9.SecurityStatus.json
