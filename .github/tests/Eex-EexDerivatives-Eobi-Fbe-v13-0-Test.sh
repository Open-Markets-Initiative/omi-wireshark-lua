set -o errexit
set -o pipefail

chown -R tester:tester .

runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/ExecutionSummary.pcap" \
  -X "lua_script:Eex/EexDerivatives/Eobi/Eex_EexDerivatives_Eobi_Fbe_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Eobi.Fbe.v13.0.ExecutionSummary.json 2> Eex.EexDerivatives.Eobi.Fbe.v13.0.ExecutionSummary.json.stderr \
  || { echo "--- tshark FAILED (ExecutionSummary) ---"; cat Eex.EexDerivatives.Eobi.Fbe.v13.0.ExecutionSummary.json.stderr; exit 1; }

grep "eex.eexderivatives.eobi.fbe.v13.0.securityid" Eex.EexDerivatives.Eobi.Fbe.v13.0.ExecutionSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.requesttime" Eex.EexDerivatives.Eobi.Fbe.v13.0.ExecutionSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.execid" Eex.EexDerivatives.Eobi.Fbe.v13.0.ExecutionSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.lastqty" Eex.EexDerivatives.Eobi.Fbe.v13.0.ExecutionSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.aggressorside" Eex.EexDerivatives.Eobi.Fbe.v13.0.ExecutionSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.tradecondition" Eex.EexDerivatives.Eobi.Fbe.v13.0.ExecutionSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.tradinghhiindicator" Eex.EexDerivatives.Eobi.Fbe.v13.0.ExecutionSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.lastpx" Eex.EexDerivatives.Eobi.Fbe.v13.0.ExecutionSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.trdregtsprevtimepriority" Eex.EexDerivatives.Eobi.Fbe.v13.0.ExecutionSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.displayqty" Eex.EexDerivatives.Eobi.Fbe.v13.0.ExecutionSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.price" Eex.EexDerivatives.Eobi.Fbe.v13.0.ExecutionSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.restinghiddenqty" Eex.EexDerivatives.Eobi.Fbe.v13.0.ExecutionSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.restingcxlqty" Eex.EexDerivatives.Eobi.Fbe.v13.0.ExecutionSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.aggressortime" Eex.EexDerivatives.Eobi.Fbe.v13.0.ExecutionSummary.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/FullOrderExecution.pcap" \
  -X "lua_script:Eex/EexDerivatives/Eobi/Eex_EexDerivatives_Eobi_Fbe_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Eobi.Fbe.v13.0.FullOrderExecution.json 2> Eex.EexDerivatives.Eobi.Fbe.v13.0.FullOrderExecution.json.stderr \
  || { echo "--- tshark FAILED (FullOrderExecution) ---"; cat Eex.EexDerivatives.Eobi.Fbe.v13.0.FullOrderExecution.json.stderr; exit 1; }

grep "eex.eexderivatives.eobi.fbe.v13.0.side" Eex.EexDerivatives.Eobi.Fbe.v13.0.FullOrderExecution.json
grep "eex.eexderivatives.eobi.fbe.v13.0.ordtype" Eex.EexDerivatives.Eobi.Fbe.v13.0.FullOrderExecution.json
grep "eex.eexderivatives.eobi.fbe.v13.0.algorithmictradeindicator" Eex.EexDerivatives.Eobi.Fbe.v13.0.FullOrderExecution.json
grep "eex.eexderivatives.eobi.fbe.v13.0.hhiindicator" Eex.EexDerivatives.Eobi.Fbe.v13.0.FullOrderExecution.json
grep "eex.eexderivatives.eobi.fbe.v13.0.trdmatchid" Eex.EexDerivatives.Eobi.Fbe.v13.0.FullOrderExecution.json
grep "eex.eexderivatives.eobi.fbe.v13.0.price" Eex.EexDerivatives.Eobi.Fbe.v13.0.FullOrderExecution.json
grep "eex.eexderivatives.eobi.fbe.v13.0.trdregtstimepriority" Eex.EexDerivatives.Eobi.Fbe.v13.0.FullOrderExecution.json
grep "eex.eexderivatives.eobi.fbe.v13.0.securityid" Eex.EexDerivatives.Eobi.Fbe.v13.0.FullOrderExecution.json
grep "eex.eexderivatives.eobi.fbe.v13.0.lastqty" Eex.EexDerivatives.Eobi.Fbe.v13.0.FullOrderExecution.json
grep "eex.eexderivatives.eobi.fbe.v13.0.lastpx" Eex.EexDerivatives.Eobi.Fbe.v13.0.FullOrderExecution.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/Heartbeat.pcap" \
  -X "lua_script:Eex/EexDerivatives/Eobi/Eex_EexDerivatives_Eobi_Fbe_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Eobi.Fbe.v13.0.Heartbeat.json 2> Eex.EexDerivatives.Eobi.Fbe.v13.0.Heartbeat.json.stderr \
  || { echo "--- tshark FAILED (Heartbeat) ---"; cat Eex.EexDerivatives.Eobi.Fbe.v13.0.Heartbeat.json.stderr; exit 1; }

grep "eex.eexderivatives.eobi.fbe.v13.0.lastmsgseqnumprocessed" Eex.EexDerivatives.Eobi.Fbe.v13.0.Heartbeat.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/InstrumentStateChange.pcap" \
  -X "lua_script:Eex/EexDerivatives/Eobi/Eex_EexDerivatives_Eobi_Fbe_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentStateChange.json 2> Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentStateChange.json.stderr \
  || { echo "--- tshark FAILED (InstrumentStateChange) ---"; cat Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentStateChange.json.stderr; exit 1; }

grep "eex.eexderivatives.eobi.fbe.v13.0.securityid" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentStateChange.json
grep "eex.eexderivatives.eobi.fbe.v13.0.securitystatus" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentStateChange.json
grep "eex.eexderivatives.eobi.fbe.v13.0.securitytradingstatus" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentStateChange.json
grep "eex.eexderivatives.eobi.fbe.v13.0.marketcondition" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentStateChange.json
grep "eex.eexderivatives.eobi.fbe.v13.0.fastmarketindicator" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentStateChange.json
grep "eex.eexderivatives.eobi.fbe.v13.0.securitytradingevent" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentStateChange.json
grep "eex.eexderivatives.eobi.fbe.v13.0.soldoutindicator" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentStateChange.json
grep "eex.eexderivatives.eobi.fbe.v13.0.highpx" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentStateChange.json
grep "eex.eexderivatives.eobi.fbe.v13.0.lowpx" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentStateChange.json
grep "eex.eexderivatives.eobi.fbe.v13.0.transacttime" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentStateChange.json
grep "eex.eexderivatives.eobi.fbe.v13.0.tessecuritystatus" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentStateChange.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/InstrumentSummary.pcap" \
  -X "lua_script:Eex/EexDerivatives/Eobi/Eex_EexDerivatives_Eobi_Fbe_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentSummary.json 2> Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentSummary.json.stderr \
  || { echo "--- tshark FAILED (InstrumentSummary) ---"; cat Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentSummary.json.stderr; exit 1; }

grep "eex.eexderivatives.eobi.fbe.v13.0.securityid" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.lastupdatetime" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.trdregtsexecutiontime" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.totnoorders" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.securitystatus" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.securitytradingstatus" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.marketcondition" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.fastmarketindicator" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.securitytradingevent" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.soldoutindicator" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.highpx" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.lowpx" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.productcomplex" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.nomdentries" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.tessecuritystatus" Eex.EexDerivatives.Eobi.Fbe.v13.0.InstrumentSummary.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/OrderAdd.pcap" \
  -X "lua_script:Eex/EexDerivatives/Eobi/Eex_EexDerivatives_Eobi_Fbe_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderAdd.json 2> Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderAdd.json.stderr \
  || { echo "--- tshark FAILED (OrderAdd) ---"; cat Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderAdd.json.stderr; exit 1; }

grep "eex.eexderivatives.eobi.fbe.v13.0.requesttime" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderAdd.json
grep "eex.eexderivatives.eobi.fbe.v13.0.securityid" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderAdd.json
grep "eex.eexderivatives.eobi.fbe.v13.0.trdregtstimepriority" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderAdd.json
grep "eex.eexderivatives.eobi.fbe.v13.0.displayqty" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderAdd.json
grep "eex.eexderivatives.eobi.fbe.v13.0.side" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderAdd.json
grep "eex.eexderivatives.eobi.fbe.v13.0.ordtype" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderAdd.json
grep "eex.eexderivatives.eobi.fbe.v13.0.hhiindicator" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderAdd.json
grep "eex.eexderivatives.eobi.fbe.v13.0.price" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderAdd.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/OrderDelete.pcap" \
  -X "lua_script:Eex/EexDerivatives/Eobi/Eex_EexDerivatives_Eobi_Fbe_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderDelete.json 2> Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderDelete.json.stderr \
  || { echo "--- tshark FAILED (OrderDelete) ---"; cat Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderDelete.json.stderr; exit 1; }

grep "eex.eexderivatives.eobi.fbe.v13.0.requesttime" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderDelete.json
grep "eex.eexderivatives.eobi.fbe.v13.0.transacttime" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderDelete.json
grep "eex.eexderivatives.eobi.fbe.v13.0.securityid" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderDelete.json
grep "eex.eexderivatives.eobi.fbe.v13.0.trdregtstimepriority" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderDelete.json
grep "eex.eexderivatives.eobi.fbe.v13.0.displayqty" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderDelete.json
grep "eex.eexderivatives.eobi.fbe.v13.0.side" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderDelete.json
grep "eex.eexderivatives.eobi.fbe.v13.0.ordtype" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderDelete.json
grep "eex.eexderivatives.eobi.fbe.v13.0.hhiindicator" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderDelete.json
grep "eex.eexderivatives.eobi.fbe.v13.0.price" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderDelete.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/OrderMassDelete.pcap" \
  -X "lua_script:Eex/EexDerivatives/Eobi/Eex_EexDerivatives_Eobi_Fbe_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderMassDelete.json 2> Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderMassDelete.json.stderr \
  || { echo "--- tshark FAILED (OrderMassDelete) ---"; cat Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderMassDelete.json.stderr; exit 1; }

grep "eex.eexderivatives.eobi.fbe.v13.0.securityid" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderMassDelete.json
grep "eex.eexderivatives.eobi.fbe.v13.0.transacttime" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderMassDelete.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/OrderModify.pcap" \
  -X "lua_script:Eex/EexDerivatives/Eobi/Eex_EexDerivatives_Eobi_Fbe_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModify.json 2> Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModify.json.stderr \
  || { echo "--- tshark FAILED (OrderModify) ---"; cat Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModify.json.stderr; exit 1; }

grep "eex.eexderivatives.eobi.fbe.v13.0.requesttime" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModify.json
grep "eex.eexderivatives.eobi.fbe.v13.0.trdregtsprevtimepriority" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModify.json
grep "eex.eexderivatives.eobi.fbe.v13.0.prevprice" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModify.json
grep "eex.eexderivatives.eobi.fbe.v13.0.prevdisplayqty" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModify.json
grep "eex.eexderivatives.eobi.fbe.v13.0.securityid" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModify.json
grep "eex.eexderivatives.eobi.fbe.v13.0.trdregtstimepriority" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModify.json
grep "eex.eexderivatives.eobi.fbe.v13.0.displayqty" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModify.json
grep "eex.eexderivatives.eobi.fbe.v13.0.side" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModify.json
grep "eex.eexderivatives.eobi.fbe.v13.0.ordtype" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModify.json
grep "eex.eexderivatives.eobi.fbe.v13.0.hhiindicator" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModify.json
grep "eex.eexderivatives.eobi.fbe.v13.0.price" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModify.json
grep "eex.eexderivatives.eobi.fbe.v13.0.prevpricehhiindicator" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModify.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/OrderModifySamePrio.pcap" \
  -X "lua_script:Eex/EexDerivatives/Eobi/Eex_EexDerivatives_Eobi_Fbe_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModifySamePrio.json 2> Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModifySamePrio.json.stderr \
  || { echo "--- tshark FAILED (OrderModifySamePrio) ---"; cat Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModifySamePrio.json.stderr; exit 1; }

grep "eex.eexderivatives.eobi.fbe.v13.0.requesttime" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModifySamePrio.json
grep "eex.eexderivatives.eobi.fbe.v13.0.transacttime" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModifySamePrio.json
grep "eex.eexderivatives.eobi.fbe.v13.0.prevdisplayqty" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModifySamePrio.json
grep "eex.eexderivatives.eobi.fbe.v13.0.securityid" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModifySamePrio.json
grep "eex.eexderivatives.eobi.fbe.v13.0.trdregtstimepriority" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModifySamePrio.json
grep "eex.eexderivatives.eobi.fbe.v13.0.displayqty" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModifySamePrio.json
grep "eex.eexderivatives.eobi.fbe.v13.0.side" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModifySamePrio.json
grep "eex.eexderivatives.eobi.fbe.v13.0.ordtype" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModifySamePrio.json
grep "eex.eexderivatives.eobi.fbe.v13.0.hhiindicator" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModifySamePrio.json
grep "eex.eexderivatives.eobi.fbe.v13.0.price" Eex.EexDerivatives.Eobi.Fbe.v13.0.OrderModifySamePrio.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/PartialOrderExecution.pcap" \
  -X "lua_script:Eex/EexDerivatives/Eobi/Eex_EexDerivatives_Eobi_Fbe_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Eobi.Fbe.v13.0.PartialOrderExecution.json 2> Eex.EexDerivatives.Eobi.Fbe.v13.0.PartialOrderExecution.json.stderr \
  || { echo "--- tshark FAILED (PartialOrderExecution) ---"; cat Eex.EexDerivatives.Eobi.Fbe.v13.0.PartialOrderExecution.json.stderr; exit 1; }

grep "eex.eexderivatives.eobi.fbe.v13.0.side" Eex.EexDerivatives.Eobi.Fbe.v13.0.PartialOrderExecution.json
grep "eex.eexderivatives.eobi.fbe.v13.0.ordtype" Eex.EexDerivatives.Eobi.Fbe.v13.0.PartialOrderExecution.json
grep "eex.eexderivatives.eobi.fbe.v13.0.algorithmictradeindicator" Eex.EexDerivatives.Eobi.Fbe.v13.0.PartialOrderExecution.json
grep "eex.eexderivatives.eobi.fbe.v13.0.hhiindicator" Eex.EexDerivatives.Eobi.Fbe.v13.0.PartialOrderExecution.json
grep "eex.eexderivatives.eobi.fbe.v13.0.trdmatchid" Eex.EexDerivatives.Eobi.Fbe.v13.0.PartialOrderExecution.json
grep "eex.eexderivatives.eobi.fbe.v13.0.price" Eex.EexDerivatives.Eobi.Fbe.v13.0.PartialOrderExecution.json
grep "eex.eexderivatives.eobi.fbe.v13.0.trdregtstimepriority" Eex.EexDerivatives.Eobi.Fbe.v13.0.PartialOrderExecution.json
grep "eex.eexderivatives.eobi.fbe.v13.0.securityid" Eex.EexDerivatives.Eobi.Fbe.v13.0.PartialOrderExecution.json
grep "eex.eexderivatives.eobi.fbe.v13.0.lastqty" Eex.EexDerivatives.Eobi.Fbe.v13.0.PartialOrderExecution.json
grep "eex.eexderivatives.eobi.fbe.v13.0.lastpx" Eex.EexDerivatives.Eobi.Fbe.v13.0.PartialOrderExecution.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/ProductStateChange.pcap" \
  -X "lua_script:Eex/EexDerivatives/Eobi/Eex_EexDerivatives_Eobi_Fbe_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Eobi.Fbe.v13.0.ProductStateChange.json 2> Eex.EexDerivatives.Eobi.Fbe.v13.0.ProductStateChange.json.stderr \
  || { echo "--- tshark FAILED (ProductStateChange) ---"; cat Eex.EexDerivatives.Eobi.Fbe.v13.0.ProductStateChange.json.stderr; exit 1; }

grep "eex.eexderivatives.eobi.fbe.v13.0.tradingsessionid" Eex.EexDerivatives.Eobi.Fbe.v13.0.ProductStateChange.json
grep "eex.eexderivatives.eobi.fbe.v13.0.tradingsessionsubid" Eex.EexDerivatives.Eobi.Fbe.v13.0.ProductStateChange.json
grep "eex.eexderivatives.eobi.fbe.v13.0.tradsesstatus" Eex.EexDerivatives.Eobi.Fbe.v13.0.ProductStateChange.json
grep "eex.eexderivatives.eobi.fbe.v13.0.marketcondition" Eex.EexDerivatives.Eobi.Fbe.v13.0.ProductStateChange.json
grep "eex.eexderivatives.eobi.fbe.v13.0.fastmarketindicator" Eex.EexDerivatives.Eobi.Fbe.v13.0.ProductStateChange.json
grep "eex.eexderivatives.eobi.fbe.v13.0.testradsesstatus" Eex.EexDerivatives.Eobi.Fbe.v13.0.ProductStateChange.json
grep "eex.eexderivatives.eobi.fbe.v13.0.transacttime" Eex.EexDerivatives.Eobi.Fbe.v13.0.ProductStateChange.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/ProductSummary.pcap" \
  -X "lua_script:Eex/EexDerivatives/Eobi/Eex_EexDerivatives_Eobi_Fbe_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Eobi.Fbe.v13.0.ProductSummary.json 2> Eex.EexDerivatives.Eobi.Fbe.v13.0.ProductSummary.json.stderr \
  || { echo "--- tshark FAILED (ProductSummary) ---"; cat Eex.EexDerivatives.Eobi.Fbe.v13.0.ProductSummary.json.stderr; exit 1; }

grep "eex.eexderivatives.eobi.fbe.v13.0.lastmsgseqnumprocessed" Eex.EexDerivatives.Eobi.Fbe.v13.0.ProductSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.tradingsessionid" Eex.EexDerivatives.Eobi.Fbe.v13.0.ProductSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.tradingsessionsubid" Eex.EexDerivatives.Eobi.Fbe.v13.0.ProductSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.tradsesstatus" Eex.EexDerivatives.Eobi.Fbe.v13.0.ProductSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.marketcondition" Eex.EexDerivatives.Eobi.Fbe.v13.0.ProductSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.fastmarketindicator" Eex.EexDerivatives.Eobi.Fbe.v13.0.ProductSummary.json
grep "eex.eexderivatives.eobi.fbe.v13.0.testradsesstatus" Eex.EexDerivatives.Eobi.Fbe.v13.0.ProductSummary.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/SnapshotOrder.pcap" \
  -X "lua_script:Eex/EexDerivatives/Eobi/Eex_EexDerivatives_Eobi_Fbe_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Eobi.Fbe.v13.0.SnapshotOrder.json 2> Eex.EexDerivatives.Eobi.Fbe.v13.0.SnapshotOrder.json.stderr \
  || { echo "--- tshark FAILED (SnapshotOrder) ---"; cat Eex.EexDerivatives.Eobi.Fbe.v13.0.SnapshotOrder.json.stderr; exit 1; }

grep "eex.eexderivatives.eobi.fbe.v13.0.trdregtstimepriority" Eex.EexDerivatives.Eobi.Fbe.v13.0.SnapshotOrder.json
grep "eex.eexderivatives.eobi.fbe.v13.0.displayqty" Eex.EexDerivatives.Eobi.Fbe.v13.0.SnapshotOrder.json
grep "eex.eexderivatives.eobi.fbe.v13.0.side" Eex.EexDerivatives.Eobi.Fbe.v13.0.SnapshotOrder.json
grep "eex.eexderivatives.eobi.fbe.v13.0.ordtype" Eex.EexDerivatives.Eobi.Fbe.v13.0.SnapshotOrder.json
grep "eex.eexderivatives.eobi.fbe.v13.0.hhiindicator" Eex.EexDerivatives.Eobi.Fbe.v13.0.SnapshotOrder.json
grep "eex.eexderivatives.eobi.fbe.v13.0.price" Eex.EexDerivatives.Eobi.Fbe.v13.0.SnapshotOrder.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/TesTradeReport.pcap" \
  -X "lua_script:Eex/EexDerivatives/Eobi/Eex_EexDerivatives_Eobi_Fbe_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Eobi.Fbe.v13.0.TesTradeReport.json 2> Eex.EexDerivatives.Eobi.Fbe.v13.0.TesTradeReport.json.stderr \
  || { echo "--- tshark FAILED (TesTradeReport) ---"; cat Eex.EexDerivatives.Eobi.Fbe.v13.0.TesTradeReport.json.stderr; exit 1; }

grep "eex.eexderivatives.eobi.fbe.v13.0.securityid" Eex.EexDerivatives.Eobi.Fbe.v13.0.TesTradeReport.json
grep "eex.eexderivatives.eobi.fbe.v13.0.transacttime" Eex.EexDerivatives.Eobi.Fbe.v13.0.TesTradeReport.json
grep "eex.eexderivatives.eobi.fbe.v13.0.lastqty" Eex.EexDerivatives.Eobi.Fbe.v13.0.TesTradeReport.json
grep "eex.eexderivatives.eobi.fbe.v13.0.lastpx" Eex.EexDerivatives.Eobi.Fbe.v13.0.TesTradeReport.json
grep "eex.eexderivatives.eobi.fbe.v13.0.trdmatchid" Eex.EexDerivatives.Eobi.Fbe.v13.0.TesTradeReport.json
grep "eex.eexderivatives.eobi.fbe.v13.0.trdtype" Eex.EexDerivatives.Eobi.Fbe.v13.0.TesTradeReport.json
grep "eex.eexderivatives.eobi.fbe.v13.0.tradecondition" Eex.EexDerivatives.Eobi.Fbe.v13.0.TesTradeReport.json
grep "eex.eexderivatives.eobi.fbe.v13.0.multilegreportingtype" Eex.EexDerivatives.Eobi.Fbe.v13.0.TesTradeReport.json
grep "eex.eexderivatives.eobi.fbe.v13.0.multilegpricemodel" Eex.EexDerivatives.Eobi.Fbe.v13.0.TesTradeReport.json
grep "eex.eexderivatives.eobi.fbe.v13.0.nondisclosedtradevolume" Eex.EexDerivatives.Eobi.Fbe.v13.0.TesTradeReport.json
grep "eex.eexderivatives.eobi.fbe.v13.0.transbkdtime" Eex.EexDerivatives.Eobi.Fbe.v13.0.TesTradeReport.json
grep "eex.eexderivatives.eobi.fbe.v13.0.numberofbuysides" Eex.EexDerivatives.Eobi.Fbe.v13.0.TesTradeReport.json
grep "eex.eexderivatives.eobi.fbe.v13.0.numberofsellsides" Eex.EexDerivatives.Eobi.Fbe.v13.0.TesTradeReport.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Eex/EexDerivatives.Eobi.Fbe.v13.0/TopOfBook.pcap" \
  -X "lua_script:Eex/EexDerivatives/Eobi/Eex_EexDerivatives_Eobi_Fbe_v13_0_Dissector.lua" \
  -T json \
  > Eex.EexDerivatives.Eobi.Fbe.v13.0.TopOfBook.json 2> Eex.EexDerivatives.Eobi.Fbe.v13.0.TopOfBook.json.stderr \
  || { echo "--- tshark FAILED (TopOfBook) ---"; cat Eex.EexDerivatives.Eobi.Fbe.v13.0.TopOfBook.json.stderr; exit 1; }

grep "eex.eexderivatives.eobi.fbe.v13.0.transacttime" Eex.EexDerivatives.Eobi.Fbe.v13.0.TopOfBook.json
grep "eex.eexderivatives.eobi.fbe.v13.0.securityid" Eex.EexDerivatives.Eobi.Fbe.v13.0.TopOfBook.json
grep "eex.eexderivatives.eobi.fbe.v13.0.bidpx" Eex.EexDerivatives.Eobi.Fbe.v13.0.TopOfBook.json
grep "eex.eexderivatives.eobi.fbe.v13.0.offerpx" Eex.EexDerivatives.Eobi.Fbe.v13.0.TopOfBook.json
grep "eex.eexderivatives.eobi.fbe.v13.0.bidsize" Eex.EexDerivatives.Eobi.Fbe.v13.0.TopOfBook.json
grep "eex.eexderivatives.eobi.fbe.v13.0.offersize" Eex.EexDerivatives.Eobi.Fbe.v13.0.TopOfBook.json
grep "eex.eexderivatives.eobi.fbe.v13.0.numberofbuyorders" Eex.EexDerivatives.Eobi.Fbe.v13.0.TopOfBook.json
grep "eex.eexderivatives.eobi.fbe.v13.0.numberofsellorders" Eex.EexDerivatives.Eobi.Fbe.v13.0.TopOfBook.json
