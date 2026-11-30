set -o errexit
set -o pipefail

chown -R tester:tester .

runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/ControlMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/Standard/Jpx_TseEquities_Standard_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.Standard.Flex.v19.5.ControlMessage.json 2> Jpx.TseEquities.Standard.Flex.v19.5.ControlMessage.json.stderr \
  || { echo "--- tshark FAILED (ControlMessage) ---"; cat Jpx.TseEquities.Standard.Flex.v19.5.ControlMessage.json.stderr; exit 1; }

grep "jpx.tseequities.standard.flex.v19.5.reserved2" Jpx.TseEquities.Standard.Flex.v19.5.ControlMessage.json
grep "jpx.tseequities.standard.flex.v19.5.testmodeflag" Jpx.TseEquities.Standard.Flex.v19.5.ControlMessage.json
grep "jpx.tseequities.standard.flex.v19.5.startendflag" Jpx.TseEquities.Standard.Flex.v19.5.ControlMessage.json
grep "jpx.tseequities.standard.flex.v19.5.time" Jpx.TseEquities.Standard.Flex.v19.5.ControlMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/MarketOrderMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/Standard/Jpx_TseEquities_Standard_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.Standard.Flex.v19.5.MarketOrderMessage.json 2> Jpx.TseEquities.Standard.Flex.v19.5.MarketOrderMessage.json.stderr \
  || { echo "--- tshark FAILED (MarketOrderMessage) ---"; cat Jpx.TseEquities.Standard.Flex.v19.5.MarketOrderMessage.json.stderr; exit 1; }

grep "jpx.tseequities.standard.flex.v19.5.reserved2" Jpx.TseEquities.Standard.Flex.v19.5.MarketOrderMessage.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.MarketOrderMessage.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.MarketOrderMessage.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.MarketOrderMessage.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.MarketOrderMessage.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.MarketOrderMessage.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.MarketOrderMessage.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.MarketOrderMessage.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.MarketOrderMessage.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.MarketOrderMessage.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.MarketOrderMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/OpenHighLowAndCurrentPriceMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/Standard/Jpx_TseEquities_Standard_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json 2> Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json.stderr \
  || { echo "--- tshark FAILED (OpenHighLowAndCurrentPriceMessage) ---"; cat Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json.stderr; exit 1; }

grep "jpx.tseequities.standard.flex.v19.5.reserved2" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.time" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.limitupflag" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.time" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.limitdownflag" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.time" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.currentchangeflag" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.stqreferencepointflag" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.reserved1" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
grep "jpx.tseequities.standard.flex.v19.5.closingpriceinputflag" Jpx.TseEquities.Standard.Flex.v19.5.OpenHighLowAndCurrentPriceMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/OverUnderMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/Standard/Jpx_TseEquities_Standard_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.Standard.Flex.v19.5.OverUnderMessage.json 2> Jpx.TseEquities.Standard.Flex.v19.5.OverUnderMessage.json.stderr \
  || { echo "--- tshark FAILED (OverUnderMessage) ---"; cat Jpx.TseEquities.Standard.Flex.v19.5.OverUnderMessage.json.stderr; exit 1; }

grep "jpx.tseequities.standard.flex.v19.5.reserved2" Jpx.TseEquities.Standard.Flex.v19.5.OverUnderMessage.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.OverUnderMessage.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.OverUnderMessage.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.OverUnderMessage.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.OverUnderMessage.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.OverUnderMessage.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.OverUnderMessage.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.OverUnderMessage.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.OverUnderMessage.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.OverUnderMessage.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.OverUnderMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote10Message.pcap" \
  -X "lua_script:Jpx/TseEquities/Standard/Jpx_TseEquities_Standard_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json 2> Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json.stderr \
  || { echo "--- tshark FAILED (Quote10Message) ---"; cat Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json.stderr; exit 1; }

grep "jpx.tseequities.standard.flex.v19.5.reserved2" Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json
grep "jpx.tseequities.standard.flex.v19.5.quoteflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json
grep "jpx.tseequities.standard.flex.v19.5.quoteflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote10Message.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote1Message.pcap" \
  -X "lua_script:Jpx/TseEquities/Standard/Jpx_TseEquities_Standard_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json 2> Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json.stderr \
  || { echo "--- tshark FAILED (Quote1Message) ---"; cat Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json.stderr; exit 1; }

grep "jpx.tseequities.standard.flex.v19.5.reserved2" Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json
grep "jpx.tseequities.standard.flex.v19.5.quoteflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json
grep "jpx.tseequities.standard.flex.v19.5.quoteflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote1Message.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote2Message.pcap" \
  -X "lua_script:Jpx/TseEquities/Standard/Jpx_TseEquities_Standard_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json 2> Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json.stderr \
  || { echo "--- tshark FAILED (Quote2Message) ---"; cat Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json.stderr; exit 1; }

grep "jpx.tseequities.standard.flex.v19.5.reserved2" Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json
grep "jpx.tseequities.standard.flex.v19.5.quoteflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json
grep "jpx.tseequities.standard.flex.v19.5.quoteflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote2Message.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote3Message.pcap" \
  -X "lua_script:Jpx/TseEquities/Standard/Jpx_TseEquities_Standard_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json 2> Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json.stderr \
  || { echo "--- tshark FAILED (Quote3Message) ---"; cat Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json.stderr; exit 1; }

grep "jpx.tseequities.standard.flex.v19.5.reserved2" Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json
grep "jpx.tseequities.standard.flex.v19.5.quoteflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json
grep "jpx.tseequities.standard.flex.v19.5.quoteflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote3Message.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote4Message.pcap" \
  -X "lua_script:Jpx/TseEquities/Standard/Jpx_TseEquities_Standard_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json 2> Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json.stderr \
  || { echo "--- tshark FAILED (Quote4Message) ---"; cat Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json.stderr; exit 1; }

grep "jpx.tseequities.standard.flex.v19.5.reserved2" Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json
grep "jpx.tseequities.standard.flex.v19.5.quoteflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json
grep "jpx.tseequities.standard.flex.v19.5.quoteflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote4Message.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote5Message.pcap" \
  -X "lua_script:Jpx/TseEquities/Standard/Jpx_TseEquities_Standard_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json 2> Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json.stderr \
  || { echo "--- tshark FAILED (Quote5Message) ---"; cat Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json.stderr; exit 1; }

grep "jpx.tseequities.standard.flex.v19.5.reserved2" Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json
grep "jpx.tseequities.standard.flex.v19.5.quoteflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json
grep "jpx.tseequities.standard.flex.v19.5.quoteflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote5Message.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote6Message.pcap" \
  -X "lua_script:Jpx/TseEquities/Standard/Jpx_TseEquities_Standard_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json 2> Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json.stderr \
  || { echo "--- tshark FAILED (Quote6Message) ---"; cat Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json.stderr; exit 1; }

grep "jpx.tseequities.standard.flex.v19.5.reserved2" Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json
grep "jpx.tseequities.standard.flex.v19.5.quoteflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json
grep "jpx.tseequities.standard.flex.v19.5.quoteflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote6Message.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote7Message.pcap" \
  -X "lua_script:Jpx/TseEquities/Standard/Jpx_TseEquities_Standard_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json 2> Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json.stderr \
  || { echo "--- tshark FAILED (Quote7Message) ---"; cat Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json.stderr; exit 1; }

grep "jpx.tseequities.standard.flex.v19.5.reserved2" Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json
grep "jpx.tseequities.standard.flex.v19.5.quoteflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json
grep "jpx.tseequities.standard.flex.v19.5.quoteflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote7Message.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote8Message.pcap" \
  -X "lua_script:Jpx/TseEquities/Standard/Jpx_TseEquities_Standard_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json 2> Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json.stderr \
  || { echo "--- tshark FAILED (Quote8Message) ---"; cat Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json.stderr; exit 1; }

grep "jpx.tseequities.standard.flex.v19.5.reserved2" Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json
grep "jpx.tseequities.standard.flex.v19.5.quoteflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json
grep "jpx.tseequities.standard.flex.v19.5.quoteflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote8Message.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/Quote9Message.pcap" \
  -X "lua_script:Jpx/TseEquities/Standard/Jpx_TseEquities_Standard_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json 2> Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json.stderr \
  || { echo "--- tshark FAILED (Quote9Message) ---"; cat Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json.stderr; exit 1; }

grep "jpx.tseequities.standard.flex.v19.5.reserved2" Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json
grep "jpx.tseequities.standard.flex.v19.5.quoteflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json
grep "jpx.tseequities.standard.flex.v19.5.unitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json
grep "jpx.tseequities.standard.flex.v19.5.pricevalue" Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json
grep "jpx.tseequities.standard.flex.v19.5.quoteflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json
grep "jpx.tseequities.standard.flex.v19.5.quantity" Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.Quote9Message.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/StatusInformationMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/Standard/Jpx_TseEquities_Standard_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.Standard.Flex.v19.5.StatusInformationMessage.json 2> Jpx.TseEquities.Standard.Flex.v19.5.StatusInformationMessage.json.stderr \
  || { echo "--- tshark FAILED (StatusInformationMessage) ---"; cat Jpx.TseEquities.Standard.Flex.v19.5.StatusInformationMessage.json.stderr; exit 1; }

grep "jpx.tseequities.standard.flex.v19.5.reserved2" Jpx.TseEquities.Standard.Flex.v19.5.StatusInformationMessage.json
grep "jpx.tseequities.standard.flex.v19.5.changeflag" Jpx.TseEquities.Standard.Flex.v19.5.StatusInformationMessage.json
grep "jpx.tseequities.standard.flex.v19.5.issuestatus" Jpx.TseEquities.Standard.Flex.v19.5.StatusInformationMessage.json
grep "jpx.tseequities.standard.flex.v19.5.statusflag" Jpx.TseEquities.Standard.Flex.v19.5.StatusInformationMessage.json
grep "jpx.tseequities.standard.flex.v19.5.shortsellingregulationflag" Jpx.TseEquities.Standard.Flex.v19.5.StatusInformationMessage.json
grep "jpx.tseequities.standard.flex.v19.5.precisetime" Jpx.TseEquities.Standard.Flex.v19.5.StatusInformationMessage.json
grep "jpx.tseequities.standard.flex.v19.5.reserved4" Jpx.TseEquities.Standard.Flex.v19.5.StatusInformationMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/TradingVolumeMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/Standard/Jpx_TseEquities_Standard_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.Standard.Flex.v19.5.TradingVolumeMessage.json 2> Jpx.TseEquities.Standard.Flex.v19.5.TradingVolumeMessage.json.stderr \
  || { echo "--- tshark FAILED (TradingVolumeMessage) ---"; cat Jpx.TseEquities.Standard.Flex.v19.5.TradingVolumeMessage.json.stderr; exit 1; }

grep "jpx.tseequities.standard.flex.v19.5.reserved2" Jpx.TseEquities.Standard.Flex.v19.5.TradingVolumeMessage.json
grep "jpx.tseequities.standard.flex.v19.5.reserved1" Jpx.TseEquities.Standard.Flex.v19.5.TradingVolumeMessage.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.TradingVolumeMessage.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumevalue" Jpx.TseEquities.Standard.Flex.v19.5.TradingVolumeMessage.json
grep "jpx.tseequities.standard.flex.v19.5.time" Jpx.TseEquities.Standard.Flex.v19.5.TradingVolumeMessage.json
grep "jpx.tseequities.standard.flex.v19.5.secondreserved1" Jpx.TseEquities.Standard.Flex.v19.5.TradingVolumeMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/TurnoverMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/Standard/Jpx_TseEquities_Standard_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.Standard.Flex.v19.5.TurnoverMessage.json 2> Jpx.TseEquities.Standard.Flex.v19.5.TurnoverMessage.json.stderr \
  || { echo "--- tshark FAILED (TurnoverMessage) ---"; cat Jpx.TseEquities.Standard.Flex.v19.5.TurnoverMessage.json.stderr; exit 1; }

grep "jpx.tseequities.standard.flex.v19.5.reserved2" Jpx.TseEquities.Standard.Flex.v19.5.TurnoverMessage.json
grep "jpx.tseequities.standard.flex.v19.5.reserved1" Jpx.TseEquities.Standard.Flex.v19.5.TurnoverMessage.json
grep "jpx.tseequities.standard.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.Standard.Flex.v19.5.TurnoverMessage.json
grep "jpx.tseequities.standard.flex.v19.5.turnovervalue" Jpx.TseEquities.Standard.Flex.v19.5.TurnoverMessage.json
grep "jpx.tseequities.standard.flex.v19.5.time" Jpx.TseEquities.Standard.Flex.v19.5.TurnoverMessage.json
grep "jpx.tseequities.standard.flex.v19.5.secondreserved1" Jpx.TseEquities.Standard.Flex.v19.5.TurnoverMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/UpdateNoMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/Standard/Jpx_TseEquities_Standard_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.Standard.Flex.v19.5.UpdateNoMessage.json 2> Jpx.TseEquities.Standard.Flex.v19.5.UpdateNoMessage.json.stderr \
  || { echo "--- tshark FAILED (UpdateNoMessage) ---"; cat Jpx.TseEquities.Standard.Flex.v19.5.UpdateNoMessage.json.stderr; exit 1; }

grep "jpx.tseequities.standard.flex.v19.5.updateno" Jpx.TseEquities.Standard.Flex.v19.5.UpdateNoMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.Standard.Flex.v19.5/VwapMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/Standard/Jpx_TseEquities_Standard_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.Standard.Flex.v19.5.VwapMessage.json 2> Jpx.TseEquities.Standard.Flex.v19.5.VwapMessage.json.stderr \
  || { echo "--- tshark FAILED (VwapMessage) ---"; cat Jpx.TseEquities.Standard.Flex.v19.5.VwapMessage.json.stderr; exit 1; }

grep "jpx.tseequities.standard.flex.v19.5.reserved2" Jpx.TseEquities.Standard.Flex.v19.5.VwapMessage.json
grep "jpx.tseequities.standard.flex.v19.5.reserved1" Jpx.TseEquities.Standard.Flex.v19.5.VwapMessage.json
grep "jpx.tseequities.standard.flex.v19.5.lotsizeunitflag" Jpx.TseEquities.Standard.Flex.v19.5.VwapMessage.json
grep "jpx.tseequities.standard.flex.v19.5.alldayvwapvalue" Jpx.TseEquities.Standard.Flex.v19.5.VwapMessage.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.VwapMessage.json
grep "jpx.tseequities.standard.flex.v19.5.time" Jpx.TseEquities.Standard.Flex.v19.5.VwapMessage.json
grep "jpx.tseequities.standard.flex.v19.5.secondreserved1" Jpx.TseEquities.Standard.Flex.v19.5.VwapMessage.json
grep "jpx.tseequities.standard.flex.v19.5.reserved1" Jpx.TseEquities.Standard.Flex.v19.5.VwapMessage.json
grep "jpx.tseequities.standard.flex.v19.5.lotsizeunitflag" Jpx.TseEquities.Standard.Flex.v19.5.VwapMessage.json
grep "jpx.tseequities.standard.flex.v19.5.currentsessionvwapvalue" Jpx.TseEquities.Standard.Flex.v19.5.VwapMessage.json
grep "jpx.tseequities.standard.flex.v19.5.sign" Jpx.TseEquities.Standard.Flex.v19.5.VwapMessage.json
grep "jpx.tseequities.standard.flex.v19.5.time" Jpx.TseEquities.Standard.Flex.v19.5.VwapMessage.json
grep "jpx.tseequities.standard.flex.v19.5.secondreserved1" Jpx.TseEquities.Standard.Flex.v19.5.VwapMessage.json
