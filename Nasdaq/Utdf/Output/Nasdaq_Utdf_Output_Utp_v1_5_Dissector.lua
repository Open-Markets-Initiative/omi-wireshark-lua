-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq Utdf Output Utp 1.5 Protocol
local omi_nasdaq_utdf_output_utp_v1_5 = Proto("Omi.Nasdaq.Utdf.Output.Utp.v1.5", "Nasdaq Utdf Output Utp 1.5")

-- Protocol table
local nasdaq_utdf_output_utp_v1_5 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq Utdf Output Utp 1.5 Fields
omi_nasdaq_utdf_output_utp_v1_5.fields.action_timestamp_utc = ProtoField.new("Action Timestamp", "nasdaq.utdf.output.utp.v1.5.actiontimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Timestamp of when the action occurred.")
omi_nasdaq_utdf_output_utp_v1_5.fields.action_timestamp = ProtoField.new("Action Timestamp", "nasdaq.utdf.output.utp.v1.5.actiontimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Timestamp of when the action occurred.")
omi_nasdaq_utdf_output_utp_v1_5.fields.administrative_message = ProtoField.new("Administrative Message", "nasdaq.utdf.output.utp.v1.5.administrativemessage", ftypes.STRING, nil, nil, nil, "Administrative Messages")
omi_nasdaq_utdf_output_utp_v1_5.fields.administrative_message_type = ProtoField.new("Administrative Message Type", "nasdaq.utdf.output.utp.v1.5.administrativemessagetype", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.as_of_action = ProtoField.new("As Of Action", "nasdaq.utdf.output.utp.v1.5.asofaction", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.authenticity = ProtoField.new("Authenticity", "nasdaq.utdf.output.utp.v1.5.authenticity", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.collar_down_price = ProtoField.new("Collar Down Price", "nasdaq.utdf.output.utp.v1.5.collardownprice", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.collar_extension_indicator = ProtoField.new("Collar Extension Indicator", "nasdaq.utdf.output.utp.v1.5.collarextensionindicator", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.collar_reference_price = ProtoField.new("Collar Reference Price", "nasdaq.utdf.output.utp.v1.5.collarreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Reference price used to set collar")
omi_nasdaq_utdf_output_utp_v1_5.fields.collar_up_price = ProtoField.new("Collar Up Price", "nasdaq.utdf.output.utp.v1.5.collarupprice", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.consolidated_high_price = ProtoField.new("Consolidated High Price", "nasdaq.utdf.output.utp.v1.5.consolidatedhighprice", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.consolidated_last_price = ProtoField.new("Consolidated Last Price", "nasdaq.utdf.output.utp.v1.5.consolidatedlastprice", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.consolidated_low_price = ProtoField.new("Consolidated Low Price", "nasdaq.utdf.output.utp.v1.5.consolidatedlowprice", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.consolidated_price_change_indicator = ProtoField.new("Consolidated Price Change Indicator", "nasdaq.utdf.output.utp.v1.5.consolidatedpricechangeindicator", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.consolidated_volume = ProtoField.new("Consolidated Volume", "nasdaq.utdf.output.utp.v1.5.consolidatedvolume", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.control_message = ProtoField.new("Control Message", "nasdaq.utdf.output.utp.v1.5.controlmessage", ftypes.STRING, nil, nil, nil, "Control Messages")
omi_nasdaq_utdf_output_utp_v1_5.fields.control_message_type = ProtoField.new("Control Message Type", "nasdaq.utdf.output.utp.v1.5.controlmessagetype", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.corrected_sale_condition = ProtoField.new("Corrected Sale Condition", "nasdaq.utdf.output.utp.v1.5.correctedsalecondition", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.corrected_sellers_sale_days = ProtoField.new("Corrected Sellers Sale Days", "nasdaq.utdf.output.utp.v1.5.correctedsellerssaledays", ftypes.UINT16, nil, nil, nil, "Corrected Seller’s Sale Days")
omi_nasdaq_utdf_output_utp_v1_5.fields.corrected_trade_id = ProtoField.new("Corrected Trade Id", "nasdaq.utdf.output.utp.v1.5.correctedtradeid", ftypes.UINT64)
omi_nasdaq_utdf_output_utp_v1_5.fields.corrected_trade_price = ProtoField.new("Corrected Trade Price", "nasdaq.utdf.output.utp.v1.5.correctedtradeprice", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.corrected_trade_through_exempt_flag = ProtoField.new("Corrected Trade Through Exempt Flag", "nasdaq.utdf.output.utp.v1.5.correctedtradethroughexemptflag", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.corrected_volume = ProtoField.new("Corrected Volume", "nasdaq.utdf.output.utp.v1.5.correctedvolume", ftypes.UINT32)
omi_nasdaq_utdf_output_utp_v1_5.fields.current_market_center_volume = ProtoField.new("Current Market Center Volume", "nasdaq.utdf.output.utp.v1.5.currentmarketcentervolume", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.daily_consolidated_closing_price = ProtoField.new("Daily Consolidated Closing Price", "nasdaq.utdf.output.utp.v1.5.dailyconsolidatedclosingprice", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.daily_consolidated_high_price = ProtoField.new("Daily Consolidated High Price", "nasdaq.utdf.output.utp.v1.5.dailyconsolidatedhighprice", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.daily_consolidated_low_price = ProtoField.new("Daily Consolidated Low Price", "nasdaq.utdf.output.utp.v1.5.dailyconsolidatedlowprice", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.financial_status_indicator = ProtoField.new("Financial Status Indicator", "nasdaq.utdf.output.utp.v1.5.financialstatusindicator", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.finra_timestamp_utc = ProtoField.new("Finra Timestamp", "nasdaq.utdf.output.utp.v1.5.finratimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_nasdaq_utdf_output_utp_v1_5.fields.finra_timestamp = ProtoField.new("Finra Timestamp", "nasdaq.utdf.output.utp.v1.5.finratimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_nasdaq_utdf_output_utp_v1_5.fields.issue_name = ProtoField.new("Issue Name", "nasdaq.utdf.output.utp.v1.5.issuename", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.issue_subtype = ProtoField.new("Issue Subtype", "nasdaq.utdf.output.utp.v1.5.issuesubtype", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.issue_type = ProtoField.new("Issue Type", "nasdaq.utdf.output.utp.v1.5.issuetype", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.level_1 = ProtoField.new("Level 1", "nasdaq.utdf.output.utp.v1.5.level1", ftypes.STRING, nil, nil, nil, "Settlement Type")
omi_nasdaq_utdf_output_utp_v1_5.fields.level_2 = ProtoField.new("Level 2", "nasdaq.utdf.output.utp.v1.5.level2", ftypes.STRING, nil, nil, nil, "Reason for TT Exemption")
omi_nasdaq_utdf_output_utp_v1_5.fields.level_3 = ProtoField.new("Level 3", "nasdaq.utdf.output.utp.v1.5.level3", ftypes.STRING, nil, nil, nil, "Extended Hours or Sold")
omi_nasdaq_utdf_output_utp_v1_5.fields.level_4 = ProtoField.new("Level 4", "nasdaq.utdf.output.utp.v1.5.level4", ftypes.STRING, nil, nil, nil, "SRO Trade Detail")
omi_nasdaq_utdf_output_utp_v1_5.fields.limit_down_price = ProtoField.new("Limit Down Price", "nasdaq.utdf.output.utp.v1.5.limitdownprice", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.limit_up_price = ProtoField.new("Limit Up Price", "nasdaq.utdf.output.utp.v1.5.limitupprice", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.luld_price_band_indicator = ProtoField.new("Luld Price Band Indicator", "nasdaq.utdf.output.utp.v1.5.luldpricebandindicator", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.luld_timestamp_utc = ProtoField.new("Luld Timestamp", "nasdaq.utdf.output.utp.v1.5.luldtimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "LULD Price Band Effective Time")
omi_nasdaq_utdf_output_utp_v1_5.fields.luld_timestamp = ProtoField.new("Luld Timestamp", "nasdaq.utdf.output.utp.v1.5.luldtimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "LULD Price Band Effective Time")
omi_nasdaq_utdf_output_utp_v1_5.fields.market_center_close_indicator = ProtoField.new("Market Center Close Indicator", "nasdaq.utdf.output.utp.v1.5.marketcentercloseindicator", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.market_center_closing_price = ProtoField.new("Market Center Closing Price", "nasdaq.utdf.output.utp.v1.5.marketcenterclosingprice", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.market_center_closing_price_and_volume_summary = ProtoField.new("Market Center Closing Price And Volume Summary", "nasdaq.utdf.output.utp.v1.5.marketcenterclosingpriceandvolumesummary", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.market_center_identifier = ProtoField.new("Market Center Identifier", "nasdaq.utdf.output.utp.v1.5.marketcenteridentifier", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.market_center_originator_id = ProtoField.new("Market Center Originator Id", "nasdaq.utdf.output.utp.v1.5.marketcenteroriginatorid", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.market_center_volume = ProtoField.new("Market Center Volume", "nasdaq.utdf.output.utp.v1.5.marketcentervolume", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.market_center_volume_attachment = ProtoField.new("Market Center Volume Attachment", "nasdaq.utdf.output.utp.v1.5.marketcentervolumeattachment", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.market_participant_high_price = ProtoField.new("Market Participant High Price", "nasdaq.utdf.output.utp.v1.5.marketparticipanthighprice", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.market_participant_last_price = ProtoField.new("Market Participant Last Price", "nasdaq.utdf.output.utp.v1.5.marketparticipantlastprice", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.market_participant_low_price = ProtoField.new("Market Participant Low Price", "nasdaq.utdf.output.utp.v1.5.marketparticipantlowprice", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.market_participant_volume = ProtoField.new("Market Participant Volume", "nasdaq.utdf.output.utp.v1.5.marketparticipantvolume", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.market_tier = ProtoField.new("Market Tier", "nasdaq.utdf.output.utp.v1.5.markettier", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.message_category = ProtoField.new("Message Category", "nasdaq.utdf.output.utp.v1.5.messagecategory", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_utdf_output_utp_v1_5.fields.message_count = ProtoField.new("Message Count", "nasdaq.utdf.output.utp.v1.5.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_utdf_output_utp_v1_5.fields.message_info = ProtoField.new("Message Info", "nasdaq.utdf.output.utp.v1.5.messageinfo", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.message_length = ProtoField.new("Message Length", "nasdaq.utdf.output.utp.v1.5.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_utdf_output_utp_v1_5.fields.mwcb_level_1 = ProtoField.new("Mwcb Level 1", "nasdaq.utdf.output.utp.v1.5.mwcblevel1", ftypes.UINT64)
omi_nasdaq_utdf_output_utp_v1_5.fields.mwcb_level_2 = ProtoField.new("Mwcb Level 2", "nasdaq.utdf.output.utp.v1.5.mwcblevel2", ftypes.UINT64)
omi_nasdaq_utdf_output_utp_v1_5.fields.mwcb_level_3 = ProtoField.new("Mwcb Level 3", "nasdaq.utdf.output.utp.v1.5.mwcblevel3", ftypes.UINT64)
omi_nasdaq_utdf_output_utp_v1_5.fields.mwcb_status_level_indicator = ProtoField.new("Mwcb Status Level Indicator", "nasdaq.utdf.output.utp.v1.5.mwcbstatuslevelindicator", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.number_of_market_center_summaries = ProtoField.new("Number Of Market Center Summaries", "nasdaq.utdf.output.utp.v1.5.numberofmarketcentersummaries", ftypes.UINT16)
omi_nasdaq_utdf_output_utp_v1_5.fields.number_of_market_center_volumes = ProtoField.new("Number Of Market Center Volumes", "nasdaq.utdf.output.utp.v1.5.numberofmarketcentervolumes", ftypes.UINT16)
omi_nasdaq_utdf_output_utp_v1_5.fields.old_symbol = ProtoField.new("Old Symbol", "nasdaq.utdf.output.utp.v1.5.oldsymbol", ftypes.STRING, nil, nil, nil, "Old Security Identifier")
omi_nasdaq_utdf_output_utp_v1_5.fields.original_sale_condition = ProtoField.new("Original Sale Condition", "nasdaq.utdf.output.utp.v1.5.originalsalecondition", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.original_sellers_sale_days = ProtoField.new("Original Sellers Sale Days", "nasdaq.utdf.output.utp.v1.5.originalsellerssaledays", ftypes.UINT16, nil, nil, nil, "Original Seller’s Sale Days")
omi_nasdaq_utdf_output_utp_v1_5.fields.original_trade_id = ProtoField.new("Original Trade Id", "nasdaq.utdf.output.utp.v1.5.originaltradeid", ftypes.UINT64)
omi_nasdaq_utdf_output_utp_v1_5.fields.original_trade_price = ProtoField.new("Original Trade Price", "nasdaq.utdf.output.utp.v1.5.originaltradeprice", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.original_trade_through_exempt_flag = ProtoField.new("Original Trade Through Exempt Flag", "nasdaq.utdf.output.utp.v1.5.originaltradethroughexemptflag", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.original_volume = ProtoField.new("Original Volume", "nasdaq.utdf.output.utp.v1.5.originalvolume", ftypes.UINT32)
omi_nasdaq_utdf_output_utp_v1_5.fields.participant_price_change_indicator = ProtoField.new("Participant Price Change Indicator", "nasdaq.utdf.output.utp.v1.5.participantpricechangeindicator", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.participant_timestamp_utc = ProtoField.new("Participant Timestamp", "nasdaq.utdf.output.utp.v1.5.participanttimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_nasdaq_utdf_output_utp_v1_5.fields.participant_timestamp = ProtoField.new("Participant Timestamp", "nasdaq.utdf.output.utp.v1.5.participanttimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_nasdaq_utdf_output_utp_v1_5.fields.participant_token = ProtoField.new("Participant Token", "nasdaq.utdf.output.utp.v1.5.participanttoken", ftypes.UINT64)
omi_nasdaq_utdf_output_utp_v1_5.fields.reg_sho_action = ProtoField.new("Reg Sho Action", "nasdaq.utdf.output.utp.v1.5.regshoaction", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.round_lot_size = ProtoField.new("Round Lot Size", "nasdaq.utdf.output.utp.v1.5.roundlotsize", ftypes.UINT16)
omi_nasdaq_utdf_output_utp_v1_5.fields.sale_condition = ProtoField.new("Sale Condition", "nasdaq.utdf.output.utp.v1.5.salecondition", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.sellers_sale_days = ProtoField.new("Sellers Sale Days", "nasdaq.utdf.output.utp.v1.5.sellerssaledays", ftypes.UINT16, nil, nil, nil, "Seller’s Sale Days")
omi_nasdaq_utdf_output_utp_v1_5.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.utdf.output.utp.v1.5.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_nasdaq_utdf_output_utp_v1_5.fields.session = ProtoField.new("Session", "nasdaq.utdf.output.utp.v1.5.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session the payload relates to")
omi_nasdaq_utdf_output_utp_v1_5.fields.short_sale_threshold_indicator = ProtoField.new("Short Sale Threshold Indicator", "nasdaq.utdf.output.utp.v1.5.shortsalethresholdindicator", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.sip_timestamp_utc = ProtoField.new("Sip Timestamp", "nasdaq.utdf.output.utp.v1.5.siptimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_nasdaq_utdf_output_utp_v1_5.fields.sip_timestamp = ProtoField.new("Sip Timestamp", "nasdaq.utdf.output.utp.v1.5.siptimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_nasdaq_utdf_output_utp_v1_5.fields.sub_market_center_id = ProtoField.new("Sub Market Center Id", "nasdaq.utdf.output.utp.v1.5.submarketcenterid", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.symbol_long = ProtoField.new("Symbol Long", "nasdaq.utdf.output.utp.v1.5.symbollong", ftypes.STRING, nil, nil, nil, "Security Identifier")
omi_nasdaq_utdf_output_utp_v1_5.fields.symbol_short = ProtoField.new("Symbol Short", "nasdaq.utdf.output.utp.v1.5.symbolshort", ftypes.STRING, nil, nil, nil, "Security Identifier")
omi_nasdaq_utdf_output_utp_v1_5.fields.text = ProtoField.new("Text", "nasdaq.utdf.output.utp.v1.5.text", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.text_length = ProtoField.new("Text Length", "nasdaq.utdf.output.utp.v1.5.textlength", ftypes.UINT16)
omi_nasdaq_utdf_output_utp_v1_5.fields.timestamp_of_trade_utc = ProtoField.new("Timestamp Of Trade", "nasdaq.utdf.output.utp.v1.5.timestampoftrade.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_nasdaq_utdf_output_utp_v1_5.fields.timestamp_of_trade = ProtoField.new("Timestamp Of Trade", "nasdaq.utdf.output.utp.v1.5.timestampoftrade", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_nasdaq_utdf_output_utp_v1_5.fields.total_consolidated_volume = ProtoField.new("Total Consolidated Volume", "nasdaq.utdf.output.utp.v1.5.totalconsolidatedvolume", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.trade_cancellation_type = ProtoField.new("Trade Cancellation Type", "nasdaq.utdf.output.utp.v1.5.tradecancellationtype", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.trade_id = ProtoField.new("Trade Id", "nasdaq.utdf.output.utp.v1.5.tradeid", ftypes.UINT64)
omi_nasdaq_utdf_output_utp_v1_5.fields.trade_message = ProtoField.new("Trade Message", "nasdaq.utdf.output.utp.v1.5.trademessage", ftypes.STRING, nil, nil, nil, "Trade Messages")
omi_nasdaq_utdf_output_utp_v1_5.fields.trade_message_type = ProtoField.new("Trade Message Type", "nasdaq.utdf.output.utp.v1.5.trademessagetype", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.trade_price = ProtoField.new("Trade Price", "nasdaq.utdf.output.utp.v1.5.tradeprice", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.trade_price_short = ProtoField.new("Trade Price Short", "nasdaq.utdf.output.utp.v1.5.tradepriceshort", ftypes.DOUBLE)
omi_nasdaq_utdf_output_utp_v1_5.fields.trade_through_exempt_flag = ProtoField.new("Trade Through Exempt Flag", "nasdaq.utdf.output.utp.v1.5.tradethroughexemptflag", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.trade_volume = ProtoField.new("Trade Volume", "nasdaq.utdf.output.utp.v1.5.tradevolume", ftypes.UINT32)
omi_nasdaq_utdf_output_utp_v1_5.fields.trade_volume_short = ProtoField.new("Trade Volume Short", "nasdaq.utdf.output.utp.v1.5.tradevolumeshort", ftypes.UINT16)
omi_nasdaq_utdf_output_utp_v1_5.fields.trading_action_code = ProtoField.new("Trading Action Code", "nasdaq.utdf.output.utp.v1.5.tradingactioncode", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.trading_action_indicator = ProtoField.new("Trading Action Indicator", "nasdaq.utdf.output.utp.v1.5.tradingactionindicator", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.trading_action_reason = ProtoField.new("Trading Action Reason", "nasdaq.utdf.output.utp.v1.5.tradingactionreason", ftypes.STRING, nil, nil, nil, "Reason for the Trading Action")
omi_nasdaq_utdf_output_utp_v1_5.fields.trading_action_sequence_number = ProtoField.new("Trading Action Sequence Number", "nasdaq.utdf.output.utp.v1.5.tradingactionsequencenumber", ftypes.UINT32)
omi_nasdaq_utdf_output_utp_v1_5.fields.version = ProtoField.new("Version", "nasdaq.utdf.output.utp.v1.5.version", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_utdf_output_utp_v1_5.fields.volume_message = ProtoField.new("Volume Message", "nasdaq.utdf.output.utp.v1.5.volumemessage", ftypes.STRING, nil, nil, nil, "Volume Messages")
omi_nasdaq_utdf_output_utp_v1_5.fields.volume_message_type = ProtoField.new("Volume Message Type", "nasdaq.utdf.output.utp.v1.5.volumemessagetype", ftypes.STRING)

-- Nasdaq Utdf Output Utp 1.5 Framing
omi_nasdaq_utdf_output_utp_v1_5.fields.message = ProtoField.new("Message", "nasdaq.utdf.output.utp.v1.5.message", ftypes.STRING)
omi_nasdaq_utdf_output_utp_v1_5.fields.message_header = ProtoField.new("Message Header", "nasdaq.utdf.output.utp.v1.5.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp Message Header")
omi_nasdaq_utdf_output_utp_v1_5.fields.packet = ProtoField.new("Packet", "nasdaq.utdf.output.utp.v1.5.packet", ftypes.STRING, nil, nil, nil, "Itch Udp Packet")
omi_nasdaq_utdf_output_utp_v1_5.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.utdf.output.utp.v1.5.packetheader", ftypes.STRING)

-- Nasdaq Utdf Output 1.5 Application Messages
omi_nasdaq_utdf_output_utp_v1_5.fields.auction_collar_message = ProtoField.new("Auction Collar Message", "nasdaq.utdf.output.utp.v1.5.auctioncollarmessage", ftypes.STRING, nil, nil, nil, "Primary markets using an automated reopening will calculate new Auction Collars, in compliance with rules around prices for re-opening, when applicable and publish this new Auction Collar Message")
omi_nasdaq_utdf_output_utp_v1_5.fields.closing_trade_summary_report_message = ProtoField.new("Closing Trade Summary Report Message", "nasdaq.utdf.output.utp.v1.5.closingtradesummaryreportmessage", ftypes.STRING, nil, nil, nil, "The Closing Trade Summary Report will be disseminated three times daily")
omi_nasdaq_utdf_output_utp_v1_5.fields.cross_sro_trading_action_message = ProtoField.new("Cross Sro Trading Action Message", "nasdaq.utdf.output.utp.v1.5.crosssrotradingactionmessage", ftypes.STRING, nil, nil, nil, "This fixed format message will be used to inform subscribers of trading actions – such as halts, pauses, quotation resumptions and trading resumptions")
omi_nasdaq_utdf_output_utp_v1_5.fields.end_of_consolidated_last_sale_eligibility = ProtoField.new("End Of Consolidated Last Sale Eligibility", "nasdaq.utdf.output.utp.v1.5.endofconsolidatedlastsaleeligibility", ftypes.STRING, nil, nil, nil, "The End of Consolidated Last Sale Eligibility control message signals the closing of the trade-reporting window for consolidated last sale calculation eligibility")
omi_nasdaq_utdf_output_utp_v1_5.fields.end_of_day_message = ProtoField.new("End Of Day Message", "nasdaq.utdf.output.utp.v1.5.endofdaymessage", ftypes.STRING, nil, nil, nil, "The End of Day control message signals the end of active message dissemination for the UTP SIP operational cycle")
omi_nasdaq_utdf_output_utp_v1_5.fields.end_of_trade_reporting_message = ProtoField.new("End Of Trade Reporting Message", "nasdaq.utdf.output.utp.v1.5.endoftradereportingmessage", ftypes.STRING, nil, nil, nil, "The End of Trade Reporting Control Message signals that SIP has completed its trade entry eligibility and that no further data will be accepted by the UTP SIP for the market session")
omi_nasdaq_utdf_output_utp_v1_5.fields.end_of_transmissions_message = ProtoField.new("End Of Transmissions Message", "nasdaq.utdf.output.utp.v1.5.endoftransmissionsmessage", ftypes.STRING, nil, nil, nil, "The End of Transmissions Message signals that there will be no further transmissions of data sent through the UTP SIP line")
omi_nasdaq_utdf_output_utp_v1_5.fields.general_administrative_message = ProtoField.new("General Administrative Message", "nasdaq.utdf.output.utp.v1.5.generaladministrativemessage", ftypes.STRING, nil, nil, nil, "General Administrative")
omi_nasdaq_utdf_output_utp_v1_5.fields.issue_symbol_directory_message = ProtoField.new("Issue Symbol Directory Message", "nasdaq.utdf.output.utp.v1.5.issuesymboldirectorymessage", ftypes.STRING, nil, nil, nil, "General Administrative")
omi_nasdaq_utdf_output_utp_v1_5.fields.limit_up_limit_down_price_band_message = ProtoField.new("Limit Up Limit Down Price Band Message", "nasdaq.utdf.output.utp.v1.5.limituplimitdownpricebandmessage", ftypes.STRING, nil, nil, nil, "Designed to prevent trades in individual NMS Stocks from occurring outside of specified Upper and Lower Limit Price Bands")
omi_nasdaq_utdf_output_utp_v1_5.fields.market_center_trading_action_message = ProtoField.new("Market Center Trading Action Message", "nasdaq.utdf.output.utp.v1.5.marketcentertradingactionmessage", ftypes.STRING, nil, nil, nil, "This fixed format message will inform UTP data feed subscribers of when a UTP participant invokes or releases a market center-specific trading halt for a NASDAQ-listed security.")
omi_nasdaq_utdf_output_utp_v1_5.fields.market_session_close_message = ProtoField.new("Market Session Close Message", "nasdaq.utdf.output.utp.v1.5.marketsessionclosemessage", ftypes.STRING, nil, nil, nil, "The Session Close Control Message signals the closing of market systems for the session indicated in the Message Header")
omi_nasdaq_utdf_output_utp_v1_5.fields.market_session_open_message = ProtoField.new("Market Session Open Message", "nasdaq.utdf.output.utp.v1.5.marketsessionopenmessage", ftypes.STRING, nil, nil, nil, "The Market Session Open Control Message signifies the opening of market systems for the session indicated in the Message Header")
omi_nasdaq_utdf_output_utp_v1_5.fields.market_wide_circuit_breaker_decline_level_message = ProtoField.new("Market Wide Circuit Breaker Decline Level Message", "nasdaq.utdf.output.utp.v1.5.marketwidecircuitbreakerdeclinelevelmessage", ftypes.STRING, nil, nil, nil, "A Market Wide Circuit Breaker (MWCB) Level message will inform participants and the UTP data recipients what the daily MWCB breach points are set to for the current trading day")
omi_nasdaq_utdf_output_utp_v1_5.fields.market_wide_circuit_breaker_status_message = ProtoField.new("Market Wide Circuit Breaker Status Message", "nasdaq.utdf.output.utp.v1.5.marketwidecircuitbreakerstatusmessage", ftypes.STRING, nil, nil, nil, "A Market Wide Circuit Breaker (MWCB) Status message will inform participants and the UTP data recipients when a MWCB has breached one of the established levels.")
omi_nasdaq_utdf_output_utp_v1_5.fields.prior_day_as_of_trade_message = ProtoField.new("Prior Day As Of Trade Message", "nasdaq.utdf.output.utp.v1.5.priordayasoftrademessage", ftypes.STRING, nil, nil, nil, "Used to disseminate trade prior day as of action")
omi_nasdaq_utdf_output_utp_v1_5.fields.regulation_sho_short_sale_price_test_restricted_indicator_message = ProtoField.new("Regulation Sho Short Sale Price Test Restricted Indicator Message", "nasdaq.utdf.output.utp.v1.5.regulationshoshortsalepricetestrestrictedindicatormessage", ftypes.STRING, nil, nil, nil, "Used to disseminate quotation data for NASDAQ listed securities")
omi_nasdaq_utdf_output_utp_v1_5.fields.start_of_day_message = ProtoField.new("Start Of Day Message", "nasdaq.utdf.output.utp.v1.5.startofdaymessage", ftypes.STRING, nil, nil, nil, "The Start of Day control message signifies the beginning of each operational cycle for SIP Processing")
omi_nasdaq_utdf_output_utp_v1_5.fields.total_consolidated_and_market_center_volume_message = ProtoField.new("Total Consolidated And Market Center Volume Message", "nasdaq.utdf.output.utp.v1.5.totalconsolidatedandmarketcentervolumemessage", ftypes.STRING, nil, nil, nil, "The Total Consolidated Market Center Volume message will be used to relay intraday values for the current total cumulative consolidated share volume and each active market center current cumulative volume activity as reported by all UTP participants in all NASDAQ issues")
omi_nasdaq_utdf_output_utp_v1_5.fields.trade_cancel_error_message = ProtoField.new("Trade Cancel Error Message", "nasdaq.utdf.output.utp.v1.5.tradecancelerrormessage", ftypes.STRING, nil, nil, nil, "Used to disseminate trade cancels or errors")
omi_nasdaq_utdf_output_utp_v1_5.fields.trade_correction_message = ProtoField.new("Trade Correction Message", "nasdaq.utdf.output.utp.v1.5.tradecorrectionmessage", ftypes.STRING, nil, nil, nil, "Used to disseminate trade corrections")
omi_nasdaq_utdf_output_utp_v1_5.fields.trade_report_message_long_form_message = ProtoField.new("Trade Report Message Long Form Message", "nasdaq.utdf.output.utp.v1.5.tradereportmessagelongformmessage", ftypes.STRING, nil, nil, nil, "Used to disseminate Trade Reports")
omi_nasdaq_utdf_output_utp_v1_5.fields.trade_report_message_short_form_message = ProtoField.new("Trade Report Message Short Form Message", "nasdaq.utdf.output.utp.v1.5.tradereportmessageshortformmessage", ftypes.STRING, nil, nil, nil, "Used to disseminate Trade Reports")

-- Nasdaq Utdf Output Utp 1.5 Generated Fields
omi_nasdaq_utdf_output_utp_v1_5.fields.market_center_closing_price_and_volume_summary_index = ProtoField.new("Market Center Closing Price And Volume Summary Index", "nasdaq.utdf.output.utp.v1.5.marketcenterclosingpriceandvolumesummaryindex", ftypes.UINT16)
omi_nasdaq_utdf_output_utp_v1_5.fields.market_center_volume_attachment_index = ProtoField.new("Market Center Volume Attachment Index", "nasdaq.utdf.output.utp.v1.5.marketcentervolumeattachmentindex", ftypes.UINT16)
omi_nasdaq_utdf_output_utp_v1_5.fields.message_index = ProtoField.new("Message Index", "nasdaq.utdf.output.utp.v1.5.messageindex", ftypes.UINT16)
omi_nasdaq_utdf_output_utp_v1_5.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.utdf.output.utp.v1.5.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_utdf_output_utp_v1_5.experts.undecoded = ProtoExpert.new("nasdaq.utdf.output.utp.v1.5.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_utdf_output_utp_v1_5.experts.trailing_bytes = ProtoExpert.new("nasdaq.utdf.output.utp.v1.5.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Nasdaq Utdf Output Utp 1.5 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nasdaq_utdf_output_utp_v1_5.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq Utdf Output Utp 1.5 Element Dissection Options
show.structs = true
show.application_messages = true
show.repeating_groups = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Nasdaq Utdf Output Utp 1.5 Show Options
omi_nasdaq_utdf_output_utp_v1_5.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_utdf_output_utp_v1_5.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_utdf_output_utp_v1_5.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_nasdaq_utdf_output_utp_v1_5.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_utdf_output_utp_v1_5.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_utdf_output_utp_v1_5.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_utdf_output_utp_v1_5.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_utdf_output_utp_v1_5.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_utdf_output_utp_v1_5.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_utdf_output_utp_v1_5.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_utdf_output_utp_v1_5.prefs.show_headers then
    show.headers = omi_nasdaq_utdf_output_utp_v1_5.prefs.show_headers
  end
  if show.repeating_groups ~= omi_nasdaq_utdf_output_utp_v1_5.prefs.show_repeating_groups then
    show.repeating_groups = omi_nasdaq_utdf_output_utp_v1_5.prefs.show_repeating_groups
  end
  if show.structs ~= omi_nasdaq_utdf_output_utp_v1_5.prefs.show_structs then
    show.structs = omi_nasdaq_utdf_output_utp_v1_5.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_utdf_output_utp_v1_5.prefs.show_indexes then
    show.indexes = omi_nasdaq_utdf_output_utp_v1_5.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_utdf_output_utp_v1_5.prefs.show_sequences then
    show.sequences = omi_nasdaq_utdf_output_utp_v1_5.prefs.show_sequences
  end
  if nasdaq_utdf_output_utp_v1_5.timestamp_format ~= omi_nasdaq_utdf_output_utp_v1_5.prefs.timestamp_format then
    nasdaq_utdf_output_utp_v1_5.timestamp_format = omi_nasdaq_utdf_output_utp_v1_5.prefs.timestamp_format
  end
end


-----------------------------------------------------------------------
-- Declare Tree Item Methods
-----------------------------------------------------------------------

-- Fetched once, so a call skips looking its method up on the item
local tree = {
  add = TreeItem.add,
  add_le = TreeItem.add_le,
  set_len = TreeItem.set_len,
  append_text = TreeItem.append_text,
  set_generated = TreeItem.set_generated,
}


-----------------------------------------------------------------------
-- Protocol Functions
-----------------------------------------------------------------------

-- trim trailing spaces
trim_right_spaces = function(str)
  local finish = str:len()

  while finish > 0 and str:byte(finish) == 0x20 do
    finish = finish - 1
  end

  return str:sub(1, finish)
end


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Nasdaq Utdf Output Utp 1.5 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Action Timestamp: Timestamp of when the action occurred.

nasdaq_utdf_output_utp_v1_5.action_timestamp = {}

-- Size: Action Timestamp
nasdaq_utdf_output_utp_v1_5.action_timestamp.size = 8

-- Parse: Action Timestamp
nasdaq_utdf_output_utp_v1_5.action_timestamp.parse = TvbRange.uint64

-- Dissect: Action Timestamp
nasdaq_utdf_output_utp_v1_5.action_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.action_timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.action_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nasdaq_utdf_output_utp_v1_5.fields.action_timestamp
  if nasdaq_utdf_output_utp_v1_5.timestamp_format == 3 then field = omi_nasdaq_utdf_output_utp_v1_5.fields.action_timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Administrative Message Type

nasdaq_utdf_output_utp_v1_5.administrative_message_type = {}

-- Size: Administrative Message Type
nasdaq_utdf_output_utp_v1_5.administrative_message_type.size = 1

-- Parse: Administrative Message Type
nasdaq_utdf_output_utp_v1_5.administrative_message_type.parse = TvbRange.string

-- Display: Administrative Message Type
nasdaq_utdf_output_utp_v1_5.administrative_message_type.display = function(value)
  return "Administrative Message Type: "..value
end

-- Dissect: Administrative Message Type
nasdaq_utdf_output_utp_v1_5.administrative_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.administrative_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.administrative_message_type.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.administrative_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.administrative_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- As Of Action

nasdaq_utdf_output_utp_v1_5.as_of_action = {}

-- Size: As Of Action
nasdaq_utdf_output_utp_v1_5.as_of_action.size = 1

-- Parse: As Of Action
nasdaq_utdf_output_utp_v1_5.as_of_action.parse = TvbRange.string

-- Display: As Of Action
nasdaq_utdf_output_utp_v1_5.as_of_action.labels = {
  ["A"] = "As Of Action: Trade Addition (A)",
  ["C"] = "As Of Action: Trade Cancel (C)",
}

nasdaq_utdf_output_utp_v1_5.as_of_action.display = function(value)
  return nasdaq_utdf_output_utp_v1_5.as_of_action.labels[value] or "As Of Action: Unknown("..value..")"
end

-- Dissect: As Of Action
nasdaq_utdf_output_utp_v1_5.as_of_action.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.as_of_action.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.as_of_action.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.as_of_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.as_of_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Authenticity

nasdaq_utdf_output_utp_v1_5.authenticity = {}

-- Size: Authenticity
nasdaq_utdf_output_utp_v1_5.authenticity.size = 1

-- Parse: Authenticity
nasdaq_utdf_output_utp_v1_5.authenticity.parse = TvbRange.string

-- Display: Authenticity
nasdaq_utdf_output_utp_v1_5.authenticity.labels = {
  ["P"] = "Authenticity: Production (P)",
  ["T"] = "Authenticity: Test (T)",
  ["D"] = "Authenticity: Demo (D)",
  ["X"] = "Authenticity: Deleted (X)",
}

nasdaq_utdf_output_utp_v1_5.authenticity.display = function(value)
  return nasdaq_utdf_output_utp_v1_5.authenticity.labels[value] or "Authenticity: Unknown("..value..")"
end

-- Dissect: Authenticity
nasdaq_utdf_output_utp_v1_5.authenticity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.authenticity.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.authenticity.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.authenticity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.authenticity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Down Price

nasdaq_utdf_output_utp_v1_5.collar_down_price = {}

-- Size: Collar Down Price
nasdaq_utdf_output_utp_v1_5.collar_down_price.size = 8

-- Parse: Collar Down Price
nasdaq_utdf_output_utp_v1_5.collar_down_price.parse = TvbRange.uint64

-- Display: Collar Down Price
nasdaq_utdf_output_utp_v1_5.collar_down_price.display = function(value)
  return "Collar Down Price: "..value
end

-- Translate: Collar Down Price
nasdaq_utdf_output_utp_v1_5.collar_down_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Collar Down Price
nasdaq_utdf_output_utp_v1_5.collar_down_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.collar_down_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.collar_down_price.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.collar_down_price.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.collar_down_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.collar_down_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Extension Indicator

nasdaq_utdf_output_utp_v1_5.collar_extension_indicator = {}

-- Size: Collar Extension Indicator
nasdaq_utdf_output_utp_v1_5.collar_extension_indicator.size = 1

-- Parse: Collar Extension Indicator
nasdaq_utdf_output_utp_v1_5.collar_extension_indicator.parse = TvbRange.string

-- Display: Collar Extension Indicator
nasdaq_utdf_output_utp_v1_5.collar_extension_indicator.display = function(value)
  return "Collar Extension Indicator: "..value
end

-- Dissect: Collar Extension Indicator
nasdaq_utdf_output_utp_v1_5.collar_extension_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.collar_extension_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.collar_extension_indicator.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.collar_extension_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.collar_extension_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Reference Price: Reference price used to set collar

nasdaq_utdf_output_utp_v1_5.collar_reference_price = {}

-- Size: Collar Reference Price
nasdaq_utdf_output_utp_v1_5.collar_reference_price.size = 8

-- Parse: Collar Reference Price
nasdaq_utdf_output_utp_v1_5.collar_reference_price.parse = TvbRange.uint64

-- Display: Collar Reference Price
nasdaq_utdf_output_utp_v1_5.collar_reference_price.display = function(value)
  return "Collar Reference Price: "..value
end

-- Translate: Collar Reference Price
nasdaq_utdf_output_utp_v1_5.collar_reference_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Collar Reference Price
nasdaq_utdf_output_utp_v1_5.collar_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.collar_reference_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.collar_reference_price.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.collar_reference_price.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.collar_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.collar_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Collar Up Price

nasdaq_utdf_output_utp_v1_5.collar_up_price = {}

-- Size: Collar Up Price
nasdaq_utdf_output_utp_v1_5.collar_up_price.size = 8

-- Parse: Collar Up Price
nasdaq_utdf_output_utp_v1_5.collar_up_price.parse = TvbRange.uint64

-- Display: Collar Up Price
nasdaq_utdf_output_utp_v1_5.collar_up_price.display = function(value)
  return "Collar Up Price: "..value
end

-- Translate: Collar Up Price
nasdaq_utdf_output_utp_v1_5.collar_up_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Collar Up Price
nasdaq_utdf_output_utp_v1_5.collar_up_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.collar_up_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.collar_up_price.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.collar_up_price.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.collar_up_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.collar_up_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated High Price

nasdaq_utdf_output_utp_v1_5.consolidated_high_price = {}

-- Size: Consolidated High Price
nasdaq_utdf_output_utp_v1_5.consolidated_high_price.size = 8

-- Parse: Consolidated High Price
nasdaq_utdf_output_utp_v1_5.consolidated_high_price.parse = TvbRange.uint64

-- Display: Consolidated High Price
nasdaq_utdf_output_utp_v1_5.consolidated_high_price.display = function(value)
  return "Consolidated High Price: "..value
end

-- Translate: Consolidated High Price
nasdaq_utdf_output_utp_v1_5.consolidated_high_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Consolidated High Price
nasdaq_utdf_output_utp_v1_5.consolidated_high_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.consolidated_high_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.consolidated_high_price.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.consolidated_high_price.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.consolidated_high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.consolidated_high_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated Last Price

nasdaq_utdf_output_utp_v1_5.consolidated_last_price = {}

-- Size: Consolidated Last Price
nasdaq_utdf_output_utp_v1_5.consolidated_last_price.size = 8

-- Parse: Consolidated Last Price
nasdaq_utdf_output_utp_v1_5.consolidated_last_price.parse = TvbRange.uint64

-- Display: Consolidated Last Price
nasdaq_utdf_output_utp_v1_5.consolidated_last_price.display = function(value)
  return "Consolidated Last Price: "..value
end

-- Translate: Consolidated Last Price
nasdaq_utdf_output_utp_v1_5.consolidated_last_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Consolidated Last Price
nasdaq_utdf_output_utp_v1_5.consolidated_last_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.consolidated_last_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.consolidated_last_price.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.consolidated_last_price.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.consolidated_last_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.consolidated_last_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated Low Price

nasdaq_utdf_output_utp_v1_5.consolidated_low_price = {}

-- Size: Consolidated Low Price
nasdaq_utdf_output_utp_v1_5.consolidated_low_price.size = 8

-- Parse: Consolidated Low Price
nasdaq_utdf_output_utp_v1_5.consolidated_low_price.parse = TvbRange.uint64

-- Display: Consolidated Low Price
nasdaq_utdf_output_utp_v1_5.consolidated_low_price.display = function(value)
  return "Consolidated Low Price: "..value
end

-- Translate: Consolidated Low Price
nasdaq_utdf_output_utp_v1_5.consolidated_low_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Consolidated Low Price
nasdaq_utdf_output_utp_v1_5.consolidated_low_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.consolidated_low_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.consolidated_low_price.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.consolidated_low_price.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.consolidated_low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.consolidated_low_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated Price Change Indicator

nasdaq_utdf_output_utp_v1_5.consolidated_price_change_indicator = {}

-- Size: Consolidated Price Change Indicator
nasdaq_utdf_output_utp_v1_5.consolidated_price_change_indicator.size = 1

-- Parse: Consolidated Price Change Indicator
nasdaq_utdf_output_utp_v1_5.consolidated_price_change_indicator.parse = TvbRange.string

-- Display: Consolidated Price Change Indicator
nasdaq_utdf_output_utp_v1_5.consolidated_price_change_indicator.labels = {
  ["0"] = "Consolidated Price Change Indicator: No Prices Changed (0)",
  ["1"] = "Consolidated Price Change Indicator: Consolidated Last Price Changed (1)",
  ["2"] = "Consolidated Price Change Indicator: Consolidated Low Price Changed (2)",
  ["3"] = "Consolidated Price Change Indicator: Consolidated Last And Consolidated Low Prices Changed (3)",
  ["4"] = "Consolidated Price Change Indicator: Consolidated High Price Changed (4)",
  ["5"] = "Consolidated Price Change Indicator: Consolidated Last And Consolidated High Prices Changed (5)",
  ["6"] = "Consolidated Price Change Indicator: Consolidated High And Consolidated Low Prices Changed (6)",
  ["7"] = "Consolidated Price Change Indicator: All Consolidated Prices Changed (7)",
}

nasdaq_utdf_output_utp_v1_5.consolidated_price_change_indicator.display = function(value)
  return nasdaq_utdf_output_utp_v1_5.consolidated_price_change_indicator.labels[value] or "Consolidated Price Change Indicator: Unknown("..value..")"
end

-- Dissect: Consolidated Price Change Indicator
nasdaq_utdf_output_utp_v1_5.consolidated_price_change_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.consolidated_price_change_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.consolidated_price_change_indicator.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.consolidated_price_change_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.consolidated_price_change_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated Volume

nasdaq_utdf_output_utp_v1_5.consolidated_volume = {}

-- Size: Consolidated Volume
nasdaq_utdf_output_utp_v1_5.consolidated_volume.size = 8

-- Parse: Consolidated Volume
nasdaq_utdf_output_utp_v1_5.consolidated_volume.parse = TvbRange.uint64

-- Display: Consolidated Volume
nasdaq_utdf_output_utp_v1_5.consolidated_volume.display = function(value)
  return "Consolidated Volume: "..value
end

-- Translate: Consolidated Volume
nasdaq_utdf_output_utp_v1_5.consolidated_volume.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Consolidated Volume
nasdaq_utdf_output_utp_v1_5.consolidated_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.consolidated_volume.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.consolidated_volume.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.consolidated_volume.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.consolidated_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.consolidated_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Control Message Type

nasdaq_utdf_output_utp_v1_5.control_message_type = {}

-- Size: Control Message Type
nasdaq_utdf_output_utp_v1_5.control_message_type.size = 1

-- Parse: Control Message Type
nasdaq_utdf_output_utp_v1_5.control_message_type.parse = TvbRange.string

-- Display: Control Message Type
nasdaq_utdf_output_utp_v1_5.control_message_type.display = function(value)
  return "Control Message Type: "..value
end

-- Dissect: Control Message Type
nasdaq_utdf_output_utp_v1_5.control_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.control_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.control_message_type.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.control_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.control_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Sellers Sale Days: Corrected Seller’s Sale Days

nasdaq_utdf_output_utp_v1_5.corrected_sellers_sale_days = {}

-- Size: Corrected Sellers Sale Days
nasdaq_utdf_output_utp_v1_5.corrected_sellers_sale_days.size = 2

-- Parse: Corrected Sellers Sale Days
nasdaq_utdf_output_utp_v1_5.corrected_sellers_sale_days.parse = TvbRange.uint

-- Display: Corrected Sellers Sale Days
nasdaq_utdf_output_utp_v1_5.corrected_sellers_sale_days.display = function(value)
  return "Corrected Sellers Sale Days: "..value
end

-- Dissect: Corrected Sellers Sale Days
nasdaq_utdf_output_utp_v1_5.corrected_sellers_sale_days.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.corrected_sellers_sale_days.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.corrected_sellers_sale_days.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.corrected_sellers_sale_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.corrected_sellers_sale_days, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Trade Id

nasdaq_utdf_output_utp_v1_5.corrected_trade_id = {}

-- Size: Corrected Trade Id
nasdaq_utdf_output_utp_v1_5.corrected_trade_id.size = 8

-- Parse: Corrected Trade Id
nasdaq_utdf_output_utp_v1_5.corrected_trade_id.parse = TvbRange.uint64

-- Display: Corrected Trade Id
nasdaq_utdf_output_utp_v1_5.corrected_trade_id.display = function(value)
  return "Corrected Trade Id: "..value
end

-- Dissect: Corrected Trade Id
nasdaq_utdf_output_utp_v1_5.corrected_trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.corrected_trade_id.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.corrected_trade_id.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.corrected_trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.corrected_trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Trade Price

nasdaq_utdf_output_utp_v1_5.corrected_trade_price = {}

-- Size: Corrected Trade Price
nasdaq_utdf_output_utp_v1_5.corrected_trade_price.size = 8

-- Parse: Corrected Trade Price
nasdaq_utdf_output_utp_v1_5.corrected_trade_price.parse = TvbRange.uint64

-- Display: Corrected Trade Price
nasdaq_utdf_output_utp_v1_5.corrected_trade_price.display = function(value)
  return "Corrected Trade Price: "..value
end

-- Translate: Corrected Trade Price
nasdaq_utdf_output_utp_v1_5.corrected_trade_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Corrected Trade Price
nasdaq_utdf_output_utp_v1_5.corrected_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.corrected_trade_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.corrected_trade_price.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.corrected_trade_price.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.corrected_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.corrected_trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Trade Through Exempt Flag

nasdaq_utdf_output_utp_v1_5.corrected_trade_through_exempt_flag = {}

-- Size: Corrected Trade Through Exempt Flag
nasdaq_utdf_output_utp_v1_5.corrected_trade_through_exempt_flag.size = 1

-- Parse: Corrected Trade Through Exempt Flag
nasdaq_utdf_output_utp_v1_5.corrected_trade_through_exempt_flag.parse = TvbRange.string

-- Display: Corrected Trade Through Exempt Flag
nasdaq_utdf_output_utp_v1_5.corrected_trade_through_exempt_flag.display = function(value)
  return "Corrected Trade Through Exempt Flag: "..value
end

-- Dissect: Corrected Trade Through Exempt Flag
nasdaq_utdf_output_utp_v1_5.corrected_trade_through_exempt_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.corrected_trade_through_exempt_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.corrected_trade_through_exempt_flag.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.corrected_trade_through_exempt_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.corrected_trade_through_exempt_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Volume

nasdaq_utdf_output_utp_v1_5.corrected_volume = {}

-- Size: Corrected Volume
nasdaq_utdf_output_utp_v1_5.corrected_volume.size = 4

-- Parse: Corrected Volume
nasdaq_utdf_output_utp_v1_5.corrected_volume.parse = TvbRange.uint

-- Display: Corrected Volume
nasdaq_utdf_output_utp_v1_5.corrected_volume.display = function(value)
  return "Corrected Volume: "..value
end

-- Dissect: Corrected Volume
nasdaq_utdf_output_utp_v1_5.corrected_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.corrected_volume.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.corrected_volume.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.corrected_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.corrected_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Market Center Volume

nasdaq_utdf_output_utp_v1_5.current_market_center_volume = {}

-- Size: Current Market Center Volume
nasdaq_utdf_output_utp_v1_5.current_market_center_volume.size = 8

-- Parse: Current Market Center Volume
nasdaq_utdf_output_utp_v1_5.current_market_center_volume.parse = TvbRange.uint64

-- Display: Current Market Center Volume
nasdaq_utdf_output_utp_v1_5.current_market_center_volume.display = function(value)
  return "Current Market Center Volume: "..value
end

-- Translate: Current Market Center Volume
nasdaq_utdf_output_utp_v1_5.current_market_center_volume.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Current Market Center Volume
nasdaq_utdf_output_utp_v1_5.current_market_center_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.current_market_center_volume.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.current_market_center_volume.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.current_market_center_volume.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.current_market_center_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.current_market_center_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Daily Consolidated Closing Price

nasdaq_utdf_output_utp_v1_5.daily_consolidated_closing_price = {}

-- Size: Daily Consolidated Closing Price
nasdaq_utdf_output_utp_v1_5.daily_consolidated_closing_price.size = 8

-- Parse: Daily Consolidated Closing Price
nasdaq_utdf_output_utp_v1_5.daily_consolidated_closing_price.parse = TvbRange.uint64

-- Display: Daily Consolidated Closing Price
nasdaq_utdf_output_utp_v1_5.daily_consolidated_closing_price.display = function(value)
  return "Daily Consolidated Closing Price: "..value
end

-- Translate: Daily Consolidated Closing Price
nasdaq_utdf_output_utp_v1_5.daily_consolidated_closing_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Daily Consolidated Closing Price
nasdaq_utdf_output_utp_v1_5.daily_consolidated_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.daily_consolidated_closing_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.daily_consolidated_closing_price.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.daily_consolidated_closing_price.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.daily_consolidated_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.daily_consolidated_closing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Daily Consolidated High Price

nasdaq_utdf_output_utp_v1_5.daily_consolidated_high_price = {}

-- Size: Daily Consolidated High Price
nasdaq_utdf_output_utp_v1_5.daily_consolidated_high_price.size = 8

-- Parse: Daily Consolidated High Price
nasdaq_utdf_output_utp_v1_5.daily_consolidated_high_price.parse = TvbRange.uint64

-- Display: Daily Consolidated High Price
nasdaq_utdf_output_utp_v1_5.daily_consolidated_high_price.display = function(value)
  return "Daily Consolidated High Price: "..value
end

-- Translate: Daily Consolidated High Price
nasdaq_utdf_output_utp_v1_5.daily_consolidated_high_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Daily Consolidated High Price
nasdaq_utdf_output_utp_v1_5.daily_consolidated_high_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.daily_consolidated_high_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.daily_consolidated_high_price.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.daily_consolidated_high_price.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.daily_consolidated_high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.daily_consolidated_high_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Daily Consolidated Low Price

nasdaq_utdf_output_utp_v1_5.daily_consolidated_low_price = {}

-- Size: Daily Consolidated Low Price
nasdaq_utdf_output_utp_v1_5.daily_consolidated_low_price.size = 8

-- Parse: Daily Consolidated Low Price
nasdaq_utdf_output_utp_v1_5.daily_consolidated_low_price.parse = TvbRange.uint64

-- Display: Daily Consolidated Low Price
nasdaq_utdf_output_utp_v1_5.daily_consolidated_low_price.display = function(value)
  return "Daily Consolidated Low Price: "..value
end

-- Translate: Daily Consolidated Low Price
nasdaq_utdf_output_utp_v1_5.daily_consolidated_low_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Daily Consolidated Low Price
nasdaq_utdf_output_utp_v1_5.daily_consolidated_low_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.daily_consolidated_low_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.daily_consolidated_low_price.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.daily_consolidated_low_price.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.daily_consolidated_low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.daily_consolidated_low_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Status Indicator

nasdaq_utdf_output_utp_v1_5.financial_status_indicator = {}

-- Size: Financial Status Indicator
nasdaq_utdf_output_utp_v1_5.financial_status_indicator.size = 1

-- Parse: Financial Status Indicator
nasdaq_utdf_output_utp_v1_5.financial_status_indicator.parse = TvbRange.string

-- Display: Financial Status Indicator
nasdaq_utdf_output_utp_v1_5.financial_status_indicator.labels = {
  ["C"] = "Financial Status Indicator: Creations And Or Redemptions Suspended (C)",
  ["D"] = "Financial Status Indicator: Deficient (D)",
  ["E"] = "Financial Status Indicator: Delinquent (E)",
  ["Q"] = "Financial Status Indicator: Bankrupt (Q)",
  ["N"] = "Financial Status Indicator: Normal (N)",
  ["G"] = "Financial Status Indicator: Deficient And Bankrupt (G)",
  ["H"] = "Financial Status Indicator: Deficient And Delinquent (H)",
  ["J"] = "Financial Status Indicator: Delinquent And Bankrupt (J)",
  ["K"] = "Financial Status Indicator: Deficient Delinquent And Bankrupt (K)",
}

nasdaq_utdf_output_utp_v1_5.financial_status_indicator.display = function(value)
  return nasdaq_utdf_output_utp_v1_5.financial_status_indicator.labels[value] or "Financial Status Indicator: Unknown("..value..")"
end

-- Dissect: Financial Status Indicator
nasdaq_utdf_output_utp_v1_5.financial_status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.financial_status_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.financial_status_indicator.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.financial_status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.financial_status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Timestamp

nasdaq_utdf_output_utp_v1_5.finra_timestamp = {}

-- Size: Finra Timestamp
nasdaq_utdf_output_utp_v1_5.finra_timestamp.size = 8

-- Parse: Finra Timestamp
nasdaq_utdf_output_utp_v1_5.finra_timestamp.parse = TvbRange.uint64

-- Dissect: Finra Timestamp
nasdaq_utdf_output_utp_v1_5.finra_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.finra_timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.finra_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nasdaq_utdf_output_utp_v1_5.fields.finra_timestamp
  if nasdaq_utdf_output_utp_v1_5.timestamp_format == 3 then field = omi_nasdaq_utdf_output_utp_v1_5.fields.finra_timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Issue Name

nasdaq_utdf_output_utp_v1_5.issue_name = {}

-- Size: Issue Name
nasdaq_utdf_output_utp_v1_5.issue_name.size = 30

-- Display: Issue Name
nasdaq_utdf_output_utp_v1_5.issue_name.display = function(value)
  return "Issue Name: "..value
end

-- Dissect: Issue Name
nasdaq_utdf_output_utp_v1_5.issue_name.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.issue_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utdf_output_utp_v1_5.issue_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.issue_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Subtype

nasdaq_utdf_output_utp_v1_5.issue_subtype = {}

-- Size: Issue Subtype
nasdaq_utdf_output_utp_v1_5.issue_subtype.size = 2

-- Display: Issue Subtype
nasdaq_utdf_output_utp_v1_5.issue_subtype.display = function(value)
  return "Issue Subtype: "..value
end

-- Dissect: Issue Subtype
nasdaq_utdf_output_utp_v1_5.issue_subtype.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.issue_subtype.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utdf_output_utp_v1_5.issue_subtype.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.issue_subtype, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Type

nasdaq_utdf_output_utp_v1_5.issue_type = {}

-- Size: Issue Type
nasdaq_utdf_output_utp_v1_5.issue_type.size = 1

-- Parse: Issue Type
nasdaq_utdf_output_utp_v1_5.issue_type.parse = TvbRange.string

-- Display: Issue Type
nasdaq_utdf_output_utp_v1_5.issue_type.labels = {
  ["A"] = "Issue Type: American Depository Receipt (A)",
  ["B"] = "Issue Type: Bond (B)",
  ["C"] = "Issue Type: Common Stock (C)",
  ["F"] = "Issue Type: Depository Receipt (F)",
  ["I"] = "Issue Type: Rule 144a (I)",
  ["L"] = "Issue Type: Limited Partnership (L)",
  ["N"] = "Issue Type: Note (N)",
  ["O"] = "Issue Type: Ordinary Shares (O)",
  ["P"] = "Issue Type: Preferred Stock (P)",
  ["Q"] = "Issue Type: Other Securities (Q)",
  ["R"] = "Issue Type: Rights (R)",
  ["S"] = "Issue Type: Shares Of Beneficial Interest (S)",
  ["T"] = "Issue Type: Convertible Debenture (T)",
  ["U"] = "Issue Type: Unit (U)",
  ["V"] = "Issue Type: Units Of Beneficial Interest (V)",
  ["W"] = "Issue Type: Warrant (W)",
}

nasdaq_utdf_output_utp_v1_5.issue_type.display = function(value)
  return nasdaq_utdf_output_utp_v1_5.issue_type.labels[value] or "Issue Type: Unknown("..value..")"
end

-- Dissect: Issue Type
nasdaq_utdf_output_utp_v1_5.issue_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.issue_type.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.issue_type.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.issue_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.issue_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Level 1: Settlement Type

nasdaq_utdf_output_utp_v1_5.level_1 = {}

-- Size: Level 1
nasdaq_utdf_output_utp_v1_5.level_1.size = 1

-- Parse: Level 1
nasdaq_utdf_output_utp_v1_5.level_1.parse = TvbRange.string

-- Display: Level 1
nasdaq_utdf_output_utp_v1_5.level_1.display = function(value)
  if value == "@" then
    return "Level 1: Regular Trade (@)"
  end
  if value == "C" then
    return "Level 1: Cash (C)"
  end
  if value == "N" then
    return "Level 1: Next Day (N)"
  end
  if value == "R" then
    return "Level 1: Seller (R)"
  end
  if value == "Y" then
    return "Level 1: Yellow Flag (Y)"
  end
  if value == " " then
    return "Level 1: Not Available (<whitespace>)"
  end

  return "Level 1: Unknown("..value..")"
end

-- Dissect: Level 1
nasdaq_utdf_output_utp_v1_5.level_1.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.level_1.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.level_1.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.level_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.level_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Level 2: Reason for TT Exemption

nasdaq_utdf_output_utp_v1_5.level_2 = {}

-- Size: Level 2
nasdaq_utdf_output_utp_v1_5.level_2.size = 1

-- Parse: Level 2
nasdaq_utdf_output_utp_v1_5.level_2.parse = TvbRange.string

-- Display: Level 2
nasdaq_utdf_output_utp_v1_5.level_2.display = function(value)
  if value == "F" then
    return "Level 2: Intermarket Sweep (F)"
  end
  if value == "O" then
    return "Level 2: Opening Prints (O)"
  end
  if value == "4" then
    return "Level 2: Derivatively Priced (4)"
  end
  if value == "5" then
    return "Level 2: Re Opening Prints (5)"
  end
  if value == "6" then
    return "Level 2: Closing Prints (6)"
  end
  if value == "7" then
    return "Level 2: Qualified Contingent Trade (7)"
  end
  if value == "8" then
    return "Level 2: Placeholder For 611 Exempt (8)"
  end
  if value == "9" then
    return "Level 2: Corrected Consolidated Close (9)"
  end
  if value == " " then
    return "Level 2: Not Available (<whitespace>)"
  end

  return "Level 2: Unknown("..value..")"
end

-- Dissect: Level 2
nasdaq_utdf_output_utp_v1_5.level_2.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.level_2.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.level_2.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.level_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.level_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Level 3: Extended Hours or Sold

nasdaq_utdf_output_utp_v1_5.level_3 = {}

-- Size: Level 3
nasdaq_utdf_output_utp_v1_5.level_3.size = 1

-- Parse: Level 3
nasdaq_utdf_output_utp_v1_5.level_3.parse = TvbRange.string

-- Display: Level 3
nasdaq_utdf_output_utp_v1_5.level_3.display = function(value)
  if value == "T" then
    return "Level 3: Form T (T)"
  end
  if value == "L" then
    return "Level 3: Sold Last (L)"
  end
  if value == "Z" then
    return "Level 3: Sold Out Of Sequence (Z)"
  end
  if value == "U" then
    return "Level 3: Extended Trading Hours (U)"
  end
  if value == " " then
    return "Level 3: Not Available (<whitespace>)"
  end
  if value == "1" then
    return "Level 3: Stopped Stock (1)"
  end
  if value == "A" then
    return "Level 3: Acquisition (A)"
  end
  if value == "B" then
    return "Level 3: Bunched (B)"
  end
  if value == "D" then
    return "Level 3: Distribution (D)"
  end
  if value == "E" then
    return "Level 3: Placeholder Future (E)"
  end
  if value == "G" then
    return "Level 3: Bunched Sold Trade (G)"
  end
  if value == "H" then
    return "Level 3: Price Variation (H)"
  end
  if value == "I" then
    return "Level 3: Odd Lot Trade (I)"
  end
  if value == "K" then
    return "Level 3: Rule 155 (K)"
  end
  if value == "M" then
    return "Level 3: Market Center Official Close Price (M)"
  end
  if value == "P" then
    return "Level 3: Prior Reference Price (P)"
  end
  if value == "Q" then
    return "Level 3: Market Center Official Open Price (Q)"
  end
  if value == "S" then
    return "Level 3: Split Trade (S)"
  end
  if value == "V" then
    return "Level 3: Contingent Trade (V)"
  end
  if value == "W" then
    return "Level 3: Average Price Trade (W)"
  end
  if value == "X" then
    return "Level 3: Cross Trade (X)"
  end

  return "Level 3: Unknown("..value..")"
end

-- Dissect: Level 3
nasdaq_utdf_output_utp_v1_5.level_3.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.level_3.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.level_3.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.level_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.level_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Level 4: SRO Trade Detail

nasdaq_utdf_output_utp_v1_5.level_4 = {}

-- Size: Level 4
nasdaq_utdf_output_utp_v1_5.level_4.size = 1

-- Parse: Level 4
nasdaq_utdf_output_utp_v1_5.level_4.parse = TvbRange.string

-- Display: Level 4
nasdaq_utdf_output_utp_v1_5.level_4.display = function(value)
  return "Level 4: "..value
end

-- Dissect: Level 4
nasdaq_utdf_output_utp_v1_5.level_4.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.level_4.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.level_4.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.level_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.level_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Limit Down Price

nasdaq_utdf_output_utp_v1_5.limit_down_price = {}

-- Size: Limit Down Price
nasdaq_utdf_output_utp_v1_5.limit_down_price.size = 8

-- Parse: Limit Down Price
nasdaq_utdf_output_utp_v1_5.limit_down_price.parse = TvbRange.uint64

-- Display: Limit Down Price
nasdaq_utdf_output_utp_v1_5.limit_down_price.display = function(value)
  return "Limit Down Price: "..value
end

-- Translate: Limit Down Price
nasdaq_utdf_output_utp_v1_5.limit_down_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Limit Down Price
nasdaq_utdf_output_utp_v1_5.limit_down_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.limit_down_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.limit_down_price.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.limit_down_price.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.limit_down_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.limit_down_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Limit Up Price

nasdaq_utdf_output_utp_v1_5.limit_up_price = {}

-- Size: Limit Up Price
nasdaq_utdf_output_utp_v1_5.limit_up_price.size = 8

-- Parse: Limit Up Price
nasdaq_utdf_output_utp_v1_5.limit_up_price.parse = TvbRange.uint64

-- Display: Limit Up Price
nasdaq_utdf_output_utp_v1_5.limit_up_price.display = function(value)
  return "Limit Up Price: "..value
end

-- Translate: Limit Up Price
nasdaq_utdf_output_utp_v1_5.limit_up_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Limit Up Price
nasdaq_utdf_output_utp_v1_5.limit_up_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.limit_up_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.limit_up_price.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.limit_up_price.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.limit_up_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.limit_up_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luld Price Band Indicator

nasdaq_utdf_output_utp_v1_5.luld_price_band_indicator = {}

-- Size: Luld Price Band Indicator
nasdaq_utdf_output_utp_v1_5.luld_price_band_indicator.size = 1

-- Parse: Luld Price Band Indicator
nasdaq_utdf_output_utp_v1_5.luld_price_band_indicator.parse = TvbRange.string

-- Display: Luld Price Band Indicator
nasdaq_utdf_output_utp_v1_5.luld_price_band_indicator.display = function(value)
  if value == "A" then
    return "Luld Price Band Indicator: Opening Update (A)"
  end
  if value == "B" then
    return "Luld Price Band Indicator: Intra Day Update (B)"
  end
  if value == "C" then
    return "Luld Price Band Indicator: Restated Value (C)"
  end
  if value == "D" then
    return "Luld Price Band Indicator: Suspended During Trading Halt Or Trading Pause (D)"
  end
  if value == "E" then
    return "Luld Price Band Indicator: Re Opening Update (E)"
  end
  if value == "F" then
    return "Luld Price Band Indicator: Outside Price Band Rule Hours (F)"
  end
  if value == " " then
    return "Luld Price Band Indicator: None Provided (<whitespace>)"
  end

  return "Luld Price Band Indicator: Unknown("..value..")"
end

-- Dissect: Luld Price Band Indicator
nasdaq_utdf_output_utp_v1_5.luld_price_band_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.luld_price_band_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.luld_price_band_indicator.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.luld_price_band_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.luld_price_band_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luld Timestamp: LULD Price Band Effective Time

nasdaq_utdf_output_utp_v1_5.luld_timestamp = {}

-- Size: Luld Timestamp
nasdaq_utdf_output_utp_v1_5.luld_timestamp.size = 8

-- Parse: Luld Timestamp
nasdaq_utdf_output_utp_v1_5.luld_timestamp.parse = TvbRange.uint64

-- Dissect: Luld Timestamp
nasdaq_utdf_output_utp_v1_5.luld_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.luld_timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.luld_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nasdaq_utdf_output_utp_v1_5.fields.luld_timestamp
  if nasdaq_utdf_output_utp_v1_5.timestamp_format == 3 then field = omi_nasdaq_utdf_output_utp_v1_5.fields.luld_timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Market Center Close Indicator

nasdaq_utdf_output_utp_v1_5.market_center_close_indicator = {}

-- Size: Market Center Close Indicator
nasdaq_utdf_output_utp_v1_5.market_center_close_indicator.size = 1

-- Parse: Market Center Close Indicator
nasdaq_utdf_output_utp_v1_5.market_center_close_indicator.parse = TvbRange.string

-- Display: Market Center Close Indicator
nasdaq_utdf_output_utp_v1_5.market_center_close_indicator.display = function(value)
  if value == "M" then
    return "Market Center Close Indicator: Based On M Sale Condition (M)"
  end
  if value == " " then
    return "Market Center Close Indicator: Not Based On M Sale Condition (<whitespace>)"
  end

  return "Market Center Close Indicator: Unknown("..value..")"
end

-- Dissect: Market Center Close Indicator
nasdaq_utdf_output_utp_v1_5.market_center_close_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.market_center_close_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.market_center_close_indicator.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.market_center_close_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.market_center_close_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Center Closing Price

nasdaq_utdf_output_utp_v1_5.market_center_closing_price = {}

-- Size: Market Center Closing Price
nasdaq_utdf_output_utp_v1_5.market_center_closing_price.size = 8

-- Parse: Market Center Closing Price
nasdaq_utdf_output_utp_v1_5.market_center_closing_price.parse = TvbRange.uint64

-- Display: Market Center Closing Price
nasdaq_utdf_output_utp_v1_5.market_center_closing_price.display = function(value)
  return "Market Center Closing Price: "..value
end

-- Translate: Market Center Closing Price
nasdaq_utdf_output_utp_v1_5.market_center_closing_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Market Center Closing Price
nasdaq_utdf_output_utp_v1_5.market_center_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.market_center_closing_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.market_center_closing_price.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.market_center_closing_price.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.market_center_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.market_center_closing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Center Identifier

nasdaq_utdf_output_utp_v1_5.market_center_identifier = {}

-- Size: Market Center Identifier
nasdaq_utdf_output_utp_v1_5.market_center_identifier.size = 1

-- Parse: Market Center Identifier
nasdaq_utdf_output_utp_v1_5.market_center_identifier.parse = TvbRange.string

-- Display: Market Center Identifier
nasdaq_utdf_output_utp_v1_5.market_center_identifier.display = function(value)
  return "Market Center Identifier: "..value
end

-- Dissect: Market Center Identifier
nasdaq_utdf_output_utp_v1_5.market_center_identifier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.market_center_identifier.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.market_center_identifier.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.market_center_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.market_center_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Center Originator Id

nasdaq_utdf_output_utp_v1_5.market_center_originator_id = {}

-- Size: Market Center Originator Id
nasdaq_utdf_output_utp_v1_5.market_center_originator_id.size = 1

-- Parse: Market Center Originator Id
nasdaq_utdf_output_utp_v1_5.market_center_originator_id.parse = TvbRange.string

-- Display: Market Center Originator Id
nasdaq_utdf_output_utp_v1_5.market_center_originator_id.labels = {
  ["Y"] = "Market Center Originator Id: Byx (Y)",
  ["Z"] = "Market Center Originator Id: Bzx (Z)",
  ["J"] = "Market Center Originator Id: Edga (J)",
  ["K"] = "Market Center Originator Id: Edgx (K)",
  ["W"] = "Market Center Originator Id: Cboe (W)",
  ["B"] = "Market Center Originator Id: Bx (B)",
  ["X"] = "Market Center Originator Id: Phlx (X)",
  ["Q"] = "Market Center Originator Id: Nasdaq (Q)",
  ["I"] = "Market Center Originator Id: Ise (I)",
  ["N"] = "Market Center Originator Id: Nyse (N)",
  ["P"] = "Market Center Originator Id: Arca (P)",
  ["A"] = "Market Center Originator Id: American (A)",
  ["C"] = "Market Center Originator Id: National (C)",
  ["M"] = "Market Center Originator Id: Chicago (M)",
  ["D"] = "Market Center Originator Id: Finra (D)",
  ["V"] = "Market Center Originator Id: Iex (V)",
  ["L"] = "Market Center Originator Id: Ltse (L)",
  ["H"] = "Market Center Originator Id: Pearl (H)",
  ["U"] = "Market Center Originator Id: Memx (U)",
  ["E"] = "Market Center Originator Id: Market Independent (E)",
}

nasdaq_utdf_output_utp_v1_5.market_center_originator_id.display = function(value)
  return nasdaq_utdf_output_utp_v1_5.market_center_originator_id.labels[value] or "Market Center Originator Id: Unknown("..value..")"
end

-- Dissect: Market Center Originator Id
nasdaq_utdf_output_utp_v1_5.market_center_originator_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.market_center_originator_id.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.market_center_originator_id.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.market_center_originator_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.market_center_originator_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Center Volume

nasdaq_utdf_output_utp_v1_5.market_center_volume = {}

-- Size: Market Center Volume
nasdaq_utdf_output_utp_v1_5.market_center_volume.size = 8

-- Parse: Market Center Volume
nasdaq_utdf_output_utp_v1_5.market_center_volume.parse = TvbRange.uint64

-- Display: Market Center Volume
nasdaq_utdf_output_utp_v1_5.market_center_volume.display = function(value)
  return "Market Center Volume: "..value
end

-- Translate: Market Center Volume
nasdaq_utdf_output_utp_v1_5.market_center_volume.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Market Center Volume
nasdaq_utdf_output_utp_v1_5.market_center_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.market_center_volume.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.market_center_volume.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.market_center_volume.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.market_center_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.market_center_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Participant High Price

nasdaq_utdf_output_utp_v1_5.market_participant_high_price = {}

-- Size: Market Participant High Price
nasdaq_utdf_output_utp_v1_5.market_participant_high_price.size = 8

-- Parse: Market Participant High Price
nasdaq_utdf_output_utp_v1_5.market_participant_high_price.parse = TvbRange.uint64

-- Display: Market Participant High Price
nasdaq_utdf_output_utp_v1_5.market_participant_high_price.display = function(value)
  return "Market Participant High Price: "..value
end

-- Translate: Market Participant High Price
nasdaq_utdf_output_utp_v1_5.market_participant_high_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Market Participant High Price
nasdaq_utdf_output_utp_v1_5.market_participant_high_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.market_participant_high_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.market_participant_high_price.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.market_participant_high_price.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.market_participant_high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.market_participant_high_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Participant Last Price

nasdaq_utdf_output_utp_v1_5.market_participant_last_price = {}

-- Size: Market Participant Last Price
nasdaq_utdf_output_utp_v1_5.market_participant_last_price.size = 8

-- Parse: Market Participant Last Price
nasdaq_utdf_output_utp_v1_5.market_participant_last_price.parse = TvbRange.uint64

-- Display: Market Participant Last Price
nasdaq_utdf_output_utp_v1_5.market_participant_last_price.display = function(value)
  return "Market Participant Last Price: "..value
end

-- Translate: Market Participant Last Price
nasdaq_utdf_output_utp_v1_5.market_participant_last_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Market Participant Last Price
nasdaq_utdf_output_utp_v1_5.market_participant_last_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.market_participant_last_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.market_participant_last_price.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.market_participant_last_price.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.market_participant_last_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.market_participant_last_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Participant Low Price

nasdaq_utdf_output_utp_v1_5.market_participant_low_price = {}

-- Size: Market Participant Low Price
nasdaq_utdf_output_utp_v1_5.market_participant_low_price.size = 8

-- Parse: Market Participant Low Price
nasdaq_utdf_output_utp_v1_5.market_participant_low_price.parse = TvbRange.uint64

-- Display: Market Participant Low Price
nasdaq_utdf_output_utp_v1_5.market_participant_low_price.display = function(value)
  return "Market Participant Low Price: "..value
end

-- Translate: Market Participant Low Price
nasdaq_utdf_output_utp_v1_5.market_participant_low_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Market Participant Low Price
nasdaq_utdf_output_utp_v1_5.market_participant_low_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.market_participant_low_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.market_participant_low_price.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.market_participant_low_price.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.market_participant_low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.market_participant_low_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Participant Volume

nasdaq_utdf_output_utp_v1_5.market_participant_volume = {}

-- Size: Market Participant Volume
nasdaq_utdf_output_utp_v1_5.market_participant_volume.size = 8

-- Parse: Market Participant Volume
nasdaq_utdf_output_utp_v1_5.market_participant_volume.parse = TvbRange.uint64

-- Display: Market Participant Volume
nasdaq_utdf_output_utp_v1_5.market_participant_volume.display = function(value)
  return "Market Participant Volume: "..value
end

-- Translate: Market Participant Volume
nasdaq_utdf_output_utp_v1_5.market_participant_volume.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Market Participant Volume
nasdaq_utdf_output_utp_v1_5.market_participant_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.market_participant_volume.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.market_participant_volume.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.market_participant_volume.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.market_participant_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.market_participant_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Tier

nasdaq_utdf_output_utp_v1_5.market_tier = {}

-- Size: Market Tier
nasdaq_utdf_output_utp_v1_5.market_tier.size = 1

-- Parse: Market Tier
nasdaq_utdf_output_utp_v1_5.market_tier.parse = TvbRange.string

-- Display: Market Tier
nasdaq_utdf_output_utp_v1_5.market_tier.labels = {
  ["Q"] = "Market Tier: Nasdaq Global Select Market (Q)",
  ["G"] = "Market Tier: Nasdaq Global Market (G)",
  ["S"] = "Market Tier: Nasdaq Capital Market (S)",
}

nasdaq_utdf_output_utp_v1_5.market_tier.display = function(value)
  return nasdaq_utdf_output_utp_v1_5.market_tier.labels[value] or "Market Tier: Unknown("..value..")"
end

-- Dissect: Market Tier
nasdaq_utdf_output_utp_v1_5.market_tier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.market_tier.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.market_tier.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.market_tier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.market_tier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Category: Code identifying this message type

nasdaq_utdf_output_utp_v1_5.message_category = {}

-- Size: Message Category
nasdaq_utdf_output_utp_v1_5.message_category.size = 1

-- Parse: Message Category
nasdaq_utdf_output_utp_v1_5.message_category.parse = TvbRange.string

-- Display: Message Category
nasdaq_utdf_output_utp_v1_5.message_category.display = function(value)
  return "Message Category: "..value
end

-- Dissect: Message Category
nasdaq_utdf_output_utp_v1_5.message_category.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.message_category.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.message_category.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.message_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.message_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_utdf_output_utp_v1_5.message_count = {}

-- Size: Message Count
nasdaq_utdf_output_utp_v1_5.message_count.size = 2

-- Parse: Message Count
nasdaq_utdf_output_utp_v1_5.message_count.parse = TvbRange.uint

-- Display: Message Count
nasdaq_utdf_output_utp_v1_5.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_utdf_output_utp_v1_5.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.message_count.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_utdf_output_utp_v1_5.message_length = {}

-- Size: Message Length
nasdaq_utdf_output_utp_v1_5.message_length.size = 2

-- Parse: Message Length
nasdaq_utdf_output_utp_v1_5.message_length.parse = TvbRange.uint

-- Display: Message Length
nasdaq_utdf_output_utp_v1_5.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_utdf_output_utp_v1_5.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.message_length.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 1

nasdaq_utdf_output_utp_v1_5.mwcb_level_1 = {}

-- Size: Mwcb Level 1
nasdaq_utdf_output_utp_v1_5.mwcb_level_1.size = 8

-- Parse: Mwcb Level 1
nasdaq_utdf_output_utp_v1_5.mwcb_level_1.parse = TvbRange.uint64

-- Display: Mwcb Level 1
nasdaq_utdf_output_utp_v1_5.mwcb_level_1.display = function(value)
  return "Mwcb Level 1: "..value
end

-- Dissect: Mwcb Level 1
nasdaq_utdf_output_utp_v1_5.mwcb_level_1.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.mwcb_level_1.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.mwcb_level_1.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.mwcb_level_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.mwcb_level_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 2

nasdaq_utdf_output_utp_v1_5.mwcb_level_2 = {}

-- Size: Mwcb Level 2
nasdaq_utdf_output_utp_v1_5.mwcb_level_2.size = 8

-- Parse: Mwcb Level 2
nasdaq_utdf_output_utp_v1_5.mwcb_level_2.parse = TvbRange.uint64

-- Display: Mwcb Level 2
nasdaq_utdf_output_utp_v1_5.mwcb_level_2.display = function(value)
  return "Mwcb Level 2: "..value
end

-- Dissect: Mwcb Level 2
nasdaq_utdf_output_utp_v1_5.mwcb_level_2.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.mwcb_level_2.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.mwcb_level_2.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.mwcb_level_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.mwcb_level_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 3

nasdaq_utdf_output_utp_v1_5.mwcb_level_3 = {}

-- Size: Mwcb Level 3
nasdaq_utdf_output_utp_v1_5.mwcb_level_3.size = 8

-- Parse: Mwcb Level 3
nasdaq_utdf_output_utp_v1_5.mwcb_level_3.parse = TvbRange.uint64

-- Display: Mwcb Level 3
nasdaq_utdf_output_utp_v1_5.mwcb_level_3.display = function(value)
  return "Mwcb Level 3: "..value
end

-- Dissect: Mwcb Level 3
nasdaq_utdf_output_utp_v1_5.mwcb_level_3.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.mwcb_level_3.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.mwcb_level_3.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.mwcb_level_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.mwcb_level_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Status Level Indicator

nasdaq_utdf_output_utp_v1_5.mwcb_status_level_indicator = {}

-- Size: Mwcb Status Level Indicator
nasdaq_utdf_output_utp_v1_5.mwcb_status_level_indicator.size = 1

-- Parse: Mwcb Status Level Indicator
nasdaq_utdf_output_utp_v1_5.mwcb_status_level_indicator.parse = TvbRange.string

-- Display: Mwcb Status Level Indicator
nasdaq_utdf_output_utp_v1_5.mwcb_status_level_indicator.labels = {
  ["1"] = "Mwcb Status Level Indicator: Level 1 Breached (1)",
  ["2"] = "Mwcb Status Level Indicator: Level 2 Breached (2)",
  ["3"] = "Mwcb Status Level Indicator: Level 3 Breached (3)",
}

nasdaq_utdf_output_utp_v1_5.mwcb_status_level_indicator.display = function(value)
  return nasdaq_utdf_output_utp_v1_5.mwcb_status_level_indicator.labels[value] or "Mwcb Status Level Indicator: Unknown("..value..")"
end

-- Dissect: Mwcb Status Level Indicator
nasdaq_utdf_output_utp_v1_5.mwcb_status_level_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.mwcb_status_level_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.mwcb_status_level_indicator.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.mwcb_status_level_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.mwcb_status_level_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Market Center Summaries

nasdaq_utdf_output_utp_v1_5.number_of_market_center_summaries = {}

-- Size: Number Of Market Center Summaries
nasdaq_utdf_output_utp_v1_5.number_of_market_center_summaries.size = 2

-- Parse: Number Of Market Center Summaries
nasdaq_utdf_output_utp_v1_5.number_of_market_center_summaries.parse = TvbRange.uint

-- Display: Number Of Market Center Summaries
nasdaq_utdf_output_utp_v1_5.number_of_market_center_summaries.display = function(value)
  return "Number Of Market Center Summaries: "..value
end

-- Dissect: Number Of Market Center Summaries
nasdaq_utdf_output_utp_v1_5.number_of_market_center_summaries.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.number_of_market_center_summaries.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.number_of_market_center_summaries.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.number_of_market_center_summaries.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.number_of_market_center_summaries, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Market Center Volumes

nasdaq_utdf_output_utp_v1_5.number_of_market_center_volumes = {}

-- Size: Number Of Market Center Volumes
nasdaq_utdf_output_utp_v1_5.number_of_market_center_volumes.size = 2

-- Parse: Number Of Market Center Volumes
nasdaq_utdf_output_utp_v1_5.number_of_market_center_volumes.parse = TvbRange.uint

-- Display: Number Of Market Center Volumes
nasdaq_utdf_output_utp_v1_5.number_of_market_center_volumes.display = function(value)
  return "Number Of Market Center Volumes: "..value
end

-- Dissect: Number Of Market Center Volumes
nasdaq_utdf_output_utp_v1_5.number_of_market_center_volumes.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.number_of_market_center_volumes.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.number_of_market_center_volumes.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.number_of_market_center_volumes.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.number_of_market_center_volumes, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Old Symbol: Old Security Identifier

nasdaq_utdf_output_utp_v1_5.old_symbol = {}

-- Size: Old Symbol
nasdaq_utdf_output_utp_v1_5.old_symbol.size = 11

-- Display: Old Symbol
nasdaq_utdf_output_utp_v1_5.old_symbol.display = function(value)
  return "Old Symbol: "..value
end

-- Dissect: Old Symbol
nasdaq_utdf_output_utp_v1_5.old_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.old_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utdf_output_utp_v1_5.old_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.old_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Sellers Sale Days: Original Seller’s Sale Days

nasdaq_utdf_output_utp_v1_5.original_sellers_sale_days = {}

-- Size: Original Sellers Sale Days
nasdaq_utdf_output_utp_v1_5.original_sellers_sale_days.size = 2

-- Parse: Original Sellers Sale Days
nasdaq_utdf_output_utp_v1_5.original_sellers_sale_days.parse = TvbRange.uint

-- Display: Original Sellers Sale Days
nasdaq_utdf_output_utp_v1_5.original_sellers_sale_days.display = function(value)
  return "Original Sellers Sale Days: "..value
end

-- Dissect: Original Sellers Sale Days
nasdaq_utdf_output_utp_v1_5.original_sellers_sale_days.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.original_sellers_sale_days.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.original_sellers_sale_days.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.original_sellers_sale_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.original_sellers_sale_days, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Id

nasdaq_utdf_output_utp_v1_5.original_trade_id = {}

-- Size: Original Trade Id
nasdaq_utdf_output_utp_v1_5.original_trade_id.size = 8

-- Parse: Original Trade Id
nasdaq_utdf_output_utp_v1_5.original_trade_id.parse = TvbRange.uint64

-- Display: Original Trade Id
nasdaq_utdf_output_utp_v1_5.original_trade_id.display = function(value)
  return "Original Trade Id: "..value
end

-- Dissect: Original Trade Id
nasdaq_utdf_output_utp_v1_5.original_trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.original_trade_id.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.original_trade_id.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.original_trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.original_trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Price

nasdaq_utdf_output_utp_v1_5.original_trade_price = {}

-- Size: Original Trade Price
nasdaq_utdf_output_utp_v1_5.original_trade_price.size = 8

-- Parse: Original Trade Price
nasdaq_utdf_output_utp_v1_5.original_trade_price.parse = TvbRange.uint64

-- Display: Original Trade Price
nasdaq_utdf_output_utp_v1_5.original_trade_price.display = function(value)
  return "Original Trade Price: "..value
end

-- Translate: Original Trade Price
nasdaq_utdf_output_utp_v1_5.original_trade_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Original Trade Price
nasdaq_utdf_output_utp_v1_5.original_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.original_trade_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.original_trade_price.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.original_trade_price.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.original_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.original_trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Through Exempt Flag

nasdaq_utdf_output_utp_v1_5.original_trade_through_exempt_flag = {}

-- Size: Original Trade Through Exempt Flag
nasdaq_utdf_output_utp_v1_5.original_trade_through_exempt_flag.size = 1

-- Parse: Original Trade Through Exempt Flag
nasdaq_utdf_output_utp_v1_5.original_trade_through_exempt_flag.parse = TvbRange.string

-- Display: Original Trade Through Exempt Flag
nasdaq_utdf_output_utp_v1_5.original_trade_through_exempt_flag.display = function(value)
  return "Original Trade Through Exempt Flag: "..value
end

-- Dissect: Original Trade Through Exempt Flag
nasdaq_utdf_output_utp_v1_5.original_trade_through_exempt_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.original_trade_through_exempt_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.original_trade_through_exempt_flag.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.original_trade_through_exempt_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.original_trade_through_exempt_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Volume

nasdaq_utdf_output_utp_v1_5.original_volume = {}

-- Size: Original Volume
nasdaq_utdf_output_utp_v1_5.original_volume.size = 4

-- Parse: Original Volume
nasdaq_utdf_output_utp_v1_5.original_volume.parse = TvbRange.uint

-- Display: Original Volume
nasdaq_utdf_output_utp_v1_5.original_volume.display = function(value)
  return "Original Volume: "..value
end

-- Dissect: Original Volume
nasdaq_utdf_output_utp_v1_5.original_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.original_volume.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.original_volume.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.original_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.original_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Price Change Indicator

nasdaq_utdf_output_utp_v1_5.participant_price_change_indicator = {}

-- Size: Participant Price Change Indicator
nasdaq_utdf_output_utp_v1_5.participant_price_change_indicator.size = 1

-- Parse: Participant Price Change Indicator
nasdaq_utdf_output_utp_v1_5.participant_price_change_indicator.parse = TvbRange.string

-- Display: Participant Price Change Indicator
nasdaq_utdf_output_utp_v1_5.participant_price_change_indicator.labels = {
  ["0"] = "Participant Price Change Indicator: No Prices Changed (0)",
  ["1"] = "Participant Price Change Indicator: Participant Last Price Changed (1)",
  ["2"] = "Participant Price Change Indicator: Participant Low Price Changed (2)",
  ["3"] = "Participant Price Change Indicator: Participant Last And Low Prices Changed (3)",
  ["4"] = "Participant Price Change Indicator: Participant High Price Changed (4)",
  ["5"] = "Participant Price Change Indicator: Participant Last And High Prices Changed (5)",
  ["6"] = "Participant Price Change Indicator: Participant High And Low Prices Changed (6)",
  ["7"] = "Participant Price Change Indicator: All Participant Prices Changed (7)",
}

nasdaq_utdf_output_utp_v1_5.participant_price_change_indicator.display = function(value)
  return nasdaq_utdf_output_utp_v1_5.participant_price_change_indicator.labels[value] or "Participant Price Change Indicator: Unknown("..value..")"
end

-- Dissect: Participant Price Change Indicator
nasdaq_utdf_output_utp_v1_5.participant_price_change_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.participant_price_change_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.participant_price_change_indicator.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.participant_price_change_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.participant_price_change_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Timestamp

nasdaq_utdf_output_utp_v1_5.participant_timestamp = {}

-- Size: Participant Timestamp
nasdaq_utdf_output_utp_v1_5.participant_timestamp.size = 8

-- Parse: Participant Timestamp
nasdaq_utdf_output_utp_v1_5.participant_timestamp.parse = TvbRange.uint64

-- Dissect: Participant Timestamp
nasdaq_utdf_output_utp_v1_5.participant_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.participant_timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.participant_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nasdaq_utdf_output_utp_v1_5.fields.participant_timestamp
  if nasdaq_utdf_output_utp_v1_5.timestamp_format == 3 then field = omi_nasdaq_utdf_output_utp_v1_5.fields.participant_timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Participant Token

nasdaq_utdf_output_utp_v1_5.participant_token = {}

-- Size: Participant Token
nasdaq_utdf_output_utp_v1_5.participant_token.size = 8

-- Parse: Participant Token
nasdaq_utdf_output_utp_v1_5.participant_token.parse = TvbRange.uint64

-- Display: Participant Token
nasdaq_utdf_output_utp_v1_5.participant_token.display = function(value)
  return "Participant Token: "..value
end

-- Dissect: Participant Token
nasdaq_utdf_output_utp_v1_5.participant_token.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.participant_token.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.participant_token.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.participant_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.participant_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reg Sho Action

nasdaq_utdf_output_utp_v1_5.reg_sho_action = {}

-- Size: Reg Sho Action
nasdaq_utdf_output_utp_v1_5.reg_sho_action.size = 1

-- Parse: Reg Sho Action
nasdaq_utdf_output_utp_v1_5.reg_sho_action.parse = TvbRange.string

-- Display: Reg Sho Action
nasdaq_utdf_output_utp_v1_5.reg_sho_action.labels = {
  ["0"] = "Reg Sho Action: No Price Test In Effect (0)",
  ["1"] = "Reg Sho Action: Reg Sho In Effect Due To An Intra Day Price Drop (1)",
  ["2"] = "Reg Sho Action: Reg Sho Restriction Remains In Effect (2)",
}

nasdaq_utdf_output_utp_v1_5.reg_sho_action.display = function(value)
  return nasdaq_utdf_output_utp_v1_5.reg_sho_action.labels[value] or "Reg Sho Action: Unknown("..value..")"
end

-- Dissect: Reg Sho Action
nasdaq_utdf_output_utp_v1_5.reg_sho_action.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.reg_sho_action.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.reg_sho_action.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.reg_sho_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.reg_sho_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size

nasdaq_utdf_output_utp_v1_5.round_lot_size = {}

-- Size: Round Lot Size
nasdaq_utdf_output_utp_v1_5.round_lot_size.size = 2

-- Parse: Round Lot Size
nasdaq_utdf_output_utp_v1_5.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
nasdaq_utdf_output_utp_v1_5.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
nasdaq_utdf_output_utp_v1_5.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.round_lot_size.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.round_lot_size.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sellers Sale Days: Seller’s Sale Days

nasdaq_utdf_output_utp_v1_5.sellers_sale_days = {}

-- Size: Sellers Sale Days
nasdaq_utdf_output_utp_v1_5.sellers_sale_days.size = 2

-- Parse: Sellers Sale Days
nasdaq_utdf_output_utp_v1_5.sellers_sale_days.parse = TvbRange.uint

-- Display: Sellers Sale Days
nasdaq_utdf_output_utp_v1_5.sellers_sale_days.display = function(value)
  return "Sellers Sale Days: "..value
end

-- Dissect: Sellers Sale Days
nasdaq_utdf_output_utp_v1_5.sellers_sale_days.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.sellers_sale_days.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.sellers_sale_days.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.sellers_sale_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.sellers_sale_days, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence Number of the first message to follow this header

nasdaq_utdf_output_utp_v1_5.sequence_number = {}

-- Size: Sequence Number
nasdaq_utdf_output_utp_v1_5.sequence_number.size = 8

-- Parse: Sequence Number
nasdaq_utdf_output_utp_v1_5.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
nasdaq_utdf_output_utp_v1_5.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_utdf_output_utp_v1_5.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.sequence_number.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session the payload relates to

nasdaq_utdf_output_utp_v1_5.session = {}

-- Size: Session
nasdaq_utdf_output_utp_v1_5.session.size = 10

-- Display: Session
nasdaq_utdf_output_utp_v1_5.session.display = function(value)
  return "Session: "..value
end

-- Dissect: Session
nasdaq_utdf_output_utp_v1_5.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.session.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utdf_output_utp_v1_5.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Threshold Indicator

nasdaq_utdf_output_utp_v1_5.short_sale_threshold_indicator = {}

-- Size: Short Sale Threshold Indicator
nasdaq_utdf_output_utp_v1_5.short_sale_threshold_indicator.size = 1

-- Parse: Short Sale Threshold Indicator
nasdaq_utdf_output_utp_v1_5.short_sale_threshold_indicator.parse = TvbRange.string

-- Display: Short Sale Threshold Indicator
nasdaq_utdf_output_utp_v1_5.short_sale_threshold_indicator.display = function(value)
  if value == "Y" then
    return "Short Sale Threshold Indicator: Issue Is Restricted (Y)"
  end
  if value == "N" then
    return "Short Sale Threshold Indicator: Issue Is Not Restricted (N)"
  end
  if value == " " then
    return "Short Sale Threshold Indicator: Not Available (<whitespace>)"
  end

  return "Short Sale Threshold Indicator: Unknown("..value..")"
end

-- Dissect: Short Sale Threshold Indicator
nasdaq_utdf_output_utp_v1_5.short_sale_threshold_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.short_sale_threshold_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.short_sale_threshold_indicator.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.short_sale_threshold_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.short_sale_threshold_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sip Timestamp

nasdaq_utdf_output_utp_v1_5.sip_timestamp = {}

-- Size: Sip Timestamp
nasdaq_utdf_output_utp_v1_5.sip_timestamp.size = 8

-- Parse: Sip Timestamp
nasdaq_utdf_output_utp_v1_5.sip_timestamp.parse = TvbRange.uint64

-- Dissect: Sip Timestamp
nasdaq_utdf_output_utp_v1_5.sip_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.sip_timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.sip_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nasdaq_utdf_output_utp_v1_5.fields.sip_timestamp
  if nasdaq_utdf_output_utp_v1_5.timestamp_format == 3 then field = omi_nasdaq_utdf_output_utp_v1_5.fields.sip_timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Sub Market Center Id

nasdaq_utdf_output_utp_v1_5.sub_market_center_id = {}

-- Size: Sub Market Center Id
nasdaq_utdf_output_utp_v1_5.sub_market_center_id.size = 1

-- Parse: Sub Market Center Id
nasdaq_utdf_output_utp_v1_5.sub_market_center_id.parse = TvbRange.string

-- Display: Sub Market Center Id
nasdaq_utdf_output_utp_v1_5.sub_market_center_id.display = function(value)
  if value == "N" then
    return "Sub Market Center Id: Nyse Trf (N)"
  end
  if value == "Q" then
    return "Sub Market Center Id: Nasdaq Trf Carteret (Q)"
  end
  if value == "B" then
    return "Sub Market Center Id: Nasdaq Trf Chicago (B)"
  end
  if value == " " then
    return "Sub Market Center Id: Finra Alternative Display Facility (<whitespace>)"
  end

  return "Sub Market Center Id: Unknown("..value..")"
end

-- Dissect: Sub Market Center Id
nasdaq_utdf_output_utp_v1_5.sub_market_center_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.sub_market_center_id.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.sub_market_center_id.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.sub_market_center_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.sub_market_center_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Long: Security Identifier

nasdaq_utdf_output_utp_v1_5.symbol_long = {}

-- Size: Symbol Long
nasdaq_utdf_output_utp_v1_5.symbol_long.size = 11

-- Display: Symbol Long
nasdaq_utdf_output_utp_v1_5.symbol_long.display = function(value)
  return "Symbol Long: "..value
end

-- Dissect: Symbol Long
nasdaq_utdf_output_utp_v1_5.symbol_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.symbol_long.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utdf_output_utp_v1_5.symbol_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.symbol_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Short: Security Identifier

nasdaq_utdf_output_utp_v1_5.symbol_short = {}

-- Size: Symbol Short
nasdaq_utdf_output_utp_v1_5.symbol_short.size = 5

-- Display: Symbol Short
nasdaq_utdf_output_utp_v1_5.symbol_short.display = function(value)
  return "Symbol Short: "..value
end

-- Dissect: Symbol Short
nasdaq_utdf_output_utp_v1_5.symbol_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.symbol_short.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utdf_output_utp_v1_5.symbol_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.symbol_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text

nasdaq_utdf_output_utp_v1_5.text = {}

-- Display: Text
nasdaq_utdf_output_utp_v1_5.text.display = function(value)
  return "Text: "..value
end

-- Dissect runtime sized field: Text
nasdaq_utdf_output_utp_v1_5.text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = nasdaq_utdf_output_utp_v1_5.text.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Text Length

nasdaq_utdf_output_utp_v1_5.text_length = {}

-- Size: Text Length
nasdaq_utdf_output_utp_v1_5.text_length.size = 2

-- Parse: Text Length
nasdaq_utdf_output_utp_v1_5.text_length.parse = TvbRange.uint

-- Display: Text Length
nasdaq_utdf_output_utp_v1_5.text_length.display = function(value)
  return "Text Length: "..value
end

-- Dissect: Text Length
nasdaq_utdf_output_utp_v1_5.text_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.text_length.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.text_length.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.text_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.text_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp Of Trade

nasdaq_utdf_output_utp_v1_5.timestamp_of_trade = {}

-- Size: Timestamp Of Trade
nasdaq_utdf_output_utp_v1_5.timestamp_of_trade.size = 8

-- Parse: Timestamp Of Trade
nasdaq_utdf_output_utp_v1_5.timestamp_of_trade.parse = TvbRange.uint64

-- Dissect: Timestamp Of Trade
nasdaq_utdf_output_utp_v1_5.timestamp_of_trade.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.timestamp_of_trade.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.timestamp_of_trade.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nasdaq_utdf_output_utp_v1_5.fields.timestamp_of_trade
  if nasdaq_utdf_output_utp_v1_5.timestamp_format == 3 then field = omi_nasdaq_utdf_output_utp_v1_5.fields.timestamp_of_trade_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Total Consolidated Volume

nasdaq_utdf_output_utp_v1_5.total_consolidated_volume = {}

-- Size: Total Consolidated Volume
nasdaq_utdf_output_utp_v1_5.total_consolidated_volume.size = 8

-- Parse: Total Consolidated Volume
nasdaq_utdf_output_utp_v1_5.total_consolidated_volume.parse = TvbRange.uint64

-- Display: Total Consolidated Volume
nasdaq_utdf_output_utp_v1_5.total_consolidated_volume.display = function(value)
  return "Total Consolidated Volume: "..value
end

-- Translate: Total Consolidated Volume
nasdaq_utdf_output_utp_v1_5.total_consolidated_volume.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Total Consolidated Volume
nasdaq_utdf_output_utp_v1_5.total_consolidated_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.total_consolidated_volume.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.total_consolidated_volume.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.total_consolidated_volume.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.total_consolidated_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.total_consolidated_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Cancellation Type

nasdaq_utdf_output_utp_v1_5.trade_cancellation_type = {}

-- Size: Trade Cancellation Type
nasdaq_utdf_output_utp_v1_5.trade_cancellation_type.size = 1

-- Parse: Trade Cancellation Type
nasdaq_utdf_output_utp_v1_5.trade_cancellation_type.parse = TvbRange.string

-- Display: Trade Cancellation Type
nasdaq_utdf_output_utp_v1_5.trade_cancellation_type.display = function(value)
  return "Trade Cancellation Type: "..value
end

-- Dissect: Trade Cancellation Type
nasdaq_utdf_output_utp_v1_5.trade_cancellation_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.trade_cancellation_type.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.trade_cancellation_type.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.trade_cancellation_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.trade_cancellation_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id

nasdaq_utdf_output_utp_v1_5.trade_id = {}

-- Size: Trade Id
nasdaq_utdf_output_utp_v1_5.trade_id.size = 8

-- Parse: Trade Id
nasdaq_utdf_output_utp_v1_5.trade_id.parse = TvbRange.uint64

-- Display: Trade Id
nasdaq_utdf_output_utp_v1_5.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
nasdaq_utdf_output_utp_v1_5.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.trade_id.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.trade_id.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Message Type

nasdaq_utdf_output_utp_v1_5.trade_message_type = {}

-- Size: Trade Message Type
nasdaq_utdf_output_utp_v1_5.trade_message_type.size = 1

-- Parse: Trade Message Type
nasdaq_utdf_output_utp_v1_5.trade_message_type.parse = TvbRange.string

-- Display: Trade Message Type
nasdaq_utdf_output_utp_v1_5.trade_message_type.display = function(value)
  return "Trade Message Type: "..value
end

-- Dissect: Trade Message Type
nasdaq_utdf_output_utp_v1_5.trade_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.trade_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.trade_message_type.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.trade_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.trade_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price

nasdaq_utdf_output_utp_v1_5.trade_price = {}

-- Size: Trade Price
nasdaq_utdf_output_utp_v1_5.trade_price.size = 8

-- Parse: Trade Price
nasdaq_utdf_output_utp_v1_5.trade_price.parse = TvbRange.uint64

-- Display: Trade Price
nasdaq_utdf_output_utp_v1_5.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
nasdaq_utdf_output_utp_v1_5.trade_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Trade Price
nasdaq_utdf_output_utp_v1_5.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.trade_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.trade_price.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.trade_price.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price Short

nasdaq_utdf_output_utp_v1_5.trade_price_short = {}

-- Size: Trade Price Short
nasdaq_utdf_output_utp_v1_5.trade_price_short.size = 2

-- Parse: Trade Price Short
nasdaq_utdf_output_utp_v1_5.trade_price_short.parse = TvbRange.uint

-- Display: Trade Price Short
nasdaq_utdf_output_utp_v1_5.trade_price_short.display = function(value)
  return "Trade Price Short: "..value
end

-- Translate: Trade Price Short
nasdaq_utdf_output_utp_v1_5.trade_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Trade Price Short
nasdaq_utdf_output_utp_v1_5.trade_price_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.trade_price_short.size
  local range = buffer(offset, length)
  local raw = nasdaq_utdf_output_utp_v1_5.trade_price_short.parse(range)
  local value = nasdaq_utdf_output_utp_v1_5.trade_price_short.translate(raw)
  local display = nasdaq_utdf_output_utp_v1_5.trade_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.trade_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Through Exempt Flag

nasdaq_utdf_output_utp_v1_5.trade_through_exempt_flag = {}

-- Size: Trade Through Exempt Flag
nasdaq_utdf_output_utp_v1_5.trade_through_exempt_flag.size = 1

-- Parse: Trade Through Exempt Flag
nasdaq_utdf_output_utp_v1_5.trade_through_exempt_flag.parse = TvbRange.string

-- Display: Trade Through Exempt Flag
nasdaq_utdf_output_utp_v1_5.trade_through_exempt_flag.display = function(value)
  return "Trade Through Exempt Flag: "..value
end

-- Dissect: Trade Through Exempt Flag
nasdaq_utdf_output_utp_v1_5.trade_through_exempt_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.trade_through_exempt_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.trade_through_exempt_flag.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.trade_through_exempt_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.trade_through_exempt_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Volume

nasdaq_utdf_output_utp_v1_5.trade_volume = {}

-- Size: Trade Volume
nasdaq_utdf_output_utp_v1_5.trade_volume.size = 4

-- Parse: Trade Volume
nasdaq_utdf_output_utp_v1_5.trade_volume.parse = TvbRange.uint

-- Display: Trade Volume
nasdaq_utdf_output_utp_v1_5.trade_volume.display = function(value)
  return "Trade Volume: "..value
end

-- Dissect: Trade Volume
nasdaq_utdf_output_utp_v1_5.trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.trade_volume.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.trade_volume.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.trade_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.trade_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Volume Short

nasdaq_utdf_output_utp_v1_5.trade_volume_short = {}

-- Size: Trade Volume Short
nasdaq_utdf_output_utp_v1_5.trade_volume_short.size = 2

-- Parse: Trade Volume Short
nasdaq_utdf_output_utp_v1_5.trade_volume_short.parse = TvbRange.uint

-- Display: Trade Volume Short
nasdaq_utdf_output_utp_v1_5.trade_volume_short.display = function(value)
  return "Trade Volume Short: "..value
end

-- Dissect: Trade Volume Short
nasdaq_utdf_output_utp_v1_5.trade_volume_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.trade_volume_short.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.trade_volume_short.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.trade_volume_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.trade_volume_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Action Code

nasdaq_utdf_output_utp_v1_5.trading_action_code = {}

-- Size: Trading Action Code
nasdaq_utdf_output_utp_v1_5.trading_action_code.size = 1

-- Parse: Trading Action Code
nasdaq_utdf_output_utp_v1_5.trading_action_code.parse = TvbRange.string

-- Display: Trading Action Code
nasdaq_utdf_output_utp_v1_5.trading_action_code.labels = {
  ["H"] = "Trading Action Code: Trading Halt (H)",
  ["Q"] = "Trading Action Code: Quotation Resumption Including After Ema (Q)",
  ["T"] = "Trading Action Code: Trading Resumption (T)",
  ["P"] = "Trading Action Code: Volatility Trading Pause (P)",
}

nasdaq_utdf_output_utp_v1_5.trading_action_code.display = function(value)
  return nasdaq_utdf_output_utp_v1_5.trading_action_code.labels[value] or "Trading Action Code: Unknown("..value..")"
end

-- Dissect: Trading Action Code
nasdaq_utdf_output_utp_v1_5.trading_action_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.trading_action_code.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.trading_action_code.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.trading_action_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.trading_action_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Action Indicator

nasdaq_utdf_output_utp_v1_5.trading_action_indicator = {}

-- Size: Trading Action Indicator
nasdaq_utdf_output_utp_v1_5.trading_action_indicator.size = 1

-- Parse: Trading Action Indicator
nasdaq_utdf_output_utp_v1_5.trading_action_indicator.parse = TvbRange.string

-- Display: Trading Action Indicator
nasdaq_utdf_output_utp_v1_5.trading_action_indicator.display = function(value)
  if value == "H" then
    return "Trading Action Indicator: Trading Halt (H)"
  end
  if value == " " then
    return "Trading Action Indicator: Regular Trading (<whitespace>)"
  end

  return "Trading Action Indicator: Unknown("..value..")"
end

-- Dissect: Trading Action Indicator
nasdaq_utdf_output_utp_v1_5.trading_action_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.trading_action_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.trading_action_indicator.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.trading_action_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.trading_action_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Action Reason: Reason for the Trading Action

nasdaq_utdf_output_utp_v1_5.trading_action_reason = {}

-- Size: Trading Action Reason
nasdaq_utdf_output_utp_v1_5.trading_action_reason.size = 6

-- Display: Trading Action Reason
nasdaq_utdf_output_utp_v1_5.trading_action_reason.display = function(value)
  return "Trading Action Reason: "..value
end

-- Dissect: Trading Action Reason
nasdaq_utdf_output_utp_v1_5.trading_action_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.trading_action_reason.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_utdf_output_utp_v1_5.trading_action_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.trading_action_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Action Sequence Number

nasdaq_utdf_output_utp_v1_5.trading_action_sequence_number = {}

-- Size: Trading Action Sequence Number
nasdaq_utdf_output_utp_v1_5.trading_action_sequence_number.size = 4

-- Parse: Trading Action Sequence Number
nasdaq_utdf_output_utp_v1_5.trading_action_sequence_number.parse = TvbRange.uint

-- Display: Trading Action Sequence Number
nasdaq_utdf_output_utp_v1_5.trading_action_sequence_number.display = function(value)
  return "Trading Action Sequence Number: "..value
end

-- Dissect: Trading Action Sequence Number
nasdaq_utdf_output_utp_v1_5.trading_action_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.trading_action_sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.trading_action_sequence_number.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.trading_action_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.trading_action_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Code identifying this message type

nasdaq_utdf_output_utp_v1_5.version = {}

-- Size: Version
nasdaq_utdf_output_utp_v1_5.version.size = 1

-- Parse: Version
nasdaq_utdf_output_utp_v1_5.version.parse = TvbRange.uint

-- Display: Version
nasdaq_utdf_output_utp_v1_5.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
nasdaq_utdf_output_utp_v1_5.version.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.version.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.version.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume Message Type

nasdaq_utdf_output_utp_v1_5.volume_message_type = {}

-- Size: Volume Message Type
nasdaq_utdf_output_utp_v1_5.volume_message_type.size = 1

-- Parse: Volume Message Type
nasdaq_utdf_output_utp_v1_5.volume_message_type.parse = TvbRange.string

-- Display: Volume Message Type
nasdaq_utdf_output_utp_v1_5.volume_message_type.display = function(value)
  return "Volume Message Type: "..value
end

-- Dissect: Volume Message Type
nasdaq_utdf_output_utp_v1_5.volume_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_utdf_output_utp_v1_5.volume_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_utdf_output_utp_v1_5.volume_message_type.parse(range)
  local display = nasdaq_utdf_output_utp_v1_5.volume_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.volume_message_type, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq Utdf Output Utp 1.5
-----------------------------------------------------------------------

-- ***********************************************************************
-- Message Info

nasdaq_utdf_output_utp_v1_5.message_info = {}

-- Size: Message Info
nasdaq_utdf_output_utp_v1_5.message_info.size =
  nasdaq_utdf_output_utp_v1_5.market_center_originator_id.size + 
  nasdaq_utdf_output_utp_v1_5.sub_market_center_id.size + 
  nasdaq_utdf_output_utp_v1_5.sip_timestamp.size + 
  nasdaq_utdf_output_utp_v1_5.participant_timestamp.size + 
  nasdaq_utdf_output_utp_v1_5.participant_token.size

-- Display: Message Info
nasdaq_utdf_output_utp_v1_5.message_info.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Info
nasdaq_utdf_output_utp_v1_5.message_info.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Center Originator Id: byte
  index, market_center_originator_id = nasdaq_utdf_output_utp_v1_5.market_center_originator_id.dissect(buffer, index, packet, parent)

  -- Sub Market Center Id: byte
  index, sub_market_center_id = nasdaq_utdf_output_utp_v1_5.sub_market_center_id.dissect(buffer, index, packet, parent)

  -- Sip Timestamp: long
  index, sip_timestamp = nasdaq_utdf_output_utp_v1_5.sip_timestamp.dissect(buffer, index, packet, parent)

  -- Participant Timestamp: long
  index, participant_timestamp = nasdaq_utdf_output_utp_v1_5.participant_timestamp.dissect(buffer, index, packet, parent)

  -- Participant Token: long
  index, participant_token = nasdaq_utdf_output_utp_v1_5.participant_token.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Info
nasdaq_utdf_output_utp_v1_5.message_info.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.message_info, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.message_info.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.message_info.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.message_info.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Consolidated Last Sale Eligibility: The End of Consolidated Last Sale Eligibility control
-- message signals the closing of the trade-reporting window for consolidated last sale calculation
-- eligibility

nasdaq_utdf_output_utp_v1_5.end_of_consolidated_last_sale_eligibility = {}

-- Size: End Of Consolidated Last Sale Eligibility
nasdaq_utdf_output_utp_v1_5.end_of_consolidated_last_sale_eligibility.size =
  nasdaq_utdf_output_utp_v1_5.message_info.size

-- Display: End Of Consolidated Last Sale Eligibility
nasdaq_utdf_output_utp_v1_5.end_of_consolidated_last_sale_eligibility.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Consolidated Last Sale Eligibility
nasdaq_utdf_output_utp_v1_5.end_of_consolidated_last_sale_eligibility.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Consolidated Last Sale Eligibility
nasdaq_utdf_output_utp_v1_5.end_of_consolidated_last_sale_eligibility.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.end_of_consolidated_last_sale_eligibility, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.end_of_consolidated_last_sale_eligibility.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.end_of_consolidated_last_sale_eligibility.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.end_of_consolidated_last_sale_eligibility.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Trade Reporting Message: The End of Trade Reporting Control Message signals that SIP has
-- completed its trade entry eligibility and that no further data will be accepted by the UTP SIP
-- for the market session

nasdaq_utdf_output_utp_v1_5.end_of_trade_reporting_message = {}

-- Size: End Of Trade Reporting Message
nasdaq_utdf_output_utp_v1_5.end_of_trade_reporting_message.size =
  nasdaq_utdf_output_utp_v1_5.message_info.size

-- Display: End Of Trade Reporting Message
nasdaq_utdf_output_utp_v1_5.end_of_trade_reporting_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Trade Reporting Message
nasdaq_utdf_output_utp_v1_5.end_of_trade_reporting_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Trade Reporting Message
nasdaq_utdf_output_utp_v1_5.end_of_trade_reporting_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.end_of_trade_reporting_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.end_of_trade_reporting_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.end_of_trade_reporting_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.end_of_trade_reporting_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Transmissions Message: The End of Transmissions Message signals that there will be no
-- further transmissions of data sent through the UTP SIP line

nasdaq_utdf_output_utp_v1_5.end_of_transmissions_message = {}

-- Size: End Of Transmissions Message
nasdaq_utdf_output_utp_v1_5.end_of_transmissions_message.size =
  nasdaq_utdf_output_utp_v1_5.message_info.size

-- Display: End Of Transmissions Message
nasdaq_utdf_output_utp_v1_5.end_of_transmissions_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Transmissions Message
nasdaq_utdf_output_utp_v1_5.end_of_transmissions_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Transmissions Message
nasdaq_utdf_output_utp_v1_5.end_of_transmissions_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.end_of_transmissions_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.end_of_transmissions_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.end_of_transmissions_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.end_of_transmissions_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Session Close Message: The Session Close Control Message signals the closing of market
-- systems for the session indicated in the Message Header

nasdaq_utdf_output_utp_v1_5.market_session_close_message = {}

-- Size: Market Session Close Message
nasdaq_utdf_output_utp_v1_5.market_session_close_message.size =
  nasdaq_utdf_output_utp_v1_5.message_info.size

-- Display: Market Session Close Message
nasdaq_utdf_output_utp_v1_5.market_session_close_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Session Close Message
nasdaq_utdf_output_utp_v1_5.market_session_close_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Session Close Message
nasdaq_utdf_output_utp_v1_5.market_session_close_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.market_session_close_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.market_session_close_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.market_session_close_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.market_session_close_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Session Open Message: The Market Session Open Control Message signifies the opening of
-- market systems for the session indicated in the Message Header

nasdaq_utdf_output_utp_v1_5.market_session_open_message = {}

-- Size: Market Session Open Message
nasdaq_utdf_output_utp_v1_5.market_session_open_message.size =
  nasdaq_utdf_output_utp_v1_5.message_info.size

-- Display: Market Session Open Message
nasdaq_utdf_output_utp_v1_5.market_session_open_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Session Open Message
nasdaq_utdf_output_utp_v1_5.market_session_open_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Session Open Message
nasdaq_utdf_output_utp_v1_5.market_session_open_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.market_session_open_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.market_session_open_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.market_session_open_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.market_session_open_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Day Message: The End of Day control message signals the end of active message
-- dissemination for the UTP SIP operational cycle

nasdaq_utdf_output_utp_v1_5.end_of_day_message = {}

-- Size: End Of Day Message
nasdaq_utdf_output_utp_v1_5.end_of_day_message.size =
  nasdaq_utdf_output_utp_v1_5.message_info.size

-- Display: End Of Day Message
nasdaq_utdf_output_utp_v1_5.end_of_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Day Message
nasdaq_utdf_output_utp_v1_5.end_of_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Day Message
nasdaq_utdf_output_utp_v1_5.end_of_day_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.end_of_day_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.end_of_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.end_of_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.end_of_day_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Start Of Day Message: The Start of Day control message signifies the beginning of each
-- operational cycle for SIP Processing

nasdaq_utdf_output_utp_v1_5.start_of_day_message = {}

-- Size: Start Of Day Message
nasdaq_utdf_output_utp_v1_5.start_of_day_message.size =
  nasdaq_utdf_output_utp_v1_5.message_info.size

-- Display: Start Of Day Message
nasdaq_utdf_output_utp_v1_5.start_of_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Day Message
nasdaq_utdf_output_utp_v1_5.start_of_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Day Message
nasdaq_utdf_output_utp_v1_5.start_of_day_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.start_of_day_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.start_of_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.start_of_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.start_of_day_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Control Message Payload: Branch

nasdaq_utdf_output_utp_v1_5.control_message_payload = {}

-- Dispatch: Control Message Payload
nasdaq_utdf_output_utp_v1_5.control_message_payload.dispatch = {
  ["I"] = nasdaq_utdf_output_utp_v1_5.start_of_day_message.dissect,
  ["J"] = nasdaq_utdf_output_utp_v1_5.end_of_day_message.dissect,
  ["O"] = nasdaq_utdf_output_utp_v1_5.market_session_open_message.dissect,
  ["C"] = nasdaq_utdf_output_utp_v1_5.market_session_close_message.dissect,
  ["Z"] = nasdaq_utdf_output_utp_v1_5.end_of_transmissions_message.dissect,
  ["X"] = nasdaq_utdf_output_utp_v1_5.end_of_trade_reporting_message.dissect,
  ["S"] = nasdaq_utdf_output_utp_v1_5.end_of_consolidated_last_sale_eligibility.dissect,
}

-- Dissect: Control Message Payload
nasdaq_utdf_output_utp_v1_5.control_message_payload.dissect = function(buffer, offset, packet, parent, control_message_type)
  local dissect = nasdaq_utdf_output_utp_v1_5.control_message_payload.dispatch[control_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Control Message: Control Messages

nasdaq_utdf_output_utp_v1_5.control_message = {}

-- Calculate size of: Control Message
nasdaq_utdf_output_utp_v1_5.control_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utdf_output_utp_v1_5.control_message_type.size

  -- Calculate runtime size of Control Message Payload field
  local control_message_payload_offset = offset + index
  local control_message_payload_type = buffer(control_message_payload_offset - 1, 1):string()
  index = index + nasdaq_utdf_output_utp_v1_5.control_message_payload.size(buffer, control_message_payload_offset, control_message_payload_type)

  return index
end

-- Display: Control Message
nasdaq_utdf_output_utp_v1_5.control_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Control Message
nasdaq_utdf_output_utp_v1_5.control_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Control Message Type: 1 Byte Ascii String
  index, control_message_type = nasdaq_utdf_output_utp_v1_5.control_message_type.dissect(buffer, index, packet, parent)

  -- Control Message Payload: Runtime Type with 7 branches
  index = nasdaq_utdf_output_utp_v1_5.control_message_payload.dissect(buffer, index, packet, parent, control_message_type)

  return index
end

-- Dissect: Control Message
nasdaq_utdf_output_utp_v1_5.control_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.control_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.control_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.control_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.control_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Center Volume Attachment

nasdaq_utdf_output_utp_v1_5.market_center_volume_attachment = {}

-- Size: Market Center Volume Attachment
nasdaq_utdf_output_utp_v1_5.market_center_volume_attachment.size =
  nasdaq_utdf_output_utp_v1_5.market_center_identifier.size + 
  nasdaq_utdf_output_utp_v1_5.current_market_center_volume.size

-- Display: Market Center Volume Attachment
nasdaq_utdf_output_utp_v1_5.market_center_volume_attachment.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Center Volume Attachment
nasdaq_utdf_output_utp_v1_5.market_center_volume_attachment.fields = function(buffer, offset, packet, parent, market_center_volume_attachment_index)
  local index = offset

  -- Implicit Market Center Volume Attachment Index
  if market_center_volume_attachment_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.market_center_volume_attachment_index, market_center_volume_attachment_index)
    tree.set_generated(iteration)
  end

  -- Market Center Identifier: byte
  index, market_center_identifier = nasdaq_utdf_output_utp_v1_5.market_center_identifier.dissect(buffer, index, packet, parent)

  -- Current Market Center Volume: long
  index, current_market_center_volume = nasdaq_utdf_output_utp_v1_5.current_market_center_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Center Volume Attachment
nasdaq_utdf_output_utp_v1_5.market_center_volume_attachment.dissect = function(buffer, offset, packet, parent, market_center_volume_attachment_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.market_center_volume_attachment, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.market_center_volume_attachment.fields(buffer, offset, packet, parent, market_center_volume_attachment_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.market_center_volume_attachment.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.market_center_volume_attachment.fields(buffer, offset, packet, parent, market_center_volume_attachment_index)
  end
end

-- ***********************************************************************
-- Total Consolidated And Market Center Volume Message: The Total Consolidated Market Center Volume
-- message will be used to relay intraday values for the current total cumulative consolidated share
-- volume and each active market center current cumulative volume activity as reported by all UTP
-- participants in all NASDAQ issues

nasdaq_utdf_output_utp_v1_5.total_consolidated_and_market_center_volume_message = {}

-- Calculate size of: Total Consolidated And Market Center Volume Message
nasdaq_utdf_output_utp_v1_5.total_consolidated_and_market_center_volume_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utdf_output_utp_v1_5.message_info.size

  index = index + nasdaq_utdf_output_utp_v1_5.total_consolidated_volume.size

  index = index + nasdaq_utdf_output_utp_v1_5.number_of_market_center_volumes.size

  -- Calculate field size from count
  local market_center_volume_attachment_count = buffer(offset + index - 2, 2):uint()
  index = index + market_center_volume_attachment_count * 9

  return index
end

-- Display: Total Consolidated And Market Center Volume Message
nasdaq_utdf_output_utp_v1_5.total_consolidated_and_market_center_volume_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Total Consolidated And Market Center Volume Message
nasdaq_utdf_output_utp_v1_5.total_consolidated_and_market_center_volume_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  -- Total Consolidated Volume: long
  index, total_consolidated_volume = nasdaq_utdf_output_utp_v1_5.total_consolidated_volume.dissect(buffer, index, packet, parent)

  -- Number Of Market Center Volumes: short
  index, number_of_market_center_volumes = nasdaq_utdf_output_utp_v1_5.number_of_market_center_volumes.dissect(buffer, index, packet, parent)

  -- Repeating: Market Center Volume Attachment
  for market_center_volume_attachment_index = 1, number_of_market_center_volumes do
    index, market_center_volume_attachment = nasdaq_utdf_output_utp_v1_5.market_center_volume_attachment.dissect(buffer, index, packet, parent, market_center_volume_attachment_index)
  end

  return index
end

-- Dissect: Total Consolidated And Market Center Volume Message
nasdaq_utdf_output_utp_v1_5.total_consolidated_and_market_center_volume_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.total_consolidated_and_market_center_volume_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.total_consolidated_and_market_center_volume_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.total_consolidated_and_market_center_volume_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.total_consolidated_and_market_center_volume_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Volume Message Payload: Branch

nasdaq_utdf_output_utp_v1_5.volume_message_payload = {}

-- Dispatch: Volume Message Payload
nasdaq_utdf_output_utp_v1_5.volume_message_payload.dispatch = {
  ["M"] = nasdaq_utdf_output_utp_v1_5.total_consolidated_and_market_center_volume_message.dissect,
}

-- Dissect: Volume Message Payload
nasdaq_utdf_output_utp_v1_5.volume_message_payload.dissect = function(buffer, offset, packet, parent, volume_message_type)
  local dissect = nasdaq_utdf_output_utp_v1_5.volume_message_payload.dispatch[volume_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Volume Message: Volume Messages

nasdaq_utdf_output_utp_v1_5.volume_message = {}

-- Calculate size of: Volume Message
nasdaq_utdf_output_utp_v1_5.volume_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utdf_output_utp_v1_5.volume_message_type.size

  -- Calculate runtime size of Volume Message Payload field
  local volume_message_payload_offset = offset + index
  local volume_message_payload_type = buffer(volume_message_payload_offset - 1, 1):string()
  index = index + nasdaq_utdf_output_utp_v1_5.volume_message_payload.size(buffer, volume_message_payload_offset, volume_message_payload_type)

  return index
end

-- Display: Volume Message
nasdaq_utdf_output_utp_v1_5.volume_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Volume Message
nasdaq_utdf_output_utp_v1_5.volume_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Volume Message Type: 1 Byte Ascii String
  index, volume_message_type = nasdaq_utdf_output_utp_v1_5.volume_message_type.dissect(buffer, index, packet, parent)

  -- Volume Message Payload: Runtime Type with 1 branches
  index = nasdaq_utdf_output_utp_v1_5.volume_message_payload.dissect(buffer, index, packet, parent, volume_message_type)

  return index
end

-- Dissect: Volume Message
nasdaq_utdf_output_utp_v1_5.volume_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.volume_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.volume_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.volume_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.volume_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Center Closing Price And Volume Summary

nasdaq_utdf_output_utp_v1_5.market_center_closing_price_and_volume_summary = {}

-- Size: Market Center Closing Price And Volume Summary
nasdaq_utdf_output_utp_v1_5.market_center_closing_price_and_volume_summary.size =
  nasdaq_utdf_output_utp_v1_5.market_center_identifier.size + 
  nasdaq_utdf_output_utp_v1_5.market_center_closing_price.size + 
  nasdaq_utdf_output_utp_v1_5.market_center_volume.size + 
  nasdaq_utdf_output_utp_v1_5.market_center_close_indicator.size + 
  nasdaq_utdf_output_utp_v1_5.market_participant_high_price.size + 
  nasdaq_utdf_output_utp_v1_5.market_participant_low_price.size

-- Display: Market Center Closing Price And Volume Summary
nasdaq_utdf_output_utp_v1_5.market_center_closing_price_and_volume_summary.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Center Closing Price And Volume Summary
nasdaq_utdf_output_utp_v1_5.market_center_closing_price_and_volume_summary.fields = function(buffer, offset, packet, parent, market_center_closing_price_and_volume_summary_index)
  local index = offset

  -- Implicit Market Center Closing Price And Volume Summary Index
  if market_center_closing_price_and_volume_summary_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.market_center_closing_price_and_volume_summary_index, market_center_closing_price_and_volume_summary_index)
    tree.set_generated(iteration)
  end

  -- Market Center Identifier: byte
  index, market_center_identifier = nasdaq_utdf_output_utp_v1_5.market_center_identifier.dissect(buffer, index, packet, parent)

  -- Market Center Closing Price: long
  index, market_center_closing_price = nasdaq_utdf_output_utp_v1_5.market_center_closing_price.dissect(buffer, index, packet, parent)

  -- Market Center Volume: long
  index, market_center_volume = nasdaq_utdf_output_utp_v1_5.market_center_volume.dissect(buffer, index, packet, parent)

  -- Market Center Close Indicator: byte
  index, market_center_close_indicator = nasdaq_utdf_output_utp_v1_5.market_center_close_indicator.dissect(buffer, index, packet, parent)

  -- Market Participant High Price: long
  index, market_participant_high_price = nasdaq_utdf_output_utp_v1_5.market_participant_high_price.dissect(buffer, index, packet, parent)

  -- Market Participant Low Price: long
  index, market_participant_low_price = nasdaq_utdf_output_utp_v1_5.market_participant_low_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Center Closing Price And Volume Summary
nasdaq_utdf_output_utp_v1_5.market_center_closing_price_and_volume_summary.dissect = function(buffer, offset, packet, parent, market_center_closing_price_and_volume_summary_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.market_center_closing_price_and_volume_summary, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.market_center_closing_price_and_volume_summary.fields(buffer, offset, packet, parent, market_center_closing_price_and_volume_summary_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.market_center_closing_price_and_volume_summary.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.market_center_closing_price_and_volume_summary.fields(buffer, offset, packet, parent, market_center_closing_price_and_volume_summary_index)
  end
end

-- ***********************************************************************
-- Closing Trade Summary Report Message: The Closing Trade Summary Report will be disseminated three
-- times daily

nasdaq_utdf_output_utp_v1_5.closing_trade_summary_report_message = {}

-- Calculate size of: Closing Trade Summary Report Message
nasdaq_utdf_output_utp_v1_5.closing_trade_summary_report_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utdf_output_utp_v1_5.message_info.size

  index = index + nasdaq_utdf_output_utp_v1_5.symbol_long.size

  index = index + nasdaq_utdf_output_utp_v1_5.daily_consolidated_high_price.size

  index = index + nasdaq_utdf_output_utp_v1_5.daily_consolidated_low_price.size

  index = index + nasdaq_utdf_output_utp_v1_5.daily_consolidated_closing_price.size

  index = index + nasdaq_utdf_output_utp_v1_5.market_center_originator_id.size

  index = index + nasdaq_utdf_output_utp_v1_5.consolidated_volume.size

  index = index + nasdaq_utdf_output_utp_v1_5.trading_action_indicator.size

  index = index + nasdaq_utdf_output_utp_v1_5.number_of_market_center_summaries.size

  -- Calculate field size from count
  local market_center_closing_price_and_volume_summary_count = buffer(offset + index - 2, 2):uint()
  index = index + market_center_closing_price_and_volume_summary_count * 34

  return index
end

-- Display: Closing Trade Summary Report Message
nasdaq_utdf_output_utp_v1_5.closing_trade_summary_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Closing Trade Summary Report Message
nasdaq_utdf_output_utp_v1_5.closing_trade_summary_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utdf_output_utp_v1_5.symbol_long.dissect(buffer, index, packet, parent)

  -- Daily Consolidated High Price: long
  index, daily_consolidated_high_price = nasdaq_utdf_output_utp_v1_5.daily_consolidated_high_price.dissect(buffer, index, packet, parent)

  -- Daily Consolidated Low Price: long
  index, daily_consolidated_low_price = nasdaq_utdf_output_utp_v1_5.daily_consolidated_low_price.dissect(buffer, index, packet, parent)

  -- Daily Consolidated Closing Price: long
  index, daily_consolidated_closing_price = nasdaq_utdf_output_utp_v1_5.daily_consolidated_closing_price.dissect(buffer, index, packet, parent)

  -- Market Center Originator Id: byte
  index, market_center_originator_id = nasdaq_utdf_output_utp_v1_5.market_center_originator_id.dissect(buffer, index, packet, parent)

  -- Consolidated Volume: long
  index, consolidated_volume = nasdaq_utdf_output_utp_v1_5.consolidated_volume.dissect(buffer, index, packet, parent)

  -- Trading Action Indicator: byte
  index, trading_action_indicator = nasdaq_utdf_output_utp_v1_5.trading_action_indicator.dissect(buffer, index, packet, parent)

  -- Number Of Market Center Summaries: short
  index, number_of_market_center_summaries = nasdaq_utdf_output_utp_v1_5.number_of_market_center_summaries.dissect(buffer, index, packet, parent)

  -- Repeating: Market Center Closing Price And Volume Summary
  for market_center_closing_price_and_volume_summary_index = 1, number_of_market_center_summaries do
    index, market_center_closing_price_and_volume_summary = nasdaq_utdf_output_utp_v1_5.market_center_closing_price_and_volume_summary.dissect(buffer, index, packet, parent, market_center_closing_price_and_volume_summary_index)
  end

  return index
end

-- Dissect: Closing Trade Summary Report Message
nasdaq_utdf_output_utp_v1_5.closing_trade_summary_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.closing_trade_summary_report_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.closing_trade_summary_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.closing_trade_summary_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.closing_trade_summary_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Collar Message: Primary markets using an automated reopening will calculate new Auction
-- Collars, in compliance with rules around prices for re-opening, when applicable and publish this
-- new Auction Collar Message

nasdaq_utdf_output_utp_v1_5.auction_collar_message = {}

-- Size: Auction Collar Message
nasdaq_utdf_output_utp_v1_5.auction_collar_message.size =
  nasdaq_utdf_output_utp_v1_5.message_info.size + 
  nasdaq_utdf_output_utp_v1_5.symbol_long.size + 
  nasdaq_utdf_output_utp_v1_5.trading_action_sequence_number.size + 
  nasdaq_utdf_output_utp_v1_5.collar_reference_price.size + 
  nasdaq_utdf_output_utp_v1_5.collar_up_price.size + 
  nasdaq_utdf_output_utp_v1_5.collar_down_price.size + 
  nasdaq_utdf_output_utp_v1_5.collar_extension_indicator.size

-- Display: Auction Collar Message
nasdaq_utdf_output_utp_v1_5.auction_collar_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Collar Message
nasdaq_utdf_output_utp_v1_5.auction_collar_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utdf_output_utp_v1_5.symbol_long.dissect(buffer, index, packet, parent)

  -- Trading Action Sequence Number: int
  index, trading_action_sequence_number = nasdaq_utdf_output_utp_v1_5.trading_action_sequence_number.dissect(buffer, index, packet, parent)

  -- Collar Reference Price: long
  index, collar_reference_price = nasdaq_utdf_output_utp_v1_5.collar_reference_price.dissect(buffer, index, packet, parent)

  -- Collar Up Price: long
  index, collar_up_price = nasdaq_utdf_output_utp_v1_5.collar_up_price.dissect(buffer, index, packet, parent)

  -- Collar Down Price: long
  index, collar_down_price = nasdaq_utdf_output_utp_v1_5.collar_down_price.dissect(buffer, index, packet, parent)

  -- Collar Extension Indicator: byte
  index, collar_extension_indicator = nasdaq_utdf_output_utp_v1_5.collar_extension_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Collar Message
nasdaq_utdf_output_utp_v1_5.auction_collar_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.auction_collar_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.auction_collar_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.auction_collar_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.auction_collar_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Wide Circuit Breaker Status Message: A Market Wide Circuit Breaker (MWCB) Status message
-- will inform participants and the UTP data recipients when a MWCB has breached one of the
-- established levels.

nasdaq_utdf_output_utp_v1_5.market_wide_circuit_breaker_status_message = {}

-- Size: Market Wide Circuit Breaker Status Message
nasdaq_utdf_output_utp_v1_5.market_wide_circuit_breaker_status_message.size =
  nasdaq_utdf_output_utp_v1_5.message_info.size + 
  nasdaq_utdf_output_utp_v1_5.mwcb_status_level_indicator.size

-- Display: Market Wide Circuit Breaker Status Message
nasdaq_utdf_output_utp_v1_5.market_wide_circuit_breaker_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Wide Circuit Breaker Status Message
nasdaq_utdf_output_utp_v1_5.market_wide_circuit_breaker_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  -- Mwcb Status Level Indicator: byte
  index, mwcb_status_level_indicator = nasdaq_utdf_output_utp_v1_5.mwcb_status_level_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Wide Circuit Breaker Status Message
nasdaq_utdf_output_utp_v1_5.market_wide_circuit_breaker_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.market_wide_circuit_breaker_status_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.market_wide_circuit_breaker_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.market_wide_circuit_breaker_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.market_wide_circuit_breaker_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Wide Circuit Breaker Decline Level Message: A Market Wide Circuit Breaker (MWCB) Level
-- message will inform participants and the UTP data recipients what the daily MWCB breach points
-- are set to for the current trading day

nasdaq_utdf_output_utp_v1_5.market_wide_circuit_breaker_decline_level_message = {}

-- Size: Market Wide Circuit Breaker Decline Level Message
nasdaq_utdf_output_utp_v1_5.market_wide_circuit_breaker_decline_level_message.size =
  nasdaq_utdf_output_utp_v1_5.message_info.size + 
  nasdaq_utdf_output_utp_v1_5.mwcb_level_1.size + 
  nasdaq_utdf_output_utp_v1_5.mwcb_level_2.size + 
  nasdaq_utdf_output_utp_v1_5.mwcb_level_3.size

-- Display: Market Wide Circuit Breaker Decline Level Message
nasdaq_utdf_output_utp_v1_5.market_wide_circuit_breaker_decline_level_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Wide Circuit Breaker Decline Level Message
nasdaq_utdf_output_utp_v1_5.market_wide_circuit_breaker_decline_level_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  -- Mwcb Level 1: long
  index, mwcb_level_1 = nasdaq_utdf_output_utp_v1_5.mwcb_level_1.dissect(buffer, index, packet, parent)

  -- Mwcb Level 2: long
  index, mwcb_level_2 = nasdaq_utdf_output_utp_v1_5.mwcb_level_2.dissect(buffer, index, packet, parent)

  -- Mwcb Level 3: long
  index, mwcb_level_3 = nasdaq_utdf_output_utp_v1_5.mwcb_level_3.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Wide Circuit Breaker Decline Level Message
nasdaq_utdf_output_utp_v1_5.market_wide_circuit_breaker_decline_level_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.market_wide_circuit_breaker_decline_level_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.market_wide_circuit_breaker_decline_level_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.market_wide_circuit_breaker_decline_level_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.market_wide_circuit_breaker_decline_level_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Limit Up Limit Down Price Band Message: Designed to prevent trades in individual NMS Stocks from
-- occurring outside of specified Upper and Lower Limit Price Bands

nasdaq_utdf_output_utp_v1_5.limit_up_limit_down_price_band_message = {}

-- Size: Limit Up Limit Down Price Band Message
nasdaq_utdf_output_utp_v1_5.limit_up_limit_down_price_band_message.size =
  nasdaq_utdf_output_utp_v1_5.message_info.size + 
  nasdaq_utdf_output_utp_v1_5.symbol_long.size + 
  nasdaq_utdf_output_utp_v1_5.luld_price_band_indicator.size + 
  nasdaq_utdf_output_utp_v1_5.luld_timestamp.size + 
  nasdaq_utdf_output_utp_v1_5.limit_down_price.size + 
  nasdaq_utdf_output_utp_v1_5.limit_up_price.size

-- Display: Limit Up Limit Down Price Band Message
nasdaq_utdf_output_utp_v1_5.limit_up_limit_down_price_band_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Limit Up Limit Down Price Band Message
nasdaq_utdf_output_utp_v1_5.limit_up_limit_down_price_band_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utdf_output_utp_v1_5.symbol_long.dissect(buffer, index, packet, parent)

  -- Luld Price Band Indicator: byte
  index, luld_price_band_indicator = nasdaq_utdf_output_utp_v1_5.luld_price_band_indicator.dissect(buffer, index, packet, parent)

  -- Luld Timestamp: long
  index, luld_timestamp = nasdaq_utdf_output_utp_v1_5.luld_timestamp.dissect(buffer, index, packet, parent)

  -- Limit Down Price: long
  index, limit_down_price = nasdaq_utdf_output_utp_v1_5.limit_down_price.dissect(buffer, index, packet, parent)

  -- Limit Up Price: long
  index, limit_up_price = nasdaq_utdf_output_utp_v1_5.limit_up_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Limit Up Limit Down Price Band Message
nasdaq_utdf_output_utp_v1_5.limit_up_limit_down_price_band_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.limit_up_limit_down_price_band_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.limit_up_limit_down_price_band_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.limit_up_limit_down_price_band_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.limit_up_limit_down_price_band_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Regulation Sho Short Sale Price Test Restricted Indicator Message: Used to disseminate quotation
-- data for NASDAQ listed securities

nasdaq_utdf_output_utp_v1_5.regulation_sho_short_sale_price_test_restricted_indicator_message = {}

-- Size: Regulation Sho Short Sale Price Test Restricted Indicator Message
nasdaq_utdf_output_utp_v1_5.regulation_sho_short_sale_price_test_restricted_indicator_message.size =
  nasdaq_utdf_output_utp_v1_5.message_info.size + 
  nasdaq_utdf_output_utp_v1_5.symbol_short.size + 
  nasdaq_utdf_output_utp_v1_5.reg_sho_action.size

-- Display: Regulation Sho Short Sale Price Test Restricted Indicator Message
nasdaq_utdf_output_utp_v1_5.regulation_sho_short_sale_price_test_restricted_indicator_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Regulation Sho Short Sale Price Test Restricted Indicator Message
nasdaq_utdf_output_utp_v1_5.regulation_sho_short_sale_price_test_restricted_indicator_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  -- Symbol Short: byte[]
  index, symbol_short = nasdaq_utdf_output_utp_v1_5.symbol_short.dissect(buffer, index, packet, parent)

  -- Reg Sho Action: byte
  index, reg_sho_action = nasdaq_utdf_output_utp_v1_5.reg_sho_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Regulation Sho Short Sale Price Test Restricted Indicator Message
nasdaq_utdf_output_utp_v1_5.regulation_sho_short_sale_price_test_restricted_indicator_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.regulation_sho_short_sale_price_test_restricted_indicator_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.regulation_sho_short_sale_price_test_restricted_indicator_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.regulation_sho_short_sale_price_test_restricted_indicator_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.regulation_sho_short_sale_price_test_restricted_indicator_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Issue Symbol Directory Message: General Administrative

nasdaq_utdf_output_utp_v1_5.issue_symbol_directory_message = {}

-- Size: Issue Symbol Directory Message
nasdaq_utdf_output_utp_v1_5.issue_symbol_directory_message.size =
  nasdaq_utdf_output_utp_v1_5.message_info.size + 
  nasdaq_utdf_output_utp_v1_5.symbol_long.size + 
  nasdaq_utdf_output_utp_v1_5.old_symbol.size + 
  nasdaq_utdf_output_utp_v1_5.issue_name.size + 
  nasdaq_utdf_output_utp_v1_5.issue_type.size + 
  nasdaq_utdf_output_utp_v1_5.issue_subtype.size + 
  nasdaq_utdf_output_utp_v1_5.market_tier.size + 
  nasdaq_utdf_output_utp_v1_5.authenticity.size + 
  nasdaq_utdf_output_utp_v1_5.short_sale_threshold_indicator.size + 
  nasdaq_utdf_output_utp_v1_5.round_lot_size.size + 
  nasdaq_utdf_output_utp_v1_5.financial_status_indicator.size

-- Display: Issue Symbol Directory Message
nasdaq_utdf_output_utp_v1_5.issue_symbol_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Issue Symbol Directory Message
nasdaq_utdf_output_utp_v1_5.issue_symbol_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utdf_output_utp_v1_5.symbol_long.dissect(buffer, index, packet, parent)

  -- Old Symbol: byte[]
  index, old_symbol = nasdaq_utdf_output_utp_v1_5.old_symbol.dissect(buffer, index, packet, parent)

  -- Issue Name: byte[]
  index, issue_name = nasdaq_utdf_output_utp_v1_5.issue_name.dissect(buffer, index, packet, parent)

  -- Issue Type: byte
  index, issue_type = nasdaq_utdf_output_utp_v1_5.issue_type.dissect(buffer, index, packet, parent)

  -- Issue Subtype: byte[]
  index, issue_subtype = nasdaq_utdf_output_utp_v1_5.issue_subtype.dissect(buffer, index, packet, parent)

  -- Market Tier: byte
  index, market_tier = nasdaq_utdf_output_utp_v1_5.market_tier.dissect(buffer, index, packet, parent)

  -- Authenticity: byte
  index, authenticity = nasdaq_utdf_output_utp_v1_5.authenticity.dissect(buffer, index, packet, parent)

  -- Short Sale Threshold Indicator: byte
  index, short_sale_threshold_indicator = nasdaq_utdf_output_utp_v1_5.short_sale_threshold_indicator.dissect(buffer, index, packet, parent)

  -- Round Lot Size: short
  index, round_lot_size = nasdaq_utdf_output_utp_v1_5.round_lot_size.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: byte
  index, financial_status_indicator = nasdaq_utdf_output_utp_v1_5.financial_status_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Issue Symbol Directory Message
nasdaq_utdf_output_utp_v1_5.issue_symbol_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.issue_symbol_directory_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.issue_symbol_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.issue_symbol_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.issue_symbol_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Center Trading Action Message: This fixed format message will inform UTP data feed
-- subscribers of when a UTP participant invokes or releases a market center-specific trading halt
-- for a NASDAQ-listed security.

nasdaq_utdf_output_utp_v1_5.market_center_trading_action_message = {}

-- Size: Market Center Trading Action Message
nasdaq_utdf_output_utp_v1_5.market_center_trading_action_message.size =
  nasdaq_utdf_output_utp_v1_5.message_info.size + 
  nasdaq_utdf_output_utp_v1_5.symbol_long.size + 
  nasdaq_utdf_output_utp_v1_5.trading_action_code.size + 
  nasdaq_utdf_output_utp_v1_5.action_timestamp.size + 
  nasdaq_utdf_output_utp_v1_5.market_center_identifier.size

-- Display: Market Center Trading Action Message
nasdaq_utdf_output_utp_v1_5.market_center_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Center Trading Action Message
nasdaq_utdf_output_utp_v1_5.market_center_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utdf_output_utp_v1_5.symbol_long.dissect(buffer, index, packet, parent)

  -- Trading Action Code: byte
  index, trading_action_code = nasdaq_utdf_output_utp_v1_5.trading_action_code.dissect(buffer, index, packet, parent)

  -- Action Timestamp: long
  index, action_timestamp = nasdaq_utdf_output_utp_v1_5.action_timestamp.dissect(buffer, index, packet, parent)

  -- Market Center Identifier: byte
  index, market_center_identifier = nasdaq_utdf_output_utp_v1_5.market_center_identifier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Center Trading Action Message
nasdaq_utdf_output_utp_v1_5.market_center_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.market_center_trading_action_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.market_center_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.market_center_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.market_center_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cross Sro Trading Action Message: This fixed format message will be used to inform subscribers of
-- trading actions – such as halts, pauses, quotation resumptions and trading resumptions

nasdaq_utdf_output_utp_v1_5.cross_sro_trading_action_message = {}

-- Size: Cross Sro Trading Action Message
nasdaq_utdf_output_utp_v1_5.cross_sro_trading_action_message.size =
  nasdaq_utdf_output_utp_v1_5.message_info.size + 
  nasdaq_utdf_output_utp_v1_5.symbol_long.size + 
  nasdaq_utdf_output_utp_v1_5.trading_action_code.size + 
  nasdaq_utdf_output_utp_v1_5.trading_action_sequence_number.size + 
  nasdaq_utdf_output_utp_v1_5.action_timestamp.size + 
  nasdaq_utdf_output_utp_v1_5.trading_action_reason.size

-- Display: Cross Sro Trading Action Message
nasdaq_utdf_output_utp_v1_5.cross_sro_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cross Sro Trading Action Message
nasdaq_utdf_output_utp_v1_5.cross_sro_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utdf_output_utp_v1_5.symbol_long.dissect(buffer, index, packet, parent)

  -- Trading Action Code: byte
  index, trading_action_code = nasdaq_utdf_output_utp_v1_5.trading_action_code.dissect(buffer, index, packet, parent)

  -- Trading Action Sequence Number: int
  index, trading_action_sequence_number = nasdaq_utdf_output_utp_v1_5.trading_action_sequence_number.dissect(buffer, index, packet, parent)

  -- Action Timestamp: long
  index, action_timestamp = nasdaq_utdf_output_utp_v1_5.action_timestamp.dissect(buffer, index, packet, parent)

  -- Trading Action Reason: byte[]
  index, trading_action_reason = nasdaq_utdf_output_utp_v1_5.trading_action_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cross Sro Trading Action Message
nasdaq_utdf_output_utp_v1_5.cross_sro_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.cross_sro_trading_action_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.cross_sro_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.cross_sro_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.cross_sro_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- General Administrative Message: General Administrative

nasdaq_utdf_output_utp_v1_5.general_administrative_message = {}

-- Calculate size of: General Administrative Message
nasdaq_utdf_output_utp_v1_5.general_administrative_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utdf_output_utp_v1_5.message_info.size

  index = index + nasdaq_utdf_output_utp_v1_5.text_length.size

  -- Parse runtime size of: Text
  index = index + buffer(offset + index - 2, 2):uint()

  return index
end

-- Display: General Administrative Message
nasdaq_utdf_output_utp_v1_5.general_administrative_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: General Administrative Message
nasdaq_utdf_output_utp_v1_5.general_administrative_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  -- Text Length: short
  index, text_length = nasdaq_utdf_output_utp_v1_5.text_length.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Text
  index, text = nasdaq_utdf_output_utp_v1_5.text.dissect(buffer, index, packet, parent, text_length)

  return index
end

-- Dissect: General Administrative Message
nasdaq_utdf_output_utp_v1_5.general_administrative_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.general_administrative_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.general_administrative_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.general_administrative_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.general_administrative_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Administrative Message Payload: Branch

nasdaq_utdf_output_utp_v1_5.administrative_message_payload = {}

-- Dispatch: Administrative Message Payload
nasdaq_utdf_output_utp_v1_5.administrative_message_payload.dispatch = {
  ["A"] = nasdaq_utdf_output_utp_v1_5.general_administrative_message.dissect,
  ["H"] = nasdaq_utdf_output_utp_v1_5.cross_sro_trading_action_message.dissect,
  ["K"] = nasdaq_utdf_output_utp_v1_5.market_center_trading_action_message.dissect,
  ["B"] = nasdaq_utdf_output_utp_v1_5.issue_symbol_directory_message.dissect,
  ["V"] = nasdaq_utdf_output_utp_v1_5.regulation_sho_short_sale_price_test_restricted_indicator_message.dissect,
  ["P"] = nasdaq_utdf_output_utp_v1_5.limit_up_limit_down_price_band_message.dissect,
  ["C"] = nasdaq_utdf_output_utp_v1_5.market_wide_circuit_breaker_decline_level_message.dissect,
  ["D"] = nasdaq_utdf_output_utp_v1_5.market_wide_circuit_breaker_status_message.dissect,
  ["E"] = nasdaq_utdf_output_utp_v1_5.auction_collar_message.dissect,
  ["Z"] = nasdaq_utdf_output_utp_v1_5.closing_trade_summary_report_message.dissect,
}

-- Dissect: Administrative Message Payload
nasdaq_utdf_output_utp_v1_5.administrative_message_payload.dissect = function(buffer, offset, packet, parent, administrative_message_type)
  local dissect = nasdaq_utdf_output_utp_v1_5.administrative_message_payload.dispatch[administrative_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Administrative Message: Administrative Messages

nasdaq_utdf_output_utp_v1_5.administrative_message = {}

-- Calculate size of: Administrative Message
nasdaq_utdf_output_utp_v1_5.administrative_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utdf_output_utp_v1_5.administrative_message_type.size

  -- Calculate runtime size of Administrative Message Payload field
  local administrative_message_payload_offset = offset + index
  local administrative_message_payload_type = buffer(administrative_message_payload_offset - 1, 1):string()
  index = index + nasdaq_utdf_output_utp_v1_5.administrative_message_payload.size(buffer, administrative_message_payload_offset, administrative_message_payload_type)

  return index
end

-- Display: Administrative Message
nasdaq_utdf_output_utp_v1_5.administrative_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Administrative Message
nasdaq_utdf_output_utp_v1_5.administrative_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Administrative Message Type: 1 Byte Ascii String
  index, administrative_message_type = nasdaq_utdf_output_utp_v1_5.administrative_message_type.dissect(buffer, index, packet, parent)

  -- Administrative Message Payload: Runtime Type with 10 branches
  index = nasdaq_utdf_output_utp_v1_5.administrative_message_payload.dissect(buffer, index, packet, parent, administrative_message_type)

  return index
end

-- Dissect: Administrative Message
nasdaq_utdf_output_utp_v1_5.administrative_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.administrative_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.administrative_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.administrative_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.administrative_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sale Condition

nasdaq_utdf_output_utp_v1_5.sale_condition = {}

-- Size: Sale Condition
nasdaq_utdf_output_utp_v1_5.sale_condition.size =
  nasdaq_utdf_output_utp_v1_5.level_1.size + 
  nasdaq_utdf_output_utp_v1_5.level_2.size + 
  nasdaq_utdf_output_utp_v1_5.level_3.size + 
  nasdaq_utdf_output_utp_v1_5.level_4.size

-- Display: Sale Condition
nasdaq_utdf_output_utp_v1_5.sale_condition.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sale Condition
nasdaq_utdf_output_utp_v1_5.sale_condition.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Level 1: byte
  index, level_1 = nasdaq_utdf_output_utp_v1_5.level_1.dissect(buffer, index, packet, parent)

  -- Level 2: byte
  index, level_2 = nasdaq_utdf_output_utp_v1_5.level_2.dissect(buffer, index, packet, parent)

  -- Level 3: byte
  index, level_3 = nasdaq_utdf_output_utp_v1_5.level_3.dissect(buffer, index, packet, parent)

  -- Level 4: byte
  index, level_4 = nasdaq_utdf_output_utp_v1_5.level_4.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sale Condition
nasdaq_utdf_output_utp_v1_5.sale_condition.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.sale_condition, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.sale_condition.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.sale_condition.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.sale_condition.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Prior Day As Of Trade Message: Used to disseminate trade prior day as of action

nasdaq_utdf_output_utp_v1_5.prior_day_as_of_trade_message = {}

-- Size: Prior Day As Of Trade Message
nasdaq_utdf_output_utp_v1_5.prior_day_as_of_trade_message.size =
  nasdaq_utdf_output_utp_v1_5.message_info.size + 
  nasdaq_utdf_output_utp_v1_5.finra_timestamp.size + 
  nasdaq_utdf_output_utp_v1_5.symbol_long.size + 
  nasdaq_utdf_output_utp_v1_5.trade_id.size + 
  nasdaq_utdf_output_utp_v1_5.trade_price.size + 
  nasdaq_utdf_output_utp_v1_5.trade_volume.size + 
  nasdaq_utdf_output_utp_v1_5.sale_condition.size + 
  nasdaq_utdf_output_utp_v1_5.trade_through_exempt_flag.size + 
  nasdaq_utdf_output_utp_v1_5.sellers_sale_days.size + 
  nasdaq_utdf_output_utp_v1_5.as_of_action.size + 
  nasdaq_utdf_output_utp_v1_5.timestamp_of_trade.size

-- Display: Prior Day As Of Trade Message
nasdaq_utdf_output_utp_v1_5.prior_day_as_of_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Prior Day As Of Trade Message
nasdaq_utdf_output_utp_v1_5.prior_day_as_of_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  -- Finra Timestamp: long
  index, finra_timestamp = nasdaq_utdf_output_utp_v1_5.finra_timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utdf_output_utp_v1_5.symbol_long.dissect(buffer, index, packet, parent)

  -- Trade Id: long
  index, trade_id = nasdaq_utdf_output_utp_v1_5.trade_id.dissect(buffer, index, packet, parent)

  -- Trade Price: long
  index, trade_price = nasdaq_utdf_output_utp_v1_5.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: int
  index, trade_volume = nasdaq_utdf_output_utp_v1_5.trade_volume.dissect(buffer, index, packet, parent)

  -- Sale Condition: Struct of 4 fields
  index, sale_condition = nasdaq_utdf_output_utp_v1_5.sale_condition.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Flag: byte
  index, trade_through_exempt_flag = nasdaq_utdf_output_utp_v1_5.trade_through_exempt_flag.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: short
  index, sellers_sale_days = nasdaq_utdf_output_utp_v1_5.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- As Of Action: byte
  index, as_of_action = nasdaq_utdf_output_utp_v1_5.as_of_action.dissect(buffer, index, packet, parent)

  -- Timestamp Of Trade: long
  index, timestamp_of_trade = nasdaq_utdf_output_utp_v1_5.timestamp_of_trade.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Prior Day As Of Trade Message
nasdaq_utdf_output_utp_v1_5.prior_day_as_of_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.prior_day_as_of_trade_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.prior_day_as_of_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.prior_day_as_of_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.prior_day_as_of_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Corrected Sale Condition

nasdaq_utdf_output_utp_v1_5.corrected_sale_condition = {}

-- Size: Corrected Sale Condition
nasdaq_utdf_output_utp_v1_5.corrected_sale_condition.size =
  nasdaq_utdf_output_utp_v1_5.level_1.size + 
  nasdaq_utdf_output_utp_v1_5.level_2.size + 
  nasdaq_utdf_output_utp_v1_5.level_3.size + 
  nasdaq_utdf_output_utp_v1_5.level_4.size

-- Display: Corrected Sale Condition
nasdaq_utdf_output_utp_v1_5.corrected_sale_condition.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Corrected Sale Condition
nasdaq_utdf_output_utp_v1_5.corrected_sale_condition.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Level 1: byte
  index, level_1 = nasdaq_utdf_output_utp_v1_5.level_1.dissect(buffer, index, packet, parent)

  -- Level 2: byte
  index, level_2 = nasdaq_utdf_output_utp_v1_5.level_2.dissect(buffer, index, packet, parent)

  -- Level 3: byte
  index, level_3 = nasdaq_utdf_output_utp_v1_5.level_3.dissect(buffer, index, packet, parent)

  -- Level 4: byte
  index, level_4 = nasdaq_utdf_output_utp_v1_5.level_4.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Corrected Sale Condition
nasdaq_utdf_output_utp_v1_5.corrected_sale_condition.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.corrected_sale_condition, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.corrected_sale_condition.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.corrected_sale_condition.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.corrected_sale_condition.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Original Sale Condition

nasdaq_utdf_output_utp_v1_5.original_sale_condition = {}

-- Size: Original Sale Condition
nasdaq_utdf_output_utp_v1_5.original_sale_condition.size =
  nasdaq_utdf_output_utp_v1_5.level_1.size + 
  nasdaq_utdf_output_utp_v1_5.level_2.size + 
  nasdaq_utdf_output_utp_v1_5.level_3.size + 
  nasdaq_utdf_output_utp_v1_5.level_4.size

-- Display: Original Sale Condition
nasdaq_utdf_output_utp_v1_5.original_sale_condition.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Original Sale Condition
nasdaq_utdf_output_utp_v1_5.original_sale_condition.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Level 1: byte
  index, level_1 = nasdaq_utdf_output_utp_v1_5.level_1.dissect(buffer, index, packet, parent)

  -- Level 2: byte
  index, level_2 = nasdaq_utdf_output_utp_v1_5.level_2.dissect(buffer, index, packet, parent)

  -- Level 3: byte
  index, level_3 = nasdaq_utdf_output_utp_v1_5.level_3.dissect(buffer, index, packet, parent)

  -- Level 4: byte
  index, level_4 = nasdaq_utdf_output_utp_v1_5.level_4.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Original Sale Condition
nasdaq_utdf_output_utp_v1_5.original_sale_condition.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.original_sale_condition, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.original_sale_condition.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.original_sale_condition.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.original_sale_condition.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Correction Message: Used to disseminate trade corrections

nasdaq_utdf_output_utp_v1_5.trade_correction_message = {}

-- Size: Trade Correction Message
nasdaq_utdf_output_utp_v1_5.trade_correction_message.size =
  nasdaq_utdf_output_utp_v1_5.message_info.size + 
  nasdaq_utdf_output_utp_v1_5.finra_timestamp.size + 
  nasdaq_utdf_output_utp_v1_5.symbol_long.size + 
  nasdaq_utdf_output_utp_v1_5.original_trade_id.size + 
  nasdaq_utdf_output_utp_v1_5.original_trade_price.size + 
  nasdaq_utdf_output_utp_v1_5.original_volume.size + 
  nasdaq_utdf_output_utp_v1_5.original_sale_condition.size + 
  nasdaq_utdf_output_utp_v1_5.original_trade_through_exempt_flag.size + 
  nasdaq_utdf_output_utp_v1_5.original_sellers_sale_days.size + 
  nasdaq_utdf_output_utp_v1_5.corrected_trade_id.size + 
  nasdaq_utdf_output_utp_v1_5.corrected_trade_price.size + 
  nasdaq_utdf_output_utp_v1_5.corrected_volume.size + 
  nasdaq_utdf_output_utp_v1_5.corrected_sale_condition.size + 
  nasdaq_utdf_output_utp_v1_5.corrected_trade_through_exempt_flag.size + 
  nasdaq_utdf_output_utp_v1_5.corrected_sellers_sale_days.size + 
  nasdaq_utdf_output_utp_v1_5.consolidated_high_price.size + 
  nasdaq_utdf_output_utp_v1_5.consolidated_low_price.size + 
  nasdaq_utdf_output_utp_v1_5.consolidated_last_price.size + 
  nasdaq_utdf_output_utp_v1_5.consolidated_volume.size + 
  nasdaq_utdf_output_utp_v1_5.consolidated_price_change_indicator.size + 
  nasdaq_utdf_output_utp_v1_5.market_center_originator_id.size + 
  nasdaq_utdf_output_utp_v1_5.market_participant_high_price.size + 
  nasdaq_utdf_output_utp_v1_5.market_participant_low_price.size + 
  nasdaq_utdf_output_utp_v1_5.market_participant_last_price.size + 
  nasdaq_utdf_output_utp_v1_5.market_participant_volume.size

-- Display: Trade Correction Message
nasdaq_utdf_output_utp_v1_5.trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Correction Message
nasdaq_utdf_output_utp_v1_5.trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  -- Finra Timestamp: long
  index, finra_timestamp = nasdaq_utdf_output_utp_v1_5.finra_timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utdf_output_utp_v1_5.symbol_long.dissect(buffer, index, packet, parent)

  -- Original Trade Id: long
  index, original_trade_id = nasdaq_utdf_output_utp_v1_5.original_trade_id.dissect(buffer, index, packet, parent)

  -- Original Trade Price: long
  index, original_trade_price = nasdaq_utdf_output_utp_v1_5.original_trade_price.dissect(buffer, index, packet, parent)

  -- Original Volume: int
  index, original_volume = nasdaq_utdf_output_utp_v1_5.original_volume.dissect(buffer, index, packet, parent)

  -- Original Sale Condition: Struct of 4 fields
  index, original_sale_condition = nasdaq_utdf_output_utp_v1_5.original_sale_condition.dissect(buffer, index, packet, parent)

  -- Original Trade Through Exempt Flag: byte
  index, original_trade_through_exempt_flag = nasdaq_utdf_output_utp_v1_5.original_trade_through_exempt_flag.dissect(buffer, index, packet, parent)

  -- Original Sellers Sale Days: short
  index, original_sellers_sale_days = nasdaq_utdf_output_utp_v1_5.original_sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Corrected Trade Id: long
  index, corrected_trade_id = nasdaq_utdf_output_utp_v1_5.corrected_trade_id.dissect(buffer, index, packet, parent)

  -- Corrected Trade Price: long
  index, corrected_trade_price = nasdaq_utdf_output_utp_v1_5.corrected_trade_price.dissect(buffer, index, packet, parent)

  -- Corrected Volume: int
  index, corrected_volume = nasdaq_utdf_output_utp_v1_5.corrected_volume.dissect(buffer, index, packet, parent)

  -- Corrected Sale Condition: Struct of 4 fields
  index, corrected_sale_condition = nasdaq_utdf_output_utp_v1_5.corrected_sale_condition.dissect(buffer, index, packet, parent)

  -- Corrected Trade Through Exempt Flag: byte
  index, corrected_trade_through_exempt_flag = nasdaq_utdf_output_utp_v1_5.corrected_trade_through_exempt_flag.dissect(buffer, index, packet, parent)

  -- Corrected Sellers Sale Days: short
  index, corrected_sellers_sale_days = nasdaq_utdf_output_utp_v1_5.corrected_sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Consolidated High Price: long
  index, consolidated_high_price = nasdaq_utdf_output_utp_v1_5.consolidated_high_price.dissect(buffer, index, packet, parent)

  -- Consolidated Low Price: long
  index, consolidated_low_price = nasdaq_utdf_output_utp_v1_5.consolidated_low_price.dissect(buffer, index, packet, parent)

  -- Consolidated Last Price: long
  index, consolidated_last_price = nasdaq_utdf_output_utp_v1_5.consolidated_last_price.dissect(buffer, index, packet, parent)

  -- Consolidated Volume: long
  index, consolidated_volume = nasdaq_utdf_output_utp_v1_5.consolidated_volume.dissect(buffer, index, packet, parent)

  -- Consolidated Price Change Indicator: byte
  index, consolidated_price_change_indicator = nasdaq_utdf_output_utp_v1_5.consolidated_price_change_indicator.dissect(buffer, index, packet, parent)

  -- Market Center Originator Id: byte
  index, market_center_originator_id = nasdaq_utdf_output_utp_v1_5.market_center_originator_id.dissect(buffer, index, packet, parent)

  -- Market Participant High Price: long
  index, market_participant_high_price = nasdaq_utdf_output_utp_v1_5.market_participant_high_price.dissect(buffer, index, packet, parent)

  -- Market Participant Low Price: long
  index, market_participant_low_price = nasdaq_utdf_output_utp_v1_5.market_participant_low_price.dissect(buffer, index, packet, parent)

  -- Market Participant Last Price: long
  index, market_participant_last_price = nasdaq_utdf_output_utp_v1_5.market_participant_last_price.dissect(buffer, index, packet, parent)

  -- Market Participant Volume: long
  index, market_participant_volume = nasdaq_utdf_output_utp_v1_5.market_participant_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Correction Message
nasdaq_utdf_output_utp_v1_5.trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.trade_correction_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Cancel Error Message: Used to disseminate trade cancels or errors

nasdaq_utdf_output_utp_v1_5.trade_cancel_error_message = {}

-- Size: Trade Cancel Error Message
nasdaq_utdf_output_utp_v1_5.trade_cancel_error_message.size =
  nasdaq_utdf_output_utp_v1_5.message_info.size + 
  nasdaq_utdf_output_utp_v1_5.finra_timestamp.size + 
  nasdaq_utdf_output_utp_v1_5.symbol_long.size + 
  nasdaq_utdf_output_utp_v1_5.trade_cancellation_type.size + 
  nasdaq_utdf_output_utp_v1_5.original_trade_id.size + 
  nasdaq_utdf_output_utp_v1_5.original_trade_price.size + 
  nasdaq_utdf_output_utp_v1_5.original_volume.size + 
  nasdaq_utdf_output_utp_v1_5.original_sale_condition.size + 
  nasdaq_utdf_output_utp_v1_5.original_trade_through_exempt_flag.size + 
  nasdaq_utdf_output_utp_v1_5.original_sellers_sale_days.size + 
  nasdaq_utdf_output_utp_v1_5.consolidated_high_price.size + 
  nasdaq_utdf_output_utp_v1_5.consolidated_low_price.size + 
  nasdaq_utdf_output_utp_v1_5.consolidated_last_price.size + 
  nasdaq_utdf_output_utp_v1_5.consolidated_volume.size + 
  nasdaq_utdf_output_utp_v1_5.consolidated_price_change_indicator.size + 
  nasdaq_utdf_output_utp_v1_5.market_center_originator_id.size + 
  nasdaq_utdf_output_utp_v1_5.market_participant_high_price.size + 
  nasdaq_utdf_output_utp_v1_5.market_participant_low_price.size + 
  nasdaq_utdf_output_utp_v1_5.market_participant_last_price.size + 
  nasdaq_utdf_output_utp_v1_5.market_participant_volume.size

-- Display: Trade Cancel Error Message
nasdaq_utdf_output_utp_v1_5.trade_cancel_error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Error Message
nasdaq_utdf_output_utp_v1_5.trade_cancel_error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  -- Finra Timestamp: long
  index, finra_timestamp = nasdaq_utdf_output_utp_v1_5.finra_timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utdf_output_utp_v1_5.symbol_long.dissect(buffer, index, packet, parent)

  -- Trade Cancellation Type: byte
  index, trade_cancellation_type = nasdaq_utdf_output_utp_v1_5.trade_cancellation_type.dissect(buffer, index, packet, parent)

  -- Original Trade Id: long
  index, original_trade_id = nasdaq_utdf_output_utp_v1_5.original_trade_id.dissect(buffer, index, packet, parent)

  -- Original Trade Price: long
  index, original_trade_price = nasdaq_utdf_output_utp_v1_5.original_trade_price.dissect(buffer, index, packet, parent)

  -- Original Volume: int
  index, original_volume = nasdaq_utdf_output_utp_v1_5.original_volume.dissect(buffer, index, packet, parent)

  -- Original Sale Condition: Struct of 4 fields
  index, original_sale_condition = nasdaq_utdf_output_utp_v1_5.original_sale_condition.dissect(buffer, index, packet, parent)

  -- Original Trade Through Exempt Flag: byte
  index, original_trade_through_exempt_flag = nasdaq_utdf_output_utp_v1_5.original_trade_through_exempt_flag.dissect(buffer, index, packet, parent)

  -- Original Sellers Sale Days: short
  index, original_sellers_sale_days = nasdaq_utdf_output_utp_v1_5.original_sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Consolidated High Price: long
  index, consolidated_high_price = nasdaq_utdf_output_utp_v1_5.consolidated_high_price.dissect(buffer, index, packet, parent)

  -- Consolidated Low Price: long
  index, consolidated_low_price = nasdaq_utdf_output_utp_v1_5.consolidated_low_price.dissect(buffer, index, packet, parent)

  -- Consolidated Last Price: long
  index, consolidated_last_price = nasdaq_utdf_output_utp_v1_5.consolidated_last_price.dissect(buffer, index, packet, parent)

  -- Consolidated Volume: long
  index, consolidated_volume = nasdaq_utdf_output_utp_v1_5.consolidated_volume.dissect(buffer, index, packet, parent)

  -- Consolidated Price Change Indicator: byte
  index, consolidated_price_change_indicator = nasdaq_utdf_output_utp_v1_5.consolidated_price_change_indicator.dissect(buffer, index, packet, parent)

  -- Market Center Originator Id: byte
  index, market_center_originator_id = nasdaq_utdf_output_utp_v1_5.market_center_originator_id.dissect(buffer, index, packet, parent)

  -- Market Participant High Price: long
  index, market_participant_high_price = nasdaq_utdf_output_utp_v1_5.market_participant_high_price.dissect(buffer, index, packet, parent)

  -- Market Participant Low Price: long
  index, market_participant_low_price = nasdaq_utdf_output_utp_v1_5.market_participant_low_price.dissect(buffer, index, packet, parent)

  -- Market Participant Last Price: long
  index, market_participant_last_price = nasdaq_utdf_output_utp_v1_5.market_participant_last_price.dissect(buffer, index, packet, parent)

  -- Market Participant Volume: long
  index, market_participant_volume = nasdaq_utdf_output_utp_v1_5.market_participant_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Error Message
nasdaq_utdf_output_utp_v1_5.trade_cancel_error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.trade_cancel_error_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.trade_cancel_error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.trade_cancel_error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.trade_cancel_error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Report Message Long Form Message: Used to disseminate Trade Reports

nasdaq_utdf_output_utp_v1_5.trade_report_message_long_form_message = {}

-- Size: Trade Report Message Long Form Message
nasdaq_utdf_output_utp_v1_5.trade_report_message_long_form_message.size =
  nasdaq_utdf_output_utp_v1_5.message_info.size + 
  nasdaq_utdf_output_utp_v1_5.finra_timestamp.size + 
  nasdaq_utdf_output_utp_v1_5.symbol_long.size + 
  nasdaq_utdf_output_utp_v1_5.trade_id.size + 
  nasdaq_utdf_output_utp_v1_5.trade_price.size + 
  nasdaq_utdf_output_utp_v1_5.trade_volume.size + 
  nasdaq_utdf_output_utp_v1_5.sale_condition.size + 
  nasdaq_utdf_output_utp_v1_5.trade_through_exempt_flag.size + 
  nasdaq_utdf_output_utp_v1_5.sellers_sale_days.size + 
  nasdaq_utdf_output_utp_v1_5.consolidated_price_change_indicator.size + 
  nasdaq_utdf_output_utp_v1_5.participant_price_change_indicator.size

-- Display: Trade Report Message Long Form Message
nasdaq_utdf_output_utp_v1_5.trade_report_message_long_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Report Message Long Form Message
nasdaq_utdf_output_utp_v1_5.trade_report_message_long_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  -- Finra Timestamp: long
  index, finra_timestamp = nasdaq_utdf_output_utp_v1_5.finra_timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Long: byte[]
  index, symbol_long = nasdaq_utdf_output_utp_v1_5.symbol_long.dissect(buffer, index, packet, parent)

  -- Trade Id: long
  index, trade_id = nasdaq_utdf_output_utp_v1_5.trade_id.dissect(buffer, index, packet, parent)

  -- Trade Price: long
  index, trade_price = nasdaq_utdf_output_utp_v1_5.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: int
  index, trade_volume = nasdaq_utdf_output_utp_v1_5.trade_volume.dissect(buffer, index, packet, parent)

  -- Sale Condition: Struct of 4 fields
  index, sale_condition = nasdaq_utdf_output_utp_v1_5.sale_condition.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Flag: byte
  index, trade_through_exempt_flag = nasdaq_utdf_output_utp_v1_5.trade_through_exempt_flag.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: short
  index, sellers_sale_days = nasdaq_utdf_output_utp_v1_5.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Consolidated Price Change Indicator: byte
  index, consolidated_price_change_indicator = nasdaq_utdf_output_utp_v1_5.consolidated_price_change_indicator.dissect(buffer, index, packet, parent)

  -- Participant Price Change Indicator: byte
  index, participant_price_change_indicator = nasdaq_utdf_output_utp_v1_5.participant_price_change_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Report Message Long Form Message
nasdaq_utdf_output_utp_v1_5.trade_report_message_long_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.trade_report_message_long_form_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.trade_report_message_long_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.trade_report_message_long_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.trade_report_message_long_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Report Message Short Form Message: Used to disseminate Trade Reports

nasdaq_utdf_output_utp_v1_5.trade_report_message_short_form_message = {}

-- Size: Trade Report Message Short Form Message
nasdaq_utdf_output_utp_v1_5.trade_report_message_short_form_message.size =
  nasdaq_utdf_output_utp_v1_5.message_info.size + 
  nasdaq_utdf_output_utp_v1_5.finra_timestamp.size + 
  nasdaq_utdf_output_utp_v1_5.symbol_short.size + 
  nasdaq_utdf_output_utp_v1_5.trade_id.size + 
  nasdaq_utdf_output_utp_v1_5.trade_price_short.size + 
  nasdaq_utdf_output_utp_v1_5.trade_volume_short.size + 
  nasdaq_utdf_output_utp_v1_5.sale_condition.size + 
  nasdaq_utdf_output_utp_v1_5.trade_through_exempt_flag.size + 
  nasdaq_utdf_output_utp_v1_5.consolidated_price_change_indicator.size + 
  nasdaq_utdf_output_utp_v1_5.participant_price_change_indicator.size

-- Display: Trade Report Message Short Form Message
nasdaq_utdf_output_utp_v1_5.trade_report_message_short_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Report Message Short Form Message
nasdaq_utdf_output_utp_v1_5.trade_report_message_short_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Info: Struct of 5 fields
  index, message_info = nasdaq_utdf_output_utp_v1_5.message_info.dissect(buffer, index, packet, parent)

  -- Finra Timestamp: long
  index, finra_timestamp = nasdaq_utdf_output_utp_v1_5.finra_timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Short: byte[]
  index, symbol_short = nasdaq_utdf_output_utp_v1_5.symbol_short.dissect(buffer, index, packet, parent)

  -- Trade Id: long
  index, trade_id = nasdaq_utdf_output_utp_v1_5.trade_id.dissect(buffer, index, packet, parent)

  -- Trade Price Short: short
  index, trade_price_short = nasdaq_utdf_output_utp_v1_5.trade_price_short.dissect(buffer, index, packet, parent)

  -- Trade Volume Short: short
  index, trade_volume_short = nasdaq_utdf_output_utp_v1_5.trade_volume_short.dissect(buffer, index, packet, parent)

  -- Sale Condition: Struct of 4 fields
  index, sale_condition = nasdaq_utdf_output_utp_v1_5.sale_condition.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Flag: byte
  index, trade_through_exempt_flag = nasdaq_utdf_output_utp_v1_5.trade_through_exempt_flag.dissect(buffer, index, packet, parent)

  -- Consolidated Price Change Indicator: byte
  index, consolidated_price_change_indicator = nasdaq_utdf_output_utp_v1_5.consolidated_price_change_indicator.dissect(buffer, index, packet, parent)

  -- Participant Price Change Indicator: byte
  index, participant_price_change_indicator = nasdaq_utdf_output_utp_v1_5.participant_price_change_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Report Message Short Form Message
nasdaq_utdf_output_utp_v1_5.trade_report_message_short_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.trade_report_message_short_form_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.trade_report_message_short_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.trade_report_message_short_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.trade_report_message_short_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message Payload: Branch

nasdaq_utdf_output_utp_v1_5.trade_message_payload = {}

-- Dispatch: Trade Message Payload
nasdaq_utdf_output_utp_v1_5.trade_message_payload.dispatch = {
  ["A"] = nasdaq_utdf_output_utp_v1_5.trade_report_message_short_form_message.dissect,
  ["W"] = nasdaq_utdf_output_utp_v1_5.trade_report_message_long_form_message.dissect,
  ["Z"] = nasdaq_utdf_output_utp_v1_5.trade_cancel_error_message.dissect,
  ["Y"] = nasdaq_utdf_output_utp_v1_5.trade_correction_message.dissect,
  ["H"] = nasdaq_utdf_output_utp_v1_5.prior_day_as_of_trade_message.dissect,
}

-- Dissect: Trade Message Payload
nasdaq_utdf_output_utp_v1_5.trade_message_payload.dissect = function(buffer, offset, packet, parent, trade_message_type)
  local dissect = nasdaq_utdf_output_utp_v1_5.trade_message_payload.dispatch[trade_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Trade Message: Trade Messages

nasdaq_utdf_output_utp_v1_5.trade_message = {}

-- Calculate size of: Trade Message
nasdaq_utdf_output_utp_v1_5.trade_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_utdf_output_utp_v1_5.trade_message_type.size

  -- Calculate runtime size of Trade Message Payload field
  local trade_message_payload_offset = offset + index
  local trade_message_payload_type = buffer(trade_message_payload_offset - 1, 1):string()
  index = index + nasdaq_utdf_output_utp_v1_5.trade_message_payload.size(buffer, trade_message_payload_offset, trade_message_payload_type)

  return index
end

-- Display: Trade Message
nasdaq_utdf_output_utp_v1_5.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
nasdaq_utdf_output_utp_v1_5.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trade Message Type: 1 Byte Ascii String
  index, trade_message_type = nasdaq_utdf_output_utp_v1_5.trade_message_type.dissect(buffer, index, packet, parent)

  -- Trade Message Payload: Runtime Type with 5 branches
  index = nasdaq_utdf_output_utp_v1_5.trade_message_payload.dissect(buffer, index, packet, parent, trade_message_type)

  return index
end

-- Dissect: Trade Message
nasdaq_utdf_output_utp_v1_5.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.trade_message, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nasdaq_utdf_output_utp_v1_5.payload = {}

-- Dispatch: Payload
nasdaq_utdf_output_utp_v1_5.payload.dispatch = {
  ["T"] = nasdaq_utdf_output_utp_v1_5.trade_message.dissect,
  ["A"] = nasdaq_utdf_output_utp_v1_5.administrative_message.dissect,
  ["V"] = nasdaq_utdf_output_utp_v1_5.volume_message.dissect,
  ["C"] = nasdaq_utdf_output_utp_v1_5.control_message.dissect,
}

-- Dissect: Payload
nasdaq_utdf_output_utp_v1_5.payload.dissect = function(buffer, offset, packet, parent, message_category)
  local dissect = nasdaq_utdf_output_utp_v1_5.payload.dispatch[message_category]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp Message Header

nasdaq_utdf_output_utp_v1_5.message_header = {}

-- Size: Message Header
nasdaq_utdf_output_utp_v1_5.message_header.size =
  nasdaq_utdf_output_utp_v1_5.message_length.size + 
  nasdaq_utdf_output_utp_v1_5.version.size + 
  nasdaq_utdf_output_utp_v1_5.message_category.size

-- Display: Message Header
nasdaq_utdf_output_utp_v1_5.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_utdf_output_utp_v1_5.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_utdf_output_utp_v1_5.message_length.dissect(buffer, index, packet, parent)

  -- Version: 1 Byte Unsigned Fixed Width Integer
  index, version = nasdaq_utdf_output_utp_v1_5.version.dissect(buffer, index, packet, parent)

  -- Message Category: 1 Byte Ascii String
  index, message_category = nasdaq_utdf_output_utp_v1_5.message_category.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_utdf_output_utp_v1_5.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.message_header, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

nasdaq_utdf_output_utp_v1_5.message = {}

-- Display: Message
nasdaq_utdf_output_utp_v1_5.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_utdf_output_utp_v1_5.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_utdf_output_utp_v1_5.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.message_sequence_number, UInt64.new(nasdaq_utdf_output_utp_v1_5.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 3 fields
  index, message_header = nasdaq_utdf_output_utp_v1_5.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Category
  local message_category = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 4 branches
  index = nasdaq_utdf_output_utp_v1_5.payload.dissect(buffer, index, packet, parent, message_category)

  return index
end

-- Dissect: Message
nasdaq_utdf_output_utp_v1_5.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_utdf_output_utp_v1_5.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_utdf_output_utp_v1_5.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_utdf_output_utp_v1_5.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = nasdaq_utdf_output_utp_v1_5.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_utdf_output_utp_v1_5.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_utdf_output_utp_v1_5.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_utdf_output_utp_v1_5.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Packet Header

nasdaq_utdf_output_utp_v1_5.packet_header = {}

-- Size: Packet Header
nasdaq_utdf_output_utp_v1_5.packet_header.size =
  nasdaq_utdf_output_utp_v1_5.session.size + 
  nasdaq_utdf_output_utp_v1_5.sequence_number.size + 
  nasdaq_utdf_output_utp_v1_5.message_count.size

-- Display: Packet Header
nasdaq_utdf_output_utp_v1_5.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_utdf_output_utp_v1_5.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_utdf_output_utp_v1_5.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_utdf_output_utp_v1_5.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_utdf_output_utp_v1_5.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_utdf_output_utp_v1_5.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_utdf_output_utp_v1_5.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_utdf_output_utp_v1_5.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_utdf_output_utp_v1_5.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_utdf_output_utp_v1_5.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Udp Packet

nasdaq_utdf_output_utp_v1_5.packet = {}

-- Verify required size of Udp packet
nasdaq_utdf_output_utp_v1_5.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_utdf_output_utp_v1_5.packet_header.size
end

-- Dissect Packet
nasdaq_utdf_output_utp_v1_5.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_utdf_output_utp_v1_5.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):uint()

    -- Runtime Size Of: Message
    local size_of_message = message_length + 2

    -- Message: Struct of 2 fields
    index, message = nasdaq_utdf_output_utp_v1_5.message.dissect(buffer, index, packet, parent, size_of_message, message_index)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nasdaq_utdf_output_utp_v1_5.init()
end

-- Dissector for Nasdaq Utdf Output Utp 1.5
function omi_nasdaq_utdf_output_utp_v1_5.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_utdf_output_utp_v1_5.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_utdf_output_utp_v1_5, buffer(), omi_nasdaq_utdf_output_utp_v1_5.description, "("..buffer:len().." Bytes)")
  return nasdaq_utdf_output_utp_v1_5.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq Utdf Output Utp 1.5 (Udp)
local function omi_nasdaq_utdf_output_utp_v1_5_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_utdf_output_utp_v1_5.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_utdf_output_utp_v1_5
  omi_nasdaq_utdf_output_utp_v1_5.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nasdaq Utdf Output Utp 1.5
omi_nasdaq_utdf_output_utp_v1_5:register_heuristic("udp", omi_nasdaq_utdf_output_utp_v1_5_udp_heuristic)

-- Register Nasdaq Utdf Output Utp 1.5 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_utdf_output_utp_v1_5)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 1.5
--   Date: Friday, May 1, 2020
--   Specification: UtpBinaryOutputSpec.pdf
--
-- Script:
--   Compiler: 2.0
--   License: GPL-2.0-or-later
--   Authors: Omi Developers
--
-- Copyright (c) 2026 Scaled Sources LLC.
--   https://www.scaledsources.com
--
-- This dissector code is contributed to The Open Markets Initiative under
-- the license noted above.
--   https://openmarketsinitiative.com
--
-- Protocol Compiler technologies used to produce this file are
-- the subject of patents owned by Scaled Sources LLC.  Those patent
-- rights are retained and are not transferred by this contribution:
--   https://patents.google.com/patent/US12101388B2/en
--   https://patents.google.com/patent/US20240419416A1/en
--   https://patents.google.com/patent/US20260368281A1/en
--
-----------------------------------------------------------------------
