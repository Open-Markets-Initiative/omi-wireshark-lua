set -o errexit
set -o pipefail

chown -R tester:tester .

runuser -u tester -- tshark \
  -r "omi-data-packets/Siac/Opra.Output.Obi.v6.1/ControlMessage.pcap" \
  -X "lua_script:Siac/Opra/Output/Siac_Opra_Output_Obi_v6_1_Dissector.lua" \
  -T json \
  > Siac.Opra.Output.Obi.v6.1.ControlMessage.json 2> Siac.Opra.Output.Obi.v6.1.ControlMessage.json.stderr \
  || { echo "--- tshark FAILED (ControlMessage) ---"; cat Siac.Opra.Output.Obi.v6.1.ControlMessage.json.stderr; exit 1; }

grep "siac.opra.output.obi.v6.1.messageindicator" Siac.Opra.Output.Obi.v6.1.ControlMessage.json
grep "siac.opra.output.obi.v6.1.transactionid" Siac.Opra.Output.Obi.v6.1.ControlMessage.json
grep "siac.opra.output.obi.v6.1.participantreferencenumber" Siac.Opra.Output.Obi.v6.1.ControlMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Siac/Opra.Output.Obi.v6.1/EquityAndIndexLastSaleMessage.pcap" \
  -X "lua_script:Siac/Opra/Output/Siac_Opra_Output_Obi_v6_1_Dissector.lua" \
  -T json \
  > Siac.Opra.Output.Obi.v6.1.EquityAndIndexLastSaleMessage.json 2> Siac.Opra.Output.Obi.v6.1.EquityAndIndexLastSaleMessage.json.stderr \
  || { echo "--- tshark FAILED (EquityAndIndexLastSaleMessage) ---"; cat Siac.Opra.Output.Obi.v6.1.EquityAndIndexLastSaleMessage.json.stderr; exit 1; }

grep "siac.opra.output.obi.v6.1.messageindicator" Siac.Opra.Output.Obi.v6.1.EquityAndIndexLastSaleMessage.json
grep "siac.opra.output.obi.v6.1.transactionid" Siac.Opra.Output.Obi.v6.1.EquityAndIndexLastSaleMessage.json
grep "siac.opra.output.obi.v6.1.participantreferencenumber" Siac.Opra.Output.Obi.v6.1.EquityAndIndexLastSaleMessage.json
grep "siac.opra.output.obi.v6.1.securitysymbol" Siac.Opra.Output.Obi.v6.1.EquityAndIndexLastSaleMessage.json
grep "siac.opra.output.obi.v6.1.expirationmonth" Siac.Opra.Output.Obi.v6.1.EquityAndIndexLastSaleMessage.json
grep "siac.opra.output.obi.v6.1.expirationday" Siac.Opra.Output.Obi.v6.1.EquityAndIndexLastSaleMessage.json
grep "siac.opra.output.obi.v6.1.expirationyear" Siac.Opra.Output.Obi.v6.1.EquityAndIndexLastSaleMessage.json
grep "siac.opra.output.obi.v6.1.strikepricedenominatorcode" Siac.Opra.Output.Obi.v6.1.EquityAndIndexLastSaleMessage.json
grep "siac.opra.output.obi.v6.1.strikeprice" Siac.Opra.Output.Obi.v6.1.EquityAndIndexLastSaleMessage.json
grep "siac.opra.output.obi.v6.1.volume" Siac.Opra.Output.Obi.v6.1.EquityAndIndexLastSaleMessage.json
grep "siac.opra.output.obi.v6.1.premiumpricedenominatorcode" Siac.Opra.Output.Obi.v6.1.EquityAndIndexLastSaleMessage.json
grep "siac.opra.output.obi.v6.1.premiumprice" Siac.Opra.Output.Obi.v6.1.EquityAndIndexLastSaleMessage.json
grep "siac.opra.output.obi.v6.1.tradeidentifier" Siac.Opra.Output.Obi.v6.1.EquityAndIndexLastSaleMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Siac/Opra.Output.Obi.v6.1/ShortEquityAndIndexQuoteMessage.pcap" \
  -X "lua_script:Siac/Opra/Output/Siac_Opra_Output_Obi_v6_1_Dissector.lua" \
  -T json \
  > Siac.Opra.Output.Obi.v6.1.ShortEquityAndIndexQuoteMessage.json 2> Siac.Opra.Output.Obi.v6.1.ShortEquityAndIndexQuoteMessage.json.stderr \
  || { echo "--- tshark FAILED (ShortEquityAndIndexQuoteMessage) ---"; cat Siac.Opra.Output.Obi.v6.1.ShortEquityAndIndexQuoteMessage.json.stderr; exit 1; }

grep "siac.opra.output.obi.v6.1.bboindicator" Siac.Opra.Output.Obi.v6.1.ShortEquityAndIndexQuoteMessage.json
grep "siac.opra.output.obi.v6.1.transactionid" Siac.Opra.Output.Obi.v6.1.ShortEquityAndIndexQuoteMessage.json
grep "siac.opra.output.obi.v6.1.participantreferencenumber" Siac.Opra.Output.Obi.v6.1.ShortEquityAndIndexQuoteMessage.json
grep "siac.opra.output.obi.v6.1.securitysymbolshort" Siac.Opra.Output.Obi.v6.1.ShortEquityAndIndexQuoteMessage.json
grep "siac.opra.output.obi.v6.1.expirationmonth" Siac.Opra.Output.Obi.v6.1.ShortEquityAndIndexQuoteMessage.json
grep "siac.opra.output.obi.v6.1.expirationday" Siac.Opra.Output.Obi.v6.1.ShortEquityAndIndexQuoteMessage.json
grep "siac.opra.output.obi.v6.1.expirationyear" Siac.Opra.Output.Obi.v6.1.ShortEquityAndIndexQuoteMessage.json
grep "siac.opra.output.obi.v6.1.strikepriceshort" Siac.Opra.Output.Obi.v6.1.ShortEquityAndIndexQuoteMessage.json
grep "siac.opra.output.obi.v6.1.bidpriceshort" Siac.Opra.Output.Obi.v6.1.ShortEquityAndIndexQuoteMessage.json
grep "siac.opra.output.obi.v6.1.bidsizeshort" Siac.Opra.Output.Obi.v6.1.ShortEquityAndIndexQuoteMessage.json
grep "siac.opra.output.obi.v6.1.offerpriceshort" Siac.Opra.Output.Obi.v6.1.ShortEquityAndIndexQuoteMessage.json
grep "siac.opra.output.obi.v6.1.offersizeshort" Siac.Opra.Output.Obi.v6.1.ShortEquityAndIndexQuoteMessage.json
