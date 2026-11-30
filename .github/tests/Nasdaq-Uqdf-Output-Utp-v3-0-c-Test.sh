set -o errexit
set -o pipefail

chown -R tester:tester .

runuser -u tester -- tshark \
  -r "omi-data-packets/Nasdaq/Uqdf.Output.Utp.v3.0.c/CombinedQuoteMessageLongFormMessage.pcap" \
  -X "lua_script:Nasdaq/Uqdf/Output/Nasdaq_Uqdf_Output_Utp_v3_0_c_Dissector.lua" \
  -T json \
  > Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json 2> Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json.stderr \
  || { echo "--- tshark FAILED (CombinedQuoteMessageLongFormMessage) ---"; cat Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json.stderr; exit 1; }

grep "nasdaq.uqdf.output.utp.v3.0.c.marketcenteroriginator" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.submarketcenterid" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.siptimestamp" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.timestamp1" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.participanttoken" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.adftimestamp" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.symbollong" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.protectedbidpricelong" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.protectedbidsizelong" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.protectedaskpricelong" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.protectedasksizelong" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.quotecondition" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.sipgeneratedupdateflag" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.luldbboindicator" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.retailinterestindicator" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.nbboappendageindicator" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.luldnationalbboindicator" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.finraadfmpidappendageindicator" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.boloappendageindicator" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.oddlotattachmenttype" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.oddlotattachmentcount" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageLongFormMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Nasdaq/Uqdf.Output.Utp.v3.0.c/CombinedQuoteMessageShortFormMessage.pcap" \
  -X "lua_script:Nasdaq/Uqdf/Output/Nasdaq_Uqdf_Output_Utp_v3_0_c_Dissector.lua" \
  -T json \
  > Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json 2> Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json.stderr \
  || { echo "--- tshark FAILED (CombinedQuoteMessageShortFormMessage) ---"; cat Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json.stderr; exit 1; }

grep "nasdaq.uqdf.output.utp.v3.0.c.marketcenteroriginator" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.submarketcenterid" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.siptimestamp" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.timestamp1" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.participanttoken" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.symbolshort" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.protectedbidpriceshort" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.protectedbidsizeshort" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.protectedaskpriceshort" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.protectedasksizeshort" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.quotecondition" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.sipgeneratedupdateflag" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.luldbboindicator" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.retailinterestindicator" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.nbboappendageindicator" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.luldnationalbboindicator" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.boloappendageindicator" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.oddlotattachmenttype" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.oddlotattachmentcount" Nasdaq.Uqdf.Output.Utp.v3.0.c.CombinedQuoteMessageShortFormMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Nasdaq/Uqdf.Output.Utp.v3.0.c/LimitUpLimitDownPriceBandMessage.pcap" \
  -X "lua_script:Nasdaq/Uqdf/Output/Nasdaq_Uqdf_Output_Utp_v3_0_c_Dissector.lua" \
  -T json \
  > Nasdaq.Uqdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json 2> Nasdaq.Uqdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json.stderr \
  || { echo "--- tshark FAILED (LimitUpLimitDownPriceBandMessage) ---"; cat Nasdaq.Uqdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json.stderr; exit 1; }

grep "nasdaq.uqdf.output.utp.v3.0.c.marketcenteroriginator" Nasdaq.Uqdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.submarketcenterid" Nasdaq.Uqdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.siptimestamp" Nasdaq.Uqdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.timestamp1" Nasdaq.Uqdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.participanttoken" Nasdaq.Uqdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.symbollong" Nasdaq.Uqdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.luldpricebandindicator" Nasdaq.Uqdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.luldpricebandeffectivetime" Nasdaq.Uqdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.limitdownprice" Nasdaq.Uqdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.limitupprice" Nasdaq.Uqdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Nasdaq/Uqdf.Output.Utp.v3.0.c/MarketSessionOpenMessage.pcap" \
  -X "lua_script:Nasdaq/Uqdf/Output/Nasdaq_Uqdf_Output_Utp_v3_0_c_Dissector.lua" \
  -T json \
  > Nasdaq.Uqdf.Output.Utp.v3.0.c.MarketSessionOpenMessage.json 2> Nasdaq.Uqdf.Output.Utp.v3.0.c.MarketSessionOpenMessage.json.stderr \
  || { echo "--- tshark FAILED (MarketSessionOpenMessage) ---"; cat Nasdaq.Uqdf.Output.Utp.v3.0.c.MarketSessionOpenMessage.json.stderr; exit 1; }

grep "nasdaq.uqdf.output.utp.v3.0.c.marketcenteroriginator" Nasdaq.Uqdf.Output.Utp.v3.0.c.MarketSessionOpenMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.submarketcenterid" Nasdaq.Uqdf.Output.Utp.v3.0.c.MarketSessionOpenMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.siptimestamp" Nasdaq.Uqdf.Output.Utp.v3.0.c.MarketSessionOpenMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.timestamp1" Nasdaq.Uqdf.Output.Utp.v3.0.c.MarketSessionOpenMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.participanttoken" Nasdaq.Uqdf.Output.Utp.v3.0.c.MarketSessionOpenMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Nasdaq/Uqdf.Output.Utp.v3.0.c/OddLotQuoteMessageShortFormMessage.pcap" \
  -X "lua_script:Nasdaq/Uqdf/Output/Nasdaq_Uqdf_Output_Utp_v3_0_c_Dissector.lua" \
  -T json \
  > Nasdaq.Uqdf.Output.Utp.v3.0.c.OddLotQuoteMessageShortFormMessage.json 2> Nasdaq.Uqdf.Output.Utp.v3.0.c.OddLotQuoteMessageShortFormMessage.json.stderr \
  || { echo "--- tshark FAILED (OddLotQuoteMessageShortFormMessage) ---"; cat Nasdaq.Uqdf.Output.Utp.v3.0.c.OddLotQuoteMessageShortFormMessage.json.stderr; exit 1; }

grep "nasdaq.uqdf.output.utp.v3.0.c.marketcenteroriginator" Nasdaq.Uqdf.Output.Utp.v3.0.c.OddLotQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.submarketcenterid" Nasdaq.Uqdf.Output.Utp.v3.0.c.OddLotQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.siptimestamp" Nasdaq.Uqdf.Output.Utp.v3.0.c.OddLotQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.timestamp1" Nasdaq.Uqdf.Output.Utp.v3.0.c.OddLotQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.participanttoken" Nasdaq.Uqdf.Output.Utp.v3.0.c.OddLotQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.symbolshort" Nasdaq.Uqdf.Output.Utp.v3.0.c.OddLotQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.sipgeneratedupdateflag" Nasdaq.Uqdf.Output.Utp.v3.0.c.OddLotQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.boloappendageindicator" Nasdaq.Uqdf.Output.Utp.v3.0.c.OddLotQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.oddlotattachmenttype" Nasdaq.Uqdf.Output.Utp.v3.0.c.OddLotQuoteMessageShortFormMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.oddlotattachmentcount" Nasdaq.Uqdf.Output.Utp.v3.0.c.OddLotQuoteMessageShortFormMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Nasdaq/Uqdf.Output.Utp.v3.0.c/RegShoShortSalePriceTestRestrictedIndicatorMessage.pcap" \
  -X "lua_script:Nasdaq/Uqdf/Output/Nasdaq_Uqdf_Output_Utp_v3_0_c_Dissector.lua" \
  -T json \
  > Nasdaq.Uqdf.Output.Utp.v3.0.c.RegShoShortSalePriceTestRestrictedIndicatorMessage.json 2> Nasdaq.Uqdf.Output.Utp.v3.0.c.RegShoShortSalePriceTestRestrictedIndicatorMessage.json.stderr \
  || { echo "--- tshark FAILED (RegShoShortSalePriceTestRestrictedIndicatorMessage) ---"; cat Nasdaq.Uqdf.Output.Utp.v3.0.c.RegShoShortSalePriceTestRestrictedIndicatorMessage.json.stderr; exit 1; }

grep "nasdaq.uqdf.output.utp.v3.0.c.marketcenteroriginator" Nasdaq.Uqdf.Output.Utp.v3.0.c.RegShoShortSalePriceTestRestrictedIndicatorMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.submarketcenterid" Nasdaq.Uqdf.Output.Utp.v3.0.c.RegShoShortSalePriceTestRestrictedIndicatorMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.siptimestamp" Nasdaq.Uqdf.Output.Utp.v3.0.c.RegShoShortSalePriceTestRestrictedIndicatorMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.timestamp1" Nasdaq.Uqdf.Output.Utp.v3.0.c.RegShoShortSalePriceTestRestrictedIndicatorMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.participanttoken" Nasdaq.Uqdf.Output.Utp.v3.0.c.RegShoShortSalePriceTestRestrictedIndicatorMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.symbollong" Nasdaq.Uqdf.Output.Utp.v3.0.c.RegShoShortSalePriceTestRestrictedIndicatorMessage.json
grep "nasdaq.uqdf.output.utp.v3.0.c.regshoaction" Nasdaq.Uqdf.Output.Utp.v3.0.c.RegShoShortSalePriceTestRestrictedIndicatorMessage.json
