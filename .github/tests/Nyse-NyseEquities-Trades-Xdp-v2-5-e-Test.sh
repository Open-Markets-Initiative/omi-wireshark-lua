set -o errexit
set -o pipefail

chown -R tester:tester .

runuser -u tester -- tshark \
  -r "omi-data-packets/Nyse/NyseEquities.Trades.Xdp.v2.5.e/SecurityStatusMessage.pcap" \
  -X "lua_script:Nyse/NyseEquities/Trades/Nyse_NyseEquities_Trades_Xdp_v2_5_e_Dissector.lua" \
  -T json \
  > Nyse.NyseEquities.Trades.Xdp.v2.5.e.SecurityStatusMessage.json 2> Nyse.NyseEquities.Trades.Xdp.v2.5.e.SecurityStatusMessage.json.stderr \
  || { echo "--- tshark FAILED (SecurityStatusMessage) ---"; cat Nyse.NyseEquities.Trades.Xdp.v2.5.e.SecurityStatusMessage.json.stderr; exit 1; }

grep "nyse.nyseequities.trades.xdp.v2.5.e.sourcetime" Nyse.NyseEquities.Trades.Xdp.v2.5.e.SecurityStatusMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.sourcetimens" Nyse.NyseEquities.Trades.Xdp.v2.5.e.SecurityStatusMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.symbolindex" Nyse.NyseEquities.Trades.Xdp.v2.5.e.SecurityStatusMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.symbolseqnum" Nyse.NyseEquities.Trades.Xdp.v2.5.e.SecurityStatusMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.securitystatus" Nyse.NyseEquities.Trades.Xdp.v2.5.e.SecurityStatusMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.haltcondition" Nyse.NyseEquities.Trades.Xdp.v2.5.e.SecurityStatusMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.marketid" Nyse.NyseEquities.Trades.Xdp.v2.5.e.SecurityStatusMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.price1" Nyse.NyseEquities.Trades.Xdp.v2.5.e.SecurityStatusMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.price2" Nyse.NyseEquities.Trades.Xdp.v2.5.e.SecurityStatusMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.ssrtriggeringexchangeid" Nyse.NyseEquities.Trades.Xdp.v2.5.e.SecurityStatusMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.ssrtriggeringvolume" Nyse.NyseEquities.Trades.Xdp.v2.5.e.SecurityStatusMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.time" Nyse.NyseEquities.Trades.Xdp.v2.5.e.SecurityStatusMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.ssrstate" Nyse.NyseEquities.Trades.Xdp.v2.5.e.SecurityStatusMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.marketstate" Nyse.NyseEquities.Trades.Xdp.v2.5.e.SecurityStatusMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.sessionstate" Nyse.NyseEquities.Trades.Xdp.v2.5.e.SecurityStatusMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Nyse/NyseEquities.Trades.Xdp.v2.5.e/TradeMessage.pcap" \
  -X "lua_script:Nyse/NyseEquities/Trades/Nyse_NyseEquities_Trades_Xdp_v2_5_e_Dissector.lua" \
  -T json \
  > Nyse.NyseEquities.Trades.Xdp.v2.5.e.TradeMessage.json 2> Nyse.NyseEquities.Trades.Xdp.v2.5.e.TradeMessage.json.stderr \
  || { echo "--- tshark FAILED (TradeMessage) ---"; cat Nyse.NyseEquities.Trades.Xdp.v2.5.e.TradeMessage.json.stderr; exit 1; }

grep "nyse.nyseequities.trades.xdp.v2.5.e.sourcetime" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TradeMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.sourcetimens" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TradeMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.symbolindex" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TradeMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.symbolseqnum" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TradeMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.tradeid" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TradeMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.price" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TradeMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.volume" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TradeMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.tradecond1" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TradeMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.tradecond2" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TradeMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.tradecond3" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TradeMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.tradecond4" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TradeMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Nyse/NyseEquities.Trades.Xdp.v2.5.e/TrfTradeMessage.pcap" \
  -X "lua_script:Nyse/NyseEquities/Trades/Nyse_NyseEquities_Trades_Xdp_v2_5_e_Dissector.lua" \
  -T json \
  > Nyse.NyseEquities.Trades.Xdp.v2.5.e.TrfTradeMessage.json 2> Nyse.NyseEquities.Trades.Xdp.v2.5.e.TrfTradeMessage.json.stderr \
  || { echo "--- tshark FAILED (TrfTradeMessage) ---"; cat Nyse.NyseEquities.Trades.Xdp.v2.5.e.TrfTradeMessage.json.stderr; exit 1; }

grep "nyse.nyseequities.trades.xdp.v2.5.e.sourcetime" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TrfTradeMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.sourcetimens" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TrfTradeMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.symbolindex" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TrfTradeMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.symbolseqnum" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TrfTradeMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.tradeid" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TrfTradeMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.price" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TrfTradeMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.volume" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TrfTradeMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.tradecond1" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TrfTradeMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.tradecond2" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TrfTradeMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.tradecond3" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TrfTradeMessage.json
grep "nyse.nyseequities.trades.xdp.v2.5.e.tradecond4" Nyse.NyseEquities.Trades.Xdp.v2.5.e.TrfTradeMessage.json
