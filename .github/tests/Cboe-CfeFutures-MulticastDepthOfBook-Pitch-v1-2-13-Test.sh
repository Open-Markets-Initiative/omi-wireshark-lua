set -o errexit
set -o pipefail

chown -R tester:tester .

runuser -u tester -- tshark \
  -r "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/AddOrderShortMessage.pcap" \
  -X "lua_script:Cboe/CfeFutures/MulticastDepthOfBook/Cboe_CfeFutures_MulticastDepthOfBook_Pitch_v1_2_13_Dissector.lua" \
  -T json \
  > Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.AddOrderShortMessage.json 2> Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.AddOrderShortMessage.json.stderr \
  || { echo "--- tshark FAILED (AddOrderShortMessage) ---"; cat Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.AddOrderShortMessage.json.stderr; exit 1; }

grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.timeoffset" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.AddOrderShortMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.orderid" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.AddOrderShortMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.sideindicator" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.AddOrderShortMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.quantityshort" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.AddOrderShortMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.symbol" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.AddOrderShortMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.priceshort" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.AddOrderShortMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/DeleteOrderMessage.pcap" \
  -X "lua_script:Cboe/CfeFutures/MulticastDepthOfBook/Cboe_CfeFutures_MulticastDepthOfBook_Pitch_v1_2_13_Dissector.lua" \
  -T json \
  > Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.DeleteOrderMessage.json 2> Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.DeleteOrderMessage.json.stderr \
  || { echo "--- tshark FAILED (DeleteOrderMessage) ---"; cat Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.DeleteOrderMessage.json.stderr; exit 1; }

grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.timeoffset" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.DeleteOrderMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.orderid" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.DeleteOrderMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/FuturesInstrumentDefinitionMessage.pcap" \
  -X "lua_script:Cboe/CfeFutures/MulticastDepthOfBook/Cboe_CfeFutures_MulticastDepthOfBook_Pitch_v1_2_13_Dissector.lua" \
  -T json \
  > Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesInstrumentDefinitionMessage.json 2> Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesInstrumentDefinitionMessage.json.stderr \
  || { echo "--- tshark FAILED (FuturesInstrumentDefinitionMessage) ---"; cat Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesInstrumentDefinitionMessage.json.stderr; exit 1; }

grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.timeoffset" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesInstrumentDefinitionMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.symbol" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesInstrumentDefinitionMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.unittimestamp" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesInstrumentDefinitionMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.reportsymbol" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesInstrumentDefinitionMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.futuresflags" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesInstrumentDefinitionMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.expirationdate" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesInstrumentDefinitionMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.contractsize" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesInstrumentDefinitionMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.listingstate" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesInstrumentDefinitionMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.priceincrement" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesInstrumentDefinitionMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.legcount" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesInstrumentDefinitionMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.legoffset" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesInstrumentDefinitionMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.reserved1" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesInstrumentDefinitionMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.contractdate" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesInstrumentDefinitionMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/FuturesVarianceSymbolMappingMessage.pcap" \
  -X "lua_script:Cboe/CfeFutures/MulticastDepthOfBook/Cboe_CfeFutures_MulticastDepthOfBook_Pitch_v1_2_13_Dissector.lua" \
  -T json \
  > Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesVarianceSymbolMappingMessage.json 2> Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesVarianceSymbolMappingMessage.json.stderr \
  || { echo "--- tshark FAILED (FuturesVarianceSymbolMappingMessage) ---"; cat Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesVarianceSymbolMappingMessage.json.stderr; exit 1; }

grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.timeoffset" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesVarianceSymbolMappingMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.unittimestamp" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesVarianceSymbolMappingMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.feedsymbol" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesVarianceSymbolMappingMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.futuressymbol" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesVarianceSymbolMappingMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.accrueddayvariance" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesVarianceSymbolMappingMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.numfinalreturns" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesVarianceSymbolMappingMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.numelapsedreturns" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.FuturesVarianceSymbolMappingMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/ModifyOrderShortMessage.pcap" \
  -X "lua_script:Cboe/CfeFutures/MulticastDepthOfBook/Cboe_CfeFutures_MulticastDepthOfBook_Pitch_v1_2_13_Dissector.lua" \
  -T json \
  > Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.ModifyOrderShortMessage.json 2> Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.ModifyOrderShortMessage.json.stderr \
  || { echo "--- tshark FAILED (ModifyOrderShortMessage) ---"; cat Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.ModifyOrderShortMessage.json.stderr; exit 1; }

grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.timeoffset" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.ModifyOrderShortMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.orderid" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.ModifyOrderShortMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.quantityshort" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.ModifyOrderShortMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.priceshort" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.ModifyOrderShortMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/OrderExecutedMessage.pcap" \
  -X "lua_script:Cboe/CfeFutures/MulticastDepthOfBook/Cboe_CfeFutures_MulticastDepthOfBook_Pitch_v1_2_13_Dissector.lua" \
  -T json \
  > Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.OrderExecutedMessage.json 2> Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.OrderExecutedMessage.json.stderr \
  || { echo "--- tshark FAILED (OrderExecutedMessage) ---"; cat Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.OrderExecutedMessage.json.stderr; exit 1; }

grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.timeoffset" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.OrderExecutedMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.orderid" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.OrderExecutedMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.executedquantity" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.OrderExecutedMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.executionid" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.OrderExecutedMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.tradecondition" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.OrderExecutedMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/ReduceSizeShortMessage.pcap" \
  -X "lua_script:Cboe/CfeFutures/MulticastDepthOfBook/Cboe_CfeFutures_MulticastDepthOfBook_Pitch_v1_2_13_Dissector.lua" \
  -T json \
  > Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.ReduceSizeShortMessage.json 2> Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.ReduceSizeShortMessage.json.stderr \
  || { echo "--- tshark FAILED (ReduceSizeShortMessage) ---"; cat Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.ReduceSizeShortMessage.json.stderr; exit 1; }

grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.timeoffset" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.ReduceSizeShortMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.orderid" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.ReduceSizeShortMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.canceledquantityshort" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.ReduceSizeShortMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/TimeMessage.pcap" \
  -X "lua_script:Cboe/CfeFutures/MulticastDepthOfBook/Cboe_CfeFutures_MulticastDepthOfBook_Pitch_v1_2_13_Dissector.lua" \
  -T json \
  > Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TimeMessage.json 2> Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TimeMessage.json.stderr \
  || { echo "--- tshark FAILED (TimeMessage) ---"; cat Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TimeMessage.json.stderr; exit 1; }

grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.timereference" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TimeMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.epochtime" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TimeMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/TradeShortMessage.pcap" \
  -X "lua_script:Cboe/CfeFutures/MulticastDepthOfBook/Cboe_CfeFutures_MulticastDepthOfBook_Pitch_v1_2_13_Dissector.lua" \
  -T json \
  > Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TradeShortMessage.json 2> Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TradeShortMessage.json.stderr \
  || { echo "--- tshark FAILED (TradeShortMessage) ---"; cat Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TradeShortMessage.json.stderr; exit 1; }

grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.timeoffset" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TradeShortMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.orderid" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TradeShortMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.sideindicator" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TradeShortMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.quantityshort" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TradeShortMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.symbol" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TradeShortMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.priceshort" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TradeShortMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.executionid" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TradeShortMessage.json
grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.tradecondition" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TradeShortMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/TransactionBeginMessage.pcap" \
  -X "lua_script:Cboe/CfeFutures/MulticastDepthOfBook/Cboe_CfeFutures_MulticastDepthOfBook_Pitch_v1_2_13_Dissector.lua" \
  -T json \
  > Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TransactionBeginMessage.json 2> Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TransactionBeginMessage.json.stderr \
  || { echo "--- tshark FAILED (TransactionBeginMessage) ---"; cat Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TransactionBeginMessage.json.stderr; exit 1; }

grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.timeoffset" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TransactionBeginMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Cboe/CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13/TransactionEndMessage.pcap" \
  -X "lua_script:Cboe/CfeFutures/MulticastDepthOfBook/Cboe_CfeFutures_MulticastDepthOfBook_Pitch_v1_2_13_Dissector.lua" \
  -T json \
  > Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TransactionEndMessage.json 2> Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TransactionEndMessage.json.stderr \
  || { echo "--- tshark FAILED (TransactionEndMessage) ---"; cat Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TransactionEndMessage.json.stderr; exit 1; }

grep "cboe.cfefutures.multicastdepthofbook.pitch.v1.2.13.timeoffset" Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.2.13.TransactionEndMessage.json
