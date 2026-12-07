-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Siac Cts Input Cta 2.8.b Protocol
local omi_siac_cts_input_cta_v2_8_b = Proto("Omi.Siac.Cts.Input.Cta.v2.8.b", "Siac Cts Input Cta 2.8.b")

-- Protocol table
local siac_cts_input_cta_v2_8_b = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Siac Cts Input Cta 2.8.b Fields
omi_siac_cts_input_cta_v2_8_b.fields.auction_collar_lower_threshold_price = ProtoField.new("Auction Collar Lower Threshold Price", "siac.cts.input.cta.v2.8.b.auctioncollarlowerthresholdprice", ftypes.DOUBLE, nil, nil, nil, "Latest lower threshold price of the Auction Collar. Implied 6 decimal places. Optional set to zero")
omi_siac_cts_input_cta_v2_8_b.fields.auction_collar_reference_price = ProtoField.new("Auction Collar Reference Price", "siac.cts.input.cta.v2.8.b.auctioncollarreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Price used by the exchange to establish the Auction Collar. Implied 6 decimal places. Optional set to zero")
omi_siac_cts_input_cta_v2_8_b.fields.auction_collar_upper_threshold_price = ProtoField.new("Auction Collar Upper Threshold Price", "siac.cts.input.cta.v2.8.b.auctioncollarupperthresholdprice", ftypes.DOUBLE, nil, nil, nil, "Latest upper threshold price of the Auction Collar. Implied 6 decimal places. Optional set to zero")
omi_siac_cts_input_cta_v2_8_b.fields.bid_index_value = ProtoField.new("Bid Index Value", "siac.cts.input.cta.v2.8.b.bidindexvalue", ftypes.DOUBLE, nil, nil, nil, "Index value (not a price) representing the index's calculation formula using current Bid values of the component securities. Implied 6 decimal places")
omi_siac_cts_input_cta_v2_8_b.fields.block_checksum = ProtoField.new("Block Checksum", "siac.cts.input.cta.v2.8.b.blockchecksum", ftypes.UINT16, nil, nil, nil, "Lower 2 bytes of the 4-byte sum of all bytes in the block, excluding this Block Checksum field")
omi_siac_cts_input_cta_v2_8_b.fields.block_pad_byte = ProtoField.new("Block Pad Byte", "siac.cts.input.cta.v2.8.b.blockpadbyte", ftypes.UINT8, nil, nil, nil, "Binary zero pad byte present when the block would otherwise be an odd number of bytes")
omi_siac_cts_input_cta_v2_8_b.fields.block_separator = ProtoField.new("Block Separator", "siac.cts.input.cta.v2.8.b.blockseparator", ftypes.UINT16, nil, nil, nil, "Fixed 2-byte sequence 0xA5 0x5A that precedes every block. Not included in Block Size.")
omi_siac_cts_input_cta_v2_8_b.fields.block_sequence_number = ProtoField.new("Block Sequence Number", "siac.cts.input.cta.v2.8.b.blocksequencenumber", ftypes.UINT32, nil, nil, nil, "Sequential block sequence number; rolls over after 4,294,967,295")
omi_siac_cts_input_cta_v2_8_b.fields.block_size = ProtoField.new("Block Size", "siac.cts.input.cta.v2.8.b.blocksize", ftypes.UINT16, nil, nil, nil, "Size in bytes of the entire transmission block")
omi_siac_cts_input_cta_v2_8_b.fields.buy_volume = ProtoField.new("Buy Volume", "siac.cts.input.cta.v2.8.b.buyvolume", ftypes.UINT32, nil, nil, nil, "Reported imbalance of buy orders without matching sell orders for the security for a Participant. Optional set to zero")
omi_siac_cts_input_cta_v2_8_b.fields.cancel_error_action = ProtoField.new("Cancel Error Action", "siac.cts.input.cta.v2.8.b.cancelerroraction", ftypes.STRING, nil, nil, nil, "Denotes whether the referenced transaction is to be cancelled or errored")
omi_siac_cts_input_cta_v2_8_b.fields.corrected_fractional_trade_volume = ProtoField.new("Corrected Fractional Trade Volume", "siac.cts.input.cta.v2.8.b.correctedfractionaltradevolume", ftypes.DOUBLE, nil, nil, nil, "Corrected total number of shares (represented in fraction) traded. Implied 6 decimal places")
omi_siac_cts_input_cta_v2_8_b.fields.corrected_prior_day_trade_date_and_time_utc = ProtoField.new("Corrected Prior Day Trade Date And Time", "siac.cts.input.cta.v2.8.b.correctedpriordaytradedateandtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_siac_cts_input_cta_v2_8_b.fields.corrected_prior_day_trade_date_and_time = ProtoField.new("Corrected Prior Day Trade Date And Time", "siac.cts.input.cta.v2.8.b.correctedpriordaytradedateandtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_siac_cts_input_cta_v2_8_b.fields.corrected_sale_condition = ProtoField.new("Corrected Sale Condition", "siac.cts.input.cta.v2.8.b.correctedsalecondition", ftypes.STRING, nil, nil, nil, "Corrected Sale Condition. Four positional Category levels per Sale Condition table")
omi_siac_cts_input_cta_v2_8_b.fields.corrected_sellers_sale_days = ProtoField.new("Corrected Sellers Sale Days", "siac.cts.input.cta.v2.8.b.correctedsellerssaledays", ftypes.UINT8, nil, nil, nil, "Corrected Seller's Sale Days. Allowed values 2 through 60. Optional set to zero")
omi_siac_cts_input_cta_v2_8_b.fields.corrected_short_sale_restriction_indicator = ProtoField.new("Corrected Short Sale Restriction Indicator", "siac.cts.input.cta.v2.8.b.correctedshortsalerestrictionindicator", ftypes.STRING)
omi_siac_cts_input_cta_v2_8_b.fields.corrected_stop_stock_indicator = ProtoField.new("Corrected Stop Stock Indicator", "siac.cts.input.cta.v2.8.b.correctedstopstockindicator", ftypes.STRING)
omi_siac_cts_input_cta_v2_8_b.fields.corrected_trade_price = ProtoField.new("Corrected Trade Price", "siac.cts.input.cta.v2.8.b.correctedtradeprice", ftypes.DOUBLE, nil, nil, nil, "Corrected monetary value of an individual share. Implied 6 decimal places")
omi_siac_cts_input_cta_v2_8_b.fields.corrected_trade_through_exempt_indicator = ProtoField.new("Corrected Trade Through Exempt Indicator", "siac.cts.input.cta.v2.8.b.correctedtradethroughexemptindicator", ftypes.STRING)
omi_siac_cts_input_cta_v2_8_b.fields.corrected_trade_volume = ProtoField.new("Corrected Trade Volume", "siac.cts.input.cta.v2.8.b.correctedtradevolume", ftypes.UINT32, nil, nil, nil, "Corrected total number of shares traded")
omi_siac_cts_input_cta_v2_8_b.fields.crossing_session_i_total_trades_volume = ProtoField.new("Crossing Session I Total Trades Volume", "siac.cts.input.cta.v2.8.b.crossingsessionitotaltradesvolume", ftypes.UINT64, nil, nil, nil, "Shares traded at the Participant's close price after the close of the Participant's regular session. Optional set to zero")
omi_siac_cts_input_cta_v2_8_b.fields.crossing_session_ii_dollar_value = ProtoField.new("Crossing Session Ii Dollar Value", "siac.cts.input.cta.v2.8.b.crossingsessioniidollarvalue", ftypes.DOUBLE, nil, nil, nil, "Dollar Value traded after the close of the Participant's regular session. Implied 6 decimal places. Optional set to zero")
omi_siac_cts_input_cta_v2_8_b.fields.crossing_session_ii_total_trades_volume = ProtoField.new("Crossing Session Ii Total Trades Volume", "siac.cts.input.cta.v2.8.b.crossingsessioniitotaltradesvolume", ftypes.UINT64, nil, nil, nil, "Shares traded after the close of the Participant's regular session. Optional set to zero")
omi_siac_cts_input_cta_v2_8_b.fields.current_block_sequence_number = ProtoField.new("Current Block Sequence Number", "siac.cts.input.cta.v2.8.b.currentblocksequencenumber", ftypes.UINT32, nil, nil, nil, "Next expected Participant Block Sequence Number returned by CTS in a Sequence Information and Message Count Response")
omi_siac_cts_input_cta_v2_8_b.fields.data = ProtoField.new("Data", "siac.cts.input.cta.v2.8.b.data", ftypes.STRING, nil, nil, nil, "All ASCII characters starting with hex 0 and ending hex FF, in sequential order")
omi_siac_cts_input_cta_v2_8_b.fields.dollar_value = ProtoField.new("Dollar Value", "siac.cts.input.cta.v2.8.b.dollarvalue", ftypes.DOUBLE, nil, nil, nil, "Total dollar worth of the daily trade transactions. Implied 6 decimal places. Optional set to zero")
omi_siac_cts_input_cta_v2_8_b.fields.error_code = ProtoField.new("Error Code", "siac.cts.input.cta.v2.8.b.errorcode", ftypes.UINT8, nil, nil, nil, "Error code indicating the first error encountered while validating the rejected Participant input message")
omi_siac_cts_input_cta_v2_8_b.fields.fractional_trade_volume = ProtoField.new("Fractional Trade Volume", "siac.cts.input.cta.v2.8.b.fractionaltradevolume", ftypes.DOUBLE, nil, nil, nil, "Total number of shares (represented in fraction) traded in a single transaction. Implied 6 decimal places. Optional set to zero")
omi_siac_cts_input_cta_v2_8_b.fields.fractional_trade_volume_short = ProtoField.new("Fractional Trade Volume", "siac.cts.input.cta.v2.8.b.fractionaltradevolumeshort", ftypes.DOUBLE, nil, nil, nil, "Total number of shares (represented in fraction) traded in a single transaction (short form). Implied 6 decimal places")
omi_siac_cts_input_cta_v2_8_b.fields.halt_reason = ProtoField.new("Halt Reason", "siac.cts.input.cta.v2.8.b.haltreason", ftypes.STRING, nil, nil, nil, "Reason for a Trading Halt")
omi_siac_cts_input_cta_v2_8_b.fields.high_indication_price_upper_limit_price_band = ProtoField.new("High Indication Price Upper Limit Price Band", "siac.cts.input.cta.v2.8.b.highindicationpriceupperlimitpriceband", ftypes.DOUBLE, nil, nil, nil, "High Indication Price for trading range or, when paired with LULD Trading Pause, the Upper Limit Price Band. Implied 6 decimal places. Optional set to zero")
omi_siac_cts_input_cta_v2_8_b.fields.index_symbol = ProtoField.new("Index Symbol", "siac.cts.input.cta.v2.8.b.indexsymbol", ftypes.STRING, nil, nil, nil, "Left justified, space-filled. Contains the Index symbol")
omi_siac_cts_input_cta_v2_8_b.fields.index_value = ProtoField.new("Index Value", "siac.cts.input.cta.v2.8.b.indexvalue", ftypes.DOUBLE, nil, nil, nil, "Index value (not a price) with implied 6 decimal places")
omi_siac_cts_input_cta_v2_8_b.fields.instrument_type = ProtoField.new("Instrument Type", "siac.cts.input.cta.v2.8.b.instrumenttype", ftypes.STRING, nil, nil, nil, "Identifies the instrument type relevant to the trade")
omi_siac_cts_input_cta_v2_8_b.fields.last_participant_reference_number = ProtoField.new("Last Participant Reference Number", "siac.cts.input.cta.v2.8.b.lastparticipantreferencenumber", ftypes.INT64, nil, nil, nil, "Last Participant Reference Number received by CTS on the individual line")
omi_siac_cts_input_cta_v2_8_b.fields.last_price_opening_reopening_luld_reference_price = ProtoField.new("Last Price Opening Reopening Luld Reference Price", "siac.cts.input.cta.v2.8.b.lastpriceopeningreopeningluldreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Last price for a security; when Security Status is set to LULD Reference Price, contains the Opening (Reopening) LULD Reference Price reported by the listing exchange. Implied 6 decimal places. Optional set to zero")
omi_siac_cts_input_cta_v2_8_b.fields.low_indication_price_lower_limit_price_band = ProtoField.new("Low Indication Price Lower Limit Price Band", "siac.cts.input.cta.v2.8.b.lowindicationpricelowerlimitpriceband", ftypes.DOUBLE, nil, nil, nil, "Low Indication Price for trading range or, when paired with LULD Trading Pause, the Lower Limit Price Band. Implied 6 decimal places. Optional set to zero")
omi_siac_cts_input_cta_v2_8_b.fields.message_category = ProtoField.new("Message Category", "siac.cts.input.cta.v2.8.b.messagecategory", ftypes.STRING, nil, nil, nil, "Message classification (Administrative, Control, Index, Market Status, Prior Day, Trade)")
omi_siac_cts_input_cta_v2_8_b.fields.message_count = ProtoField.new("Message Count", "siac.cts.input.cta.v2.8.b.messagecount", ftypes.UINT64, nil, nil, nil, "Count of messages received on the individual line since startup. Excludes Line Integrity and Sequence Information and Message Count Inquiry messages")
omi_siac_cts_input_cta_v2_8_b.fields.message_id = ProtoField.new("Message ID", "siac.cts.input.cta.v2.8.b.messageid", ftypes.UINT8, nil, nil, nil, "Identifies the individual message within the block, beginning with one (1) and incremented for subsequent messages within a block")
omi_siac_cts_input_cta_v2_8_b.fields.message_length = ProtoField.new("Message Length", "siac.cts.input.cta.v2.8.b.messagelength", ftypes.UINT16, nil, nil, nil, "Total message length inclusive of the Message Header and Message Body")
omi_siac_cts_input_cta_v2_8_b.fields.message_type = ProtoField.new("Message Type", "siac.cts.input.cta.v2.8.b.messagetype", ftypes.STRING, nil, nil, nil, "Together with Message Category identifies the message")
omi_siac_cts_input_cta_v2_8_b.fields.messages_in_block = ProtoField.new("Messages In Block", "siac.cts.input.cta.v2.8.b.messagesinblock", ftypes.UINT8, nil, nil, nil, "Number of messages contained in the block data")
omi_siac_cts_input_cta_v2_8_b.fields.nanoseconds = ProtoField.new("Nanoseconds", "siac.cts.input.cta.v2.8.b.nanoseconds", ftypes.UINT32, nil, nil, nil, "Nanosecond portion of the timestamp")
omi_siac_cts_input_cta_v2_8_b.fields.number_of_extensions = ProtoField.new("Number Of Extensions", "siac.cts.input.cta.v2.8.b.numberofextensions", ftypes.UINT8, nil, nil, nil, "Number of manual or automatic extensions the applicable auction has received. Optional set to zero")
omi_siac_cts_input_cta_v2_8_b.fields.offer_index_value = ProtoField.new("Offer Index Value", "siac.cts.input.cta.v2.8.b.offerindexvalue", ftypes.DOUBLE, nil, nil, nil, "Index value (not a price) representing the index's calculation formula using current Offer values of the component securities. Implied 6 decimal places")
omi_siac_cts_input_cta_v2_8_b.fields.original_fractional_trade_volume = ProtoField.new("Original Fractional Trade Volume", "siac.cts.input.cta.v2.8.b.originalfractionaltradevolume", ftypes.DOUBLE, nil, nil, nil, "Original total number of shares (represented in fraction) traded. Implied 6 decimal places")
omi_siac_cts_input_cta_v2_8_b.fields.original_participant_reference_number = ProtoField.new("Original Participant Reference Number", "siac.cts.input.cta.v2.8.b.originalparticipantreferencenumber", ftypes.INT64, nil, nil, nil, "Participant Reference Number of the original transaction being corrected, cancelled or errored")
omi_siac_cts_input_cta_v2_8_b.fields.original_prior_day_trade_date_and_time_utc = ProtoField.new("Original Prior Day Trade Date And Time", "siac.cts.input.cta.v2.8.b.originalpriordaytradedateandtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_siac_cts_input_cta_v2_8_b.fields.original_prior_day_trade_date_and_time = ProtoField.new("Original Prior Day Trade Date And Time", "siac.cts.input.cta.v2.8.b.originalpriordaytradedateandtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_siac_cts_input_cta_v2_8_b.fields.original_sale_condition = ProtoField.new("Original Sale Condition", "siac.cts.input.cta.v2.8.b.originalsalecondition", ftypes.STRING, nil, nil, nil, "Original Sale Condition. Four positional Category levels per Sale Condition table")
omi_siac_cts_input_cta_v2_8_b.fields.original_sellers_sale_days = ProtoField.new("Original Sellers Sale Days", "siac.cts.input.cta.v2.8.b.originalsellerssaledays", ftypes.UINT8, nil, nil, nil, "Original Seller's Sale Days. Allowed values 2 through 60. Optional set to zero")
omi_siac_cts_input_cta_v2_8_b.fields.original_short_sale_restriction_indicator = ProtoField.new("Original Short Sale Restriction Indicator", "siac.cts.input.cta.v2.8.b.originalshortsalerestrictionindicator", ftypes.STRING)
omi_siac_cts_input_cta_v2_8_b.fields.original_stop_stock_indicator = ProtoField.new("Original Stop Stock Indicator", "siac.cts.input.cta.v2.8.b.originalstopstockindicator", ftypes.STRING)
omi_siac_cts_input_cta_v2_8_b.fields.original_trade_price = ProtoField.new("Original Trade Price", "siac.cts.input.cta.v2.8.b.originaltradeprice", ftypes.DOUBLE, nil, nil, nil, "Original monetary value of an individual share. Implied 6 decimal places")
omi_siac_cts_input_cta_v2_8_b.fields.original_trade_through_exempt_indicator = ProtoField.new("Original Trade Through Exempt Indicator", "siac.cts.input.cta.v2.8.b.originaltradethroughexemptindicator", ftypes.STRING)
omi_siac_cts_input_cta_v2_8_b.fields.original_trade_volume = ProtoField.new("Original Trade Volume", "siac.cts.input.cta.v2.8.b.originaltradevolume", ftypes.UINT32, nil, nil, nil, "Original total number of shares traded")
omi_siac_cts_input_cta_v2_8_b.fields.participant_id = ProtoField.new("Participant ID", "siac.cts.input.cta.v2.8.b.participantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant or Processor that generated the message")
omi_siac_cts_input_cta_v2_8_b.fields.participant_reference_number = ProtoField.new("Participant Reference Number", "siac.cts.input.cta.v2.8.b.participantreferencenumber", ftypes.INT64, nil, nil, nil, "Unique reference number per Participant ID, Trade Reporting Facility, and Security Symbol; encodes a 6-byte ASCII Regional Reference Number in the low 6 bytes with the upper 2 bytes set to binary zero")
omi_siac_cts_input_cta_v2_8_b.fields.previous_block_sequence_number = ProtoField.new("Previous Block Sequence Number", "siac.cts.input.cta.v2.8.b.previousblocksequencenumber", ftypes.UINT32, nil, nil, nil, "Block Sequence Number prior to the gap that triggered the Warning")
omi_siac_cts_input_cta_v2_8_b.fields.previous_participant_reference_number = ProtoField.new("Previous Participant Reference Number", "siac.cts.input.cta.v2.8.b.previousparticipantreferencenumber", ftypes.INT64, nil, nil, nil, "Participant Reference Number prior to the gap that triggered the Warning")
omi_siac_cts_input_cta_v2_8_b.fields.prior_day_trade_date_and_time_utc = ProtoField.new("Prior Day Trade Date And Time", "siac.cts.input.cta.v2.8.b.priordaytradedateandtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_siac_cts_input_cta_v2_8_b.fields.prior_day_trade_date_and_time = ProtoField.new("Prior Day Trade Date And Time", "siac.cts.input.cta.v2.8.b.priordaytradedateandtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_siac_cts_input_cta_v2_8_b.fields.reserved = ProtoField.new("Reserved", "siac.cts.input.cta.v2.8.b.reserved", ftypes.BYTES, nil, nil, nil, "Reserved for Future Use (TBD), space filled")
omi_siac_cts_input_cta_v2_8_b.fields.reserved_3 = ProtoField.new("Reserved 3", "siac.cts.input.cta.v2.8.b.reserved3", ftypes.BYTES, nil, nil, nil, "Reserved for future use (TBD)")
omi_siac_cts_input_cta_v2_8_b.fields.reserved_62 = ProtoField.new("Reserved 62", "siac.cts.input.cta.v2.8.b.reserved62", ftypes.BYTES, nil, nil, nil, "Reserved for future use (TBD)")
omi_siac_cts_input_cta_v2_8_b.fields.sale_condition = ProtoField.new("Sale Condition", "siac.cts.input.cta.v2.8.b.salecondition", ftypes.STRING, nil, nil, nil, "Sale Condition for Long-form messages. Four positional Category levels per Sale Condition table")
omi_siac_cts_input_cta_v2_8_b.fields.sale_condition_category = ProtoField.new("Sale Condition Category", "siac.cts.input.cta.v2.8.b.saleconditioncategory", ftypes.STRING, nil, nil, nil, "Identifies the Sale Condition Category level associated with a Short Trade")
omi_siac_cts_input_cta_v2_8_b.fields.sale_condition_short = ProtoField.new("Sale Condition", "siac.cts.input.cta.v2.8.b.saleconditionshort", ftypes.STRING, nil, nil, nil, "Sale Condition for Short-form messages. Must belong to the Sale Condition Category given in the message")
omi_siac_cts_input_cta_v2_8_b.fields.seconds_utc = ProtoField.new("Seconds", "siac.cts.input.cta.v2.8.b.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Number of seconds since Unix epoch 1/1/1970 00:00:00 UTC")
omi_siac_cts_input_cta_v2_8_b.fields.seconds = ProtoField.new("Seconds", "siac.cts.input.cta.v2.8.b.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Number of seconds since Unix epoch 1/1/1970 00:00:00 UTC")
omi_siac_cts_input_cta_v2_8_b.fields.security_status = ProtoField.new("Security Status", "siac.cts.input.cta.v2.8.b.securitystatus", ftypes.STRING, nil, nil, nil, "Trading action related to the transaction")
omi_siac_cts_input_cta_v2_8_b.fields.security_symbol = ProtoField.new("Security Symbol", "siac.cts.input.cta.v2.8.b.securitysymbol", ftypes.STRING, nil, nil, nil, "Left justified, space-filled. Root symbol may be 1 to 6 characters with remaining characters available for possible suffixes")
omi_siac_cts_input_cta_v2_8_b.fields.security_symbol_short = ProtoField.new("Security Symbol", "siac.cts.input.cta.v2.8.b.securitysymbolshort", ftypes.STRING, nil, nil, nil, "Left justified, space-filled. Short form security symbol used in Short Trade messages")
omi_siac_cts_input_cta_v2_8_b.fields.sell_volume = ProtoField.new("Sell Volume", "siac.cts.input.cta.v2.8.b.sellvolume", ftypes.UINT32, nil, nil, nil, "Reported imbalance of sell orders without matching buy orders for the security for a Participant")
omi_siac_cts_input_cta_v2_8_b.fields.sellers_sale_days = ProtoField.new("Sellers Sale Days", "siac.cts.input.cta.v2.8.b.sellerssaledays", ftypes.UINT8, nil, nil, nil, "Number of days that may elapse before delivery of the security. Allowed values 2 through 60. Optional set to zero")
omi_siac_cts_input_cta_v2_8_b.fields.short_sale_restriction_indicator = ProtoField.new("Short Sale Restriction Indicator", "siac.cts.input.cta.v2.8.b.shortsalerestrictionindicator", ftypes.STRING, nil, nil, nil, "Identifies whether or not a Short Sale Restriction is in effect by the Primary Listing Market for a security")
omi_siac_cts_input_cta_v2_8_b.fields.stop_stock_indicator = ProtoField.new("Stop Stock Indicator", "siac.cts.input.cta.v2.8.b.stopstockindicator", ftypes.STRING, nil, nil, nil, "Identifies whether a trade is considered a stop stock at the time of the trade")
omi_siac_cts_input_cta_v2_8_b.fields.timestamp_1_utc = ProtoField.new("Timestamp 1", "siac.cts.input.cta.v2.8.b.timestamp1.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Participant-provided timestamp")
omi_siac_cts_input_cta_v2_8_b.fields.timestamp_1 = ProtoField.new("Timestamp 1", "siac.cts.input.cta.v2.8.b.timestamp1", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Participant-provided timestamp")
omi_siac_cts_input_cta_v2_8_b.fields.timestamp_2_utc = ProtoField.new("Timestamp 2", "siac.cts.input.cta.v2.8.b.timestamp2.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_siac_cts_input_cta_v2_8_b.fields.timestamp_2 = ProtoField.new("Timestamp 2", "siac.cts.input.cta.v2.8.b.timestamp2", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_siac_cts_input_cta_v2_8_b.fields.total_trades = ProtoField.new("Total Trades", "siac.cts.input.cta.v2.8.b.totaltrades", ftypes.UINT32, nil, nil, nil, "Total number of trade transactions executed from a Participant. Optional set to zero")
omi_siac_cts_input_cta_v2_8_b.fields.trade_price = ProtoField.new("Trade Price", "siac.cts.input.cta.v2.8.b.tradeprice", ftypes.DOUBLE, nil, nil, nil, "Monetary value of an individual share at the time of the trade. Implied 6 decimal places. Optional set to zero")
omi_siac_cts_input_cta_v2_8_b.fields.trade_price_short = ProtoField.new("Trade Price", "siac.cts.input.cta.v2.8.b.tradepriceshort", ftypes.DOUBLE, nil, nil, nil, "Monetary value of an individual share at the time of the trade (short form). Implied 2 decimal places")
omi_siac_cts_input_cta_v2_8_b.fields.trade_reporting_facility_id = ProtoField.new("Trade Reporting Facility Id", "siac.cts.input.cta.v2.8.b.tradereportingfacilityid", ftypes.STRING, nil, nil, nil, "Identifies the Participant with whom a Trade Reporting Facility (TRF) has been formed. Space-filled when TRF Not Applicable")
omi_siac_cts_input_cta_v2_8_b.fields.trade_through_exempt_indicator = ProtoField.new("Trade Through Exempt Indicator", "siac.cts.input.cta.v2.8.b.tradethroughexemptindicator", ftypes.STRING, nil, nil, nil, "Denotes whether or not a trade is exempt (Rule 611) and, when used jointly with certain Sale Conditions, describes the characteristics of a particular trade")
omi_siac_cts_input_cta_v2_8_b.fields.trade_volume = ProtoField.new("Trade Volume", "siac.cts.input.cta.v2.8.b.tradevolume", ftypes.UINT32, nil, nil, nil, "Total number of shares traded in a single transaction for an individual security")
omi_siac_cts_input_cta_v2_8_b.fields.trade_volume_short = ProtoField.new("Trade Volume", "siac.cts.input.cta.v2.8.b.tradevolumeshort", ftypes.UINT16, nil, nil, nil, "Total number of shares traded in a single transaction for an individual security (short form)")
omi_siac_cts_input_cta_v2_8_b.fields.trading_status_id = ProtoField.new("Trading Status Id", "siac.cts.input.cta.v2.8.b.tradingstatusid", ftypes.UINT32, nil, nil, nil, "Unique identifier for each Trading Status Message; used to eliminate duplicate Trading Status messages received over CQS and CTS input lines")
omi_siac_cts_input_cta_v2_8_b.fields.version = ProtoField.new("Version", "siac.cts.input.cta.v2.8.b.version", ftypes.UINT8, nil, nil, nil, "Designates the Cta binary protocol version")

-- Siac Cts Input Cta 2.8.b Framing
omi_siac_cts_input_cta_v2_8_b.fields.block_header = ProtoField.new("Block Header", "siac.cts.input.cta.v2.8.b.blockheader", ftypes.STRING, nil, nil, nil, "Cta participant input block header")
omi_siac_cts_input_cta_v2_8_b.fields.message = ProtoField.new("Message", "siac.cts.input.cta.v2.8.b.message", ftypes.STRING, nil, nil, nil, "Cta participant input message")
omi_siac_cts_input_cta_v2_8_b.fields.message_header = ProtoField.new("Message Header", "siac.cts.input.cta.v2.8.b.messageheader", ftypes.STRING, nil, nil, nil, "Cta participant input message header (26 bytes)")
omi_siac_cts_input_cta_v2_8_b.fields.packet = ProtoField.new("Packet", "siac.cts.input.cta.v2.8.b.packet", ftypes.STRING, nil, nil, nil, "Cta Tcp Participant Input Block")

-- Siac Cts Input 2.8.b Application Messages
omi_siac_cts_input_cta_v2_8_b.fields.approximate_trades_and_total_dollar_value_message = ProtoField.new("Approximate Trades And Total Dollar Value Message", "siac.cts.input.cta.v2.8.b.approximatetradesandtotaldollarvaluemessage", ftypes.STRING, nil, nil, nil, "Allows a Participant to report the total trades and total dollar value of trades at their respective market centers.")
omi_siac_cts_input_cta_v2_8_b.fields.auction_status_message = ProtoField.new("Auction Status Message", "siac.cts.input.cta.v2.8.b.auctionstatusmessage", ftypes.STRING, nil, nil, nil, "Transmitted when a Participant in a CTA eligible security requires Auction Information. Initial Auction Collar is published after the LULD Trading Pause.")
omi_siac_cts_input_cta_v2_8_b.fields.bid_and_offer_index_message = ProtoField.new("Bid And Offer Index Message", "siac.cts.input.cta.v2.8.b.bidandofferindexmessage", ftypes.STRING, nil, nil, nil, "Contains the Bid and Offer index values.")
omi_siac_cts_input_cta_v2_8_b.fields.crossing_session_message = ProtoField.new("Crossing Session Message", "siac.cts.input.cta.v2.8.b.crossingsessionmessage", ftypes.STRING, nil, nil, nil, "Used to report the total volume and dollar value of trades transacted after the close of a Participant's regular session.")
omi_siac_cts_input_cta_v2_8_b.fields.end_of_day_message = ProtoField.new("End Of Day Message", "siac.cts.input.cta.v2.8.b.endofdaymessage", ftypes.BYTES, nil, nil, nil, "Sent by CTS to a Participant to indicate that the Participant should not transmit any further messages to CTS. Consists of the Message Header only.")
omi_siac_cts_input_cta_v2_8_b.fields.fractional_long_trade_message = ProtoField.new("Fractional Long Trade Message", "siac.cts.input.cta.v2.8.b.fractionallongtrademessage", ftypes.STRING, nil, nil, nil, "Used to report trade information for CTA eligible Equity, Local Issues or Bonds in fractional volume.")
omi_siac_cts_input_cta_v2_8_b.fields.fractional_prior_day_trade_cancel_error_message = ProtoField.new("Fractional Prior Day Trade Cancel Error Message", "siac.cts.input.cta.v2.8.b.fractionalpriordaytradecancelerrormessage", ftypes.STRING, nil, nil, nil, "Reports the cancellation or error of a fractional trade or correction originally reported earlier than the current day.")
omi_siac_cts_input_cta_v2_8_b.fields.fractional_prior_day_trade_correction_message = ProtoField.new("Fractional Prior Day Trade Correction Message", "siac.cts.input.cta.v2.8.b.fractionalpriordaytradecorrectionmessage", ftypes.STRING, nil, nil, nil, "Used to correct a prior day transaction when either the original or corrected volume is a fractional value.")
omi_siac_cts_input_cta_v2_8_b.fields.fractional_prior_day_trade_message = ProtoField.new("Fractional Prior Day Trade Message", "siac.cts.input.cta.v2.8.b.fractionalpriordaytrademessage", ftypes.STRING, nil, nil, nil, "Reports a trade with fractional volume which occurred earlier than the current trading day and was not reported.")
omi_siac_cts_input_cta_v2_8_b.fields.fractional_short_trade_message = ProtoField.new("Fractional Short Trade Message", "siac.cts.input.cta.v2.8.b.fractionalshorttrademessage", ftypes.STRING, nil, nil, nil, "Reports trade information with fractional volume when the trade meets all criteria for the compact Short format; otherwise the Long Trade or Fractional Long Trade message is used.")
omi_siac_cts_input_cta_v2_8_b.fields.fractional_trade_correction_message = ProtoField.new("Fractional Trade Correction Message", "siac.cts.input.cta.v2.8.b.fractionaltradecorrectionmessage", ftypes.STRING, nil, nil, nil, "Used to correct a trade when the corrected Trade Volume is a fractional value.")
omi_siac_cts_input_cta_v2_8_b.fields.index_message = ProtoField.new("Index Message", "siac.cts.input.cta.v2.8.b.indexmessage", ftypes.STRING, nil, nil, nil, "Contains the index and the index value.")
omi_siac_cts_input_cta_v2_8_b.fields.line_integrity_message = ProtoField.new("Line Integrity Message", "siac.cts.input.cta.v2.8.b.lineintegritymessage", ftypes.BYTES, nil, nil, nil, "Consists of the Message Header only. Bidirectional. Used for line keepalive; Block Sequence Number is not incremented for Participant-to-CTS Line Integrity messages.")
omi_siac_cts_input_cta_v2_8_b.fields.long_trade_message = ProtoField.new("Long Trade Message", "siac.cts.input.cta.v2.8.b.longtrademessage", ftypes.STRING, nil, nil, nil, "Used to report trade information for CTA eligible Equity, Local Issue or Bonds.")
omi_siac_cts_input_cta_v2_8_b.fields.prior_day_trade_cancel_error_message = ProtoField.new("Prior Day Trade Cancel Error Message", "siac.cts.input.cta.v2.8.b.priordaytradecancelerrormessage", ftypes.STRING, nil, nil, nil, "Used to cancel or error a trade or correction originally reported earlier than the current day.")
omi_siac_cts_input_cta_v2_8_b.fields.prior_day_trade_correction_message = ProtoField.new("Prior Day Trade Correction Message", "siac.cts.input.cta.v2.8.b.priordaytradecorrectionmessage", ftypes.STRING, nil, nil, nil, "Used to correct a transaction originally reported earlier than the current day.")
omi_siac_cts_input_cta_v2_8_b.fields.prior_day_trade_message = ProtoField.new("Prior Day Trade Message", "siac.cts.input.cta.v2.8.b.priordaytrademessage", ftypes.STRING, nil, nil, nil, "Reports a CTA eligible Equity, Local Issue or Bond transaction which occurred earlier than the current trading day and was not reported.")
omi_siac_cts_input_cta_v2_8_b.fields.rejection_message = ProtoField.new("Rejection Message", "siac.cts.input.cta.v2.8.b.rejectionmessage", ftypes.STRING, nil, nil, nil, "Used for all errors to notify a Participant that CTS has found an error in the Block Header, Message Header or Message body of a Participant Input message.")
omi_siac_cts_input_cta_v2_8_b.fields.sequence_information_and_message_count_inquiry_message = ProtoField.new("Sequence Information And Message Count Inquiry Message", "siac.cts.input.cta.v2.8.b.sequenceinformationandmessagecountinquirymessage", ftypes.BYTES, nil, nil, nil, "Sent by Participants and the CTS processor to synchronize message sequence numbers. Consists of the Message Header only. Block Sequence Number must be set to Zero.")
omi_siac_cts_input_cta_v2_8_b.fields.sequence_information_and_message_count_response_message = ProtoField.new("Sequence Information And Message Count Response Message", "siac.cts.input.cta.v2.8.b.sequenceinformationandmessagecountresponsemessage", ftypes.STRING, nil, nil, nil, "Generated by CTS to a Participant in response to a Sequence Information and Message Count Inquiry message. Transmitted in a separate block.")
omi_siac_cts_input_cta_v2_8_b.fields.short_trade_message = ProtoField.new("Short Trade Message", "siac.cts.input.cta.v2.8.b.shorttrademessage", ftypes.STRING, nil, nil, nil, "Reports trade information for CTA eligible Equity, Local Issues or Bonds when the trade meets all criteria for the compact Short format; otherwise the Long Trade message is used.")
omi_siac_cts_input_cta_v2_8_b.fields.start_of_day_message = ProtoField.new("Start Of Day Message", "siac.cts.input.cta.v2.8.b.startofdaymessage", ftypes.BYTES, nil, nil, nil, "Sent by CTS to a Participant to indicate CTS' readiness to accept data transmission. Consists of the Message Header only.")
omi_siac_cts_input_cta_v2_8_b.fields.test_message = ProtoField.new("Test Message", "siac.cts.input.cta.v2.8.b.testmessage", ftypes.STRING, nil, nil, nil, "Generated by CTS or a Participant to exercise the line and verify transmission integrity. Transmitted as the only message in a block.")
omi_siac_cts_input_cta_v2_8_b.fields.trade_cancel_error_message = ProtoField.new("Trade Cancel Error Message", "siac.cts.input.cta.v2.8.b.tradecancelerrormessage", ftypes.STRING, nil, nil, nil, "Allows a Participant to cancel or error trade reports for CTA eligible Equity, Local Issue or Bond originally reported using a fixed message format.")
omi_siac_cts_input_cta_v2_8_b.fields.trade_correction_message = ProtoField.new("Trade Correction Message", "siac.cts.input.cta.v2.8.b.tradecorrectionmessage", ftypes.STRING, nil, nil, nil, "Used to correct CTA eligible Equity, Local Issue or Bond trade information.")
omi_siac_cts_input_cta_v2_8_b.fields.trading_status_message = ProtoField.new("Trading Status Message", "siac.cts.input.cta.v2.8.b.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "Allows a Participant that is the listing exchange to notify CTS of Trading Halts, Resumes, Indications, Imbalances, Short Sale Restriction Indicators and LULD Reference Prices. Bidirectional.")
omi_siac_cts_input_cta_v2_8_b.fields.warning_message = ProtoField.new("Warning Message", "siac.cts.input.cta.v2.8.b.warningmessage", ftypes.STRING, nil, nil, nil, "Sent from CTS to a Participant in response to a Block Sequence Number Gap. The block will still be processed by CTS.")

-- Siac Cts Input Cta 2.8.b Generated Fields
omi_siac_cts_input_cta_v2_8_b.fields.message_index = ProtoField.new("Message Index", "siac.cts.input.cta.v2.8.b.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_siac_cts_input_cta_v2_8_b.experts.block_size_too_small = ProtoExpert.new("siac.cts.input.cta.v2.8.b.blocksizetoosmall", "Block Size too small to reach the end of its Block Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_siac_cts_input_cta_v2_8_b.experts.block_checksum_incorrect = ProtoExpert.new("siac.cts.input.cta.v2.8.b.blockchecksumincorrect", "Block Checksum incorrect: not the checksum of the bytes it covers", expert.group.CHECKSUM, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Siac Cts Input Cta 2.8.b Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
siac_cts_input_cta_v2_8_b.timestamp_format = 3

-- Checksums are verified only where the reader asks
siac_cts_input_cta_v2_8_b.verify_checksums = false


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Siac Cts Input Cta 2.8.b Element Dissection Options
show.application_messages = true
show.headers = true
show.structs = true
show.padding = false
show.indexes = true

-- Register Siac Cts Input Cta 2.8.b Show Options
omi_siac_cts_input_cta_v2_8_b.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_siac_cts_input_cta_v2_8_b.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_siac_cts_input_cta_v2_8_b.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_siac_cts_input_cta_v2_8_b.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_siac_cts_input_cta_v2_8_b.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_siac_cts_input_cta_v2_8_b.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

omi_siac_cts_input_cta_v2_8_b.prefs.verify_checksums = Pref.bool("Verify Checksums", false, "Compute each checksum the protocol carries and compare it with the one sent. Off by default: a capture taken on the sending host often holds checksums filled in after it was captured")

-- Handle changed preferences
function omi_siac_cts_input_cta_v2_8_b.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_siac_cts_input_cta_v2_8_b.prefs.show_application_messages then
    show.application_messages = omi_siac_cts_input_cta_v2_8_b.prefs.show_application_messages
  end
  if show.headers ~= omi_siac_cts_input_cta_v2_8_b.prefs.show_headers then
    show.headers = omi_siac_cts_input_cta_v2_8_b.prefs.show_headers
  end
  if show.padding ~= omi_siac_cts_input_cta_v2_8_b.prefs.show_padding then
    show.padding = omi_siac_cts_input_cta_v2_8_b.prefs.show_padding
  end
  if show.structs ~= omi_siac_cts_input_cta_v2_8_b.prefs.show_structs then
    show.structs = omi_siac_cts_input_cta_v2_8_b.prefs.show_structs
  end
  if show.indexes ~= omi_siac_cts_input_cta_v2_8_b.prefs.show_indexes then
    show.indexes = omi_siac_cts_input_cta_v2_8_b.prefs.show_indexes
  end
  if siac_cts_input_cta_v2_8_b.timestamp_format ~= omi_siac_cts_input_cta_v2_8_b.prefs.timestamp_format then
    siac_cts_input_cta_v2_8_b.timestamp_format = omi_siac_cts_input_cta_v2_8_b.prefs.timestamp_format
  end
  if siac_cts_input_cta_v2_8_b.verify_checksums ~= omi_siac_cts_input_cta_v2_8_b.prefs.verify_checksums then
    siac_cts_input_cta_v2_8_b.verify_checksums = omi_siac_cts_input_cta_v2_8_b.prefs.verify_checksums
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


-- Sum checksum: every byte of the range added, those of the checksum itself left out, reduced by the modulus
local function checksum_sum(range, skip, length, modulus)
  local bytes = range:bytes()
  local sum = 0

  for index = 0, bytes:len() - 1 do
    if index < skip or index >= skip + length then
      sum = sum + bytes:get_index(index)
    end
  end

  return sum % modulus
end
-----------------------------------------------------------------------
-- Siac Cts Input Cta 2.8.b Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction Collar Lower Threshold Price: Latest lower threshold price of the Auction Collar. Implied
-- 6 decimal places. Optional set to zero

siac_cts_input_cta_v2_8_b.auction_collar_lower_threshold_price = {}

-- Size: Auction Collar Lower Threshold Price
siac_cts_input_cta_v2_8_b.auction_collar_lower_threshold_price.size = 8

-- Parse: Auction Collar Lower Threshold Price
siac_cts_input_cta_v2_8_b.auction_collar_lower_threshold_price.parse = TvbRange.uint64

-- Display: Auction Collar Lower Threshold Price
siac_cts_input_cta_v2_8_b.auction_collar_lower_threshold_price.display = function(value)
  return "Auction Collar Lower Threshold Price: "..value
end

-- Translate: Auction Collar Lower Threshold Price
siac_cts_input_cta_v2_8_b.auction_collar_lower_threshold_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Lower Threshold Price
siac_cts_input_cta_v2_8_b.auction_collar_lower_threshold_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.auction_collar_lower_threshold_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_input_cta_v2_8_b.auction_collar_lower_threshold_price.parse(range)
  local value = siac_cts_input_cta_v2_8_b.auction_collar_lower_threshold_price.translate(raw)
  local display = siac_cts_input_cta_v2_8_b.auction_collar_lower_threshold_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.auction_collar_lower_threshold_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Reference Price: Price used by the exchange to establish the Auction Collar.
-- Implied 6 decimal places. Optional set to zero

siac_cts_input_cta_v2_8_b.auction_collar_reference_price = {}

-- Size: Auction Collar Reference Price
siac_cts_input_cta_v2_8_b.auction_collar_reference_price.size = 8

-- Parse: Auction Collar Reference Price
siac_cts_input_cta_v2_8_b.auction_collar_reference_price.parse = TvbRange.uint64

-- Display: Auction Collar Reference Price
siac_cts_input_cta_v2_8_b.auction_collar_reference_price.display = function(value)
  return "Auction Collar Reference Price: "..value
end

-- Translate: Auction Collar Reference Price
siac_cts_input_cta_v2_8_b.auction_collar_reference_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Reference Price
siac_cts_input_cta_v2_8_b.auction_collar_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.auction_collar_reference_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_input_cta_v2_8_b.auction_collar_reference_price.parse(range)
  local value = siac_cts_input_cta_v2_8_b.auction_collar_reference_price.translate(raw)
  local display = siac_cts_input_cta_v2_8_b.auction_collar_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.auction_collar_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Upper Threshold Price: Latest upper threshold price of the Auction Collar. Implied
-- 6 decimal places. Optional set to zero

siac_cts_input_cta_v2_8_b.auction_collar_upper_threshold_price = {}

-- Size: Auction Collar Upper Threshold Price
siac_cts_input_cta_v2_8_b.auction_collar_upper_threshold_price.size = 8

-- Parse: Auction Collar Upper Threshold Price
siac_cts_input_cta_v2_8_b.auction_collar_upper_threshold_price.parse = TvbRange.uint64

-- Display: Auction Collar Upper Threshold Price
siac_cts_input_cta_v2_8_b.auction_collar_upper_threshold_price.display = function(value)
  return "Auction Collar Upper Threshold Price: "..value
end

-- Translate: Auction Collar Upper Threshold Price
siac_cts_input_cta_v2_8_b.auction_collar_upper_threshold_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Upper Threshold Price
siac_cts_input_cta_v2_8_b.auction_collar_upper_threshold_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.auction_collar_upper_threshold_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_input_cta_v2_8_b.auction_collar_upper_threshold_price.parse(range)
  local value = siac_cts_input_cta_v2_8_b.auction_collar_upper_threshold_price.translate(raw)
  local display = siac_cts_input_cta_v2_8_b.auction_collar_upper_threshold_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.auction_collar_upper_threshold_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Index Value: Index value (not a price) representing the index's calculation formula using
-- current Bid values of the component securities. Implied 6 decimal places

siac_cts_input_cta_v2_8_b.bid_index_value = {}

-- Size: Bid Index Value
siac_cts_input_cta_v2_8_b.bid_index_value.size = 8

-- Parse: Bid Index Value
siac_cts_input_cta_v2_8_b.bid_index_value.parse = TvbRange.int64

-- Display: Bid Index Value
siac_cts_input_cta_v2_8_b.bid_index_value.display = function(value)
  return "Bid Index Value: "..value
end

-- Translate: Bid Index Value
siac_cts_input_cta_v2_8_b.bid_index_value.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Bid Index Value
siac_cts_input_cta_v2_8_b.bid_index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.bid_index_value.size
  local range = buffer(offset, length)
  local raw = siac_cts_input_cta_v2_8_b.bid_index_value.parse(range)
  local value = siac_cts_input_cta_v2_8_b.bid_index_value.translate(raw)
  local display = siac_cts_input_cta_v2_8_b.bid_index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.bid_index_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Checksum: Lower 2 bytes of the 4-byte sum of all bytes in the block, excluding this Block
-- Checksum field

siac_cts_input_cta_v2_8_b.block_checksum = {}

-- Size: Block Checksum
siac_cts_input_cta_v2_8_b.block_checksum.size = 2

-- Parse: Block Checksum
siac_cts_input_cta_v2_8_b.block_checksum.parse = TvbRange.uint

-- Display: Block Checksum
siac_cts_input_cta_v2_8_b.block_checksum.display = function(value)
  return "Block Checksum: "..value
end

-- Dissect: Block Checksum
siac_cts_input_cta_v2_8_b.block_checksum.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.block_checksum.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.block_checksum.parse(range)
  local display = siac_cts_input_cta_v2_8_b.block_checksum.display(value, buffer, offset, packet, parent)

  local item = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.block_checksum, range, value, display)

  -- Verified only where the reader asks: the sum of the bytes covered, its own left out
  if siac_cts_input_cta_v2_8_b.verify_checksums then
    local start = offset - 8
    local computed = checksum_sum(buffer(start, buffer:len() - start), offset - start, length, 65536)

    if computed == nil then
      tree.append_text(item, " [unverified]")
    elseif computed == value then
      tree.append_text(item, " [correct]")
    else
      tree.append_text(item, " [incorrect, should be "..computed.."]")
      item:add_proto_expert_info(omi_siac_cts_input_cta_v2_8_b.experts.block_checksum_incorrect, "Block Checksum incorrect: "..value..", should be "..computed)
    end
  else
    tree.append_text(item, " [unverified]")
  end

  return offset + length, value
end

-- ***********************************************************************
-- Block Pad Byte: Binary zero pad byte present when the block would otherwise be an odd number of
-- bytes

siac_cts_input_cta_v2_8_b.block_pad_byte = {}

-- Size: Block Pad Byte
siac_cts_input_cta_v2_8_b.block_pad_byte.size = 1

-- Parse: Block Pad Byte
siac_cts_input_cta_v2_8_b.block_pad_byte.parse = TvbRange.uint

-- Display: Block Pad Byte
siac_cts_input_cta_v2_8_b.block_pad_byte.display = function(value)
  return "Block Pad Byte: "..value
end

-- Dissect: Block Pad Byte
siac_cts_input_cta_v2_8_b.block_pad_byte.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.block_pad_byte.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.block_pad_byte.parse(range)
  local display = siac_cts_input_cta_v2_8_b.block_pad_byte.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.block_pad_byte, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Separator: Fixed 2-byte sequence 0xA5 0x5A that precedes every block. Not included in Block
-- Size.

siac_cts_input_cta_v2_8_b.block_separator = {}

-- Size: Block Separator
siac_cts_input_cta_v2_8_b.block_separator.size = 2

-- Parse: Block Separator
siac_cts_input_cta_v2_8_b.block_separator.parse = TvbRange.uint

-- Display: Block Separator
siac_cts_input_cta_v2_8_b.block_separator.display = function(value)
  return "Block Separator: "..value
end

-- Dissect: Block Separator
siac_cts_input_cta_v2_8_b.block_separator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.block_separator.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.block_separator.parse(range)
  local display = siac_cts_input_cta_v2_8_b.block_separator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.block_separator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Sequence Number: Sequential block sequence number; rolls over after 4,294,967,295

siac_cts_input_cta_v2_8_b.block_sequence_number = {}

-- Size: Block Sequence Number
siac_cts_input_cta_v2_8_b.block_sequence_number.size = 4

-- Parse: Block Sequence Number
siac_cts_input_cta_v2_8_b.block_sequence_number.parse = TvbRange.uint

-- Display: Block Sequence Number
siac_cts_input_cta_v2_8_b.block_sequence_number.display = function(value)
  return "Block Sequence Number: "..value
end

-- Dissect: Block Sequence Number
siac_cts_input_cta_v2_8_b.block_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.block_sequence_number.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.block_sequence_number.parse(range)
  local display = siac_cts_input_cta_v2_8_b.block_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.block_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Size: Size in bytes of the entire transmission block

siac_cts_input_cta_v2_8_b.block_size = {}

-- Size: Block Size
siac_cts_input_cta_v2_8_b.block_size.size = 2

-- Parse: Block Size
siac_cts_input_cta_v2_8_b.block_size.parse = TvbRange.uint

-- Display: Block Size
siac_cts_input_cta_v2_8_b.block_size.display = function(value)
  return "Block Size: "..value
end

-- Dissect: Block Size
siac_cts_input_cta_v2_8_b.block_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.block_size.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.block_size.parse(range)
  local display = siac_cts_input_cta_v2_8_b.block_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.block_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Volume: Reported imbalance of buy orders without matching sell orders for the security for a
-- Participant. Optional set to zero

siac_cts_input_cta_v2_8_b.buy_volume = {}

-- Size: Buy Volume
siac_cts_input_cta_v2_8_b.buy_volume.size = 4

-- Parse: Buy Volume
siac_cts_input_cta_v2_8_b.buy_volume.parse = TvbRange.uint

-- Display: Buy Volume
siac_cts_input_cta_v2_8_b.buy_volume.display = function(value)
  return "Buy Volume: "..value
end

-- Dissect: Buy Volume
siac_cts_input_cta_v2_8_b.buy_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.buy_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.buy_volume.parse(range)
  local display = siac_cts_input_cta_v2_8_b.buy_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.buy_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Error Action: Denotes whether the referenced transaction is to be cancelled or errored

siac_cts_input_cta_v2_8_b.cancel_error_action = {}

-- Size: Cancel Error Action
siac_cts_input_cta_v2_8_b.cancel_error_action.size = 1

-- Parse: Cancel Error Action
siac_cts_input_cta_v2_8_b.cancel_error_action.parse = TvbRange.string

-- Display: Cancel Error Action
siac_cts_input_cta_v2_8_b.cancel_error_action.labels = {
  ["1"] = "Cancel Error Action: Cancel (1)",
  ["2"] = "Cancel Error Action: Error (2)",
}

siac_cts_input_cta_v2_8_b.cancel_error_action.display = function(value)
  return siac_cts_input_cta_v2_8_b.cancel_error_action.labels[value] or "Cancel Error Action: Unknown("..value..")"
end

-- Dissect: Cancel Error Action
siac_cts_input_cta_v2_8_b.cancel_error_action.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.cancel_error_action.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.cancel_error_action.parse(range)
  local display = siac_cts_input_cta_v2_8_b.cancel_error_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.cancel_error_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Fractional Trade Volume: Corrected total number of shares (represented in fraction)
-- traded. Implied 6 decimal places

siac_cts_input_cta_v2_8_b.corrected_fractional_trade_volume = {}

-- Size: Corrected Fractional Trade Volume
siac_cts_input_cta_v2_8_b.corrected_fractional_trade_volume.size = 8

-- Parse: Corrected Fractional Trade Volume
siac_cts_input_cta_v2_8_b.corrected_fractional_trade_volume.parse = TvbRange.uint64

-- Display: Corrected Fractional Trade Volume
siac_cts_input_cta_v2_8_b.corrected_fractional_trade_volume.display = function(value)
  return "Corrected Fractional Trade Volume: "..value
end

-- Translate: Corrected Fractional Trade Volume
siac_cts_input_cta_v2_8_b.corrected_fractional_trade_volume.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Corrected Fractional Trade Volume
siac_cts_input_cta_v2_8_b.corrected_fractional_trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.corrected_fractional_trade_volume.size
  local range = buffer(offset, length)
  local raw = siac_cts_input_cta_v2_8_b.corrected_fractional_trade_volume.parse(range)
  local value = siac_cts_input_cta_v2_8_b.corrected_fractional_trade_volume.translate(raw)
  local display = siac_cts_input_cta_v2_8_b.corrected_fractional_trade_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.corrected_fractional_trade_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Sale Condition: Corrected Sale Condition. Four positional Category levels per Sale
-- Condition table

siac_cts_input_cta_v2_8_b.corrected_sale_condition = {}

-- Size: Corrected Sale Condition
siac_cts_input_cta_v2_8_b.corrected_sale_condition.size = 4

-- Display: Corrected Sale Condition
siac_cts_input_cta_v2_8_b.corrected_sale_condition.display = function(value)
  return "Corrected Sale Condition: "..value
end

-- Dissect: Corrected Sale Condition
siac_cts_input_cta_v2_8_b.corrected_sale_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.corrected_sale_condition.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cts_input_cta_v2_8_b.corrected_sale_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.corrected_sale_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Sellers Sale Days: Corrected Seller's Sale Days. Allowed values 2 through 60. Optional
-- set to zero

siac_cts_input_cta_v2_8_b.corrected_sellers_sale_days = {}

-- Size: Corrected Sellers Sale Days
siac_cts_input_cta_v2_8_b.corrected_sellers_sale_days.size = 1

-- Parse: Corrected Sellers Sale Days
siac_cts_input_cta_v2_8_b.corrected_sellers_sale_days.parse = TvbRange.uint

-- Display: Corrected Sellers Sale Days
siac_cts_input_cta_v2_8_b.corrected_sellers_sale_days.display = function(value)
  return "Corrected Sellers Sale Days: "..value
end

-- Dissect: Corrected Sellers Sale Days
siac_cts_input_cta_v2_8_b.corrected_sellers_sale_days.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.corrected_sellers_sale_days.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.corrected_sellers_sale_days.parse(range)
  local display = siac_cts_input_cta_v2_8_b.corrected_sellers_sale_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.corrected_sellers_sale_days, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Short Sale Restriction Indicator

siac_cts_input_cta_v2_8_b.corrected_short_sale_restriction_indicator = {}

-- Size: Corrected Short Sale Restriction Indicator
siac_cts_input_cta_v2_8_b.corrected_short_sale_restriction_indicator.size = 1

-- Parse: Corrected Short Sale Restriction Indicator
siac_cts_input_cta_v2_8_b.corrected_short_sale_restriction_indicator.parse = TvbRange.string

-- Display: Corrected Short Sale Restriction Indicator
siac_cts_input_cta_v2_8_b.corrected_short_sale_restriction_indicator.display = function(value)
  return "Corrected Short Sale Restriction Indicator: "..value
end

-- Dissect: Corrected Short Sale Restriction Indicator
siac_cts_input_cta_v2_8_b.corrected_short_sale_restriction_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.corrected_short_sale_restriction_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.corrected_short_sale_restriction_indicator.parse(range)
  local display = siac_cts_input_cta_v2_8_b.corrected_short_sale_restriction_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.corrected_short_sale_restriction_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Stop Stock Indicator

siac_cts_input_cta_v2_8_b.corrected_stop_stock_indicator = {}

-- Size: Corrected Stop Stock Indicator
siac_cts_input_cta_v2_8_b.corrected_stop_stock_indicator.size = 1

-- Parse: Corrected Stop Stock Indicator
siac_cts_input_cta_v2_8_b.corrected_stop_stock_indicator.parse = TvbRange.string

-- Display: Corrected Stop Stock Indicator
siac_cts_input_cta_v2_8_b.corrected_stop_stock_indicator.display = function(value)
  return "Corrected Stop Stock Indicator: "..value
end

-- Dissect: Corrected Stop Stock Indicator
siac_cts_input_cta_v2_8_b.corrected_stop_stock_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.corrected_stop_stock_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.corrected_stop_stock_indicator.parse(range)
  local display = siac_cts_input_cta_v2_8_b.corrected_stop_stock_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.corrected_stop_stock_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Trade Price: Corrected monetary value of an individual share. Implied 6 decimal places

siac_cts_input_cta_v2_8_b.corrected_trade_price = {}

-- Size: Corrected Trade Price
siac_cts_input_cta_v2_8_b.corrected_trade_price.size = 8

-- Parse: Corrected Trade Price
siac_cts_input_cta_v2_8_b.corrected_trade_price.parse = TvbRange.uint64

-- Display: Corrected Trade Price
siac_cts_input_cta_v2_8_b.corrected_trade_price.display = function(value)
  return "Corrected Trade Price: "..value
end

-- Translate: Corrected Trade Price
siac_cts_input_cta_v2_8_b.corrected_trade_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Corrected Trade Price
siac_cts_input_cta_v2_8_b.corrected_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.corrected_trade_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_input_cta_v2_8_b.corrected_trade_price.parse(range)
  local value = siac_cts_input_cta_v2_8_b.corrected_trade_price.translate(raw)
  local display = siac_cts_input_cta_v2_8_b.corrected_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.corrected_trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Trade Through Exempt Indicator

siac_cts_input_cta_v2_8_b.corrected_trade_through_exempt_indicator = {}

-- Size: Corrected Trade Through Exempt Indicator
siac_cts_input_cta_v2_8_b.corrected_trade_through_exempt_indicator.size = 1

-- Parse: Corrected Trade Through Exempt Indicator
siac_cts_input_cta_v2_8_b.corrected_trade_through_exempt_indicator.parse = TvbRange.string

-- Display: Corrected Trade Through Exempt Indicator
siac_cts_input_cta_v2_8_b.corrected_trade_through_exempt_indicator.display = function(value)
  return "Corrected Trade Through Exempt Indicator: "..value
end

-- Dissect: Corrected Trade Through Exempt Indicator
siac_cts_input_cta_v2_8_b.corrected_trade_through_exempt_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.corrected_trade_through_exempt_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.corrected_trade_through_exempt_indicator.parse(range)
  local display = siac_cts_input_cta_v2_8_b.corrected_trade_through_exempt_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.corrected_trade_through_exempt_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Trade Volume: Corrected total number of shares traded

siac_cts_input_cta_v2_8_b.corrected_trade_volume = {}

-- Size: Corrected Trade Volume
siac_cts_input_cta_v2_8_b.corrected_trade_volume.size = 4

-- Parse: Corrected Trade Volume
siac_cts_input_cta_v2_8_b.corrected_trade_volume.parse = TvbRange.uint

-- Display: Corrected Trade Volume
siac_cts_input_cta_v2_8_b.corrected_trade_volume.display = function(value)
  return "Corrected Trade Volume: "..value
end

-- Dissect: Corrected Trade Volume
siac_cts_input_cta_v2_8_b.corrected_trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.corrected_trade_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.corrected_trade_volume.parse(range)
  local display = siac_cts_input_cta_v2_8_b.corrected_trade_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.corrected_trade_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Crossing Session I Total Trades Volume: Shares traded at the Participant's close price after the
-- close of the Participant's regular session. Optional set to zero

siac_cts_input_cta_v2_8_b.crossing_session_i_total_trades_volume = {}

-- Size: Crossing Session I Total Trades Volume
siac_cts_input_cta_v2_8_b.crossing_session_i_total_trades_volume.size = 8

-- Parse: Crossing Session I Total Trades Volume
siac_cts_input_cta_v2_8_b.crossing_session_i_total_trades_volume.parse = TvbRange.uint64

-- Display: Crossing Session I Total Trades Volume
siac_cts_input_cta_v2_8_b.crossing_session_i_total_trades_volume.display = function(value)
  return "Crossing Session I Total Trades Volume: "..value
end

-- Dissect: Crossing Session I Total Trades Volume
siac_cts_input_cta_v2_8_b.crossing_session_i_total_trades_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.crossing_session_i_total_trades_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.crossing_session_i_total_trades_volume.parse(range)
  local display = siac_cts_input_cta_v2_8_b.crossing_session_i_total_trades_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.crossing_session_i_total_trades_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Crossing Session Ii Dollar Value: Dollar Value traded after the close of the Participant's
-- regular session. Implied 6 decimal places. Optional set to zero

siac_cts_input_cta_v2_8_b.crossing_session_ii_dollar_value = {}

-- Size: Crossing Session Ii Dollar Value
siac_cts_input_cta_v2_8_b.crossing_session_ii_dollar_value.size = 8

-- Parse: Crossing Session Ii Dollar Value
siac_cts_input_cta_v2_8_b.crossing_session_ii_dollar_value.parse = TvbRange.uint64

-- Display: Crossing Session Ii Dollar Value
siac_cts_input_cta_v2_8_b.crossing_session_ii_dollar_value.display = function(value)
  return "Crossing Session Ii Dollar Value: "..value
end

-- Translate: Crossing Session Ii Dollar Value
siac_cts_input_cta_v2_8_b.crossing_session_ii_dollar_value.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Crossing Session Ii Dollar Value
siac_cts_input_cta_v2_8_b.crossing_session_ii_dollar_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.crossing_session_ii_dollar_value.size
  local range = buffer(offset, length)
  local raw = siac_cts_input_cta_v2_8_b.crossing_session_ii_dollar_value.parse(range)
  local value = siac_cts_input_cta_v2_8_b.crossing_session_ii_dollar_value.translate(raw)
  local display = siac_cts_input_cta_v2_8_b.crossing_session_ii_dollar_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.crossing_session_ii_dollar_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Crossing Session Ii Total Trades Volume: Shares traded after the close of the Participant's
-- regular session. Optional set to zero

siac_cts_input_cta_v2_8_b.crossing_session_ii_total_trades_volume = {}

-- Size: Crossing Session Ii Total Trades Volume
siac_cts_input_cta_v2_8_b.crossing_session_ii_total_trades_volume.size = 8

-- Parse: Crossing Session Ii Total Trades Volume
siac_cts_input_cta_v2_8_b.crossing_session_ii_total_trades_volume.parse = TvbRange.uint64

-- Display: Crossing Session Ii Total Trades Volume
siac_cts_input_cta_v2_8_b.crossing_session_ii_total_trades_volume.display = function(value)
  return "Crossing Session Ii Total Trades Volume: "..value
end

-- Dissect: Crossing Session Ii Total Trades Volume
siac_cts_input_cta_v2_8_b.crossing_session_ii_total_trades_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.crossing_session_ii_total_trades_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.crossing_session_ii_total_trades_volume.parse(range)
  local display = siac_cts_input_cta_v2_8_b.crossing_session_ii_total_trades_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.crossing_session_ii_total_trades_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Block Sequence Number: Next expected Participant Block Sequence Number returned by CTS in
-- a Sequence Information and Message Count Response

siac_cts_input_cta_v2_8_b.current_block_sequence_number = {}

-- Size: Current Block Sequence Number
siac_cts_input_cta_v2_8_b.current_block_sequence_number.size = 4

-- Parse: Current Block Sequence Number
siac_cts_input_cta_v2_8_b.current_block_sequence_number.parse = TvbRange.uint

-- Display: Current Block Sequence Number
siac_cts_input_cta_v2_8_b.current_block_sequence_number.display = function(value)
  return "Current Block Sequence Number: "..value
end

-- Dissect: Current Block Sequence Number
siac_cts_input_cta_v2_8_b.current_block_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.current_block_sequence_number.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.current_block_sequence_number.parse(range)
  local display = siac_cts_input_cta_v2_8_b.current_block_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.current_block_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Data: All ASCII characters starting with hex 0 and ending hex FF, in sequential order

siac_cts_input_cta_v2_8_b.data = {}

-- Size: Data
siac_cts_input_cta_v2_8_b.data.size = 256

-- Display: Data
siac_cts_input_cta_v2_8_b.data.display = function(value)
  return "Data: "..value
end

-- Dissect: Data
siac_cts_input_cta_v2_8_b.data.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.data.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cts_input_cta_v2_8_b.data.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.data, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dollar Value: Total dollar worth of the daily trade transactions. Implied 6 decimal places.
-- Optional set to zero

siac_cts_input_cta_v2_8_b.dollar_value = {}

-- Size: Dollar Value
siac_cts_input_cta_v2_8_b.dollar_value.size = 8

-- Parse: Dollar Value
siac_cts_input_cta_v2_8_b.dollar_value.parse = TvbRange.uint64

-- Display: Dollar Value
siac_cts_input_cta_v2_8_b.dollar_value.display = function(value)
  return "Dollar Value: "..value
end

-- Translate: Dollar Value
siac_cts_input_cta_v2_8_b.dollar_value.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Dollar Value
siac_cts_input_cta_v2_8_b.dollar_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.dollar_value.size
  local range = buffer(offset, length)
  local raw = siac_cts_input_cta_v2_8_b.dollar_value.parse(range)
  local value = siac_cts_input_cta_v2_8_b.dollar_value.translate(raw)
  local display = siac_cts_input_cta_v2_8_b.dollar_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.dollar_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Error Code: Error code indicating the first error encountered while validating the rejected
-- Participant input message

siac_cts_input_cta_v2_8_b.error_code = {}

-- Size: Error Code
siac_cts_input_cta_v2_8_b.error_code.size = 1

-- Parse: Error Code
siac_cts_input_cta_v2_8_b.error_code.parse = TvbRange.uint

-- Display: Error Code
siac_cts_input_cta_v2_8_b.error_code.display = function(value)
  return "Error Code: "..value
end

-- Dissect: Error Code
siac_cts_input_cta_v2_8_b.error_code.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.error_code.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.error_code.parse(range)
  local display = siac_cts_input_cta_v2_8_b.error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.error_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fractional Trade Volume: Total number of shares (represented in fraction) traded in a single
-- transaction. Implied 6 decimal places. Optional set to zero

siac_cts_input_cta_v2_8_b.fractional_trade_volume = {}

-- Size: Fractional Trade Volume
siac_cts_input_cta_v2_8_b.fractional_trade_volume.size = 8

-- Parse: Fractional Trade Volume
siac_cts_input_cta_v2_8_b.fractional_trade_volume.parse = TvbRange.uint64

-- Display: Fractional Trade Volume
siac_cts_input_cta_v2_8_b.fractional_trade_volume.display = function(value)
  return "Fractional Trade Volume: "..value
end

-- Translate: Fractional Trade Volume
siac_cts_input_cta_v2_8_b.fractional_trade_volume.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Fractional Trade Volume
siac_cts_input_cta_v2_8_b.fractional_trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.fractional_trade_volume.size
  local range = buffer(offset, length)
  local raw = siac_cts_input_cta_v2_8_b.fractional_trade_volume.parse(range)
  local value = siac_cts_input_cta_v2_8_b.fractional_trade_volume.translate(raw)
  local display = siac_cts_input_cta_v2_8_b.fractional_trade_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.fractional_trade_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fractional Trade Volume Short: Total number of shares (represented in fraction) traded in a
-- single transaction (short form). Implied 6 decimal places

siac_cts_input_cta_v2_8_b.fractional_trade_volume_short = {}

-- Size: Fractional Trade Volume Short
siac_cts_input_cta_v2_8_b.fractional_trade_volume_short.size = 4

-- Parse: Fractional Trade Volume Short
siac_cts_input_cta_v2_8_b.fractional_trade_volume_short.parse = TvbRange.uint

-- Display: Fractional Trade Volume Short
siac_cts_input_cta_v2_8_b.fractional_trade_volume_short.display = function(value)
  return "Fractional Trade Volume: "..value
end

-- Translate: Fractional Trade Volume Short
siac_cts_input_cta_v2_8_b.fractional_trade_volume_short.translate = function(raw)
  return raw/1000000
end

-- Dissect: Fractional Trade Volume Short
siac_cts_input_cta_v2_8_b.fractional_trade_volume_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.fractional_trade_volume_short.size
  local range = buffer(offset, length)
  local raw = siac_cts_input_cta_v2_8_b.fractional_trade_volume_short.parse(range)
  local value = siac_cts_input_cta_v2_8_b.fractional_trade_volume_short.translate(raw)
  local display = siac_cts_input_cta_v2_8_b.fractional_trade_volume_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.fractional_trade_volume_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Halt Reason: Reason for a Trading Halt

siac_cts_input_cta_v2_8_b.halt_reason = {}

-- Size: Halt Reason
siac_cts_input_cta_v2_8_b.halt_reason.size = 1

-- Parse: Halt Reason
siac_cts_input_cta_v2_8_b.halt_reason.parse = TvbRange.string

-- Display: Halt Reason
siac_cts_input_cta_v2_8_b.halt_reason.display = function(value)
  if value == " " then
    return "Halt Reason: Halt Reason Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Halt Reason: Sip Outage Material Sip Latency Or Extraordinary Market Activity (A)"
  end
  if value == "C" then
    return "Halt Reason: Regulatory Concern (C)"
  end
  if value == "D" then
    return "Halt Reason: News Released (D)"
  end
  if value == "E" then
    return "Halt Reason: Merger Effective (E)"
  end
  if value == "F" then
    return "Halt Reason: Etf Intraday Indicative Value Etf Component Prices Not Available (F)"
  end
  if value == "I" then
    return "Halt Reason: Order Imbalance (I)"
  end
  if value == "M" then
    return "Halt Reason: Limit Up Limit Down Luld Trading Pause (M)"
  end
  if value == "N" then
    return "Halt Reason: Corporate Action (N)"
  end
  if value == "O" then
    return "Halt Reason: New Security Offering (O)"
  end
  if value == "P" then
    return "Halt Reason: News Pending (P)"
  end
  if value == "V" then
    return "Halt Reason: Primary Listing Exchange Discretionary Halt (V)"
  end
  if value == "X" then
    return "Halt Reason: Operational (X)"
  end
  if value == "Y" then
    return "Halt Reason: Sub Penny Trading (Y)"
  end
  if value == "1" then
    return "Halt Reason: Market Wide Circuit Breaker Level 1 Breached (1)"
  end
  if value == "2" then
    return "Halt Reason: Market Wide Circuit Breaker Level 2 Breached (2)"
  end
  if value == "3" then
    return "Halt Reason: Market Wide Circuit Breaker Level 3 Breached (3)"
  end

  return "Halt Reason: Unknown("..value..")"
end

-- Dissect: Halt Reason
siac_cts_input_cta_v2_8_b.halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.halt_reason.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.halt_reason.parse(range)
  local display = siac_cts_input_cta_v2_8_b.halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.halt_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Indication Price Upper Limit Price Band: High Indication Price for trading range or, when
-- paired with LULD Trading Pause, the Upper Limit Price Band. Implied 6 decimal places. Optional
-- set to zero

siac_cts_input_cta_v2_8_b.high_indication_price_upper_limit_price_band = {}

-- Size: High Indication Price Upper Limit Price Band
siac_cts_input_cta_v2_8_b.high_indication_price_upper_limit_price_band.size = 8

-- Parse: High Indication Price Upper Limit Price Band
siac_cts_input_cta_v2_8_b.high_indication_price_upper_limit_price_band.parse = TvbRange.uint64

-- Display: High Indication Price Upper Limit Price Band
siac_cts_input_cta_v2_8_b.high_indication_price_upper_limit_price_band.display = function(value)
  return "High Indication Price Upper Limit Price Band: "..value
end

-- Translate: High Indication Price Upper Limit Price Band
siac_cts_input_cta_v2_8_b.high_indication_price_upper_limit_price_band.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: High Indication Price Upper Limit Price Band
siac_cts_input_cta_v2_8_b.high_indication_price_upper_limit_price_band.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.high_indication_price_upper_limit_price_band.size
  local range = buffer(offset, length)
  local raw = siac_cts_input_cta_v2_8_b.high_indication_price_upper_limit_price_band.parse(range)
  local value = siac_cts_input_cta_v2_8_b.high_indication_price_upper_limit_price_band.translate(raw)
  local display = siac_cts_input_cta_v2_8_b.high_indication_price_upper_limit_price_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.high_indication_price_upper_limit_price_band, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Symbol: Left justified, space-filled. Contains the Index symbol

siac_cts_input_cta_v2_8_b.index_symbol = {}

-- Size: Index Symbol
siac_cts_input_cta_v2_8_b.index_symbol.size = 11

-- Display: Index Symbol
siac_cts_input_cta_v2_8_b.index_symbol.display = function(value)
  return "Index Symbol: "..value
end

-- Dissect: Index Symbol
siac_cts_input_cta_v2_8_b.index_symbol.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.index_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cts_input_cta_v2_8_b.index_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.index_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Value: Index value (not a price) with implied 6 decimal places

siac_cts_input_cta_v2_8_b.index_value = {}

-- Size: Index Value
siac_cts_input_cta_v2_8_b.index_value.size = 8

-- Parse: Index Value
siac_cts_input_cta_v2_8_b.index_value.parse = TvbRange.int64

-- Display: Index Value
siac_cts_input_cta_v2_8_b.index_value.display = function(value)
  return "Index Value: "..value
end

-- Translate: Index Value
siac_cts_input_cta_v2_8_b.index_value.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Index Value
siac_cts_input_cta_v2_8_b.index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.index_value.size
  local range = buffer(offset, length)
  local raw = siac_cts_input_cta_v2_8_b.index_value.parse(range)
  local value = siac_cts_input_cta_v2_8_b.index_value.translate(raw)
  local display = siac_cts_input_cta_v2_8_b.index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.index_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Type: Identifies the instrument type relevant to the trade

siac_cts_input_cta_v2_8_b.instrument_type = {}

-- Size: Instrument Type
siac_cts_input_cta_v2_8_b.instrument_type.size = 1

-- Parse: Instrument Type
siac_cts_input_cta_v2_8_b.instrument_type.parse = TvbRange.string

-- Display: Instrument Type
siac_cts_input_cta_v2_8_b.instrument_type.labels = {
  ["0"] = "Instrument Type: Cta Eligible Equity (0)",
  ["1"] = "Instrument Type: Local Issue (1)",
  ["2"] = "Instrument Type: Corporate Bond (2)",
  ["3"] = "Instrument Type: Government Bond (3)",
}

siac_cts_input_cta_v2_8_b.instrument_type.display = function(value)
  return siac_cts_input_cta_v2_8_b.instrument_type.labels[value] or "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
siac_cts_input_cta_v2_8_b.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.instrument_type.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.instrument_type.parse(range)
  local display = siac_cts_input_cta_v2_8_b.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.instrument_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Participant Reference Number: Last Participant Reference Number received by CTS on the
-- individual line

siac_cts_input_cta_v2_8_b.last_participant_reference_number = {}

-- Size: Last Participant Reference Number
siac_cts_input_cta_v2_8_b.last_participant_reference_number.size = 8

-- Parse: Last Participant Reference Number
siac_cts_input_cta_v2_8_b.last_participant_reference_number.parse = TvbRange.int64

-- Display: Last Participant Reference Number
siac_cts_input_cta_v2_8_b.last_participant_reference_number.display = function(value)
  return "Last Participant Reference Number: "..value
end

-- Dissect: Last Participant Reference Number
siac_cts_input_cta_v2_8_b.last_participant_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.last_participant_reference_number.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.last_participant_reference_number.parse(range)
  local display = siac_cts_input_cta_v2_8_b.last_participant_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.last_participant_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Price Opening Reopening Luld Reference Price: Last price for a security; when Security
-- Status is set to LULD Reference Price, contains the Opening (Reopening) LULD Reference Price
-- reported by the listing exchange. Implied 6 decimal places. Optional set to zero

siac_cts_input_cta_v2_8_b.last_price_opening_reopening_luld_reference_price = {}

-- Size: Last Price Opening Reopening Luld Reference Price
siac_cts_input_cta_v2_8_b.last_price_opening_reopening_luld_reference_price.size = 8

-- Parse: Last Price Opening Reopening Luld Reference Price
siac_cts_input_cta_v2_8_b.last_price_opening_reopening_luld_reference_price.parse = TvbRange.uint64

-- Display: Last Price Opening Reopening Luld Reference Price
siac_cts_input_cta_v2_8_b.last_price_opening_reopening_luld_reference_price.display = function(value)
  return "Last Price Opening Reopening Luld Reference Price: "..value
end

-- Translate: Last Price Opening Reopening Luld Reference Price
siac_cts_input_cta_v2_8_b.last_price_opening_reopening_luld_reference_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Last Price Opening Reopening Luld Reference Price
siac_cts_input_cta_v2_8_b.last_price_opening_reopening_luld_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.last_price_opening_reopening_luld_reference_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_input_cta_v2_8_b.last_price_opening_reopening_luld_reference_price.parse(range)
  local value = siac_cts_input_cta_v2_8_b.last_price_opening_reopening_luld_reference_price.translate(raw)
  local display = siac_cts_input_cta_v2_8_b.last_price_opening_reopening_luld_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.last_price_opening_reopening_luld_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Indication Price Lower Limit Price Band: Low Indication Price for trading range or, when
-- paired with LULD Trading Pause, the Lower Limit Price Band. Implied 6 decimal places. Optional
-- set to zero

siac_cts_input_cta_v2_8_b.low_indication_price_lower_limit_price_band = {}

-- Size: Low Indication Price Lower Limit Price Band
siac_cts_input_cta_v2_8_b.low_indication_price_lower_limit_price_band.size = 8

-- Parse: Low Indication Price Lower Limit Price Band
siac_cts_input_cta_v2_8_b.low_indication_price_lower_limit_price_band.parse = TvbRange.uint64

-- Display: Low Indication Price Lower Limit Price Band
siac_cts_input_cta_v2_8_b.low_indication_price_lower_limit_price_band.display = function(value)
  return "Low Indication Price Lower Limit Price Band: "..value
end

-- Translate: Low Indication Price Lower Limit Price Band
siac_cts_input_cta_v2_8_b.low_indication_price_lower_limit_price_band.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Low Indication Price Lower Limit Price Band
siac_cts_input_cta_v2_8_b.low_indication_price_lower_limit_price_band.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.low_indication_price_lower_limit_price_band.size
  local range = buffer(offset, length)
  local raw = siac_cts_input_cta_v2_8_b.low_indication_price_lower_limit_price_band.parse(range)
  local value = siac_cts_input_cta_v2_8_b.low_indication_price_lower_limit_price_band.translate(raw)
  local display = siac_cts_input_cta_v2_8_b.low_indication_price_lower_limit_price_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.low_indication_price_lower_limit_price_band, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Category: Message classification (Administrative, Control, Index, Market Status, Prior
-- Day, Trade)

siac_cts_input_cta_v2_8_b.message_category = {}

-- Size: Message Category
siac_cts_input_cta_v2_8_b.message_category.size = 1

-- Parse: Message Category
siac_cts_input_cta_v2_8_b.message_category.parse = TvbRange.string

-- Display: Message Category
siac_cts_input_cta_v2_8_b.message_category.labels = {
  ["A"] = "Message Category: Administrative (A)",
  ["C"] = "Message Category: Control (C)",
  ["I"] = "Message Category: Indices (I)",
  ["M"] = "Message Category: Market Status (M)",
  ["P"] = "Message Category: Prior Day (P)",
  ["T"] = "Message Category: Trade (T)",
}

siac_cts_input_cta_v2_8_b.message_category.display = function(value)
  return siac_cts_input_cta_v2_8_b.message_category.labels[value] or "Message Category: Unknown("..value..")"
end

-- Dissect: Message Category
siac_cts_input_cta_v2_8_b.message_category.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.message_category.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.message_category.parse(range)
  local display = siac_cts_input_cta_v2_8_b.message_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.message_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Count of messages received on the individual line since startup. Excludes Line
-- Integrity and Sequence Information and Message Count Inquiry messages

siac_cts_input_cta_v2_8_b.message_count = {}

-- Size: Message Count
siac_cts_input_cta_v2_8_b.message_count.size = 8

-- Parse: Message Count
siac_cts_input_cta_v2_8_b.message_count.parse = TvbRange.uint64

-- Display: Message Count
siac_cts_input_cta_v2_8_b.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
siac_cts_input_cta_v2_8_b.message_count.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.message_count.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.message_count.parse(range)
  local display = siac_cts_input_cta_v2_8_b.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message ID: Identifies the individual message within the block, beginning with one (1) and
-- incremented for subsequent messages within a block

siac_cts_input_cta_v2_8_b.message_id = {}

-- Size: Message ID
siac_cts_input_cta_v2_8_b.message_id.size = 1

-- Parse: Message ID
siac_cts_input_cta_v2_8_b.message_id.parse = TvbRange.uint

-- Display: Message ID
siac_cts_input_cta_v2_8_b.message_id.display = function(value)
  return "Message ID: "..value
end

-- Dissect: Message ID
siac_cts_input_cta_v2_8_b.message_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.message_id.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.message_id.parse(range)
  local display = siac_cts_input_cta_v2_8_b.message_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.message_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Total message length inclusive of the Message Header and Message Body

siac_cts_input_cta_v2_8_b.message_length = {}

-- Size: Message Length
siac_cts_input_cta_v2_8_b.message_length.size = 2

-- Parse: Message Length
siac_cts_input_cta_v2_8_b.message_length.parse = TvbRange.uint

-- Display: Message Length
siac_cts_input_cta_v2_8_b.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
siac_cts_input_cta_v2_8_b.message_length.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.message_length.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.message_length.parse(range)
  local display = siac_cts_input_cta_v2_8_b.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Together with Message Category identifies the message

siac_cts_input_cta_v2_8_b.message_type = {}

-- Size: Message Type
siac_cts_input_cta_v2_8_b.message_type.size = 1

-- Parse: Message Type
siac_cts_input_cta_v2_8_b.message_type.parse = TvbRange.string

-- Display: Message Type
siac_cts_input_cta_v2_8_b.message_type.display = function(value)
  return "Message Type: "..value
end

-- Dissect: Message Type
siac_cts_input_cta_v2_8_b.message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.message_type.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.message_type.parse(range)
  local display = siac_cts_input_cta_v2_8_b.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Messages In Block: Number of messages contained in the block data

siac_cts_input_cta_v2_8_b.messages_in_block = {}

-- Size: Messages In Block
siac_cts_input_cta_v2_8_b.messages_in_block.size = 1

-- Parse: Messages In Block
siac_cts_input_cta_v2_8_b.messages_in_block.parse = TvbRange.uint

-- Display: Messages In Block
siac_cts_input_cta_v2_8_b.messages_in_block.display = function(value)
  return "Messages In Block: "..value
end

-- Dissect: Messages In Block
siac_cts_input_cta_v2_8_b.messages_in_block.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.messages_in_block.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.messages_in_block.parse(range)
  local display = siac_cts_input_cta_v2_8_b.messages_in_block.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.messages_in_block, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Nanosecond portion of the timestamp

siac_cts_input_cta_v2_8_b.nanoseconds = {}

-- Size: Nanoseconds
siac_cts_input_cta_v2_8_b.nanoseconds.size = 4

-- Parse: Nanoseconds
siac_cts_input_cta_v2_8_b.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
siac_cts_input_cta_v2_8_b.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
siac_cts_input_cta_v2_8_b.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.nanoseconds.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.nanoseconds.parse(range)
  local display = siac_cts_input_cta_v2_8_b.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Extensions: Number of manual or automatic extensions the applicable auction has
-- received. Optional set to zero

siac_cts_input_cta_v2_8_b.number_of_extensions = {}

-- Size: Number Of Extensions
siac_cts_input_cta_v2_8_b.number_of_extensions.size = 1

-- Parse: Number Of Extensions
siac_cts_input_cta_v2_8_b.number_of_extensions.parse = TvbRange.uint

-- Display: Number Of Extensions
siac_cts_input_cta_v2_8_b.number_of_extensions.display = function(value)
  return "Number Of Extensions: "..value
end

-- Dissect: Number Of Extensions
siac_cts_input_cta_v2_8_b.number_of_extensions.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.number_of_extensions.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.number_of_extensions.parse(range)
  local display = siac_cts_input_cta_v2_8_b.number_of_extensions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.number_of_extensions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Index Value: Index value (not a price) representing the index's calculation formula using
-- current Offer values of the component securities. Implied 6 decimal places

siac_cts_input_cta_v2_8_b.offer_index_value = {}

-- Size: Offer Index Value
siac_cts_input_cta_v2_8_b.offer_index_value.size = 8

-- Parse: Offer Index Value
siac_cts_input_cta_v2_8_b.offer_index_value.parse = TvbRange.int64

-- Display: Offer Index Value
siac_cts_input_cta_v2_8_b.offer_index_value.display = function(value)
  return "Offer Index Value: "..value
end

-- Translate: Offer Index Value
siac_cts_input_cta_v2_8_b.offer_index_value.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Offer Index Value
siac_cts_input_cta_v2_8_b.offer_index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.offer_index_value.size
  local range = buffer(offset, length)
  local raw = siac_cts_input_cta_v2_8_b.offer_index_value.parse(range)
  local value = siac_cts_input_cta_v2_8_b.offer_index_value.translate(raw)
  local display = siac_cts_input_cta_v2_8_b.offer_index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.offer_index_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Fractional Trade Volume: Original total number of shares (represented in fraction)
-- traded. Implied 6 decimal places

siac_cts_input_cta_v2_8_b.original_fractional_trade_volume = {}

-- Size: Original Fractional Trade Volume
siac_cts_input_cta_v2_8_b.original_fractional_trade_volume.size = 8

-- Parse: Original Fractional Trade Volume
siac_cts_input_cta_v2_8_b.original_fractional_trade_volume.parse = TvbRange.uint64

-- Display: Original Fractional Trade Volume
siac_cts_input_cta_v2_8_b.original_fractional_trade_volume.display = function(value)
  return "Original Fractional Trade Volume: "..value
end

-- Translate: Original Fractional Trade Volume
siac_cts_input_cta_v2_8_b.original_fractional_trade_volume.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Original Fractional Trade Volume
siac_cts_input_cta_v2_8_b.original_fractional_trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.original_fractional_trade_volume.size
  local range = buffer(offset, length)
  local raw = siac_cts_input_cta_v2_8_b.original_fractional_trade_volume.parse(range)
  local value = siac_cts_input_cta_v2_8_b.original_fractional_trade_volume.translate(raw)
  local display = siac_cts_input_cta_v2_8_b.original_fractional_trade_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.original_fractional_trade_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Participant Reference Number: Participant Reference Number of the original transaction
-- being corrected, cancelled or errored

siac_cts_input_cta_v2_8_b.original_participant_reference_number = {}

-- Size: Original Participant Reference Number
siac_cts_input_cta_v2_8_b.original_participant_reference_number.size = 8

-- Parse: Original Participant Reference Number
siac_cts_input_cta_v2_8_b.original_participant_reference_number.parse = TvbRange.int64

-- Display: Original Participant Reference Number
siac_cts_input_cta_v2_8_b.original_participant_reference_number.display = function(value)
  return "Original Participant Reference Number: "..value
end

-- Dissect: Original Participant Reference Number
siac_cts_input_cta_v2_8_b.original_participant_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.original_participant_reference_number.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.original_participant_reference_number.parse(range)
  local display = siac_cts_input_cta_v2_8_b.original_participant_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.original_participant_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Sale Condition: Original Sale Condition. Four positional Category levels per Sale
-- Condition table

siac_cts_input_cta_v2_8_b.original_sale_condition = {}

-- Size: Original Sale Condition
siac_cts_input_cta_v2_8_b.original_sale_condition.size = 4

-- Display: Original Sale Condition
siac_cts_input_cta_v2_8_b.original_sale_condition.display = function(value)
  return "Original Sale Condition: "..value
end

-- Dissect: Original Sale Condition
siac_cts_input_cta_v2_8_b.original_sale_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.original_sale_condition.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cts_input_cta_v2_8_b.original_sale_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.original_sale_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Sellers Sale Days: Original Seller's Sale Days. Allowed values 2 through 60. Optional
-- set to zero

siac_cts_input_cta_v2_8_b.original_sellers_sale_days = {}

-- Size: Original Sellers Sale Days
siac_cts_input_cta_v2_8_b.original_sellers_sale_days.size = 1

-- Parse: Original Sellers Sale Days
siac_cts_input_cta_v2_8_b.original_sellers_sale_days.parse = TvbRange.uint

-- Display: Original Sellers Sale Days
siac_cts_input_cta_v2_8_b.original_sellers_sale_days.display = function(value)
  return "Original Sellers Sale Days: "..value
end

-- Dissect: Original Sellers Sale Days
siac_cts_input_cta_v2_8_b.original_sellers_sale_days.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.original_sellers_sale_days.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.original_sellers_sale_days.parse(range)
  local display = siac_cts_input_cta_v2_8_b.original_sellers_sale_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.original_sellers_sale_days, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Short Sale Restriction Indicator

siac_cts_input_cta_v2_8_b.original_short_sale_restriction_indicator = {}

-- Size: Original Short Sale Restriction Indicator
siac_cts_input_cta_v2_8_b.original_short_sale_restriction_indicator.size = 1

-- Parse: Original Short Sale Restriction Indicator
siac_cts_input_cta_v2_8_b.original_short_sale_restriction_indicator.parse = TvbRange.string

-- Display: Original Short Sale Restriction Indicator
siac_cts_input_cta_v2_8_b.original_short_sale_restriction_indicator.display = function(value)
  return "Original Short Sale Restriction Indicator: "..value
end

-- Dissect: Original Short Sale Restriction Indicator
siac_cts_input_cta_v2_8_b.original_short_sale_restriction_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.original_short_sale_restriction_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.original_short_sale_restriction_indicator.parse(range)
  local display = siac_cts_input_cta_v2_8_b.original_short_sale_restriction_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.original_short_sale_restriction_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Stop Stock Indicator

siac_cts_input_cta_v2_8_b.original_stop_stock_indicator = {}

-- Size: Original Stop Stock Indicator
siac_cts_input_cta_v2_8_b.original_stop_stock_indicator.size = 1

-- Parse: Original Stop Stock Indicator
siac_cts_input_cta_v2_8_b.original_stop_stock_indicator.parse = TvbRange.string

-- Display: Original Stop Stock Indicator
siac_cts_input_cta_v2_8_b.original_stop_stock_indicator.display = function(value)
  return "Original Stop Stock Indicator: "..value
end

-- Dissect: Original Stop Stock Indicator
siac_cts_input_cta_v2_8_b.original_stop_stock_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.original_stop_stock_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.original_stop_stock_indicator.parse(range)
  local display = siac_cts_input_cta_v2_8_b.original_stop_stock_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.original_stop_stock_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Price: Original monetary value of an individual share. Implied 6 decimal places

siac_cts_input_cta_v2_8_b.original_trade_price = {}

-- Size: Original Trade Price
siac_cts_input_cta_v2_8_b.original_trade_price.size = 8

-- Parse: Original Trade Price
siac_cts_input_cta_v2_8_b.original_trade_price.parse = TvbRange.uint64

-- Display: Original Trade Price
siac_cts_input_cta_v2_8_b.original_trade_price.display = function(value)
  return "Original Trade Price: "..value
end

-- Translate: Original Trade Price
siac_cts_input_cta_v2_8_b.original_trade_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Original Trade Price
siac_cts_input_cta_v2_8_b.original_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.original_trade_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_input_cta_v2_8_b.original_trade_price.parse(range)
  local value = siac_cts_input_cta_v2_8_b.original_trade_price.translate(raw)
  local display = siac_cts_input_cta_v2_8_b.original_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.original_trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Through Exempt Indicator

siac_cts_input_cta_v2_8_b.original_trade_through_exempt_indicator = {}

-- Size: Original Trade Through Exempt Indicator
siac_cts_input_cta_v2_8_b.original_trade_through_exempt_indicator.size = 1

-- Parse: Original Trade Through Exempt Indicator
siac_cts_input_cta_v2_8_b.original_trade_through_exempt_indicator.parse = TvbRange.string

-- Display: Original Trade Through Exempt Indicator
siac_cts_input_cta_v2_8_b.original_trade_through_exempt_indicator.display = function(value)
  return "Original Trade Through Exempt Indicator: "..value
end

-- Dissect: Original Trade Through Exempt Indicator
siac_cts_input_cta_v2_8_b.original_trade_through_exempt_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.original_trade_through_exempt_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.original_trade_through_exempt_indicator.parse(range)
  local display = siac_cts_input_cta_v2_8_b.original_trade_through_exempt_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.original_trade_through_exempt_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Volume: Original total number of shares traded

siac_cts_input_cta_v2_8_b.original_trade_volume = {}

-- Size: Original Trade Volume
siac_cts_input_cta_v2_8_b.original_trade_volume.size = 4

-- Parse: Original Trade Volume
siac_cts_input_cta_v2_8_b.original_trade_volume.parse = TvbRange.uint

-- Display: Original Trade Volume
siac_cts_input_cta_v2_8_b.original_trade_volume.display = function(value)
  return "Original Trade Volume: "..value
end

-- Dissect: Original Trade Volume
siac_cts_input_cta_v2_8_b.original_trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.original_trade_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.original_trade_volume.parse(range)
  local display = siac_cts_input_cta_v2_8_b.original_trade_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.original_trade_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant ID: Identifies the Participant or Processor that generated the message

siac_cts_input_cta_v2_8_b.participant_id = {}

-- Size: Participant ID
siac_cts_input_cta_v2_8_b.participant_id.size = 1

-- Parse: Participant ID
siac_cts_input_cta_v2_8_b.participant_id.parse = TvbRange.string

-- Display: Participant ID
siac_cts_input_cta_v2_8_b.participant_id.display = function(value)
  return "Participant ID: "..value
end

-- Dissect: Participant ID
siac_cts_input_cta_v2_8_b.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.participant_id.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.participant_id.parse(range)
  local display = siac_cts_input_cta_v2_8_b.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Reference Number: Unique reference number per Participant ID, Trade Reporting
-- Facility, and Security Symbol; encodes a 6-byte ASCII Regional Reference Number in the low 6
-- bytes with the upper 2 bytes set to binary zero

siac_cts_input_cta_v2_8_b.participant_reference_number = {}

-- Size: Participant Reference Number
siac_cts_input_cta_v2_8_b.participant_reference_number.size = 8

-- Parse: Participant Reference Number
siac_cts_input_cta_v2_8_b.participant_reference_number.parse = TvbRange.int64

-- Display: Participant Reference Number
siac_cts_input_cta_v2_8_b.participant_reference_number.display = function(value)
  return "Participant Reference Number: "..value
end

-- Dissect: Participant Reference Number
siac_cts_input_cta_v2_8_b.participant_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.participant_reference_number.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.participant_reference_number.parse(range)
  local display = siac_cts_input_cta_v2_8_b.participant_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.participant_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Block Sequence Number: Block Sequence Number prior to the gap that triggered the Warning

siac_cts_input_cta_v2_8_b.previous_block_sequence_number = {}

-- Size: Previous Block Sequence Number
siac_cts_input_cta_v2_8_b.previous_block_sequence_number.size = 4

-- Parse: Previous Block Sequence Number
siac_cts_input_cta_v2_8_b.previous_block_sequence_number.parse = TvbRange.uint

-- Display: Previous Block Sequence Number
siac_cts_input_cta_v2_8_b.previous_block_sequence_number.display = function(value)
  return "Previous Block Sequence Number: "..value
end

-- Dissect: Previous Block Sequence Number
siac_cts_input_cta_v2_8_b.previous_block_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.previous_block_sequence_number.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.previous_block_sequence_number.parse(range)
  local display = siac_cts_input_cta_v2_8_b.previous_block_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.previous_block_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Participant Reference Number: Participant Reference Number prior to the gap that
-- triggered the Warning

siac_cts_input_cta_v2_8_b.previous_participant_reference_number = {}

-- Size: Previous Participant Reference Number
siac_cts_input_cta_v2_8_b.previous_participant_reference_number.size = 8

-- Parse: Previous Participant Reference Number
siac_cts_input_cta_v2_8_b.previous_participant_reference_number.parse = TvbRange.int64

-- Display: Previous Participant Reference Number
siac_cts_input_cta_v2_8_b.previous_participant_reference_number.display = function(value)
  return "Previous Participant Reference Number: "..value
end

-- Dissect: Previous Participant Reference Number
siac_cts_input_cta_v2_8_b.previous_participant_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.previous_participant_reference_number.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.previous_participant_reference_number.parse(range)
  local display = siac_cts_input_cta_v2_8_b.previous_participant_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.previous_participant_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved: Reserved for Future Use (TBD), space filled

siac_cts_input_cta_v2_8_b.reserved = {}

-- Size: Reserved
siac_cts_input_cta_v2_8_b.reserved.size = 4

-- Parse: Reserved
siac_cts_input_cta_v2_8_b.reserved.parse = TvbRange.bytes

-- Display: Reserved
siac_cts_input_cta_v2_8_b.reserved.display = function(value)
  return "Reserved: "..value
end

-- Dissect: Reserved
siac_cts_input_cta_v2_8_b.reserved.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.reserved.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.reserved.parse(range):tohex(false, " ")
  local display = siac_cts_input_cta_v2_8_b.reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.reserved, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 3: Reserved for future use (TBD)

siac_cts_input_cta_v2_8_b.reserved_3 = {}

-- Size: Reserved 3
siac_cts_input_cta_v2_8_b.reserved_3.size = 3

-- Parse: Reserved 3
siac_cts_input_cta_v2_8_b.reserved_3.parse = TvbRange.bytes

-- Display: Reserved 3
siac_cts_input_cta_v2_8_b.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
siac_cts_input_cta_v2_8_b.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.reserved_3.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.reserved_3.parse(range):tohex(false, " ")
  local display = siac_cts_input_cta_v2_8_b.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.reserved_3, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 62: Reserved for future use (TBD)

siac_cts_input_cta_v2_8_b.reserved_62 = {}

-- Size: Reserved 62
siac_cts_input_cta_v2_8_b.reserved_62.size = 62

-- Parse: Reserved 62
siac_cts_input_cta_v2_8_b.reserved_62.parse = TvbRange.bytes

-- Display: Reserved 62
siac_cts_input_cta_v2_8_b.reserved_62.display = function(value)
  return "Reserved 62: "..value
end

-- Dissect: Reserved 62
siac_cts_input_cta_v2_8_b.reserved_62.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.reserved_62.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.reserved_62.parse(range):tohex(false, " ")
  local display = siac_cts_input_cta_v2_8_b.reserved_62.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.reserved_62, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Sale Condition: Sale Condition for Long-form messages. Four positional Category levels per Sale
-- Condition table

siac_cts_input_cta_v2_8_b.sale_condition = {}

-- Size: Sale Condition
siac_cts_input_cta_v2_8_b.sale_condition.size = 4

-- Display: Sale Condition
siac_cts_input_cta_v2_8_b.sale_condition.display = function(value)
  return "Sale Condition: "..value
end

-- Dissect: Sale Condition
siac_cts_input_cta_v2_8_b.sale_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.sale_condition.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cts_input_cta_v2_8_b.sale_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.sale_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sale Condition Category: Identifies the Sale Condition Category level associated with a Short
-- Trade

siac_cts_input_cta_v2_8_b.sale_condition_category = {}

-- Size: Sale Condition Category
siac_cts_input_cta_v2_8_b.sale_condition_category.size = 1

-- Parse: Sale Condition Category
siac_cts_input_cta_v2_8_b.sale_condition_category.parse = TvbRange.string

-- Display: Sale Condition Category
siac_cts_input_cta_v2_8_b.sale_condition_category.display = function(value)
  if value == " " then
    return "Sale Condition Category: Sale Condition Category Not Applicable (<whitespace>)"
  end
  if value == "1" then
    return "Sale Condition Category: Sale Condition Category 1 (1)"
  end
  if value == "2" then
    return "Sale Condition Category: Sale Condition Category 2 (2)"
  end
  if value == "3" then
    return "Sale Condition Category: Sale Condition Category 3 (3)"
  end
  if value == "4" then
    return "Sale Condition Category: Sale Condition Category 4 (4)"
  end

  return "Sale Condition Category: Unknown("..value..")"
end

-- Dissect: Sale Condition Category
siac_cts_input_cta_v2_8_b.sale_condition_category.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.sale_condition_category.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.sale_condition_category.parse(range)
  local display = siac_cts_input_cta_v2_8_b.sale_condition_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.sale_condition_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sale Condition Short: Sale Condition for Short-form messages. Must belong to the Sale Condition
-- Category given in the message

siac_cts_input_cta_v2_8_b.sale_condition_short = {}

-- Size: Sale Condition Short
siac_cts_input_cta_v2_8_b.sale_condition_short.size = 1

-- Parse: Sale Condition Short
siac_cts_input_cta_v2_8_b.sale_condition_short.parse = TvbRange.string

-- Display: Sale Condition Short
siac_cts_input_cta_v2_8_b.sale_condition_short.display = function(value)
  return "Sale Condition: "..value
end

-- Dissect: Sale Condition Short
siac_cts_input_cta_v2_8_b.sale_condition_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.sale_condition_short.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.sale_condition_short.parse(range)
  local display = siac_cts_input_cta_v2_8_b.sale_condition_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.sale_condition_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Number of seconds since Unix epoch 1/1/1970 00:00:00 UTC

siac_cts_input_cta_v2_8_b.seconds = {}

-- Size: Seconds
siac_cts_input_cta_v2_8_b.seconds.size = 4

-- Parse: Seconds
siac_cts_input_cta_v2_8_b.seconds.parse = TvbRange.uint

-- Dissect: Seconds
siac_cts_input_cta_v2_8_b.seconds.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.seconds.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_siac_cts_input_cta_v2_8_b.fields.seconds
  if siac_cts_input_cta_v2_8_b.timestamp_format == 3 then field = omi_siac_cts_input_cta_v2_8_b.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Security Status: Trading action related to the transaction

siac_cts_input_cta_v2_8_b.security_status = {}

-- Size: Security Status
siac_cts_input_cta_v2_8_b.security_status.size = 1

-- Parse: Security Status
siac_cts_input_cta_v2_8_b.security_status.parse = TvbRange.string

-- Display: Security Status
siac_cts_input_cta_v2_8_b.security_status.display = function(value)
  if value == " " then
    return "Security Status: Security Status Not Applicable (<whitespace>)"
  end
  if value == "2" then
    return "Security Status: Trading Halt (2)"
  end
  if value == "3" then
    return "Security Status: Resume (3)"
  end
  if value == "5" then
    return "Security Status: Price Indication (5)"
  end
  if value == "6" then
    return "Security Status: Trading Range Indication (6)"
  end
  if value == "7" then
    return "Security Status: Market Imbalance Buy (7)"
  end
  if value == "8" then
    return "Security Status: Market Imbalance Sell (8)"
  end
  if value == "9" then
    return "Security Status: Closing Imbalance Buy (9)"
  end
  if value == "A" then
    return "Security Status: Closing Imbalance Sell (A)"
  end
  if value == "C" then
    return "Security Status: No Market Imbalance (C)"
  end
  if value == "D" then
    return "Security Status: No Closing Imbalance (D)"
  end
  if value == "E" then
    return "Security Status: Short Sale Restriction (E)"
  end
  if value == "F" then
    return "Security Status: Limit Up Limit Down Luld Reference Price (F)"
  end

  return "Security Status: Unknown("..value..")"
end

-- Dissect: Security Status
siac_cts_input_cta_v2_8_b.security_status.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.security_status.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.security_status.parse(range)
  local display = siac_cts_input_cta_v2_8_b.security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.security_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Left justified, space-filled. Root symbol may be 1 to 6 characters with
-- remaining characters available for possible suffixes

siac_cts_input_cta_v2_8_b.security_symbol = {}

-- Size: Security Symbol
siac_cts_input_cta_v2_8_b.security_symbol.size = 11

-- Display: Security Symbol
siac_cts_input_cta_v2_8_b.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
siac_cts_input_cta_v2_8_b.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cts_input_cta_v2_8_b.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol Short: Left justified, space-filled. Short form security symbol used in Short
-- Trade messages

siac_cts_input_cta_v2_8_b.security_symbol_short = {}

-- Size: Security Symbol Short
siac_cts_input_cta_v2_8_b.security_symbol_short.size = 5

-- Display: Security Symbol Short
siac_cts_input_cta_v2_8_b.security_symbol_short.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol Short
siac_cts_input_cta_v2_8_b.security_symbol_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.security_symbol_short.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cts_input_cta_v2_8_b.security_symbol_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.security_symbol_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Volume: Reported imbalance of sell orders without matching buy orders for the security for a
-- Participant

siac_cts_input_cta_v2_8_b.sell_volume = {}

-- Size: Sell Volume
siac_cts_input_cta_v2_8_b.sell_volume.size = 4

-- Parse: Sell Volume
siac_cts_input_cta_v2_8_b.sell_volume.parse = TvbRange.uint

-- Display: Sell Volume
siac_cts_input_cta_v2_8_b.sell_volume.display = function(value)
  return "Sell Volume: "..value
end

-- Dissect: Sell Volume
siac_cts_input_cta_v2_8_b.sell_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.sell_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.sell_volume.parse(range)
  local display = siac_cts_input_cta_v2_8_b.sell_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.sell_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sellers Sale Days: Number of days that may elapse before delivery of the security. Allowed values
-- 2 through 60. Optional set to zero

siac_cts_input_cta_v2_8_b.sellers_sale_days = {}

-- Size: Sellers Sale Days
siac_cts_input_cta_v2_8_b.sellers_sale_days.size = 1

-- Parse: Sellers Sale Days
siac_cts_input_cta_v2_8_b.sellers_sale_days.parse = TvbRange.uint

-- Display: Sellers Sale Days
siac_cts_input_cta_v2_8_b.sellers_sale_days.display = function(value)
  return "Sellers Sale Days: "..value
end

-- Dissect: Sellers Sale Days
siac_cts_input_cta_v2_8_b.sellers_sale_days.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.sellers_sale_days.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.sellers_sale_days.parse(range)
  local display = siac_cts_input_cta_v2_8_b.sellers_sale_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.sellers_sale_days, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Restriction Indicator: Identifies whether or not a Short Sale Restriction is in effect
-- by the Primary Listing Market for a security

siac_cts_input_cta_v2_8_b.short_sale_restriction_indicator = {}

-- Size: Short Sale Restriction Indicator
siac_cts_input_cta_v2_8_b.short_sale_restriction_indicator.size = 1

-- Parse: Short Sale Restriction Indicator
siac_cts_input_cta_v2_8_b.short_sale_restriction_indicator.parse = TvbRange.string

-- Display: Short Sale Restriction Indicator
siac_cts_input_cta_v2_8_b.short_sale_restriction_indicator.display = function(value)
  if value == " " then
    return "Short Sale Restriction Indicator: Short Sale Restriction Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Short Sale Restriction Indicator: Short Sale Restriction Activated (A)"
  end
  if value == "C" then
    return "Short Sale Restriction Indicator: Short Sale Restriction Continued (C)"
  end
  if value == "D" then
    return "Short Sale Restriction Indicator: Short Sale Restriction Deactivated (D)"
  end
  if value == "E" then
    return "Short Sale Restriction Indicator: Short Sale Restriction In Effect (E)"
  end

  return "Short Sale Restriction Indicator: Unknown("..value..")"
end

-- Dissect: Short Sale Restriction Indicator
siac_cts_input_cta_v2_8_b.short_sale_restriction_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.short_sale_restriction_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.short_sale_restriction_indicator.parse(range)
  local display = siac_cts_input_cta_v2_8_b.short_sale_restriction_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.short_sale_restriction_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stop Stock Indicator: Identifies whether a trade is considered a stop stock at the time of the
-- trade

siac_cts_input_cta_v2_8_b.stop_stock_indicator = {}

-- Size: Stop Stock Indicator
siac_cts_input_cta_v2_8_b.stop_stock_indicator.size = 1

-- Parse: Stop Stock Indicator
siac_cts_input_cta_v2_8_b.stop_stock_indicator.parse = TvbRange.string

-- Display: Stop Stock Indicator
siac_cts_input_cta_v2_8_b.stop_stock_indicator.labels = {
  ["0"] = "Stop Stock Indicator: Stop Stock Not Applicable (0)",
  ["1"] = "Stop Stock Indicator: Stop Stock (1)",
}

siac_cts_input_cta_v2_8_b.stop_stock_indicator.display = function(value)
  return siac_cts_input_cta_v2_8_b.stop_stock_indicator.labels[value] or "Stop Stock Indicator: Unknown("..value..")"
end

-- Dissect: Stop Stock Indicator
siac_cts_input_cta_v2_8_b.stop_stock_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.stop_stock_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.stop_stock_indicator.parse(range)
  local display = siac_cts_input_cta_v2_8_b.stop_stock_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.stop_stock_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Trades: Total number of trade transactions executed from a Participant. Optional set to
-- zero

siac_cts_input_cta_v2_8_b.total_trades = {}

-- Size: Total Trades
siac_cts_input_cta_v2_8_b.total_trades.size = 4

-- Parse: Total Trades
siac_cts_input_cta_v2_8_b.total_trades.parse = TvbRange.uint

-- Display: Total Trades
siac_cts_input_cta_v2_8_b.total_trades.display = function(value)
  return "Total Trades: "..value
end

-- Dissect: Total Trades
siac_cts_input_cta_v2_8_b.total_trades.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.total_trades.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.total_trades.parse(range)
  local display = siac_cts_input_cta_v2_8_b.total_trades.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.total_trades, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: Monetary value of an individual share at the time of the trade. Implied 6 decimal
-- places. Optional set to zero

siac_cts_input_cta_v2_8_b.trade_price = {}

-- Size: Trade Price
siac_cts_input_cta_v2_8_b.trade_price.size = 8

-- Parse: Trade Price
siac_cts_input_cta_v2_8_b.trade_price.parse = TvbRange.uint64

-- Display: Trade Price
siac_cts_input_cta_v2_8_b.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
siac_cts_input_cta_v2_8_b.trade_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Trade Price
siac_cts_input_cta_v2_8_b.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.trade_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_input_cta_v2_8_b.trade_price.parse(range)
  local value = siac_cts_input_cta_v2_8_b.trade_price.translate(raw)
  local display = siac_cts_input_cta_v2_8_b.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price Short: Monetary value of an individual share at the time of the trade (short form).
-- Implied 2 decimal places

siac_cts_input_cta_v2_8_b.trade_price_short = {}

-- Size: Trade Price Short
siac_cts_input_cta_v2_8_b.trade_price_short.size = 2

-- Parse: Trade Price Short
siac_cts_input_cta_v2_8_b.trade_price_short.parse = TvbRange.uint

-- Display: Trade Price Short
siac_cts_input_cta_v2_8_b.trade_price_short.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price Short
siac_cts_input_cta_v2_8_b.trade_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Trade Price Short
siac_cts_input_cta_v2_8_b.trade_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.trade_price_short.size
  local range = buffer(offset, length)
  local raw = siac_cts_input_cta_v2_8_b.trade_price_short.parse(range)
  local value = siac_cts_input_cta_v2_8_b.trade_price_short.translate(raw)
  local display = siac_cts_input_cta_v2_8_b.trade_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.trade_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Reporting Facility Id: Identifies the Participant with whom a Trade Reporting Facility
-- (TRF) has been formed. Space-filled when TRF Not Applicable

siac_cts_input_cta_v2_8_b.trade_reporting_facility_id = {}

-- Size: Trade Reporting Facility Id
siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.size = 1

-- Parse: Trade Reporting Facility Id
siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.parse = TvbRange.string

-- Display: Trade Reporting Facility Id
siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.display = function(value)
  if value == " " then
    return "Trade Reporting Facility Id: Trf Not Applicable (<whitespace>)"
  end
  if value == "d" then
    return "Trade Reporting Facility Id: Finra Adf (d)"
  end
  if value == "B" then
    return "Trade Reporting Facility Id: Finra Nasdaq Trf Chicago (B)"
  end
  if value == "N" then
    return "Trade Reporting Facility Id: Finra Nyse Trf (N)"
  end
  if value == "T" then
    return "Trade Reporting Facility Id: Finra Nasdaq Trf Carteret (T)"
  end

  return "Trade Reporting Facility Id: Unknown("..value..")"
end

-- Dissect: Trade Reporting Facility Id
siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.parse(range)
  local display = siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.trade_reporting_facility_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Through Exempt Indicator: Denotes whether or not a trade is exempt (Rule 611) and, when
-- used jointly with certain Sale Conditions, describes the characteristics of a particular trade

siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator = {}

-- Size: Trade Through Exempt Indicator
siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.size = 1

-- Parse: Trade Through Exempt Indicator
siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.parse = TvbRange.string

-- Display: Trade Through Exempt Indicator
siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.labels = {
  ["0"] = "Trade Through Exempt Indicator: Not A Trade Through Exemption (0)",
  ["1"] = "Trade Through Exempt Indicator: Trade Through Exemption (1)",
}

siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.display = function(value)
  return siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.labels[value] or "Trade Through Exempt Indicator: Unknown("..value..")"
end

-- Dissect: Trade Through Exempt Indicator
siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.parse(range)
  local display = siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.trade_through_exempt_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Volume: Total number of shares traded in a single transaction for an individual security

siac_cts_input_cta_v2_8_b.trade_volume = {}

-- Size: Trade Volume
siac_cts_input_cta_v2_8_b.trade_volume.size = 4

-- Parse: Trade Volume
siac_cts_input_cta_v2_8_b.trade_volume.parse = TvbRange.uint

-- Display: Trade Volume
siac_cts_input_cta_v2_8_b.trade_volume.display = function(value)
  return "Trade Volume: "..value
end

-- Dissect: Trade Volume
siac_cts_input_cta_v2_8_b.trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.trade_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.trade_volume.parse(range)
  local display = siac_cts_input_cta_v2_8_b.trade_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.trade_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Volume Short: Total number of shares traded in a single transaction for an individual
-- security (short form)

siac_cts_input_cta_v2_8_b.trade_volume_short = {}

-- Size: Trade Volume Short
siac_cts_input_cta_v2_8_b.trade_volume_short.size = 2

-- Parse: Trade Volume Short
siac_cts_input_cta_v2_8_b.trade_volume_short.parse = TvbRange.uint

-- Display: Trade Volume Short
siac_cts_input_cta_v2_8_b.trade_volume_short.display = function(value)
  return "Trade Volume: "..value
end

-- Dissect: Trade Volume Short
siac_cts_input_cta_v2_8_b.trade_volume_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.trade_volume_short.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.trade_volume_short.parse(range)
  local display = siac_cts_input_cta_v2_8_b.trade_volume_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.trade_volume_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status Id: Unique identifier for each Trading Status Message; used to eliminate duplicate
-- Trading Status messages received over CQS and CTS input lines

siac_cts_input_cta_v2_8_b.trading_status_id = {}

-- Size: Trading Status Id
siac_cts_input_cta_v2_8_b.trading_status_id.size = 4

-- Parse: Trading Status Id
siac_cts_input_cta_v2_8_b.trading_status_id.parse = TvbRange.uint

-- Display: Trading Status Id
siac_cts_input_cta_v2_8_b.trading_status_id.display = function(value)
  return "Trading Status Id: "..value
end

-- Dissect: Trading Status Id
siac_cts_input_cta_v2_8_b.trading_status_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.trading_status_id.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.trading_status_id.parse(range)
  local display = siac_cts_input_cta_v2_8_b.trading_status_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.trading_status_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Designates the Cta binary protocol version

siac_cts_input_cta_v2_8_b.version = {}

-- Size: Version
siac_cts_input_cta_v2_8_b.version.size = 1

-- Parse: Version
siac_cts_input_cta_v2_8_b.version.parse = TvbRange.uint

-- Display: Version
siac_cts_input_cta_v2_8_b.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
siac_cts_input_cta_v2_8_b.version.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_input_cta_v2_8_b.version.size
  local range = buffer(offset, length)
  local value = siac_cts_input_cta_v2_8_b.version.parse(range)
  local display = siac_cts_input_cta_v2_8_b.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Siac Cts Input Cta 2.8.b
-----------------------------------------------------------------------

-- ***********************************************************************
-- Timestamp 2

siac_cts_input_cta_v2_8_b.timestamp_2 = {}

-- Size: Timestamp 2
siac_cts_input_cta_v2_8_b.timestamp_2.size =
  siac_cts_input_cta_v2_8_b.seconds.size + 
  siac_cts_input_cta_v2_8_b.nanoseconds.size

-- Display: Timestamp 2
siac_cts_input_cta_v2_8_b.timestamp_2.display = function(packet, parent, value)
  -- Check null value
  if value == nil or value == UInt64(0) then
    return "Not Applicable"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cts_input_cta_v2_8_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Timestamp 2
siac_cts_input_cta_v2_8_b.timestamp_2.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = siac_cts_input_cta_v2_8_b.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = siac_cts_input_cta_v2_8_b.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local timestamp_2 = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, timestamp_2
end

-- Dissect: Timestamp 2
siac_cts_input_cta_v2_8_b.timestamp_2.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cts_input_cta_v2_8_b.timestamp_2.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cts_input_cta_v2_8_b.fields.timestamp_2_utc
    if siac_cts_input_cta_v2_8_b.timestamp_format == 2 then field = omi_siac_cts_input_cta_v2_8_b.fields.timestamp_2 end
    if seconds == 0 and nanoseconds == 0 then
      -- Null: keeps the field's type, reads as its name
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(0, 0))
      parent:set_text("Timestamp 2: Not Applicable")
    else
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    end
    local index = siac_cts_input_cta_v2_8_b.timestamp_2.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.timestamp_2.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Cancel Error Message: Allows a Participant to cancel or error trade reports for CTA
-- eligible Equity, Local Issue or Bond originally reported using a fixed message format.

siac_cts_input_cta_v2_8_b.trade_cancel_error_message = {}

-- Size: Trade Cancel Error Message
siac_cts_input_cta_v2_8_b.trade_cancel_error_message.size =
  siac_cts_input_cta_v2_8_b.security_symbol.size + 
  siac_cts_input_cta_v2_8_b.instrument_type.size + 
  siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.size + 
  siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.size + 
  siac_cts_input_cta_v2_8_b.original_participant_reference_number.size + 
  siac_cts_input_cta_v2_8_b.timestamp_2.size + 
  siac_cts_input_cta_v2_8_b.cancel_error_action.size

-- Display: Trade Cancel Error Message
siac_cts_input_cta_v2_8_b.trade_cancel_error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Error Message
siac_cts_input_cta_v2_8_b.trade_cancel_error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_input_cta_v2_8_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_input_cta_v2_8_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Original Participant Reference Number: Signed Long
  index, original_participant_reference_number = siac_cts_input_cta_v2_8_b.original_participant_reference_number.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cts_input_cta_v2_8_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Cancel Error Action: Char
  index, cancel_error_action = siac_cts_input_cta_v2_8_b.cancel_error_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Error Message
siac_cts_input_cta_v2_8_b.trade_cancel_error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.trade_cancel_error_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.trade_cancel_error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.trade_cancel_error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.trade_cancel_error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Short Trade Message: Reports trade information with fractional volume when the trade
-- meets all criteria for the compact Short format; otherwise the Long Trade or Fractional Long
-- Trade message is used.

siac_cts_input_cta_v2_8_b.fractional_short_trade_message = {}

-- Size: Fractional Short Trade Message
siac_cts_input_cta_v2_8_b.fractional_short_trade_message.size =
  siac_cts_input_cta_v2_8_b.security_symbol_short.size + 
  siac_cts_input_cta_v2_8_b.sale_condition_short.size + 
  siac_cts_input_cta_v2_8_b.sale_condition_category.size + 
  siac_cts_input_cta_v2_8_b.trade_price_short.size + 
  siac_cts_input_cta_v2_8_b.fractional_trade_volume_short.size + 
  siac_cts_input_cta_v2_8_b.reserved_3.size

-- Display: Fractional Short Trade Message
siac_cts_input_cta_v2_8_b.fractional_short_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Short Trade Message
siac_cts_input_cta_v2_8_b.fractional_short_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol Short: Char[]
  index, security_symbol_short = siac_cts_input_cta_v2_8_b.security_symbol_short.dissect(buffer, index, packet, parent)

  -- Sale Condition Short: Char
  index, sale_condition_short = siac_cts_input_cta_v2_8_b.sale_condition_short.dissect(buffer, index, packet, parent)

  -- Sale Condition Category: Char
  index, sale_condition_category = siac_cts_input_cta_v2_8_b.sale_condition_category.dissect(buffer, index, packet, parent)

  -- Trade Price Short: Short
  index, trade_price_short = siac_cts_input_cta_v2_8_b.trade_price_short.dissect(buffer, index, packet, parent)

  -- Fractional Trade Volume Short: Integer
  index, fractional_trade_volume_short = siac_cts_input_cta_v2_8_b.fractional_trade_volume_short.dissect(buffer, index, packet, parent)

  -- Reserved 3: Char[]
  if show.padding then
    index, reserved_3 = siac_cts_input_cta_v2_8_b.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cts_input_cta_v2_8_b.reserved_3.size
  end

  return index
end

-- Dissect: Fractional Short Trade Message
siac_cts_input_cta_v2_8_b.fractional_short_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.fractional_short_trade_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.fractional_short_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.fractional_short_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.fractional_short_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Short Trade Message: Reports trade information for CTA eligible Equity, Local Issues or Bonds
-- when the trade meets all criteria for the compact Short format; otherwise the Long Trade message
-- is used.

siac_cts_input_cta_v2_8_b.short_trade_message = {}

-- Size: Short Trade Message
siac_cts_input_cta_v2_8_b.short_trade_message.size =
  siac_cts_input_cta_v2_8_b.security_symbol_short.size + 
  siac_cts_input_cta_v2_8_b.sale_condition_short.size + 
  siac_cts_input_cta_v2_8_b.sale_condition_category.size + 
  siac_cts_input_cta_v2_8_b.trade_price_short.size + 
  siac_cts_input_cta_v2_8_b.trade_volume_short.size + 
  siac_cts_input_cta_v2_8_b.reserved_3.size

-- Display: Short Trade Message
siac_cts_input_cta_v2_8_b.short_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Short Trade Message
siac_cts_input_cta_v2_8_b.short_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol Short: Char[]
  index, security_symbol_short = siac_cts_input_cta_v2_8_b.security_symbol_short.dissect(buffer, index, packet, parent)

  -- Sale Condition Short: Char
  index, sale_condition_short = siac_cts_input_cta_v2_8_b.sale_condition_short.dissect(buffer, index, packet, parent)

  -- Sale Condition Category: Char
  index, sale_condition_category = siac_cts_input_cta_v2_8_b.sale_condition_category.dissect(buffer, index, packet, parent)

  -- Trade Price Short: Short
  index, trade_price_short = siac_cts_input_cta_v2_8_b.trade_price_short.dissect(buffer, index, packet, parent)

  -- Trade Volume Short: Short
  index, trade_volume_short = siac_cts_input_cta_v2_8_b.trade_volume_short.dissect(buffer, index, packet, parent)

  -- Reserved 3: Char[]
  if show.padding then
    index, reserved_3 = siac_cts_input_cta_v2_8_b.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cts_input_cta_v2_8_b.reserved_3.size
  end

  return index
end

-- Dissect: Short Trade Message
siac_cts_input_cta_v2_8_b.short_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.short_trade_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.short_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.short_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.short_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Message: Allows a Participant that is the listing exchange to notify CTS of
-- Trading Halts, Resumes, Indications, Imbalances, Short Sale Restriction Indicators and LULD
-- Reference Prices. Bidirectional.

siac_cts_input_cta_v2_8_b.trading_status_message = {}

-- Size: Trading Status Message
siac_cts_input_cta_v2_8_b.trading_status_message.size =
  siac_cts_input_cta_v2_8_b.security_symbol.size + 
  siac_cts_input_cta_v2_8_b.instrument_type.size + 
  siac_cts_input_cta_v2_8_b.last_price_opening_reopening_luld_reference_price.size + 
  siac_cts_input_cta_v2_8_b.high_indication_price_upper_limit_price_band.size + 
  siac_cts_input_cta_v2_8_b.low_indication_price_lower_limit_price_band.size + 
  siac_cts_input_cta_v2_8_b.buy_volume.size + 
  siac_cts_input_cta_v2_8_b.sell_volume.size + 
  siac_cts_input_cta_v2_8_b.security_status.size + 
  siac_cts_input_cta_v2_8_b.halt_reason.size + 
  siac_cts_input_cta_v2_8_b.short_sale_restriction_indicator.size + 
  siac_cts_input_cta_v2_8_b.trading_status_id.size

-- Display: Trading Status Message
siac_cts_input_cta_v2_8_b.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
siac_cts_input_cta_v2_8_b.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_input_cta_v2_8_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_input_cta_v2_8_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Last Price Opening Reopening Luld Reference Price: Long
  index, last_price_opening_reopening_luld_reference_price = siac_cts_input_cta_v2_8_b.last_price_opening_reopening_luld_reference_price.dissect(buffer, index, packet, parent)

  -- High Indication Price Upper Limit Price Band: Long
  index, high_indication_price_upper_limit_price_band = siac_cts_input_cta_v2_8_b.high_indication_price_upper_limit_price_band.dissect(buffer, index, packet, parent)

  -- Low Indication Price Lower Limit Price Band: Long
  index, low_indication_price_lower_limit_price_band = siac_cts_input_cta_v2_8_b.low_indication_price_lower_limit_price_band.dissect(buffer, index, packet, parent)

  -- Buy Volume: Integer
  index, buy_volume = siac_cts_input_cta_v2_8_b.buy_volume.dissect(buffer, index, packet, parent)

  -- Sell Volume: Integer
  index, sell_volume = siac_cts_input_cta_v2_8_b.sell_volume.dissect(buffer, index, packet, parent)

  -- Security Status: Char
  index, security_status = siac_cts_input_cta_v2_8_b.security_status.dissect(buffer, index, packet, parent)

  -- Halt Reason: Char
  index, halt_reason = siac_cts_input_cta_v2_8_b.halt_reason.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_input_cta_v2_8_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Trading Status Id: Integer
  index, trading_status_id = siac_cts_input_cta_v2_8_b.trading_status_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Status Message
siac_cts_input_cta_v2_8_b.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.trading_status_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Long Trade Message: Used to report trade information for CTA eligible Equity, Local
-- Issues or Bonds in fractional volume.

siac_cts_input_cta_v2_8_b.fractional_long_trade_message = {}

-- Size: Fractional Long Trade Message
siac_cts_input_cta_v2_8_b.fractional_long_trade_message.size =
  siac_cts_input_cta_v2_8_b.security_symbol.size + 
  siac_cts_input_cta_v2_8_b.instrument_type.size + 
  siac_cts_input_cta_v2_8_b.sale_condition.size + 
  siac_cts_input_cta_v2_8_b.trade_price.size + 
  siac_cts_input_cta_v2_8_b.fractional_trade_volume.size + 
  siac_cts_input_cta_v2_8_b.sellers_sale_days.size + 
  siac_cts_input_cta_v2_8_b.stop_stock_indicator.size + 
  siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.size + 
  siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.size + 
  siac_cts_input_cta_v2_8_b.timestamp_2.size

-- Display: Fractional Long Trade Message
siac_cts_input_cta_v2_8_b.fractional_long_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Long Trade Message
siac_cts_input_cta_v2_8_b.fractional_long_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_input_cta_v2_8_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_input_cta_v2_8_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Condition: Char[]
  index, sale_condition = siac_cts_input_cta_v2_8_b.sale_condition.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_input_cta_v2_8_b.trade_price.dissect(buffer, index, packet, parent)

  -- Fractional Trade Volume: Long
  index, fractional_trade_volume = siac_cts_input_cta_v2_8_b.fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_input_cta_v2_8_b.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_input_cta_v2_8_b.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cts_input_cta_v2_8_b.timestamp_2.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Long Trade Message
siac_cts_input_cta_v2_8_b.fractional_long_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.fractional_long_trade_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.fractional_long_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.fractional_long_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.fractional_long_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Trade Message: Used to report trade information for CTA eligible Equity, Local Issue or
-- Bonds.

siac_cts_input_cta_v2_8_b.long_trade_message = {}

-- Size: Long Trade Message
siac_cts_input_cta_v2_8_b.long_trade_message.size =
  siac_cts_input_cta_v2_8_b.security_symbol.size + 
  siac_cts_input_cta_v2_8_b.instrument_type.size + 
  siac_cts_input_cta_v2_8_b.sale_condition.size + 
  siac_cts_input_cta_v2_8_b.trade_price.size + 
  siac_cts_input_cta_v2_8_b.trade_volume.size + 
  siac_cts_input_cta_v2_8_b.sellers_sale_days.size + 
  siac_cts_input_cta_v2_8_b.stop_stock_indicator.size + 
  siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.size + 
  siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.size + 
  siac_cts_input_cta_v2_8_b.timestamp_2.size

-- Display: Long Trade Message
siac_cts_input_cta_v2_8_b.long_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Trade Message
siac_cts_input_cta_v2_8_b.long_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_input_cta_v2_8_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_input_cta_v2_8_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Condition: Char[]
  index, sale_condition = siac_cts_input_cta_v2_8_b.sale_condition.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_input_cta_v2_8_b.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: Integer
  index, trade_volume = siac_cts_input_cta_v2_8_b.trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_input_cta_v2_8_b.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_input_cta_v2_8_b.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cts_input_cta_v2_8_b.timestamp_2.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Trade Message
siac_cts_input_cta_v2_8_b.long_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.long_trade_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.long_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.long_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.long_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Trade Correction Message: Used to correct a trade when the corrected Trade Volume is a
-- fractional value.

siac_cts_input_cta_v2_8_b.fractional_trade_correction_message = {}

-- Size: Fractional Trade Correction Message
siac_cts_input_cta_v2_8_b.fractional_trade_correction_message.size =
  siac_cts_input_cta_v2_8_b.security_symbol.size + 
  siac_cts_input_cta_v2_8_b.instrument_type.size + 
  siac_cts_input_cta_v2_8_b.corrected_sale_condition.size + 
  siac_cts_input_cta_v2_8_b.corrected_trade_price.size + 
  siac_cts_input_cta_v2_8_b.corrected_fractional_trade_volume.size + 
  siac_cts_input_cta_v2_8_b.corrected_sellers_sale_days.size + 
  siac_cts_input_cta_v2_8_b.corrected_stop_stock_indicator.size + 
  siac_cts_input_cta_v2_8_b.corrected_trade_through_exempt_indicator.size + 
  siac_cts_input_cta_v2_8_b.corrected_short_sale_restriction_indicator.size + 
  siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.size + 
  siac_cts_input_cta_v2_8_b.timestamp_2.size + 
  siac_cts_input_cta_v2_8_b.original_participant_reference_number.size

-- Display: Fractional Trade Correction Message
siac_cts_input_cta_v2_8_b.fractional_trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Trade Correction Message
siac_cts_input_cta_v2_8_b.fractional_trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_input_cta_v2_8_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_input_cta_v2_8_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Corrected Sale Condition: Char[]
  index, corrected_sale_condition = siac_cts_input_cta_v2_8_b.corrected_sale_condition.dissect(buffer, index, packet, parent)

  -- Corrected Trade Price: Long
  index, corrected_trade_price = siac_cts_input_cta_v2_8_b.corrected_trade_price.dissect(buffer, index, packet, parent)

  -- Corrected Fractional Trade Volume: Long
  index, corrected_fractional_trade_volume = siac_cts_input_cta_v2_8_b.corrected_fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Corrected Sellers Sale Days: Byte
  index, corrected_sellers_sale_days = siac_cts_input_cta_v2_8_b.corrected_sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Corrected Stop Stock Indicator: Char
  index, corrected_stop_stock_indicator = siac_cts_input_cta_v2_8_b.corrected_stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Corrected Trade Through Exempt Indicator: Char
  index, corrected_trade_through_exempt_indicator = siac_cts_input_cta_v2_8_b.corrected_trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Corrected Short Sale Restriction Indicator: Char
  index, corrected_short_sale_restriction_indicator = siac_cts_input_cta_v2_8_b.corrected_short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cts_input_cta_v2_8_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Original Participant Reference Number: Signed Long
  index, original_participant_reference_number = siac_cts_input_cta_v2_8_b.original_participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Trade Correction Message
siac_cts_input_cta_v2_8_b.fractional_trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.fractional_trade_correction_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.fractional_trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.fractional_trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.fractional_trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Correction Message: Used to correct CTA eligible Equity, Local Issue or Bond trade
-- information.

siac_cts_input_cta_v2_8_b.trade_correction_message = {}

-- Size: Trade Correction Message
siac_cts_input_cta_v2_8_b.trade_correction_message.size =
  siac_cts_input_cta_v2_8_b.security_symbol.size + 
  siac_cts_input_cta_v2_8_b.instrument_type.size + 
  siac_cts_input_cta_v2_8_b.corrected_sale_condition.size + 
  siac_cts_input_cta_v2_8_b.corrected_trade_price.size + 
  siac_cts_input_cta_v2_8_b.corrected_trade_volume.size + 
  siac_cts_input_cta_v2_8_b.corrected_sellers_sale_days.size + 
  siac_cts_input_cta_v2_8_b.corrected_stop_stock_indicator.size + 
  siac_cts_input_cta_v2_8_b.corrected_trade_through_exempt_indicator.size + 
  siac_cts_input_cta_v2_8_b.corrected_short_sale_restriction_indicator.size + 
  siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.size + 
  siac_cts_input_cta_v2_8_b.timestamp_2.size + 
  siac_cts_input_cta_v2_8_b.original_participant_reference_number.size

-- Display: Trade Correction Message
siac_cts_input_cta_v2_8_b.trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Correction Message
siac_cts_input_cta_v2_8_b.trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_input_cta_v2_8_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_input_cta_v2_8_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Corrected Sale Condition: Char[]
  index, corrected_sale_condition = siac_cts_input_cta_v2_8_b.corrected_sale_condition.dissect(buffer, index, packet, parent)

  -- Corrected Trade Price: Long
  index, corrected_trade_price = siac_cts_input_cta_v2_8_b.corrected_trade_price.dissect(buffer, index, packet, parent)

  -- Corrected Trade Volume: Integer
  index, corrected_trade_volume = siac_cts_input_cta_v2_8_b.corrected_trade_volume.dissect(buffer, index, packet, parent)

  -- Corrected Sellers Sale Days: Byte
  index, corrected_sellers_sale_days = siac_cts_input_cta_v2_8_b.corrected_sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Corrected Stop Stock Indicator: Char
  index, corrected_stop_stock_indicator = siac_cts_input_cta_v2_8_b.corrected_stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Corrected Trade Through Exempt Indicator: Char
  index, corrected_trade_through_exempt_indicator = siac_cts_input_cta_v2_8_b.corrected_trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Corrected Short Sale Restriction Indicator: Char
  index, corrected_short_sale_restriction_indicator = siac_cts_input_cta_v2_8_b.corrected_short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cts_input_cta_v2_8_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Original Participant Reference Number: Signed Long
  index, original_participant_reference_number = siac_cts_input_cta_v2_8_b.original_participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Correction Message
siac_cts_input_cta_v2_8_b.trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.trade_correction_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Status Message: Transmitted when a Participant in a CTA eligible security requires
-- Auction Information. Initial Auction Collar is published after the LULD Trading Pause.

siac_cts_input_cta_v2_8_b.auction_status_message = {}

-- Size: Auction Status Message
siac_cts_input_cta_v2_8_b.auction_status_message.size =
  siac_cts_input_cta_v2_8_b.security_symbol.size + 
  siac_cts_input_cta_v2_8_b.instrument_type.size + 
  siac_cts_input_cta_v2_8_b.auction_collar_reference_price.size + 
  siac_cts_input_cta_v2_8_b.auction_collar_upper_threshold_price.size + 
  siac_cts_input_cta_v2_8_b.auction_collar_lower_threshold_price.size + 
  siac_cts_input_cta_v2_8_b.number_of_extensions.size + 
  siac_cts_input_cta_v2_8_b.reserved_62.size

-- Display: Auction Status Message
siac_cts_input_cta_v2_8_b.auction_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Status Message
siac_cts_input_cta_v2_8_b.auction_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_input_cta_v2_8_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_input_cta_v2_8_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Auction Collar Reference Price: Long
  index, auction_collar_reference_price = siac_cts_input_cta_v2_8_b.auction_collar_reference_price.dissect(buffer, index, packet, parent)

  -- Auction Collar Upper Threshold Price: Long
  index, auction_collar_upper_threshold_price = siac_cts_input_cta_v2_8_b.auction_collar_upper_threshold_price.dissect(buffer, index, packet, parent)

  -- Auction Collar Lower Threshold Price: Long
  index, auction_collar_lower_threshold_price = siac_cts_input_cta_v2_8_b.auction_collar_lower_threshold_price.dissect(buffer, index, packet, parent)

  -- Number Of Extensions: Byte
  index, number_of_extensions = siac_cts_input_cta_v2_8_b.number_of_extensions.dissect(buffer, index, packet, parent)

  -- Reserved 62: Char[]
  if show.padding then
    index, reserved_62 = siac_cts_input_cta_v2_8_b.reserved_62.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cts_input_cta_v2_8_b.reserved_62.size
  end

  return index
end

-- Dissect: Auction Status Message
siac_cts_input_cta_v2_8_b.auction_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.auction_status_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.auction_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.auction_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.auction_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Prior Day Trade Date And Time

siac_cts_input_cta_v2_8_b.prior_day_trade_date_and_time = {}

-- Size: Prior Day Trade Date And Time
siac_cts_input_cta_v2_8_b.prior_day_trade_date_and_time.size =
  siac_cts_input_cta_v2_8_b.seconds.size + 
  siac_cts_input_cta_v2_8_b.nanoseconds.size

-- Display: Prior Day Trade Date And Time
siac_cts_input_cta_v2_8_b.prior_day_trade_date_and_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil or value == UInt64(0) then
    return "Not Applicable"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cts_input_cta_v2_8_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Prior Day Trade Date And Time
siac_cts_input_cta_v2_8_b.prior_day_trade_date_and_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = siac_cts_input_cta_v2_8_b.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = siac_cts_input_cta_v2_8_b.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local prior_day_trade_date_and_time = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, prior_day_trade_date_and_time
end

-- Dissect: Prior Day Trade Date And Time
siac_cts_input_cta_v2_8_b.prior_day_trade_date_and_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cts_input_cta_v2_8_b.prior_day_trade_date_and_time.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cts_input_cta_v2_8_b.fields.prior_day_trade_date_and_time_utc
    if siac_cts_input_cta_v2_8_b.timestamp_format == 2 then field = omi_siac_cts_input_cta_v2_8_b.fields.prior_day_trade_date_and_time end
    if seconds == 0 and nanoseconds == 0 then
      -- Null: keeps the field's type, reads as its name
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(0, 0))
      parent:set_text("Prior Day Trade Date And Time: Not Applicable")
    else
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    end
    local index = siac_cts_input_cta_v2_8_b.prior_day_trade_date_and_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.prior_day_trade_date_and_time.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Prior Day Trade Cancel Error Message: Reports the cancellation or error of a
-- fractional trade or correction originally reported earlier than the current day.

siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_cancel_error_message = {}

-- Size: Fractional Prior Day Trade Cancel Error Message
siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_cancel_error_message.size =
  siac_cts_input_cta_v2_8_b.security_symbol.size + 
  siac_cts_input_cta_v2_8_b.instrument_type.size + 
  siac_cts_input_cta_v2_8_b.sale_condition.size + 
  siac_cts_input_cta_v2_8_b.trade_price.size + 
  siac_cts_input_cta_v2_8_b.fractional_trade_volume.size + 
  siac_cts_input_cta_v2_8_b.sellers_sale_days.size + 
  siac_cts_input_cta_v2_8_b.stop_stock_indicator.size + 
  siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.size + 
  siac_cts_input_cta_v2_8_b.short_sale_restriction_indicator.size + 
  siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.size + 
  siac_cts_input_cta_v2_8_b.prior_day_trade_date_and_time.size + 
  siac_cts_input_cta_v2_8_b.cancel_error_action.size

-- Display: Fractional Prior Day Trade Cancel Error Message
siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_cancel_error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Prior Day Trade Cancel Error Message
siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_cancel_error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_input_cta_v2_8_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_input_cta_v2_8_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Condition: Char[]
  index, sale_condition = siac_cts_input_cta_v2_8_b.sale_condition.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_input_cta_v2_8_b.trade_price.dissect(buffer, index, packet, parent)

  -- Fractional Trade Volume: Long
  index, fractional_trade_volume = siac_cts_input_cta_v2_8_b.fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_input_cta_v2_8_b.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_input_cta_v2_8_b.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_input_cta_v2_8_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Prior Day Trade Date And Time: Struct of 2 fields
  index, prior_day_trade_date_and_time = siac_cts_input_cta_v2_8_b.prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  -- Cancel Error Action: Char
  index, cancel_error_action = siac_cts_input_cta_v2_8_b.cancel_error_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Prior Day Trade Cancel Error Message
siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_cancel_error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.fractional_prior_day_trade_cancel_error_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_cancel_error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_cancel_error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_cancel_error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Prior Day Trade Cancel Error Message: Used to cancel or error a trade or correction originally
-- reported earlier than the current day.

siac_cts_input_cta_v2_8_b.prior_day_trade_cancel_error_message = {}

-- Size: Prior Day Trade Cancel Error Message
siac_cts_input_cta_v2_8_b.prior_day_trade_cancel_error_message.size =
  siac_cts_input_cta_v2_8_b.security_symbol.size + 
  siac_cts_input_cta_v2_8_b.instrument_type.size + 
  siac_cts_input_cta_v2_8_b.sale_condition.size + 
  siac_cts_input_cta_v2_8_b.trade_price.size + 
  siac_cts_input_cta_v2_8_b.trade_volume.size + 
  siac_cts_input_cta_v2_8_b.sellers_sale_days.size + 
  siac_cts_input_cta_v2_8_b.stop_stock_indicator.size + 
  siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.size + 
  siac_cts_input_cta_v2_8_b.short_sale_restriction_indicator.size + 
  siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.size + 
  siac_cts_input_cta_v2_8_b.prior_day_trade_date_and_time.size + 
  siac_cts_input_cta_v2_8_b.cancel_error_action.size

-- Display: Prior Day Trade Cancel Error Message
siac_cts_input_cta_v2_8_b.prior_day_trade_cancel_error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Prior Day Trade Cancel Error Message
siac_cts_input_cta_v2_8_b.prior_day_trade_cancel_error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_input_cta_v2_8_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_input_cta_v2_8_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Condition: Char[]
  index, sale_condition = siac_cts_input_cta_v2_8_b.sale_condition.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_input_cta_v2_8_b.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: Integer
  index, trade_volume = siac_cts_input_cta_v2_8_b.trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_input_cta_v2_8_b.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_input_cta_v2_8_b.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_input_cta_v2_8_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Prior Day Trade Date And Time: Struct of 2 fields
  index, prior_day_trade_date_and_time = siac_cts_input_cta_v2_8_b.prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  -- Cancel Error Action: Char
  index, cancel_error_action = siac_cts_input_cta_v2_8_b.cancel_error_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Prior Day Trade Cancel Error Message
siac_cts_input_cta_v2_8_b.prior_day_trade_cancel_error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.prior_day_trade_cancel_error_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.prior_day_trade_cancel_error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.prior_day_trade_cancel_error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.prior_day_trade_cancel_error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Prior Day Trade Message: Reports a trade with fractional volume which occurred earlier
-- than the current trading day and was not reported.

siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_message = {}

-- Size: Fractional Prior Day Trade Message
siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_message.size =
  siac_cts_input_cta_v2_8_b.security_symbol.size + 
  siac_cts_input_cta_v2_8_b.instrument_type.size + 
  siac_cts_input_cta_v2_8_b.sale_condition.size + 
  siac_cts_input_cta_v2_8_b.trade_price.size + 
  siac_cts_input_cta_v2_8_b.fractional_trade_volume.size + 
  siac_cts_input_cta_v2_8_b.sellers_sale_days.size + 
  siac_cts_input_cta_v2_8_b.stop_stock_indicator.size + 
  siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.size + 
  siac_cts_input_cta_v2_8_b.short_sale_restriction_indicator.size + 
  siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.size + 
  siac_cts_input_cta_v2_8_b.prior_day_trade_date_and_time.size

-- Display: Fractional Prior Day Trade Message
siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Prior Day Trade Message
siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_input_cta_v2_8_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_input_cta_v2_8_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Condition: Char[]
  index, sale_condition = siac_cts_input_cta_v2_8_b.sale_condition.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_input_cta_v2_8_b.trade_price.dissect(buffer, index, packet, parent)

  -- Fractional Trade Volume: Long
  index, fractional_trade_volume = siac_cts_input_cta_v2_8_b.fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_input_cta_v2_8_b.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_input_cta_v2_8_b.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_input_cta_v2_8_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Prior Day Trade Date And Time: Struct of 2 fields
  index, prior_day_trade_date_and_time = siac_cts_input_cta_v2_8_b.prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Prior Day Trade Message
siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.fractional_prior_day_trade_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Prior Day Trade Message: Reports a CTA eligible Equity, Local Issue or Bond transaction which
-- occurred earlier than the current trading day and was not reported.

siac_cts_input_cta_v2_8_b.prior_day_trade_message = {}

-- Size: Prior Day Trade Message
siac_cts_input_cta_v2_8_b.prior_day_trade_message.size =
  siac_cts_input_cta_v2_8_b.security_symbol.size + 
  siac_cts_input_cta_v2_8_b.instrument_type.size + 
  siac_cts_input_cta_v2_8_b.sale_condition.size + 
  siac_cts_input_cta_v2_8_b.trade_price.size + 
  siac_cts_input_cta_v2_8_b.trade_volume.size + 
  siac_cts_input_cta_v2_8_b.sellers_sale_days.size + 
  siac_cts_input_cta_v2_8_b.stop_stock_indicator.size + 
  siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.size + 
  siac_cts_input_cta_v2_8_b.short_sale_restriction_indicator.size + 
  siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.size + 
  siac_cts_input_cta_v2_8_b.prior_day_trade_date_and_time.size

-- Display: Prior Day Trade Message
siac_cts_input_cta_v2_8_b.prior_day_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Prior Day Trade Message
siac_cts_input_cta_v2_8_b.prior_day_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_input_cta_v2_8_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_input_cta_v2_8_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Condition: Char[]
  index, sale_condition = siac_cts_input_cta_v2_8_b.sale_condition.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_input_cta_v2_8_b.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: Integer
  index, trade_volume = siac_cts_input_cta_v2_8_b.trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_input_cta_v2_8_b.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_input_cta_v2_8_b.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_input_cta_v2_8_b.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_input_cta_v2_8_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Prior Day Trade Date And Time: Struct of 2 fields
  index, prior_day_trade_date_and_time = siac_cts_input_cta_v2_8_b.prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Prior Day Trade Message
siac_cts_input_cta_v2_8_b.prior_day_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.prior_day_trade_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.prior_day_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.prior_day_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.prior_day_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Original Prior Day Trade Date And Time

siac_cts_input_cta_v2_8_b.original_prior_day_trade_date_and_time = {}

-- Size: Original Prior Day Trade Date And Time
siac_cts_input_cta_v2_8_b.original_prior_day_trade_date_and_time.size =
  siac_cts_input_cta_v2_8_b.seconds.size + 
  siac_cts_input_cta_v2_8_b.nanoseconds.size

-- Display: Original Prior Day Trade Date And Time
siac_cts_input_cta_v2_8_b.original_prior_day_trade_date_and_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil or value == UInt64(0) then
    return "Not Applicable"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cts_input_cta_v2_8_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Original Prior Day Trade Date And Time
siac_cts_input_cta_v2_8_b.original_prior_day_trade_date_and_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = siac_cts_input_cta_v2_8_b.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = siac_cts_input_cta_v2_8_b.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local original_prior_day_trade_date_and_time = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, original_prior_day_trade_date_and_time
end

-- Dissect: Original Prior Day Trade Date And Time
siac_cts_input_cta_v2_8_b.original_prior_day_trade_date_and_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cts_input_cta_v2_8_b.original_prior_day_trade_date_and_time.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cts_input_cta_v2_8_b.fields.original_prior_day_trade_date_and_time_utc
    if siac_cts_input_cta_v2_8_b.timestamp_format == 2 then field = omi_siac_cts_input_cta_v2_8_b.fields.original_prior_day_trade_date_and_time end
    if seconds == 0 and nanoseconds == 0 then
      -- Null: keeps the field's type, reads as its name
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(0, 0))
      parent:set_text("Original Prior Day Trade Date And Time: Not Applicable")
    else
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    end
    local index = siac_cts_input_cta_v2_8_b.original_prior_day_trade_date_and_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.original_prior_day_trade_date_and_time.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Corrected Prior Day Trade Date And Time

siac_cts_input_cta_v2_8_b.corrected_prior_day_trade_date_and_time = {}

-- Size: Corrected Prior Day Trade Date And Time
siac_cts_input_cta_v2_8_b.corrected_prior_day_trade_date_and_time.size =
  siac_cts_input_cta_v2_8_b.seconds.size + 
  siac_cts_input_cta_v2_8_b.nanoseconds.size

-- Display: Corrected Prior Day Trade Date And Time
siac_cts_input_cta_v2_8_b.corrected_prior_day_trade_date_and_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil or value == UInt64(0) then
    return "Not Applicable"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cts_input_cta_v2_8_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Corrected Prior Day Trade Date And Time
siac_cts_input_cta_v2_8_b.corrected_prior_day_trade_date_and_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = siac_cts_input_cta_v2_8_b.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = siac_cts_input_cta_v2_8_b.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local corrected_prior_day_trade_date_and_time = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, corrected_prior_day_trade_date_and_time
end

-- Dissect: Corrected Prior Day Trade Date And Time
siac_cts_input_cta_v2_8_b.corrected_prior_day_trade_date_and_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cts_input_cta_v2_8_b.corrected_prior_day_trade_date_and_time.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cts_input_cta_v2_8_b.fields.corrected_prior_day_trade_date_and_time_utc
    if siac_cts_input_cta_v2_8_b.timestamp_format == 2 then field = omi_siac_cts_input_cta_v2_8_b.fields.corrected_prior_day_trade_date_and_time end
    if seconds == 0 and nanoseconds == 0 then
      -- Null: keeps the field's type, reads as its name
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(0, 0))
      parent:set_text("Corrected Prior Day Trade Date And Time: Not Applicable")
    else
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    end
    local index = siac_cts_input_cta_v2_8_b.corrected_prior_day_trade_date_and_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.corrected_prior_day_trade_date_and_time.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Prior Day Trade Correction Message: Used to correct a prior day transaction when
-- either the original or corrected volume is a fractional value.

siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_correction_message = {}

-- Size: Fractional Prior Day Trade Correction Message
siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_correction_message.size =
  siac_cts_input_cta_v2_8_b.security_symbol.size + 
  siac_cts_input_cta_v2_8_b.instrument_type.size + 
  siac_cts_input_cta_v2_8_b.corrected_sale_condition.size + 
  siac_cts_input_cta_v2_8_b.corrected_trade_price.size + 
  siac_cts_input_cta_v2_8_b.corrected_fractional_trade_volume.size + 
  siac_cts_input_cta_v2_8_b.corrected_sellers_sale_days.size + 
  siac_cts_input_cta_v2_8_b.corrected_stop_stock_indicator.size + 
  siac_cts_input_cta_v2_8_b.corrected_trade_through_exempt_indicator.size + 
  siac_cts_input_cta_v2_8_b.corrected_short_sale_restriction_indicator.size + 
  siac_cts_input_cta_v2_8_b.corrected_prior_day_trade_date_and_time.size + 
  siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.size + 
  siac_cts_input_cta_v2_8_b.original_sale_condition.size + 
  siac_cts_input_cta_v2_8_b.original_trade_price.size + 
  siac_cts_input_cta_v2_8_b.original_fractional_trade_volume.size + 
  siac_cts_input_cta_v2_8_b.original_sellers_sale_days.size + 
  siac_cts_input_cta_v2_8_b.original_stop_stock_indicator.size + 
  siac_cts_input_cta_v2_8_b.original_trade_through_exempt_indicator.size + 
  siac_cts_input_cta_v2_8_b.original_short_sale_restriction_indicator.size + 
  siac_cts_input_cta_v2_8_b.original_prior_day_trade_date_and_time.size

-- Display: Fractional Prior Day Trade Correction Message
siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Prior Day Trade Correction Message
siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_input_cta_v2_8_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_input_cta_v2_8_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Corrected Sale Condition: Char[]
  index, corrected_sale_condition = siac_cts_input_cta_v2_8_b.corrected_sale_condition.dissect(buffer, index, packet, parent)

  -- Corrected Trade Price: Long
  index, corrected_trade_price = siac_cts_input_cta_v2_8_b.corrected_trade_price.dissect(buffer, index, packet, parent)

  -- Corrected Fractional Trade Volume: Long
  index, corrected_fractional_trade_volume = siac_cts_input_cta_v2_8_b.corrected_fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Corrected Sellers Sale Days: Byte
  index, corrected_sellers_sale_days = siac_cts_input_cta_v2_8_b.corrected_sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Corrected Stop Stock Indicator: Char
  index, corrected_stop_stock_indicator = siac_cts_input_cta_v2_8_b.corrected_stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Corrected Trade Through Exempt Indicator: Char
  index, corrected_trade_through_exempt_indicator = siac_cts_input_cta_v2_8_b.corrected_trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Corrected Short Sale Restriction Indicator: Char
  index, corrected_short_sale_restriction_indicator = siac_cts_input_cta_v2_8_b.corrected_short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Corrected Prior Day Trade Date And Time: Struct of 2 fields
  index, corrected_prior_day_trade_date_and_time = siac_cts_input_cta_v2_8_b.corrected_prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Original Sale Condition: Char[]
  index, original_sale_condition = siac_cts_input_cta_v2_8_b.original_sale_condition.dissect(buffer, index, packet, parent)

  -- Original Trade Price: Long
  index, original_trade_price = siac_cts_input_cta_v2_8_b.original_trade_price.dissect(buffer, index, packet, parent)

  -- Original Fractional Trade Volume: Long
  index, original_fractional_trade_volume = siac_cts_input_cta_v2_8_b.original_fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Original Sellers Sale Days: Byte
  index, original_sellers_sale_days = siac_cts_input_cta_v2_8_b.original_sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Original Stop Stock Indicator: Char
  index, original_stop_stock_indicator = siac_cts_input_cta_v2_8_b.original_stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Original Trade Through Exempt Indicator: Char
  index, original_trade_through_exempt_indicator = siac_cts_input_cta_v2_8_b.original_trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Original Short Sale Restriction Indicator: Char
  index, original_short_sale_restriction_indicator = siac_cts_input_cta_v2_8_b.original_short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Original Prior Day Trade Date And Time: Struct of 2 fields
  index, original_prior_day_trade_date_and_time = siac_cts_input_cta_v2_8_b.original_prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Prior Day Trade Correction Message
siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.fractional_prior_day_trade_correction_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Prior Day Trade Correction Message: Used to correct a transaction originally reported earlier
-- than the current day.

siac_cts_input_cta_v2_8_b.prior_day_trade_correction_message = {}

-- Size: Prior Day Trade Correction Message
siac_cts_input_cta_v2_8_b.prior_day_trade_correction_message.size =
  siac_cts_input_cta_v2_8_b.security_symbol.size + 
  siac_cts_input_cta_v2_8_b.instrument_type.size + 
  siac_cts_input_cta_v2_8_b.corrected_sale_condition.size + 
  siac_cts_input_cta_v2_8_b.corrected_trade_price.size + 
  siac_cts_input_cta_v2_8_b.corrected_trade_volume.size + 
  siac_cts_input_cta_v2_8_b.corrected_sellers_sale_days.size + 
  siac_cts_input_cta_v2_8_b.corrected_stop_stock_indicator.size + 
  siac_cts_input_cta_v2_8_b.corrected_trade_through_exempt_indicator.size + 
  siac_cts_input_cta_v2_8_b.corrected_short_sale_restriction_indicator.size + 
  siac_cts_input_cta_v2_8_b.corrected_prior_day_trade_date_and_time.size + 
  siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.size + 
  siac_cts_input_cta_v2_8_b.original_sale_condition.size + 
  siac_cts_input_cta_v2_8_b.original_trade_price.size + 
  siac_cts_input_cta_v2_8_b.original_trade_volume.size + 
  siac_cts_input_cta_v2_8_b.original_sellers_sale_days.size + 
  siac_cts_input_cta_v2_8_b.original_stop_stock_indicator.size + 
  siac_cts_input_cta_v2_8_b.original_trade_through_exempt_indicator.size + 
  siac_cts_input_cta_v2_8_b.original_short_sale_restriction_indicator.size + 
  siac_cts_input_cta_v2_8_b.original_prior_day_trade_date_and_time.size

-- Display: Prior Day Trade Correction Message
siac_cts_input_cta_v2_8_b.prior_day_trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Prior Day Trade Correction Message
siac_cts_input_cta_v2_8_b.prior_day_trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_input_cta_v2_8_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_input_cta_v2_8_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Corrected Sale Condition: Char[]
  index, corrected_sale_condition = siac_cts_input_cta_v2_8_b.corrected_sale_condition.dissect(buffer, index, packet, parent)

  -- Corrected Trade Price: Long
  index, corrected_trade_price = siac_cts_input_cta_v2_8_b.corrected_trade_price.dissect(buffer, index, packet, parent)

  -- Corrected Trade Volume: Integer
  index, corrected_trade_volume = siac_cts_input_cta_v2_8_b.corrected_trade_volume.dissect(buffer, index, packet, parent)

  -- Corrected Sellers Sale Days: Byte
  index, corrected_sellers_sale_days = siac_cts_input_cta_v2_8_b.corrected_sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Corrected Stop Stock Indicator: Char
  index, corrected_stop_stock_indicator = siac_cts_input_cta_v2_8_b.corrected_stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Corrected Trade Through Exempt Indicator: Char
  index, corrected_trade_through_exempt_indicator = siac_cts_input_cta_v2_8_b.corrected_trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Corrected Short Sale Restriction Indicator: Char
  index, corrected_short_sale_restriction_indicator = siac_cts_input_cta_v2_8_b.corrected_short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Corrected Prior Day Trade Date And Time: Struct of 2 fields
  index, corrected_prior_day_trade_date_and_time = siac_cts_input_cta_v2_8_b.corrected_prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_input_cta_v2_8_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Original Sale Condition: Char[]
  index, original_sale_condition = siac_cts_input_cta_v2_8_b.original_sale_condition.dissect(buffer, index, packet, parent)

  -- Original Trade Price: Long
  index, original_trade_price = siac_cts_input_cta_v2_8_b.original_trade_price.dissect(buffer, index, packet, parent)

  -- Original Trade Volume: Integer
  index, original_trade_volume = siac_cts_input_cta_v2_8_b.original_trade_volume.dissect(buffer, index, packet, parent)

  -- Original Sellers Sale Days: Byte
  index, original_sellers_sale_days = siac_cts_input_cta_v2_8_b.original_sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Original Stop Stock Indicator: Char
  index, original_stop_stock_indicator = siac_cts_input_cta_v2_8_b.original_stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Original Trade Through Exempt Indicator: Char
  index, original_trade_through_exempt_indicator = siac_cts_input_cta_v2_8_b.original_trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Original Short Sale Restriction Indicator: Char
  index, original_short_sale_restriction_indicator = siac_cts_input_cta_v2_8_b.original_short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Original Prior Day Trade Date And Time: Struct of 2 fields
  index, original_prior_day_trade_date_and_time = siac_cts_input_cta_v2_8_b.original_prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Prior Day Trade Correction Message
siac_cts_input_cta_v2_8_b.prior_day_trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.prior_day_trade_correction_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.prior_day_trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.prior_day_trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.prior_day_trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Crossing Session Message: Used to report the total volume and dollar value of trades transacted
-- after the close of a Participant's regular session.

siac_cts_input_cta_v2_8_b.crossing_session_message = {}

-- Size: Crossing Session Message
siac_cts_input_cta_v2_8_b.crossing_session_message.size =
  siac_cts_input_cta_v2_8_b.crossing_session_i_total_trades_volume.size + 
  siac_cts_input_cta_v2_8_b.crossing_session_ii_dollar_value.size + 
  siac_cts_input_cta_v2_8_b.crossing_session_ii_total_trades_volume.size

-- Display: Crossing Session Message
siac_cts_input_cta_v2_8_b.crossing_session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Crossing Session Message
siac_cts_input_cta_v2_8_b.crossing_session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Crossing Session I Total Trades Volume: Long
  index, crossing_session_i_total_trades_volume = siac_cts_input_cta_v2_8_b.crossing_session_i_total_trades_volume.dissect(buffer, index, packet, parent)

  -- Crossing Session Ii Dollar Value: Long
  index, crossing_session_ii_dollar_value = siac_cts_input_cta_v2_8_b.crossing_session_ii_dollar_value.dissect(buffer, index, packet, parent)

  -- Crossing Session Ii Total Trades Volume: Long
  index, crossing_session_ii_total_trades_volume = siac_cts_input_cta_v2_8_b.crossing_session_ii_total_trades_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Crossing Session Message
siac_cts_input_cta_v2_8_b.crossing_session_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.crossing_session_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.crossing_session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.crossing_session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.crossing_session_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Approximate Trades And Total Dollar Value Message: Allows a Participant to report the total
-- trades and total dollar value of trades at their respective market centers.

siac_cts_input_cta_v2_8_b.approximate_trades_and_total_dollar_value_message = {}

-- Size: Approximate Trades And Total Dollar Value Message
siac_cts_input_cta_v2_8_b.approximate_trades_and_total_dollar_value_message.size =
  siac_cts_input_cta_v2_8_b.total_trades.size + 
  siac_cts_input_cta_v2_8_b.dollar_value.size

-- Display: Approximate Trades And Total Dollar Value Message
siac_cts_input_cta_v2_8_b.approximate_trades_and_total_dollar_value_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Approximate Trades And Total Dollar Value Message
siac_cts_input_cta_v2_8_b.approximate_trades_and_total_dollar_value_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Total Trades: Integer
  index, total_trades = siac_cts_input_cta_v2_8_b.total_trades.dissect(buffer, index, packet, parent)

  -- Dollar Value: Long
  index, dollar_value = siac_cts_input_cta_v2_8_b.dollar_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Approximate Trades And Total Dollar Value Message
siac_cts_input_cta_v2_8_b.approximate_trades_and_total_dollar_value_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.approximate_trades_and_total_dollar_value_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.approximate_trades_and_total_dollar_value_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.approximate_trades_and_total_dollar_value_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.approximate_trades_and_total_dollar_value_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bid And Offer Index Message: Contains the Bid and Offer index values.

siac_cts_input_cta_v2_8_b.bid_and_offer_index_message = {}

-- Size: Bid And Offer Index Message
siac_cts_input_cta_v2_8_b.bid_and_offer_index_message.size =
  siac_cts_input_cta_v2_8_b.index_symbol.size + 
  siac_cts_input_cta_v2_8_b.bid_index_value.size + 
  siac_cts_input_cta_v2_8_b.offer_index_value.size

-- Display: Bid And Offer Index Message
siac_cts_input_cta_v2_8_b.bid_and_offer_index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bid And Offer Index Message
siac_cts_input_cta_v2_8_b.bid_and_offer_index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Index Symbol: Char[]
  index, index_symbol = siac_cts_input_cta_v2_8_b.index_symbol.dissect(buffer, index, packet, parent)

  -- Bid Index Value: Signed Long
  index, bid_index_value = siac_cts_input_cta_v2_8_b.bid_index_value.dissect(buffer, index, packet, parent)

  -- Offer Index Value: Signed Long
  index, offer_index_value = siac_cts_input_cta_v2_8_b.offer_index_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bid And Offer Index Message
siac_cts_input_cta_v2_8_b.bid_and_offer_index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.bid_and_offer_index_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.bid_and_offer_index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.bid_and_offer_index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.bid_and_offer_index_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Index Message: Contains the index and the index value.

siac_cts_input_cta_v2_8_b.index_message = {}

-- Size: Index Message
siac_cts_input_cta_v2_8_b.index_message.size =
  siac_cts_input_cta_v2_8_b.index_symbol.size + 
  siac_cts_input_cta_v2_8_b.index_value.size

-- Display: Index Message
siac_cts_input_cta_v2_8_b.index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Message
siac_cts_input_cta_v2_8_b.index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Index Symbol: Char[]
  index, index_symbol = siac_cts_input_cta_v2_8_b.index_symbol.dissect(buffer, index, packet, parent)

  -- Index Value: Signed Long
  index, index_value = siac_cts_input_cta_v2_8_b.index_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Index Message
siac_cts_input_cta_v2_8_b.index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.index_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.index_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Test Message: Generated by CTS or a Participant to exercise the line and verify transmission
-- integrity. Transmitted as the only message in a block.

siac_cts_input_cta_v2_8_b.test_message = {}

-- Size: Test Message
siac_cts_input_cta_v2_8_b.test_message.size =
  siac_cts_input_cta_v2_8_b.data.size

-- Display: Test Message
siac_cts_input_cta_v2_8_b.test_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Test Message
siac_cts_input_cta_v2_8_b.test_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Data: Char[]
  index, data = siac_cts_input_cta_v2_8_b.data.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Test Message
siac_cts_input_cta_v2_8_b.test_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.test_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.test_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.test_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.test_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Day Message: Sent by CTS to a Participant to indicate that the Participant should not
-- transmit any further messages to CTS. Consists of the Message Header only.

siac_cts_input_cta_v2_8_b.end_of_day_message = {}

-- Display: End Of Day Message
siac_cts_input_cta_v2_8_b.end_of_day_message.display = function(packet, parent, length)
  return "End Of Day Message"
end


-- Dissect: End Of Day Message
siac_cts_input_cta_v2_8_b.end_of_day_message.dissect = function(buffer, offset, packet, parent)
  local display = siac_cts_input_cta_v2_8_b.end_of_day_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Line Integrity Message: Consists of the Message Header only. Bidirectional. Used for line
-- keepalive; Block Sequence Number is not incremented for Participant-to-CTS Line Integrity
-- messages.

siac_cts_input_cta_v2_8_b.line_integrity_message = {}

-- Display: Line Integrity Message
siac_cts_input_cta_v2_8_b.line_integrity_message.display = function(packet, parent, length)
  return "Line Integrity Message"
end


-- Dissect: Line Integrity Message
siac_cts_input_cta_v2_8_b.line_integrity_message.dissect = function(buffer, offset, packet, parent)
  local display = siac_cts_input_cta_v2_8_b.line_integrity_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Sequence Information And Message Count Response Message: Generated by CTS to a Participant in
-- response to a Sequence Information and Message Count Inquiry message. Transmitted in a separate
-- block.

siac_cts_input_cta_v2_8_b.sequence_information_and_message_count_response_message = {}

-- Size: Sequence Information And Message Count Response Message
siac_cts_input_cta_v2_8_b.sequence_information_and_message_count_response_message.size =
  siac_cts_input_cta_v2_8_b.current_block_sequence_number.size + 
  siac_cts_input_cta_v2_8_b.last_participant_reference_number.size + 
  siac_cts_input_cta_v2_8_b.message_count.size

-- Display: Sequence Information And Message Count Response Message
siac_cts_input_cta_v2_8_b.sequence_information_and_message_count_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Information And Message Count Response Message
siac_cts_input_cta_v2_8_b.sequence_information_and_message_count_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Current Block Sequence Number: Integer
  index, current_block_sequence_number = siac_cts_input_cta_v2_8_b.current_block_sequence_number.dissect(buffer, index, packet, parent)

  -- Last Participant Reference Number: Signed Long
  index, last_participant_reference_number = siac_cts_input_cta_v2_8_b.last_participant_reference_number.dissect(buffer, index, packet, parent)

  -- Message Count: Long
  index, message_count = siac_cts_input_cta_v2_8_b.message_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Information And Message Count Response Message
siac_cts_input_cta_v2_8_b.sequence_information_and_message_count_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.sequence_information_and_message_count_response_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.sequence_information_and_message_count_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.sequence_information_and_message_count_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.sequence_information_and_message_count_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequence Information And Message Count Inquiry Message: Sent by Participants and the CTS
-- processor to synchronize message sequence numbers. Consists of the Message Header only. Block
-- Sequence Number must be set to Zero.

siac_cts_input_cta_v2_8_b.sequence_information_and_message_count_inquiry_message = {}

-- Display: Sequence Information And Message Count Inquiry Message
siac_cts_input_cta_v2_8_b.sequence_information_and_message_count_inquiry_message.display = function(packet, parent, length)
  return "Sequence Information And Message Count Inquiry Message"
end


-- Dissect: Sequence Information And Message Count Inquiry Message
siac_cts_input_cta_v2_8_b.sequence_information_and_message_count_inquiry_message.dissect = function(buffer, offset, packet, parent)
  local display = siac_cts_input_cta_v2_8_b.sequence_information_and_message_count_inquiry_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Start Of Day Message: Sent by CTS to a Participant to indicate CTS' readiness to accept data
-- transmission. Consists of the Message Header only.

siac_cts_input_cta_v2_8_b.start_of_day_message = {}

-- Display: Start Of Day Message
siac_cts_input_cta_v2_8_b.start_of_day_message.display = function(packet, parent, length)
  return "Start Of Day Message"
end


-- Dissect: Start Of Day Message
siac_cts_input_cta_v2_8_b.start_of_day_message.dissect = function(buffer, offset, packet, parent)
  local display = siac_cts_input_cta_v2_8_b.start_of_day_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Warning Message: Sent from CTS to a Participant in response to a Block Sequence Number Gap. The
-- block will still be processed by CTS.

siac_cts_input_cta_v2_8_b.warning_message = {}

-- Size: Warning Message
siac_cts_input_cta_v2_8_b.warning_message.size =
  siac_cts_input_cta_v2_8_b.previous_block_sequence_number.size + 
  siac_cts_input_cta_v2_8_b.previous_participant_reference_number.size

-- Display: Warning Message
siac_cts_input_cta_v2_8_b.warning_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Warning Message
siac_cts_input_cta_v2_8_b.warning_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Previous Block Sequence Number: Integer
  index, previous_block_sequence_number = siac_cts_input_cta_v2_8_b.previous_block_sequence_number.dissect(buffer, index, packet, parent)

  -- Previous Participant Reference Number: Signed Long
  index, previous_participant_reference_number = siac_cts_input_cta_v2_8_b.previous_participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Warning Message
siac_cts_input_cta_v2_8_b.warning_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.warning_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.warning_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.warning_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.warning_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Rejection Message: Used for all errors to notify a Participant that CTS has found an error in the
-- Block Header, Message Header or Message body of a Participant Input message.

siac_cts_input_cta_v2_8_b.rejection_message = {}

-- Size: Rejection Message
siac_cts_input_cta_v2_8_b.rejection_message.size =
  siac_cts_input_cta_v2_8_b.error_code.size + 
  siac_cts_input_cta_v2_8_b.block_sequence_number.size + 
  siac_cts_input_cta_v2_8_b.participant_reference_number.size + 
  siac_cts_input_cta_v2_8_b.message_id.size

-- Display: Rejection Message
siac_cts_input_cta_v2_8_b.rejection_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rejection Message
siac_cts_input_cta_v2_8_b.rejection_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Error Code: Byte
  index, error_code = siac_cts_input_cta_v2_8_b.error_code.dissect(buffer, index, packet, parent)

  -- Block Sequence Number: Integer
  index, block_sequence_number = siac_cts_input_cta_v2_8_b.block_sequence_number.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_input_cta_v2_8_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Message ID: Byte
  index, message_id = siac_cts_input_cta_v2_8_b.message_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Rejection Message
siac_cts_input_cta_v2_8_b.rejection_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.rejection_message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.rejection_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.rejection_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.rejection_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Payload: Branch

siac_cts_input_cta_v2_8_b.message_payload = {}

-- Dissect: Message Payload
siac_cts_input_cta_v2_8_b.message_payload.dissect = function(buffer, offset, packet, parent, message_header_key)
  -- Dissect Rejection Message
  if message_header_key == 0x4152 then
    return siac_cts_input_cta_v2_8_b.rejection_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Warning Message
  if message_header_key == 0x4157 then
    return siac_cts_input_cta_v2_8_b.warning_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Start Of Day Message
  if message_header_key == 0x4341 then
    return siac_cts_input_cta_v2_8_b.start_of_day_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Sequence Information And Message Count Inquiry Message
  if message_header_key == 0x4349 then
    return siac_cts_input_cta_v2_8_b.sequence_information_and_message_count_inquiry_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Sequence Information And Message Count Response Message
  if message_header_key == 0x434E then
    return siac_cts_input_cta_v2_8_b.sequence_information_and_message_count_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Line Integrity Message
  if message_header_key == 0x4354 then
    return siac_cts_input_cta_v2_8_b.line_integrity_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect End Of Day Message
  if message_header_key == 0x435A then
    return siac_cts_input_cta_v2_8_b.end_of_day_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Test Message
  if message_header_key == 0x4335 then
    return siac_cts_input_cta_v2_8_b.test_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Index Message
  if message_header_key == 0x4949 then
    return siac_cts_input_cta_v2_8_b.index_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Bid And Offer Index Message
  if message_header_key == 0x4951 then
    return siac_cts_input_cta_v2_8_b.bid_and_offer_index_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Approximate Trades And Total Dollar Value Message
  if message_header_key == 0x4D4F then
    return siac_cts_input_cta_v2_8_b.approximate_trades_and_total_dollar_value_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Crossing Session Message
  if message_header_key == 0x4D50 then
    return siac_cts_input_cta_v2_8_b.crossing_session_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Prior Day Trade Correction Message
  if message_header_key == 0x5043 then
    return siac_cts_input_cta_v2_8_b.prior_day_trade_correction_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Fractional Prior Day Trade Correction Message
  if message_header_key == 0x504F then
    return siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_correction_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Prior Day Trade Message
  if message_header_key == 0x5054 then
    return siac_cts_input_cta_v2_8_b.prior_day_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Fractional Prior Day Trade Message
  if message_header_key == 0x5052 then
    return siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Prior Day Trade Cancel Error Message
  if message_header_key == 0x5058 then
    return siac_cts_input_cta_v2_8_b.prior_day_trade_cancel_error_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Fractional Prior Day Trade Cancel Error Message
  if message_header_key == 0x5045 then
    return siac_cts_input_cta_v2_8_b.fractional_prior_day_trade_cancel_error_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Status Message
  if message_header_key == 0x5441 then
    return siac_cts_input_cta_v2_8_b.auction_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Correction Message
  if message_header_key == 0x5443 then
    return siac_cts_input_cta_v2_8_b.trade_correction_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Fractional Trade Correction Message
  if message_header_key == 0x544F then
    return siac_cts_input_cta_v2_8_b.fractional_trade_correction_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Long Trade Message
  if message_header_key == 0x544C then
    return siac_cts_input_cta_v2_8_b.long_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Fractional Long Trade Message
  if message_header_key == 0x5452 then
    return siac_cts_input_cta_v2_8_b.fractional_long_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trading Status Message
  if message_header_key == 0x5453 then
    return siac_cts_input_cta_v2_8_b.trading_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Short Trade Message
  if message_header_key == 0x5454 then
    return siac_cts_input_cta_v2_8_b.short_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Fractional Short Trade Message
  if message_header_key == 0x5448 then
    return siac_cts_input_cta_v2_8_b.fractional_short_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Cancel Error Message
  if message_header_key == 0x5458 then
    return siac_cts_input_cta_v2_8_b.trade_cancel_error_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Timestamp 1: Participant-provided timestamp

siac_cts_input_cta_v2_8_b.timestamp_1 = {}

-- Size: Timestamp 1
siac_cts_input_cta_v2_8_b.timestamp_1.size =
  siac_cts_input_cta_v2_8_b.seconds.size + 
  siac_cts_input_cta_v2_8_b.nanoseconds.size

-- Display: Timestamp 1
siac_cts_input_cta_v2_8_b.timestamp_1.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cts_input_cta_v2_8_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Timestamp 1
siac_cts_input_cta_v2_8_b.timestamp_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = siac_cts_input_cta_v2_8_b.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = siac_cts_input_cta_v2_8_b.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local timestamp_1 = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, timestamp_1
end

-- Dissect: Timestamp 1
siac_cts_input_cta_v2_8_b.timestamp_1.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cts_input_cta_v2_8_b.timestamp_1.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cts_input_cta_v2_8_b.fields.timestamp_1_utc
    if siac_cts_input_cta_v2_8_b.timestamp_format == 2 then field = omi_siac_cts_input_cta_v2_8_b.fields.timestamp_1 end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = siac_cts_input_cta_v2_8_b.timestamp_1.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.timestamp_1.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Header: Cta participant input message header (26 bytes)

siac_cts_input_cta_v2_8_b.message_header = {}

-- Size: Message Header
siac_cts_input_cta_v2_8_b.message_header.size =
  siac_cts_input_cta_v2_8_b.message_length.size + 
  siac_cts_input_cta_v2_8_b.message_category.size + 
  siac_cts_input_cta_v2_8_b.message_type.size + 
  siac_cts_input_cta_v2_8_b.participant_id.size + 
  siac_cts_input_cta_v2_8_b.timestamp_1.size + 
  siac_cts_input_cta_v2_8_b.message_id.size + 
  siac_cts_input_cta_v2_8_b.reserved.size + 
  siac_cts_input_cta_v2_8_b.participant_reference_number.size

-- Display: Message Header
siac_cts_input_cta_v2_8_b.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
siac_cts_input_cta_v2_8_b.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: Short
  index, message_length = siac_cts_input_cta_v2_8_b.message_length.dissect(buffer, index, packet, parent)

  -- Message Category: Char
  index, message_category = siac_cts_input_cta_v2_8_b.message_category.dissect(buffer, index, packet, parent)

  -- Message Type: Char
  index, message_type = siac_cts_input_cta_v2_8_b.message_type.dissect(buffer, index, packet, parent)

  -- Participant ID: Char
  index, participant_id = siac_cts_input_cta_v2_8_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_input_cta_v2_8_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message ID: Byte
  index, message_id = siac_cts_input_cta_v2_8_b.message_id.dissect(buffer, index, packet, parent)

  -- Reserved: Char [4]
  if show.padding then
    index, reserved = siac_cts_input_cta_v2_8_b.reserved.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cts_input_cta_v2_8_b.reserved.size
  end

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_input_cta_v2_8_b.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
siac_cts_input_cta_v2_8_b.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.message_header, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Cta participant input message

siac_cts_input_cta_v2_8_b.message = {}

-- Calculate size of: Message
siac_cts_input_cta_v2_8_b.message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cts_input_cta_v2_8_b.message_header.size

  -- Parse runtime size of: Message Payload
  local message_length = buffer(offset + index - 26, 2):uint()
  index = index + message_length - 26

  return index
end

-- Display: Message
siac_cts_input_cta_v2_8_b.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
siac_cts_input_cta_v2_8_b.message.fields = function(buffer, offset, packet, parent, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 8 fields
  index, message_header = siac_cts_input_cta_v2_8_b.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Header Key
  local message_header_key = buffer(index - 24, 2):uint()

  -- Message Payload: Runtime Type with 27 branches
  index = siac_cts_input_cta_v2_8_b.message_payload.dissect(buffer, index, packet, parent, message_header_key)

  return index
end

-- Dissect: Message
siac_cts_input_cta_v2_8_b.message.dissect = function(buffer, offset, packet, parent, message_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.message, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.message.fields(buffer, offset, packet, parent, message_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.message.fields(buffer, offset, packet, parent, message_index)
  end
end

-- ***********************************************************************
-- Block Header: Cta participant input block header

siac_cts_input_cta_v2_8_b.block_header = {}

-- Size: Block Header
siac_cts_input_cta_v2_8_b.block_header.size =
  siac_cts_input_cta_v2_8_b.version.size + 
  siac_cts_input_cta_v2_8_b.block_size.size + 
  siac_cts_input_cta_v2_8_b.block_sequence_number.size + 
  siac_cts_input_cta_v2_8_b.messages_in_block.size + 
  siac_cts_input_cta_v2_8_b.block_checksum.size

-- Display: Block Header
siac_cts_input_cta_v2_8_b.block_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Block Header
siac_cts_input_cta_v2_8_b.block_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Version: Byte
  index, version = siac_cts_input_cta_v2_8_b.version.dissect(buffer, index, packet, parent)

  -- Block Size: Short
  index, block_size = siac_cts_input_cta_v2_8_b.block_size.dissect(buffer, index, packet, parent)

  -- Block Sequence Number: Integer
  index, block_sequence_number = siac_cts_input_cta_v2_8_b.block_sequence_number.dissect(buffer, index, packet, parent)

  -- Messages In Block: Byte
  index, messages_in_block = siac_cts_input_cta_v2_8_b.messages_in_block.dissect(buffer, index, packet, parent)

  -- Block Checksum: Short
  index, block_checksum = siac_cts_input_cta_v2_8_b.block_checksum.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Block Header
siac_cts_input_cta_v2_8_b.block_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_input_cta_v2_8_b.fields.block_header, buffer(offset, 0))
    local index = siac_cts_input_cta_v2_8_b.block_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_input_cta_v2_8_b.block_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_input_cta_v2_8_b.block_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Cta Tcp Participant Input Block

siac_cts_input_cta_v2_8_b.packet = {}

-- Verify required size of Tcp packet
siac_cts_input_cta_v2_8_b.packet.requiredsize = function(buffer)
  return buffer:len() >= siac_cts_input_cta_v2_8_b.block_separator.size + siac_cts_input_cta_v2_8_b.block_header.size
end

-- Dissect Packet
siac_cts_input_cta_v2_8_b.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Block Separator: Byte [2]
  index, block_separator = siac_cts_input_cta_v2_8_b.block_separator.dissect(buffer, index, packet, parent)

  -- Block Header: Struct of 5 fields
  index, block_header = siac_cts_input_cta_v2_8_b.block_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Messages In Block
  local messages_in_block = buffer(index - 3, 1):uint()

  -- Repeating: Message
  for message_index = 1, messages_in_block do
    index, message = siac_cts_input_cta_v2_8_b.message.dissect(buffer, index, packet, parent, message_index)
  end

  -- Runtime optional field: Block Pad Byte
  local block_pad_byte = nil

  local block_pad_byte_exists = (index % 2 ~= 0)

  if block_pad_byte_exists then
    index, block_pad_byte = siac_cts_input_cta_v2_8_b.block_pad_byte.dissect(buffer, index, packet, parent)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_siac_cts_input_cta_v2_8_b.init()
end

-- Dissector for Siac Cts Input Cta 2.8.b
function omi_siac_cts_input_cta_v2_8_b.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_siac_cts_input_cta_v2_8_b.name

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < 2 + siac_cts_input_cta_v2_8_b.block_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index + 3, 2):uint() + 2
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 12 then
      parent:add_proto_expert_info(omi_siac_cts_input_cta_v2_8_b.experts.block_size_too_small, "Packet of "..size.." bytes ends inside its Block Header")
      return length
    end

    -- The frame is padded to a 2 byte boundary: round up so reassembly spans the pad
    size = size + ((2 - size % 2) % 2)
    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_siac_cts_input_cta_v2_8_b, buffer(index, size), omi_siac_cts_input_cta_v2_8_b.description, "("..size.." Bytes)")
    siac_cts_input_cta_v2_8_b.packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
siac_cts_input_cta_v2_8_b.packet.fingerprint = function(buffer)
  if buffer:len() < 38 then
    return false
  end

  local message_header = buffer(12, 26):bytes():tohex(false, " ")

  -- Rejection Message
  if message_header_key == 0x4152 then
    return true
  end

  -- Warning Message
  if message_header_key == 0x4157 then
    return true
  end

  -- Start Of Day Message
  if message_header_key == 0x4341 then
    return true
  end

  -- Sequence Information And Message Count Inquiry Message
  if message_header_key == 0x4349 then
    return true
  end

  -- Sequence Information And Message Count Response Message
  if message_header_key == 0x434E then
    return true
  end

  -- Line Integrity Message
  if message_header_key == 0x4354 then
    return true
  end

  -- End Of Day Message
  if message_header_key == 0x435A then
    return true
  end

  -- Test Message
  if message_header_key == 0x4335 then
    return true
  end

  -- Index Message
  if message_header_key == 0x4949 then
    return true
  end

  -- Bid And Offer Index Message
  if message_header_key == 0x4951 then
    return true
  end

  -- Approximate Trades And Total Dollar Value Message
  if message_header_key == 0x4D4F then
    return true
  end

  -- Crossing Session Message
  if message_header_key == 0x4D50 then
    return true
  end

  -- Prior Day Trade Correction Message
  if message_header_key == 0x5043 then
    return true
  end

  -- Fractional Prior Day Trade Correction Message
  if message_header_key == 0x504F then
    return true
  end

  -- Prior Day Trade Message
  if message_header_key == 0x5054 then
    return true
  end

  -- Fractional Prior Day Trade Message
  if message_header_key == 0x5052 then
    return true
  end

  -- Prior Day Trade Cancel Error Message
  if message_header_key == 0x5058 then
    return true
  end

  -- Fractional Prior Day Trade Cancel Error Message
  if message_header_key == 0x5045 then
    return true
  end

  -- Auction Status Message
  if message_header_key == 0x5441 then
    return true
  end

  -- Trade Correction Message
  if message_header_key == 0x5443 then
    return true
  end

  -- Fractional Trade Correction Message
  if message_header_key == 0x544F then
    return true
  end

  -- Long Trade Message
  if message_header_key == 0x544C then
    return true
  end

  -- Fractional Long Trade Message
  if message_header_key == 0x5452 then
    return true
  end

  -- Trading Status Message
  if message_header_key == 0x5453 then
    return true
  end

  -- Short Trade Message
  if message_header_key == 0x5454 then
    return true
  end

  -- Fractional Short Trade Message
  if message_header_key == 0x5448 then
    return true
  end

  -- Trade Cancel Error Message
  if message_header_key == 0x5458 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Siac Cts Input Cta 2.8.b (Tcp)
local function omi_siac_cts_input_cta_v2_8_b_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not siac_cts_input_cta_v2_8_b.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not siac_cts_input_cta_v2_8_b.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_siac_cts_input_cta_v2_8_b
  omi_siac_cts_input_cta_v2_8_b.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Siac Cts Input Cta 2.8.b
omi_siac_cts_input_cta_v2_8_b:register_heuristic("tcp", omi_siac_cts_input_cta_v2_8_b_tcp_heuristic)

-- Register Siac Cts Input Cta 2.8.b for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_siac_cts_input_cta_v2_8_b)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: The Securities Industry Automation Corporation
--   Version: 2.8.b
--   Date: Wednesday, July 1, 2026
--   Specification: CTS_Pillar_Input_Specification_ETH.pdf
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
