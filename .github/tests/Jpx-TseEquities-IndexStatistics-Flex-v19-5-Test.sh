set -o errexit
set -o pipefail

chown -R tester:tester .

runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/ControlMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/IndexStatistics/Jpx_TseEquities_IndexStatistics_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.IndexStatistics.Flex.v19.5.ControlMessage.json 2> Jpx.TseEquities.IndexStatistics.Flex.v19.5.ControlMessage.json.stderr \
  || { echo "--- tshark FAILED (ControlMessage) ---"; cat Jpx.TseEquities.IndexStatistics.Flex.v19.5.ControlMessage.json.stderr; exit 1; }

grep "jpx.tseequities.indexstatistics.flex.v19.5.reserved2" Jpx.TseEquities.IndexStatistics.Flex.v19.5.ControlMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.testmodeflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.ControlMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.startendflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.ControlMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.timec6hhmm" Jpx.TseEquities.IndexStatistics.Flex.v19.5.ControlMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/EstimatedTotalTradingVolumeMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/IndexStatistics/Jpx_TseEquities_IndexStatistics_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.IndexStatistics.Flex.v19.5.EstimatedTotalTradingVolumeMessage.json 2> Jpx.TseEquities.IndexStatistics.Flex.v19.5.EstimatedTotalTradingVolumeMessage.json.stderr \
  || { echo "--- tshark FAILED (EstimatedTotalTradingVolumeMessage) ---"; cat Jpx.TseEquities.IndexStatistics.Flex.v19.5.EstimatedTotalTradingVolumeMessage.json.stderr; exit 1; }

grep "jpx.tseequities.indexstatistics.flex.v19.5.reserved2" Jpx.TseEquities.IndexStatistics.Flex.v19.5.EstimatedTotalTradingVolumeMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.outputtime" Jpx.TseEquities.IndexStatistics.Flex.v19.5.EstimatedTotalTradingVolumeMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.issueclassificationcode" Jpx.TseEquities.IndexStatistics.Flex.v19.5.EstimatedTotalTradingVolumeMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.otherclassificationcode" Jpx.TseEquities.IndexStatistics.Flex.v19.5.EstimatedTotalTradingVolumeMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.EstimatedTotalTradingVolumeMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.estimatedtotaltradingvolumevalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.EstimatedTotalTradingVolumeMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/EstimatedTotalTurnoverMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/IndexStatistics/Jpx_TseEquities_IndexStatistics_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.IndexStatistics.Flex.v19.5.EstimatedTotalTurnoverMessage.json 2> Jpx.TseEquities.IndexStatistics.Flex.v19.5.EstimatedTotalTurnoverMessage.json.stderr \
  || { echo "--- tshark FAILED (EstimatedTotalTurnoverMessage) ---"; cat Jpx.TseEquities.IndexStatistics.Flex.v19.5.EstimatedTotalTurnoverMessage.json.stderr; exit 1; }

grep "jpx.tseequities.indexstatistics.flex.v19.5.reserved2" Jpx.TseEquities.IndexStatistics.Flex.v19.5.EstimatedTotalTurnoverMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.outputtime" Jpx.TseEquities.IndexStatistics.Flex.v19.5.EstimatedTotalTurnoverMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.issueclassificationcode" Jpx.TseEquities.IndexStatistics.Flex.v19.5.EstimatedTotalTurnoverMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.otherclassificationflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.EstimatedTotalTurnoverMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.EstimatedTotalTurnoverMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.estimatedtotalturnovervalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.EstimatedTotalTurnoverMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.reserved1" Jpx.TseEquities.IndexStatistics.Flex.v19.5.EstimatedTotalTurnoverMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/IndexOpenHighLowAndClosingPricesMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/IndexStatistics/Jpx_TseEquities_IndexStatistics_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json 2> Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json.stderr \
  || { echo "--- tshark FAILED (IndexOpenHighLowAndClosingPricesMessage) ---"; cat Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json.stderr; exit 1; }

grep "jpx.tseequities.indexstatistics.flex.v19.5.reserved2" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.indextype" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.unitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.indexvalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.timec6hhmmss" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.flag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.unitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.indexvalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.timec6hhmmss" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.flag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.unitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.indexvalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.timec6hhmmss" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.flag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.unitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.indexvalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.timec6hhmmss" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.flag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.netchangerate" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.unitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.netchange" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.secondsign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.IndexOpenHighLowAndClosingPricesMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/JapaneseYenCbIndicatorMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/IndexStatistics/Jpx_TseEquities_IndexStatistics_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json 2> Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json.stderr \
  || { echo "--- tshark FAILED (JapaneseYenCbIndicatorMessage) ---"; cat Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json.stderr; exit 1; }

grep "jpx.tseequities.indexstatistics.flex.v19.5.reserved2" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.outputtime" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.unitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.simpleaveragevalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.secondunitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.dayondaycomparison" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.secondsign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.divergenceaveragevalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.dayondaycomparisonrate" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.secondsign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.unitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.parityaveragevalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.secondunitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.dayondaycomparison" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.secondsign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.directyieldaveragevalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.dayondaycomparisonrate" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.secondsign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.unitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.simpleaveragevalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.divergenceaveragevalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.unitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.parityaveragevalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.directyieldaveragevalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.unitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.simpleaveragevalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.divergenceaveragevalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.unitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.parityaveragevalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.directyieldaveragevalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.JapaneseYenCbIndicatorMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/MarketValueMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/IndexStatistics/Jpx_TseEquities_IndexStatistics_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.IndexStatistics.Flex.v19.5.MarketValueMessage.json 2> Jpx.TseEquities.IndexStatistics.Flex.v19.5.MarketValueMessage.json.stderr \
  || { echo "--- tshark FAILED (MarketValueMessage) ---"; cat Jpx.TseEquities.IndexStatistics.Flex.v19.5.MarketValueMessage.json.stderr; exit 1; }

grep "jpx.tseequities.indexstatistics.flex.v19.5.reserved2" Jpx.TseEquities.IndexStatistics.Flex.v19.5.MarketValueMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.timec6hhmm" Jpx.TseEquities.IndexStatistics.Flex.v19.5.MarketValueMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.issueclassificationcode" Jpx.TseEquities.IndexStatistics.Flex.v19.5.MarketValueMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.MarketValueMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.totalmarketvalueamount" Jpx.TseEquities.IndexStatistics.Flex.v19.5.MarketValueMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.MarketValueMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.dayondaycomparison" Jpx.TseEquities.IndexStatistics.Flex.v19.5.MarketValueMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.MarketValueMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/NumberOfGainersDeclinersMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/IndexStatistics/Jpx_TseEquities_IndexStatistics_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.IndexStatistics.Flex.v19.5.NumberOfGainersDeclinersMessage.json 2> Jpx.TseEquities.IndexStatistics.Flex.v19.5.NumberOfGainersDeclinersMessage.json.stderr \
  || { echo "--- tshark FAILED (NumberOfGainersDeclinersMessage) ---"; cat Jpx.TseEquities.IndexStatistics.Flex.v19.5.NumberOfGainersDeclinersMessage.json.stderr; exit 1; }

grep "jpx.tseequities.indexstatistics.flex.v19.5.reserved2" Jpx.TseEquities.IndexStatistics.Flex.v19.5.NumberOfGainersDeclinersMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.outputtime" Jpx.TseEquities.IndexStatistics.Flex.v19.5.NumberOfGainersDeclinersMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.issueclassificationcode" Jpx.TseEquities.IndexStatistics.Flex.v19.5.NumberOfGainersDeclinersMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.numberoflistedcompanies" Jpx.TseEquities.IndexStatistics.Flex.v19.5.NumberOfGainersDeclinersMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.numberoflistedissues" Jpx.TseEquities.IndexStatistics.Flex.v19.5.NumberOfGainersDeclinersMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.numberofissues" Jpx.TseEquities.IndexStatistics.Flex.v19.5.NumberOfGainersDeclinersMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.ratio" Jpx.TseEquities.IndexStatistics.Flex.v19.5.NumberOfGainersDeclinersMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.numberofissues" Jpx.TseEquities.IndexStatistics.Flex.v19.5.NumberOfGainersDeclinersMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.ratio" Jpx.TseEquities.IndexStatistics.Flex.v19.5.NumberOfGainersDeclinersMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.numberofissues" Jpx.TseEquities.IndexStatistics.Flex.v19.5.NumberOfGainersDeclinersMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.ratio" Jpx.TseEquities.IndexStatistics.Flex.v19.5.NumberOfGainersDeclinersMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.numberofissues" Jpx.TseEquities.IndexStatistics.Flex.v19.5.NumberOfGainersDeclinersMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.ratio" Jpx.TseEquities.IndexStatistics.Flex.v19.5.NumberOfGainersDeclinersMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.numberofissues" Jpx.TseEquities.IndexStatistics.Flex.v19.5.NumberOfGainersDeclinersMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.ratio" Jpx.TseEquities.IndexStatistics.Flex.v19.5.NumberOfGainersDeclinersMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.numberofissues" Jpx.TseEquities.IndexStatistics.Flex.v19.5.NumberOfGainersDeclinersMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.ratio" Jpx.TseEquities.IndexStatistics.Flex.v19.5.NumberOfGainersDeclinersMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/RankingByNetChangeRateMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/IndexStatistics/Jpx_TseEquities_IndexStatistics_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.IndexStatistics.Flex.v19.5.RankingByNetChangeRateMessage.json 2> Jpx.TseEquities.IndexStatistics.Flex.v19.5.RankingByNetChangeRateMessage.json.stderr \
  || { echo "--- tshark FAILED (RankingByNetChangeRateMessage) ---"; cat Jpx.TseEquities.IndexStatistics.Flex.v19.5.RankingByNetChangeRateMessage.json.stderr; exit 1; }

grep "jpx.tseequities.indexstatistics.flex.v19.5.reserved2" Jpx.TseEquities.IndexStatistics.Flex.v19.5.RankingByNetChangeRateMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.outputtime" Jpx.TseEquities.IndexStatistics.Flex.v19.5.RankingByNetChangeRateMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.issueclassificationcode" Jpx.TseEquities.IndexStatistics.Flex.v19.5.RankingByNetChangeRateMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.netchangedistinction" Jpx.TseEquities.IndexStatistics.Flex.v19.5.RankingByNetChangeRateMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/RankingByTradingVolumeMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/IndexStatistics/Jpx_TseEquities_IndexStatistics_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.IndexStatistics.Flex.v19.5.RankingByTradingVolumeMessage.json 2> Jpx.TseEquities.IndexStatistics.Flex.v19.5.RankingByTradingVolumeMessage.json.stderr \
  || { echo "--- tshark FAILED (RankingByTradingVolumeMessage) ---"; cat Jpx.TseEquities.IndexStatistics.Flex.v19.5.RankingByTradingVolumeMessage.json.stderr; exit 1; }

grep "jpx.tseequities.indexstatistics.flex.v19.5.reserved2" Jpx.TseEquities.IndexStatistics.Flex.v19.5.RankingByTradingVolumeMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.outputtime" Jpx.TseEquities.IndexStatistics.Flex.v19.5.RankingByTradingVolumeMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.issueclassificationcode" Jpx.TseEquities.IndexStatistics.Flex.v19.5.RankingByTradingVolumeMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/RankingByTurnoverMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/IndexStatistics/Jpx_TseEquities_IndexStatistics_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.IndexStatistics.Flex.v19.5.RankingByTurnoverMessage.json 2> Jpx.TseEquities.IndexStatistics.Flex.v19.5.RankingByTurnoverMessage.json.stderr \
  || { echo "--- tshark FAILED (RankingByTurnoverMessage) ---"; cat Jpx.TseEquities.IndexStatistics.Flex.v19.5.RankingByTurnoverMessage.json.stderr; exit 1; }

grep "jpx.tseequities.indexstatistics.flex.v19.5.reserved2" Jpx.TseEquities.IndexStatistics.Flex.v19.5.RankingByTurnoverMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.outputtime" Jpx.TseEquities.IndexStatistics.Flex.v19.5.RankingByTurnoverMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.issueclassificationcode" Jpx.TseEquities.IndexStatistics.Flex.v19.5.RankingByTurnoverMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/SimpleStockPriceAverageByIndustryMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/IndexStatistics/Jpx_TseEquities_IndexStatistics_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageByIndustryMessage.json 2> Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageByIndustryMessage.json.stderr \
  || { echo "--- tshark FAILED (SimpleStockPriceAverageByIndustryMessage) ---"; cat Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageByIndustryMessage.json.stderr; exit 1; }

grep "jpx.tseequities.indexstatistics.flex.v19.5.reserved2" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageByIndustryMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.outputtime" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageByIndustryMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.industrycode" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageByIndustryMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.unitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageByIndustryMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.simplestockpriceaveragevalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageByIndustryMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageByIndustryMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.unitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageByIndustryMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.dayondaycomparison" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageByIndustryMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageByIndustryMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/SimpleStockPriceAverageMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/IndexStatistics/Jpx_TseEquities_IndexStatistics_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageMessage.json 2> Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageMessage.json.stderr \
  || { echo "--- tshark FAILED (SimpleStockPriceAverageMessage) ---"; cat Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageMessage.json.stderr; exit 1; }

grep "jpx.tseequities.indexstatistics.flex.v19.5.reserved2" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.outputtime" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.issueclassificationcode" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.unitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.simplestockpriceaveragevalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.unitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.dayondaycomparison" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleStockPriceAverageMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/SimpleYieldMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/IndexStatistics/Jpx_TseEquities_IndexStatistics_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleYieldMessage.json 2> Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleYieldMessage.json.stderr \
  || { echo "--- tshark FAILED (SimpleYieldMessage) ---"; cat Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleYieldMessage.json.stderr; exit 1; }

grep "jpx.tseequities.indexstatistics.flex.v19.5.reserved2" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleYieldMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.timec6hhmm" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleYieldMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.issueclassificationcode" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleYieldMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.simpleyieldvalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleYieldMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleYieldMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.dayondaycomparisonrate" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleYieldMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.SimpleYieldMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/VwapByMarketMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/IndexStatistics/Jpx_TseEquities_IndexStatistics_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.IndexStatistics.Flex.v19.5.VwapByMarketMessage.json 2> Jpx.TseEquities.IndexStatistics.Flex.v19.5.VwapByMarketMessage.json.stderr \
  || { echo "--- tshark FAILED (VwapByMarketMessage) ---"; cat Jpx.TseEquities.IndexStatistics.Flex.v19.5.VwapByMarketMessage.json.stderr; exit 1; }

grep "jpx.tseequities.indexstatistics.flex.v19.5.reserved2" Jpx.TseEquities.IndexStatistics.Flex.v19.5.VwapByMarketMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.outputtime" Jpx.TseEquities.IndexStatistics.Flex.v19.5.VwapByMarketMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.issueclassificationcode" Jpx.TseEquities.IndexStatistics.Flex.v19.5.VwapByMarketMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.unitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.VwapByMarketMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.vwapbymarketvalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.VwapByMarketMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.VwapByMarketMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.reserved1" Jpx.TseEquities.IndexStatistics.Flex.v19.5.VwapByMarketMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.secondunitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.VwapByMarketMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.dayondaycomparison" Jpx.TseEquities.IndexStatistics.Flex.v19.5.VwapByMarketMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.secondsign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.VwapByMarketMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/WeightedStockPriceAverageMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/IndexStatistics/Jpx_TseEquities_IndexStatistics_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedStockPriceAverageMessage.json 2> Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedStockPriceAverageMessage.json.stderr \
  || { echo "--- tshark FAILED (WeightedStockPriceAverageMessage) ---"; cat Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedStockPriceAverageMessage.json.stderr; exit 1; }

grep "jpx.tseequities.indexstatistics.flex.v19.5.reserved2" Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedStockPriceAverageMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.outputtime" Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedStockPriceAverageMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.issueclassificationcode" Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedStockPriceAverageMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.unitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedStockPriceAverageMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.weightedstockpriceaveragevalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedStockPriceAverageMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedStockPriceAverageMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.unitflag" Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedStockPriceAverageMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.dayondaycomparison" Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedStockPriceAverageMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedStockPriceAverageMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.IndexStatistics.Flex.v19.5/WeightedYieldMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/IndexStatistics/Jpx_TseEquities_IndexStatistics_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedYieldMessage.json 2> Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedYieldMessage.json.stderr \
  || { echo "--- tshark FAILED (WeightedYieldMessage) ---"; cat Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedYieldMessage.json.stderr; exit 1; }

grep "jpx.tseequities.indexstatistics.flex.v19.5.reserved2" Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedYieldMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.timec6hhmm" Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedYieldMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.issueclassificationcode" Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedYieldMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.weightedyieldvalue" Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedYieldMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedYieldMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.dayondaycomparisonrate" Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedYieldMessage.json
grep "jpx.tseequities.indexstatistics.flex.v19.5.sign" Jpx.TseEquities.IndexStatistics.Flex.v19.5.WeightedYieldMessage.json
