-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Siac Opra Output Obi 6.4.c Protocol
local omi_siac_opra_output_obi_v6_4_c = Proto("Omi.Siac.Opra.Output.Obi.v6.4.c", "Siac Opra Output Obi 6.4.c")

-- Protocol table
local siac_opra_output_obi_v6_4_c = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Siac Opra Output Obi 6.4.c Fields
omi_siac_opra_output_obi_v6_4_c.fields.administrative_category = ProtoField.new("Administrative Category", "siac.opra.output.obi.v6.4.c.administrativecategory", ftypes.STRING, nil, nil, nil, "Administrative Message")
omi_siac_opra_output_obi_v6_4_c.fields.administrative_message_type = ProtoField.new("Administrative Message Type", "siac.opra.output.obi.v6.4.c.administrativemessagetype", ftypes.STRING, nil, nil, nil, "Message type")
omi_siac_opra_output_obi_v6_4_c.fields.bbo_indicator = ProtoField.new("Bbo Indicator", "siac.opra.output.obi.v6.4.c.bboindicator", ftypes.STRING, nil, nil, nil, "Indicates the effect the new quote has on the Best Bid and/or the Best Offer.")
omi_siac_opra_output_obi_v6_4_c.fields.best_bid_and_offer_appendage = ProtoField.new("Best Bid And Offer Appendage", "siac.opra.output.obi.v6.4.c.bestbidandofferappendage", ftypes.STRING)
omi_siac_opra_output_obi_v6_4_c.fields.best_bid_appendage = ProtoField.new("Best Bid Appendage", "siac.opra.output.obi.v6.4.c.bestbidappendage", ftypes.STRING)
omi_siac_opra_output_obi_v6_4_c.fields.best_bid_denominator_code = ProtoField.new("Best Bid Denominator Code", "siac.opra.output.obi.v6.4.c.bestbiddenominatorcode", ftypes.STRING, nil, nil, nil, "The Bed Bid Denominator Code field indicates the position of the floating decimal point within the Best Bid Price field.")
omi_siac_opra_output_obi_v6_4_c.fields.best_bid_participant_id = ProtoField.new("Best Bid Participant Id", "siac.opra.output.obi.v6.4.c.bestbidparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the participant that entered the Best Bid.")
omi_siac_opra_output_obi_v6_4_c.fields.best_bid_price = ProtoField.new("Best Bid Price", "siac.opra.output.obi.v6.4.c.bestbidprice", ftypes.INT32, nil, nil, nil, "Represents the best price at which a buyer is willing to buy an option.")
omi_siac_opra_output_obi_v6_4_c.fields.best_bid_size = ProtoField.new("Best Bid Size", "siac.opra.output.obi.v6.4.c.bestbidsize", ftypes.UINT32, nil, nil, nil, "The Best Bid Size identifies the number of contracts being bought for an option at the Best Bid price.")
omi_siac_opra_output_obi_v6_4_c.fields.best_offer_appendage = ProtoField.new("Best Offer Appendage", "siac.opra.output.obi.v6.4.c.bestofferappendage", ftypes.STRING)
omi_siac_opra_output_obi_v6_4_c.fields.best_offer_denominator_code = ProtoField.new("Best Offer Denominator Code", "siac.opra.output.obi.v6.4.c.bestofferdenominatorcode", ftypes.STRING, nil, nil, nil, "The Bed OFFER Denominator Code field indicates the position of the floating decimal point within the Best Offer Price field.")
omi_siac_opra_output_obi_v6_4_c.fields.best_offer_participant_id = ProtoField.new("Best Offer Participant Id", "siac.opra.output.obi.v6.4.c.bestofferparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the participant that entered the Best Bid.")
omi_siac_opra_output_obi_v6_4_c.fields.best_offer_price = ProtoField.new("Best Offer Price", "siac.opra.output.obi.v6.4.c.bestofferprice", ftypes.INT32, nil, nil, nil, "Represents the best price at which a seller is offering to sell an option.")
omi_siac_opra_output_obi_v6_4_c.fields.best_offer_size = ProtoField.new("Best Offer Size", "siac.opra.output.obi.v6.4.c.bestoffersize", ftypes.UINT32, nil, nil, nil, "The Best Offer Size identifies the number of contracts being bought for an option at the Best Offer price.")
omi_siac_opra_output_obi_v6_4_c.fields.bid_index_value = ProtoField.new("Bid Index Value", "siac.opra.output.obi.v6.4.c.bidindexvalue", ftypes.INT32, nil, nil, nil, "The Bid Index Value represents the value of the index’s calculation formula using the current bid values of the component securities.")
omi_siac_opra_output_obi_v6_4_c.fields.bid_price = ProtoField.new("Bid Price", "siac.opra.output.obi.v6.4.c.bidprice", ftypes.INT32, nil, nil, nil, "Represents the price at which a buyer is willing to buy an option.")
omi_siac_opra_output_obi_v6_4_c.fields.bid_price_short = ProtoField.new("Bid Price Short", "siac.opra.output.obi.v6.4.c.bidpriceshort", ftypes.DOUBLE, nil, nil, nil, "Represents the price at which a buyer is willing to buy an option.")
omi_siac_opra_output_obi_v6_4_c.fields.bid_size = ProtoField.new("Bid Size", "siac.opra.output.obi.v6.4.c.bidsize", ftypes.UINT32, nil, nil, nil, "The Bid Size identifies the number of contracts being bought for an option at the Bid Price.")
omi_siac_opra_output_obi_v6_4_c.fields.bid_size_short = ProtoField.new("Bid Size Short", "siac.opra.output.obi.v6.4.c.bidsizeshort", ftypes.UINT16, nil, nil, nil, "The Bid Size identifies the number of contracts being bought for an option at the Bid Price.")
omi_siac_opra_output_obi_v6_4_c.fields.block_checksum = ProtoField.new("Block Checksum", "siac.opra.output.obi.v6.4.c.blockchecksum", ftypes.UINT16, nil, nil, nil, "Lower 16 bits of the 32 bit sum of all bytes in the block, excluding the Block Checksum field")
omi_siac_opra_output_obi_v6_4_c.fields.block_pad_byte = ProtoField.new("Block Pad Byte", "siac.opra.output.obi.v6.4.c.blockpadbyte", ftypes.UINT8)
omi_siac_opra_output_obi_v6_4_c.fields.block_sequence_number = ProtoField.new("Block Sequence Number", "siac.opra.output.obi.v6.4.c.blocksequencenumber", ftypes.UINT32, nil, nil, nil, "Packet Sequence Number")
omi_siac_opra_output_obi_v6_4_c.fields.block_size = ProtoField.new("Block Size", "siac.opra.output.obi.v6.4.c.blocksize", ftypes.UINT16, nil, nil, nil, "Size in bytes of entire transmission block")
omi_siac_opra_output_obi_v6_4_c.fields.block_timestamp_utc = ProtoField.new("Block Timestamp", "siac.opra.output.obi.v6.4.c.blocktimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Opra packet timestamp")
omi_siac_opra_output_obi_v6_4_c.fields.block_timestamp = ProtoField.new("Block Timestamp", "siac.opra.output.obi.v6.4.c.blocktimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Opra packet timestamp")
omi_siac_opra_output_obi_v6_4_c.fields.control_category = ProtoField.new("Control Category", "siac.opra.output.obi.v6.4.c.controlcategory", ftypes.STRING, nil, nil, nil, "Control Message")
omi_siac_opra_output_obi_v6_4_c.fields.control_message_type = ProtoField.new("Control Message Type", "siac.opra.output.obi.v6.4.c.controlmessagetype", ftypes.STRING)
omi_siac_opra_output_obi_v6_4_c.fields.data_feed_indicator = ProtoField.new("Data Feed Indicator", "siac.opra.output.obi.v6.4.c.datafeedindicator", ftypes.STRING, nil, nil, nil, "Value is ‘O’ for OPRA")
omi_siac_opra_output_obi_v6_4_c.fields.equity_and_index_end_of_day_summary_category = ProtoField.new("Equity And Index End Of Day Summary Category", "siac.opra.output.obi.v6.4.c.equityandindexendofdaysummarycategory", ftypes.STRING, nil, nil, nil, "Equity And Index End Of Day Summary Message")
omi_siac_opra_output_obi_v6_4_c.fields.equity_and_index_end_of_day_summary_message_type = ProtoField.new("Equity And Index End Of Day Summary Message Type", "siac.opra.output.obi.v6.4.c.equityandindexendofdaysummarymessagetype", ftypes.STRING)
omi_siac_opra_output_obi_v6_4_c.fields.equity_and_index_last_sale_category = ProtoField.new("Equity And Index Last Sale Category", "siac.opra.output.obi.v6.4.c.equityandindexlastsalecategory", ftypes.STRING, nil, nil, nil, "Equity And Index Last Sale Message")
omi_siac_opra_output_obi_v6_4_c.fields.equity_and_index_last_sale_message_type = ProtoField.new("Equity And Index Last Sale Message Type", "siac.opra.output.obi.v6.4.c.equityandindexlastsalemessagetype", ftypes.STRING, nil, nil, nil, "Message type")
omi_siac_opra_output_obi_v6_4_c.fields.expiration_block = ProtoField.new("Expiration Block", "siac.opra.output.obi.v6.4.c.expirationblock", ftypes.STRING)
omi_siac_opra_output_obi_v6_4_c.fields.expiration_day = ProtoField.new("Expiration Day", "siac.opra.output.obi.v6.4.c.expirationday", ftypes.UINT8, nil, nil, nil, "Contains Hex 0x01 to 0x1F (decimal 1 to 31), indicating the day of the month the series expires.")
omi_siac_opra_output_obi_v6_4_c.fields.expiration_month = ProtoField.new("Expiration Month", "siac.opra.output.obi.v6.4.c.expirationmonth", ftypes.STRING, nil, nil, nil, "Indicates the expiration month and identifies the option as a Call or a Put.")
omi_siac_opra_output_obi_v6_4_c.fields.expiration_year = ProtoField.new("Expiration Year", "siac.opra.output.obi.v6.4.c.expirationyear", ftypes.UINT8, nil, nil, nil, "Contains Hex 0x00 to 0x63 (decimal 0 to 99). Represents the year, starting with year 2000.")
omi_siac_opra_output_obi_v6_4_c.fields.high_price = ProtoField.new("High Price", "siac.opra.output.obi.v6.4.c.highprice", ftypes.INT32, nil, nil, nil, "Represents the highest price paid for an option during the trading day.")
omi_siac_opra_output_obi_v6_4_c.fields.index_value = ProtoField.new("Index Value", "siac.opra.output.obi.v6.4.c.indexvalue", ftypes.INT32, nil, nil, nil, "Contains the index value using last sale values of index components.")
omi_siac_opra_output_obi_v6_4_c.fields.index_value_denominator_code = ProtoField.new("Index Value Denominator Code", "siac.opra.output.obi.v6.4.c.indexvaluedenominatorcode", ftypes.STRING, nil, nil, nil, "Contains the index value using last sale values of index components.")
omi_siac_opra_output_obi_v6_4_c.fields.last_price = ProtoField.new("Last Price", "siac.opra.output.obi.v6.4.c.lastprice", ftypes.INT32, nil, nil, nil, "Represents the last price paid for an option during the trading day.")
omi_siac_opra_output_obi_v6_4_c.fields.long_equity_and_index_quote_category = ProtoField.new("Long Equity And Index Quote Category", "siac.opra.output.obi.v6.4.c.longequityandindexquotecategory", ftypes.STRING, nil, nil, nil, "Long Equity And Index Quote Message")
omi_siac_opra_output_obi_v6_4_c.fields.long_equity_and_index_quote_message_type = ProtoField.new("Long Equity And Index Quote Message Type", "siac.opra.output.obi.v6.4.c.longequityandindexquotemessagetype", ftypes.STRING)
omi_siac_opra_output_obi_v6_4_c.fields.low_price = ProtoField.new("Low Price", "siac.opra.output.obi.v6.4.c.lowprice", ftypes.INT32, nil, nil, nil, "Represents the lowest price paid for an option during the trading day.")
omi_siac_opra_output_obi_v6_4_c.fields.message_category = ProtoField.new("Message Category", "siac.opra.output.obi.v6.4.c.messagecategory", ftypes.STRING, nil, nil, nil, "Message identifier")
omi_siac_opra_output_obi_v6_4_c.fields.message_data = ProtoField.new("Message Data", "siac.opra.output.obi.v6.4.c.messagedata", ftypes.STRING, nil, nil, nil, "Represents the Message Data field.")
omi_siac_opra_output_obi_v6_4_c.fields.message_data_length = ProtoField.new("Message Data Length", "siac.opra.output.obi.v6.4.c.messagedatalength", ftypes.UINT16, nil, nil, nil, "Represents the length of the Message Data field")
omi_siac_opra_output_obi_v6_4_c.fields.message_indicator = ProtoField.new("Message Indicator", "siac.opra.output.obi.v6.4.c.messageindicator", ftypes.STRING, nil, nil, nil, "Message identifier")
omi_siac_opra_output_obi_v6_4_c.fields.messages_in_block = ProtoField.new("Messages In Block", "siac.opra.output.obi.v6.4.c.messagesinblock", ftypes.UINT8, nil, nil, nil, "The number of messages contained in the block data of the transmission block.")
omi_siac_opra_output_obi_v6_4_c.fields.multicast_line_number = ProtoField.new("Multicast Line Number", "siac.opra.output.obi.v6.4.c.multicastlinenumber", ftypes.UINT16, nil, nil, nil, "Multicast Line Number assigned to the option series (values between 1 and 96)")
omi_siac_opra_output_obi_v6_4_c.fields.nanoseconds = ProtoField.new("Nanoseconds", "siac.opra.output.obi.v6.4.c.nanoseconds", ftypes.UINT32, nil, nil, nil, "the nanosecond portion of the time currently rounded to the nearest microsecond")
omi_siac_opra_output_obi_v6_4_c.fields.net_change = ProtoField.new("Net Change", "siac.opra.output.obi.v6.4.c.netchange", ftypes.INT32, nil, nil, nil, "Represents the change in the price of an option from the closing price of one day to the closing price on the next day on which the option is traded.")
omi_siac_opra_output_obi_v6_4_c.fields.offer_index_value = ProtoField.new("Offer Index Value", "siac.opra.output.obi.v6.4.c.offerindexvalue", ftypes.INT64, nil, nil, nil, "The Offer Index Value represents the value of the index’s calculation formula using the current Offer values of the component securities.")
omi_siac_opra_output_obi_v6_4_c.fields.offer_price = ProtoField.new("Offer Price", "siac.opra.output.obi.v6.4.c.offerprice", ftypes.INT32, nil, nil, nil, "Represents the price at which a seller is offering to sell an option.")
omi_siac_opra_output_obi_v6_4_c.fields.offer_price_short = ProtoField.new("Offer Price Short", "siac.opra.output.obi.v6.4.c.offerpriceshort", ftypes.DOUBLE, nil, nil, nil, "Represents the price at which a seller is offering to sell an option.")
omi_siac_opra_output_obi_v6_4_c.fields.offer_size = ProtoField.new("Offer Size", "siac.opra.output.obi.v6.4.c.offersize", ftypes.UINT32, nil, nil, nil, "The Offer Size identifies the number of contracts for sale for an option at the Offer Price.")
omi_siac_opra_output_obi_v6_4_c.fields.offer_size_short = ProtoField.new("Offer Size Short", "siac.opra.output.obi.v6.4.c.offersizeshort", ftypes.UINT16, nil, nil, nil, "The Offer Size identifies the number of contracts for sale for an option at the Offer Price.")
omi_siac_opra_output_obi_v6_4_c.fields.open_interest_category = ProtoField.new("Open Interest Category", "siac.opra.output.obi.v6.4.c.openinterestcategory", ftypes.STRING, nil, nil, nil, "Open Interest Message")
omi_siac_opra_output_obi_v6_4_c.fields.open_interest_message_type = ProtoField.new("Open Interest Message Type", "siac.opra.output.obi.v6.4.c.openinterestmessagetype", ftypes.STRING)
omi_siac_opra_output_obi_v6_4_c.fields.open_interest_volume = ProtoField.new("Open Interest Volume", "siac.opra.output.obi.v6.4.c.openinterestvolume", ftypes.UINT32, nil, nil, nil, "Represents the total number of outstanding option contracts that have not been exercised and have not yet reached expiration.")
omi_siac_opra_output_obi_v6_4_c.fields.open_price = ProtoField.new("Open Price", "siac.opra.output.obi.v6.4.c.openprice", ftypes.INT32, nil, nil, nil, "Represents the first price paid for an option during the trading day.")
omi_siac_opra_output_obi_v6_4_c.fields.participant_id = ProtoField.new("Participant Id", "siac.opra.output.obi.v6.4.c.participantid", ftypes.STRING, nil, nil, nil, "ASCII character that identifies the Participant or Processor that initiated the message.")
omi_siac_opra_output_obi_v6_4_c.fields.participant_reference_number = ProtoField.new("Participant Reference Number", "siac.opra.output.obi.v6.4.c.participantreferencenumber", ftypes.UINT32, nil, nil, nil, "The PRN is for optional use by the Participant")
omi_siac_opra_output_obi_v6_4_c.fields.premium_price = ProtoField.new("Premium Price", "siac.opra.output.obi.v6.4.c.premiumprice", ftypes.INT32, nil, nil, nil, "Represents the price of an option contract, determined in the competitive marketplace, which the buyer of the option pays to the option writer for the rights conveyed by the option contract.")
omi_siac_opra_output_obi_v6_4_c.fields.premium_price_denominator_code = ProtoField.new("Premium Price Denominator Code", "siac.opra.output.obi.v6.4.c.premiumpricedenominatorcode", ftypes.STRING, nil, nil, nil, "Represents the first price paid for an option during the trading day.")
omi_siac_opra_output_obi_v6_4_c.fields.reserved_1 = ProtoField.new("Reserved 1", "siac.opra.output.obi.v6.4.c.reserved1", ftypes.BYTES, nil, nil, nil, "One reserved byte")
omi_siac_opra_output_obi_v6_4_c.fields.reserved_128 = ProtoField.new("Reserved 128", "siac.opra.output.obi.v6.4.c.reserved128", ftypes.BYTES, nil, nil, nil, "One hundred twenty-eight reserved bytes")
omi_siac_opra_output_obi_v6_4_c.fields.reserved_3 = ProtoField.new("Reserved 3", "siac.opra.output.obi.v6.4.c.reserved3", ftypes.BYTES, nil, nil, nil, "Three reserved bytes")
omi_siac_opra_output_obi_v6_4_c.fields.reserved_4 = ProtoField.new("Reserved 4", "siac.opra.output.obi.v6.4.c.reserved4", ftypes.BYTES, nil, nil, nil, "Four reserved bytes")
omi_siac_opra_output_obi_v6_4_c.fields.retransmission_indicator = ProtoField.new("Retransmission Indicator", "siac.opra.output.obi.v6.4.c.retransmissionindicator", ftypes.STRING, nil, nil, nil, "Contains either a space; not a retransmitted message or V; indicating a retransmission of the block.")
omi_siac_opra_output_obi_v6_4_c.fields.seconds_utc = ProtoField.new("Seconds", "siac.opra.output.obi.v6.4.c.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Contains the number seconds from epoch 1/1/1970, 00:00:00 UTC")
omi_siac_opra_output_obi_v6_4_c.fields.seconds = ProtoField.new("Seconds", "siac.opra.output.obi.v6.4.c.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Contains the number seconds from epoch 1/1/1970, 00:00:00 UTC")
omi_siac_opra_output_obi_v6_4_c.fields.security_symbol = ProtoField.new("Security Symbol", "siac.opra.output.obi.v6.4.c.securitysymbol", ftypes.STRING, nil, nil, nil, "Identifies the unique symbol assigned to the underlying security.")
omi_siac_opra_output_obi_v6_4_c.fields.security_symbol_short = ProtoField.new("Security Symbol Short", "siac.opra.output.obi.v6.4.c.securitysymbolshort", ftypes.STRING, nil, nil, nil, "Identifies the unique symbol assigned to the underlying security.")
omi_siac_opra_output_obi_v6_4_c.fields.series_mapping_category = ProtoField.new("Series Mapping Category", "siac.opra.output.obi.v6.4.c.seriesmappingcategory", ftypes.STRING, nil, nil, nil, "Series Mapping Message Used To Report Mapping Information For Each Option Series To The Output Line It Is Assigned For The Current Opra Session")
omi_siac_opra_output_obi_v6_4_c.fields.series_mapping_message_type = ProtoField.new("Series Mapping Message Type", "siac.opra.output.obi.v6.4.c.seriesmappingmessagetype", ftypes.STRING)
omi_siac_opra_output_obi_v6_4_c.fields.session_indicator = ProtoField.new("Session Indicator", "siac.opra.output.obi.v6.4.c.sessionindicator", ftypes.UINT8, nil, nil, nil, "0x00 for regular trading session")
omi_siac_opra_output_obi_v6_4_c.fields.short_equity_and_index_quote_category = ProtoField.new("Short Equity And Index Quote Category", "siac.opra.output.obi.v6.4.c.shortequityandindexquotecategory", ftypes.STRING, nil, nil, nil, "Short Equity And Index Quote Message")
omi_siac_opra_output_obi_v6_4_c.fields.short_equity_and_index_quote_message_type = ProtoField.new("Short Equity And Index Quote Message Type", "siac.opra.output.obi.v6.4.c.shortequityandindexquotemessagetype", ftypes.STRING)
omi_siac_opra_output_obi_v6_4_c.fields.strike_price = ProtoField.new("Strike Price", "siac.opra.output.obi.v6.4.c.strikeprice", ftypes.INT32, nil, nil, nil, "Represents the stated price per share for which the underlying security may be purchased (in the case of a call) or sold (in the case of a put) by the option holder upon exercise of the option contract.")
omi_siac_opra_output_obi_v6_4_c.fields.strike_price_denominator_code = ProtoField.new("Strike Price Denominator Code", "siac.opra.output.obi.v6.4.c.strikepricedenominatorcode", ftypes.STRING, nil, nil, nil, "The Strike Price Denominator Code field indicates the position of the floating decimal point within the Strike Price field.")
omi_siac_opra_output_obi_v6_4_c.fields.strike_price_short = ProtoField.new("Strike Price Short", "siac.opra.output.obi.v6.4.c.strikepriceshort", ftypes.DOUBLE, nil, nil, nil, "Represents the stated price per share for which the underlying security may be purchased (in the case of a call) or sold (in the case of a put) by the option holder upon exercise of the option contract.")
omi_siac_opra_output_obi_v6_4_c.fields.trade_identifier = ProtoField.new("Trade Identifier", "siac.opra.output.obi.v6.4.c.tradeidentifier", ftypes.UINT32, nil, nil, nil, "FOR FUTURE USE. Filled with Hex 0x00.")
omi_siac_opra_output_obi_v6_4_c.fields.trading_session_identifier = ProtoField.new("Trading Session Identifier", "siac.opra.output.obi.v6.4.c.tradingsessionidentifier", ftypes.UINT8, nil, nil, nil, "Field is used to indicate the applicable trading session for a trade.")
omi_siac_opra_output_obi_v6_4_c.fields.transaction_id = ProtoField.new("Transaction Id", "siac.opra.output.obi.v6.4.c.transactionid", ftypes.UINT32, nil, nil, nil, "Reserved for Internal Use only")
omi_siac_opra_output_obi_v6_4_c.fields.underlying_price = ProtoField.new("Underlying Price", "siac.opra.output.obi.v6.4.c.underlyingprice", ftypes.INT64, nil, nil, nil, "Represents the price of the underlying security.")
omi_siac_opra_output_obi_v6_4_c.fields.underlying_price_denominator_code = ProtoField.new("Underlying Price Denominator Code", "siac.opra.output.obi.v6.4.c.underlyingpricedenominatorcode", ftypes.STRING, nil, nil, nil, "The Underlying Price Denominator Code field indicates the position of the floating decimal point within the Underlying Price field.")
omi_siac_opra_output_obi_v6_4_c.fields.underlying_value_category = ProtoField.new("Underlying Value Category", "siac.opra.output.obi.v6.4.c.underlyingvaluecategory", ftypes.STRING, nil, nil, nil, "Underlying Value Message Sub Dispatch Handled At The Category Message Type Low Byte Level")
omi_siac_opra_output_obi_v6_4_c.fields.underlying_value_message_type = ProtoField.new("Underlying Value Message Type", "siac.opra.output.obi.v6.4.c.underlyingvaluemessagetype", ftypes.STRING)
omi_siac_opra_output_obi_v6_4_c.fields.version = ProtoField.new("Version", "siac.opra.output.obi.v6.4.c.version", ftypes.UINT8, nil, nil, nil, "Designates the OPRA binary version")
omi_siac_opra_output_obi_v6_4_c.fields.volume = ProtoField.new("Volume", "siac.opra.output.obi.v6.4.c.volume", ftypes.UINT32, nil, nil, nil, "Represents the total number of contracts traded for an option in one trade, or the total number of contracts traded for an option for the entire trading day.")

-- Siac Opra Output Obi 6.4.c Framing
omi_siac_opra_output_obi_v6_4_c.fields.block_header = ProtoField.new("Block Header", "siac.opra.output.obi.v6.4.c.blockheader", ftypes.STRING, nil, nil, nil, "Opra packet header")
omi_siac_opra_output_obi_v6_4_c.fields.message = ProtoField.new("Message", "siac.opra.output.obi.v6.4.c.message", ftypes.STRING, nil, nil, nil, "Opra Obi Block Data containing messages")
omi_siac_opra_output_obi_v6_4_c.fields.message_header = ProtoField.new("Message Header", "siac.opra.output.obi.v6.4.c.messageheader", ftypes.STRING, nil, nil, nil, "Opra Message Header first level dispatch")
omi_siac_opra_output_obi_v6_4_c.fields.packet = ProtoField.new("Packet", "siac.opra.output.obi.v6.4.c.packet", ftypes.STRING, nil, nil, nil, "Opra Udp Packet")

-- Siac Opra Output 6.4.c Application Messages
omi_siac_opra_output_obi_v6_4_c.fields.administrative_message = ProtoField.new("Administrative Message", "siac.opra.output.obi.v6.4.c.administrativemessage", ftypes.STRING, nil, nil, nil, "Administrative Message. Dispatches on Category Message Type 'C ' (C + space).")
omi_siac_opra_output_obi_v6_4_c.fields.control_message = ProtoField.new("Control Message", "siac.opra.output.obi.v6.4.c.controlmessage", ftypes.STRING, nil, nil, nil, "Control Message. Dispatches by Category Message Type prefix 'H' (high byte).")
omi_siac_opra_output_obi_v6_4_c.fields.equity_and_index_end_of_day_summary_message = ProtoField.new("Equity And Index End Of Day Summary Message", "siac.opra.output.obi.v6.4.c.equityandindexendofdaysummarymessage", ftypes.STRING, nil, nil, nil, "Equity and Index End of Day Summary Message. Dispatches on Category Message Type 'f ' (f + space).")
omi_siac_opra_output_obi_v6_4_c.fields.equity_and_index_last_sale_message = ProtoField.new("Equity And Index Last Sale Message", "siac.opra.output.obi.v6.4.c.equityandindexlastsalemessage", ftypes.STRING)
omi_siac_opra_output_obi_v6_4_c.fields.long_equity_and_index_quote_message = ProtoField.new("Long Equity And Index Quote Message", "siac.opra.output.obi.v6.4.c.longequityandindexquotemessage", ftypes.STRING, nil, nil, nil, "Long Equity and Index Quote Message. Dispatches by Category Message Type prefix 'k' (high byte); low byte enumerated per Long Equity and Index Quote Message Type values.")
omi_siac_opra_output_obi_v6_4_c.fields.open_interest_message = ProtoField.new("Open Interest Message", "siac.opra.output.obi.v6.4.c.openinterestmessage", ftypes.STRING, nil, nil, nil, "Open Interest Message. Dispatches on Category Message Type 'd ' (d + space).")
omi_siac_opra_output_obi_v6_4_c.fields.series_mapping_message = ProtoField.new("Series Mapping Message", "siac.opra.output.obi.v6.4.c.seriesmappingmessage", ftypes.STRING, nil, nil, nil, "Series Mapping Message. Used to report mapping information for each option series to the output line it is assigned for the current OPRA session. Dispatches on Category Message Type 'R ' (R + space).")
omi_siac_opra_output_obi_v6_4_c.fields.short_equity_and_index_quote_message = ProtoField.new("Short Equity And Index Quote Message", "siac.opra.output.obi.v6.4.c.shortequityandindexquotemessage", ftypes.STRING, nil, nil, nil, "Short Equity and Index Quote Message. Dispatches by Category Message Type prefix 'q' (high byte); low byte enumerated per Short Equity and Index Quote Message Type values.")
omi_siac_opra_output_obi_v6_4_c.fields.underlying_value_bid_and_offer_message = ProtoField.new("Underlying Value Bid And Offer Message", "siac.opra.output.obi.v6.4.c.underlyingvaluebidandoffermessage", ftypes.STRING)
omi_siac_opra_output_obi_v6_4_c.fields.underlying_value_last_sale_message = ProtoField.new("Underlying Value Last Sale Message", "siac.opra.output.obi.v6.4.c.underlyingvaluelastsalemessage", ftypes.STRING)

-- Siac Opra Output Obi 6.4.c Generated Fields
omi_siac_opra_output_obi_v6_4_c.fields.message_index = ProtoField.new("Message Index", "siac.opra.output.obi.v6.4.c.messageindex", ftypes.UINT16)
omi_siac_opra_output_obi_v6_4_c.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "siac.opra.output.obi.v6.4.c.messagesequencenumber", ftypes.UINT64)
omi_siac_opra_output_obi_v6_4_c.fields.scaled_best_bid_price = ProtoField.new("Scaled Best Bid Price", "siac.opra.output.obi.v6.4.c.scaledbestbidprice", ftypes.DOUBLE)
omi_siac_opra_output_obi_v6_4_c.fields.scaled_best_offer_price = ProtoField.new("Scaled Best Offer Price", "siac.opra.output.obi.v6.4.c.scaledbestofferprice", ftypes.DOUBLE)
omi_siac_opra_output_obi_v6_4_c.fields.scaled_bid_index_value = ProtoField.new("Scaled Bid Index Value", "siac.opra.output.obi.v6.4.c.scaledbidindexvalue", ftypes.DOUBLE)
omi_siac_opra_output_obi_v6_4_c.fields.scaled_bid_price = ProtoField.new("Scaled Bid Price", "siac.opra.output.obi.v6.4.c.scaledbidprice", ftypes.DOUBLE)
omi_siac_opra_output_obi_v6_4_c.fields.scaled_high_price = ProtoField.new("Scaled High Price", "siac.opra.output.obi.v6.4.c.scaledhighprice", ftypes.DOUBLE)
omi_siac_opra_output_obi_v6_4_c.fields.scaled_index_value = ProtoField.new("Scaled Index Value", "siac.opra.output.obi.v6.4.c.scaledindexvalue", ftypes.DOUBLE)
omi_siac_opra_output_obi_v6_4_c.fields.scaled_last_price = ProtoField.new("Scaled Last Price", "siac.opra.output.obi.v6.4.c.scaledlastprice", ftypes.DOUBLE)
omi_siac_opra_output_obi_v6_4_c.fields.scaled_low_price = ProtoField.new("Scaled Low Price", "siac.opra.output.obi.v6.4.c.scaledlowprice", ftypes.DOUBLE)
omi_siac_opra_output_obi_v6_4_c.fields.scaled_net_change = ProtoField.new("Scaled Net Change", "siac.opra.output.obi.v6.4.c.scalednetchange", ftypes.DOUBLE)
omi_siac_opra_output_obi_v6_4_c.fields.scaled_offer_index_value = ProtoField.new("Scaled Offer Index Value", "siac.opra.output.obi.v6.4.c.scaledofferindexvalue", ftypes.DOUBLE)
omi_siac_opra_output_obi_v6_4_c.fields.scaled_offer_price = ProtoField.new("Scaled Offer Price", "siac.opra.output.obi.v6.4.c.scaledofferprice", ftypes.DOUBLE)
omi_siac_opra_output_obi_v6_4_c.fields.scaled_open_price = ProtoField.new("Scaled Open Price", "siac.opra.output.obi.v6.4.c.scaledopenprice", ftypes.DOUBLE)
omi_siac_opra_output_obi_v6_4_c.fields.scaled_premium_price = ProtoField.new("Scaled Premium Price", "siac.opra.output.obi.v6.4.c.scaledpremiumprice", ftypes.DOUBLE)
omi_siac_opra_output_obi_v6_4_c.fields.scaled_strike_price = ProtoField.new("Scaled Strike Price", "siac.opra.output.obi.v6.4.c.scaledstrikeprice", ftypes.DOUBLE)
omi_siac_opra_output_obi_v6_4_c.fields.scaled_underlying_price = ProtoField.new("Scaled Underlying Price", "siac.opra.output.obi.v6.4.c.scaledunderlyingprice", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_siac_opra_output_obi_v6_4_c.experts.block_checksum_incorrect = ProtoExpert.new("siac.opra.output.obi.v6.4.c.blockchecksumincorrect", "Block Checksum incorrect: not the checksum of the bytes it covers", expert.group.CHECKSUM, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Siac Opra Output Obi 6.4.c Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
siac_opra_output_obi_v6_4_c.timestamp_format = 3

-- Scaled Strike Price format (true = decimal-scaled, false = raw mantissa)
siac_opra_output_obi_v6_4_c.format_decimals = true

-- Checksums are verified only where the reader asks
siac_opra_output_obi_v6_4_c.verify_checksums = false


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Siac Opra Output Obi 6.4.c Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Siac Opra Output Obi 6.4.c Show Options
omi_siac_opra_output_obi_v6_4_c.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_siac_opra_output_obi_v6_4_c.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_siac_opra_output_obi_v6_4_c.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_siac_opra_output_obi_v6_4_c.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_siac_opra_output_obi_v6_4_c.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_siac_opra_output_obi_v6_4_c.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")
omi_siac_opra_output_obi_v6_4_c.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

omi_siac_opra_output_obi_v6_4_c.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

omi_siac_opra_output_obi_v6_4_c.prefs.verify_checksums = Pref.bool("Verify Checksums", false, "Compute each checksum the protocol carries and compare it with the one sent. Off by default: a capture taken on the sending host often holds checksums filled in after it was captured")

-- Handle changed preferences
function omi_siac_opra_output_obi_v6_4_c.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_siac_opra_output_obi_v6_4_c.prefs.show_application_messages then
    show.application_messages = omi_siac_opra_output_obi_v6_4_c.prefs.show_application_messages
  end
  if show.headers ~= omi_siac_opra_output_obi_v6_4_c.prefs.show_headers then
    show.headers = omi_siac_opra_output_obi_v6_4_c.prefs.show_headers
  end
  if show.padding ~= omi_siac_opra_output_obi_v6_4_c.prefs.show_padding then
    show.padding = omi_siac_opra_output_obi_v6_4_c.prefs.show_padding
  end
  if show.structs ~= omi_siac_opra_output_obi_v6_4_c.prefs.show_structs then
    show.structs = omi_siac_opra_output_obi_v6_4_c.prefs.show_structs
  end
  if show.indexes ~= omi_siac_opra_output_obi_v6_4_c.prefs.show_indexes then
    show.indexes = omi_siac_opra_output_obi_v6_4_c.prefs.show_indexes
  end
  if show.sequences ~= omi_siac_opra_output_obi_v6_4_c.prefs.show_sequences then
    show.sequences = omi_siac_opra_output_obi_v6_4_c.prefs.show_sequences
  end
  if siac_opra_output_obi_v6_4_c.format_decimals ~= omi_siac_opra_output_obi_v6_4_c.prefs.format_decimals then
    siac_opra_output_obi_v6_4_c.format_decimals = omi_siac_opra_output_obi_v6_4_c.prefs.format_decimals
  end
  if siac_opra_output_obi_v6_4_c.timestamp_format ~= omi_siac_opra_output_obi_v6_4_c.prefs.timestamp_format then
    siac_opra_output_obi_v6_4_c.timestamp_format = omi_siac_opra_output_obi_v6_4_c.prefs.timestamp_format
  end
  if siac_opra_output_obi_v6_4_c.verify_checksums ~= omi_siac_opra_output_obi_v6_4_c.prefs.verify_checksums then
    siac_opra_output_obi_v6_4_c.verify_checksums = omi_siac_opra_output_obi_v6_4_c.prefs.verify_checksums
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
-- Siac Opra Output Obi 6.4.c Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Administrative Message Type: Message type

siac_opra_output_obi_v6_4_c.administrative_message_type = {}

-- Size: Administrative Message Type
siac_opra_output_obi_v6_4_c.administrative_message_type.size = 1

-- Parse: Administrative Message Type
siac_opra_output_obi_v6_4_c.administrative_message_type.parse = TvbRange.string

-- Display: Administrative Message Type
siac_opra_output_obi_v6_4_c.administrative_message_type.display = function(value)
  if value == " " then
    return "Administrative Message Type: Administrative (<whitespace>)"
  end

  return "Administrative Message Type: Unknown("..value..")"
end

-- Dissect: Administrative Message Type
siac_opra_output_obi_v6_4_c.administrative_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.administrative_message_type.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.administrative_message_type.parse(range)
  local display = siac_opra_output_obi_v6_4_c.administrative_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.administrative_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bbo Indicator: Indicates the effect the new quote has on the Best Bid and/or the Best Offer.

siac_opra_output_obi_v6_4_c.bbo_indicator = {}

-- Size: Bbo Indicator
siac_opra_output_obi_v6_4_c.bbo_indicator.size = 1

-- Parse: Bbo Indicator
siac_opra_output_obi_v6_4_c.bbo_indicator.parse = TvbRange.string

-- Display: Bbo Indicator
siac_opra_output_obi_v6_4_c.bbo_indicator.display = function(value)
  if value == "A" then
    return "Bbo Indicator: No Best Bid Change Or Best Offer Change (A)"
  end
  if value == "B" then
    return "Bbo Indicator: No Best Bid Change Quote Contains Best Offer (B)"
  end
  if value == "C" then
    return "Bbo Indicator: No Best Bid Change Best Offer Appendage (C)"
  end
  if value == "D" then
    return "Bbo Indicator: No Best Bid Change No Best Offer (D)"
  end
  if value == "E" then
    return "Bbo Indicator: Quote Contains Best Bid No Best Offer Change (E)"
  end
  if value == "F" then
    return "Bbo Indicator: Quote Contains Best Bid Quote Contains Best Offer (F)"
  end
  if value == "G" then
    return "Bbo Indicator: Quote Contains Best Bid Best Offer Appendage (G)"
  end
  if value == "H" then
    return "Bbo Indicator: Quote Contains Best Bid No Best Offer (H)"
  end
  if value == "I" then
    return "Bbo Indicator: No Best Bid No Best Offer Change (I)"
  end
  if value == "J" then
    return "Bbo Indicator: No Best Bid Quote Contains Best Offer (J)"
  end
  if value == "K" then
    return "Bbo Indicator: No Best Bid Best Offer Appendage (K)"
  end
  if value == "L" then
    return "Bbo Indicator: No Best Bid No Best Offer (L)"
  end
  if value == "M" then
    return "Bbo Indicator: Best Bid Appendage No Best Offer Change (M)"
  end
  if value == "N" then
    return "Bbo Indicator: Best Bid Appendage Quote Contains Best Offer (N)"
  end
  if value == "O" then
    return "Bbo Indicator: Best Bid Appendage Best Offer Appendage (O)"
  end
  if value == "P" then
    return "Bbo Indicator: Best Bid Appendage No Best Offer (P)"
  end
  if value == " " then
    return "Bbo Indicator: Not Included In The Bbo (<whitespace>)"
  end

  return "Bbo Indicator: Unknown("..value..")"
end

-- Dissect: Bbo Indicator
siac_opra_output_obi_v6_4_c.bbo_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.bbo_indicator.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.bbo_indicator.parse(range)
  local display = siac_opra_output_obi_v6_4_c.bbo_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.bbo_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Denominator Code: The Bed Bid Denominator Code field indicates the position of the
-- floating decimal point within the Best Bid Price field.

siac_opra_output_obi_v6_4_c.best_bid_denominator_code = {}

-- Size: Best Bid Denominator Code
siac_opra_output_obi_v6_4_c.best_bid_denominator_code.size = 1

-- Parse: Best Bid Denominator Code
siac_opra_output_obi_v6_4_c.best_bid_denominator_code.parse = TvbRange.string

-- Display: Best Bid Denominator Code
siac_opra_output_obi_v6_4_c.best_bid_denominator_code.labels = {
  ["A"] = "Best Bid Denominator Code: Ten (A)",
  ["B"] = "Best Bid Denominator Code: Hundred (B)",
  ["C"] = "Best Bid Denominator Code: Thousand (C)",
  ["D"] = "Best Bid Denominator Code: Ten Thousand (D)",
  ["E"] = "Best Bid Denominator Code: Hundred Thousand (E)",
  ["F"] = "Best Bid Denominator Code: Million (F)",
  ["G"] = "Best Bid Denominator Code: Ten Million (G)",
  ["H"] = "Best Bid Denominator Code: Hundred Million (H)",
  ["I"] = "Best Bid Denominator Code: No Fraction (I)",
}

siac_opra_output_obi_v6_4_c.best_bid_denominator_code.display = function(value)
  return siac_opra_output_obi_v6_4_c.best_bid_denominator_code.labels[value] or "Best Bid Denominator Code: Unknown("..value..")"
end

-- Dissect: Best Bid Denominator Code
siac_opra_output_obi_v6_4_c.best_bid_denominator_code.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.best_bid_denominator_code.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.best_bid_denominator_code.parse(range)
  local display = siac_opra_output_obi_v6_4_c.best_bid_denominator_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.best_bid_denominator_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Participant Id: Identifies the participant that entered the Best Bid.

siac_opra_output_obi_v6_4_c.best_bid_participant_id = {}

-- Size: Best Bid Participant Id
siac_opra_output_obi_v6_4_c.best_bid_participant_id.size = 1

-- Parse: Best Bid Participant Id
siac_opra_output_obi_v6_4_c.best_bid_participant_id.parse = TvbRange.string

-- Display: Best Bid Participant Id
siac_opra_output_obi_v6_4_c.best_bid_participant_id.labels = {
  ["A"] = "Best Bid Participant Id: Nyse American (A)",
  ["B"] = "Best Bid Participant Id: Boston Options Exchange (B)",
  ["C"] = "Best Bid Participant Id: Cboe Options Exchange (C)",
  ["D"] = "Best Bid Participant Id: Miax Emerald (D)",
  ["E"] = "Best Bid Participant Id: Cboe Edgx Options (E)",
  ["G"] = "Best Bid Participant Id: Mx 2 Options (G)",
  ["H"] = "Best Bid Participant Id: Nasdaq Gemx (H)",
  ["I"] = "Best Bid Participant Id: Nasdaq Ise (I)",
  ["J"] = "Best Bid Participant Id: Nasdaq Mrx (J)",
  ["M"] = "Best Bid Participant Id: Miami International Securities Exchange (M)",
  ["N"] = "Best Bid Participant Id: Nyse Arca (N)",
  ["O"] = "Best Bid Participant Id: Options Price Reporting Authority (O)",
  ["P"] = "Best Bid Participant Id: Miax Pearl (P)",
  ["Q"] = "Best Bid Participant Id: Nasdaq Options Market (Q)",
  ["S"] = "Best Bid Participant Id: Sphr (S)",
  ["T"] = "Best Bid Participant Id: Nasdaq Bx Options (T)",
  ["U"] = "Best Bid Participant Id: Memx (U)",
  ["V"] = "Best Bid Participant Id: Iex Options Llc (V)",
  ["W"] = "Best Bid Participant Id: Cboe C 2 Options (W)",
  ["X"] = "Best Bid Participant Id: Nasdaq Phlx (X)",
  ["Z"] = "Best Bid Participant Id: Cboe Bzx Options Exchange (Z)",
}

siac_opra_output_obi_v6_4_c.best_bid_participant_id.display = function(value)
  return siac_opra_output_obi_v6_4_c.best_bid_participant_id.labels[value] or "Best Bid Participant Id: Unknown("..value..")"
end

-- Dissect: Best Bid Participant Id
siac_opra_output_obi_v6_4_c.best_bid_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.best_bid_participant_id.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.best_bid_participant_id.parse(range)
  local display = siac_opra_output_obi_v6_4_c.best_bid_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.best_bid_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Price: Represents the best price at which a buyer is willing to buy an option.

siac_opra_output_obi_v6_4_c.best_bid_price = {}

-- Size: Best Bid Price
siac_opra_output_obi_v6_4_c.best_bid_price.size = 4

-- Parse: Best Bid Price
siac_opra_output_obi_v6_4_c.best_bid_price.parse = TvbRange.int

-- Display: Best Bid Price
siac_opra_output_obi_v6_4_c.best_bid_price.display = function(value)
  return "Best Bid Price: "..value
end

-- Dissect: Best Bid Price
siac_opra_output_obi_v6_4_c.best_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.best_bid_price.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.best_bid_price.parse(range)
  local display = siac_opra_output_obi_v6_4_c.best_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.best_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Size: The Best Bid Size identifies the number of contracts being bought for an option at
-- the Best Bid price.

siac_opra_output_obi_v6_4_c.best_bid_size = {}

-- Size: Best Bid Size
siac_opra_output_obi_v6_4_c.best_bid_size.size = 4

-- Parse: Best Bid Size
siac_opra_output_obi_v6_4_c.best_bid_size.parse = TvbRange.uint

-- Display: Best Bid Size
siac_opra_output_obi_v6_4_c.best_bid_size.display = function(value)
  return "Best Bid Size: "..value
end

-- Dissect: Best Bid Size
siac_opra_output_obi_v6_4_c.best_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.best_bid_size.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.best_bid_size.parse(range)
  local display = siac_opra_output_obi_v6_4_c.best_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.best_bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Denominator Code: The Bed OFFER Denominator Code field indicates the position of the
-- floating decimal point within the Best Offer Price field.

siac_opra_output_obi_v6_4_c.best_offer_denominator_code = {}

-- Size: Best Offer Denominator Code
siac_opra_output_obi_v6_4_c.best_offer_denominator_code.size = 1

-- Parse: Best Offer Denominator Code
siac_opra_output_obi_v6_4_c.best_offer_denominator_code.parse = TvbRange.string

-- Display: Best Offer Denominator Code
siac_opra_output_obi_v6_4_c.best_offer_denominator_code.labels = {
  ["A"] = "Best Offer Denominator Code: Ten (A)",
  ["B"] = "Best Offer Denominator Code: Hundred (B)",
  ["C"] = "Best Offer Denominator Code: Thousand (C)",
  ["D"] = "Best Offer Denominator Code: Ten Thousand (D)",
  ["E"] = "Best Offer Denominator Code: Hundred Thousand (E)",
  ["F"] = "Best Offer Denominator Code: Million (F)",
  ["G"] = "Best Offer Denominator Code: Ten Million (G)",
  ["H"] = "Best Offer Denominator Code: Hundred Million (H)",
  ["I"] = "Best Offer Denominator Code: No Fraction (I)",
}

siac_opra_output_obi_v6_4_c.best_offer_denominator_code.display = function(value)
  return siac_opra_output_obi_v6_4_c.best_offer_denominator_code.labels[value] or "Best Offer Denominator Code: Unknown("..value..")"
end

-- Dissect: Best Offer Denominator Code
siac_opra_output_obi_v6_4_c.best_offer_denominator_code.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.best_offer_denominator_code.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.best_offer_denominator_code.parse(range)
  local display = siac_opra_output_obi_v6_4_c.best_offer_denominator_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.best_offer_denominator_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Participant Id: Identifies the participant that entered the Best Bid.

siac_opra_output_obi_v6_4_c.best_offer_participant_id = {}

-- Size: Best Offer Participant Id
siac_opra_output_obi_v6_4_c.best_offer_participant_id.size = 1

-- Parse: Best Offer Participant Id
siac_opra_output_obi_v6_4_c.best_offer_participant_id.parse = TvbRange.string

-- Display: Best Offer Participant Id
siac_opra_output_obi_v6_4_c.best_offer_participant_id.labels = {
  ["A"] = "Best Offer Participant Id: Nyse American (A)",
  ["B"] = "Best Offer Participant Id: Boston Options Exchange (B)",
  ["C"] = "Best Offer Participant Id: Cboe Options Exchange (C)",
  ["D"] = "Best Offer Participant Id: Miax Emerald (D)",
  ["E"] = "Best Offer Participant Id: Cboe Edgx Options (E)",
  ["G"] = "Best Offer Participant Id: Mx 2 Options (G)",
  ["H"] = "Best Offer Participant Id: Nasdaq Gemx (H)",
  ["I"] = "Best Offer Participant Id: Nasdaq Ise (I)",
  ["J"] = "Best Offer Participant Id: Nasdaq Mrx (J)",
  ["M"] = "Best Offer Participant Id: Miami International Securities Exchange (M)",
  ["N"] = "Best Offer Participant Id: Nyse Arca (N)",
  ["O"] = "Best Offer Participant Id: Options Price Reporting Authority (O)",
  ["P"] = "Best Offer Participant Id: Miax Pearl (P)",
  ["Q"] = "Best Offer Participant Id: Nasdaq Options Market (Q)",
  ["S"] = "Best Offer Participant Id: Sphr (S)",
  ["T"] = "Best Offer Participant Id: Nasdaq Bx Options (T)",
  ["U"] = "Best Offer Participant Id: Memx (U)",
  ["V"] = "Best Offer Participant Id: Iex Options Llc (V)",
  ["W"] = "Best Offer Participant Id: Cboe C 2 Options (W)",
  ["X"] = "Best Offer Participant Id: Nasdaq Phlx (X)",
  ["Z"] = "Best Offer Participant Id: Cboe Bzx Options Exchange (Z)",
}

siac_opra_output_obi_v6_4_c.best_offer_participant_id.display = function(value)
  return siac_opra_output_obi_v6_4_c.best_offer_participant_id.labels[value] or "Best Offer Participant Id: Unknown("..value..")"
end

-- Dissect: Best Offer Participant Id
siac_opra_output_obi_v6_4_c.best_offer_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.best_offer_participant_id.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.best_offer_participant_id.parse(range)
  local display = siac_opra_output_obi_v6_4_c.best_offer_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.best_offer_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Price: Represents the best price at which a seller is offering to sell an option.

siac_opra_output_obi_v6_4_c.best_offer_price = {}

-- Size: Best Offer Price
siac_opra_output_obi_v6_4_c.best_offer_price.size = 4

-- Parse: Best Offer Price
siac_opra_output_obi_v6_4_c.best_offer_price.parse = TvbRange.int

-- Display: Best Offer Price
siac_opra_output_obi_v6_4_c.best_offer_price.display = function(value)
  return "Best Offer Price: "..value
end

-- Dissect: Best Offer Price
siac_opra_output_obi_v6_4_c.best_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.best_offer_price.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.best_offer_price.parse(range)
  local display = siac_opra_output_obi_v6_4_c.best_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.best_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Size: The Best Offer Size identifies the number of contracts being bought for an
-- option at the Best Offer price.

siac_opra_output_obi_v6_4_c.best_offer_size = {}

-- Size: Best Offer Size
siac_opra_output_obi_v6_4_c.best_offer_size.size = 4

-- Parse: Best Offer Size
siac_opra_output_obi_v6_4_c.best_offer_size.parse = TvbRange.uint

-- Display: Best Offer Size
siac_opra_output_obi_v6_4_c.best_offer_size.display = function(value)
  return "Best Offer Size: "..value
end

-- Dissect: Best Offer Size
siac_opra_output_obi_v6_4_c.best_offer_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.best_offer_size.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.best_offer_size.parse(range)
  local display = siac_opra_output_obi_v6_4_c.best_offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.best_offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Index Value: The Bid Index Value represents the value of the index’s calculation formula
-- using the current bid values of the component securities.

siac_opra_output_obi_v6_4_c.bid_index_value = {}

-- Size: Bid Index Value
siac_opra_output_obi_v6_4_c.bid_index_value.size = 4

-- Parse: Bid Index Value
siac_opra_output_obi_v6_4_c.bid_index_value.parse = TvbRange.int

-- Display: Bid Index Value
siac_opra_output_obi_v6_4_c.bid_index_value.display = function(value)
  return "Bid Index Value: "..value
end

-- Dissect: Bid Index Value
siac_opra_output_obi_v6_4_c.bid_index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.bid_index_value.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.bid_index_value.parse(range)
  local display = siac_opra_output_obi_v6_4_c.bid_index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.bid_index_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price: Represents the price at which a buyer is willing to buy an option.

siac_opra_output_obi_v6_4_c.bid_price = {}

-- Size: Bid Price
siac_opra_output_obi_v6_4_c.bid_price.size = 4

-- Parse: Bid Price
siac_opra_output_obi_v6_4_c.bid_price.parse = TvbRange.int

-- Display: Bid Price
siac_opra_output_obi_v6_4_c.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Dissect: Bid Price
siac_opra_output_obi_v6_4_c.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.bid_price.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.bid_price.parse(range)
  local display = siac_opra_output_obi_v6_4_c.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Short: Represents the price at which a buyer is willing to buy an option.

siac_opra_output_obi_v6_4_c.bid_price_short = {}

-- Size: Bid Price Short
siac_opra_output_obi_v6_4_c.bid_price_short.size = 2

-- Parse: Bid Price Short
siac_opra_output_obi_v6_4_c.bid_price_short.parse = TvbRange.uint

-- Display: Bid Price Short
siac_opra_output_obi_v6_4_c.bid_price_short.display = function(value)
  return "Bid Price Short: "..value
end

-- Translate: Bid Price Short
siac_opra_output_obi_v6_4_c.bid_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Price Short
siac_opra_output_obi_v6_4_c.bid_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.bid_price_short.size
  local range = buffer(offset, length)
  local raw = siac_opra_output_obi_v6_4_c.bid_price_short.parse(range)
  local value = siac_opra_output_obi_v6_4_c.bid_price_short.translate(raw)
  local display = siac_opra_output_obi_v6_4_c.bid_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.bid_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size: The Bid Size identifies the number of contracts being bought for an option at the Bid
-- Price.

siac_opra_output_obi_v6_4_c.bid_size = {}

-- Size: Bid Size
siac_opra_output_obi_v6_4_c.bid_size.size = 4

-- Parse: Bid Size
siac_opra_output_obi_v6_4_c.bid_size.parse = TvbRange.uint

-- Display: Bid Size
siac_opra_output_obi_v6_4_c.bid_size.display = function(value)
  return "Bid Size: "..value
end

-- Dissect: Bid Size
siac_opra_output_obi_v6_4_c.bid_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.bid_size.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.bid_size.parse(range)
  local display = siac_opra_output_obi_v6_4_c.bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Short: The Bid Size identifies the number of contracts being bought for an option at the
-- Bid Price.

siac_opra_output_obi_v6_4_c.bid_size_short = {}

-- Size: Bid Size Short
siac_opra_output_obi_v6_4_c.bid_size_short.size = 2

-- Parse: Bid Size Short
siac_opra_output_obi_v6_4_c.bid_size_short.parse = TvbRange.uint

-- Display: Bid Size Short
siac_opra_output_obi_v6_4_c.bid_size_short.display = function(value)
  return "Bid Size Short: "..value
end

-- Dissect: Bid Size Short
siac_opra_output_obi_v6_4_c.bid_size_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.bid_size_short.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.bid_size_short.parse(range)
  local display = siac_opra_output_obi_v6_4_c.bid_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.bid_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Checksum: Lower 16 bits of the 32 bit sum of all bytes in the block, excluding the Block
-- Checksum field

siac_opra_output_obi_v6_4_c.block_checksum = {}

-- Size: Block Checksum
siac_opra_output_obi_v6_4_c.block_checksum.size = 2

-- Parse: Block Checksum
siac_opra_output_obi_v6_4_c.block_checksum.parse = TvbRange.uint

-- Display: Block Checksum
siac_opra_output_obi_v6_4_c.block_checksum.display = function(value)
  return "Block Checksum: "..value
end

-- Dissect: Block Checksum
siac_opra_output_obi_v6_4_c.block_checksum.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.block_checksum.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.block_checksum.parse(range)
  local display = siac_opra_output_obi_v6_4_c.block_checksum.display(value, buffer, offset, packet, parent)

  local item = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.block_checksum, range, value, display)

  -- Verified only where the reader asks: the sum of the bytes covered, its own left out
  if siac_opra_output_obi_v6_4_c.verify_checksums then
    local start = offset - 19
    local computed = checksum_sum(buffer(start, buffer:len() - start), offset - start, length, 65536)

    if computed == nil then
      tree.append_text(item, " [unverified]")
    elseif computed == value then
      tree.append_text(item, " [correct]")
    else
      tree.append_text(item, " [incorrect, should be "..computed.."]")
      item:add_proto_expert_info(omi_siac_opra_output_obi_v6_4_c.experts.block_checksum_incorrect, "Block Checksum incorrect: "..value..", should be "..computed)
    end
  else
    tree.append_text(item, " [unverified]")
  end

  return offset + length, value
end

-- ***********************************************************************
-- Block Pad Byte

siac_opra_output_obi_v6_4_c.block_pad_byte = {}

-- Size: Block Pad Byte
siac_opra_output_obi_v6_4_c.block_pad_byte.size = 1

-- Parse: Block Pad Byte
siac_opra_output_obi_v6_4_c.block_pad_byte.parse = TvbRange.uint

-- Display: Block Pad Byte
siac_opra_output_obi_v6_4_c.block_pad_byte.display = function(value)
  return "Block Pad Byte: "..value
end

-- Dissect: Block Pad Byte
siac_opra_output_obi_v6_4_c.block_pad_byte.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.block_pad_byte.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.block_pad_byte.parse(range)
  local display = siac_opra_output_obi_v6_4_c.block_pad_byte.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.block_pad_byte, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Sequence Number: Packet Sequence Number

siac_opra_output_obi_v6_4_c.block_sequence_number = {}

-- Size: Block Sequence Number
siac_opra_output_obi_v6_4_c.block_sequence_number.size = 4

-- Parse: Block Sequence Number
siac_opra_output_obi_v6_4_c.block_sequence_number.parse = TvbRange.uint

-- Display: Block Sequence Number
siac_opra_output_obi_v6_4_c.block_sequence_number.display = function(value)
  return "Block Sequence Number: "..value
end

-- Dissect: Block Sequence Number
siac_opra_output_obi_v6_4_c.block_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.block_sequence_number.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.block_sequence_number.parse(range)
  local display = siac_opra_output_obi_v6_4_c.block_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.block_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Size: Size in bytes of entire transmission block

siac_opra_output_obi_v6_4_c.block_size = {}

-- Size: Block Size
siac_opra_output_obi_v6_4_c.block_size.size = 2

-- Parse: Block Size
siac_opra_output_obi_v6_4_c.block_size.parse = TvbRange.uint

-- Display: Block Size
siac_opra_output_obi_v6_4_c.block_size.display = function(value)
  return "Block Size: "..value
end

-- Dissect: Block Size
siac_opra_output_obi_v6_4_c.block_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.block_size.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.block_size.parse(range)
  local display = siac_opra_output_obi_v6_4_c.block_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.block_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Control Message Type

siac_opra_output_obi_v6_4_c.control_message_type = {}

-- Size: Control Message Type
siac_opra_output_obi_v6_4_c.control_message_type.size = 1

-- Parse: Control Message Type
siac_opra_output_obi_v6_4_c.control_message_type.parse = TvbRange.string

-- Display: Control Message Type
siac_opra_output_obi_v6_4_c.control_message_type.labels = {
  ["C"] = "Control Message Type: Start Of Day (C)",
  ["E"] = "Control Message Type: Start Of Summary (E)",
  ["F"] = "Control Message Type: End Of Summary (F)",
  ["J"] = "Control Message Type: End Of Day (J)",
  ["K"] = "Control Message Type: Reset Block Sequence Number (K)",
  ["L"] = "Control Message Type: Start Of Open Interest (L)",
  ["M"] = "Control Message Type: End Of Open Interest (M)",
  ["N"] = "Control Message Type: Line Integrity (N)",
  ["P"] = "Control Message Type: Disaster Recovery Data Center Activation (P)",
}

siac_opra_output_obi_v6_4_c.control_message_type.display = function(value)
  return siac_opra_output_obi_v6_4_c.control_message_type.labels[value] or "Control Message Type: Unknown("..value..")"
end

-- Dissect: Control Message Type
siac_opra_output_obi_v6_4_c.control_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.control_message_type.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.control_message_type.parse(range)
  local display = siac_opra_output_obi_v6_4_c.control_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.control_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Data Feed Indicator: Value is ‘O’ for OPRA

siac_opra_output_obi_v6_4_c.data_feed_indicator = {}

-- Size: Data Feed Indicator
siac_opra_output_obi_v6_4_c.data_feed_indicator.size = 1

-- Parse: Data Feed Indicator
siac_opra_output_obi_v6_4_c.data_feed_indicator.parse = TvbRange.string

-- Display: Data Feed Indicator
siac_opra_output_obi_v6_4_c.data_feed_indicator.labels = {
  ["O"] = "Data Feed Indicator: Opra (O)",
}

siac_opra_output_obi_v6_4_c.data_feed_indicator.display = function(value)
  return siac_opra_output_obi_v6_4_c.data_feed_indicator.labels[value] or "Data Feed Indicator: Unknown("..value..")"
end

-- Dissect: Data Feed Indicator
siac_opra_output_obi_v6_4_c.data_feed_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.data_feed_indicator.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.data_feed_indicator.parse(range)
  local display = siac_opra_output_obi_v6_4_c.data_feed_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.data_feed_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Equity And Index End Of Day Summary Message Type

siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message_type = {}

-- Size: Equity And Index End Of Day Summary Message Type
siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message_type.size = 1

-- Parse: Equity And Index End Of Day Summary Message Type
siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message_type.parse = TvbRange.string

-- Display: Equity And Index End Of Day Summary Message Type
siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message_type.display = function(value)
  if value == " " then
    return "Equity And Index End Of Day Summary Message Type: Equity And Index End Of Day Summary (<whitespace>)"
  end

  return "Equity And Index End Of Day Summary Message Type: Unknown("..value..")"
end

-- Dissect: Equity And Index End Of Day Summary Message Type
siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message_type.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message_type.parse(range)
  local display = siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.equity_and_index_end_of_day_summary_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Equity And Index Last Sale Message Type: Message type

siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message_type = {}

-- Size: Equity And Index Last Sale Message Type
siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message_type.size = 1

-- Parse: Equity And Index Last Sale Message Type
siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message_type.parse = TvbRange.string

-- Display: Equity And Index Last Sale Message Type
siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message_type.labels = {
  ["A"] = "Equity And Index Last Sale Message Type: Canc (A)",
  ["B"] = "Equity And Index Last Sale Message Type: Oseq (B)",
  ["C"] = "Equity And Index Last Sale Message Type: Cncl (C)",
  ["D"] = "Equity And Index Last Sale Message Type: Late (D)",
  ["E"] = "Equity And Index Last Sale Message Type: Cnco (E)",
  ["F"] = "Equity And Index Last Sale Message Type: Open (F)",
  ["G"] = "Equity And Index Last Sale Message Type: Cnol (G)",
  ["H"] = "Equity And Index Last Sale Message Type: Opnl (H)",
  ["I"] = "Equity And Index Last Sale Message Type: Auto (I)",
  ["J"] = "Equity And Index Last Sale Message Type: Reop (J)",
  ["S"] = "Equity And Index Last Sale Message Type: Isoi (S)",
  ["a"] = "Equity And Index Last Sale Message Type: Slan (a)",
  ["b"] = "Equity And Index Last Sale Message Type: Slai (b)",
  ["c"] = "Equity And Index Last Sale Message Type: Slcn (c)",
  ["d"] = "Equity And Index Last Sale Message Type: Scli (d)",
  ["e"] = "Equity And Index Last Sale Message Type: Slft (e)",
  ["f"] = "Equity And Index Last Sale Message Type: Mlet (f)",
  ["g"] = "Equity And Index Last Sale Message Type: Mlat (g)",
  ["h"] = "Equity And Index Last Sale Message Type: Mlct (h)",
  ["i"] = "Equity And Index Last Sale Message Type: Mlft (i)",
  ["j"] = "Equity And Index Last Sale Message Type: Mesl (j)",
  ["k"] = "Equity And Index Last Sale Message Type: Tlat (k)",
  ["l"] = "Equity And Index Last Sale Message Type: Masl (l)",
  ["m"] = "Equity And Index Last Sale Message Type: Mfsl (m)",
  ["n"] = "Equity And Index Last Sale Message Type: Tlet (n)",
  ["o"] = "Equity And Index Last Sale Message Type: Tlct (o)",
  ["p"] = "Equity And Index Last Sale Message Type: Tlft (p)",
  ["q"] = "Equity And Index Last Sale Message Type: Tesl (q)",
  ["r"] = "Equity And Index Last Sale Message Type: Tasl (r)",
  ["s"] = "Equity And Index Last Sale Message Type: Tfsl (s)",
  ["t"] = "Equity And Index Last Sale Message Type: Cbmo (t)",
  ["u"] = "Equity And Index Last Sale Message Type: Mctp (u)",
  ["v"] = "Equity And Index Last Sale Message Type: Exht (v)",
}

siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message_type.display = function(value)
  return siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message_type.labels[value] or "Equity And Index Last Sale Message Type: Unknown("..value..")"
end

-- Dissect: Equity And Index Last Sale Message Type
siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message_type.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message_type.parse(range)
  local display = siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.equity_and_index_last_sale_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Day: Contains Hex 0x01 to 0x1F (decimal 1 to 31), indicating the day of the month the
-- series expires.

siac_opra_output_obi_v6_4_c.expiration_day = {}

-- Size: Expiration Day
siac_opra_output_obi_v6_4_c.expiration_day.size = 1

-- Parse: Expiration Day
siac_opra_output_obi_v6_4_c.expiration_day.parse = TvbRange.uint

-- Display: Expiration Day
siac_opra_output_obi_v6_4_c.expiration_day.display = function(value)
  return "Expiration Day: "..value
end

-- Dissect: Expiration Day
siac_opra_output_obi_v6_4_c.expiration_day.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.expiration_day.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.expiration_day.parse(range)
  local display = siac_opra_output_obi_v6_4_c.expiration_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.expiration_day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Month: Indicates the expiration month and identifies the option as a Call or a Put.

siac_opra_output_obi_v6_4_c.expiration_month = {}

-- Size: Expiration Month
siac_opra_output_obi_v6_4_c.expiration_month.size = 1

-- Parse: Expiration Month
siac_opra_output_obi_v6_4_c.expiration_month.parse = TvbRange.string

-- Display: Expiration Month
siac_opra_output_obi_v6_4_c.expiration_month.labels = {
  ["A"] = "Expiration Month: Call Options January (A)",
  ["B"] = "Expiration Month: Call Options February (B)",
  ["C"] = "Expiration Month: Call Options March (C)",
  ["D"] = "Expiration Month: Call Options April (D)",
  ["E"] = "Expiration Month: Call Options May (E)",
  ["F"] = "Expiration Month: Call Options June (F)",
  ["G"] = "Expiration Month: Call Options July (G)",
  ["H"] = "Expiration Month: Call Options August (H)",
  ["I"] = "Expiration Month: Call Options September (I)",
  ["J"] = "Expiration Month: Call Options October (J)",
  ["K"] = "Expiration Month: Call Options November (K)",
  ["L"] = "Expiration Month: Call Options December (L)",
  ["M"] = "Expiration Month: Put Options January (M)",
  ["N"] = "Expiration Month: Put Options February (N)",
  ["O"] = "Expiration Month: Put Options March (O)",
  ["P"] = "Expiration Month: Put Options April (P)",
  ["Q"] = "Expiration Month: Put Options May (Q)",
  ["R"] = "Expiration Month: Put Options June (R)",
  ["S"] = "Expiration Month: Put Options July (S)",
  ["T"] = "Expiration Month: Put Options August (T)",
  ["U"] = "Expiration Month: Put Options September (U)",
  ["V"] = "Expiration Month: Put Options October (V)",
  ["W"] = "Expiration Month: Put Options November (W)",
  ["X"] = "Expiration Month: Put Options December (X)",
}

siac_opra_output_obi_v6_4_c.expiration_month.display = function(value)
  return siac_opra_output_obi_v6_4_c.expiration_month.labels[value] or "Expiration Month: Unknown("..value..")"
end

-- Dissect: Expiration Month
siac_opra_output_obi_v6_4_c.expiration_month.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.expiration_month.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.expiration_month.parse(range)
  local display = siac_opra_output_obi_v6_4_c.expiration_month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.expiration_month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Year: Contains Hex 0x00 to 0x63 (decimal 0 to 99). Represents the year, starting with
-- year 2000.

siac_opra_output_obi_v6_4_c.expiration_year = {}

-- Size: Expiration Year
siac_opra_output_obi_v6_4_c.expiration_year.size = 1

-- Parse: Expiration Year
siac_opra_output_obi_v6_4_c.expiration_year.parse = TvbRange.uint

-- Display: Expiration Year
siac_opra_output_obi_v6_4_c.expiration_year.display = function(value)
  return "Expiration Year: "..value
end

-- Dissect: Expiration Year
siac_opra_output_obi_v6_4_c.expiration_year.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.expiration_year.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.expiration_year.parse(range)
  local display = siac_opra_output_obi_v6_4_c.expiration_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.expiration_year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Price: Represents the highest price paid for an option during the trading day.

siac_opra_output_obi_v6_4_c.high_price = {}

-- Size: High Price
siac_opra_output_obi_v6_4_c.high_price.size = 4

-- Parse: High Price
siac_opra_output_obi_v6_4_c.high_price.parse = TvbRange.int

-- Display: High Price
siac_opra_output_obi_v6_4_c.high_price.display = function(value)
  return "High Price: "..value
end

-- Dissect: High Price
siac_opra_output_obi_v6_4_c.high_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.high_price.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.high_price.parse(range)
  local display = siac_opra_output_obi_v6_4_c.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.high_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Value: Contains the index value using last sale values of index components.

siac_opra_output_obi_v6_4_c.index_value = {}

-- Size: Index Value
siac_opra_output_obi_v6_4_c.index_value.size = 4

-- Parse: Index Value
siac_opra_output_obi_v6_4_c.index_value.parse = TvbRange.int

-- Display: Index Value
siac_opra_output_obi_v6_4_c.index_value.display = function(value)
  return "Index Value: "..value
end

-- Dissect: Index Value
siac_opra_output_obi_v6_4_c.index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.index_value.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.index_value.parse(range)
  local display = siac_opra_output_obi_v6_4_c.index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.index_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Value Denominator Code: Contains the index value using last sale values of index
-- components.

siac_opra_output_obi_v6_4_c.index_value_denominator_code = {}

-- Size: Index Value Denominator Code
siac_opra_output_obi_v6_4_c.index_value_denominator_code.size = 1

-- Parse: Index Value Denominator Code
siac_opra_output_obi_v6_4_c.index_value_denominator_code.parse = TvbRange.string

-- Display: Index Value Denominator Code
siac_opra_output_obi_v6_4_c.index_value_denominator_code.labels = {
  ["A"] = "Index Value Denominator Code: Ten (A)",
  ["B"] = "Index Value Denominator Code: Hundred (B)",
  ["C"] = "Index Value Denominator Code: Thousand (C)",
  ["D"] = "Index Value Denominator Code: Ten Thousand (D)",
  ["E"] = "Index Value Denominator Code: Hundred Thousand (E)",
  ["F"] = "Index Value Denominator Code: Million (F)",
  ["G"] = "Index Value Denominator Code: Ten Million (G)",
  ["I"] = "Index Value Denominator Code: No Fraction (I)",
}

siac_opra_output_obi_v6_4_c.index_value_denominator_code.display = function(value)
  return siac_opra_output_obi_v6_4_c.index_value_denominator_code.labels[value] or "Index Value Denominator Code: Unknown("..value..")"
end

-- Dissect: Index Value Denominator Code
siac_opra_output_obi_v6_4_c.index_value_denominator_code.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.index_value_denominator_code.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.index_value_denominator_code.parse(range)
  local display = siac_opra_output_obi_v6_4_c.index_value_denominator_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.index_value_denominator_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Price: Represents the last price paid for an option during the trading day.

siac_opra_output_obi_v6_4_c.last_price = {}

-- Size: Last Price
siac_opra_output_obi_v6_4_c.last_price.size = 4

-- Parse: Last Price
siac_opra_output_obi_v6_4_c.last_price.parse = TvbRange.int

-- Display: Last Price
siac_opra_output_obi_v6_4_c.last_price.display = function(value)
  return "Last Price: "..value
end

-- Dissect: Last Price
siac_opra_output_obi_v6_4_c.last_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.last_price.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.last_price.parse(range)
  local display = siac_opra_output_obi_v6_4_c.last_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.last_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Long Equity And Index Quote Message Type

siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message_type = {}

-- Size: Long Equity And Index Quote Message Type
siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message_type.size = 1

-- Parse: Long Equity And Index Quote Message Type
siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message_type.parse = TvbRange.string

-- Display: Long Equity And Index Quote Message Type
siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message_type.display = function(value)
  if value == " " then
    return "Long Equity And Index Quote Message Type: Regular Trading (<whitespace>)"
  end
  if value == "F" then
    return "Long Equity And Index Quote Message Type: Non Firm Quote (F)"
  end
  if value == "I" then
    return "Long Equity And Index Quote Message Type: Indicative Value (I)"
  end
  if value == "R" then
    return "Long Equity And Index Quote Message Type: Rotation (R)"
  end
  if value == "T" then
    return "Long Equity And Index Quote Message Type: Trading Halted (T)"
  end
  if value == "A" then
    return "Long Equity And Index Quote Message Type: Eligible For Automatic Execution (A)"
  end
  if value == "B" then
    return "Long Equity And Index Quote Message Type: Bid Contains Customer Trading Interest (B)"
  end
  if value == "O" then
    return "Long Equity And Index Quote Message Type: Offer Contains Customer Trading Interest (O)"
  end
  if value == "C" then
    return "Long Equity And Index Quote Message Type: Both Bid And Offer Contain Customer Trading Interest (C)"
  end
  if value == "X" then
    return "Long Equity And Index Quote Message Type: Offer Side Of Quote Not Firm Bid Side Firm (X)"
  end
  if value == "Y" then
    return "Long Equity And Index Quote Message Type: Bid Side Of Quote Not Firm Offer Side Firm (Y)"
  end

  return "Long Equity And Index Quote Message Type: Unknown("..value..")"
end

-- Dissect: Long Equity And Index Quote Message Type
siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message_type.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message_type.parse(range)
  local display = siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.long_equity_and_index_quote_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Price: Represents the lowest price paid for an option during the trading day.

siac_opra_output_obi_v6_4_c.low_price = {}

-- Size: Low Price
siac_opra_output_obi_v6_4_c.low_price.size = 4

-- Parse: Low Price
siac_opra_output_obi_v6_4_c.low_price.parse = TvbRange.int

-- Display: Low Price
siac_opra_output_obi_v6_4_c.low_price.display = function(value)
  return "Low Price: "..value
end

-- Dissect: Low Price
siac_opra_output_obi_v6_4_c.low_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.low_price.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.low_price.parse(range)
  local display = siac_opra_output_obi_v6_4_c.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.low_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Category: Message identifier

siac_opra_output_obi_v6_4_c.message_category = {}

-- Size: Message Category
siac_opra_output_obi_v6_4_c.message_category.size = 1

-- Parse: Message Category
siac_opra_output_obi_v6_4_c.message_category.parse = TvbRange.string

-- Display: Message Category
siac_opra_output_obi_v6_4_c.message_category.labels = {
  ["C"] = "Message Category: Administrative (C)",
  ["H"] = "Message Category: Control (H)",
  ["a"] = "Message Category: Equity And Index Last Sale (a)",
  ["d"] = "Message Category: Open Interest (d)",
  ["f"] = "Message Category: Equity And Index End Of Day Summary (f)",
  ["k"] = "Message Category: Long Equity And Index Quote (k)",
  ["q"] = "Message Category: Short Equity And Index Quote (q)",
  ["R"] = "Message Category: Series Mapping (R)",
  ["Y"] = "Message Category: Underlying Value (Y)",
}

siac_opra_output_obi_v6_4_c.message_category.display = function(value)
  return siac_opra_output_obi_v6_4_c.message_category.labels[value] or "Message Category: Unknown("..value..")"
end

-- Dissect: Message Category
siac_opra_output_obi_v6_4_c.message_category.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.message_category.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.message_category.parse(range)
  local display = siac_opra_output_obi_v6_4_c.message_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.message_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Data: Represents the Message Data field.

siac_opra_output_obi_v6_4_c.message_data = {}

-- Display: Message Data
siac_opra_output_obi_v6_4_c.message_data.display = function(value)
  return "Message Data: "..value
end

-- Dissect runtime sized field: Message Data
siac_opra_output_obi_v6_4_c.message_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = siac_opra_output_obi_v6_4_c.message_data.display(value, packet, parent, size)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.message_data, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Message Data Length: Represents the length of the Message Data field

siac_opra_output_obi_v6_4_c.message_data_length = {}

-- Size: Message Data Length
siac_opra_output_obi_v6_4_c.message_data_length.size = 2

-- Parse: Message Data Length
siac_opra_output_obi_v6_4_c.message_data_length.parse = TvbRange.uint

-- Display: Message Data Length
siac_opra_output_obi_v6_4_c.message_data_length.display = function(value)
  return "Message Data Length: "..value
end

-- Dissect: Message Data Length
siac_opra_output_obi_v6_4_c.message_data_length.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.message_data_length.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.message_data_length.parse(range)
  local display = siac_opra_output_obi_v6_4_c.message_data_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.message_data_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Indicator: Message identifier

siac_opra_output_obi_v6_4_c.message_indicator = {}

-- Size: Message Indicator
siac_opra_output_obi_v6_4_c.message_indicator.size = 1

-- Parse: Message Indicator
siac_opra_output_obi_v6_4_c.message_indicator.parse = TvbRange.string

-- Display: Message Indicator
siac_opra_output_obi_v6_4_c.message_indicator.display = function(value)
  return "Message Indicator: "..value
end

-- Dissect: Message Indicator
siac_opra_output_obi_v6_4_c.message_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.message_indicator.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.message_indicator.parse(range)
  local display = siac_opra_output_obi_v6_4_c.message_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.message_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Messages In Block: The number of messages contained in the block data of the transmission block.

siac_opra_output_obi_v6_4_c.messages_in_block = {}

-- Size: Messages In Block
siac_opra_output_obi_v6_4_c.messages_in_block.size = 1

-- Parse: Messages In Block
siac_opra_output_obi_v6_4_c.messages_in_block.parse = TvbRange.uint

-- Display: Messages In Block
siac_opra_output_obi_v6_4_c.messages_in_block.display = function(value)
  return "Messages In Block: "..value
end

-- Dissect: Messages In Block
siac_opra_output_obi_v6_4_c.messages_in_block.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.messages_in_block.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.messages_in_block.parse(range)
  local display = siac_opra_output_obi_v6_4_c.messages_in_block.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.messages_in_block, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Multicast Line Number: Multicast Line Number assigned to the option series (values between 1 and
-- 96)

siac_opra_output_obi_v6_4_c.multicast_line_number = {}

-- Size: Multicast Line Number
siac_opra_output_obi_v6_4_c.multicast_line_number.size = 2

-- Parse: Multicast Line Number
siac_opra_output_obi_v6_4_c.multicast_line_number.parse = TvbRange.uint

-- Display: Multicast Line Number
siac_opra_output_obi_v6_4_c.multicast_line_number.display = function(value)
  return "Multicast Line Number: "..value
end

-- Dissect: Multicast Line Number
siac_opra_output_obi_v6_4_c.multicast_line_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.multicast_line_number.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.multicast_line_number.parse(range)
  local display = siac_opra_output_obi_v6_4_c.multicast_line_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.multicast_line_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: the nanosecond portion of the time currently rounded to the nearest microsecond

siac_opra_output_obi_v6_4_c.nanoseconds = {}

-- Size: Nanoseconds
siac_opra_output_obi_v6_4_c.nanoseconds.size = 4

-- Parse: Nanoseconds
siac_opra_output_obi_v6_4_c.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
siac_opra_output_obi_v6_4_c.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
siac_opra_output_obi_v6_4_c.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.nanoseconds.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.nanoseconds.parse(range)
  local display = siac_opra_output_obi_v6_4_c.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Net Change: Represents the change in the price of an option from the closing price of one day to
-- the closing price on the next day on which the option is traded.

siac_opra_output_obi_v6_4_c.net_change = {}

-- Size: Net Change
siac_opra_output_obi_v6_4_c.net_change.size = 4

-- Parse: Net Change
siac_opra_output_obi_v6_4_c.net_change.parse = TvbRange.int

-- Display: Net Change
siac_opra_output_obi_v6_4_c.net_change.display = function(value)
  return "Net Change: "..value
end

-- Dissect: Net Change
siac_opra_output_obi_v6_4_c.net_change.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.net_change.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.net_change.parse(range)
  local display = siac_opra_output_obi_v6_4_c.net_change.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.net_change, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Index Value: The Offer Index Value represents the value of the index’s calculation formula
-- using the current Offer values of the component securities.

siac_opra_output_obi_v6_4_c.offer_index_value = {}

-- Size: Offer Index Value
siac_opra_output_obi_v6_4_c.offer_index_value.size = 8

-- Parse: Offer Index Value
siac_opra_output_obi_v6_4_c.offer_index_value.parse = TvbRange.int64

-- Display: Offer Index Value
siac_opra_output_obi_v6_4_c.offer_index_value.display = function(value)
  return "Offer Index Value: "..value
end

-- Dissect: Offer Index Value
siac_opra_output_obi_v6_4_c.offer_index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.offer_index_value.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.offer_index_value.parse(range)
  local display = siac_opra_output_obi_v6_4_c.offer_index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.offer_index_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price: Represents the price at which a seller is offering to sell an option.

siac_opra_output_obi_v6_4_c.offer_price = {}

-- Size: Offer Price
siac_opra_output_obi_v6_4_c.offer_price.size = 4

-- Parse: Offer Price
siac_opra_output_obi_v6_4_c.offer_price.parse = TvbRange.int

-- Display: Offer Price
siac_opra_output_obi_v6_4_c.offer_price.display = function(value)
  return "Offer Price: "..value
end

-- Dissect: Offer Price
siac_opra_output_obi_v6_4_c.offer_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.offer_price.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.offer_price.parse(range)
  local display = siac_opra_output_obi_v6_4_c.offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price Short: Represents the price at which a seller is offering to sell an option.

siac_opra_output_obi_v6_4_c.offer_price_short = {}

-- Size: Offer Price Short
siac_opra_output_obi_v6_4_c.offer_price_short.size = 2

-- Parse: Offer Price Short
siac_opra_output_obi_v6_4_c.offer_price_short.parse = TvbRange.uint

-- Display: Offer Price Short
siac_opra_output_obi_v6_4_c.offer_price_short.display = function(value)
  return "Offer Price Short: "..value
end

-- Translate: Offer Price Short
siac_opra_output_obi_v6_4_c.offer_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Offer Price Short
siac_opra_output_obi_v6_4_c.offer_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.offer_price_short.size
  local range = buffer(offset, length)
  local raw = siac_opra_output_obi_v6_4_c.offer_price_short.parse(range)
  local value = siac_opra_output_obi_v6_4_c.offer_price_short.translate(raw)
  local display = siac_opra_output_obi_v6_4_c.offer_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.offer_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size: The Offer Size identifies the number of contracts for sale for an option at the Offer
-- Price.

siac_opra_output_obi_v6_4_c.offer_size = {}

-- Size: Offer Size
siac_opra_output_obi_v6_4_c.offer_size.size = 4

-- Parse: Offer Size
siac_opra_output_obi_v6_4_c.offer_size.parse = TvbRange.uint

-- Display: Offer Size
siac_opra_output_obi_v6_4_c.offer_size.display = function(value)
  return "Offer Size: "..value
end

-- Dissect: Offer Size
siac_opra_output_obi_v6_4_c.offer_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.offer_size.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.offer_size.parse(range)
  local display = siac_opra_output_obi_v6_4_c.offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size Short: The Offer Size identifies the number of contracts for sale for an option at the
-- Offer Price.

siac_opra_output_obi_v6_4_c.offer_size_short = {}

-- Size: Offer Size Short
siac_opra_output_obi_v6_4_c.offer_size_short.size = 2

-- Parse: Offer Size Short
siac_opra_output_obi_v6_4_c.offer_size_short.parse = TvbRange.uint

-- Display: Offer Size Short
siac_opra_output_obi_v6_4_c.offer_size_short.display = function(value)
  return "Offer Size Short: "..value
end

-- Dissect: Offer Size Short
siac_opra_output_obi_v6_4_c.offer_size_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.offer_size_short.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.offer_size_short.parse(range)
  local display = siac_opra_output_obi_v6_4_c.offer_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.offer_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Interest Message Type

siac_opra_output_obi_v6_4_c.open_interest_message_type = {}

-- Size: Open Interest Message Type
siac_opra_output_obi_v6_4_c.open_interest_message_type.size = 1

-- Parse: Open Interest Message Type
siac_opra_output_obi_v6_4_c.open_interest_message_type.parse = TvbRange.string

-- Display: Open Interest Message Type
siac_opra_output_obi_v6_4_c.open_interest_message_type.display = function(value)
  if value == " " then
    return "Open Interest Message Type: Open Interest (<whitespace>)"
  end

  return "Open Interest Message Type: Unknown("..value..")"
end

-- Dissect: Open Interest Message Type
siac_opra_output_obi_v6_4_c.open_interest_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.open_interest_message_type.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.open_interest_message_type.parse(range)
  local display = siac_opra_output_obi_v6_4_c.open_interest_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.open_interest_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Interest Volume: Represents the total number of outstanding option contracts that have not
-- been exercised and have not yet reached expiration.

siac_opra_output_obi_v6_4_c.open_interest_volume = {}

-- Size: Open Interest Volume
siac_opra_output_obi_v6_4_c.open_interest_volume.size = 4

-- Parse: Open Interest Volume
siac_opra_output_obi_v6_4_c.open_interest_volume.parse = TvbRange.uint

-- Display: Open Interest Volume
siac_opra_output_obi_v6_4_c.open_interest_volume.display = function(value)
  return "Open Interest Volume: "..value
end

-- Dissect: Open Interest Volume
siac_opra_output_obi_v6_4_c.open_interest_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.open_interest_volume.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.open_interest_volume.parse(range)
  local display = siac_opra_output_obi_v6_4_c.open_interest_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.open_interest_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Price: Represents the first price paid for an option during the trading day.

siac_opra_output_obi_v6_4_c.open_price = {}

-- Size: Open Price
siac_opra_output_obi_v6_4_c.open_price.size = 4

-- Parse: Open Price
siac_opra_output_obi_v6_4_c.open_price.parse = TvbRange.int

-- Display: Open Price
siac_opra_output_obi_v6_4_c.open_price.display = function(value)
  return "Open Price: "..value
end

-- Dissect: Open Price
siac_opra_output_obi_v6_4_c.open_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.open_price.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.open_price.parse(range)
  local display = siac_opra_output_obi_v6_4_c.open_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.open_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: ASCII character that identifies the Participant or Processor that initiated the
-- message.

siac_opra_output_obi_v6_4_c.participant_id = {}

-- Size: Participant Id
siac_opra_output_obi_v6_4_c.participant_id.size = 1

-- Parse: Participant Id
siac_opra_output_obi_v6_4_c.participant_id.parse = TvbRange.string

-- Display: Participant Id
siac_opra_output_obi_v6_4_c.participant_id.labels = {
  ["A"] = "Participant Id: Amex (A)",
  ["B"] = "Participant Id: Box (B)",
  ["C"] = "Participant Id: Cboe (C)",
  ["D"] = "Participant Id: Emerald (D)",
  ["E"] = "Participant Id: Edgx (E)",
  ["G"] = "Participant Id: Mx 2 (G)",
  ["H"] = "Participant Id: Gemx (H)",
  ["I"] = "Participant Id: Ise (I)",
  ["J"] = "Participant Id: Mrx (J)",
  ["M"] = "Participant Id: Miax (M)",
  ["N"] = "Participant Id: Nyse (N)",
  ["O"] = "Participant Id: Opra (O)",
  ["P"] = "Participant Id: Pearl (P)",
  ["Q"] = "Participant Id: Nasd (Q)",
  ["S"] = "Participant Id: Sphr (S)",
  ["T"] = "Participant Id: Bx (T)",
  ["U"] = "Participant Id: Memx (U)",
  ["V"] = "Participant Id: Iex (V)",
  ["W"] = "Participant Id: C 2 (W)",
  ["X"] = "Participant Id: Phlx (X)",
  ["Z"] = "Participant Id: Bats (Z)",
}

siac_opra_output_obi_v6_4_c.participant_id.display = function(value)
  return siac_opra_output_obi_v6_4_c.participant_id.labels[value] or "Participant Id: Unknown("..value..")"
end

-- Dissect: Participant Id
siac_opra_output_obi_v6_4_c.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.participant_id.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.participant_id.parse(range)
  local display = siac_opra_output_obi_v6_4_c.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Reference Number: The PRN is for optional use by the Participant

siac_opra_output_obi_v6_4_c.participant_reference_number = {}

-- Size: Participant Reference Number
siac_opra_output_obi_v6_4_c.participant_reference_number.size = 4

-- Parse: Participant Reference Number
siac_opra_output_obi_v6_4_c.participant_reference_number.parse = TvbRange.uint

-- Display: Participant Reference Number
siac_opra_output_obi_v6_4_c.participant_reference_number.display = function(value)
  return "Participant Reference Number: "..value
end

-- Dissect: Participant Reference Number
siac_opra_output_obi_v6_4_c.participant_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.participant_reference_number.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.participant_reference_number.parse(range)
  local display = siac_opra_output_obi_v6_4_c.participant_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.participant_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Premium Price: Represents the price of an option contract, determined in the competitive
-- marketplace, which the buyer of the option pays to the option writer for the rights conveyed by
-- the option contract.

siac_opra_output_obi_v6_4_c.premium_price = {}

-- Size: Premium Price
siac_opra_output_obi_v6_4_c.premium_price.size = 4

-- Parse: Premium Price
siac_opra_output_obi_v6_4_c.premium_price.parse = TvbRange.int

-- Display: Premium Price
siac_opra_output_obi_v6_4_c.premium_price.display = function(value)
  return "Premium Price: "..value
end

-- Dissect: Premium Price
siac_opra_output_obi_v6_4_c.premium_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.premium_price.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.premium_price.parse(range)
  local display = siac_opra_output_obi_v6_4_c.premium_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.premium_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Premium Price Denominator Code: Represents the first price paid for an option during the trading
-- day.

siac_opra_output_obi_v6_4_c.premium_price_denominator_code = {}

-- Size: Premium Price Denominator Code
siac_opra_output_obi_v6_4_c.premium_price_denominator_code.size = 1

-- Parse: Premium Price Denominator Code
siac_opra_output_obi_v6_4_c.premium_price_denominator_code.parse = TvbRange.string

-- Display: Premium Price Denominator Code
siac_opra_output_obi_v6_4_c.premium_price_denominator_code.labels = {
  ["A"] = "Premium Price Denominator Code: Ten (A)",
  ["B"] = "Premium Price Denominator Code: Hundred (B)",
  ["C"] = "Premium Price Denominator Code: Thousand (C)",
  ["D"] = "Premium Price Denominator Code: Ten Thousand (D)",
  ["E"] = "Premium Price Denominator Code: Hundred Thousand (E)",
  ["F"] = "Premium Price Denominator Code: Million (F)",
  ["G"] = "Premium Price Denominator Code: Ten Million (G)",
  ["I"] = "Premium Price Denominator Code: No Fraction (I)",
}

siac_opra_output_obi_v6_4_c.premium_price_denominator_code.display = function(value)
  return siac_opra_output_obi_v6_4_c.premium_price_denominator_code.labels[value] or "Premium Price Denominator Code: Unknown("..value..")"
end

-- Dissect: Premium Price Denominator Code
siac_opra_output_obi_v6_4_c.premium_price_denominator_code.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.premium_price_denominator_code.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.premium_price_denominator_code.parse(range)
  local display = siac_opra_output_obi_v6_4_c.premium_price_denominator_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.premium_price_denominator_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: One reserved byte

siac_opra_output_obi_v6_4_c.reserved_1 = {}

-- Size: Reserved 1
siac_opra_output_obi_v6_4_c.reserved_1.size = 1

-- Parse: Reserved 1
siac_opra_output_obi_v6_4_c.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
siac_opra_output_obi_v6_4_c.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
siac_opra_output_obi_v6_4_c.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.reserved_1.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.reserved_1.parse(range):tohex(false, " ")
  local display = siac_opra_output_obi_v6_4_c.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 128: One hundred twenty-eight reserved bytes

siac_opra_output_obi_v6_4_c.reserved_128 = {}

-- Size: Reserved 128
siac_opra_output_obi_v6_4_c.reserved_128.size = 128

-- Parse: Reserved 128
siac_opra_output_obi_v6_4_c.reserved_128.parse = TvbRange.bytes

-- Display: Reserved 128
siac_opra_output_obi_v6_4_c.reserved_128.display = function(value)
  return "Reserved 128: "..value
end

-- Dissect: Reserved 128
siac_opra_output_obi_v6_4_c.reserved_128.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.reserved_128.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.reserved_128.parse(range):tohex(false, " ")
  local display = siac_opra_output_obi_v6_4_c.reserved_128.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.reserved_128, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 3: Three reserved bytes

siac_opra_output_obi_v6_4_c.reserved_3 = {}

-- Size: Reserved 3
siac_opra_output_obi_v6_4_c.reserved_3.size = 3

-- Parse: Reserved 3
siac_opra_output_obi_v6_4_c.reserved_3.parse = TvbRange.bytes

-- Display: Reserved 3
siac_opra_output_obi_v6_4_c.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
siac_opra_output_obi_v6_4_c.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.reserved_3.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.reserved_3.parse(range):tohex(false, " ")
  local display = siac_opra_output_obi_v6_4_c.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.reserved_3, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Four reserved bytes

siac_opra_output_obi_v6_4_c.reserved_4 = {}

-- Size: Reserved 4
siac_opra_output_obi_v6_4_c.reserved_4.size = 4

-- Parse: Reserved 4
siac_opra_output_obi_v6_4_c.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
siac_opra_output_obi_v6_4_c.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
siac_opra_output_obi_v6_4_c.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.reserved_4.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.reserved_4.parse(range):tohex(false, " ")
  local display = siac_opra_output_obi_v6_4_c.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Retransmission Indicator: Contains either a space; not a retransmitted message or V; indicating a
-- retransmission of the block.

siac_opra_output_obi_v6_4_c.retransmission_indicator = {}

-- Size: Retransmission Indicator
siac_opra_output_obi_v6_4_c.retransmission_indicator.size = 1

-- Parse: Retransmission Indicator
siac_opra_output_obi_v6_4_c.retransmission_indicator.parse = TvbRange.string

-- Display: Retransmission Indicator
siac_opra_output_obi_v6_4_c.retransmission_indicator.display = function(value)
  if value == " " then
    return "Retransmission Indicator: Not Retransmitted (<whitespace>)"
  end
  if value == "V" then
    return "Retransmission Indicator: Retransmitted (V)"
  end

  return "Retransmission Indicator: Unknown("..value..")"
end

-- Dissect: Retransmission Indicator
siac_opra_output_obi_v6_4_c.retransmission_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.retransmission_indicator.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.retransmission_indicator.parse(range)
  local display = siac_opra_output_obi_v6_4_c.retransmission_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.retransmission_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Contains the number seconds from epoch 1/1/1970, 00:00:00 UTC

siac_opra_output_obi_v6_4_c.seconds = {}

-- Size: Seconds
siac_opra_output_obi_v6_4_c.seconds.size = 4

-- Parse: Seconds
siac_opra_output_obi_v6_4_c.seconds.parse = TvbRange.uint

-- Dissect: Seconds
siac_opra_output_obi_v6_4_c.seconds.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.seconds.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_siac_opra_output_obi_v6_4_c.fields.seconds
  if siac_opra_output_obi_v6_4_c.timestamp_format == 3 then field = omi_siac_opra_output_obi_v6_4_c.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Identifies the unique symbol assigned to the underlying security.

siac_opra_output_obi_v6_4_c.security_symbol = {}

-- Size: Security Symbol
siac_opra_output_obi_v6_4_c.security_symbol.size = 5

-- Display: Security Symbol
siac_opra_output_obi_v6_4_c.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
siac_opra_output_obi_v6_4_c.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_opra_output_obi_v6_4_c.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol Short: Identifies the unique symbol assigned to the underlying security.

siac_opra_output_obi_v6_4_c.security_symbol_short = {}

-- Size: Security Symbol Short
siac_opra_output_obi_v6_4_c.security_symbol_short.size = 4

-- Display: Security Symbol Short
siac_opra_output_obi_v6_4_c.security_symbol_short.display = function(value)
  return "Security Symbol Short: "..value
end

-- Dissect: Security Symbol Short
siac_opra_output_obi_v6_4_c.security_symbol_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.security_symbol_short.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_opra_output_obi_v6_4_c.security_symbol_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.security_symbol_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Series Mapping Message Type

siac_opra_output_obi_v6_4_c.series_mapping_message_type = {}

-- Size: Series Mapping Message Type
siac_opra_output_obi_v6_4_c.series_mapping_message_type.size = 1

-- Parse: Series Mapping Message Type
siac_opra_output_obi_v6_4_c.series_mapping_message_type.parse = TvbRange.string

-- Display: Series Mapping Message Type
siac_opra_output_obi_v6_4_c.series_mapping_message_type.display = function(value)
  if value == " " then
    return "Series Mapping Message Type: Series Mapping (<whitespace>)"
  end

  return "Series Mapping Message Type: Unknown("..value..")"
end

-- Dissect: Series Mapping Message Type
siac_opra_output_obi_v6_4_c.series_mapping_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.series_mapping_message_type.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.series_mapping_message_type.parse(range)
  local display = siac_opra_output_obi_v6_4_c.series_mapping_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.series_mapping_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Indicator: 0x00 for regular trading session

siac_opra_output_obi_v6_4_c.session_indicator = {}

-- Size: Session Indicator
siac_opra_output_obi_v6_4_c.session_indicator.size = 1

-- Parse: Session Indicator
siac_opra_output_obi_v6_4_c.session_indicator.parse = TvbRange.uint

-- Display: Session Indicator
siac_opra_output_obi_v6_4_c.session_indicator.display = function(value)
  if value == 0 then
    return "Session Indicator: Regular (0)"
  end
  if value == 1 then
    return "Session Indicator: Sunday Into Monday (1)"
  end
  if value == 2 then
    return "Session Indicator: Monday Into Tuesday (2)"
  end
  if value == 3 then
    return "Session Indicator: Tuesday Into Wednesday (3)"
  end
  if value == 4 then
    return "Session Indicator: Wednesday Into Thursday (4)"
  end
  if value == 5 then
    return "Session Indicator: Thursday Into Friday (5)"
  end
  if value == 0x58 then
    return "Session Indicator: Generated By Opra (0x58)"
  end

  return "Session Indicator: Unknown("..value..")"
end

-- Dissect: Session Indicator
siac_opra_output_obi_v6_4_c.session_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.session_indicator.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.session_indicator.parse(range)
  local display = siac_opra_output_obi_v6_4_c.session_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.session_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Equity And Index Quote Message Type

siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message_type = {}

-- Size: Short Equity And Index Quote Message Type
siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message_type.size = 1

-- Parse: Short Equity And Index Quote Message Type
siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message_type.parse = TvbRange.string

-- Display: Short Equity And Index Quote Message Type
siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message_type.display = function(value)
  if value == " " then
    return "Short Equity And Index Quote Message Type: Regular Trading (<whitespace>)"
  end
  if value == "F" then
    return "Short Equity And Index Quote Message Type: Non Firm Quote (F)"
  end
  if value == "I" then
    return "Short Equity And Index Quote Message Type: Indicative Value (I)"
  end
  if value == "R" then
    return "Short Equity And Index Quote Message Type: Rotation (R)"
  end
  if value == "T" then
    return "Short Equity And Index Quote Message Type: Trading Halted (T)"
  end
  if value == "A" then
    return "Short Equity And Index Quote Message Type: Eligible For Automatic Execution (A)"
  end
  if value == "B" then
    return "Short Equity And Index Quote Message Type: Bid Contains Customer Trading Interest (B)"
  end
  if value == "O" then
    return "Short Equity And Index Quote Message Type: Offer Contains Customer Trading Interest (O)"
  end
  if value == "C" then
    return "Short Equity And Index Quote Message Type: Both Bid And Offer Contain Customer Trading Interest (C)"
  end
  if value == "X" then
    return "Short Equity And Index Quote Message Type: Offer Side Of Quote Not Firm Bid Side Firm (X)"
  end
  if value == "Y" then
    return "Short Equity And Index Quote Message Type: Bid Side Of Quote Not Firm Offer Side Firm (Y)"
  end

  return "Short Equity And Index Quote Message Type: Unknown("..value..")"
end

-- Dissect: Short Equity And Index Quote Message Type
siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message_type.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message_type.parse(range)
  local display = siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.short_equity_and_index_quote_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Represents the stated price per share for which the underlying security may be
-- purchased (in the case of a call) or sold (in the case of a put) by the option holder upon
-- exercise of the option contract.

siac_opra_output_obi_v6_4_c.strike_price = {}

-- Size: Strike Price
siac_opra_output_obi_v6_4_c.strike_price.size = 4

-- Parse: Strike Price
siac_opra_output_obi_v6_4_c.strike_price.parse = TvbRange.int

-- Display: Strike Price
siac_opra_output_obi_v6_4_c.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Dissect: Strike Price
siac_opra_output_obi_v6_4_c.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.strike_price.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.strike_price.parse(range)
  local display = siac_opra_output_obi_v6_4_c.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price Denominator Code: The Strike Price Denominator Code field indicates the position of
-- the floating decimal point within the Strike Price field.

siac_opra_output_obi_v6_4_c.strike_price_denominator_code = {}

-- Size: Strike Price Denominator Code
siac_opra_output_obi_v6_4_c.strike_price_denominator_code.size = 1

-- Parse: Strike Price Denominator Code
siac_opra_output_obi_v6_4_c.strike_price_denominator_code.parse = TvbRange.string

-- Display: Strike Price Denominator Code
siac_opra_output_obi_v6_4_c.strike_price_denominator_code.labels = {
  ["A"] = "Strike Price Denominator Code: Ten (A)",
  ["B"] = "Strike Price Denominator Code: Hundred (B)",
  ["C"] = "Strike Price Denominator Code: Thousand (C)",
  ["D"] = "Strike Price Denominator Code: Ten Thousand (D)",
  ["E"] = "Strike Price Denominator Code: Hundred Thousand (E)",
  ["I"] = "Strike Price Denominator Code: No Fraction (I)",
}

siac_opra_output_obi_v6_4_c.strike_price_denominator_code.display = function(value)
  return siac_opra_output_obi_v6_4_c.strike_price_denominator_code.labels[value] or "Strike Price Denominator Code: Unknown("..value..")"
end

-- Dissect: Strike Price Denominator Code
siac_opra_output_obi_v6_4_c.strike_price_denominator_code.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.strike_price_denominator_code.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.strike_price_denominator_code.parse(range)
  local display = siac_opra_output_obi_v6_4_c.strike_price_denominator_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.strike_price_denominator_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price Short: Represents the stated price per share for which the underlying security may
-- be purchased (in the case of a call) or sold (in the case of a put) by the option holder upon
-- exercise of the option contract.

siac_opra_output_obi_v6_4_c.strike_price_short = {}

-- Size: Strike Price Short
siac_opra_output_obi_v6_4_c.strike_price_short.size = 2

-- Parse: Strike Price Short
siac_opra_output_obi_v6_4_c.strike_price_short.parse = TvbRange.uint

-- Display: Strike Price Short
siac_opra_output_obi_v6_4_c.strike_price_short.display = function(value)
  return "Strike Price Short: "..value
end

-- Translate: Strike Price Short
siac_opra_output_obi_v6_4_c.strike_price_short.translate = function(raw)
  return raw/10
end

-- Dissect: Strike Price Short
siac_opra_output_obi_v6_4_c.strike_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.strike_price_short.size
  local range = buffer(offset, length)
  local raw = siac_opra_output_obi_v6_4_c.strike_price_short.parse(range)
  local value = siac_opra_output_obi_v6_4_c.strike_price_short.translate(raw)
  local display = siac_opra_output_obi_v6_4_c.strike_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.strike_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Identifier: FOR FUTURE USE. Filled with Hex 0x00.

siac_opra_output_obi_v6_4_c.trade_identifier = {}

-- Size: Trade Identifier
siac_opra_output_obi_v6_4_c.trade_identifier.size = 4

-- Parse: Trade Identifier
siac_opra_output_obi_v6_4_c.trade_identifier.parse = TvbRange.uint

-- Display: Trade Identifier
siac_opra_output_obi_v6_4_c.trade_identifier.display = function(value)
  return "Trade Identifier: "..value
end

-- Dissect: Trade Identifier
siac_opra_output_obi_v6_4_c.trade_identifier.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.trade_identifier.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.trade_identifier.parse(range)
  local display = siac_opra_output_obi_v6_4_c.trade_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.trade_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session Identifier: Field is used to indicate the applicable trading session for a trade.

siac_opra_output_obi_v6_4_c.trading_session_identifier = {}

-- Size: Trading Session Identifier
siac_opra_output_obi_v6_4_c.trading_session_identifier.size = 1

-- Parse: Trading Session Identifier
siac_opra_output_obi_v6_4_c.trading_session_identifier.parse = TvbRange.uint

-- Display: Trading Session Identifier
siac_opra_output_obi_v6_4_c.trading_session_identifier.labels = {
  [0] = "Trading Session Identifier: Regular Trading Session (0)",
  [1] = "Trading Session Identifier: Extended Trading Session (1)",
}

siac_opra_output_obi_v6_4_c.trading_session_identifier.display = function(value)
  return siac_opra_output_obi_v6_4_c.trading_session_identifier.labels[value] or "Trading Session Identifier: Unknown("..value..")"
end

-- Dissect: Trading Session Identifier
siac_opra_output_obi_v6_4_c.trading_session_identifier.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.trading_session_identifier.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.trading_session_identifier.parse(range)
  local display = siac_opra_output_obi_v6_4_c.trading_session_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.trading_session_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Id: Reserved for Internal Use only

siac_opra_output_obi_v6_4_c.transaction_id = {}

-- Size: Transaction Id
siac_opra_output_obi_v6_4_c.transaction_id.size = 4

-- Parse: Transaction Id
siac_opra_output_obi_v6_4_c.transaction_id.parse = TvbRange.uint

-- Display: Transaction Id
siac_opra_output_obi_v6_4_c.transaction_id.display = function(value)
  return "Transaction Id: "..value
end

-- Dissect: Transaction Id
siac_opra_output_obi_v6_4_c.transaction_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.transaction_id.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.transaction_id.parse(range)
  local display = siac_opra_output_obi_v6_4_c.transaction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.transaction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Price: Represents the price of the underlying security.

siac_opra_output_obi_v6_4_c.underlying_price = {}

-- Size: Underlying Price
siac_opra_output_obi_v6_4_c.underlying_price.size = 8

-- Parse: Underlying Price
siac_opra_output_obi_v6_4_c.underlying_price.parse = TvbRange.int64

-- Display: Underlying Price
siac_opra_output_obi_v6_4_c.underlying_price.display = function(value)
  return "Underlying Price: "..value
end

-- Dissect: Underlying Price
siac_opra_output_obi_v6_4_c.underlying_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.underlying_price.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.underlying_price.parse(range)
  local display = siac_opra_output_obi_v6_4_c.underlying_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.underlying_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Price Denominator Code: The Underlying Price Denominator Code field indicates the
-- position of the floating decimal point within the Underlying Price field.

siac_opra_output_obi_v6_4_c.underlying_price_denominator_code = {}

-- Size: Underlying Price Denominator Code
siac_opra_output_obi_v6_4_c.underlying_price_denominator_code.size = 1

-- Parse: Underlying Price Denominator Code
siac_opra_output_obi_v6_4_c.underlying_price_denominator_code.parse = TvbRange.string

-- Display: Underlying Price Denominator Code
siac_opra_output_obi_v6_4_c.underlying_price_denominator_code.labels = {
  ["A"] = "Underlying Price Denominator Code: Ten (A)",
  ["B"] = "Underlying Price Denominator Code: Hundred (B)",
  ["C"] = "Underlying Price Denominator Code: Thousand (C)",
  ["D"] = "Underlying Price Denominator Code: Ten Thousand (D)",
  ["E"] = "Underlying Price Denominator Code: Hundred Thousand (E)",
  ["F"] = "Underlying Price Denominator Code: Million (F)",
  ["G"] = "Underlying Price Denominator Code: Ten Million (G)",
  ["H"] = "Underlying Price Denominator Code: Hundred Million (H)",
  ["I"] = "Underlying Price Denominator Code: No Fraction (I)",
}

siac_opra_output_obi_v6_4_c.underlying_price_denominator_code.display = function(value)
  return siac_opra_output_obi_v6_4_c.underlying_price_denominator_code.labels[value] or "Underlying Price Denominator Code: Unknown("..value..")"
end

-- Dissect: Underlying Price Denominator Code
siac_opra_output_obi_v6_4_c.underlying_price_denominator_code.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.underlying_price_denominator_code.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.underlying_price_denominator_code.parse(range)
  local display = siac_opra_output_obi_v6_4_c.underlying_price_denominator_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.underlying_price_denominator_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Value Message Type

siac_opra_output_obi_v6_4_c.underlying_value_message_type = {}

-- Size: Underlying Value Message Type
siac_opra_output_obi_v6_4_c.underlying_value_message_type.size = 1

-- Parse: Underlying Value Message Type
siac_opra_output_obi_v6_4_c.underlying_value_message_type.parse = TvbRange.string

-- Display: Underlying Value Message Type
siac_opra_output_obi_v6_4_c.underlying_value_message_type.display = function(value)
  return "Underlying Value Message Type: "..value
end

-- Dissect: Underlying Value Message Type
siac_opra_output_obi_v6_4_c.underlying_value_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.underlying_value_message_type.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.underlying_value_message_type.parse(range)
  local display = siac_opra_output_obi_v6_4_c.underlying_value_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.underlying_value_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Designates the OPRA binary version

siac_opra_output_obi_v6_4_c.version = {}

-- Size: Version
siac_opra_output_obi_v6_4_c.version.size = 1

-- Parse: Version
siac_opra_output_obi_v6_4_c.version.parse = TvbRange.uint

-- Display: Version
siac_opra_output_obi_v6_4_c.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
siac_opra_output_obi_v6_4_c.version.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.version.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.version.parse(range)
  local display = siac_opra_output_obi_v6_4_c.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume: Represents the total number of contracts traded for an option in one trade, or the total
-- number of contracts traded for an option for the entire trading day.

siac_opra_output_obi_v6_4_c.volume = {}

-- Size: Volume
siac_opra_output_obi_v6_4_c.volume.size = 4

-- Parse: Volume
siac_opra_output_obi_v6_4_c.volume.parse = TvbRange.uint

-- Display: Volume
siac_opra_output_obi_v6_4_c.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
siac_opra_output_obi_v6_4_c.volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.volume.size
  local range = buffer(offset, length)
  local value = siac_opra_output_obi_v6_4_c.volume.parse(range)
  local display = siac_opra_output_obi_v6_4_c.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Best Bid Price

siac_opra_output_obi_v6_4_c.scaled_best_bid_price = {}

-- Display: Scaled Best Bid Price
siac_opra_output_obi_v6_4_c.scaled_best_bid_price.display = function(value)
  return "Scaled Best Bid Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Best Bid Price with an unrecognised code
siac_opra_output_obi_v6_4_c.scaled_best_bid_price.display_uncoded = function(value)
  return "Scaled Best Bid Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Best Bid Price
siac_opra_output_obi_v6_4_c.scaled_best_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.best_bid_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if best_bid_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_output_obi_v6_4_c.scaled_best_bid_price.display(value)
  elseif best_bid_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_output_obi_v6_4_c.scaled_best_bid_price.display(value)
  elseif best_bid_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_output_obi_v6_4_c.scaled_best_bid_price.display(value)
  elseif best_bid_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_output_obi_v6_4_c.scaled_best_bid_price.display(value)
  elseif best_bid_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_output_obi_v6_4_c.scaled_best_bid_price.display(value)
  elseif best_bid_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_output_obi_v6_4_c.scaled_best_bid_price.display(value)
  elseif best_bid_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_output_obi_v6_4_c.scaled_best_bid_price.display(value)
  elseif best_bid_denominator_code == "H" then
    value = mantissa / (10 ^ 8)
    display = siac_opra_output_obi_v6_4_c.scaled_best_bid_price.display(value)
  elseif best_bid_denominator_code == "I" then
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_best_bid_price.display(value)
  else
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_best_bid_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.scaled_best_bid_price, range, value, display)
  local mantissa_display = siac_opra_output_obi_v6_4_c.best_bid_price.display(mantissa)

  tree.add(field_tree, omi_siac_opra_output_obi_v6_4_c.fields.best_bid_price, range, mantissa, mantissa_display)

  local best_bid_denominator_code_entry = tree.add(field_tree, "Best Bid Denominator Code: " .. tostring(best_bid_denominator_code))
  tree.set_generated(best_bid_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Best Offer Price

siac_opra_output_obi_v6_4_c.scaled_best_offer_price = {}

-- Display: Scaled Best Offer Price
siac_opra_output_obi_v6_4_c.scaled_best_offer_price.display = function(value)
  return "Scaled Best Offer Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Best Offer Price with an unrecognised code
siac_opra_output_obi_v6_4_c.scaled_best_offer_price.display_uncoded = function(value)
  return "Scaled Best Offer Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Best Offer Price
siac_opra_output_obi_v6_4_c.scaled_best_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.best_offer_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if best_offer_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_output_obi_v6_4_c.scaled_best_offer_price.display(value)
  elseif best_offer_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_output_obi_v6_4_c.scaled_best_offer_price.display(value)
  elseif best_offer_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_output_obi_v6_4_c.scaled_best_offer_price.display(value)
  elseif best_offer_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_output_obi_v6_4_c.scaled_best_offer_price.display(value)
  elseif best_offer_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_output_obi_v6_4_c.scaled_best_offer_price.display(value)
  elseif best_offer_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_output_obi_v6_4_c.scaled_best_offer_price.display(value)
  elseif best_offer_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_output_obi_v6_4_c.scaled_best_offer_price.display(value)
  elseif best_offer_denominator_code == "H" then
    value = mantissa / (10 ^ 8)
    display = siac_opra_output_obi_v6_4_c.scaled_best_offer_price.display(value)
  elseif best_offer_denominator_code == "I" then
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_best_offer_price.display(value)
  else
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_best_offer_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.scaled_best_offer_price, range, value, display)
  local mantissa_display = siac_opra_output_obi_v6_4_c.best_offer_price.display(mantissa)

  tree.add(field_tree, omi_siac_opra_output_obi_v6_4_c.fields.best_offer_price, range, mantissa, mantissa_display)

  local best_offer_denominator_code_entry = tree.add(field_tree, "Best Offer Denominator Code: " .. tostring(best_offer_denominator_code))
  tree.set_generated(best_offer_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Bid Index Value

siac_opra_output_obi_v6_4_c.scaled_bid_index_value = {}

-- Display: Scaled Bid Index Value
siac_opra_output_obi_v6_4_c.scaled_bid_index_value.display = function(value)
  return "Scaled Bid Index Value: " .. string.format("%.15g", value)
end

-- Display: Scaled Bid Index Value with an unrecognised code
siac_opra_output_obi_v6_4_c.scaled_bid_index_value.display_uncoded = function(value)
  return "Scaled Bid Index Value: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Bid Index Value
siac_opra_output_obi_v6_4_c.scaled_bid_index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.bid_index_value.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if index_value_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_output_obi_v6_4_c.scaled_bid_index_value.display(value)
  elseif index_value_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_output_obi_v6_4_c.scaled_bid_index_value.display(value)
  elseif index_value_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_output_obi_v6_4_c.scaled_bid_index_value.display(value)
  elseif index_value_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_output_obi_v6_4_c.scaled_bid_index_value.display(value)
  elseif index_value_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_output_obi_v6_4_c.scaled_bid_index_value.display(value)
  elseif index_value_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_output_obi_v6_4_c.scaled_bid_index_value.display(value)
  elseif index_value_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_output_obi_v6_4_c.scaled_bid_index_value.display(value)
  elseif index_value_denominator_code == "I" then
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_bid_index_value.display(value)
  else
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_bid_index_value.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.scaled_bid_index_value, range, value, display)
  local mantissa_display = siac_opra_output_obi_v6_4_c.bid_index_value.display(mantissa)

  tree.add(field_tree, omi_siac_opra_output_obi_v6_4_c.fields.bid_index_value, range, mantissa, mantissa_display)

  local index_value_denominator_code_entry = tree.add(field_tree, "Index Value Denominator Code: " .. tostring(index_value_denominator_code))
  tree.set_generated(index_value_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Bid Price

siac_opra_output_obi_v6_4_c.scaled_bid_price = {}

-- Display: Scaled Bid Price
siac_opra_output_obi_v6_4_c.scaled_bid_price.display = function(value)
  return "Scaled Bid Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Bid Price with an unrecognised code
siac_opra_output_obi_v6_4_c.scaled_bid_price.display_uncoded = function(value)
  return "Scaled Bid Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Bid Price
siac_opra_output_obi_v6_4_c.scaled_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.bid_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if premium_price_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_output_obi_v6_4_c.scaled_bid_price.display(value)
  elseif premium_price_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_output_obi_v6_4_c.scaled_bid_price.display(value)
  elseif premium_price_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_output_obi_v6_4_c.scaled_bid_price.display(value)
  elseif premium_price_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_output_obi_v6_4_c.scaled_bid_price.display(value)
  elseif premium_price_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_output_obi_v6_4_c.scaled_bid_price.display(value)
  elseif premium_price_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_output_obi_v6_4_c.scaled_bid_price.display(value)
  elseif premium_price_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_output_obi_v6_4_c.scaled_bid_price.display(value)
  elseif premium_price_denominator_code == "I" then
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_bid_price.display(value)
  else
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_bid_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.scaled_bid_price, range, value, display)
  local mantissa_display = siac_opra_output_obi_v6_4_c.bid_price.display(mantissa)

  tree.add(field_tree, omi_siac_opra_output_obi_v6_4_c.fields.bid_price, range, mantissa, mantissa_display)

  local premium_price_denominator_code_entry = tree.add(field_tree, "Premium Price Denominator Code: " .. tostring(premium_price_denominator_code))
  tree.set_generated(premium_price_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled High Price

siac_opra_output_obi_v6_4_c.scaled_high_price = {}

-- Display: Scaled High Price
siac_opra_output_obi_v6_4_c.scaled_high_price.display = function(value)
  return "Scaled High Price: " .. string.format("%.15g", value)
end

-- Display: Scaled High Price with an unrecognised code
siac_opra_output_obi_v6_4_c.scaled_high_price.display_uncoded = function(value)
  return "Scaled High Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled High Price
siac_opra_output_obi_v6_4_c.scaled_high_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.high_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if premium_price_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_output_obi_v6_4_c.scaled_high_price.display(value)
  elseif premium_price_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_output_obi_v6_4_c.scaled_high_price.display(value)
  elseif premium_price_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_output_obi_v6_4_c.scaled_high_price.display(value)
  elseif premium_price_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_output_obi_v6_4_c.scaled_high_price.display(value)
  elseif premium_price_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_output_obi_v6_4_c.scaled_high_price.display(value)
  elseif premium_price_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_output_obi_v6_4_c.scaled_high_price.display(value)
  elseif premium_price_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_output_obi_v6_4_c.scaled_high_price.display(value)
  elseif premium_price_denominator_code == "I" then
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_high_price.display(value)
  else
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_high_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.scaled_high_price, range, value, display)
  local mantissa_display = siac_opra_output_obi_v6_4_c.high_price.display(mantissa)

  tree.add(field_tree, omi_siac_opra_output_obi_v6_4_c.fields.high_price, range, mantissa, mantissa_display)

  local premium_price_denominator_code_entry = tree.add(field_tree, "Premium Price Denominator Code: " .. tostring(premium_price_denominator_code))
  tree.set_generated(premium_price_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Index Value

siac_opra_output_obi_v6_4_c.scaled_index_value = {}

-- Display: Scaled Index Value
siac_opra_output_obi_v6_4_c.scaled_index_value.display = function(value)
  return "Scaled Index Value: " .. string.format("%.15g", value)
end

-- Display: Scaled Index Value with an unrecognised code
siac_opra_output_obi_v6_4_c.scaled_index_value.display_uncoded = function(value)
  return "Scaled Index Value: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Index Value
siac_opra_output_obi_v6_4_c.scaled_index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.index_value.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if index_value_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_output_obi_v6_4_c.scaled_index_value.display(value)
  elseif index_value_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_output_obi_v6_4_c.scaled_index_value.display(value)
  elseif index_value_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_output_obi_v6_4_c.scaled_index_value.display(value)
  elseif index_value_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_output_obi_v6_4_c.scaled_index_value.display(value)
  elseif index_value_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_output_obi_v6_4_c.scaled_index_value.display(value)
  elseif index_value_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_output_obi_v6_4_c.scaled_index_value.display(value)
  elseif index_value_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_output_obi_v6_4_c.scaled_index_value.display(value)
  elseif index_value_denominator_code == "I" then
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_index_value.display(value)
  else
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_index_value.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.scaled_index_value, range, value, display)
  local mantissa_display = siac_opra_output_obi_v6_4_c.index_value.display(mantissa)

  tree.add(field_tree, omi_siac_opra_output_obi_v6_4_c.fields.index_value, range, mantissa, mantissa_display)

  local index_value_denominator_code_entry = tree.add(field_tree, "Index Value Denominator Code: " .. tostring(index_value_denominator_code))
  tree.set_generated(index_value_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Last Price

siac_opra_output_obi_v6_4_c.scaled_last_price = {}

-- Display: Scaled Last Price
siac_opra_output_obi_v6_4_c.scaled_last_price.display = function(value)
  return "Scaled Last Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Last Price with an unrecognised code
siac_opra_output_obi_v6_4_c.scaled_last_price.display_uncoded = function(value)
  return "Scaled Last Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Last Price
siac_opra_output_obi_v6_4_c.scaled_last_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.last_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if premium_price_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_output_obi_v6_4_c.scaled_last_price.display(value)
  elseif premium_price_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_output_obi_v6_4_c.scaled_last_price.display(value)
  elseif premium_price_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_output_obi_v6_4_c.scaled_last_price.display(value)
  elseif premium_price_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_output_obi_v6_4_c.scaled_last_price.display(value)
  elseif premium_price_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_output_obi_v6_4_c.scaled_last_price.display(value)
  elseif premium_price_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_output_obi_v6_4_c.scaled_last_price.display(value)
  elseif premium_price_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_output_obi_v6_4_c.scaled_last_price.display(value)
  elseif premium_price_denominator_code == "I" then
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_last_price.display(value)
  else
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_last_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.scaled_last_price, range, value, display)
  local mantissa_display = siac_opra_output_obi_v6_4_c.last_price.display(mantissa)

  tree.add(field_tree, omi_siac_opra_output_obi_v6_4_c.fields.last_price, range, mantissa, mantissa_display)

  local premium_price_denominator_code_entry = tree.add(field_tree, "Premium Price Denominator Code: " .. tostring(premium_price_denominator_code))
  tree.set_generated(premium_price_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Low Price

siac_opra_output_obi_v6_4_c.scaled_low_price = {}

-- Display: Scaled Low Price
siac_opra_output_obi_v6_4_c.scaled_low_price.display = function(value)
  return "Scaled Low Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Low Price with an unrecognised code
siac_opra_output_obi_v6_4_c.scaled_low_price.display_uncoded = function(value)
  return "Scaled Low Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Low Price
siac_opra_output_obi_v6_4_c.scaled_low_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.low_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if premium_price_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_output_obi_v6_4_c.scaled_low_price.display(value)
  elseif premium_price_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_output_obi_v6_4_c.scaled_low_price.display(value)
  elseif premium_price_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_output_obi_v6_4_c.scaled_low_price.display(value)
  elseif premium_price_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_output_obi_v6_4_c.scaled_low_price.display(value)
  elseif premium_price_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_output_obi_v6_4_c.scaled_low_price.display(value)
  elseif premium_price_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_output_obi_v6_4_c.scaled_low_price.display(value)
  elseif premium_price_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_output_obi_v6_4_c.scaled_low_price.display(value)
  elseif premium_price_denominator_code == "I" then
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_low_price.display(value)
  else
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_low_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.scaled_low_price, range, value, display)
  local mantissa_display = siac_opra_output_obi_v6_4_c.low_price.display(mantissa)

  tree.add(field_tree, omi_siac_opra_output_obi_v6_4_c.fields.low_price, range, mantissa, mantissa_display)

  local premium_price_denominator_code_entry = tree.add(field_tree, "Premium Price Denominator Code: " .. tostring(premium_price_denominator_code))
  tree.set_generated(premium_price_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Net Change

siac_opra_output_obi_v6_4_c.scaled_net_change = {}

-- Display: Scaled Net Change
siac_opra_output_obi_v6_4_c.scaled_net_change.display = function(value)
  return "Scaled Net Change: " .. string.format("%.15g", value)
end

-- Display: Scaled Net Change with an unrecognised code
siac_opra_output_obi_v6_4_c.scaled_net_change.display_uncoded = function(value)
  return "Scaled Net Change: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Net Change
siac_opra_output_obi_v6_4_c.scaled_net_change.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.net_change.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if premium_price_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_output_obi_v6_4_c.scaled_net_change.display(value)
  elseif premium_price_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_output_obi_v6_4_c.scaled_net_change.display(value)
  elseif premium_price_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_output_obi_v6_4_c.scaled_net_change.display(value)
  elseif premium_price_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_output_obi_v6_4_c.scaled_net_change.display(value)
  elseif premium_price_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_output_obi_v6_4_c.scaled_net_change.display(value)
  elseif premium_price_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_output_obi_v6_4_c.scaled_net_change.display(value)
  elseif premium_price_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_output_obi_v6_4_c.scaled_net_change.display(value)
  elseif premium_price_denominator_code == "I" then
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_net_change.display(value)
  else
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_net_change.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.scaled_net_change, range, value, display)
  local mantissa_display = siac_opra_output_obi_v6_4_c.net_change.display(mantissa)

  tree.add(field_tree, omi_siac_opra_output_obi_v6_4_c.fields.net_change, range, mantissa, mantissa_display)

  local premium_price_denominator_code_entry = tree.add(field_tree, "Premium Price Denominator Code: " .. tostring(premium_price_denominator_code))
  tree.set_generated(premium_price_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Offer Index Value

siac_opra_output_obi_v6_4_c.scaled_offer_index_value = {}

-- Display: Scaled Offer Index Value
siac_opra_output_obi_v6_4_c.scaled_offer_index_value.display = function(value)
  return "Scaled Offer Index Value: " .. string.format("%.15g", value)
end

-- Display: Scaled Offer Index Value with an unrecognised code
siac_opra_output_obi_v6_4_c.scaled_offer_index_value.display_uncoded = function(value)
  return "Scaled Offer Index Value: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Offer Index Value
siac_opra_output_obi_v6_4_c.scaled_offer_index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.offer_index_value.size
  local range = buffer(offset, length)
  local mantissa = range:int64()

  local value
  local display
  if index_value_denominator_code == "A" then
    value = mantissa:tonumber() / (10 ^ 1)
    display = siac_opra_output_obi_v6_4_c.scaled_offer_index_value.display(value)
  elseif index_value_denominator_code == "B" then
    value = mantissa:tonumber() / (10 ^ 2)
    display = siac_opra_output_obi_v6_4_c.scaled_offer_index_value.display(value)
  elseif index_value_denominator_code == "C" then
    value = mantissa:tonumber() / (10 ^ 3)
    display = siac_opra_output_obi_v6_4_c.scaled_offer_index_value.display(value)
  elseif index_value_denominator_code == "D" then
    value = mantissa:tonumber() / (10 ^ 4)
    display = siac_opra_output_obi_v6_4_c.scaled_offer_index_value.display(value)
  elseif index_value_denominator_code == "E" then
    value = mantissa:tonumber() / (10 ^ 5)
    display = siac_opra_output_obi_v6_4_c.scaled_offer_index_value.display(value)
  elseif index_value_denominator_code == "F" then
    value = mantissa:tonumber() / (10 ^ 6)
    display = siac_opra_output_obi_v6_4_c.scaled_offer_index_value.display(value)
  elseif index_value_denominator_code == "G" then
    value = mantissa:tonumber() / (10 ^ 7)
    display = siac_opra_output_obi_v6_4_c.scaled_offer_index_value.display(value)
  elseif index_value_denominator_code == "I" then
    value = mantissa:tonumber()
    display = siac_opra_output_obi_v6_4_c.scaled_offer_index_value.display(value)
  else
    value = mantissa:tonumber()
    display = siac_opra_output_obi_v6_4_c.scaled_offer_index_value.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.scaled_offer_index_value, range, value, display)
  local mantissa_display = siac_opra_output_obi_v6_4_c.offer_index_value.display(mantissa)

  tree.add(field_tree, omi_siac_opra_output_obi_v6_4_c.fields.offer_index_value, range, mantissa, mantissa_display)

  local index_value_denominator_code_entry = tree.add(field_tree, "Index Value Denominator Code: " .. tostring(index_value_denominator_code))
  tree.set_generated(index_value_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Offer Price

siac_opra_output_obi_v6_4_c.scaled_offer_price = {}

-- Display: Scaled Offer Price
siac_opra_output_obi_v6_4_c.scaled_offer_price.display = function(value)
  return "Scaled Offer Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Offer Price with an unrecognised code
siac_opra_output_obi_v6_4_c.scaled_offer_price.display_uncoded = function(value)
  return "Scaled Offer Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Offer Price
siac_opra_output_obi_v6_4_c.scaled_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.offer_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if premium_price_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_output_obi_v6_4_c.scaled_offer_price.display(value)
  elseif premium_price_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_output_obi_v6_4_c.scaled_offer_price.display(value)
  elseif premium_price_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_output_obi_v6_4_c.scaled_offer_price.display(value)
  elseif premium_price_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_output_obi_v6_4_c.scaled_offer_price.display(value)
  elseif premium_price_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_output_obi_v6_4_c.scaled_offer_price.display(value)
  elseif premium_price_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_output_obi_v6_4_c.scaled_offer_price.display(value)
  elseif premium_price_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_output_obi_v6_4_c.scaled_offer_price.display(value)
  elseif premium_price_denominator_code == "I" then
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_offer_price.display(value)
  else
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_offer_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.scaled_offer_price, range, value, display)
  local mantissa_display = siac_opra_output_obi_v6_4_c.offer_price.display(mantissa)

  tree.add(field_tree, omi_siac_opra_output_obi_v6_4_c.fields.offer_price, range, mantissa, mantissa_display)

  local premium_price_denominator_code_entry = tree.add(field_tree, "Premium Price Denominator Code: " .. tostring(premium_price_denominator_code))
  tree.set_generated(premium_price_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Open Price

siac_opra_output_obi_v6_4_c.scaled_open_price = {}

-- Display: Scaled Open Price
siac_opra_output_obi_v6_4_c.scaled_open_price.display = function(value)
  return "Scaled Open Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Open Price with an unrecognised code
siac_opra_output_obi_v6_4_c.scaled_open_price.display_uncoded = function(value)
  return "Scaled Open Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Open Price
siac_opra_output_obi_v6_4_c.scaled_open_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.open_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if premium_price_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_output_obi_v6_4_c.scaled_open_price.display(value)
  elseif premium_price_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_output_obi_v6_4_c.scaled_open_price.display(value)
  elseif premium_price_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_output_obi_v6_4_c.scaled_open_price.display(value)
  elseif premium_price_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_output_obi_v6_4_c.scaled_open_price.display(value)
  elseif premium_price_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_output_obi_v6_4_c.scaled_open_price.display(value)
  elseif premium_price_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_output_obi_v6_4_c.scaled_open_price.display(value)
  elseif premium_price_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_output_obi_v6_4_c.scaled_open_price.display(value)
  elseif premium_price_denominator_code == "I" then
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_open_price.display(value)
  else
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_open_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.scaled_open_price, range, value, display)
  local mantissa_display = siac_opra_output_obi_v6_4_c.open_price.display(mantissa)

  tree.add(field_tree, omi_siac_opra_output_obi_v6_4_c.fields.open_price, range, mantissa, mantissa_display)

  local premium_price_denominator_code_entry = tree.add(field_tree, "Premium Price Denominator Code: " .. tostring(premium_price_denominator_code))
  tree.set_generated(premium_price_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Premium Price

siac_opra_output_obi_v6_4_c.scaled_premium_price = {}

-- Display: Scaled Premium Price
siac_opra_output_obi_v6_4_c.scaled_premium_price.display = function(value)
  return "Scaled Premium Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Premium Price with an unrecognised code
siac_opra_output_obi_v6_4_c.scaled_premium_price.display_uncoded = function(value)
  return "Scaled Premium Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Premium Price
siac_opra_output_obi_v6_4_c.scaled_premium_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.premium_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if premium_price_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_output_obi_v6_4_c.scaled_premium_price.display(value)
  elseif premium_price_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_output_obi_v6_4_c.scaled_premium_price.display(value)
  elseif premium_price_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_output_obi_v6_4_c.scaled_premium_price.display(value)
  elseif premium_price_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_output_obi_v6_4_c.scaled_premium_price.display(value)
  elseif premium_price_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_output_obi_v6_4_c.scaled_premium_price.display(value)
  elseif premium_price_denominator_code == "F" then
    value = mantissa / (10 ^ 6)
    display = siac_opra_output_obi_v6_4_c.scaled_premium_price.display(value)
  elseif premium_price_denominator_code == "G" then
    value = mantissa / (10 ^ 7)
    display = siac_opra_output_obi_v6_4_c.scaled_premium_price.display(value)
  elseif premium_price_denominator_code == "I" then
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_premium_price.display(value)
  else
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_premium_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.scaled_premium_price, range, value, display)
  local mantissa_display = siac_opra_output_obi_v6_4_c.premium_price.display(mantissa)

  tree.add(field_tree, omi_siac_opra_output_obi_v6_4_c.fields.premium_price, range, mantissa, mantissa_display)

  local premium_price_denominator_code_entry = tree.add(field_tree, "Premium Price Denominator Code: " .. tostring(premium_price_denominator_code))
  tree.set_generated(premium_price_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Strike Price

siac_opra_output_obi_v6_4_c.scaled_strike_price = {}

-- Display: Scaled Strike Price
siac_opra_output_obi_v6_4_c.scaled_strike_price.display = function(value)
  return "Scaled Strike Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Strike Price with an unrecognised code
siac_opra_output_obi_v6_4_c.scaled_strike_price.display_uncoded = function(value)
  return "Scaled Strike Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Strike Price
siac_opra_output_obi_v6_4_c.scaled_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.strike_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  local value
  local display
  if strike_price_denominator_code == "A" then
    value = mantissa / (10 ^ 1)
    display = siac_opra_output_obi_v6_4_c.scaled_strike_price.display(value)
  elseif strike_price_denominator_code == "B" then
    value = mantissa / (10 ^ 2)
    display = siac_opra_output_obi_v6_4_c.scaled_strike_price.display(value)
  elseif strike_price_denominator_code == "C" then
    value = mantissa / (10 ^ 3)
    display = siac_opra_output_obi_v6_4_c.scaled_strike_price.display(value)
  elseif strike_price_denominator_code == "D" then
    value = mantissa / (10 ^ 4)
    display = siac_opra_output_obi_v6_4_c.scaled_strike_price.display(value)
  elseif strike_price_denominator_code == "E" then
    value = mantissa / (10 ^ 5)
    display = siac_opra_output_obi_v6_4_c.scaled_strike_price.display(value)
  elseif strike_price_denominator_code == "I" then
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_strike_price.display(value)
  else
    value = mantissa
    display = siac_opra_output_obi_v6_4_c.scaled_strike_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.scaled_strike_price, range, value, display)
  local mantissa_display = siac_opra_output_obi_v6_4_c.strike_price.display(mantissa)

  tree.add(field_tree, omi_siac_opra_output_obi_v6_4_c.fields.strike_price, range, mantissa, mantissa_display)

  local strike_price_denominator_code_entry = tree.add(field_tree, "Strike Price Denominator Code: " .. tostring(strike_price_denominator_code))
  tree.set_generated(strike_price_denominator_code_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Underlying Price

siac_opra_output_obi_v6_4_c.scaled_underlying_price = {}

-- Display: Scaled Underlying Price
siac_opra_output_obi_v6_4_c.scaled_underlying_price.display = function(value)
  return "Scaled Underlying Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Underlying Price with an unrecognised code
siac_opra_output_obi_v6_4_c.scaled_underlying_price.display_uncoded = function(value)
  return "Scaled Underlying Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Underlying Price
siac_opra_output_obi_v6_4_c.scaled_underlying_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_opra_output_obi_v6_4_c.underlying_price.size
  local range = buffer(offset, length)
  local mantissa = range:int64()

  local value
  local display
  if underlying_price_denominator_code == "A" then
    value = mantissa:tonumber() / (10 ^ 1)
    display = siac_opra_output_obi_v6_4_c.scaled_underlying_price.display(value)
  elseif underlying_price_denominator_code == "B" then
    value = mantissa:tonumber() / (10 ^ 2)
    display = siac_opra_output_obi_v6_4_c.scaled_underlying_price.display(value)
  elseif underlying_price_denominator_code == "C" then
    value = mantissa:tonumber() / (10 ^ 3)
    display = siac_opra_output_obi_v6_4_c.scaled_underlying_price.display(value)
  elseif underlying_price_denominator_code == "D" then
    value = mantissa:tonumber() / (10 ^ 4)
    display = siac_opra_output_obi_v6_4_c.scaled_underlying_price.display(value)
  elseif underlying_price_denominator_code == "E" then
    value = mantissa:tonumber() / (10 ^ 5)
    display = siac_opra_output_obi_v6_4_c.scaled_underlying_price.display(value)
  elseif underlying_price_denominator_code == "F" then
    value = mantissa:tonumber() / (10 ^ 6)
    display = siac_opra_output_obi_v6_4_c.scaled_underlying_price.display(value)
  elseif underlying_price_denominator_code == "G" then
    value = mantissa:tonumber() / (10 ^ 7)
    display = siac_opra_output_obi_v6_4_c.scaled_underlying_price.display(value)
  elseif underlying_price_denominator_code == "H" then
    value = mantissa:tonumber() / (10 ^ 8)
    display = siac_opra_output_obi_v6_4_c.scaled_underlying_price.display(value)
  elseif underlying_price_denominator_code == "I" then
    value = mantissa:tonumber()
    display = siac_opra_output_obi_v6_4_c.scaled_underlying_price.display(value)
  else
    value = mantissa:tonumber()
    display = siac_opra_output_obi_v6_4_c.scaled_underlying_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.scaled_underlying_price, range, value, display)
  local mantissa_display = siac_opra_output_obi_v6_4_c.underlying_price.display(mantissa)

  tree.add(field_tree, omi_siac_opra_output_obi_v6_4_c.fields.underlying_price, range, mantissa, mantissa_display)

  local underlying_price_denominator_code_entry = tree.add(field_tree, "Underlying Price Denominator Code: " .. tostring(underlying_price_denominator_code))
  tree.set_generated(underlying_price_denominator_code_entry)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Siac Opra Output Obi 6.4.c
-----------------------------------------------------------------------

-- ***********************************************************************
-- Underlying Value Bid And Offer Message

siac_opra_output_obi_v6_4_c.underlying_value_bid_and_offer_message = {}

-- Size: Underlying Value Bid And Offer Message
siac_opra_output_obi_v6_4_c.underlying_value_bid_and_offer_message.size =
  siac_opra_output_obi_v6_4_c.message_indicator.size + 
  siac_opra_output_obi_v6_4_c.transaction_id.size + 
  siac_opra_output_obi_v6_4_c.participant_reference_number.size + 
  siac_opra_output_obi_v6_4_c.security_symbol.size + 
  siac_opra_output_obi_v6_4_c.reserved_1.size + 
  siac_opra_output_obi_v6_4_c.index_value_denominator_code.size + 
  siac_opra_output_obi_v6_4_c.bid_index_value.size + 
  siac_opra_output_obi_v6_4_c.offer_index_value.size

-- Display: Underlying Value Bid And Offer Message
siac_opra_output_obi_v6_4_c.underlying_value_bid_and_offer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Value Bid And Offer Message
siac_opra_output_obi_v6_4_c.underlying_value_bid_and_offer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Indicator: ASCII character
  index, message_indicator = siac_opra_output_obi_v6_4_c.message_indicator.dissect(buffer, index, packet, parent)

  -- Transaction Id: unsigned integer
  index, transaction_id = siac_opra_output_obi_v6_4_c.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_output_obi_v6_4_c.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = siac_opra_output_obi_v6_4_c.security_symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: unsigned integer
  if show.padding then
    index, reserved_1 = siac_opra_output_obi_v6_4_c.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + siac_opra_output_obi_v6_4_c.reserved_1.size
  end

  -- Index Value Denominator Code: alphabetic
  index, index_value_denominator_code = siac_opra_output_obi_v6_4_c.index_value_denominator_code.dissect(buffer, index, packet, parent)

  -- Bid Index Value: signed integer
  index, bid_index_value = siac_opra_output_obi_v6_4_c.scaled_bid_index_value.dissect(buffer, index, packet, parent)

  -- Offer Index Value: signed integer
  index, offer_index_value = siac_opra_output_obi_v6_4_c.scaled_offer_index_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Underlying Value Bid And Offer Message
siac_opra_output_obi_v6_4_c.underlying_value_bid_and_offer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.underlying_value_bid_and_offer_message, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.underlying_value_bid_and_offer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.underlying_value_bid_and_offer_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.underlying_value_bid_and_offer_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Underlying Value Last Sale Message

siac_opra_output_obi_v6_4_c.underlying_value_last_sale_message = {}

-- Size: Underlying Value Last Sale Message
siac_opra_output_obi_v6_4_c.underlying_value_last_sale_message.size =
  siac_opra_output_obi_v6_4_c.message_indicator.size + 
  siac_opra_output_obi_v6_4_c.transaction_id.size + 
  siac_opra_output_obi_v6_4_c.participant_reference_number.size + 
  siac_opra_output_obi_v6_4_c.security_symbol.size + 
  siac_opra_output_obi_v6_4_c.reserved_1.size + 
  siac_opra_output_obi_v6_4_c.index_value_denominator_code.size + 
  siac_opra_output_obi_v6_4_c.index_value.size + 
  siac_opra_output_obi_v6_4_c.reserved_4.size

-- Display: Underlying Value Last Sale Message
siac_opra_output_obi_v6_4_c.underlying_value_last_sale_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Value Last Sale Message
siac_opra_output_obi_v6_4_c.underlying_value_last_sale_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Indicator: ASCII character
  index, message_indicator = siac_opra_output_obi_v6_4_c.message_indicator.dissect(buffer, index, packet, parent)

  -- Transaction Id: unsigned integer
  index, transaction_id = siac_opra_output_obi_v6_4_c.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_output_obi_v6_4_c.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = siac_opra_output_obi_v6_4_c.security_symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: unsigned integer
  if show.padding then
    index, reserved_1 = siac_opra_output_obi_v6_4_c.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + siac_opra_output_obi_v6_4_c.reserved_1.size
  end

  -- Index Value Denominator Code: alphabetic
  index, index_value_denominator_code = siac_opra_output_obi_v6_4_c.index_value_denominator_code.dissect(buffer, index, packet, parent)

  -- Index Value: signed integer
  index, index_value = siac_opra_output_obi_v6_4_c.scaled_index_value.dissect(buffer, index, packet, parent)

  -- Reserved 4: unsigned integer
  if show.padding then
    index, reserved_4 = siac_opra_output_obi_v6_4_c.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + siac_opra_output_obi_v6_4_c.reserved_4.size
  end

  return index
end

-- Dissect: Underlying Value Last Sale Message
siac_opra_output_obi_v6_4_c.underlying_value_last_sale_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.underlying_value_last_sale_message, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.underlying_value_last_sale_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.underlying_value_last_sale_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.underlying_value_last_sale_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Underlying Value Message Payload: Branch

siac_opra_output_obi_v6_4_c.underlying_value_message_payload = {}

-- Dispatch: Underlying Value Message Payload
siac_opra_output_obi_v6_4_c.underlying_value_message_payload.dispatch = {
  [" "] = siac_opra_output_obi_v6_4_c.underlying_value_last_sale_message.dissect,
  ["I"] = siac_opra_output_obi_v6_4_c.underlying_value_bid_and_offer_message.dissect,
}

-- Dissect: Underlying Value Message Payload
siac_opra_output_obi_v6_4_c.underlying_value_message_payload.dissect = function(buffer, offset, packet, parent, underlying_value_message_type)
  local dissect = siac_opra_output_obi_v6_4_c.underlying_value_message_payload.dispatch[underlying_value_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Underlying Value Category: Underlying Value Message Sub Dispatch Handled At The Category Message
-- Type Low Byte Level

siac_opra_output_obi_v6_4_c.underlying_value_category = {}

-- Calculate size of: Underlying Value Category
siac_opra_output_obi_v6_4_c.underlying_value_category.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_output_obi_v6_4_c.underlying_value_message_type.size

  -- Calculate runtime size of Underlying Value Message Payload field
  local underlying_value_message_payload_offset = offset + index
  local underlying_value_message_payload_type = buffer(underlying_value_message_payload_offset - 1, 1):string()
  index = index + siac_opra_output_obi_v6_4_c.underlying_value_message_payload.size(buffer, underlying_value_message_payload_offset, underlying_value_message_payload_type)

  return index
end

-- Display: Underlying Value Category
siac_opra_output_obi_v6_4_c.underlying_value_category.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Value Category
siac_opra_output_obi_v6_4_c.underlying_value_category.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Underlying Value Message Type: ASCII character
  index, underlying_value_message_type = siac_opra_output_obi_v6_4_c.underlying_value_message_type.dissect(buffer, index, packet, parent)

  -- Underlying Value Message Payload: Runtime Type with 2 branches
  index = siac_opra_output_obi_v6_4_c.underlying_value_message_payload.dissect(buffer, index, packet, parent, underlying_value_message_type)

  return index
end

-- Dissect: Underlying Value Category
siac_opra_output_obi_v6_4_c.underlying_value_category.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.underlying_value_category, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.underlying_value_category.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.underlying_value_category.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.underlying_value_category.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Expiration Block

siac_opra_output_obi_v6_4_c.expiration_block = {}

-- Size: Expiration Block
siac_opra_output_obi_v6_4_c.expiration_block.size =
  siac_opra_output_obi_v6_4_c.expiration_month.size + 
  siac_opra_output_obi_v6_4_c.expiration_day.size + 
  siac_opra_output_obi_v6_4_c.expiration_year.size

-- Display: Expiration Block
siac_opra_output_obi_v6_4_c.expiration_block.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Expiration Block
siac_opra_output_obi_v6_4_c.expiration_block.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Expiration Month: alphabetic
  index, expiration_month = siac_opra_output_obi_v6_4_c.expiration_month.dissect(buffer, index, packet, parent)

  -- Expiration Day: unsigned integer
  index, expiration_day = siac_opra_output_obi_v6_4_c.expiration_day.dissect(buffer, index, packet, parent)

  -- Expiration Year: unsigned integer
  index, expiration_year = siac_opra_output_obi_v6_4_c.expiration_year.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Expiration Block
siac_opra_output_obi_v6_4_c.expiration_block.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.expiration_block, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.expiration_block.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.expiration_block.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.expiration_block.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Series Mapping Message: Series Mapping Message. Used to report mapping information for each
-- option series to the output line it is assigned for the current OPRA session. Dispatches on
-- Category Message Type 'R ' (R + space).

siac_opra_output_obi_v6_4_c.series_mapping_message = {}

-- Size: Series Mapping Message
siac_opra_output_obi_v6_4_c.series_mapping_message.size =
  siac_opra_output_obi_v6_4_c.message_indicator.size + 
  siac_opra_output_obi_v6_4_c.transaction_id.size + 
  siac_opra_output_obi_v6_4_c.participant_reference_number.size + 
  siac_opra_output_obi_v6_4_c.security_symbol.size + 
  siac_opra_output_obi_v6_4_c.expiration_block.size + 
  siac_opra_output_obi_v6_4_c.strike_price_denominator_code.size + 
  siac_opra_output_obi_v6_4_c.strike_price.size + 
  siac_opra_output_obi_v6_4_c.multicast_line_number.size + 
  siac_opra_output_obi_v6_4_c.reserved_128.size

-- Display: Series Mapping Message
siac_opra_output_obi_v6_4_c.series_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Series Mapping Message
siac_opra_output_obi_v6_4_c.series_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Indicator: ASCII character
  index, message_indicator = siac_opra_output_obi_v6_4_c.message_indicator.dissect(buffer, index, packet, parent)

  -- Transaction Id: unsigned integer
  index, transaction_id = siac_opra_output_obi_v6_4_c.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_output_obi_v6_4_c.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = siac_opra_output_obi_v6_4_c.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration Block: Struct of 3 fields
  index, expiration_block = siac_opra_output_obi_v6_4_c.expiration_block.dissect(buffer, index, packet, parent)

  -- Strike Price Denominator Code: alphabetic
  index, strike_price_denominator_code = siac_opra_output_obi_v6_4_c.strike_price_denominator_code.dissect(buffer, index, packet, parent)

  -- Strike Price: signed integer
  index, strike_price = siac_opra_output_obi_v6_4_c.scaled_strike_price.dissect(buffer, index, packet, parent)

  -- Multicast Line Number: unsigned integer
  index, multicast_line_number = siac_opra_output_obi_v6_4_c.multicast_line_number.dissect(buffer, index, packet, parent)

  -- Reserved 128: Alphanumeric
  if show.padding then
    index, reserved_128 = siac_opra_output_obi_v6_4_c.reserved_128.dissect(buffer, index, packet, parent)
  else
    index = index + siac_opra_output_obi_v6_4_c.reserved_128.size
  end

  return index
end

-- Dissect: Series Mapping Message
siac_opra_output_obi_v6_4_c.series_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.series_mapping_message, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.series_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.series_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.series_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Series Mapping Message Payload: Branch

siac_opra_output_obi_v6_4_c.series_mapping_message_payload = {}

-- Dispatch: Series Mapping Message Payload
siac_opra_output_obi_v6_4_c.series_mapping_message_payload.dispatch = {
  [" "] = siac_opra_output_obi_v6_4_c.series_mapping_message.dissect,
}

-- Dissect: Series Mapping Message Payload
siac_opra_output_obi_v6_4_c.series_mapping_message_payload.dissect = function(buffer, offset, packet, parent, series_mapping_message_type)
  local dissect = siac_opra_output_obi_v6_4_c.series_mapping_message_payload.dispatch[series_mapping_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Series Mapping Category: Series Mapping Message Used To Report Mapping Information For Each
-- Option Series To The Output Line It Is Assigned For The Current Opra Session

siac_opra_output_obi_v6_4_c.series_mapping_category = {}

-- Calculate size of: Series Mapping Category
siac_opra_output_obi_v6_4_c.series_mapping_category.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_output_obi_v6_4_c.series_mapping_message_type.size

  -- Calculate runtime size of Series Mapping Message Payload field
  local series_mapping_message_payload_offset = offset + index
  local series_mapping_message_payload_type = buffer(series_mapping_message_payload_offset - 1, 1):string()
  index = index + siac_opra_output_obi_v6_4_c.series_mapping_message_payload.size(buffer, series_mapping_message_payload_offset, series_mapping_message_payload_type)

  return index
end

-- Display: Series Mapping Category
siac_opra_output_obi_v6_4_c.series_mapping_category.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Series Mapping Category
siac_opra_output_obi_v6_4_c.series_mapping_category.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Series Mapping Message Type: ASCII character
  index, series_mapping_message_type = siac_opra_output_obi_v6_4_c.series_mapping_message_type.dissect(buffer, index, packet, parent)

  -- Series Mapping Message Payload: Runtime Type with 1 branches
  index = siac_opra_output_obi_v6_4_c.series_mapping_message_payload.dissect(buffer, index, packet, parent, series_mapping_message_type)

  return index
end

-- Dissect: Series Mapping Category
siac_opra_output_obi_v6_4_c.series_mapping_category.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.series_mapping_category, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.series_mapping_category.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.series_mapping_category.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.series_mapping_category.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Bid And Offer Appendage

siac_opra_output_obi_v6_4_c.best_bid_and_offer_appendage = {}

-- Size: Best Bid And Offer Appendage
siac_opra_output_obi_v6_4_c.best_bid_and_offer_appendage.size =
  siac_opra_output_obi_v6_4_c.best_bid_participant_id.size + 
  siac_opra_output_obi_v6_4_c.best_bid_denominator_code.size + 
  siac_opra_output_obi_v6_4_c.best_bid_price.size + 
  siac_opra_output_obi_v6_4_c.best_bid_size.size + 
  siac_opra_output_obi_v6_4_c.best_offer_participant_id.size + 
  siac_opra_output_obi_v6_4_c.best_offer_denominator_code.size + 
  siac_opra_output_obi_v6_4_c.best_offer_price.size + 
  siac_opra_output_obi_v6_4_c.best_offer_size.size

-- Display: Best Bid And Offer Appendage
siac_opra_output_obi_v6_4_c.best_bid_and_offer_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Bid And Offer Appendage
siac_opra_output_obi_v6_4_c.best_bid_and_offer_appendage.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Best Bid Participant Id: alphabetic
  index, best_bid_participant_id = siac_opra_output_obi_v6_4_c.best_bid_participant_id.dissect(buffer, index, packet, parent)

  -- Best Bid Denominator Code: alphabetic
  index, best_bid_denominator_code = siac_opra_output_obi_v6_4_c.best_bid_denominator_code.dissect(buffer, index, packet, parent)

  -- Best Bid Price: signed integer
  index, best_bid_price = siac_opra_output_obi_v6_4_c.scaled_best_bid_price.dissect(buffer, index, packet, parent)

  -- Best Bid Size: unsigned integer
  index, best_bid_size = siac_opra_output_obi_v6_4_c.best_bid_size.dissect(buffer, index, packet, parent)

  -- Best Offer Participant Id: alphabetic
  index, best_offer_participant_id = siac_opra_output_obi_v6_4_c.best_offer_participant_id.dissect(buffer, index, packet, parent)

  -- Best Offer Denominator Code: alphabetic
  index, best_offer_denominator_code = siac_opra_output_obi_v6_4_c.best_offer_denominator_code.dissect(buffer, index, packet, parent)

  -- Best Offer Price: signed integer
  index, best_offer_price = siac_opra_output_obi_v6_4_c.scaled_best_offer_price.dissect(buffer, index, packet, parent)

  -- Best Offer Size: unsigned integer
  index, best_offer_size = siac_opra_output_obi_v6_4_c.best_offer_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Bid And Offer Appendage
siac_opra_output_obi_v6_4_c.best_bid_and_offer_appendage.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.best_bid_and_offer_appendage, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.best_bid_and_offer_appendage.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.best_bid_and_offer_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.best_bid_and_offer_appendage.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Offer Appendage

siac_opra_output_obi_v6_4_c.best_offer_appendage = {}

-- Size: Best Offer Appendage
siac_opra_output_obi_v6_4_c.best_offer_appendage.size =
  siac_opra_output_obi_v6_4_c.best_offer_participant_id.size + 
  siac_opra_output_obi_v6_4_c.best_offer_denominator_code.size + 
  siac_opra_output_obi_v6_4_c.best_offer_price.size + 
  siac_opra_output_obi_v6_4_c.best_offer_size.size

-- Display: Best Offer Appendage
siac_opra_output_obi_v6_4_c.best_offer_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Offer Appendage
siac_opra_output_obi_v6_4_c.best_offer_appendage.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Best Offer Participant Id: alphabetic
  index, best_offer_participant_id = siac_opra_output_obi_v6_4_c.best_offer_participant_id.dissect(buffer, index, packet, parent)

  -- Best Offer Denominator Code: alphabetic
  index, best_offer_denominator_code = siac_opra_output_obi_v6_4_c.best_offer_denominator_code.dissect(buffer, index, packet, parent)

  -- Best Offer Price: signed integer
  index, best_offer_price = siac_opra_output_obi_v6_4_c.scaled_best_offer_price.dissect(buffer, index, packet, parent)

  -- Best Offer Size: unsigned integer
  index, best_offer_size = siac_opra_output_obi_v6_4_c.best_offer_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Offer Appendage
siac_opra_output_obi_v6_4_c.best_offer_appendage.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.best_offer_appendage, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.best_offer_appendage.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.best_offer_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.best_offer_appendage.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Bid Appendage

siac_opra_output_obi_v6_4_c.best_bid_appendage = {}

-- Size: Best Bid Appendage
siac_opra_output_obi_v6_4_c.best_bid_appendage.size =
  siac_opra_output_obi_v6_4_c.best_bid_participant_id.size + 
  siac_opra_output_obi_v6_4_c.best_bid_denominator_code.size + 
  siac_opra_output_obi_v6_4_c.best_bid_price.size + 
  siac_opra_output_obi_v6_4_c.best_bid_size.size

-- Display: Best Bid Appendage
siac_opra_output_obi_v6_4_c.best_bid_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Bid Appendage
siac_opra_output_obi_v6_4_c.best_bid_appendage.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Best Bid Participant Id: alphabetic
  index, best_bid_participant_id = siac_opra_output_obi_v6_4_c.best_bid_participant_id.dissect(buffer, index, packet, parent)

  -- Best Bid Denominator Code: alphabetic
  index, best_bid_denominator_code = siac_opra_output_obi_v6_4_c.best_bid_denominator_code.dissect(buffer, index, packet, parent)

  -- Best Bid Price: signed integer
  index, best_bid_price = siac_opra_output_obi_v6_4_c.scaled_best_bid_price.dissect(buffer, index, packet, parent)

  -- Best Bid Size: unsigned integer
  index, best_bid_size = siac_opra_output_obi_v6_4_c.best_bid_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Bid Appendage
siac_opra_output_obi_v6_4_c.best_bid_appendage.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.best_bid_appendage, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.best_bid_appendage.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.best_bid_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.best_bid_appendage.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Short Equity And Index Quote Message: Short Equity and Index Quote Message. Dispatches by
-- Category Message Type prefix 'q' (high byte); low byte enumerated per Short Equity and Index
-- Quote Message Type values.

siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message = {}

-- Calculate size of: Short Equity And Index Quote Message
siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_output_obi_v6_4_c.bbo_indicator.size

  index = index + siac_opra_output_obi_v6_4_c.transaction_id.size

  index = index + siac_opra_output_obi_v6_4_c.participant_reference_number.size

  index = index + siac_opra_output_obi_v6_4_c.security_symbol_short.size

  index = index + siac_opra_output_obi_v6_4_c.expiration_block.size

  index = index + siac_opra_output_obi_v6_4_c.strike_price_short.size

  index = index + siac_opra_output_obi_v6_4_c.bid_price_short.size

  index = index + siac_opra_output_obi_v6_4_c.bid_size_short.size

  index = index + siac_opra_output_obi_v6_4_c.offer_price_short.size

  index = index + siac_opra_output_obi_v6_4_c.offer_size_short.size

  local bbo_indicator = buffer(offset + 0, 1):string()

  if bbo_indicator == "M" or bbo_indicator == "N" or bbo_indicator == "P" then
    index = index + siac_opra_output_obi_v6_4_c.best_bid_appendage.size

  end

  local bbo_indicator = buffer(offset + 0, 1):string()

  if bbo_indicator == "C" or bbo_indicator == "G" or bbo_indicator == "K" then
    index = index + siac_opra_output_obi_v6_4_c.best_offer_appendage.size

  end

  local bbo_indicator = buffer(offset + 0, 1):string()

  if bbo_indicator == "O" then
    index = index + siac_opra_output_obi_v6_4_c.best_bid_and_offer_appendage.size

  end

  return index
end

-- Display: Short Equity And Index Quote Message
siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Short Equity And Index Quote Message
siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Bbo Indicator: alphabetic
  index, bbo_indicator = siac_opra_output_obi_v6_4_c.bbo_indicator.dissect(buffer, index, packet, parent)

  -- Transaction Id: unsigned integer
  index, transaction_id = siac_opra_output_obi_v6_4_c.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_output_obi_v6_4_c.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol Short: Alphanumeric
  index, security_symbol_short = siac_opra_output_obi_v6_4_c.security_symbol_short.dissect(buffer, index, packet, parent)

  -- Expiration Block: Struct of 3 fields
  index, expiration_block = siac_opra_output_obi_v6_4_c.expiration_block.dissect(buffer, index, packet, parent)

  -- Strike Price Short: unsigned integer
  index, strike_price_short = siac_opra_output_obi_v6_4_c.strike_price_short.dissect(buffer, index, packet, parent)

  -- Bid Price Short: unsigned integer
  index, bid_price_short = siac_opra_output_obi_v6_4_c.bid_price_short.dissect(buffer, index, packet, parent)

  -- Bid Size Short: unsigned integer
  index, bid_size_short = siac_opra_output_obi_v6_4_c.bid_size_short.dissect(buffer, index, packet, parent)

  -- Offer Price Short: unsigned integer
  index, offer_price_short = siac_opra_output_obi_v6_4_c.offer_price_short.dissect(buffer, index, packet, parent)

  -- Offer Size Short: unsigned integer
  index, offer_size_short = siac_opra_output_obi_v6_4_c.offer_size_short.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Best Bid Appendage
  local best_bid_appendage = nil

  local best_bid_appendage_exists = bbo_indicator == "M" or bbo_indicator == "N" or bbo_indicator == "P"

  if best_bid_appendage_exists then
    index, best_bid_appendage = siac_opra_output_obi_v6_4_c.best_bid_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Best Offer Appendage
  local best_offer_appendage = nil

  local best_offer_appendage_exists = bbo_indicator == "C" or bbo_indicator == "G" or bbo_indicator == "K"

  if best_offer_appendage_exists then
    index, best_offer_appendage = siac_opra_output_obi_v6_4_c.best_offer_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Best Bid And Offer Appendage
  local best_bid_and_offer_appendage = nil

  local best_bid_and_offer_appendage_exists = bbo_indicator == "O"

  if best_bid_and_offer_appendage_exists then
    index, best_bid_and_offer_appendage = siac_opra_output_obi_v6_4_c.best_bid_and_offer_appendage.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Short Equity And Index Quote Message
siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.short_equity_and_index_quote_message, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Short Equity And Index Quote Message Payload: Branch

siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message_payload = {}

-- Dissect: Short Equity And Index Quote Message Payload
siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message_payload.dissect = function(buffer, offset, packet, parent, short_equity_and_index_quote_message_type)
  -- Dissect Short Equity And Index Quote Message
  if short_equity_and_index_quote_message_type == " " or short_equity_and_index_quote_message_type == "F" or short_equity_and_index_quote_message_type == "I" or short_equity_and_index_quote_message_type == "R" or short_equity_and_index_quote_message_type == "T" or short_equity_and_index_quote_message_type == "A" or short_equity_and_index_quote_message_type == "B" or short_equity_and_index_quote_message_type == "O" or short_equity_and_index_quote_message_type == "C" or short_equity_and_index_quote_message_type == "X" or short_equity_and_index_quote_message_type == "Y" then
    return siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Short Equity And Index Quote Category: Short Equity And Index Quote Message

siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_category = {}

-- Calculate size of: Short Equity And Index Quote Category
siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_category.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message_type.size

  -- Calculate runtime size of Short Equity And Index Quote Message Payload field
  local short_equity_and_index_quote_message_payload_offset = offset + index
  local short_equity_and_index_quote_message_payload_type = buffer(short_equity_and_index_quote_message_payload_offset - 1, 1):string()
  index = index + siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message_payload.size(buffer, short_equity_and_index_quote_message_payload_offset, short_equity_and_index_quote_message_payload_type)

  return index
end

-- Display: Short Equity And Index Quote Category
siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_category.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Short Equity And Index Quote Category
siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_category.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Short Equity And Index Quote Message Type: ASCII character
  index, short_equity_and_index_quote_message_type = siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message_type.dissect(buffer, index, packet, parent)

  -- Short Equity And Index Quote Message Payload: Runtime Type with 1 branches
  index = siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_message_payload.dissect(buffer, index, packet, parent, short_equity_and_index_quote_message_type)

  return index
end

-- Dissect: Short Equity And Index Quote Category
siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_category.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.short_equity_and_index_quote_category, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_category.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_category.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_category.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Equity And Index Quote Message: Long Equity and Index Quote Message. Dispatches by Category
-- Message Type prefix 'k' (high byte); low byte enumerated per Long Equity and Index Quote Message
-- Type values.

siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message = {}

-- Calculate size of: Long Equity And Index Quote Message
siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_output_obi_v6_4_c.bbo_indicator.size

  index = index + siac_opra_output_obi_v6_4_c.transaction_id.size

  index = index + siac_opra_output_obi_v6_4_c.participant_reference_number.size

  index = index + siac_opra_output_obi_v6_4_c.security_symbol.size

  index = index + siac_opra_output_obi_v6_4_c.reserved_1.size

  index = index + siac_opra_output_obi_v6_4_c.expiration_block.size

  index = index + siac_opra_output_obi_v6_4_c.strike_price_denominator_code.size

  index = index + siac_opra_output_obi_v6_4_c.strike_price.size

  index = index + siac_opra_output_obi_v6_4_c.premium_price_denominator_code.size

  index = index + siac_opra_output_obi_v6_4_c.bid_price.size

  index = index + siac_opra_output_obi_v6_4_c.bid_size.size

  index = index + siac_opra_output_obi_v6_4_c.offer_price.size

  index = index + siac_opra_output_obi_v6_4_c.offer_size.size

  local bbo_indicator = buffer(offset + 0, 1):string()

  if bbo_indicator == "M" or bbo_indicator == "N" or bbo_indicator == "P" then
    index = index + siac_opra_output_obi_v6_4_c.best_bid_appendage.size

  end

  local bbo_indicator = buffer(offset + 0, 1):string()

  if bbo_indicator == "C" or bbo_indicator == "G" or bbo_indicator == "K" then
    index = index + siac_opra_output_obi_v6_4_c.best_offer_appendage.size

  end

  local bbo_indicator = buffer(offset + 0, 1):string()

  if bbo_indicator == "O" then
    index = index + siac_opra_output_obi_v6_4_c.best_bid_and_offer_appendage.size

  end

  return index
end

-- Display: Long Equity And Index Quote Message
siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Equity And Index Quote Message
siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Bbo Indicator: alphabetic
  index, bbo_indicator = siac_opra_output_obi_v6_4_c.bbo_indicator.dissect(buffer, index, packet, parent)

  -- Transaction Id: unsigned integer
  index, transaction_id = siac_opra_output_obi_v6_4_c.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_output_obi_v6_4_c.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = siac_opra_output_obi_v6_4_c.security_symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: unsigned integer
  if show.padding then
    index, reserved_1 = siac_opra_output_obi_v6_4_c.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + siac_opra_output_obi_v6_4_c.reserved_1.size
  end

  -- Expiration Block: Struct of 3 fields
  index, expiration_block = siac_opra_output_obi_v6_4_c.expiration_block.dissect(buffer, index, packet, parent)

  -- Strike Price Denominator Code: alphabetic
  index, strike_price_denominator_code = siac_opra_output_obi_v6_4_c.strike_price_denominator_code.dissect(buffer, index, packet, parent)

  -- Strike Price: signed integer
  index, strike_price = siac_opra_output_obi_v6_4_c.scaled_strike_price.dissect(buffer, index, packet, parent)

  -- Premium Price Denominator Code: alphabetic
  index, premium_price_denominator_code = siac_opra_output_obi_v6_4_c.premium_price_denominator_code.dissect(buffer, index, packet, parent)

  -- Bid Price: signed integer
  index, bid_price = siac_opra_output_obi_v6_4_c.scaled_bid_price.dissect(buffer, index, packet, parent)

  -- Bid Size: unsigned integer
  index, bid_size = siac_opra_output_obi_v6_4_c.bid_size.dissect(buffer, index, packet, parent)

  -- Offer Price: signed integer
  index, offer_price = siac_opra_output_obi_v6_4_c.scaled_offer_price.dissect(buffer, index, packet, parent)

  -- Offer Size: unsigned integer
  index, offer_size = siac_opra_output_obi_v6_4_c.offer_size.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Best Bid Appendage
  local best_bid_appendage = nil

  local best_bid_appendage_exists = bbo_indicator == "M" or bbo_indicator == "N" or bbo_indicator == "P"

  if best_bid_appendage_exists then
    index, best_bid_appendage = siac_opra_output_obi_v6_4_c.best_bid_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Best Offer Appendage
  local best_offer_appendage = nil

  local best_offer_appendage_exists = bbo_indicator == "C" or bbo_indicator == "G" or bbo_indicator == "K"

  if best_offer_appendage_exists then
    index, best_offer_appendage = siac_opra_output_obi_v6_4_c.best_offer_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Best Bid And Offer Appendage
  local best_bid_and_offer_appendage = nil

  local best_bid_and_offer_appendage_exists = bbo_indicator == "O"

  if best_bid_and_offer_appendage_exists then
    index, best_bid_and_offer_appendage = siac_opra_output_obi_v6_4_c.best_bid_and_offer_appendage.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Long Equity And Index Quote Message
siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.long_equity_and_index_quote_message, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Equity And Index Quote Message Payload: Branch

siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message_payload = {}

-- Dissect: Long Equity And Index Quote Message Payload
siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message_payload.dissect = function(buffer, offset, packet, parent, long_equity_and_index_quote_message_type)
  -- Dissect Long Equity And Index Quote Message
  if long_equity_and_index_quote_message_type == " " or long_equity_and_index_quote_message_type == "F" or long_equity_and_index_quote_message_type == "I" or long_equity_and_index_quote_message_type == "R" or long_equity_and_index_quote_message_type == "T" or long_equity_and_index_quote_message_type == "A" or long_equity_and_index_quote_message_type == "B" or long_equity_and_index_quote_message_type == "O" or long_equity_and_index_quote_message_type == "C" or long_equity_and_index_quote_message_type == "X" or long_equity_and_index_quote_message_type == "Y" then
    return siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Long Equity And Index Quote Category: Long Equity And Index Quote Message

siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_category = {}

-- Calculate size of: Long Equity And Index Quote Category
siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_category.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message_type.size

  -- Calculate runtime size of Long Equity And Index Quote Message Payload field
  local long_equity_and_index_quote_message_payload_offset = offset + index
  local long_equity_and_index_quote_message_payload_type = buffer(long_equity_and_index_quote_message_payload_offset - 1, 1):string()
  index = index + siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message_payload.size(buffer, long_equity_and_index_quote_message_payload_offset, long_equity_and_index_quote_message_payload_type)

  return index
end

-- Display: Long Equity And Index Quote Category
siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_category.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Equity And Index Quote Category
siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_category.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Long Equity And Index Quote Message Type: ASCII character
  index, long_equity_and_index_quote_message_type = siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message_type.dissect(buffer, index, packet, parent)

  -- Long Equity And Index Quote Message Payload: Runtime Type with 1 branches
  index = siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_message_payload.dissect(buffer, index, packet, parent, long_equity_and_index_quote_message_type)

  return index
end

-- Dissect: Long Equity And Index Quote Category
siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_category.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.long_equity_and_index_quote_category, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_category.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_category.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_category.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Equity And Index End Of Day Summary Message: Equity and Index End of Day Summary Message.
-- Dispatches on Category Message Type 'f ' (f + space).

siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message = {}

-- Size: Equity And Index End Of Day Summary Message
siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message.size =
  siac_opra_output_obi_v6_4_c.message_indicator.size + 
  siac_opra_output_obi_v6_4_c.transaction_id.size + 
  siac_opra_output_obi_v6_4_c.participant_reference_number.size + 
  siac_opra_output_obi_v6_4_c.security_symbol.size + 
  siac_opra_output_obi_v6_4_c.reserved_1.size + 
  siac_opra_output_obi_v6_4_c.expiration_block.size + 
  siac_opra_output_obi_v6_4_c.strike_price_denominator_code.size + 
  siac_opra_output_obi_v6_4_c.strike_price.size + 
  siac_opra_output_obi_v6_4_c.volume.size + 
  siac_opra_output_obi_v6_4_c.open_interest_volume.size + 
  siac_opra_output_obi_v6_4_c.premium_price_denominator_code.size + 
  siac_opra_output_obi_v6_4_c.open_price.size + 
  siac_opra_output_obi_v6_4_c.high_price.size + 
  siac_opra_output_obi_v6_4_c.low_price.size + 
  siac_opra_output_obi_v6_4_c.last_price.size + 
  siac_opra_output_obi_v6_4_c.net_change.size + 
  siac_opra_output_obi_v6_4_c.underlying_price_denominator_code.size + 
  siac_opra_output_obi_v6_4_c.underlying_price.size + 
  siac_opra_output_obi_v6_4_c.bid_price.size + 
  siac_opra_output_obi_v6_4_c.offer_price.size

-- Display: Equity And Index End Of Day Summary Message
siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Equity And Index End Of Day Summary Message
siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Indicator: ASCII character
  index, message_indicator = siac_opra_output_obi_v6_4_c.message_indicator.dissect(buffer, index, packet, parent)

  -- Transaction Id: unsigned integer
  index, transaction_id = siac_opra_output_obi_v6_4_c.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_output_obi_v6_4_c.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = siac_opra_output_obi_v6_4_c.security_symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: unsigned integer
  if show.padding then
    index, reserved_1 = siac_opra_output_obi_v6_4_c.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + siac_opra_output_obi_v6_4_c.reserved_1.size
  end

  -- Expiration Block: Struct of 3 fields
  index, expiration_block = siac_opra_output_obi_v6_4_c.expiration_block.dissect(buffer, index, packet, parent)

  -- Strike Price Denominator Code: alphabetic
  index, strike_price_denominator_code = siac_opra_output_obi_v6_4_c.strike_price_denominator_code.dissect(buffer, index, packet, parent)

  -- Strike Price: signed integer
  index, strike_price = siac_opra_output_obi_v6_4_c.scaled_strike_price.dissect(buffer, index, packet, parent)

  -- Volume: unsigned integer
  index, volume = siac_opra_output_obi_v6_4_c.volume.dissect(buffer, index, packet, parent)

  -- Open Interest Volume: unsigned integer
  index, open_interest_volume = siac_opra_output_obi_v6_4_c.open_interest_volume.dissect(buffer, index, packet, parent)

  -- Premium Price Denominator Code: alphabetic
  index, premium_price_denominator_code = siac_opra_output_obi_v6_4_c.premium_price_denominator_code.dissect(buffer, index, packet, parent)

  -- Open Price: signed integer
  index, open_price = siac_opra_output_obi_v6_4_c.scaled_open_price.dissect(buffer, index, packet, parent)

  -- High Price: signed integer
  index, high_price = siac_opra_output_obi_v6_4_c.scaled_high_price.dissect(buffer, index, packet, parent)

  -- Low Price: signed integer
  index, low_price = siac_opra_output_obi_v6_4_c.scaled_low_price.dissect(buffer, index, packet, parent)

  -- Last Price: signed integer
  index, last_price = siac_opra_output_obi_v6_4_c.scaled_last_price.dissect(buffer, index, packet, parent)

  -- Net Change: signed integer
  index, net_change = siac_opra_output_obi_v6_4_c.scaled_net_change.dissect(buffer, index, packet, parent)

  -- Underlying Price Denominator Code: alphabetic
  index, underlying_price_denominator_code = siac_opra_output_obi_v6_4_c.underlying_price_denominator_code.dissect(buffer, index, packet, parent)

  -- Underlying Price: signed integer
  index, underlying_price = siac_opra_output_obi_v6_4_c.scaled_underlying_price.dissect(buffer, index, packet, parent)

  -- Bid Price: signed integer
  index, bid_price = siac_opra_output_obi_v6_4_c.scaled_bid_price.dissect(buffer, index, packet, parent)

  -- Offer Price: signed integer
  index, offer_price = siac_opra_output_obi_v6_4_c.scaled_offer_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Equity And Index End Of Day Summary Message
siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.equity_and_index_end_of_day_summary_message, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Equity And Index End Of Day Summary Message Payload: Branch

siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message_payload = {}

-- Dispatch: Equity And Index End Of Day Summary Message Payload
siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message_payload.dispatch = {
  [" "] = siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message.dissect,
}

-- Dissect: Equity And Index End Of Day Summary Message Payload
siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message_payload.dissect = function(buffer, offset, packet, parent, equity_and_index_end_of_day_summary_message_type)
  local dissect = siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message_payload.dispatch[equity_and_index_end_of_day_summary_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Equity And Index End Of Day Summary Category: Equity And Index End Of Day Summary Message

siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_category = {}

-- Calculate size of: Equity And Index End Of Day Summary Category
siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_category.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message_type.size

  -- Calculate runtime size of Equity And Index End Of Day Summary Message Payload field
  local equity_and_index_end_of_day_summary_message_payload_offset = offset + index
  local equity_and_index_end_of_day_summary_message_payload_type = buffer(equity_and_index_end_of_day_summary_message_payload_offset - 1, 1):string()
  index = index + siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message_payload.size(buffer, equity_and_index_end_of_day_summary_message_payload_offset, equity_and_index_end_of_day_summary_message_payload_type)

  return index
end

-- Display: Equity And Index End Of Day Summary Category
siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_category.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Equity And Index End Of Day Summary Category
siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_category.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Equity And Index End Of Day Summary Message Type: ASCII character
  index, equity_and_index_end_of_day_summary_message_type = siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message_type.dissect(buffer, index, packet, parent)

  -- Equity And Index End Of Day Summary Message Payload: Runtime Type with 1 branches
  index = siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_message_payload.dissect(buffer, index, packet, parent, equity_and_index_end_of_day_summary_message_type)

  return index
end

-- Dissect: Equity And Index End Of Day Summary Category
siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_category.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.equity_and_index_end_of_day_summary_category, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_category.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_category.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_category.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Open Interest Message: Open Interest Message. Dispatches on Category Message Type 'd ' (d +
-- space).

siac_opra_output_obi_v6_4_c.open_interest_message = {}

-- Size: Open Interest Message
siac_opra_output_obi_v6_4_c.open_interest_message.size =
  siac_opra_output_obi_v6_4_c.message_indicator.size + 
  siac_opra_output_obi_v6_4_c.transaction_id.size + 
  siac_opra_output_obi_v6_4_c.participant_reference_number.size + 
  siac_opra_output_obi_v6_4_c.security_symbol.size + 
  siac_opra_output_obi_v6_4_c.reserved_1.size + 
  siac_opra_output_obi_v6_4_c.expiration_block.size + 
  siac_opra_output_obi_v6_4_c.strike_price_denominator_code.size + 
  siac_opra_output_obi_v6_4_c.strike_price.size + 
  siac_opra_output_obi_v6_4_c.open_interest_volume.size

-- Display: Open Interest Message
siac_opra_output_obi_v6_4_c.open_interest_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Open Interest Message
siac_opra_output_obi_v6_4_c.open_interest_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Indicator: ASCII character
  index, message_indicator = siac_opra_output_obi_v6_4_c.message_indicator.dissect(buffer, index, packet, parent)

  -- Transaction Id: unsigned integer
  index, transaction_id = siac_opra_output_obi_v6_4_c.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_output_obi_v6_4_c.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = siac_opra_output_obi_v6_4_c.security_symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: unsigned integer
  if show.padding then
    index, reserved_1 = siac_opra_output_obi_v6_4_c.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + siac_opra_output_obi_v6_4_c.reserved_1.size
  end

  -- Expiration Block: Struct of 3 fields
  index, expiration_block = siac_opra_output_obi_v6_4_c.expiration_block.dissect(buffer, index, packet, parent)

  -- Strike Price Denominator Code: alphabetic
  index, strike_price_denominator_code = siac_opra_output_obi_v6_4_c.strike_price_denominator_code.dissect(buffer, index, packet, parent)

  -- Strike Price: signed integer
  index, strike_price = siac_opra_output_obi_v6_4_c.scaled_strike_price.dissect(buffer, index, packet, parent)

  -- Open Interest Volume: unsigned integer
  index, open_interest_volume = siac_opra_output_obi_v6_4_c.open_interest_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Open Interest Message
siac_opra_output_obi_v6_4_c.open_interest_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.open_interest_message, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.open_interest_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.open_interest_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.open_interest_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Open Interest Message Payload: Branch

siac_opra_output_obi_v6_4_c.open_interest_message_payload = {}

-- Dispatch: Open Interest Message Payload
siac_opra_output_obi_v6_4_c.open_interest_message_payload.dispatch = {
  [" "] = siac_opra_output_obi_v6_4_c.open_interest_message.dissect,
}

-- Dissect: Open Interest Message Payload
siac_opra_output_obi_v6_4_c.open_interest_message_payload.dissect = function(buffer, offset, packet, parent, open_interest_message_type)
  local dissect = siac_opra_output_obi_v6_4_c.open_interest_message_payload.dispatch[open_interest_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Open Interest Category: Open Interest Message

siac_opra_output_obi_v6_4_c.open_interest_category = {}

-- Calculate size of: Open Interest Category
siac_opra_output_obi_v6_4_c.open_interest_category.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_output_obi_v6_4_c.open_interest_message_type.size

  -- Calculate runtime size of Open Interest Message Payload field
  local open_interest_message_payload_offset = offset + index
  local open_interest_message_payload_type = buffer(open_interest_message_payload_offset - 1, 1):string()
  index = index + siac_opra_output_obi_v6_4_c.open_interest_message_payload.size(buffer, open_interest_message_payload_offset, open_interest_message_payload_type)

  return index
end

-- Display: Open Interest Category
siac_opra_output_obi_v6_4_c.open_interest_category.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Open Interest Category
siac_opra_output_obi_v6_4_c.open_interest_category.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Open Interest Message Type: ASCII character
  index, open_interest_message_type = siac_opra_output_obi_v6_4_c.open_interest_message_type.dissect(buffer, index, packet, parent)

  -- Open Interest Message Payload: Runtime Type with 1 branches
  index = siac_opra_output_obi_v6_4_c.open_interest_message_payload.dissect(buffer, index, packet, parent, open_interest_message_type)

  return index
end

-- Dissect: Open Interest Category
siac_opra_output_obi_v6_4_c.open_interest_category.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.open_interest_category, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.open_interest_category.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.open_interest_category.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.open_interest_category.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Equity And Index Last Sale Message

siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message = {}

-- Size: Equity And Index Last Sale Message
siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message.size =
  siac_opra_output_obi_v6_4_c.message_indicator.size + 
  siac_opra_output_obi_v6_4_c.transaction_id.size + 
  siac_opra_output_obi_v6_4_c.participant_reference_number.size + 
  siac_opra_output_obi_v6_4_c.security_symbol.size + 
  siac_opra_output_obi_v6_4_c.reserved_1.size + 
  siac_opra_output_obi_v6_4_c.expiration_block.size + 
  siac_opra_output_obi_v6_4_c.strike_price_denominator_code.size + 
  siac_opra_output_obi_v6_4_c.strike_price.size + 
  siac_opra_output_obi_v6_4_c.volume.size + 
  siac_opra_output_obi_v6_4_c.premium_price_denominator_code.size + 
  siac_opra_output_obi_v6_4_c.premium_price.size + 
  siac_opra_output_obi_v6_4_c.trade_identifier.size + 
  siac_opra_output_obi_v6_4_c.trading_session_identifier.size + 
  siac_opra_output_obi_v6_4_c.reserved_3.size

-- Display: Equity And Index Last Sale Message
siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Equity And Index Last Sale Message
siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Indicator: ASCII character
  index, message_indicator = siac_opra_output_obi_v6_4_c.message_indicator.dissect(buffer, index, packet, parent)

  -- Transaction Id: unsigned integer
  index, transaction_id = siac_opra_output_obi_v6_4_c.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_output_obi_v6_4_c.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = siac_opra_output_obi_v6_4_c.security_symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: unsigned integer
  if show.padding then
    index, reserved_1 = siac_opra_output_obi_v6_4_c.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + siac_opra_output_obi_v6_4_c.reserved_1.size
  end

  -- Expiration Block: Struct of 3 fields
  index, expiration_block = siac_opra_output_obi_v6_4_c.expiration_block.dissect(buffer, index, packet, parent)

  -- Strike Price Denominator Code: alphabetic
  index, strike_price_denominator_code = siac_opra_output_obi_v6_4_c.strike_price_denominator_code.dissect(buffer, index, packet, parent)

  -- Strike Price: signed integer
  index, strike_price = siac_opra_output_obi_v6_4_c.scaled_strike_price.dissect(buffer, index, packet, parent)

  -- Volume: unsigned integer
  index, volume = siac_opra_output_obi_v6_4_c.volume.dissect(buffer, index, packet, parent)

  -- Premium Price Denominator Code: alphabetic
  index, premium_price_denominator_code = siac_opra_output_obi_v6_4_c.premium_price_denominator_code.dissect(buffer, index, packet, parent)

  -- Premium Price: signed integer
  index, premium_price = siac_opra_output_obi_v6_4_c.scaled_premium_price.dissect(buffer, index, packet, parent)

  -- Trade Identifier: unsigned integer
  index, trade_identifier = siac_opra_output_obi_v6_4_c.trade_identifier.dissect(buffer, index, packet, parent)

  -- Trading Session Identifier: unsigned integer
  index, trading_session_identifier = siac_opra_output_obi_v6_4_c.trading_session_identifier.dissect(buffer, index, packet, parent)

  -- Reserved 3: unsigned integer
  if show.padding then
    index, reserved_3 = siac_opra_output_obi_v6_4_c.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + siac_opra_output_obi_v6_4_c.reserved_3.size
  end

  return index
end

-- Dissect: Equity And Index Last Sale Message
siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.equity_and_index_last_sale_message, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Equity And Index Last Sale Message Payload: Branch

siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message_payload = {}

-- Dissect: Equity And Index Last Sale Message Payload
siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message_payload.dissect = function(buffer, offset, packet, parent, equity_and_index_last_sale_message_type)
  -- Dissect Equity And Index Last Sale Message
  if equity_and_index_last_sale_message_type == "A" or equity_and_index_last_sale_message_type == "B" or equity_and_index_last_sale_message_type == "C" or equity_and_index_last_sale_message_type == "D" or equity_and_index_last_sale_message_type == "E" or equity_and_index_last_sale_message_type == "F" or equity_and_index_last_sale_message_type == "G" or equity_and_index_last_sale_message_type == "H" or equity_and_index_last_sale_message_type == "I" or equity_and_index_last_sale_message_type == "J" or equity_and_index_last_sale_message_type == "S" or equity_and_index_last_sale_message_type == "a" or equity_and_index_last_sale_message_type == "b" or equity_and_index_last_sale_message_type == "c" or equity_and_index_last_sale_message_type == "d" or equity_and_index_last_sale_message_type == "e" or equity_and_index_last_sale_message_type == "f" or equity_and_index_last_sale_message_type == "g" or equity_and_index_last_sale_message_type == "h" or equity_and_index_last_sale_message_type == "i" or equity_and_index_last_sale_message_type == "j" or equity_and_index_last_sale_message_type == "k" or equity_and_index_last_sale_message_type == "l" or equity_and_index_last_sale_message_type == "m" or equity_and_index_last_sale_message_type == "n" or equity_and_index_last_sale_message_type == "o" or equity_and_index_last_sale_message_type == "p" or equity_and_index_last_sale_message_type == "q" or equity_and_index_last_sale_message_type == "r" or equity_and_index_last_sale_message_type == "s" or equity_and_index_last_sale_message_type == "t" or equity_and_index_last_sale_message_type == "u" or equity_and_index_last_sale_message_type == "v" then
    return siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Equity And Index Last Sale Category: Equity And Index Last Sale Message

siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_category = {}

-- Calculate size of: Equity And Index Last Sale Category
siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_category.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message_type.size

  -- Calculate runtime size of Equity And Index Last Sale Message Payload field
  local equity_and_index_last_sale_message_payload_offset = offset + index
  local equity_and_index_last_sale_message_payload_type = buffer(equity_and_index_last_sale_message_payload_offset - 1, 1):string()
  index = index + siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message_payload.size(buffer, equity_and_index_last_sale_message_payload_offset, equity_and_index_last_sale_message_payload_type)

  return index
end

-- Display: Equity And Index Last Sale Category
siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_category.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Equity And Index Last Sale Category
siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_category.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Equity And Index Last Sale Message Type: ASCII character
  index, equity_and_index_last_sale_message_type = siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message_type.dissect(buffer, index, packet, parent)

  -- Equity And Index Last Sale Message Payload: Runtime Type with 1 branches
  index = siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_message_payload.dissect(buffer, index, packet, parent, equity_and_index_last_sale_message_type)

  return index
end

-- Dissect: Equity And Index Last Sale Category
siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_category.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.equity_and_index_last_sale_category, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_category.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_category.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_category.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Control Message: Control Message. Dispatches by Category Message Type prefix 'H' (high byte).

siac_opra_output_obi_v6_4_c.control_message = {}

-- Size: Control Message
siac_opra_output_obi_v6_4_c.control_message.size =
  siac_opra_output_obi_v6_4_c.message_indicator.size + 
  siac_opra_output_obi_v6_4_c.transaction_id.size + 
  siac_opra_output_obi_v6_4_c.participant_reference_number.size

-- Display: Control Message
siac_opra_output_obi_v6_4_c.control_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Control Message
siac_opra_output_obi_v6_4_c.control_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Indicator: ASCII character
  index, message_indicator = siac_opra_output_obi_v6_4_c.message_indicator.dissect(buffer, index, packet, parent)

  -- Transaction Id: unsigned integer
  index, transaction_id = siac_opra_output_obi_v6_4_c.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_output_obi_v6_4_c.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Control Message
siac_opra_output_obi_v6_4_c.control_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.control_message, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.control_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.control_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.control_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Control Message Payload: Branch

siac_opra_output_obi_v6_4_c.control_message_payload = {}

-- Dissect: Control Message Payload
siac_opra_output_obi_v6_4_c.control_message_payload.dissect = function(buffer, offset, packet, parent, control_message_type)
  -- Dissect Control Message
  if control_message_type == "C" or control_message_type == "E" or control_message_type == "F" or control_message_type == "J" or control_message_type == "K" or control_message_type == "L" or control_message_type == "M" or control_message_type == "N" or control_message_type == "P" then
    return siac_opra_output_obi_v6_4_c.control_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Control Category: Control Message

siac_opra_output_obi_v6_4_c.control_category = {}

-- Calculate size of: Control Category
siac_opra_output_obi_v6_4_c.control_category.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_output_obi_v6_4_c.control_message_type.size

  -- Calculate runtime size of Control Message Payload field
  local control_message_payload_offset = offset + index
  local control_message_payload_type = buffer(control_message_payload_offset - 1, 1):string()
  index = index + siac_opra_output_obi_v6_4_c.control_message_payload.size(buffer, control_message_payload_offset, control_message_payload_type)

  return index
end

-- Display: Control Category
siac_opra_output_obi_v6_4_c.control_category.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Control Category
siac_opra_output_obi_v6_4_c.control_category.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Control Message Type: 1 Byte Ascii String Enum with 9 values
  index, control_message_type = siac_opra_output_obi_v6_4_c.control_message_type.dissect(buffer, index, packet, parent)

  -- Control Message Payload: Runtime Type with 1 branches
  index = siac_opra_output_obi_v6_4_c.control_message_payload.dissect(buffer, index, packet, parent, control_message_type)

  return index
end

-- Dissect: Control Category
siac_opra_output_obi_v6_4_c.control_category.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.control_category, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.control_category.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.control_category.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.control_category.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Administrative Message: Administrative Message. Dispatches on Category Message Type 'C ' (C +
-- space).

siac_opra_output_obi_v6_4_c.administrative_message = {}

-- Read runtime size of: Administrative Message
siac_opra_output_obi_v6_4_c.administrative_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Data Length
  local message_data_length = buffer(offset + 9, 2):uint()

  return message_data_length + 11
end

-- Display: Administrative Message
siac_opra_output_obi_v6_4_c.administrative_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Administrative Message
siac_opra_output_obi_v6_4_c.administrative_message.fields = function(buffer, offset, packet, parent, size_of_administrative_message)
  local index = offset

  -- Message Indicator: ASCII character
  index, message_indicator = siac_opra_output_obi_v6_4_c.message_indicator.dissect(buffer, index, packet, parent)

  -- Transaction Id: unsigned integer
  index, transaction_id = siac_opra_output_obi_v6_4_c.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: unsigned integer
  index, participant_reference_number = siac_opra_output_obi_v6_4_c.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Message Data Length: unsigned integer
  index, message_data_length = siac_opra_output_obi_v6_4_c.message_data_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Message Data
  local message_data = nil

  local message_data_exists = message_data_length > 0

  if message_data_exists then

    -- Runtime Size Of: Message Data
    index, message_data = siac_opra_output_obi_v6_4_c.message_data.dissect(buffer, index, packet, parent, message_data_length)
  end

  return index
end

-- Dissect: Administrative Message
siac_opra_output_obi_v6_4_c.administrative_message.dissect = function(buffer, offset, packet, parent, size_of_administrative_message)
  local size_of_administrative_message = siac_opra_output_obi_v6_4_c.administrative_message.size(buffer, offset)
  local index = offset + size_of_administrative_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.administrative_message, buffer(offset, 0))
    local current = siac_opra_output_obi_v6_4_c.administrative_message.fields(buffer, offset, packet, parent, size_of_administrative_message)
    tree.set_len(parent, size_of_administrative_message)
    local display = siac_opra_output_obi_v6_4_c.administrative_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    siac_opra_output_obi_v6_4_c.administrative_message.fields(buffer, offset, packet, parent, size_of_administrative_message)

    return index
  end
end

-- ***********************************************************************
-- Administrative Message Payload: Branch

siac_opra_output_obi_v6_4_c.administrative_message_payload = {}

-- Dispatch: Administrative Message Payload
siac_opra_output_obi_v6_4_c.administrative_message_payload.dispatch = {
  [" "] = siac_opra_output_obi_v6_4_c.administrative_message.dissect,
}

-- Dissect: Administrative Message Payload
siac_opra_output_obi_v6_4_c.administrative_message_payload.dissect = function(buffer, offset, packet, parent, administrative_message_type)
  local dissect = siac_opra_output_obi_v6_4_c.administrative_message_payload.dispatch[administrative_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Administrative Category: Administrative Message

siac_opra_output_obi_v6_4_c.administrative_category = {}

-- Calculate size of: Administrative Category
siac_opra_output_obi_v6_4_c.administrative_category.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_output_obi_v6_4_c.administrative_message_type.size

  -- Calculate runtime size of Administrative Message Payload field
  local administrative_message_payload_offset = offset + index
  local administrative_message_payload_type = buffer(administrative_message_payload_offset - 1, 1):string()
  index = index + siac_opra_output_obi_v6_4_c.administrative_message_payload.size(buffer, administrative_message_payload_offset, administrative_message_payload_type)

  return index
end

-- Display: Administrative Category
siac_opra_output_obi_v6_4_c.administrative_category.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Administrative Category
siac_opra_output_obi_v6_4_c.administrative_category.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Administrative Message Type: ASCII character
  index, administrative_message_type = siac_opra_output_obi_v6_4_c.administrative_message_type.dissect(buffer, index, packet, parent)

  -- Administrative Message Payload: Runtime Type with 1 branches
  index = siac_opra_output_obi_v6_4_c.administrative_message_payload.dissect(buffer, index, packet, parent, administrative_message_type)

  return index
end

-- Dissect: Administrative Category
siac_opra_output_obi_v6_4_c.administrative_category.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.administrative_category, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.administrative_category.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.administrative_category.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.administrative_category.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

siac_opra_output_obi_v6_4_c.payload = {}

-- Dispatch: Payload
siac_opra_output_obi_v6_4_c.payload.dispatch = {
  ["C"] = siac_opra_output_obi_v6_4_c.administrative_category.dissect,
  ["H"] = siac_opra_output_obi_v6_4_c.control_category.dissect,
  ["a"] = siac_opra_output_obi_v6_4_c.equity_and_index_last_sale_category.dissect,
  ["d"] = siac_opra_output_obi_v6_4_c.open_interest_category.dissect,
  ["f"] = siac_opra_output_obi_v6_4_c.equity_and_index_end_of_day_summary_category.dissect,
  ["k"] = siac_opra_output_obi_v6_4_c.long_equity_and_index_quote_category.dissect,
  ["q"] = siac_opra_output_obi_v6_4_c.short_equity_and_index_quote_category.dissect,
  ["R"] = siac_opra_output_obi_v6_4_c.series_mapping_category.dissect,
  ["Y"] = siac_opra_output_obi_v6_4_c.underlying_value_category.dissect,
}

-- Dissect: Payload
siac_opra_output_obi_v6_4_c.payload.dissect = function(buffer, offset, packet, parent, message_category)
  local dissect = siac_opra_output_obi_v6_4_c.payload.dispatch[message_category]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Opra Message Header first level dispatch

siac_opra_output_obi_v6_4_c.message_header = {}

-- Size: Message Header
siac_opra_output_obi_v6_4_c.message_header.size =
  siac_opra_output_obi_v6_4_c.participant_id.size + 
  siac_opra_output_obi_v6_4_c.message_category.size

-- Display: Message Header
siac_opra_output_obi_v6_4_c.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
siac_opra_output_obi_v6_4_c.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: ASCII character
  index, participant_id = siac_opra_output_obi_v6_4_c.participant_id.dissect(buffer, index, packet, parent)

  -- Message Category: ASCII character
  index, message_category = siac_opra_output_obi_v6_4_c.message_category.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
siac_opra_output_obi_v6_4_c.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.message_header, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Opra Obi Block Data containing messages

siac_opra_output_obi_v6_4_c.message = {}

-- Calculate size of: Message
siac_opra_output_obi_v6_4_c.message.size = function(buffer, offset)
  local index = 0

  index = index + siac_opra_output_obi_v6_4_c.message_header.size

  -- Calculate runtime size of Payload field
  local payload_offset = offset + index
  local payload_type = buffer(payload_offset - 1, 1):string()
  index = index + siac_opra_output_obi_v6_4_c.payload.size(buffer, payload_offset, payload_type)

  return index
end

-- Display: Message
siac_opra_output_obi_v6_4_c.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
siac_opra_output_obi_v6_4_c.message.fields = function(buffer, offset, packet, parent, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and siac_opra_output_obi_v6_4_c.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.message_sequence_number, UInt64.new(siac_opra_output_obi_v6_4_c.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = siac_opra_output_obi_v6_4_c.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Category
  local message_category = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 9 branches
  index = siac_opra_output_obi_v6_4_c.payload.dissect(buffer, index, packet, parent, message_category)

  return index
end

-- Dissect: Message
siac_opra_output_obi_v6_4_c.message.dissect = function(buffer, offset, packet, parent, message_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.message, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.message.fields(buffer, offset, packet, parent, message_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.message.fields(buffer, offset, packet, parent, message_index)
  end
end

-- ***********************************************************************
-- Block Timestamp: Opra packet timestamp

siac_opra_output_obi_v6_4_c.block_timestamp = {}

-- Size: Block Timestamp
siac_opra_output_obi_v6_4_c.block_timestamp.size =
  siac_opra_output_obi_v6_4_c.seconds.size + 
  siac_opra_output_obi_v6_4_c.nanoseconds.size

-- Display: Block Timestamp
siac_opra_output_obi_v6_4_c.block_timestamp.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_opra_output_obi_v6_4_c.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Block Timestamp
siac_opra_output_obi_v6_4_c.block_timestamp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: unsigned integer
  index, seconds = siac_opra_output_obi_v6_4_c.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: unsigned integer
  index, nanoseconds = siac_opra_output_obi_v6_4_c.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local block_timestamp = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, block_timestamp
end

-- Dissect: Block Timestamp
siac_opra_output_obi_v6_4_c.block_timestamp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_opra_output_obi_v6_4_c.block_timestamp.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_opra_output_obi_v6_4_c.fields.block_timestamp_utc
    if siac_opra_output_obi_v6_4_c.timestamp_format == 2 then field = omi_siac_opra_output_obi_v6_4_c.fields.block_timestamp end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = siac_opra_output_obi_v6_4_c.block_timestamp.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.block_timestamp.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Block Header: Opra packet header

siac_opra_output_obi_v6_4_c.block_header = {}

-- Size: Block Header
siac_opra_output_obi_v6_4_c.block_header.size =
  siac_opra_output_obi_v6_4_c.version.size + 
  siac_opra_output_obi_v6_4_c.block_size.size + 
  siac_opra_output_obi_v6_4_c.data_feed_indicator.size + 
  siac_opra_output_obi_v6_4_c.retransmission_indicator.size + 
  siac_opra_output_obi_v6_4_c.session_indicator.size + 
  siac_opra_output_obi_v6_4_c.block_sequence_number.size + 
  siac_opra_output_obi_v6_4_c.messages_in_block.size + 
  siac_opra_output_obi_v6_4_c.block_timestamp.size + 
  siac_opra_output_obi_v6_4_c.block_checksum.size

-- Display: Block Header
siac_opra_output_obi_v6_4_c.block_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Block Header
siac_opra_output_obi_v6_4_c.block_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Version: unsigned integer
  index, version = siac_opra_output_obi_v6_4_c.version.dissect(buffer, index, packet, parent)

  -- Block Size: unsigned integer
  index, block_size = siac_opra_output_obi_v6_4_c.block_size.dissect(buffer, index, packet, parent)

  -- Data Feed Indicator: ASCII character
  index, data_feed_indicator = siac_opra_output_obi_v6_4_c.data_feed_indicator.dissect(buffer, index, packet, parent)

  -- Retransmission Indicator: ASCII character
  index, retransmission_indicator = siac_opra_output_obi_v6_4_c.retransmission_indicator.dissect(buffer, index, packet, parent)

  -- Session Indicator: unsigned integer
  index, session_indicator = siac_opra_output_obi_v6_4_c.session_indicator.dissect(buffer, index, packet, parent)

  -- Block Sequence Number: unsigned integer
  index, block_sequence_number = siac_opra_output_obi_v6_4_c.block_sequence_number.dissect(buffer, index, packet, parent)

  -- Messages In Block: unsigned integer
  index, messages_in_block = siac_opra_output_obi_v6_4_c.messages_in_block.dissect(buffer, index, packet, parent)

  -- Block Timestamp: Struct of 2 fields
  index, block_timestamp = siac_opra_output_obi_v6_4_c.block_timestamp.dissect(buffer, index, packet, parent)

  -- Block Checksum: unsigned integer
  index, block_checksum = siac_opra_output_obi_v6_4_c.block_checksum.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  siac_opra_output_obi_v6_4_c.packet_sequence = block_sequence_number

  return index
end

-- Dissect: Block Header
siac_opra_output_obi_v6_4_c.block_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_opra_output_obi_v6_4_c.fields.block_header, buffer(offset, 0))
    local index = siac_opra_output_obi_v6_4_c.block_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_opra_output_obi_v6_4_c.block_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_opra_output_obi_v6_4_c.block_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Opra Udp Packet

siac_opra_output_obi_v6_4_c.packet = {}

-- Verify required size of Udp packet
siac_opra_output_obi_v6_4_c.packet.requiredsize = function(buffer)
  return buffer:len() >= siac_opra_output_obi_v6_4_c.block_header.size
end

-- Dissect Packet
siac_opra_output_obi_v6_4_c.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Block Header: Struct of 9 fields
  index, block_header = siac_opra_output_obi_v6_4_c.block_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Messages In Block
  local messages_in_block = buffer(index - 11, 1):uint()

  -- Repeating: Message
  for message_index = 1, messages_in_block do
    index, message = siac_opra_output_obi_v6_4_c.message.dissect(buffer, index, packet, parent, message_index)
  end

  -- Runtime optional field: Block Pad Byte
  local block_pad_byte = nil

  local block_pad_byte_exists = (index % 2 ~= 0)

  if block_pad_byte_exists then
    index, block_pad_byte = siac_opra_output_obi_v6_4_c.block_pad_byte.dissect(buffer, index, packet, parent)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_siac_opra_output_obi_v6_4_c.init()
end

-- Dissector for Siac Opra Output Obi 6.4.c
function omi_siac_opra_output_obi_v6_4_c.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_siac_opra_output_obi_v6_4_c.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_siac_opra_output_obi_v6_4_c, buffer(), omi_siac_opra_output_obi_v6_4_c.description, "("..buffer:len().." Bytes)")
  return siac_opra_output_obi_v6_4_c.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Siac Opra Output Obi 6.4.c (Udp)
local function omi_siac_opra_output_obi_v6_4_c_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not siac_opra_output_obi_v6_4_c.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_siac_opra_output_obi_v6_4_c
  omi_siac_opra_output_obi_v6_4_c.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Siac Opra Output Obi 6.4.c
omi_siac_opra_output_obi_v6_4_c:register_heuristic("udp", omi_siac_opra_output_obi_v6_4_c_udp_heuristic)

-- Register Siac Opra Output Obi 6.4.c for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_siac_opra_output_obi_v6_4_c)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: The Securities Industry Automation Corporation
--   Version: 6.4.c
--   Date: Monday, November 16, 2026
--   Specification: OPRA_Pillar_Output_Specification.pdf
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
