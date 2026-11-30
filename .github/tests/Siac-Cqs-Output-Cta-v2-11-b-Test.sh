set -o errexit
set -o pipefail

chown -R tester:tester .

runuser -u tester -- tshark \
  -r "omi-data-packets/Siac/Cqs.Output.Cta.v2.11.b/AuctionStatusMessage.pcap" \
  -X "lua_script:Siac/Cqs/Output/Siac_Cqs_Output_Cta_v2_11_b_Dissector.lua" \
  -T json \
  > Siac.Cqs.Output.Cta.v2.11.b.AuctionStatusMessage.json 2> Siac.Cqs.Output.Cta.v2.11.b.AuctionStatusMessage.json.stderr \
  || { echo "--- tshark FAILED (AuctionStatusMessage) ---"; cat Siac.Cqs.Output.Cta.v2.11.b.AuctionStatusMessage.json.stderr; exit 1; }

grep "siac.cqs.output.cta.v2.11.b.participantid" Siac.Cqs.Output.Cta.v2.11.b.AuctionStatusMessage.json
grep "siac.cqs.output.cta.v2.11.b.seconds" Siac.Cqs.Output.Cta.v2.11.b.AuctionStatusMessage.json
grep "siac.cqs.output.cta.v2.11.b.nanoseconds" Siac.Cqs.Output.Cta.v2.11.b.AuctionStatusMessage.json
grep "siac.cqs.output.cta.v2.11.b.messageid" Siac.Cqs.Output.Cta.v2.11.b.AuctionStatusMessage.json
grep "siac.cqs.output.cta.v2.11.b.transactionid" Siac.Cqs.Output.Cta.v2.11.b.AuctionStatusMessage.json
grep "siac.cqs.output.cta.v2.11.b.participantreferencenumber" Siac.Cqs.Output.Cta.v2.11.b.AuctionStatusMessage.json
grep "siac.cqs.output.cta.v2.11.b.securitysymbol" Siac.Cqs.Output.Cta.v2.11.b.AuctionStatusMessage.json
grep "siac.cqs.output.cta.v2.11.b.instrumenttype" Siac.Cqs.Output.Cta.v2.11.b.AuctionStatusMessage.json
grep "siac.cqs.output.cta.v2.11.b.auctioncollarreferenceprice" Siac.Cqs.Output.Cta.v2.11.b.AuctionStatusMessage.json
grep "siac.cqs.output.cta.v2.11.b.auctioncollarupperthresholdprice" Siac.Cqs.Output.Cta.v2.11.b.AuctionStatusMessage.json
grep "siac.cqs.output.cta.v2.11.b.auctioncollarlowerthresholdprice" Siac.Cqs.Output.Cta.v2.11.b.AuctionStatusMessage.json
grep "siac.cqs.output.cta.v2.11.b.numberofextensions" Siac.Cqs.Output.Cta.v2.11.b.AuctionStatusMessage.json
grep "siac.cqs.output.cta.v2.11.b.shortsalerestrictionindicator" Siac.Cqs.Output.Cta.v2.11.b.AuctionStatusMessage.json
grep "siac.cqs.output.cta.v2.11.b.primarylistingmarketparticipantid" Siac.Cqs.Output.Cta.v2.11.b.AuctionStatusMessage.json
grep "siac.cqs.output.cta.v2.11.b.financialstatusindicator" Siac.Cqs.Output.Cta.v2.11.b.AuctionStatusMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Siac/Cqs.Output.Cta.v2.11.b/LineIntegrityMessage.pcap" \
  -X "lua_script:Siac/Cqs/Output/Siac_Cqs_Output_Cta_v2_11_b_Dissector.lua" \
  -T json \
  > Siac.Cqs.Output.Cta.v2.11.b.LineIntegrityMessage.json 2> Siac.Cqs.Output.Cta.v2.11.b.LineIntegrityMessage.json.stderr \
  || { echo "--- tshark FAILED (LineIntegrityMessage) ---"; cat Siac.Cqs.Output.Cta.v2.11.b.LineIntegrityMessage.json.stderr; exit 1; }

grep "siac.cqs.output.cta.v2.11.b.participantid" Siac.Cqs.Output.Cta.v2.11.b.LineIntegrityMessage.json
grep "siac.cqs.output.cta.v2.11.b.seconds" Siac.Cqs.Output.Cta.v2.11.b.LineIntegrityMessage.json
grep "siac.cqs.output.cta.v2.11.b.nanoseconds" Siac.Cqs.Output.Cta.v2.11.b.LineIntegrityMessage.json
grep "siac.cqs.output.cta.v2.11.b.messageid" Siac.Cqs.Output.Cta.v2.11.b.LineIntegrityMessage.json
grep "siac.cqs.output.cta.v2.11.b.transactionid" Siac.Cqs.Output.Cta.v2.11.b.LineIntegrityMessage.json
grep "siac.cqs.output.cta.v2.11.b.participantreferencenumber" Siac.Cqs.Output.Cta.v2.11.b.LineIntegrityMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Siac/Cqs.Output.Cta.v2.11.b/OddLotLongQuoteMessage.pcap" \
  -X "lua_script:Siac/Cqs/Output/Siac_Cqs_Output_Cta_v2_11_b_Dissector.lua" \
  -T json \
  > Siac.Cqs.Output.Cta.v2.11.b.OddLotLongQuoteMessage.json 2> Siac.Cqs.Output.Cta.v2.11.b.OddLotLongQuoteMessage.json.stderr \
  || { echo "--- tshark FAILED (OddLotLongQuoteMessage) ---"; cat Siac.Cqs.Output.Cta.v2.11.b.OddLotLongQuoteMessage.json.stderr; exit 1; }

grep "siac.cqs.output.cta.v2.11.b.participantid" Siac.Cqs.Output.Cta.v2.11.b.OddLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.seconds" Siac.Cqs.Output.Cta.v2.11.b.OddLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.nanoseconds" Siac.Cqs.Output.Cta.v2.11.b.OddLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.messageid" Siac.Cqs.Output.Cta.v2.11.b.OddLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.transactionid" Siac.Cqs.Output.Cta.v2.11.b.OddLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.participantreferencenumber" Siac.Cqs.Output.Cta.v2.11.b.OddLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.securitysymbol" Siac.Cqs.Output.Cta.v2.11.b.OddLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.boloindicator" Siac.Cqs.Output.Cta.v2.11.b.OddLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.clearprioroddlotquotes" Siac.Cqs.Output.Cta.v2.11.b.OddLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.countofoddlotbidappendages" Siac.Cqs.Output.Cta.v2.11.b.OddLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.countofoddlotofferappendages" Siac.Cqs.Output.Cta.v2.11.b.OddLotLongQuoteMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Siac/Cqs.Output.Cta.v2.11.b/OddLotShortQuoteMessage.pcap" \
  -X "lua_script:Siac/Cqs/Output/Siac_Cqs_Output_Cta_v2_11_b_Dissector.lua" \
  -T json \
  > Siac.Cqs.Output.Cta.v2.11.b.OddLotShortQuoteMessage.json 2> Siac.Cqs.Output.Cta.v2.11.b.OddLotShortQuoteMessage.json.stderr \
  || { echo "--- tshark FAILED (OddLotShortQuoteMessage) ---"; cat Siac.Cqs.Output.Cta.v2.11.b.OddLotShortQuoteMessage.json.stderr; exit 1; }

grep "siac.cqs.output.cta.v2.11.b.participantid" Siac.Cqs.Output.Cta.v2.11.b.OddLotShortQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.seconds" Siac.Cqs.Output.Cta.v2.11.b.OddLotShortQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.nanoseconds" Siac.Cqs.Output.Cta.v2.11.b.OddLotShortQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.messageid" Siac.Cqs.Output.Cta.v2.11.b.OddLotShortQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.transactionid" Siac.Cqs.Output.Cta.v2.11.b.OddLotShortQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.participantreferencenumber" Siac.Cqs.Output.Cta.v2.11.b.OddLotShortQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.securitysymbol5" Siac.Cqs.Output.Cta.v2.11.b.OddLotShortQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.boloindicator" Siac.Cqs.Output.Cta.v2.11.b.OddLotShortQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.clearprioroddlotquotes" Siac.Cqs.Output.Cta.v2.11.b.OddLotShortQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.countofoddlotbidappendages" Siac.Cqs.Output.Cta.v2.11.b.OddLotShortQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.countofoddlotofferappendages" Siac.Cqs.Output.Cta.v2.11.b.OddLotShortQuoteMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Siac/Cqs.Output.Cta.v2.11.b/RoundLotLongQuoteMessage.pcap" \
  -X "lua_script:Siac/Cqs/Output/Siac_Cqs_Output_Cta_v2_11_b_Dissector.lua" \
  -T json \
  > Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json 2> Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json.stderr \
  || { echo "--- tshark FAILED (RoundLotLongQuoteMessage) ---"; cat Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json.stderr; exit 1; }

grep "siac.cqs.output.cta.v2.11.b.participantid" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.seconds" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.nanoseconds" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.messageid" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.transactionid" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.participantreferencenumber" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.securitysymbol" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.quotecondition" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.securitystatusindicator" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.roundlotbidpricelowerlimitpriceband" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.roundlotbidsizelong" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.roundlotofferpriceupperlimitpriceband" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.roundlotoffersizelong" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.retailinterestindicator" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.settlementcondition" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.marketcondition" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.finramarketmakerid" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.finrabboindicator" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.seconds" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.nanoseconds" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.shortsalerestrictionindicator" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.primarylistingmarketparticipantid" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.sipgeneratedmessageidentifier" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.limituplimitdownluldindicator" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.nationalbboluldindicator" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.nationalbboindicator" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.boloindicator" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.clearprioroddlotquotes" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.countofoddlotbidappendages" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
grep "siac.cqs.output.cta.v2.11.b.countofoddlotofferappendages" Siac.Cqs.Output.Cta.v2.11.b.RoundLotLongQuoteMessage.json
