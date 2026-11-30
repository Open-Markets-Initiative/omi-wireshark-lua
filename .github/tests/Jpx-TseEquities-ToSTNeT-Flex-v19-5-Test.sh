set -o errexit
set -o pipefail

chown -R tester:tester .

runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.ToSTNeT.Flex.v19.5/ControlMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/ToSTNeT/Jpx_TseEquities_ToSTNeT_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.ToSTNeT.Flex.v19.5.ControlMessage.json 2> Jpx.TseEquities.ToSTNeT.Flex.v19.5.ControlMessage.json.stderr \
  || { echo "--- tshark FAILED (ControlMessage) ---"; cat Jpx.TseEquities.ToSTNeT.Flex.v19.5.ControlMessage.json.stderr; exit 1; }

grep "jpx.tseequities.tostnet.flex.v19.5.reserved2" Jpx.TseEquities.ToSTNeT.Flex.v19.5.ControlMessage.json
grep "jpx.tseequities.tostnet.flex.v19.5.testmodeflag" Jpx.TseEquities.ToSTNeT.Flex.v19.5.ControlMessage.json
grep "jpx.tseequities.tostnet.flex.v19.5.startendflag" Jpx.TseEquities.ToSTNeT.Flex.v19.5.ControlMessage.json
grep "jpx.tseequities.tostnet.flex.v19.5.time" Jpx.TseEquities.ToSTNeT.Flex.v19.5.ControlMessage.json
runuser -u tester -- tshark \
  -r "omi-data-packets/Jpx/TseEquities.ToSTNeT.Flex.v19.5/ToSTNeTByIssueInformationMessage.pcap" \
  -X "lua_script:Jpx/TseEquities/ToSTNeT/Jpx_TseEquities_ToSTNeT_Flex_v19_5_Dissector.lua" \
  -T json \
  > Jpx.TseEquities.ToSTNeT.Flex.v19.5.TostnetByissueInformationMessage.json 2> Jpx.TseEquities.ToSTNeT.Flex.v19.5.TostnetByissueInformationMessage.json.stderr \
  || { echo "--- tshark FAILED (ToSTNeTByIssueInformationMessage) ---"; cat Jpx.TseEquities.ToSTNeT.Flex.v19.5.TostnetByissueInformationMessage.json.stderr; exit 1; }

grep "jpx.tseequities.tostnet.flex.v19.5.reserved2" Jpx.TseEquities.ToSTNeT.Flex.v19.5.TostnetByissueInformationMessage.json
grep "jpx.tseequities.tostnet.flex.v19.5.marketidentificationflag" Jpx.TseEquities.ToSTNeT.Flex.v19.5.TostnetByissueInformationMessage.json
grep "jpx.tseequities.tostnet.flex.v19.5.stateflag" Jpx.TseEquities.ToSTNeT.Flex.v19.5.TostnetByissueInformationMessage.json
grep "jpx.tseequities.tostnet.flex.v19.5.time" Jpx.TseEquities.ToSTNeT.Flex.v19.5.TostnetByissueInformationMessage.json
grep "jpx.tseequities.tostnet.flex.v19.5.transactionidentificationflag" Jpx.TseEquities.ToSTNeT.Flex.v19.5.TostnetByissueInformationMessage.json
grep "jpx.tseequities.tostnet.flex.v19.5.pricecode" Jpx.TseEquities.ToSTNeT.Flex.v19.5.TostnetByissueInformationMessage.json
grep "jpx.tseequities.tostnet.flex.v19.5.lotsizeunitflag" Jpx.TseEquities.ToSTNeT.Flex.v19.5.TostnetByissueInformationMessage.json
grep "jpx.tseequities.tostnet.flex.v19.5.pricevalue" Jpx.TseEquities.ToSTNeT.Flex.v19.5.TostnetByissueInformationMessage.json
grep "jpx.tseequities.tostnet.flex.v19.5.sign" Jpx.TseEquities.ToSTNeT.Flex.v19.5.TostnetByissueInformationMessage.json
grep "jpx.tseequities.tostnet.flex.v19.5.precisetime" Jpx.TseEquities.ToSTNeT.Flex.v19.5.TostnetByissueInformationMessage.json
grep "jpx.tseequities.tostnet.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.ToSTNeT.Flex.v19.5.TostnetByissueInformationMessage.json
grep "jpx.tseequities.tostnet.flex.v19.5.tradingvolumevalue" Jpx.TseEquities.ToSTNeT.Flex.v19.5.TostnetByissueInformationMessage.json
grep "jpx.tseequities.tostnet.flex.v19.5.tradingvolumeturnoverunitflag" Jpx.TseEquities.ToSTNeT.Flex.v19.5.TostnetByissueInformationMessage.json
grep "jpx.tseequities.tostnet.flex.v19.5.turnovervalue" Jpx.TseEquities.ToSTNeT.Flex.v19.5.TostnetByissueInformationMessage.json
