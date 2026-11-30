set -o errexit
set -o pipefail

chown -R tester:tester .

runuser -u tester -- tshark \
  -r "omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/AuctionCollarMessage.pcap" \
  -X "lua_script:Nasdaq/Utdf/Output/Nasdaq_Utdf_Output_Utp_v3_0_c_Dissector.lua" \
  -T json \
  > Nasdaq.Utdf.Output.Utp.v3.0.c.AuctionCollarMessage.json 2> Nasdaq.Utdf.Output.Utp.v3.0.c.AuctionCollarMessage.json.stderr \
  || { echo "--- tshark FAILED (AuctionCollarMessage) ---"; cat Nasdaq.Utdf.Output.Utp.v3.0.c.AuctionCollarMessage.json.stderr; exit 1; }

grep "nasdaq.utdf.output.utp.v3.0.c.marketcenteroriginator" Nasdaq.Utdf.Output.Utp.v3.0.c.AuctionCollarMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.submarketcenterid" Nasdaq.Utdf.Output.Utp.v3.0.c.AuctionCollarMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.siptimestamp" Nasdaq.Utdf.Output.Utp.v3.0.c.AuctionCollarMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.timestamp1" Nasdaq.Utdf.Output.Utp.v3.0.c.AuctionCollarMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.participanttoken" Nasdaq.Utdf.Output.Utp.v3.0.c.AuctionCollarMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.symbollong" Nasdaq.Utdf.Output.Utp.v3.0.c.AuctionCollarMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.tradingactionsequencenumber" Nasdaq.Utdf.Output.Utp.v3.0.c.AuctionCollarMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.collarreferenceprice" Nasdaq.Utdf.Output.Utp.v3.0.c.AuctionCollarMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.collarupprice" Nasdaq.Utdf.Output.Utp.v3.0.c.AuctionCollarMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.collardownprice" Nasdaq.Utdf.Output.Utp.v3.0.c.AuctionCollarMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.collarextensionindicator" Nasdaq.Utdf.Output.Utp.v3.0.c.AuctionCollarMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/CrossSroTradingActionMessage.pcap" \
  -X "lua_script:Nasdaq/Utdf/Output/Nasdaq_Utdf_Output_Utp_v3_0_c_Dissector.lua" \
  -T json \
  > Nasdaq.Utdf.Output.Utp.v3.0.c.CrossSroTradingActionMessage.json 2> Nasdaq.Utdf.Output.Utp.v3.0.c.CrossSroTradingActionMessage.json.stderr \
  || { echo "--- tshark FAILED (CrossSroTradingActionMessage) ---"; cat Nasdaq.Utdf.Output.Utp.v3.0.c.CrossSroTradingActionMessage.json.stderr; exit 1; }

grep "nasdaq.utdf.output.utp.v3.0.c.marketcenteroriginator" Nasdaq.Utdf.Output.Utp.v3.0.c.CrossSroTradingActionMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.submarketcenterid" Nasdaq.Utdf.Output.Utp.v3.0.c.CrossSroTradingActionMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.siptimestamp" Nasdaq.Utdf.Output.Utp.v3.0.c.CrossSroTradingActionMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.timestamp1" Nasdaq.Utdf.Output.Utp.v3.0.c.CrossSroTradingActionMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.participanttoken" Nasdaq.Utdf.Output.Utp.v3.0.c.CrossSroTradingActionMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.symbollong" Nasdaq.Utdf.Output.Utp.v3.0.c.CrossSroTradingActionMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.tradingactioncode" Nasdaq.Utdf.Output.Utp.v3.0.c.CrossSroTradingActionMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.tradingactionsequencenumber" Nasdaq.Utdf.Output.Utp.v3.0.c.CrossSroTradingActionMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.actiontime" Nasdaq.Utdf.Output.Utp.v3.0.c.CrossSroTradingActionMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.reasonforthetradingaction" Nasdaq.Utdf.Output.Utp.v3.0.c.CrossSroTradingActionMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/FractionalAsOfTradeMessage.pcap" \
  -X "lua_script:Nasdaq/Utdf/Output/Nasdaq_Utdf_Output_Utp_v3_0_c_Dissector.lua" \
  -T json \
  > Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalAsOfTradeMessage.json 2> Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalAsOfTradeMessage.json.stderr \
  || { echo "--- tshark FAILED (FractionalAsOfTradeMessage) ---"; cat Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalAsOfTradeMessage.json.stderr; exit 1; }

grep "nasdaq.utdf.output.utp.v3.0.c.marketcenteroriginator" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalAsOfTradeMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.submarketcenterid" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalAsOfTradeMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.siptimestamp" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalAsOfTradeMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.timestamp1" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalAsOfTradeMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.participanttoken" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalAsOfTradeMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.timestamp2" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalAsOfTradeMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.symbollong" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalAsOfTradeMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.tradeid" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalAsOfTradeMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.tradepricelong" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalAsOfTradeMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.tradevolume" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalAsOfTradeMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.salecondition" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalAsOfTradeMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.tradethroughexemptflag" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalAsOfTradeMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.sellerssaledays" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalAsOfTradeMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.asofaction" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalAsOfTradeMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.timestampoftrade" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalAsOfTradeMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/FractionalTradeCancelErrorMessage.pcap" \
  -X "lua_script:Nasdaq/Utdf/Output/Nasdaq_Utdf_Output_Utp_v3_0_c_Dissector.lua" \
  -T json \
  > Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json 2> Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json.stderr \
  || { echo "--- tshark FAILED (FractionalTradeCancelErrorMessage) ---"; cat Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json.stderr; exit 1; }

grep "nasdaq.utdf.output.utp.v3.0.c.marketcenteroriginator" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.submarketcenterid" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.siptimestamp" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.timestamp1" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.participanttoken" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.timestamp2" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.symbollong" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.tradecancellationtype" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.originaltradeid" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.originaltradeprice" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.originalvolumelong" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.originalsalecondition" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.originaltradethroughexemptflag" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.originalsellerssaledays" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.consolidatedhighprice" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.consolidatedlowprice" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.consolidatedlastprice" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.consolidatedvolume" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.consolidatedpricechangeindicator" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.consolidatedlastpriceoriginator" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.marketparticipanthighprice" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.marketparticipantlowprice" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.marketparticipantlastprice" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.marketparticipantvolume" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeCancelErrorMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/FractionalTradeReportMessageLongFormMessage.pcap" \
  -X "lua_script:Nasdaq/Utdf/Output/Nasdaq_Utdf_Output_Utp_v3_0_c_Dissector.lua" \
  -T json \
  > Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageLongFormMessage.json 2> Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageLongFormMessage.json.stderr \
  || { echo "--- tshark FAILED (FractionalTradeReportMessageLongFormMessage) ---"; cat Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageLongFormMessage.json.stderr; exit 1; }

grep "nasdaq.utdf.output.utp.v3.0.c.marketcenteroriginator" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageLongFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.submarketcenterid" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageLongFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.siptimestamp" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageLongFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.timestamp1" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageLongFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.participanttoken" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageLongFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.timestamp2" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageLongFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.symbollong" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageLongFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.tradeid" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageLongFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.tradepricelong" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageLongFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.tradevolume" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageLongFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.salecondition" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageLongFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.tradethroughexemptflag" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageLongFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.sellerssaledays" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageLongFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.consolidatedpricechangeindicator" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageLongFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.participantpricechangeindicator" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageLongFormMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/FractionalTradeReportMessageShortFormMessage.pcap" \
  -X "lua_script:Nasdaq/Utdf/Output/Nasdaq_Utdf_Output_Utp_v3_0_c_Dissector.lua" \
  -T json \
  > Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageShortFormMessage.json 2> Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageShortFormMessage.json.stderr \
  || { echo "--- tshark FAILED (FractionalTradeReportMessageShortFormMessage) ---"; cat Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageShortFormMessage.json.stderr; exit 1; }

grep "nasdaq.utdf.output.utp.v3.0.c.marketcenteroriginator" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageShortFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.submarketcenterid" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageShortFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.siptimestamp" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageShortFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.timestamp1" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageShortFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.participanttoken" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageShortFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.timestamp2" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageShortFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.symbolshort" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageShortFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.tradeid" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageShortFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.tradepriceshort" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageShortFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.tradevolume" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageShortFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.salecondition" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageShortFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.tradethroughexemptflag" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageShortFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.consolidatedpricechangeindicator" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageShortFormMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.participantpricechangeindicator" Nasdaq.Utdf.Output.Utp.v3.0.c.FractionalTradeReportMessageShortFormMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/LimitUpLimitDownPriceBandMessage.pcap" \
  -X "lua_script:Nasdaq/Utdf/Output/Nasdaq_Utdf_Output_Utp_v3_0_c_Dissector.lua" \
  -T json \
  > Nasdaq.Utdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json 2> Nasdaq.Utdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json.stderr \
  || { echo "--- tshark FAILED (LimitUpLimitDownPriceBandMessage) ---"; cat Nasdaq.Utdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json.stderr; exit 1; }

grep "nasdaq.utdf.output.utp.v3.0.c.marketcenteroriginator" Nasdaq.Utdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.submarketcenterid" Nasdaq.Utdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.siptimestamp" Nasdaq.Utdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.timestamp1" Nasdaq.Utdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.participanttoken" Nasdaq.Utdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.symbollong" Nasdaq.Utdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.luldpricebandindicator" Nasdaq.Utdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.luldpricebandeffectivetime" Nasdaq.Utdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.limitdownprice" Nasdaq.Utdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.limitupprice" Nasdaq.Utdf.Output.Utp.v3.0.c.LimitUpLimitDownPriceBandMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/MarketSessionOpenMessage.pcap" \
  -X "lua_script:Nasdaq/Utdf/Output/Nasdaq_Utdf_Output_Utp_v3_0_c_Dissector.lua" \
  -T json \
  > Nasdaq.Utdf.Output.Utp.v3.0.c.MarketSessionOpenMessage.json 2> Nasdaq.Utdf.Output.Utp.v3.0.c.MarketSessionOpenMessage.json.stderr \
  || { echo "--- tshark FAILED (MarketSessionOpenMessage) ---"; cat Nasdaq.Utdf.Output.Utp.v3.0.c.MarketSessionOpenMessage.json.stderr; exit 1; }

grep "nasdaq.utdf.output.utp.v3.0.c.marketcenteroriginator" Nasdaq.Utdf.Output.Utp.v3.0.c.MarketSessionOpenMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.submarketcenterid" Nasdaq.Utdf.Output.Utp.v3.0.c.MarketSessionOpenMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.siptimestamp" Nasdaq.Utdf.Output.Utp.v3.0.c.MarketSessionOpenMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.timestamp1" Nasdaq.Utdf.Output.Utp.v3.0.c.MarketSessionOpenMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.participanttoken" Nasdaq.Utdf.Output.Utp.v3.0.c.MarketSessionOpenMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Nasdaq/Utdf.Output.Utp.v3.0.c/RegShoShortSalePriceTestRestrictedIndicatorMessage.pcap" \
  -X "lua_script:Nasdaq/Utdf/Output/Nasdaq_Utdf_Output_Utp_v3_0_c_Dissector.lua" \
  -T json \
  > Nasdaq.Utdf.Output.Utp.v3.0.c.RegShoShortSalePriceTestRestrictedIndicatorMessage.json 2> Nasdaq.Utdf.Output.Utp.v3.0.c.RegShoShortSalePriceTestRestrictedIndicatorMessage.json.stderr \
  || { echo "--- tshark FAILED (RegShoShortSalePriceTestRestrictedIndicatorMessage) ---"; cat Nasdaq.Utdf.Output.Utp.v3.0.c.RegShoShortSalePriceTestRestrictedIndicatorMessage.json.stderr; exit 1; }

grep "nasdaq.utdf.output.utp.v3.0.c.marketcenteroriginator" Nasdaq.Utdf.Output.Utp.v3.0.c.RegShoShortSalePriceTestRestrictedIndicatorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.submarketcenterid" Nasdaq.Utdf.Output.Utp.v3.0.c.RegShoShortSalePriceTestRestrictedIndicatorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.siptimestamp" Nasdaq.Utdf.Output.Utp.v3.0.c.RegShoShortSalePriceTestRestrictedIndicatorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.timestamp1" Nasdaq.Utdf.Output.Utp.v3.0.c.RegShoShortSalePriceTestRestrictedIndicatorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.participanttoken" Nasdaq.Utdf.Output.Utp.v3.0.c.RegShoShortSalePriceTestRestrictedIndicatorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.symbollong" Nasdaq.Utdf.Output.Utp.v3.0.c.RegShoShortSalePriceTestRestrictedIndicatorMessage.json
grep "nasdaq.utdf.output.utp.v3.0.c.regshoaction" Nasdaq.Utdf.Output.Utp.v3.0.c.RegShoShortSalePriceTestRestrictedIndicatorMessage.json
