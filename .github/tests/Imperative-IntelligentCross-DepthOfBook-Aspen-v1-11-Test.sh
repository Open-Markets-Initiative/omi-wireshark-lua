set -o errexit
set -o pipefail

chown -R tester:tester .

runuser -u tester -- tshark \
  -r "omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/OrderExecutedMessage.pcap" \
  -X "lua_script:Imperative/DepthOfBook/Imperative_IntelligentCross_DepthOfBook_Aspen_v1_11_Dissector.lua" \
  -T json \
  > Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderExecutedMessage.json 2> Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderExecutedMessage.json.stderr \
  || { echo "--- tshark FAILED (OrderExecutedMessage) ---"; cat Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderExecutedMessage.json.stderr; exit 1; }

grep "imperative.intelligentcross.depthofbook.aspen.v1.11.symbolid" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderExecutedMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.timestamp" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderExecutedMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.orderid" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderExecutedMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.shares" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderExecutedMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.executionid" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderExecutedMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.reserved1" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderExecutedMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.price" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderExecutedMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/TradeMessage.pcap" \
  -X "lua_script:Imperative/DepthOfBook/Imperative_IntelligentCross_DepthOfBook_Aspen_v1_11_Dissector.lua" \
  -T json \
  > Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.TradeMessage.json 2> Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.TradeMessage.json.stderr \
  || { echo "--- tshark FAILED (TradeMessage) ---"; cat Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.TradeMessage.json.stderr; exit 1; }

grep "imperative.intelligentcross.depthofbook.aspen.v1.11.symbolid" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.TradeMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.timestamp" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.TradeMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.reserved8" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.TradeMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.reserved1" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.TradeMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.shares" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.TradeMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.symbol" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.TradeMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.price" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.TradeMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.executionid" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.TradeMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/Heartbeat.pcap" \
  -X "lua_script:Imperative/DepthOfBook/Imperative_IntelligentCross_DepthOfBook_Aspen_v1_11_Dissector.lua" \
  -T json \
  > Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.Heartbeat.json 2> Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.Heartbeat.json.stderr \
  || { echo "--- tshark FAILED (Heartbeat) ---"; cat Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.Heartbeat.json.stderr; exit 1; }

runuser -u tester -- tshark \
  -r "omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/MarketEventMessage.pcap" \
  -X "lua_script:Imperative/DepthOfBook/Imperative_IntelligentCross_DepthOfBook_Aspen_v1_11_Dissector.lua" \
  -T json \
  > Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.MarketEventMessage.json 2> Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.MarketEventMessage.json.stderr \
  || { echo "--- tshark FAILED (MarketEventMessage) ---"; cat Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.MarketEventMessage.json.stderr; exit 1; }

grep "imperative.intelligentcross.depthofbook.aspen.v1.11.reserved2" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.MarketEventMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.timestamp" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.MarketEventMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.event" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.MarketEventMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/NewOrderAddMessage.pcap" \
  -X "lua_script:Imperative/DepthOfBook/Imperative_IntelligentCross_DepthOfBook_Aspen_v1_11_Dissector.lua" \
  -T json \
  > Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.NewOrderAddMessage.json 2> Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.NewOrderAddMessage.json.stderr \
  || { echo "--- tshark FAILED (NewOrderAddMessage) ---"; cat Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.NewOrderAddMessage.json.stderr; exit 1; }

grep "imperative.intelligentcross.depthofbook.aspen.v1.11.symbolid" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.NewOrderAddMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.timestamp" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.NewOrderAddMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.orderid" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.NewOrderAddMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.side" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.NewOrderAddMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.shares" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.NewOrderAddMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.symbol" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.NewOrderAddMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.price" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.NewOrderAddMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.reserved4" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.NewOrderAddMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/OrderCancelAllMessage.pcap" \
  -X "lua_script:Imperative/DepthOfBook/Imperative_IntelligentCross_DepthOfBook_Aspen_v1_11_Dissector.lua" \
  -T json \
  > Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderCancelAllMessage.json 2> Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderCancelAllMessage.json.stderr \
  || { echo "--- tshark FAILED (OrderCancelAllMessage) ---"; cat Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderCancelAllMessage.json.stderr; exit 1; }

grep "imperative.intelligentcross.depthofbook.aspen.v1.11.symbolid" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderCancelAllMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.timestamp" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderCancelAllMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.orderid" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderCancelAllMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/OrderPartialCancelMessage.pcap" \
  -X "lua_script:Imperative/DepthOfBook/Imperative_IntelligentCross_DepthOfBook_Aspen_v1_11_Dissector.lua" \
  -T json \
  > Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderPartialCancelMessage.json 2> Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderPartialCancelMessage.json.stderr \
  || { echo "--- tshark FAILED (OrderPartialCancelMessage) ---"; cat Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderPartialCancelMessage.json.stderr; exit 1; }

grep "imperative.intelligentcross.depthofbook.aspen.v1.11.symbolid" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderPartialCancelMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.timestamp" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderPartialCancelMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.orderid" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderPartialCancelMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.sharescanceled" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.OrderPartialCancelMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/SymbolInformationMessage.pcap" \
  -X "lua_script:Imperative/DepthOfBook/Imperative_IntelligentCross_DepthOfBook_Aspen_v1_11_Dissector.lua" \
  -T json \
  > Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.SymbolInformationMessage.json 2> Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.SymbolInformationMessage.json.stderr \
  || { echo "--- tshark FAILED (SymbolInformationMessage) ---"; cat Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.SymbolInformationMessage.json.stderr; exit 1; }

grep "imperative.intelligentcross.depthofbook.aspen.v1.11.symbolid" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.SymbolInformationMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.timestamp" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.SymbolInformationMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.symbol" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.SymbolInformationMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.listingmarket" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.SymbolInformationMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.reserved1" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.SymbolInformationMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.roundlotsize" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.SymbolInformationMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Imperative/IntelligentCross.DepthOfBook.Aspen.v1.11/SymbolStateMessage.pcap" \
  -X "lua_script:Imperative/DepthOfBook/Imperative_IntelligentCross_DepthOfBook_Aspen_v1_11_Dissector.lua" \
  -T json \
  > Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.SymbolStateMessage.json 2> Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.SymbolStateMessage.json.stderr \
  || { echo "--- tshark FAILED (SymbolStateMessage) ---"; cat Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.SymbolStateMessage.json.stderr; exit 1; }

grep "imperative.intelligentcross.depthofbook.aspen.v1.11.symbolid" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.SymbolStateMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.timestamp" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.SymbolStateMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.symbol" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.SymbolStateMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.state" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.SymbolStateMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.reserved1" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.SymbolStateMessage.json
grep "imperative.intelligentcross.depthofbook.aspen.v1.11.info" Imperative.IntelligentCross.DepthOfBook.Aspen.v1.11.SymbolStateMessage.json
