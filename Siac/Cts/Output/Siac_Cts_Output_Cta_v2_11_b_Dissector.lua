-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Siac Cts Output Cta 2.11.b Protocol
local omi_siac_cts_output_cta_v2_11_b = Proto("Omi.Siac.Cts.Output.Cta.v2.11.b", "Siac Cts Output Cta 2.11.b")

-- Protocol table
local siac_cts_output_cta_v2_11_b = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Siac Cts Output Cta 2.11.b Fields
omi_siac_cts_output_cta_v2_11_b.fields.administrative_message = ProtoField.new("Administrative Message", "siac.cts.output.cta.v2.11.b.administrativemessage", ftypes.STRING, nil, nil, nil, "Administrative Category")
omi_siac_cts_output_cta_v2_11_b.fields.administrative_message_type = ProtoField.new("Administrative Message Type", "siac.cts.output.cta.v2.11.b.administrativemessagetype", ftypes.STRING, nil, nil, nil, "Identifies the type of Administrative message")
omi_siac_cts_output_cta_v2_11_b.fields.approximate_volume_participant = ProtoField.new("Approximate Volume Participant", "siac.cts.output.cta.v2.11.b.approximatevolumeparticipant", ftypes.STRING, nil, nil, nil, "Active Participants for Approximate Adjusted Volume Market Center")
omi_siac_cts_output_cta_v2_11_b.fields.auction_collar_lower_threshold_price = ProtoField.new("Auction Collar Lower Threshold Price", "siac.cts.output.cta.v2.11.b.auctioncollarlowerthresholdprice", ftypes.DOUBLE, nil, nil, nil, "Represents the latest lower threshold price of the Auction Collar. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.auction_collar_reference_price = ProtoField.new("Auction Collar Reference Price", "siac.cts.output.cta.v2.11.b.auctioncollarreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Represents the price used by the exchange to establish the Auction Collar. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.auction_collar_upper_threshold_price = ProtoField.new("Auction Collar Upper Threshold Price", "siac.cts.output.cta.v2.11.b.auctioncollarupperthresholdprice", ftypes.DOUBLE, nil, nil, nil, "Represents the latest upper threshold price of the Auction Collar. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.bid_index_value = ProtoField.new("Bid Index Value", "siac.cts.output.cta.v2.11.b.bidindexvalue", ftypes.DOUBLE, nil, nil, nil, "Represents the value of the index's calculation formula using the current Bid values of the component securities. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.block_checksum = ProtoField.new("Block Checksum", "siac.cts.output.cta.v2.11.b.blockchecksum", ftypes.UINT16, nil, nil, nil, "Lower 16 Bits Of The 32 Bit Sum Of All Bytes In The Block Excluding The Block Checksum Field")
omi_siac_cts_output_cta_v2_11_b.fields.block_pad_byte = ProtoField.new("Block Pad Byte", "siac.cts.output.cta.v2.11.b.blockpadbyte", ftypes.UINT8)
omi_siac_cts_output_cta_v2_11_b.fields.block_sequence_number = ProtoField.new("Block Sequence Number", "siac.cts.output.cta.v2.11.b.blocksequencenumber", ftypes.UINT32, nil, nil, nil, "Packet Sequence Number")
omi_siac_cts_output_cta_v2_11_b.fields.block_size = ProtoField.new("Block Size", "siac.cts.output.cta.v2.11.b.blocksize", ftypes.UINT16, nil, nil, nil, "Size In Bytes Of Entire Transmission Block")
omi_siac_cts_output_cta_v2_11_b.fields.buy_volume = ProtoField.new("Buy Volume", "siac.cts.output.cta.v2.11.b.buyvolume", ftypes.UINT32, nil, nil, nil, "Represents the reported imbalance of buy orders without matching sell orders for the security for a Participant")
omi_siac_cts_output_cta_v2_11_b.fields.cancel_error_action = ProtoField.new("Cancel Error Action", "siac.cts.output.cta.v2.11.b.cancelerroraction", ftypes.STRING, nil, nil, nil, "Denotes whether the referenced transaction is to be cancelled or errored")
omi_siac_cts_output_cta_v2_11_b.fields.category_1 = ProtoField.new("Category 1", "siac.cts.output.cta.v2.11.b.category1", ftypes.STRING, nil, nil, nil, "Settlement Type")
omi_siac_cts_output_cta_v2_11_b.fields.category_2 = ProtoField.new("Category 2", "siac.cts.output.cta.v2.11.b.category2", ftypes.STRING, nil, nil, nil, "Reason for Trade-Through Exemption / Other Reason")
omi_siac_cts_output_cta_v2_11_b.fields.category_3 = ProtoField.new("Category 3", "siac.cts.output.cta.v2.11.b.category3", ftypes.STRING, nil, nil, nil, "Extended Hours / Sequence Type")
omi_siac_cts_output_cta_v2_11_b.fields.category_4 = ProtoField.new("Category 4", "siac.cts.output.cta.v2.11.b.category4", ftypes.STRING, nil, nil, nil, "SRO Trade Detail")
omi_siac_cts_output_cta_v2_11_b.fields.consolidated_closing_price = ProtoField.new("Consolidated Closing Price", "siac.cts.output.cta.v2.11.b.consolidatedclosingprice", ftypes.DOUBLE, nil, nil, nil, "Represents the consolidated closing price. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.consolidated_fractional_total_volume = ProtoField.new("Consolidated Fractional Total Volume", "siac.cts.output.cta.v2.11.b.consolidatedfractionaltotalvolume", ftypes.DOUBLE, nil, nil, nil, "Consolidated total volume of shares traded. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.consolidated_high_low_last_indicator = ProtoField.new("Consolidated High Low Last Indicator", "siac.cts.output.cta.v2.11.b.consolidatedhighlowlastindicator", ftypes.STRING, nil, nil, nil, "Identifies the Consolidated High/Low/Last Price applicable to the trade")
omi_siac_cts_output_cta_v2_11_b.fields.consolidated_high_price = ProtoField.new("Consolidated High Price", "siac.cts.output.cta.v2.11.b.consolidatedhighprice", ftypes.DOUBLE, nil, nil, nil, "Consolidated highest price paid during the trading day. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.consolidated_last_participant_id = ProtoField.new("Consolidated Last Participant Id", "siac.cts.output.cta.v2.11.b.consolidatedlastparticipantid", ftypes.STRING)
omi_siac_cts_output_cta_v2_11_b.fields.consolidated_last_price = ProtoField.new("Consolidated Last Price", "siac.cts.output.cta.v2.11.b.consolidatedlastprice", ftypes.DOUBLE, nil, nil, nil, "Consolidated last price. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.consolidated_low_price = ProtoField.new("Consolidated Low Price", "siac.cts.output.cta.v2.11.b.consolidatedlowprice", ftypes.DOUBLE, nil, nil, nil, "Consolidated lowest price paid during the trading day. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.consolidated_previous_close_price_date_utc = ProtoField.new("Consolidated Previous Close Price Date", "siac.cts.output.cta.v2.11.b.consolidatedpreviousclosepricedate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Consolidated date the security last traded. Represented in seconds since Epoch")
omi_siac_cts_output_cta_v2_11_b.fields.consolidated_previous_close_price_date = ProtoField.new("Consolidated Previous Close Price Date", "siac.cts.output.cta.v2.11.b.consolidatedpreviousclosepricedate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Consolidated date the security last traded. Represented in seconds since Epoch")
omi_siac_cts_output_cta_v2_11_b.fields.consolidated_tick = ProtoField.new("Consolidated Tick", "siac.cts.output.cta.v2.11.b.consolidatedtick", ftypes.STRING, nil, nil, nil, "Consolidated tick direction")
omi_siac_cts_output_cta_v2_11_b.fields.consolidated_total_volume = ProtoField.new("Consolidated Total Volume", "siac.cts.output.cta.v2.11.b.consolidatedtotalvolume", ftypes.UINT32, nil, nil, nil, "Contains the Consolidated Total Volume of shares traded for a security at the time of the trade correction or cancel/error")
omi_siac_cts_output_cta_v2_11_b.fields.control_message = ProtoField.new("Control Message", "siac.cts.output.cta.v2.11.b.controlmessage", ftypes.STRING, nil, nil, nil, "Control Category")
omi_siac_cts_output_cta_v2_11_b.fields.control_message_type = ProtoField.new("Control Message Type", "siac.cts.output.cta.v2.11.b.controlmessagetype", ftypes.STRING, nil, nil, nil, "Identifies the type of Control message")
omi_siac_cts_output_cta_v2_11_b.fields.corrected_fractional_trade_volume = ProtoField.new("Corrected Fractional Trade Volume", "siac.cts.output.cta.v2.11.b.correctedfractionaltradevolume", ftypes.DOUBLE, nil, nil, nil, "Corrected total number of shares which traded in a single transaction. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.corrected_prior_day_trade_date_and_time_utc = ProtoField.new("Corrected Prior Day Trade Date and Time", "siac.cts.output.cta.v2.11.b.correctedpriordaytradedateandtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The corrected prior day trade date and time")
omi_siac_cts_output_cta_v2_11_b.fields.corrected_prior_day_trade_date_and_time = ProtoField.new("Corrected Prior Day Trade Date and Time", "siac.cts.output.cta.v2.11.b.correctedpriordaytradedateandtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The corrected prior day trade date and time")
omi_siac_cts_output_cta_v2_11_b.fields.corrected_sale_condition = ProtoField.new("Corrected Sale Condition", "siac.cts.output.cta.v2.11.b.correctedsalecondition", ftypes.STRING, nil, nil, nil, "Corrected sale condition associated with a trade")
omi_siac_cts_output_cta_v2_11_b.fields.corrected_sellers_sale_days = ProtoField.new("Corrected Sellers Sale Days", "siac.cts.output.cta.v2.11.b.correctedsellerssaledays", ftypes.UINT8, nil, nil, nil, "Corrected number of days that may elapse before delivery of the security")
omi_siac_cts_output_cta_v2_11_b.fields.corrected_short_sale_restriction_indicator = ProtoField.new("Corrected Short Sale Restriction Indicator", "siac.cts.output.cta.v2.11.b.correctedshortsalerestrictionindicator", ftypes.STRING)
omi_siac_cts_output_cta_v2_11_b.fields.corrected_stop_stock_indicator = ProtoField.new("Corrected Stop Stock Indicator", "siac.cts.output.cta.v2.11.b.correctedstopstockindicator", ftypes.STRING)
omi_siac_cts_output_cta_v2_11_b.fields.corrected_trade_price = ProtoField.new("Corrected Trade Price", "siac.cts.output.cta.v2.11.b.correctedtradeprice", ftypes.DOUBLE, nil, nil, nil, "Corrected monetary value of an individual share of security. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.corrected_trade_through_exempt_indicator = ProtoField.new("Corrected Trade Through Exempt Indicator", "siac.cts.output.cta.v2.11.b.correctedtradethroughexemptindicator", ftypes.STRING)
omi_siac_cts_output_cta_v2_11_b.fields.corrected_trade_volume = ProtoField.new("Corrected Trade Volume", "siac.cts.output.cta.v2.11.b.correctedtradevolume", ftypes.UINT32, nil, nil, nil, "Corrected total number of shares which traded in a single transaction for an individual security")
omi_siac_cts_output_cta_v2_11_b.fields.crossing_session_i_total_trades_volume = ProtoField.new("Crossing Session I Total Trades Volume", "siac.cts.output.cta.v2.11.b.crossingsessionitotaltradesvolume", ftypes.UINT64, nil, nil, nil, "Contains the number of shares traded at the Participant's close price and taking place after the close of a Participant's regular session")
omi_siac_cts_output_cta_v2_11_b.fields.crossing_session_ii_dollar_value = ProtoField.new("Crossing Session Ii Dollar Value", "siac.cts.output.cta.v2.11.b.crossingsessioniidollarvalue", ftypes.DOUBLE, nil, nil, nil, "Contains the Dollar Value traded after the close of a Participant's regular session. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.crossing_session_ii_total_trades_volume = ProtoField.new("Crossing Session Ii Total Trades Volume", "siac.cts.output.cta.v2.11.b.crossingsessioniitotaltradesvolume", ftypes.UINT64, nil, nil, nil, "Contains the number of shares traded after the close of a Participant's regular session")
omi_siac_cts_output_cta_v2_11_b.fields.data_feed_indicator = ProtoField.new("Data Feed Indicator", "siac.cts.output.cta.v2.11.b.datafeedindicator", ftypes.STRING)
omi_siac_cts_output_cta_v2_11_b.fields.dollar_value = ProtoField.new("Dollar Value", "siac.cts.output.cta.v2.11.b.dollarvalue", ftypes.DOUBLE, nil, nil, nil, "Represents the total dollar worth of the daily trade transactions. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.financial_status_indicator = ProtoField.new("Financial Status Indicator", "siac.cts.output.cta.v2.11.b.financialstatusindicator", ftypes.STRING, nil, nil, nil, "Identifies the financial status of the security")
omi_siac_cts_output_cta_v2_11_b.fields.fractional_total_volume = ProtoField.new("Fractional Total Volume", "siac.cts.output.cta.v2.11.b.fractionaltotalvolume", ftypes.DOUBLE, nil, nil, nil, "Contains Total Volume of shares traded in a security either on a Consolidated or an individual Participant basis. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.fractional_trade_total_volume = ProtoField.new("Fractional Trade Total Volume", "siac.cts.output.cta.v2.11.b.fractionaltradetotalvolume", ftypes.DOUBLE, nil, nil, nil, "Contains the total number of shares traded for each Participant. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.fractional_trade_volume = ProtoField.new("Fractional Trade Volume", "siac.cts.output.cta.v2.11.b.fractionaltradevolume", ftypes.DOUBLE, nil, nil, nil, "Contains the total number of shares which traded in a single transaction for an individual security. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.fractional_trade_volume_4 = ProtoField.new("Fractional Trade Volume 4", "siac.cts.output.cta.v2.11.b.fractionaltradevolume4", ftypes.DOUBLE, nil, nil, nil, "Contains the total number of shares which traded in a single transaction for an individual security. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.halt_reason = ProtoField.new("Halt Reason", "siac.cts.output.cta.v2.11.b.haltreason", ftypes.STRING, nil, nil, nil, "Denotes the reason for the Trading Halt")
omi_siac_cts_output_cta_v2_11_b.fields.held_trade_indicator = ProtoField.new("Held Trade Indicator", "siac.cts.output.cta.v2.11.b.heldtradeindicator", ftypes.STRING, nil, nil, nil, "Reflects whether a held trade qualifies for the Participant or Consolidated Last Price at the time it is disseminated")
omi_siac_cts_output_cta_v2_11_b.fields.high_indication_price_upper_limit_price_band = ProtoField.new("High Indication Price Upper Limit Price Band", "siac.cts.output.cta.v2.11.b.highindicationpriceupperlimitpriceband", ftypes.DOUBLE, nil, nil, nil, "Represents an approximation of what the high end Offer price of a security's trading range may be, or the upper price band value for a security. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.high_price = ProtoField.new("High Price", "siac.cts.output.cta.v2.11.b.highprice", ftypes.DOUBLE, nil, nil, nil, "Represents the highest price paid for a security during the trading day. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.index_symbol = ProtoField.new("Index Symbol", "siac.cts.output.cta.v2.11.b.indexsymbol", ftypes.STRING, nil, nil, nil, "Contains the Index symbol. Left justified, space-filled")
omi_siac_cts_output_cta_v2_11_b.fields.index_value = ProtoField.new("Index Value", "siac.cts.output.cta.v2.11.b.indexvalue", ftypes.DOUBLE, nil, nil, nil, "Represents a statistical composite that measures changes in the economy or in financial markets. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.indices_message = ProtoField.new("Indices Message", "siac.cts.output.cta.v2.11.b.indicesmessage", ftypes.STRING, nil, nil, nil, "Index Category Index Messages Are Used To Provide Index Value Information Of A Security")
omi_siac_cts_output_cta_v2_11_b.fields.indices_message_type = ProtoField.new("Indices Message Type", "siac.cts.output.cta.v2.11.b.indicesmessagetype", ftypes.STRING, nil, nil, nil, "Identifies the type of Index message")
omi_siac_cts_output_cta_v2_11_b.fields.instrument_type = ProtoField.new("Instrument Type", "siac.cts.output.cta.v2.11.b.instrumenttype", ftypes.STRING, nil, nil, nil, "Identifies the instrument type relevant to the trade")
omi_siac_cts_output_cta_v2_11_b.fields.ipo = ProtoField.new("Ipo", "siac.cts.output.cta.v2.11.b.ipo", ftypes.STRING, nil, nil, nil, "Identifies whether the security symbol is an IPO")
omi_siac_cts_output_cta_v2_11_b.fields.last_participant_id = ProtoField.new("Last Participant Id", "siac.cts.output.cta.v2.11.b.lastparticipantid", ftypes.STRING, nil, nil, nil, "Refer to Participant ID field description for Participant codes. Space-filled")
omi_siac_cts_output_cta_v2_11_b.fields.last_price = ProtoField.new("Last Price", "siac.cts.output.cta.v2.11.b.lastprice", ftypes.DOUBLE, nil, nil, nil, "Represents the last price for that security either on a Consolidated or an individual Participant basis at the time it is disseminated. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.limit_up_limit_down_luld_indicator = ProtoField.new("Limit Up Limit Down Luld Indicator", "siac.cts.output.cta.v2.11.b.limituplimitdownluldindicator", ftypes.STRING, nil, nil, nil, "Identifies the Limit Up-Limit Down action related to a security")
omi_siac_cts_output_cta_v2_11_b.fields.low_indication_price_lower_limit_price_band = ProtoField.new("Low Indication Price Lower Limit Price Band", "siac.cts.output.cta.v2.11.b.lowindicationpricelowerlimitpriceband", ftypes.DOUBLE, nil, nil, nil, "Represents an approximation of what the low end Bid price of a security's trading range may be, or the lower price band value for a security. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.low_price = ProtoField.new("Low Price", "siac.cts.output.cta.v2.11.b.lowprice", ftypes.DOUBLE, nil, nil, nil, "Represents the lowest price paid for a security during the trading day. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.luld_leverage_ratio = ProtoField.new("Luld Leverage Ratio", "siac.cts.output.cta.v2.11.b.luldleverageratio", ftypes.DOUBLE, nil, nil, nil, "Represents the Leverage ratio associated with the LULD Tier of the security symbol. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.luld_tier = ProtoField.new("Luld Tier", "siac.cts.output.cta.v2.11.b.luldtier", ftypes.STRING, nil, nil, nil, "Identifies the Limit Up Limit Down tier of the security symbol")
omi_siac_cts_output_cta_v2_11_b.fields.market_status_message = ProtoField.new("Market Status Message", "siac.cts.output.cta.v2.11.b.marketstatusmessage", ftypes.STRING, nil, nil, nil, "Market Status Category Market Status Messages Are Used To Provide Market Data Information")
omi_siac_cts_output_cta_v2_11_b.fields.market_status_message_type = ProtoField.new("Market Status Message Type", "siac.cts.output.cta.v2.11.b.marketstatusmessagetype", ftypes.STRING, nil, nil, nil, "Identifies the type of Market Status message")
omi_siac_cts_output_cta_v2_11_b.fields.market_wide_circuit_breaker_level_indicator = ProtoField.new("Market Wide Circuit Breaker Level Indicator", "siac.cts.output.cta.v2.11.b.marketwidecircuitbreakerlevelindicator", ftypes.STRING, nil, nil, nil, "Identifies the threshold level that was breached")
omi_siac_cts_output_cta_v2_11_b.fields.message_category = ProtoField.new("Message Category", "siac.cts.output.cta.v2.11.b.messagecategory", ftypes.STRING, nil, nil, nil, "The Message Category represents the message classification")
omi_siac_cts_output_cta_v2_11_b.fields.message_id = ProtoField.new("Message Id", "siac.cts.output.cta.v2.11.b.messageid", ftypes.UINT8, nil, nil, nil, "The Message ID identifies the individual message within the block beginning with number one")
omi_siac_cts_output_cta_v2_11_b.fields.message_length = ProtoField.new("Message Length", "siac.cts.output.cta.v2.11.b.messagelength", ftypes.UINT16, nil, nil, nil, "The total length of the message in bytes")
omi_siac_cts_output_cta_v2_11_b.fields.messages_in_block = ProtoField.new("Messages In Block", "siac.cts.output.cta.v2.11.b.messagesinblock", ftypes.UINT8, nil, nil, nil, "The Number Of Messages Contained In The Block Data Of The Transmission Block")
omi_siac_cts_output_cta_v2_11_b.fields.minimum_price_increment_indicator = ProtoField.new("Minimum Price Increment Indicator", "siac.cts.output.cta.v2.11.b.minimumpriceincrementindicator", ftypes.STRING, nil, nil, nil, "Identifies the applicable tick size for a symbol")
omi_siac_cts_output_cta_v2_11_b.fields.mwcb_level_1 = ProtoField.new("Mwcb Level 1", "siac.cts.output.cta.v2.11.b.mwcblevel1", ftypes.DOUBLE, nil, nil, nil, "Identifies the daily established drop level value. Level 1 = 7% of Previous Close S&P 500 Value. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.mwcb_level_2 = ProtoField.new("Mwcb Level 2", "siac.cts.output.cta.v2.11.b.mwcblevel2", ftypes.DOUBLE, nil, nil, nil, "Identifies the daily established drop level value. Level 2 = 13% of Previous Close S&P 500 Value. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.mwcb_level_3 = ProtoField.new("Mwcb Level 3", "siac.cts.output.cta.v2.11.b.mwcblevel3", ftypes.DOUBLE, nil, nil, nil, "Identifies the daily established drop level value. Level 3 = 20% of Previous Close S&P 500 Value. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.nanoseconds = ProtoField.new("Nanoseconds", "siac.cts.output.cta.v2.11.b.nanoseconds", ftypes.UINT32, nil, nil, nil, "The Nanosecond Portion Of The Time Currently Rounded To The Nearest Microsecond")
omi_siac_cts_output_cta_v2_11_b.fields.number_of_extensions = ProtoField.new("Number Of Extensions", "siac.cts.output.cta.v2.11.b.numberofextensions", ftypes.UINT8, nil, nil, nil, "Identifies the number of manual or automatic extensions the applicable auction has received")
omi_siac_cts_output_cta_v2_11_b.fields.number_of_participants = ProtoField.new("Number Of Participants", "siac.cts.output.cta.v2.11.b.numberofparticipants", ftypes.UINT8, nil, nil, nil, "Represents the actual number of Participants for which an issue will be reported")
omi_siac_cts_output_cta_v2_11_b.fields.offer_index_value = ProtoField.new("Offer Index Value", "siac.cts.output.cta.v2.11.b.offerindexvalue", ftypes.DOUBLE, nil, nil, nil, "Represents the value of the index calculation formula using the current offer values of the component securities. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.open_price = ProtoField.new("Open Price", "siac.cts.output.cta.v2.11.b.openprice", ftypes.DOUBLE, nil, nil, nil, "Represents the first qualifying price paid for a security during the trading day. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.original_fractional_trade_volume = ProtoField.new("Original Fractional Trade Volume", "siac.cts.output.cta.v2.11.b.originalfractionaltradevolume", ftypes.DOUBLE, nil, nil, nil, "Original total number of shares which traded in a single transaction. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.original_participant_reference_number = ProtoField.new("Original Participant Reference Number", "siac.cts.output.cta.v2.11.b.originalparticipantreferencenumber", ftypes.INT64, nil, nil, nil, "Contains the Participant Reference Number of transaction to be corrected, cancelled or errored")
omi_siac_cts_output_cta_v2_11_b.fields.original_prior_day_trade_date_and_time_utc = ProtoField.new("Original Prior Day Trade Date and Time", "siac.cts.output.cta.v2.11.b.originalpriordaytradedateandtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The original prior day trade date and time")
omi_siac_cts_output_cta_v2_11_b.fields.original_prior_day_trade_date_and_time = ProtoField.new("Original Prior Day Trade Date and Time", "siac.cts.output.cta.v2.11.b.originalpriordaytradedateandtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The original prior day trade date and time")
omi_siac_cts_output_cta_v2_11_b.fields.original_sale_condition = ProtoField.new("Original Sale Condition", "siac.cts.output.cta.v2.11.b.originalsalecondition", ftypes.STRING, nil, nil, nil, "Original sale condition associated with a trade")
omi_siac_cts_output_cta_v2_11_b.fields.original_sellers_sale_days = ProtoField.new("Original Sellers Sale Days", "siac.cts.output.cta.v2.11.b.originalsellerssaledays", ftypes.UINT8, nil, nil, nil, "Original number of days that may elapse before delivery of the security")
omi_siac_cts_output_cta_v2_11_b.fields.original_short_sale_restriction_indicator = ProtoField.new("Original Short Sale Restriction Indicator", "siac.cts.output.cta.v2.11.b.originalshortsalerestrictionindicator", ftypes.STRING)
omi_siac_cts_output_cta_v2_11_b.fields.original_stop_stock_indicator = ProtoField.new("Original Stop Stock Indicator", "siac.cts.output.cta.v2.11.b.originalstopstockindicator", ftypes.STRING)
omi_siac_cts_output_cta_v2_11_b.fields.original_trade_price = ProtoField.new("Original Trade Price", "siac.cts.output.cta.v2.11.b.originaltradeprice", ftypes.DOUBLE, nil, nil, nil, "Original monetary value of an individual share of security. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.original_trade_through_exempt_indicator = ProtoField.new("Original Trade Through Exempt Indicator", "siac.cts.output.cta.v2.11.b.originaltradethroughexemptindicator", ftypes.STRING)
omi_siac_cts_output_cta_v2_11_b.fields.original_trade_volume = ProtoField.new("Original Trade Volume", "siac.cts.output.cta.v2.11.b.originaltradevolume", ftypes.UINT32, nil, nil, nil, "Original total number of shares which traded in a single transaction for an individual security")
omi_siac_cts_output_cta_v2_11_b.fields.participant = ProtoField.new("Participant", "siac.cts.output.cta.v2.11.b.participant", ftypes.STRING, nil, nil, nil, "Active Participants")
omi_siac_cts_output_cta_v2_11_b.fields.participant_fractional_total_volume = ProtoField.new("Participant Fractional Total Volume", "siac.cts.output.cta.v2.11.b.participantfractionaltotalvolume", ftypes.DOUBLE, nil, nil, nil, "Participant total volume of shares traded. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.participant_high_price = ProtoField.new("Participant High Price", "siac.cts.output.cta.v2.11.b.participanthighprice", ftypes.DOUBLE, nil, nil, nil, "Participant highest price paid during the trading day. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.participant_id = ProtoField.new("Participant Id", "siac.cts.output.cta.v2.11.b.participantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant or Processor that initiated the message")
omi_siac_cts_output_cta_v2_11_b.fields.participant_last_price = ProtoField.new("Participant Last Price", "siac.cts.output.cta.v2.11.b.participantlastprice", ftypes.DOUBLE, nil, nil, nil, "Participant last price. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.participant_low_price = ProtoField.new("Participant Low Price", "siac.cts.output.cta.v2.11.b.participantlowprice", ftypes.DOUBLE, nil, nil, nil, "Participant lowest price paid during the trading day. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.participant_open_high_low_last_indicator = ProtoField.new("Participant Open High Low Last Indicator", "siac.cts.output.cta.v2.11.b.participantopenhighlowlastindicator", ftypes.STRING, nil, nil, nil, "Identifies the Participant Open/High/Low/Last applicable to the transaction")
omi_siac_cts_output_cta_v2_11_b.fields.participant_open_price = ProtoField.new("Participant Open Price", "siac.cts.output.cta.v2.11.b.participantopenprice", ftypes.DOUBLE, nil, nil, nil, "Participant first qualifying price paid during the trading day. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.participant_previous_close_price_date_utc = ProtoField.new("Participant Previous Close Price Date", "siac.cts.output.cta.v2.11.b.participantpreviousclosepricedate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Participant date the security last traded. Represented in seconds since Epoch")
omi_siac_cts_output_cta_v2_11_b.fields.participant_previous_close_price_date = ProtoField.new("Participant Previous Close Price Date", "siac.cts.output.cta.v2.11.b.participantpreviousclosepricedate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Participant date the security last traded. Represented in seconds since Epoch")
omi_siac_cts_output_cta_v2_11_b.fields.participant_reference_number = ProtoField.new("Participant Reference Number", "siac.cts.output.cta.v2.11.b.participantreferencenumber", ftypes.INT64, nil, nil, nil, "Contains the Participant Reference Number")
omi_siac_cts_output_cta_v2_11_b.fields.participant_tick = ProtoField.new("Participant Tick", "siac.cts.output.cta.v2.11.b.participanttick", ftypes.STRING, nil, nil, nil, "Participant tick direction")
omi_siac_cts_output_cta_v2_11_b.fields.participant_total_volume = ProtoField.new("Participant Total Volume", "siac.cts.output.cta.v2.11.b.participanttotalvolume", ftypes.UINT32, nil, nil, nil, "Contains the Participant Total Volume of shares traded for a security at the time of the trade correction or cancel/error")
omi_siac_cts_output_cta_v2_11_b.fields.previous_close_price = ProtoField.new("Previous Close Price", "siac.cts.output.cta.v2.11.b.previouscloseprice", ftypes.DOUBLE, nil, nil, nil, "Represents the last qualifying price paid for a security during the trading day. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.previous_close_price_date_utc = ProtoField.new("Previous Close Price Date", "siac.cts.output.cta.v2.11.b.previousclosepricedate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Represents the date the security last traded. Represented in seconds since Epoch")
omi_siac_cts_output_cta_v2_11_b.fields.previous_close_price_date = ProtoField.new("Previous Close Price Date", "siac.cts.output.cta.v2.11.b.previousclosepricedate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Represents the date the security last traded. Represented in seconds since Epoch")
omi_siac_cts_output_cta_v2_11_b.fields.primary_listing_market_participant_id = ProtoField.new("Primary Listing Market Participant Id", "siac.cts.output.cta.v2.11.b.primarylistingmarketparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Primary Listing Market of the security symbol")
omi_siac_cts_output_cta_v2_11_b.fields.primary_listing_market_previous_closing_price = ProtoField.new("Primary Listing Market Previous Closing Price", "siac.cts.output.cta.v2.11.b.primarylistingmarketpreviousclosingprice", ftypes.DOUBLE, nil, nil, nil, "Represents the previous closing price for the primary listing market. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.prior_day_message = ProtoField.new("Prior Day Message", "siac.cts.output.cta.v2.11.b.priordaymessage", ftypes.STRING, nil, nil, nil, "Prior Day Category Prior Day Messages Are Used To Report Cta Eligible Equity Local Issue Or Bond Trades Corrections Cancels Or Errors For Transactions That Occurred Earlier Than The Current Trading Day And Had Not Been Reported")
omi_siac_cts_output_cta_v2_11_b.fields.prior_day_message_type = ProtoField.new("Prior Day Message Type", "siac.cts.output.cta.v2.11.b.priordaymessagetype", ftypes.STRING, nil, nil, nil, "Identifies the type of Prior Day message")
omi_siac_cts_output_cta_v2_11_b.fields.prior_day_trade_date_and_time_utc = ProtoField.new("Prior Day Trade Date and Time", "siac.cts.output.cta.v2.11.b.priordaytradedateandtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The date and time the prior day trade was executed")
omi_siac_cts_output_cta_v2_11_b.fields.prior_day_trade_date_and_time = ProtoField.new("Prior Day Trade Date and Time", "siac.cts.output.cta.v2.11.b.priordaytradedateandtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The date and time the prior day trade was executed")
omi_siac_cts_output_cta_v2_11_b.fields.prior_security_symbol = ProtoField.new("Prior Security Symbol", "siac.cts.output.cta.v2.11.b.priorsecuritysymbol", ftypes.STRING, nil, nil, nil, "Contains the prior Security Symbol")
omi_siac_cts_output_cta_v2_11_b.fields.reserved = ProtoField.new("Reserved", "siac.cts.output.cta.v2.11.b.reserved", ftypes.BYTES, nil, nil, nil, "Space-filled. Field is reserved for future use")
omi_siac_cts_output_cta_v2_11_b.fields.reserved_128 = ProtoField.new("Reserved 128", "siac.cts.output.cta.v2.11.b.reserved128", ftypes.BYTES, nil, nil, nil, "Space-filled. Field is reserved for future use")
omi_siac_cts_output_cta_v2_11_b.fields.reserved_62 = ProtoField.new("Reserved 62", "siac.cts.output.cta.v2.11.b.reserved62", ftypes.BYTES, nil, nil, nil, "Space-filled. Field is reserved for future use")
omi_siac_cts_output_cta_v2_11_b.fields.retransmission_indicator = ProtoField.new("Retransmission Indicator", "siac.cts.output.cta.v2.11.b.retransmissionindicator", ftypes.STRING)
omi_siac_cts_output_cta_v2_11_b.fields.round_lot_size = ProtoField.new("Round Lot Size", "siac.cts.output.cta.v2.11.b.roundlotsize", ftypes.UINT16, nil, nil, nil, "Round-lot size for a symbol can consist of 1, 10, 40 or 100 shares")
omi_siac_cts_output_cta_v2_11_b.fields.sale_condition_1 = ProtoField.new("Sale Condition 1", "siac.cts.output.cta.v2.11.b.salecondition1", ftypes.STRING, nil, nil, nil, "Denotes the sale condition associated with a trade")
omi_siac_cts_output_cta_v2_11_b.fields.sale_condition_4 = ProtoField.new("Sale Condition 4", "siac.cts.output.cta.v2.11.b.salecondition4", ftypes.STRING)
omi_siac_cts_output_cta_v2_11_b.fields.sale_condition_category = ProtoField.new("Sale Condition Category", "siac.cts.output.cta.v2.11.b.saleconditioncategory", ftypes.STRING, nil, nil, nil, "In the Short Trade format, identifies the Sale Condition Category level associated with a trade")
omi_siac_cts_output_cta_v2_11_b.fields.second_reserved = ProtoField.new("Second Reserved", "siac.cts.output.cta.v2.11.b.secondreserved", ftypes.BYTES, nil, nil, nil, "Space-filled. Field is reserved for future use")
omi_siac_cts_output_cta_v2_11_b.fields.seconds_utc = ProtoField.new("Seconds", "siac.cts.output.cta.v2.11.b.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Contains The Number Seconds From Epoch 111970000000 Utc")
omi_siac_cts_output_cta_v2_11_b.fields.seconds = ProtoField.new("Seconds", "siac.cts.output.cta.v2.11.b.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Contains The Number Seconds From Epoch 111970000000 Utc")
omi_siac_cts_output_cta_v2_11_b.fields.security_status = ProtoField.new("Security Status", "siac.cts.output.cta.v2.11.b.securitystatus", ftypes.STRING, nil, nil, nil, "Identifies the trading status applicable to the transaction")
omi_siac_cts_output_cta_v2_11_b.fields.security_symbol = ProtoField.new("Security Symbol", "siac.cts.output.cta.v2.11.b.securitysymbol", ftypes.STRING, nil, nil, nil, "Identifies the Security Symbol. Left justified, space-filled")
omi_siac_cts_output_cta_v2_11_b.fields.security_symbol_5 = ProtoField.new("Security Symbol 5", "siac.cts.output.cta.v2.11.b.securitysymbol5", ftypes.STRING, nil, nil, nil, "Identifies the Security Symbol. Left justified, space-filled")
omi_siac_cts_output_cta_v2_11_b.fields.sell_volume = ProtoField.new("Sell Volume", "siac.cts.output.cta.v2.11.b.sellvolume", ftypes.UINT32, nil, nil, nil, "Represents the reported imbalance of sell orders without matching buy orders for the security for a Participant")
omi_siac_cts_output_cta_v2_11_b.fields.sellers_sale_days = ProtoField.new("Sellers Sale Days", "siac.cts.output.cta.v2.11.b.sellerssaledays", ftypes.UINT8, nil, nil, nil, "Specifies the number of days that may elapse before delivery of the security. Allowed values 2 through 60 days")
omi_siac_cts_output_cta_v2_11_b.fields.short_sale_restriction_indicator = ProtoField.new("Short Sale Restriction Indicator", "siac.cts.output.cta.v2.11.b.shortsalerestrictionindicator", ftypes.STRING, nil, nil, nil, "Identifies whether or not a Short Sale Restriction is in effect for a security")
omi_siac_cts_output_cta_v2_11_b.fields.sip_block_timestamp_utc = ProtoField.new("SIP Block Timestamp", "siac.cts.output.cta.v2.11.b.sipblocktimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Cta packet timestamp")
omi_siac_cts_output_cta_v2_11_b.fields.sip_block_timestamp = ProtoField.new("SIP Block Timestamp", "siac.cts.output.cta.v2.11.b.sipblocktimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Cta packet timestamp")
omi_siac_cts_output_cta_v2_11_b.fields.stop_stock_indicator = ProtoField.new("Stop Stock Indicator", "siac.cts.output.cta.v2.11.b.stopstockindicator", ftypes.STRING, nil, nil, nil, "Identifies whether the transaction constituted a stopped order")
omi_siac_cts_output_cta_v2_11_b.fields.summary_message = ProtoField.new("Summary Message", "siac.cts.output.cta.v2.11.b.summarymessage", ftypes.STRING, nil, nil, nil, "Summary Category Summary Messages Are Used To Provide Cta Eligible Equity Local Issue And Bond Summary Information By Security")
omi_siac_cts_output_cta_v2_11_b.fields.summary_message_type = ProtoField.new("Summary Message Type", "siac.cts.output.cta.v2.11.b.summarymessagetype", ftypes.STRING, nil, nil, nil, "Identifies the type of Summary message")
omi_siac_cts_output_cta_v2_11_b.fields.summary_participant_id = ProtoField.new("Summary Participant Id", "siac.cts.output.cta.v2.11.b.summaryparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant whose summary information is provided")
omi_siac_cts_output_cta_v2_11_b.fields.test = ProtoField.new("Test", "siac.cts.output.cta.v2.11.b.test", ftypes.STRING, nil, nil, nil, "Identifies whether the security symbol is a test symbol")
omi_siac_cts_output_cta_v2_11_b.fields.tick = ProtoField.new("Tick", "siac.cts.output.cta.v2.11.b.tick", ftypes.STRING, nil, nil, nil, "Represents for a Participant the upward, downward or unchanged price movement in a security's trades")
omi_siac_cts_output_cta_v2_11_b.fields.timestamp_1_utc = ProtoField.new("Timestamp 1", "siac.cts.output.cta.v2.11.b.timestamp1.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_siac_cts_output_cta_v2_11_b.fields.timestamp_1 = ProtoField.new("Timestamp 1", "siac.cts.output.cta.v2.11.b.timestamp1", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_siac_cts_output_cta_v2_11_b.fields.timestamp_2_utc = ProtoField.new("Timestamp 2", "siac.cts.output.cta.v2.11.b.timestamp2.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_siac_cts_output_cta_v2_11_b.fields.timestamp_2 = ProtoField.new("Timestamp 2", "siac.cts.output.cta.v2.11.b.timestamp2", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_siac_cts_output_cta_v2_11_b.fields.total_trades = ProtoField.new("Total Trades", "siac.cts.output.cta.v2.11.b.totaltrades", ftypes.UINT32, nil, nil, nil, "Contains the total number of trade transactions executed from a Market Center")
omi_siac_cts_output_cta_v2_11_b.fields.total_volume = ProtoField.new("Total Volume", "siac.cts.output.cta.v2.11.b.totalvolume", ftypes.UINT64, nil, nil, nil, "Contains Total Volume of shares traded in a security either on a Consolidated or an individual Participant basis at the time it is disseminated")
omi_siac_cts_output_cta_v2_11_b.fields.trade_message = ProtoField.new("Trade Message", "siac.cts.output.cta.v2.11.b.trademessage", ftypes.STRING, nil, nil, nil, "Trade Category Trade Messages Are Used To Report Cta Eligible Equity Local Issue Or Bond Information")
omi_siac_cts_output_cta_v2_11_b.fields.trade_message_type = ProtoField.new("Trade Message Type", "siac.cts.output.cta.v2.11.b.trademessagetype", ftypes.STRING, nil, nil, nil, "Identifies the type of Trade message")
omi_siac_cts_output_cta_v2_11_b.fields.trade_price = ProtoField.new("Trade Price", "siac.cts.output.cta.v2.11.b.tradeprice", ftypes.DOUBLE, nil, nil, nil, "Represents the monetary value of an individual share of security at the time of the trade. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.trade_price_2 = ProtoField.new("Trade Price 2", "siac.cts.output.cta.v2.11.b.tradeprice2", ftypes.DOUBLE, nil, nil, nil, "Represents the monetary value of an individual share of security at the time of the trade. Has implied 2 decimal places")
omi_siac_cts_output_cta_v2_11_b.fields.trade_reporting_facility_id = ProtoField.new("Trade Reporting Facility Id", "siac.cts.output.cta.v2.11.b.tradereportingfacilityid", ftypes.STRING, nil, nil, nil, "Identifies the Participant with whom a Trade Reporting Facility (TRF) has been formed. Space-filled")
omi_siac_cts_output_cta_v2_11_b.fields.trade_through_exempt_indicator = ProtoField.new("Trade Through Exempt Indicator", "siac.cts.output.cta.v2.11.b.tradethroughexemptindicator", ftypes.STRING, nil, nil, nil, "Denotes whether or not a trade is exempt (Rule 611)")
omi_siac_cts_output_cta_v2_11_b.fields.trade_total_volume = ProtoField.new("Trade Total Volume", "siac.cts.output.cta.v2.11.b.tradetotalvolume", ftypes.UINT64, nil, nil, nil, "Contains the total number of shares traded for an individual security")
omi_siac_cts_output_cta_v2_11_b.fields.trade_volume = ProtoField.new("Trade Volume", "siac.cts.output.cta.v2.11.b.tradevolume", ftypes.UINT32, nil, nil, nil, "Contains the total number of shares traded in a single transaction for an individual security")
omi_siac_cts_output_cta_v2_11_b.fields.trade_volume_2 = ProtoField.new("Trade Volume 2", "siac.cts.output.cta.v2.11.b.tradevolume2", ftypes.UINT16, nil, nil, nil, "Contains the total number of shares traded in a single transaction for an individual security (short form)")
omi_siac_cts_output_cta_v2_11_b.fields.transaction_id = ProtoField.new("Transaction Id", "siac.cts.output.cta.v2.11.b.transactionid", ftypes.UINT32, nil, nil, nil, "Identifies the transaction")
omi_siac_cts_output_cta_v2_11_b.fields.version = ProtoField.new("Version", "siac.cts.output.cta.v2.11.b.version", ftypes.UINT8, nil, nil, nil, "Designates The Cta Binary Version")

-- Siac Cts Output Cta 2.11.b Framing
omi_siac_cts_output_cta_v2_11_b.fields.block_header = ProtoField.new("Block Header", "siac.cts.output.cta.v2.11.b.blockheader", ftypes.STRING, nil, nil, nil, "Cta Output packet header")
omi_siac_cts_output_cta_v2_11_b.fields.message = ProtoField.new("Message", "siac.cts.output.cta.v2.11.b.message", ftypes.STRING, nil, nil, nil, "Repeating message block")
omi_siac_cts_output_cta_v2_11_b.fields.packet = ProtoField.new("Packet", "siac.cts.output.cta.v2.11.b.packet", ftypes.STRING, nil, nil, nil, "Cta Udp Packet")

-- Siac Cts Output 2.11.b Application Messages
omi_siac_cts_output_cta_v2_11_b.fields.approximate_adjusted_volume_market_center_message = ProtoField.new("Approximate Adjusted Volume Market Center Message", "siac.cts.output.cta.v2.11.b.approximateadjustedvolumemarketcentermessage", ftypes.STRING, nil, nil, nil, "Used to report the volume of adjusted trading activity for each Participant. To be descoped when Fractional Trade Volume publication is activated")
omi_siac_cts_output_cta_v2_11_b.fields.approximate_trades_and_total_dollar_value_message = ProtoField.new("Approximate Trades And Total Dollar Value Message", "siac.cts.output.cta.v2.11.b.approximatetradesandtotaldollarvaluemessage", ftypes.STRING, nil, nil, nil, "Allows a Participant to report the total trades and total dollar value of trades at their respective market centers")
omi_siac_cts_output_cta_v2_11_b.fields.auction_status_message = ProtoField.new("Auction Status Message", "siac.cts.output.cta.v2.11.b.auctionstatusmessage", ftypes.STRING, nil, nil, nil, "Used when a Participant in a CTA eligible security, Local Issue or a Bond requires Auction Information")
omi_siac_cts_output_cta_v2_11_b.fields.bid_and_offer_index_message = ProtoField.new("Bid And Offer Index Message", "siac.cts.output.cta.v2.11.b.bidandofferindexmessage", ftypes.STRING, nil, nil, nil, "The Bid and Offer Index message contains the index Bid and Offer index values")
omi_siac_cts_output_cta_v2_11_b.fields.consolidated_end_of_day_summary_message = ProtoField.new("Consolidated End Of Day Summary Message", "siac.cts.output.cta.v2.11.b.consolidatedendofdaysummarymessage", ftypes.STRING, nil, nil, nil, "Provides by security, the Consolidated High, Low, Last and Volume for CTA eligible Equity, Local Issues and Bonds. To be descoped when Fractional Trade Volume publication is activated")
omi_siac_cts_output_cta_v2_11_b.fields.consolidated_start_of_day_summary_message = ProtoField.new("Consolidated Start Of Day Summary Message", "siac.cts.output.cta.v2.11.b.consolidatedstartofdaysummarymessage", ftypes.STRING, nil, nil, nil, "Provides, by security, consolidated previous close price and previous close price date information for CTA eligible Equity, Local Issues and Bonds")
omi_siac_cts_output_cta_v2_11_b.fields.crossing_session_summary_message = ProtoField.new("Crossing Session Summary Message", "siac.cts.output.cta.v2.11.b.crossingsessionsummarymessage", ftypes.STRING, nil, nil, nil, "Used to report the total volume and dollar value of trades transacted after the close of a Participant's regular session")
omi_siac_cts_output_cta_v2_11_b.fields.disaster_recovery_data_center_activation_message = ProtoField.new("Disaster Recovery Data Center Activation Message", "siac.cts.output.cta.v2.11.b.disasterrecoverydatacenteractivationmessage", ftypes.STRING, nil, nil, nil, "Signifies that the Consolidated Tape System has switched processing from the Primary Data Center to the Disaster Recovery Data Center")
omi_siac_cts_output_cta_v2_11_b.fields.end_of_day_message = ProtoField.new("End Of Day Message", "siac.cts.output.cta.v2.11.b.endofdaymessage", ftypes.STRING, nil, nil, nil, "Transmitted over the multicast lines to advise all Data Recipients that there are no further messages to be transmitted for the day")
omi_siac_cts_output_cta_v2_11_b.fields.end_of_end_of_day_summary_message = ProtoField.new("End Of End Of Day Summary Message", "siac.cts.output.cta.v2.11.b.endofendofdaysummarymessage", ftypes.STRING, nil, nil, nil, "Used to signal the end of Consolidated End of Day Summary and Participant End of Day Summary message iterations")
omi_siac_cts_output_cta_v2_11_b.fields.end_of_start_of_day_summary_message = ProtoField.new("End Of Start Of Day Summary Message", "siac.cts.output.cta.v2.11.b.endofstartofdaysummarymessage", ftypes.STRING, nil, nil, nil, "Used to signal the end of Start of Day Summary message iterations")
omi_siac_cts_output_cta_v2_11_b.fields.fractional_approximate_adjusted_volume_market_center_message = ProtoField.new("Fractional Approximate Adjusted Volume Market Center Message", "siac.cts.output.cta.v2.11.b.fractionalapproximateadjustedvolumemarketcentermessage", ftypes.STRING, nil, nil, nil, "Used to report the volume of adjusted trading activity for each Participant. Volume is represented as a fractional value")
omi_siac_cts_output_cta_v2_11_b.fields.fractional_consolidated_end_of_day_summary_message = ProtoField.new("Fractional Consolidated End Of Day Summary Message", "siac.cts.output.cta.v2.11.b.fractionalconsolidatedendofdaysummarymessage", ftypes.STRING, nil, nil, nil, "Provides by security, the Consolidated High, Low, Last and Volume for CTA eligible Equity, Local Issues and Bonds. Volume is represented as a fractional value")
omi_siac_cts_output_cta_v2_11_b.fields.fractional_long_trade_message = ProtoField.new("Fractional Long Trade Message", "siac.cts.output.cta.v2.11.b.fractionallongtrademessage", ftypes.STRING, nil, nil, nil, "Used to report trade information for CTA eligible Equity, Local Issue or Bonds. Volume is represented as a fractional value")
omi_siac_cts_output_cta_v2_11_b.fields.fractional_participant_end_of_day_summary_message = ProtoField.new("Fractional Participant End Of Day Summary Message", "siac.cts.output.cta.v2.11.b.fractionalparticipantendofdaysummarymessage", ftypes.STRING, nil, nil, nil, "Provides by security, the Participant Open, High, Low, Last, Volume and Tick information for CTA eligible securities, Local Issues and Bonds. Volume is represented as a fractional value")
omi_siac_cts_output_cta_v2_11_b.fields.fractional_prior_day_trade_cancel_error_message = ProtoField.new("Fractional Prior Day Trade Cancel Error Message", "siac.cts.output.cta.v2.11.b.fractionalpriordaytradecancelerrormessage", ftypes.STRING, nil, nil, nil, "Used to report the cancellation of a trade or error a trade that never took place but was reported, for transactions originally reported earlier than the current day. Volume is represented as a fractional value")
omi_siac_cts_output_cta_v2_11_b.fields.fractional_prior_day_trade_correction_message = ProtoField.new("Fractional Prior Day Trade Correction Message", "siac.cts.output.cta.v2.11.b.fractionalpriordaytradecorrectionmessage", ftypes.STRING, nil, nil, nil, "Used to correct a transaction originally reported on a trading day earlier than the current trading day. Volume is represented as a fractional value")
omi_siac_cts_output_cta_v2_11_b.fields.fractional_prior_day_trade_message = ProtoField.new("Fractional Prior Day Trade Message", "siac.cts.output.cta.v2.11.b.fractionalpriordaytrademessage", ftypes.STRING, nil, nil, nil, "Used to report a CTA Equity, Local Issue or Bond transaction which occurred earlier than the current trading day and was not reported. Volume is represented as a fractional value")
omi_siac_cts_output_cta_v2_11_b.fields.fractional_short_trade_message = ProtoField.new("Fractional Short Trade Message", "siac.cts.output.cta.v2.11.b.fractionalshorttrademessage", ftypes.STRING, nil, nil, nil, "Used to report trade information for CTA eligible Equity only. Volume is represented as a fractional value. Not published by CTS currently, message type is reserved for future use")
omi_siac_cts_output_cta_v2_11_b.fields.fractional_trade_cancel_error_message = ProtoField.new("Fractional Trade Cancel Error Message", "siac.cts.output.cta.v2.11.b.fractionaltradecancelerrormessage", ftypes.STRING, nil, nil, nil, "Used to cancel or error CTA eligible securities, Local Issues or Bond information. Volume is represented as a fractional value")
omi_siac_cts_output_cta_v2_11_b.fields.fractional_trade_correction_message = ProtoField.new("Fractional Trade Correction Message", "siac.cts.output.cta.v2.11.b.fractionaltradecorrectionmessage", ftypes.STRING, nil, nil, nil, "Used to correct CTA eligible Equity, Local Issue or Bond information. Volume is represented as a fractional value")
omi_siac_cts_output_cta_v2_11_b.fields.index_message = ProtoField.new("Index Message", "siac.cts.output.cta.v2.11.b.indexmessage", ftypes.STRING, nil, nil, nil, "The Index message contains the index and the index value")
omi_siac_cts_output_cta_v2_11_b.fields.line_integrity_message = ProtoField.new("Line Integrity Message", "siac.cts.output.cta.v2.11.b.lineintegritymessage", ftypes.STRING, nil, nil, nil, "Transmitted over the multicast lines at frequent intervals to verify continued integrity of multicast transmission")
omi_siac_cts_output_cta_v2_11_b.fields.long_trade_message = ProtoField.new("Long Trade Message", "siac.cts.output.cta.v2.11.b.longtrademessage", ftypes.STRING, nil, nil, nil, "Used to report trade information for CTA eligible Equity, Local Issue or Bonds. To be descoped when Fractional Trade Volume publication is activated")
omi_siac_cts_output_cta_v2_11_b.fields.market_wide_circuit_breaker_decline_level_status_message = ProtoField.new("Market Wide Circuit Breaker Decline Level Status Message", "siac.cts.output.cta.v2.11.b.marketwidecircuitbreakerdeclinelevelstatusmessage", ftypes.STRING, nil, nil, nil, "Reports the calculated Level 1, Level 2 and Level 3 threshold values for the current trading day necessary to trigger a circuit breaker")
omi_siac_cts_output_cta_v2_11_b.fields.market_wide_circuit_breaker_status_message = ProtoField.new("Market Wide Circuit Breaker Status Message", "siac.cts.output.cta.v2.11.b.marketwidecircuitbreakerstatusmessage", ftypes.STRING, nil, nil, nil, "Reports the Market-Wide Circuit Breaker threshold Level that has been breached")
omi_siac_cts_output_cta_v2_11_b.fields.participant_end_of_day_summary_message = ProtoField.new("Participant End Of Day Summary Message", "siac.cts.output.cta.v2.11.b.participantendofdaysummarymessage", ftypes.STRING, nil, nil, nil, "Provides by security, the Participant Open, High, Low, Last, Volume and Tick information for CTA eligible securities, Local Issues and Bonds. To be descoped when Fractional Trade Volume publication is activated")
omi_siac_cts_output_cta_v2_11_b.fields.participant_start_of_day_summary_message = ProtoField.new("Participant Start Of Day Summary Message", "siac.cts.output.cta.v2.11.b.participantstartofdaysummarymessage", ftypes.STRING, nil, nil, nil, "Provides, by security, Participant previous close price and previous close price date information for CTA eligible Equity, Local Issues and Bonds")
omi_siac_cts_output_cta_v2_11_b.fields.prior_day_trade_cancel_error_message = ProtoField.new("Prior Day Trade Cancel Error Message", "siac.cts.output.cta.v2.11.b.priordaytradecancelerrormessage", ftypes.STRING, nil, nil, nil, "Used to report the cancellation of a trade or error a trade that never took place but was reported, for transactions originally reported earlier than the current day. To be descoped when Fractional Trade Volume publication is activated")
omi_siac_cts_output_cta_v2_11_b.fields.prior_day_trade_correction_message = ProtoField.new("Prior Day Trade Correction Message", "siac.cts.output.cta.v2.11.b.priordaytradecorrectionmessage", ftypes.STRING, nil, nil, nil, "Used to correct a transaction originally reported on a trading day earlier than the current trading day. To be descoped when Fractional Trade Volume publication is activated")
omi_siac_cts_output_cta_v2_11_b.fields.prior_day_trade_message = ProtoField.new("Prior Day Trade Message", "siac.cts.output.cta.v2.11.b.priordaytrademessage", ftypes.STRING, nil, nil, nil, "Used to report a CTA Equity, Local Issue or Bond transaction which occurred earlier than the current trading day and was not reported. To be descoped when Fractional Trade Volume publication is activated")
omi_siac_cts_output_cta_v2_11_b.fields.reset_block_sequence_number_message = ProtoField.new("Reset Block Sequence Number Message", "siac.cts.output.cta.v2.11.b.resetblocksequencenumbermessage", ftypes.STRING, nil, nil, nil, "Transmitted when the Block Sequence Number on an output multicast line requires resetting")
omi_siac_cts_output_cta_v2_11_b.fields.short_trade_message = ProtoField.new("Short Trade Message", "siac.cts.output.cta.v2.11.b.shorttrademessage", ftypes.STRING, nil, nil, nil, "Used to report trade information for CTA eligible Equity only. To be descoped when Fractional Trade Volume publication is activated")
omi_siac_cts_output_cta_v2_11_b.fields.start_of_day_message = ProtoField.new("Start Of Day Message", "siac.cts.output.cta.v2.11.b.startofdaymessage", ftypes.STRING, nil, nil, nil, "Signals the start of normal data dissemination over the multicast lines")
omi_siac_cts_output_cta_v2_11_b.fields.start_of_end_of_day_summary_message = ProtoField.new("Start Of End Of Day Summary Message", "siac.cts.output.cta.v2.11.b.startofendofdaysummarymessage", ftypes.STRING, nil, nil, nil, "Used to signal the start of Consolidated End of Day Summary and Participant End of Day Summary message iterations")
omi_siac_cts_output_cta_v2_11_b.fields.start_of_start_of_day_summary_message = ProtoField.new("Start Of Start Of Day Summary Message", "siac.cts.output.cta.v2.11.b.startofstartofdaysummarymessage", ftypes.STRING, nil, nil, nil, "Used to signal the start of Start of Day Summary message iterations")
omi_siac_cts_output_cta_v2_11_b.fields.symbol_reference_data_message = ProtoField.new("Symbol Reference Data Message", "siac.cts.output.cta.v2.11.b.symbolreferencedatamessage", ftypes.STRING)
omi_siac_cts_output_cta_v2_11_b.fields.trade_cancel_error_message = ProtoField.new("Trade Cancel Error Message", "siac.cts.output.cta.v2.11.b.tradecancelerrormessage", ftypes.STRING, nil, nil, nil, "Used to cancel or error CTA eligible securities, Local Issues or Bond information. To be descoped when Fractional Trade Volume publication is activated")
omi_siac_cts_output_cta_v2_11_b.fields.trade_correction_message = ProtoField.new("Trade Correction Message", "siac.cts.output.cta.v2.11.b.tradecorrectionmessage", ftypes.STRING, nil, nil, nil, "Used to correct CTA eligible Equity, Local Issue or Bond information. To be descoped when Fractional Trade Volume publication is activated")
omi_siac_cts_output_cta_v2_11_b.fields.trading_status_message = ProtoField.new("Trading Status Message", "siac.cts.output.cta.v2.11.b.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "Transmitted when a Participant in a CTA eligible security, Local Issue or a Bond elects to notify CTS of a Trading Halt, a Trading Resume, a Price Indication or a Market Imbalance")

-- Siac Cts Output Cta 2.11.b Generated Fields
omi_siac_cts_output_cta_v2_11_b.fields.approximate_volume_participant_index = ProtoField.new("Approximate Volume Participant Index", "siac.cts.output.cta.v2.11.b.approximatevolumeparticipantindex", ftypes.UINT16)
omi_siac_cts_output_cta_v2_11_b.fields.message_index = ProtoField.new("Message Index", "siac.cts.output.cta.v2.11.b.messageindex", ftypes.UINT16)
omi_siac_cts_output_cta_v2_11_b.fields.participant_index = ProtoField.new("Participant Index", "siac.cts.output.cta.v2.11.b.participantindex", ftypes.UINT16)
omi_siac_cts_output_cta_v2_11_b.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "siac.cts.output.cta.v2.11.b.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_siac_cts_output_cta_v2_11_b.experts.undecoded = ProtoExpert.new("siac.cts.output.cta.v2.11.b.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_siac_cts_output_cta_v2_11_b.experts.trailing_bytes = ProtoExpert.new("siac.cts.output.cta.v2.11.b.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_siac_cts_output_cta_v2_11_b.experts.block_checksum_incorrect = ProtoExpert.new("siac.cts.output.cta.v2.11.b.blockchecksumincorrect", "Block Checksum incorrect: not the checksum of the bytes it covers", expert.group.CHECKSUM, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Siac Cts Output Cta 2.11.b Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
siac_cts_output_cta_v2_11_b.timestamp_format = 3

-- Checksums are verified only where the reader asks
siac_cts_output_cta_v2_11_b.verify_checksums = false


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Siac Cts Output Cta 2.11.b Element Dissection Options
show.structs = true
show.application_messages = true
show.repeating_groups = true
show.headers = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Siac Cts Output Cta 2.11.b Show Options
omi_siac_cts_output_cta_v2_11_b.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_siac_cts_output_cta_v2_11_b.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_siac_cts_output_cta_v2_11_b.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_siac_cts_output_cta_v2_11_b.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_siac_cts_output_cta_v2_11_b.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_siac_cts_output_cta_v2_11_b.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_siac_cts_output_cta_v2_11_b.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_siac_cts_output_cta_v2_11_b.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

omi_siac_cts_output_cta_v2_11_b.prefs.verify_checksums = Pref.bool("Verify Checksums", false, "Compute each checksum the protocol carries and compare it with the one sent. Off by default: a capture taken on the sending host often holds checksums filled in after it was captured")

-- Handle changed preferences
function omi_siac_cts_output_cta_v2_11_b.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_siac_cts_output_cta_v2_11_b.prefs.show_application_messages then
    show.application_messages = omi_siac_cts_output_cta_v2_11_b.prefs.show_application_messages
  end
  if show.headers ~= omi_siac_cts_output_cta_v2_11_b.prefs.show_headers then
    show.headers = omi_siac_cts_output_cta_v2_11_b.prefs.show_headers
  end
  if show.padding ~= omi_siac_cts_output_cta_v2_11_b.prefs.show_padding then
    show.padding = omi_siac_cts_output_cta_v2_11_b.prefs.show_padding
  end
  if show.repeating_groups ~= omi_siac_cts_output_cta_v2_11_b.prefs.show_repeating_groups then
    show.repeating_groups = omi_siac_cts_output_cta_v2_11_b.prefs.show_repeating_groups
  end
  if show.structs ~= omi_siac_cts_output_cta_v2_11_b.prefs.show_structs then
    show.structs = omi_siac_cts_output_cta_v2_11_b.prefs.show_structs
  end
  if show.indexes ~= omi_siac_cts_output_cta_v2_11_b.prefs.show_indexes then
    show.indexes = omi_siac_cts_output_cta_v2_11_b.prefs.show_indexes
  end
  if show.sequences ~= omi_siac_cts_output_cta_v2_11_b.prefs.show_sequences then
    show.sequences = omi_siac_cts_output_cta_v2_11_b.prefs.show_sequences
  end
  if siac_cts_output_cta_v2_11_b.timestamp_format ~= omi_siac_cts_output_cta_v2_11_b.prefs.timestamp_format then
    siac_cts_output_cta_v2_11_b.timestamp_format = omi_siac_cts_output_cta_v2_11_b.prefs.timestamp_format
  end
  if siac_cts_output_cta_v2_11_b.verify_checksums ~= omi_siac_cts_output_cta_v2_11_b.prefs.verify_checksums then
    siac_cts_output_cta_v2_11_b.verify_checksums = omi_siac_cts_output_cta_v2_11_b.prefs.verify_checksums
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
-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Siac Cts Output Cta 2.11.b Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Administrative Message Type: Identifies the type of Administrative message

siac_cts_output_cta_v2_11_b.administrative_message_type = {}

-- Size: Administrative Message Type
siac_cts_output_cta_v2_11_b.administrative_message_type.size = 1

-- Parse: Administrative Message Type
siac_cts_output_cta_v2_11_b.administrative_message_type.parse = TvbRange.string

-- Display: Administrative Message Type
siac_cts_output_cta_v2_11_b.administrative_message_type.labels = {
  ["A"] = "Administrative Message Type: Start Of End Of Day Summary (A)",
  ["B"] = "Administrative Message Type: End Of End Of Day Summary (B)",
  ["C"] = "Administrative Message Type: Start Of Start Of Day Summary (C)",
  ["D"] = "Administrative Message Type: End Of Start Of Day Summary (D)",
  ["S"] = "Administrative Message Type: Symbol Reference Data (S)",
}

siac_cts_output_cta_v2_11_b.administrative_message_type.display = function(value)
  return siac_cts_output_cta_v2_11_b.administrative_message_type.labels[value] or "Administrative Message Type: Unknown("..value..")"
end

-- Dissect: Administrative Message Type
siac_cts_output_cta_v2_11_b.administrative_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.administrative_message_type.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.administrative_message_type.parse(range)
  local display = siac_cts_output_cta_v2_11_b.administrative_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.administrative_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Lower Threshold Price: Represents the latest lower threshold price of the Auction
-- Collar. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.auction_collar_lower_threshold_price = {}

-- Size: Auction Collar Lower Threshold Price
siac_cts_output_cta_v2_11_b.auction_collar_lower_threshold_price.size = 8

-- Parse: Auction Collar Lower Threshold Price
siac_cts_output_cta_v2_11_b.auction_collar_lower_threshold_price.parse = TvbRange.uint64

-- Display: Auction Collar Lower Threshold Price
siac_cts_output_cta_v2_11_b.auction_collar_lower_threshold_price.display = function(value)
  return "Auction Collar Lower Threshold Price: "..value
end

-- Translate: Auction Collar Lower Threshold Price
siac_cts_output_cta_v2_11_b.auction_collar_lower_threshold_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Lower Threshold Price
siac_cts_output_cta_v2_11_b.auction_collar_lower_threshold_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.auction_collar_lower_threshold_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.auction_collar_lower_threshold_price.parse(range)
  local value = siac_cts_output_cta_v2_11_b.auction_collar_lower_threshold_price.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.auction_collar_lower_threshold_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.auction_collar_lower_threshold_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Reference Price: Represents the price used by the exchange to establish the
-- Auction Collar. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.auction_collar_reference_price = {}

-- Size: Auction Collar Reference Price
siac_cts_output_cta_v2_11_b.auction_collar_reference_price.size = 8

-- Parse: Auction Collar Reference Price
siac_cts_output_cta_v2_11_b.auction_collar_reference_price.parse = TvbRange.uint64

-- Display: Auction Collar Reference Price
siac_cts_output_cta_v2_11_b.auction_collar_reference_price.display = function(value)
  return "Auction Collar Reference Price: "..value
end

-- Translate: Auction Collar Reference Price
siac_cts_output_cta_v2_11_b.auction_collar_reference_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Reference Price
siac_cts_output_cta_v2_11_b.auction_collar_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.auction_collar_reference_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.auction_collar_reference_price.parse(range)
  local value = siac_cts_output_cta_v2_11_b.auction_collar_reference_price.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.auction_collar_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.auction_collar_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Upper Threshold Price: Represents the latest upper threshold price of the Auction
-- Collar. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.auction_collar_upper_threshold_price = {}

-- Size: Auction Collar Upper Threshold Price
siac_cts_output_cta_v2_11_b.auction_collar_upper_threshold_price.size = 8

-- Parse: Auction Collar Upper Threshold Price
siac_cts_output_cta_v2_11_b.auction_collar_upper_threshold_price.parse = TvbRange.uint64

-- Display: Auction Collar Upper Threshold Price
siac_cts_output_cta_v2_11_b.auction_collar_upper_threshold_price.display = function(value)
  return "Auction Collar Upper Threshold Price: "..value
end

-- Translate: Auction Collar Upper Threshold Price
siac_cts_output_cta_v2_11_b.auction_collar_upper_threshold_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Upper Threshold Price
siac_cts_output_cta_v2_11_b.auction_collar_upper_threshold_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.auction_collar_upper_threshold_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.auction_collar_upper_threshold_price.parse(range)
  local value = siac_cts_output_cta_v2_11_b.auction_collar_upper_threshold_price.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.auction_collar_upper_threshold_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.auction_collar_upper_threshold_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Index Value: Represents the value of the index's calculation formula using the current Bid
-- values of the component securities. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.bid_index_value = {}

-- Size: Bid Index Value
siac_cts_output_cta_v2_11_b.bid_index_value.size = 8

-- Parse: Bid Index Value
siac_cts_output_cta_v2_11_b.bid_index_value.parse = TvbRange.int64

-- Display: Bid Index Value
siac_cts_output_cta_v2_11_b.bid_index_value.display = function(value)
  return "Bid Index Value: "..value
end

-- Translate: Bid Index Value
siac_cts_output_cta_v2_11_b.bid_index_value.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Bid Index Value
siac_cts_output_cta_v2_11_b.bid_index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.bid_index_value.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.bid_index_value.parse(range)
  local value = siac_cts_output_cta_v2_11_b.bid_index_value.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.bid_index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.bid_index_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Checksum: Lower 16 Bits Of The 32 Bit Sum Of All Bytes In The Block Excluding The Block
-- Checksum Field

siac_cts_output_cta_v2_11_b.block_checksum = {}

-- Size: Block Checksum
siac_cts_output_cta_v2_11_b.block_checksum.size = 2

-- Parse: Block Checksum
siac_cts_output_cta_v2_11_b.block_checksum.parse = TvbRange.uint

-- Display: Block Checksum
siac_cts_output_cta_v2_11_b.block_checksum.display = function(value)
  return "Block Checksum: "..value
end

-- Dissect: Block Checksum
siac_cts_output_cta_v2_11_b.block_checksum.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.block_checksum.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.block_checksum.parse(range)
  local display = siac_cts_output_cta_v2_11_b.block_checksum.display(value, buffer, offset, packet, parent)

  local item = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.block_checksum, range, value, display)

  -- Verified only where the reader asks: the sum of the bytes covered, its own left out
  if siac_cts_output_cta_v2_11_b.verify_checksums then
    local start = offset - 18
    local computed = checksum_sum(buffer(start, buffer:len() - start), offset - start, length, 65536)

    if computed == nil then
      tree.append_text(item, " [unverified]")
    elseif computed == value then
      tree.append_text(item, " [correct]")
    else
      tree.append_text(item, " [incorrect, should be "..computed.."]")
      item:add_proto_expert_info(omi_siac_cts_output_cta_v2_11_b.experts.block_checksum_incorrect, "Block Checksum incorrect: "..value..", should be "..computed)
    end
  else
    tree.append_text(item, " [unverified]")
  end

  return offset + length, value
end

-- ***********************************************************************
-- Block Pad Byte

siac_cts_output_cta_v2_11_b.block_pad_byte = {}

-- Size: Block Pad Byte
siac_cts_output_cta_v2_11_b.block_pad_byte.size = 1

-- Parse: Block Pad Byte
siac_cts_output_cta_v2_11_b.block_pad_byte.parse = TvbRange.uint

-- Display: Block Pad Byte
siac_cts_output_cta_v2_11_b.block_pad_byte.display = function(value)
  return "Block Pad Byte: "..value
end

-- Dissect: Block Pad Byte
siac_cts_output_cta_v2_11_b.block_pad_byte.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.block_pad_byte.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.block_pad_byte.parse(range)
  local display = siac_cts_output_cta_v2_11_b.block_pad_byte.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.block_pad_byte, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Sequence Number: Packet Sequence Number

siac_cts_output_cta_v2_11_b.block_sequence_number = {}

-- Size: Block Sequence Number
siac_cts_output_cta_v2_11_b.block_sequence_number.size = 4

-- Parse: Block Sequence Number
siac_cts_output_cta_v2_11_b.block_sequence_number.parse = TvbRange.uint

-- Display: Block Sequence Number
siac_cts_output_cta_v2_11_b.block_sequence_number.display = function(value)
  return "Block Sequence Number: "..value
end

-- Dissect: Block Sequence Number
siac_cts_output_cta_v2_11_b.block_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.block_sequence_number.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.block_sequence_number.parse(range)
  local display = siac_cts_output_cta_v2_11_b.block_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.block_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Size: Size In Bytes Of Entire Transmission Block

siac_cts_output_cta_v2_11_b.block_size = {}

-- Size: Block Size
siac_cts_output_cta_v2_11_b.block_size.size = 2

-- Parse: Block Size
siac_cts_output_cta_v2_11_b.block_size.parse = TvbRange.uint

-- Display: Block Size
siac_cts_output_cta_v2_11_b.block_size.display = function(value)
  return "Block Size: "..value
end

-- Dissect: Block Size
siac_cts_output_cta_v2_11_b.block_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.block_size.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.block_size.parse(range)
  local display = siac_cts_output_cta_v2_11_b.block_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.block_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Volume: Represents the reported imbalance of buy orders without matching sell orders for the
-- security for a Participant

siac_cts_output_cta_v2_11_b.buy_volume = {}

-- Size: Buy Volume
siac_cts_output_cta_v2_11_b.buy_volume.size = 4

-- Parse: Buy Volume
siac_cts_output_cta_v2_11_b.buy_volume.parse = TvbRange.uint

-- Display: Buy Volume
siac_cts_output_cta_v2_11_b.buy_volume.display = function(value)
  return "Buy Volume: "..value
end

-- Dissect: Buy Volume
siac_cts_output_cta_v2_11_b.buy_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.buy_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.buy_volume.parse(range)
  local display = siac_cts_output_cta_v2_11_b.buy_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.buy_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Error Action: Denotes whether the referenced transaction is to be cancelled or errored

siac_cts_output_cta_v2_11_b.cancel_error_action = {}

-- Size: Cancel Error Action
siac_cts_output_cta_v2_11_b.cancel_error_action.size = 1

-- Parse: Cancel Error Action
siac_cts_output_cta_v2_11_b.cancel_error_action.parse = TvbRange.string

-- Display: Cancel Error Action
siac_cts_output_cta_v2_11_b.cancel_error_action.labels = {
  ["1"] = "Cancel Error Action: Cancel (1)",
  ["2"] = "Cancel Error Action: Error (2)",
}

siac_cts_output_cta_v2_11_b.cancel_error_action.display = function(value)
  return siac_cts_output_cta_v2_11_b.cancel_error_action.labels[value] or "Cancel Error Action: Unknown("..value..")"
end

-- Dissect: Cancel Error Action
siac_cts_output_cta_v2_11_b.cancel_error_action.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.cancel_error_action.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.cancel_error_action.parse(range)
  local display = siac_cts_output_cta_v2_11_b.cancel_error_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.cancel_error_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Category 1: Settlement Type

siac_cts_output_cta_v2_11_b.category_1 = {}

-- Size: Category 1
siac_cts_output_cta_v2_11_b.category_1.size = 1

-- Parse: Category 1
siac_cts_output_cta_v2_11_b.category_1.parse = TvbRange.string

-- Display: Category 1
siac_cts_output_cta_v2_11_b.category_1.display = function(value)
  if value == " " then
    return "Category 1: Regular Settlement (<whitespace>)"
  end
  if value == "C" then
    return "Category 1: Cash Trade Same Day Clearing (C)"
  end
  if value == "N" then
    return "Category 1: Reserved (N)"
  end
  if value == "R" then
    return "Category 1: Seller (R)"
  end

  return "Category 1: Unknown("..value..")"
end

-- Dissect: Category 1
siac_cts_output_cta_v2_11_b.category_1.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.category_1.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.category_1.parse(range)
  local display = siac_cts_output_cta_v2_11_b.category_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.category_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Category 2: Reason for Trade-Through Exemption / Other Reason

siac_cts_output_cta_v2_11_b.category_2 = {}

-- Size: Category 2
siac_cts_output_cta_v2_11_b.category_2.size = 1

-- Parse: Category 2
siac_cts_output_cta_v2_11_b.category_2.parse = TvbRange.string

-- Display: Category 2
siac_cts_output_cta_v2_11_b.category_2.display = function(value)
  if value == " " then
    return "Category 2: No Trade Through Exempt Reason (<whitespace>)"
  end
  if value == "F" then
    return "Category 2: Inter Market Sweep Order (F)"
  end
  if value == "O" then
    return "Category 2: Market Center Opening Trade (O)"
  end
  if value == "4" then
    return "Category 2: Derivatively Priced (4)"
  end
  if value == "5" then
    return "Category 2: Market Center Reopening Trade (5)"
  end
  if value == "6" then
    return "Category 2: Market Center Closing Trade (6)"
  end
  if value == "7" then
    return "Category 2: Qualified Contingent Trade (7)"
  end
  if value == "8" then
    return "Category 2: Reserved (8)"
  end
  if value == "9" then
    return "Category 2: Corrected Consolidated Close Price As Per Listing Market (9)"
  end

  return "Category 2: Unknown("..value..")"
end

-- Dissect: Category 2
siac_cts_output_cta_v2_11_b.category_2.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.category_2.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.category_2.parse(range)
  local display = siac_cts_output_cta_v2_11_b.category_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.category_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Category 3: Extended Hours / Sequence Type

siac_cts_output_cta_v2_11_b.category_3 = {}

-- Size: Category 3
siac_cts_output_cta_v2_11_b.category_3.size = 1

-- Parse: Category 3
siac_cts_output_cta_v2_11_b.category_3.parse = TvbRange.string

-- Display: Category 3
siac_cts_output_cta_v2_11_b.category_3.display = function(value)
  if value == " " then
    return "Category 3: Not Extended Hours Or Sold Out Of Sequence (<whitespace>)"
  end
  if value == "L" then
    return "Category 3: Sold Last Late Reporting (L)"
  end
  if value == "T" then
    return "Category 3: Extended Hours Trade (T)"
  end
  if value == "U" then
    return "Category 3: Extended Hours Sold Out Of Sequence (U)"
  end
  if value == "Z" then
    return "Category 3: Sold Out Of Sequence (Z)"
  end

  return "Category 3: Unknown("..value..")"
end

-- Dissect: Category 3
siac_cts_output_cta_v2_11_b.category_3.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.category_3.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.category_3.parse(range)
  local display = siac_cts_output_cta_v2_11_b.category_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.category_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Category 4: SRO Trade Detail

siac_cts_output_cta_v2_11_b.category_4 = {}

-- Size: Category 4
siac_cts_output_cta_v2_11_b.category_4.size = 1

-- Parse: Category 4
siac_cts_output_cta_v2_11_b.category_4.parse = TvbRange.string

-- Display: Category 4
siac_cts_output_cta_v2_11_b.category_4.display = function(value)
  if value == " " then
    return "Category 4: No Sro Required Trade Detail (<whitespace>)"
  end
  if value == "B" then
    return "Category 4: Average Price Trade (B)"
  end
  if value == "E" then
    return "Category 4: Automatic Execution (E)"
  end
  if value == "H" then
    return "Category 4: Price Variation Trade (H)"
  end
  if value == "I" then
    return "Category 4: Odd Lot Trade (I)"
  end
  if value == "K" then
    return "Category 4: Rule 127 Nyse Only Or Rule 155 Nyse American Only (K)"
  end
  if value == "M" then
    return "Category 4: Market Center Official Close (M)"
  end
  if value == "P" then
    return "Category 4: Prior Reference Price (P)"
  end
  if value == "Q" then
    return "Category 4: Market Center Official Open (Q)"
  end
  if value == "V" then
    return "Category 4: Contingent Trade (V)"
  end
  if value == "X" then
    return "Category 4: Cross Periodic Auction Trade (X)"
  end

  return "Category 4: Unknown("..value..")"
end

-- Dissect: Category 4
siac_cts_output_cta_v2_11_b.category_4.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.category_4.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.category_4.parse(range)
  local display = siac_cts_output_cta_v2_11_b.category_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.category_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated Closing Price: Represents the consolidated closing price. Has implied 6 decimal
-- places

siac_cts_output_cta_v2_11_b.consolidated_closing_price = {}

-- Size: Consolidated Closing Price
siac_cts_output_cta_v2_11_b.consolidated_closing_price.size = 8

-- Parse: Consolidated Closing Price
siac_cts_output_cta_v2_11_b.consolidated_closing_price.parse = TvbRange.uint64

-- Display: Consolidated Closing Price
siac_cts_output_cta_v2_11_b.consolidated_closing_price.display = function(value)
  return "Consolidated Closing Price: "..value
end

-- Translate: Consolidated Closing Price
siac_cts_output_cta_v2_11_b.consolidated_closing_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Consolidated Closing Price
siac_cts_output_cta_v2_11_b.consolidated_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.consolidated_closing_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.consolidated_closing_price.parse(range)
  local value = siac_cts_output_cta_v2_11_b.consolidated_closing_price.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.consolidated_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.consolidated_closing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated Fractional Total Volume: Consolidated total volume of shares traded. Has implied 6
-- decimal places

siac_cts_output_cta_v2_11_b.consolidated_fractional_total_volume = {}

-- Size: Consolidated Fractional Total Volume
siac_cts_output_cta_v2_11_b.consolidated_fractional_total_volume.size = 8

-- Parse: Consolidated Fractional Total Volume
siac_cts_output_cta_v2_11_b.consolidated_fractional_total_volume.parse = TvbRange.uint64

-- Display: Consolidated Fractional Total Volume
siac_cts_output_cta_v2_11_b.consolidated_fractional_total_volume.display = function(value)
  return "Consolidated Fractional Total Volume: "..value
end

-- Translate: Consolidated Fractional Total Volume
siac_cts_output_cta_v2_11_b.consolidated_fractional_total_volume.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Consolidated Fractional Total Volume
siac_cts_output_cta_v2_11_b.consolidated_fractional_total_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.consolidated_fractional_total_volume.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.consolidated_fractional_total_volume.parse(range)
  local value = siac_cts_output_cta_v2_11_b.consolidated_fractional_total_volume.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.consolidated_fractional_total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.consolidated_fractional_total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated High Low Last Indicator: Identifies the Consolidated High/Low/Last Price applicable
-- to the trade

siac_cts_output_cta_v2_11_b.consolidated_high_low_last_indicator = {}

-- Size: Consolidated High Low Last Indicator
siac_cts_output_cta_v2_11_b.consolidated_high_low_last_indicator.size = 1

-- Parse: Consolidated High Low Last Indicator
siac_cts_output_cta_v2_11_b.consolidated_high_low_last_indicator.parse = TvbRange.string

-- Display: Consolidated High Low Last Indicator
siac_cts_output_cta_v2_11_b.consolidated_high_low_last_indicator.labels = {
  ["A"] = "Consolidated High Low Last Indicator: None (A)",
  ["B"] = "Consolidated High Low Last Indicator: High (B)",
  ["C"] = "Consolidated High Low Last Indicator: Low (C)",
  ["D"] = "Consolidated High Low Last Indicator: Last (D)",
  ["E"] = "Consolidated High Low Last Indicator: High Last (E)",
  ["F"] = "Consolidated High Low Last Indicator: Low Last (F)",
  ["G"] = "Consolidated High Low Last Indicator: High Low Last (G)",
  ["H"] = "Consolidated High Low Last Indicator: High Low (H)",
}

siac_cts_output_cta_v2_11_b.consolidated_high_low_last_indicator.display = function(value)
  return siac_cts_output_cta_v2_11_b.consolidated_high_low_last_indicator.labels[value] or "Consolidated High Low Last Indicator: Unknown("..value..")"
end

-- Dissect: Consolidated High Low Last Indicator
siac_cts_output_cta_v2_11_b.consolidated_high_low_last_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.consolidated_high_low_last_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.consolidated_high_low_last_indicator.parse(range)
  local display = siac_cts_output_cta_v2_11_b.consolidated_high_low_last_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.consolidated_high_low_last_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated High Price: Consolidated highest price paid during the trading day. Has implied 6
-- decimal places

siac_cts_output_cta_v2_11_b.consolidated_high_price = {}

-- Size: Consolidated High Price
siac_cts_output_cta_v2_11_b.consolidated_high_price.size = 8

-- Parse: Consolidated High Price
siac_cts_output_cta_v2_11_b.consolidated_high_price.parse = TvbRange.uint64

-- Display: Consolidated High Price
siac_cts_output_cta_v2_11_b.consolidated_high_price.display = function(value)
  return "Consolidated High Price: "..value
end

-- Translate: Consolidated High Price
siac_cts_output_cta_v2_11_b.consolidated_high_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Consolidated High Price
siac_cts_output_cta_v2_11_b.consolidated_high_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.consolidated_high_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.consolidated_high_price.parse(range)
  local value = siac_cts_output_cta_v2_11_b.consolidated_high_price.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.consolidated_high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.consolidated_high_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated Last Participant Id

siac_cts_output_cta_v2_11_b.consolidated_last_participant_id = {}

-- Size: Consolidated Last Participant Id
siac_cts_output_cta_v2_11_b.consolidated_last_participant_id.size = 1

-- Parse: Consolidated Last Participant Id
siac_cts_output_cta_v2_11_b.consolidated_last_participant_id.parse = TvbRange.string

-- Display: Consolidated Last Participant Id
siac_cts_output_cta_v2_11_b.consolidated_last_participant_id.display = function(value)
  return "Consolidated Last Participant Id: "..value
end

-- Dissect: Consolidated Last Participant Id
siac_cts_output_cta_v2_11_b.consolidated_last_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.consolidated_last_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.consolidated_last_participant_id.parse(range)
  local display = siac_cts_output_cta_v2_11_b.consolidated_last_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.consolidated_last_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated Last Price: Consolidated last price. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.consolidated_last_price = {}

-- Size: Consolidated Last Price
siac_cts_output_cta_v2_11_b.consolidated_last_price.size = 8

-- Parse: Consolidated Last Price
siac_cts_output_cta_v2_11_b.consolidated_last_price.parse = TvbRange.uint64

-- Display: Consolidated Last Price
siac_cts_output_cta_v2_11_b.consolidated_last_price.display = function(value)
  return "Consolidated Last Price: "..value
end

-- Translate: Consolidated Last Price
siac_cts_output_cta_v2_11_b.consolidated_last_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Consolidated Last Price
siac_cts_output_cta_v2_11_b.consolidated_last_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.consolidated_last_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.consolidated_last_price.parse(range)
  local value = siac_cts_output_cta_v2_11_b.consolidated_last_price.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.consolidated_last_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.consolidated_last_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated Low Price: Consolidated lowest price paid during the trading day. Has implied 6
-- decimal places

siac_cts_output_cta_v2_11_b.consolidated_low_price = {}

-- Size: Consolidated Low Price
siac_cts_output_cta_v2_11_b.consolidated_low_price.size = 8

-- Parse: Consolidated Low Price
siac_cts_output_cta_v2_11_b.consolidated_low_price.parse = TvbRange.uint64

-- Display: Consolidated Low Price
siac_cts_output_cta_v2_11_b.consolidated_low_price.display = function(value)
  return "Consolidated Low Price: "..value
end

-- Translate: Consolidated Low Price
siac_cts_output_cta_v2_11_b.consolidated_low_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Consolidated Low Price
siac_cts_output_cta_v2_11_b.consolidated_low_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.consolidated_low_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.consolidated_low_price.parse(range)
  local value = siac_cts_output_cta_v2_11_b.consolidated_low_price.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.consolidated_low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.consolidated_low_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated Previous Close Price Date: Consolidated date the security last traded. Represented
-- in seconds since Epoch

siac_cts_output_cta_v2_11_b.consolidated_previous_close_price_date = {}

-- Size: Consolidated Previous Close Price Date
siac_cts_output_cta_v2_11_b.consolidated_previous_close_price_date.size = 4

-- Parse: Consolidated Previous Close Price Date
siac_cts_output_cta_v2_11_b.consolidated_previous_close_price_date.parse = TvbRange.uint

-- Dissect: Consolidated Previous Close Price Date
siac_cts_output_cta_v2_11_b.consolidated_previous_close_price_date.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.consolidated_previous_close_price_date.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.consolidated_previous_close_price_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_siac_cts_output_cta_v2_11_b.fields.consolidated_previous_close_price_date
  if siac_cts_output_cta_v2_11_b.timestamp_format == 3 then field = omi_siac_cts_output_cta_v2_11_b.fields.consolidated_previous_close_price_date_utc end

  if value == 0 then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Consolidated Previous Close Price Date: Not Provided")
    return offset + length, value
  end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated Tick: Consolidated tick direction

siac_cts_output_cta_v2_11_b.consolidated_tick = {}

-- Size: Consolidated Tick
siac_cts_output_cta_v2_11_b.consolidated_tick.size = 1

-- Parse: Consolidated Tick
siac_cts_output_cta_v2_11_b.consolidated_tick.parse = TvbRange.string

-- Display: Consolidated Tick
siac_cts_output_cta_v2_11_b.consolidated_tick.display = function(value)
  return "Consolidated Tick: "..value
end

-- Dissect: Consolidated Tick
siac_cts_output_cta_v2_11_b.consolidated_tick.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.consolidated_tick.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.consolidated_tick.parse(range)
  local display = siac_cts_output_cta_v2_11_b.consolidated_tick.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.consolidated_tick, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated Total Volume: Contains the Consolidated Total Volume of shares traded for a security
-- at the time of the trade correction or cancel/error

siac_cts_output_cta_v2_11_b.consolidated_total_volume = {}

-- Size: Consolidated Total Volume
siac_cts_output_cta_v2_11_b.consolidated_total_volume.size = 4

-- Parse: Consolidated Total Volume
siac_cts_output_cta_v2_11_b.consolidated_total_volume.parse = TvbRange.uint

-- Display: Consolidated Total Volume
siac_cts_output_cta_v2_11_b.consolidated_total_volume.display = function(value)
  return "Consolidated Total Volume: "..value
end

-- Dissect: Consolidated Total Volume
siac_cts_output_cta_v2_11_b.consolidated_total_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.consolidated_total_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.consolidated_total_volume.parse(range)
  local display = siac_cts_output_cta_v2_11_b.consolidated_total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.consolidated_total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Control Message Type: Identifies the type of Control message

siac_cts_output_cta_v2_11_b.control_message_type = {}

-- Size: Control Message Type
siac_cts_output_cta_v2_11_b.control_message_type.size = 1

-- Parse: Control Message Type
siac_cts_output_cta_v2_11_b.control_message_type.parse = TvbRange.string

-- Display: Control Message Type
siac_cts_output_cta_v2_11_b.control_message_type.labels = {
  ["A"] = "Control Message Type: Start Of Day (A)",
  ["L"] = "Control Message Type: Reset Block Sequence Number (L)",
  ["P"] = "Control Message Type: Disaster Recovery Data Center Activation (P)",
  ["T"] = "Control Message Type: Line Integrity (T)",
  ["Z"] = "Control Message Type: End Of Day (Z)",
}

siac_cts_output_cta_v2_11_b.control_message_type.display = function(value)
  return siac_cts_output_cta_v2_11_b.control_message_type.labels[value] or "Control Message Type: Unknown("..value..")"
end

-- Dissect: Control Message Type
siac_cts_output_cta_v2_11_b.control_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.control_message_type.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.control_message_type.parse(range)
  local display = siac_cts_output_cta_v2_11_b.control_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.control_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Fractional Trade Volume: Corrected total number of shares which traded in a single
-- transaction. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.corrected_fractional_trade_volume = {}

-- Size: Corrected Fractional Trade Volume
siac_cts_output_cta_v2_11_b.corrected_fractional_trade_volume.size = 8

-- Parse: Corrected Fractional Trade Volume
siac_cts_output_cta_v2_11_b.corrected_fractional_trade_volume.parse = TvbRange.uint64

-- Display: Corrected Fractional Trade Volume
siac_cts_output_cta_v2_11_b.corrected_fractional_trade_volume.display = function(value)
  return "Corrected Fractional Trade Volume: "..value
end

-- Translate: Corrected Fractional Trade Volume
siac_cts_output_cta_v2_11_b.corrected_fractional_trade_volume.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Corrected Fractional Trade Volume
siac_cts_output_cta_v2_11_b.corrected_fractional_trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.corrected_fractional_trade_volume.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.corrected_fractional_trade_volume.parse(range)
  local value = siac_cts_output_cta_v2_11_b.corrected_fractional_trade_volume.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.corrected_fractional_trade_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.corrected_fractional_trade_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Sale Condition: Corrected sale condition associated with a trade

siac_cts_output_cta_v2_11_b.corrected_sale_condition = {}

-- Size: Corrected Sale Condition
siac_cts_output_cta_v2_11_b.corrected_sale_condition.size = 4

-- Display: Corrected Sale Condition
siac_cts_output_cta_v2_11_b.corrected_sale_condition.display = function(value)
  return "Corrected Sale Condition: "..value
end

-- Dissect: Corrected Sale Condition
siac_cts_output_cta_v2_11_b.corrected_sale_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.corrected_sale_condition.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cts_output_cta_v2_11_b.corrected_sale_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.corrected_sale_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Sellers Sale Days: Corrected number of days that may elapse before delivery of the
-- security

siac_cts_output_cta_v2_11_b.corrected_sellers_sale_days = {}

-- Size: Corrected Sellers Sale Days
siac_cts_output_cta_v2_11_b.corrected_sellers_sale_days.size = 1

-- Parse: Corrected Sellers Sale Days
siac_cts_output_cta_v2_11_b.corrected_sellers_sale_days.parse = TvbRange.uint

-- Display: Corrected Sellers Sale Days
siac_cts_output_cta_v2_11_b.corrected_sellers_sale_days.display = function(value)
  return "Corrected Sellers Sale Days: "..value
end

-- Dissect: Corrected Sellers Sale Days
siac_cts_output_cta_v2_11_b.corrected_sellers_sale_days.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.corrected_sellers_sale_days.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.corrected_sellers_sale_days.parse(range)
  local display = siac_cts_output_cta_v2_11_b.corrected_sellers_sale_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.corrected_sellers_sale_days, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Short Sale Restriction Indicator

siac_cts_output_cta_v2_11_b.corrected_short_sale_restriction_indicator = {}

-- Size: Corrected Short Sale Restriction Indicator
siac_cts_output_cta_v2_11_b.corrected_short_sale_restriction_indicator.size = 1

-- Parse: Corrected Short Sale Restriction Indicator
siac_cts_output_cta_v2_11_b.corrected_short_sale_restriction_indicator.parse = TvbRange.string

-- Display: Corrected Short Sale Restriction Indicator
siac_cts_output_cta_v2_11_b.corrected_short_sale_restriction_indicator.display = function(value)
  return "Corrected Short Sale Restriction Indicator: "..value
end

-- Dissect: Corrected Short Sale Restriction Indicator
siac_cts_output_cta_v2_11_b.corrected_short_sale_restriction_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.corrected_short_sale_restriction_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.corrected_short_sale_restriction_indicator.parse(range)
  local display = siac_cts_output_cta_v2_11_b.corrected_short_sale_restriction_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.corrected_short_sale_restriction_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Stop Stock Indicator

siac_cts_output_cta_v2_11_b.corrected_stop_stock_indicator = {}

-- Size: Corrected Stop Stock Indicator
siac_cts_output_cta_v2_11_b.corrected_stop_stock_indicator.size = 1

-- Parse: Corrected Stop Stock Indicator
siac_cts_output_cta_v2_11_b.corrected_stop_stock_indicator.parse = TvbRange.string

-- Display: Corrected Stop Stock Indicator
siac_cts_output_cta_v2_11_b.corrected_stop_stock_indicator.display = function(value)
  return "Corrected Stop Stock Indicator: "..value
end

-- Dissect: Corrected Stop Stock Indicator
siac_cts_output_cta_v2_11_b.corrected_stop_stock_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.corrected_stop_stock_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.corrected_stop_stock_indicator.parse(range)
  local display = siac_cts_output_cta_v2_11_b.corrected_stop_stock_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.corrected_stop_stock_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Trade Price: Corrected monetary value of an individual share of security. Has implied 6
-- decimal places

siac_cts_output_cta_v2_11_b.corrected_trade_price = {}

-- Size: Corrected Trade Price
siac_cts_output_cta_v2_11_b.corrected_trade_price.size = 8

-- Parse: Corrected Trade Price
siac_cts_output_cta_v2_11_b.corrected_trade_price.parse = TvbRange.uint64

-- Display: Corrected Trade Price
siac_cts_output_cta_v2_11_b.corrected_trade_price.display = function(value)
  return "Corrected Trade Price: "..value
end

-- Translate: Corrected Trade Price
siac_cts_output_cta_v2_11_b.corrected_trade_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Corrected Trade Price
siac_cts_output_cta_v2_11_b.corrected_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.corrected_trade_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.corrected_trade_price.parse(range)
  local value = siac_cts_output_cta_v2_11_b.corrected_trade_price.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.corrected_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.corrected_trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Trade Through Exempt Indicator

siac_cts_output_cta_v2_11_b.corrected_trade_through_exempt_indicator = {}

-- Size: Corrected Trade Through Exempt Indicator
siac_cts_output_cta_v2_11_b.corrected_trade_through_exempt_indicator.size = 1

-- Parse: Corrected Trade Through Exempt Indicator
siac_cts_output_cta_v2_11_b.corrected_trade_through_exempt_indicator.parse = TvbRange.string

-- Display: Corrected Trade Through Exempt Indicator
siac_cts_output_cta_v2_11_b.corrected_trade_through_exempt_indicator.display = function(value)
  return "Corrected Trade Through Exempt Indicator: "..value
end

-- Dissect: Corrected Trade Through Exempt Indicator
siac_cts_output_cta_v2_11_b.corrected_trade_through_exempt_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.corrected_trade_through_exempt_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.corrected_trade_through_exempt_indicator.parse(range)
  local display = siac_cts_output_cta_v2_11_b.corrected_trade_through_exempt_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.corrected_trade_through_exempt_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Trade Volume: Corrected total number of shares which traded in a single transaction for
-- an individual security

siac_cts_output_cta_v2_11_b.corrected_trade_volume = {}

-- Size: Corrected Trade Volume
siac_cts_output_cta_v2_11_b.corrected_trade_volume.size = 4

-- Parse: Corrected Trade Volume
siac_cts_output_cta_v2_11_b.corrected_trade_volume.parse = TvbRange.uint

-- Display: Corrected Trade Volume
siac_cts_output_cta_v2_11_b.corrected_trade_volume.display = function(value)
  return "Corrected Trade Volume: "..value
end

-- Dissect: Corrected Trade Volume
siac_cts_output_cta_v2_11_b.corrected_trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.corrected_trade_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.corrected_trade_volume.parse(range)
  local display = siac_cts_output_cta_v2_11_b.corrected_trade_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.corrected_trade_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Crossing Session I Total Trades Volume: Contains the number of shares traded at the Participant's
-- close price and taking place after the close of a Participant's regular session

siac_cts_output_cta_v2_11_b.crossing_session_i_total_trades_volume = {}

-- Size: Crossing Session I Total Trades Volume
siac_cts_output_cta_v2_11_b.crossing_session_i_total_trades_volume.size = 8

-- Parse: Crossing Session I Total Trades Volume
siac_cts_output_cta_v2_11_b.crossing_session_i_total_trades_volume.parse = TvbRange.uint64

-- Display: Crossing Session I Total Trades Volume
siac_cts_output_cta_v2_11_b.crossing_session_i_total_trades_volume.display = function(value)
  return "Crossing Session I Total Trades Volume: "..value
end

-- Dissect: Crossing Session I Total Trades Volume
siac_cts_output_cta_v2_11_b.crossing_session_i_total_trades_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.crossing_session_i_total_trades_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.crossing_session_i_total_trades_volume.parse(range)
  local display = siac_cts_output_cta_v2_11_b.crossing_session_i_total_trades_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.crossing_session_i_total_trades_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Crossing Session Ii Dollar Value: Contains the Dollar Value traded after the close of a
-- Participant's regular session. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.crossing_session_ii_dollar_value = {}

-- Size: Crossing Session Ii Dollar Value
siac_cts_output_cta_v2_11_b.crossing_session_ii_dollar_value.size = 8

-- Parse: Crossing Session Ii Dollar Value
siac_cts_output_cta_v2_11_b.crossing_session_ii_dollar_value.parse = TvbRange.uint64

-- Display: Crossing Session Ii Dollar Value
siac_cts_output_cta_v2_11_b.crossing_session_ii_dollar_value.display = function(value)
  return "Crossing Session Ii Dollar Value: "..value
end

-- Translate: Crossing Session Ii Dollar Value
siac_cts_output_cta_v2_11_b.crossing_session_ii_dollar_value.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Crossing Session Ii Dollar Value
siac_cts_output_cta_v2_11_b.crossing_session_ii_dollar_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.crossing_session_ii_dollar_value.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.crossing_session_ii_dollar_value.parse(range)
  local value = siac_cts_output_cta_v2_11_b.crossing_session_ii_dollar_value.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.crossing_session_ii_dollar_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.crossing_session_ii_dollar_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Crossing Session Ii Total Trades Volume: Contains the number of shares traded after the close of
-- a Participant's regular session

siac_cts_output_cta_v2_11_b.crossing_session_ii_total_trades_volume = {}

-- Size: Crossing Session Ii Total Trades Volume
siac_cts_output_cta_v2_11_b.crossing_session_ii_total_trades_volume.size = 8

-- Parse: Crossing Session Ii Total Trades Volume
siac_cts_output_cta_v2_11_b.crossing_session_ii_total_trades_volume.parse = TvbRange.uint64

-- Display: Crossing Session Ii Total Trades Volume
siac_cts_output_cta_v2_11_b.crossing_session_ii_total_trades_volume.display = function(value)
  return "Crossing Session Ii Total Trades Volume: "..value
end

-- Dissect: Crossing Session Ii Total Trades Volume
siac_cts_output_cta_v2_11_b.crossing_session_ii_total_trades_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.crossing_session_ii_total_trades_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.crossing_session_ii_total_trades_volume.parse(range)
  local display = siac_cts_output_cta_v2_11_b.crossing_session_ii_total_trades_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.crossing_session_ii_total_trades_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Data Feed Indicator

siac_cts_output_cta_v2_11_b.data_feed_indicator = {}

-- Size: Data Feed Indicator
siac_cts_output_cta_v2_11_b.data_feed_indicator.size = 1

-- Parse: Data Feed Indicator
siac_cts_output_cta_v2_11_b.data_feed_indicator.parse = TvbRange.string

-- Display: Data Feed Indicator
siac_cts_output_cta_v2_11_b.data_feed_indicator.display = function(value)
  if value == "T" then
    return "Data Feed Indicator: Consolidated Tape System (T)"
  end

  return "Data Feed Indicator: Unknown("..value..")"
end

-- Dissect: Data Feed Indicator
siac_cts_output_cta_v2_11_b.data_feed_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.data_feed_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.data_feed_indicator.parse(range)
  local display = siac_cts_output_cta_v2_11_b.data_feed_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.data_feed_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dollar Value: Represents the total dollar worth of the daily trade transactions. Has implied 6
-- decimal places

siac_cts_output_cta_v2_11_b.dollar_value = {}

-- Size: Dollar Value
siac_cts_output_cta_v2_11_b.dollar_value.size = 8

-- Parse: Dollar Value
siac_cts_output_cta_v2_11_b.dollar_value.parse = TvbRange.uint64

-- Display: Dollar Value
siac_cts_output_cta_v2_11_b.dollar_value.display = function(value)
  return "Dollar Value: "..value
end

-- Translate: Dollar Value
siac_cts_output_cta_v2_11_b.dollar_value.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Dollar Value
siac_cts_output_cta_v2_11_b.dollar_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.dollar_value.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.dollar_value.parse(range)
  local value = siac_cts_output_cta_v2_11_b.dollar_value.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.dollar_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.dollar_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Status Indicator: Identifies the financial status of the security

siac_cts_output_cta_v2_11_b.financial_status_indicator = {}

-- Size: Financial Status Indicator
siac_cts_output_cta_v2_11_b.financial_status_indicator.size = 1

-- Parse: Financial Status Indicator
siac_cts_output_cta_v2_11_b.financial_status_indicator.parse = TvbRange.string

-- Display: Financial Status Indicator
siac_cts_output_cta_v2_11_b.financial_status_indicator.labels = {
  ["0"] = "Financial Status Indicator: Financial Status Not Applicable (0)",
  ["1"] = "Financial Status Indicator: Bankrupt (1)",
  ["2"] = "Financial Status Indicator: Below Continuing Listing Standards (2)",
  ["3"] = "Financial Status Indicator: Bankrupt Below Continuing Listing Standards (3)",
  ["4"] = "Financial Status Indicator: Late Filing (4)",
  ["5"] = "Financial Status Indicator: Bankrupt Late Filing (5)",
  ["6"] = "Financial Status Indicator: Below Continuing Listing Standards Late Filing (6)",
  ["7"] = "Financial Status Indicator: Bankrupt Below Continuing Listing Standards Late Filing (7)",
  ["8"] = "Financial Status Indicator: Creations Suspended For Exchange Traded Products (8)",
  ["9"] = "Financial Status Indicator: Redemptions Suspended For Exchange Traded Products (9)",
  ["A"] = "Financial Status Indicator: Liquidation For Exchange Traded Products (A)",
}

siac_cts_output_cta_v2_11_b.financial_status_indicator.display = function(value)
  return siac_cts_output_cta_v2_11_b.financial_status_indicator.labels[value] or "Financial Status Indicator: Unknown("..value..")"
end

-- Dissect: Financial Status Indicator
siac_cts_output_cta_v2_11_b.financial_status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.financial_status_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.financial_status_indicator.parse(range)
  local display = siac_cts_output_cta_v2_11_b.financial_status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.financial_status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fractional Total Volume: Contains Total Volume of shares traded in a security either on a
-- Consolidated or an individual Participant basis. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.fractional_total_volume = {}

-- Size: Fractional Total Volume
siac_cts_output_cta_v2_11_b.fractional_total_volume.size = 8

-- Parse: Fractional Total Volume
siac_cts_output_cta_v2_11_b.fractional_total_volume.parse = TvbRange.uint64

-- Display: Fractional Total Volume
siac_cts_output_cta_v2_11_b.fractional_total_volume.display = function(value)
  return "Fractional Total Volume: "..value
end

-- Translate: Fractional Total Volume
siac_cts_output_cta_v2_11_b.fractional_total_volume.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Fractional Total Volume
siac_cts_output_cta_v2_11_b.fractional_total_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.fractional_total_volume.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.fractional_total_volume.parse(range)
  local value = siac_cts_output_cta_v2_11_b.fractional_total_volume.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.fractional_total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.fractional_total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fractional Trade Total Volume: Contains the total number of shares traded for each Participant.
-- Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.fractional_trade_total_volume = {}

-- Size: Fractional Trade Total Volume
siac_cts_output_cta_v2_11_b.fractional_trade_total_volume.size = 8

-- Parse: Fractional Trade Total Volume
siac_cts_output_cta_v2_11_b.fractional_trade_total_volume.parse = TvbRange.uint64

-- Display: Fractional Trade Total Volume
siac_cts_output_cta_v2_11_b.fractional_trade_total_volume.display = function(value)
  return "Fractional Trade Total Volume: "..value
end

-- Translate: Fractional Trade Total Volume
siac_cts_output_cta_v2_11_b.fractional_trade_total_volume.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Fractional Trade Total Volume
siac_cts_output_cta_v2_11_b.fractional_trade_total_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.fractional_trade_total_volume.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.fractional_trade_total_volume.parse(range)
  local value = siac_cts_output_cta_v2_11_b.fractional_trade_total_volume.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.fractional_trade_total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.fractional_trade_total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fractional Trade Volume: Contains the total number of shares which traded in a single transaction
-- for an individual security. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.fractional_trade_volume = {}

-- Size: Fractional Trade Volume
siac_cts_output_cta_v2_11_b.fractional_trade_volume.size = 8

-- Parse: Fractional Trade Volume
siac_cts_output_cta_v2_11_b.fractional_trade_volume.parse = TvbRange.uint64

-- Display: Fractional Trade Volume
siac_cts_output_cta_v2_11_b.fractional_trade_volume.display = function(value)
  return "Fractional Trade Volume: "..value
end

-- Translate: Fractional Trade Volume
siac_cts_output_cta_v2_11_b.fractional_trade_volume.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Fractional Trade Volume
siac_cts_output_cta_v2_11_b.fractional_trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.fractional_trade_volume.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.fractional_trade_volume.parse(range)
  local value = siac_cts_output_cta_v2_11_b.fractional_trade_volume.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.fractional_trade_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.fractional_trade_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fractional Trade Volume 4: Contains the total number of shares which traded in a single
-- transaction for an individual security. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.fractional_trade_volume_4 = {}

-- Size: Fractional Trade Volume 4
siac_cts_output_cta_v2_11_b.fractional_trade_volume_4.size = 4

-- Parse: Fractional Trade Volume 4
siac_cts_output_cta_v2_11_b.fractional_trade_volume_4.parse = TvbRange.uint

-- Display: Fractional Trade Volume 4
siac_cts_output_cta_v2_11_b.fractional_trade_volume_4.display = function(value)
  return "Fractional Trade Volume 4: "..value
end

-- Translate: Fractional Trade Volume 4
siac_cts_output_cta_v2_11_b.fractional_trade_volume_4.translate = function(raw)
  return raw/1000000
end

-- Dissect: Fractional Trade Volume 4
siac_cts_output_cta_v2_11_b.fractional_trade_volume_4.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.fractional_trade_volume_4.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.fractional_trade_volume_4.parse(range)
  local value = siac_cts_output_cta_v2_11_b.fractional_trade_volume_4.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.fractional_trade_volume_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.fractional_trade_volume_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Halt Reason: Denotes the reason for the Trading Halt

siac_cts_output_cta_v2_11_b.halt_reason = {}

-- Size: Halt Reason
siac_cts_output_cta_v2_11_b.halt_reason.size = 1

-- Parse: Halt Reason
siac_cts_output_cta_v2_11_b.halt_reason.parse = TvbRange.string

-- Display: Halt Reason
siac_cts_output_cta_v2_11_b.halt_reason.display = function(value)
  if value == " " then
    return "Halt Reason: Halt Reason Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Halt Reason: Additional Information Requested (A)"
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
    return "Halt Reason: Etf Component Prices Not Available (F)"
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
    return "Halt Reason: Intraday Indicative Value Not Available (V)"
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
siac_cts_output_cta_v2_11_b.halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.halt_reason.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.halt_reason.parse(range)
  local display = siac_cts_output_cta_v2_11_b.halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.halt_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Held Trade Indicator: Reflects whether a held trade qualifies for the Participant or Consolidated
-- Last Price at the time it is disseminated

siac_cts_output_cta_v2_11_b.held_trade_indicator = {}

-- Size: Held Trade Indicator
siac_cts_output_cta_v2_11_b.held_trade_indicator.size = 1

-- Parse: Held Trade Indicator
siac_cts_output_cta_v2_11_b.held_trade_indicator.parse = TvbRange.string

-- Display: Held Trade Indicator
siac_cts_output_cta_v2_11_b.held_trade_indicator.display = function(value)
  if value == " " then
    return "Held Trade Indicator: Held Trade Indicator Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Held Trade Indicator: Held Trade Not A Last Sale For Participant Or Consolidated (A)"
  end
  if value == "B" then
    return "Held Trade Indicator: Held Trade Last Sale For Participant But Not Consolidated (B)"
  end
  if value == "C" then
    return "Held Trade Indicator: Held Trade Last Sale For Participant And Consolidated (C)"
  end

  return "Held Trade Indicator: Unknown("..value..")"
end

-- Dissect: Held Trade Indicator
siac_cts_output_cta_v2_11_b.held_trade_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.held_trade_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.held_trade_indicator.parse(range)
  local display = siac_cts_output_cta_v2_11_b.held_trade_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.held_trade_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Indication Price Upper Limit Price Band: Represents an approximation of what the high end
-- Offer price of a security's trading range may be, or the upper price band value for a security.
-- Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.high_indication_price_upper_limit_price_band = {}

-- Size: High Indication Price Upper Limit Price Band
siac_cts_output_cta_v2_11_b.high_indication_price_upper_limit_price_band.size = 8

-- Parse: High Indication Price Upper Limit Price Band
siac_cts_output_cta_v2_11_b.high_indication_price_upper_limit_price_band.parse = TvbRange.uint64

-- Display: High Indication Price Upper Limit Price Band
siac_cts_output_cta_v2_11_b.high_indication_price_upper_limit_price_band.display = function(value)
  return "High Indication Price Upper Limit Price Band: "..value
end

-- Translate: High Indication Price Upper Limit Price Band
siac_cts_output_cta_v2_11_b.high_indication_price_upper_limit_price_band.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: High Indication Price Upper Limit Price Band
siac_cts_output_cta_v2_11_b.high_indication_price_upper_limit_price_band.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.high_indication_price_upper_limit_price_band.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.high_indication_price_upper_limit_price_band.parse(range)
  local value = siac_cts_output_cta_v2_11_b.high_indication_price_upper_limit_price_band.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.high_indication_price_upper_limit_price_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.high_indication_price_upper_limit_price_band, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Price: Represents the highest price paid for a security during the trading day. Has implied
-- 6 decimal places

siac_cts_output_cta_v2_11_b.high_price = {}

-- Size: High Price
siac_cts_output_cta_v2_11_b.high_price.size = 8

-- Parse: High Price
siac_cts_output_cta_v2_11_b.high_price.parse = TvbRange.uint64

-- Display: High Price
siac_cts_output_cta_v2_11_b.high_price.display = function(value)
  return "High Price: "..value
end

-- Translate: High Price
siac_cts_output_cta_v2_11_b.high_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: High Price
siac_cts_output_cta_v2_11_b.high_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.high_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.high_price.parse(range)
  local value = siac_cts_output_cta_v2_11_b.high_price.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.high_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Symbol: Contains the Index symbol. Left justified, space-filled

siac_cts_output_cta_v2_11_b.index_symbol = {}

-- Size: Index Symbol
siac_cts_output_cta_v2_11_b.index_symbol.size = 11

-- Display: Index Symbol
siac_cts_output_cta_v2_11_b.index_symbol.display = function(value)
  return "Index Symbol: "..value
end

-- Dissect: Index Symbol
siac_cts_output_cta_v2_11_b.index_symbol.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.index_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cts_output_cta_v2_11_b.index_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.index_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Value: Represents a statistical composite that measures changes in the economy or in
-- financial markets. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.index_value = {}

-- Size: Index Value
siac_cts_output_cta_v2_11_b.index_value.size = 8

-- Parse: Index Value
siac_cts_output_cta_v2_11_b.index_value.parse = TvbRange.int64

-- Display: Index Value
siac_cts_output_cta_v2_11_b.index_value.display = function(value)
  return "Index Value: "..value
end

-- Translate: Index Value
siac_cts_output_cta_v2_11_b.index_value.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Index Value
siac_cts_output_cta_v2_11_b.index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.index_value.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.index_value.parse(range)
  local value = siac_cts_output_cta_v2_11_b.index_value.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.index_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indices Message Type: Identifies the type of Index message

siac_cts_output_cta_v2_11_b.indices_message_type = {}

-- Size: Indices Message Type
siac_cts_output_cta_v2_11_b.indices_message_type.size = 1

-- Parse: Indices Message Type
siac_cts_output_cta_v2_11_b.indices_message_type.parse = TvbRange.string

-- Display: Indices Message Type
siac_cts_output_cta_v2_11_b.indices_message_type.labels = {
  ["I"] = "Indices Message Type: Index Message (I)",
  ["Q"] = "Indices Message Type: Bid And Offer Index Message (Q)",
}

siac_cts_output_cta_v2_11_b.indices_message_type.display = function(value)
  return siac_cts_output_cta_v2_11_b.indices_message_type.labels[value] or "Indices Message Type: Unknown("..value..")"
end

-- Dissect: Indices Message Type
siac_cts_output_cta_v2_11_b.indices_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.indices_message_type.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.indices_message_type.parse(range)
  local display = siac_cts_output_cta_v2_11_b.indices_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.indices_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Type: Identifies the instrument type relevant to the trade

siac_cts_output_cta_v2_11_b.instrument_type = {}

-- Size: Instrument Type
siac_cts_output_cta_v2_11_b.instrument_type.size = 1

-- Parse: Instrument Type
siac_cts_output_cta_v2_11_b.instrument_type.parse = TvbRange.string

-- Display: Instrument Type
siac_cts_output_cta_v2_11_b.instrument_type.labels = {
  ["0"] = "Instrument Type: Cta Eligible Equity (0)",
  ["1"] = "Instrument Type: Local Issue (1)",
  ["2"] = "Instrument Type: Corporate Bond (2)",
  ["3"] = "Instrument Type: Government Bond (3)",
}

siac_cts_output_cta_v2_11_b.instrument_type.display = function(value)
  return siac_cts_output_cta_v2_11_b.instrument_type.labels[value] or "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
siac_cts_output_cta_v2_11_b.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.instrument_type.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.instrument_type.parse(range)
  local display = siac_cts_output_cta_v2_11_b.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.instrument_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo: Identifies whether the security symbol is an IPO

siac_cts_output_cta_v2_11_b.ipo = {}

-- Size: Ipo
siac_cts_output_cta_v2_11_b.ipo.size = 1

-- Parse: Ipo
siac_cts_output_cta_v2_11_b.ipo.parse = TvbRange.string

-- Display: Ipo
siac_cts_output_cta_v2_11_b.ipo.labels = {
  ["0"] = "Ipo: Not An Ipo Symbol (0)",
  ["1"] = "Ipo: Ipo Symbol (1)",
}

siac_cts_output_cta_v2_11_b.ipo.display = function(value)
  return siac_cts_output_cta_v2_11_b.ipo.labels[value] or "Ipo: Unknown("..value..")"
end

-- Dissect: Ipo
siac_cts_output_cta_v2_11_b.ipo.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.ipo.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.ipo.parse(range)
  local display = siac_cts_output_cta_v2_11_b.ipo.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.ipo, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Participant Id: Refer to Participant ID field description for Participant codes.
-- Space-filled

siac_cts_output_cta_v2_11_b.last_participant_id = {}

-- Size: Last Participant Id
siac_cts_output_cta_v2_11_b.last_participant_id.size = 1

-- Parse: Last Participant Id
siac_cts_output_cta_v2_11_b.last_participant_id.parse = TvbRange.string

-- Display: Last Participant Id
siac_cts_output_cta_v2_11_b.last_participant_id.display = function(value)
  return "Last Participant Id: "..value
end

-- Dissect: Last Participant Id
siac_cts_output_cta_v2_11_b.last_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.last_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.last_participant_id.parse(range)
  local display = siac_cts_output_cta_v2_11_b.last_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.last_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Price: Represents the last price for that security either on a Consolidated or an individual
-- Participant basis at the time it is disseminated. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.last_price = {}

-- Size: Last Price
siac_cts_output_cta_v2_11_b.last_price.size = 8

-- Parse: Last Price
siac_cts_output_cta_v2_11_b.last_price.parse = TvbRange.uint64

-- Display: Last Price
siac_cts_output_cta_v2_11_b.last_price.display = function(value)
  return "Last Price: "..value
end

-- Translate: Last Price
siac_cts_output_cta_v2_11_b.last_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Last Price
siac_cts_output_cta_v2_11_b.last_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.last_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.last_price.parse(range)
  local value = siac_cts_output_cta_v2_11_b.last_price.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.last_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.last_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Limit Up Limit Down Luld Indicator: Identifies the Limit Up-Limit Down action related to a
-- security

siac_cts_output_cta_v2_11_b.limit_up_limit_down_luld_indicator = {}

-- Size: Limit Up Limit Down Luld Indicator
siac_cts_output_cta_v2_11_b.limit_up_limit_down_luld_indicator.size = 1

-- Parse: Limit Up Limit Down Luld Indicator
siac_cts_output_cta_v2_11_b.limit_up_limit_down_luld_indicator.parse = TvbRange.string

-- Display: Limit Up Limit Down Luld Indicator
siac_cts_output_cta_v2_11_b.limit_up_limit_down_luld_indicator.display = function(value)
  if value == " " then
    return "Limit Up Limit Down Luld Indicator: Limit Up Limit Down Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Limit Up Limit Down Luld Indicator: Limit Up Limit Down Price Band (A)"
  end
  if value == "B" then
    return "Limit Up Limit Down Luld Indicator: Republished Limit Up Limit Down Price Band (B)"
  end
  if value == "C" then
    return "Limit Up Limit Down Luld Indicator: National Best Bid Limit State Entered (C)"
  end
  if value == "D" then
    return "Limit Up Limit Down Luld Indicator: National Best Bid Limit State Exited (D)"
  end
  if value == "E" then
    return "Limit Up Limit Down Luld Indicator: National Best Offer Limit State Entered (E)"
  end
  if value == "F" then
    return "Limit Up Limit Down Luld Indicator: National Best Offer Limit State Exited (F)"
  end
  if value == "G" then
    return "Limit Up Limit Down Luld Indicator: National Best Bid And National Best Offer Limit State Entered (G)"
  end
  if value == "H" then
    return "Limit Up Limit Down Luld Indicator: National Best Bid And National Best Offer Limit State Exited (H)"
  end
  if value == "I" then
    return "Limit Up Limit Down Luld Indicator: National Best Bid Limit State Entered And National Best Offer Limit State Exited (I)"
  end
  if value == "J" then
    return "Limit Up Limit Down Luld Indicator: National Best Bid Limit State Exited And National Best Offer Limit State Entered (J)"
  end

  return "Limit Up Limit Down Luld Indicator: Unknown("..value..")"
end

-- Dissect: Limit Up Limit Down Luld Indicator
siac_cts_output_cta_v2_11_b.limit_up_limit_down_luld_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.limit_up_limit_down_luld_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.limit_up_limit_down_luld_indicator.parse(range)
  local display = siac_cts_output_cta_v2_11_b.limit_up_limit_down_luld_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.limit_up_limit_down_luld_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Indication Price Lower Limit Price Band: Represents an approximation of what the low end Bid
-- price of a security's trading range may be, or the lower price band value for a security. Has
-- implied 6 decimal places

siac_cts_output_cta_v2_11_b.low_indication_price_lower_limit_price_band = {}

-- Size: Low Indication Price Lower Limit Price Band
siac_cts_output_cta_v2_11_b.low_indication_price_lower_limit_price_band.size = 8

-- Parse: Low Indication Price Lower Limit Price Band
siac_cts_output_cta_v2_11_b.low_indication_price_lower_limit_price_band.parse = TvbRange.uint64

-- Display: Low Indication Price Lower Limit Price Band
siac_cts_output_cta_v2_11_b.low_indication_price_lower_limit_price_band.display = function(value)
  return "Low Indication Price Lower Limit Price Band: "..value
end

-- Translate: Low Indication Price Lower Limit Price Band
siac_cts_output_cta_v2_11_b.low_indication_price_lower_limit_price_band.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Low Indication Price Lower Limit Price Band
siac_cts_output_cta_v2_11_b.low_indication_price_lower_limit_price_band.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.low_indication_price_lower_limit_price_band.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.low_indication_price_lower_limit_price_band.parse(range)
  local value = siac_cts_output_cta_v2_11_b.low_indication_price_lower_limit_price_band.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.low_indication_price_lower_limit_price_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.low_indication_price_lower_limit_price_band, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Price: Represents the lowest price paid for a security during the trading day. Has implied 6
-- decimal places

siac_cts_output_cta_v2_11_b.low_price = {}

-- Size: Low Price
siac_cts_output_cta_v2_11_b.low_price.size = 8

-- Parse: Low Price
siac_cts_output_cta_v2_11_b.low_price.parse = TvbRange.uint64

-- Display: Low Price
siac_cts_output_cta_v2_11_b.low_price.display = function(value)
  return "Low Price: "..value
end

-- Translate: Low Price
siac_cts_output_cta_v2_11_b.low_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Low Price
siac_cts_output_cta_v2_11_b.low_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.low_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.low_price.parse(range)
  local value = siac_cts_output_cta_v2_11_b.low_price.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.low_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luld Leverage Ratio: Represents the Leverage ratio associated with the LULD Tier of the security
-- symbol. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.luld_leverage_ratio = {}

-- Size: Luld Leverage Ratio
siac_cts_output_cta_v2_11_b.luld_leverage_ratio.size = 4

-- Parse: Luld Leverage Ratio
siac_cts_output_cta_v2_11_b.luld_leverage_ratio.parse = TvbRange.uint

-- Display: Luld Leverage Ratio
siac_cts_output_cta_v2_11_b.luld_leverage_ratio.display = function(value)
  return "Luld Leverage Ratio: "..value
end

-- Translate: Luld Leverage Ratio
siac_cts_output_cta_v2_11_b.luld_leverage_ratio.translate = function(raw)
  return raw/1000000
end

-- Dissect: Luld Leverage Ratio
siac_cts_output_cta_v2_11_b.luld_leverage_ratio.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.luld_leverage_ratio.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.luld_leverage_ratio.parse(range)
  local value = siac_cts_output_cta_v2_11_b.luld_leverage_ratio.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.luld_leverage_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.luld_leverage_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luld Tier: Identifies the Limit Up Limit Down tier of the security symbol

siac_cts_output_cta_v2_11_b.luld_tier = {}

-- Size: Luld Tier
siac_cts_output_cta_v2_11_b.luld_tier.size = 1

-- Parse: Luld Tier
siac_cts_output_cta_v2_11_b.luld_tier.parse = TvbRange.string

-- Display: Luld Tier
siac_cts_output_cta_v2_11_b.luld_tier.labels = {
  ["0"] = "Luld Tier: Luld Not Applicable (0)",
  ["1"] = "Luld Tier: Luld Tier 1 Security (1)",
  ["2"] = "Luld Tier: Luld Tier 2 Security (2)",
}

siac_cts_output_cta_v2_11_b.luld_tier.display = function(value)
  return siac_cts_output_cta_v2_11_b.luld_tier.labels[value] or "Luld Tier: Unknown("..value..")"
end

-- Dissect: Luld Tier
siac_cts_output_cta_v2_11_b.luld_tier.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.luld_tier.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.luld_tier.parse(range)
  local display = siac_cts_output_cta_v2_11_b.luld_tier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.luld_tier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Status Message Type: Identifies the type of Market Status message

siac_cts_output_cta_v2_11_b.market_status_message_type = {}

-- Size: Market Status Message Type
siac_cts_output_cta_v2_11_b.market_status_message_type.size = 1

-- Parse: Market Status Message Type
siac_cts_output_cta_v2_11_b.market_status_message_type.parse = TvbRange.string

-- Display: Market Status Message Type
siac_cts_output_cta_v2_11_b.market_status_message_type.labels = {
  ["K"] = "Market Status Message Type: Market Wide Circuit Breaker Decline Level Status (K)",
  ["L"] = "Market Status Message Type: Market Wide Circuit Breaker Status (L)",
  ["N"] = "Market Status Message Type: Approximate Adjusted Volume Market Center (N)",
  ["V"] = "Market Status Message Type: Fractional Approximate Adjusted Volume Market Center (V)",
  ["O"] = "Market Status Message Type: Approximate Trades And Total Dollar Value (O)",
  ["P"] = "Market Status Message Type: Crossing Session Summary (P)",
}

siac_cts_output_cta_v2_11_b.market_status_message_type.display = function(value)
  return siac_cts_output_cta_v2_11_b.market_status_message_type.labels[value] or "Market Status Message Type: Unknown("..value..")"
end

-- Dissect: Market Status Message Type
siac_cts_output_cta_v2_11_b.market_status_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.market_status_message_type.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.market_status_message_type.parse(range)
  local display = siac_cts_output_cta_v2_11_b.market_status_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.market_status_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Wide Circuit Breaker Level Indicator: Identifies the threshold level that was breached

siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_level_indicator = {}

-- Size: Market Wide Circuit Breaker Level Indicator
siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_level_indicator.size = 1

-- Parse: Market Wide Circuit Breaker Level Indicator
siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_level_indicator.parse = TvbRange.string

-- Display: Market Wide Circuit Breaker Level Indicator
siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_level_indicator.display = function(value)
  if value == " " then
    return "Market Wide Circuit Breaker Level Indicator: Mwcb Not Applicable (<whitespace>)"
  end
  if value == "1" then
    return "Market Wide Circuit Breaker Level Indicator: Level 1 Breached (1)"
  end
  if value == "2" then
    return "Market Wide Circuit Breaker Level Indicator: Level 2 Breached (2)"
  end
  if value == "3" then
    return "Market Wide Circuit Breaker Level Indicator: Level 3 Breached (3)"
  end

  return "Market Wide Circuit Breaker Level Indicator: Unknown("..value..")"
end

-- Dissect: Market Wide Circuit Breaker Level Indicator
siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_level_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_level_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_level_indicator.parse(range)
  local display = siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_level_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.market_wide_circuit_breaker_level_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Category: The Message Category represents the message classification

siac_cts_output_cta_v2_11_b.message_category = {}

-- Size: Message Category
siac_cts_output_cta_v2_11_b.message_category.size = 1

-- Parse: Message Category
siac_cts_output_cta_v2_11_b.message_category.parse = TvbRange.string

-- Display: Message Category
siac_cts_output_cta_v2_11_b.message_category.labels = {
  ["A"] = "Message Category: Administrative (A)",
  ["C"] = "Message Category: Control (C)",
  ["I"] = "Message Category: Indices (I)",
  ["M"] = "Message Category: Market Status (M)",
  ["P"] = "Message Category: Prior Day (P)",
  ["S"] = "Message Category: Summary (S)",
  ["T"] = "Message Category: Trade (T)",
}

siac_cts_output_cta_v2_11_b.message_category.display = function(value)
  return siac_cts_output_cta_v2_11_b.message_category.labels[value] or "Message Category: Unknown("..value..")"
end

-- Dissect: Message Category
siac_cts_output_cta_v2_11_b.message_category.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.message_category.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.message_category.parse(range)
  local display = siac_cts_output_cta_v2_11_b.message_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.message_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Id: The Message ID identifies the individual message within the block beginning with
-- number one

siac_cts_output_cta_v2_11_b.message_id = {}

-- Size: Message Id
siac_cts_output_cta_v2_11_b.message_id.size = 1

-- Parse: Message Id
siac_cts_output_cta_v2_11_b.message_id.parse = TvbRange.uint

-- Display: Message Id
siac_cts_output_cta_v2_11_b.message_id.display = function(value)
  return "Message Id: "..value
end

-- Dissect: Message Id
siac_cts_output_cta_v2_11_b.message_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.message_id.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.message_id.parse(range)
  local display = siac_cts_output_cta_v2_11_b.message_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.message_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: The total length of the message in bytes

siac_cts_output_cta_v2_11_b.message_length = {}

-- Size: Message Length
siac_cts_output_cta_v2_11_b.message_length.size = 2

-- Parse: Message Length
siac_cts_output_cta_v2_11_b.message_length.parse = TvbRange.uint

-- Display: Message Length
siac_cts_output_cta_v2_11_b.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
siac_cts_output_cta_v2_11_b.message_length.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.message_length.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.message_length.parse(range)
  local display = siac_cts_output_cta_v2_11_b.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Messages In Block: The Number Of Messages Contained In The Block Data Of The Transmission Block

siac_cts_output_cta_v2_11_b.messages_in_block = {}

-- Size: Messages In Block
siac_cts_output_cta_v2_11_b.messages_in_block.size = 1

-- Parse: Messages In Block
siac_cts_output_cta_v2_11_b.messages_in_block.parse = TvbRange.uint

-- Display: Messages In Block
siac_cts_output_cta_v2_11_b.messages_in_block.display = function(value)
  return "Messages In Block: "..value
end

-- Dissect: Messages In Block
siac_cts_output_cta_v2_11_b.messages_in_block.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.messages_in_block.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.messages_in_block.parse(range)
  local display = siac_cts_output_cta_v2_11_b.messages_in_block.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.messages_in_block, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Price Increment Indicator: Identifies the applicable tick size for a symbol

siac_cts_output_cta_v2_11_b.minimum_price_increment_indicator = {}

-- Size: Minimum Price Increment Indicator
siac_cts_output_cta_v2_11_b.minimum_price_increment_indicator.size = 1

-- Parse: Minimum Price Increment Indicator
siac_cts_output_cta_v2_11_b.minimum_price_increment_indicator.parse = TvbRange.string

-- Display: Minimum Price Increment Indicator
siac_cts_output_cta_v2_11_b.minimum_price_increment_indicator.labels = {
  ["1"] = "Minimum Price Increment Indicator: Penny Mpi 0.01 (1)",
  ["2"] = "Minimum Price Increment Indicator: Half Penny Mpi 0.005 (2)",
}

siac_cts_output_cta_v2_11_b.minimum_price_increment_indicator.display = function(value)
  return siac_cts_output_cta_v2_11_b.minimum_price_increment_indicator.labels[value] or "Minimum Price Increment Indicator: Unknown("..value..")"
end

-- Dissect: Minimum Price Increment Indicator
siac_cts_output_cta_v2_11_b.minimum_price_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.minimum_price_increment_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.minimum_price_increment_indicator.parse(range)
  local display = siac_cts_output_cta_v2_11_b.minimum_price_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.minimum_price_increment_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 1: Identifies the daily established drop level value. Level 1 = 7% of Previous Close
-- S&P 500 Value. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.mwcb_level_1 = {}

-- Size: Mwcb Level 1
siac_cts_output_cta_v2_11_b.mwcb_level_1.size = 8

-- Parse: Mwcb Level 1
siac_cts_output_cta_v2_11_b.mwcb_level_1.parse = TvbRange.int64

-- Display: Mwcb Level 1
siac_cts_output_cta_v2_11_b.mwcb_level_1.display = function(value)
  return "Mwcb Level 1: "..value
end

-- Translate: Mwcb Level 1
siac_cts_output_cta_v2_11_b.mwcb_level_1.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mwcb Level 1
siac_cts_output_cta_v2_11_b.mwcb_level_1.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.mwcb_level_1.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.mwcb_level_1.parse(range)
  local value = siac_cts_output_cta_v2_11_b.mwcb_level_1.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.mwcb_level_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.mwcb_level_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 2: Identifies the daily established drop level value. Level 2 = 13% of Previous Close
-- S&P 500 Value. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.mwcb_level_2 = {}

-- Size: Mwcb Level 2
siac_cts_output_cta_v2_11_b.mwcb_level_2.size = 8

-- Parse: Mwcb Level 2
siac_cts_output_cta_v2_11_b.mwcb_level_2.parse = TvbRange.int64

-- Display: Mwcb Level 2
siac_cts_output_cta_v2_11_b.mwcb_level_2.display = function(value)
  return "Mwcb Level 2: "..value
end

-- Translate: Mwcb Level 2
siac_cts_output_cta_v2_11_b.mwcb_level_2.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mwcb Level 2
siac_cts_output_cta_v2_11_b.mwcb_level_2.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.mwcb_level_2.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.mwcb_level_2.parse(range)
  local value = siac_cts_output_cta_v2_11_b.mwcb_level_2.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.mwcb_level_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.mwcb_level_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 3: Identifies the daily established drop level value. Level 3 = 20% of Previous Close
-- S&P 500 Value. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.mwcb_level_3 = {}

-- Size: Mwcb Level 3
siac_cts_output_cta_v2_11_b.mwcb_level_3.size = 8

-- Parse: Mwcb Level 3
siac_cts_output_cta_v2_11_b.mwcb_level_3.parse = TvbRange.int64

-- Display: Mwcb Level 3
siac_cts_output_cta_v2_11_b.mwcb_level_3.display = function(value)
  return "Mwcb Level 3: "..value
end

-- Translate: Mwcb Level 3
siac_cts_output_cta_v2_11_b.mwcb_level_3.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mwcb Level 3
siac_cts_output_cta_v2_11_b.mwcb_level_3.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.mwcb_level_3.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.mwcb_level_3.parse(range)
  local value = siac_cts_output_cta_v2_11_b.mwcb_level_3.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.mwcb_level_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.mwcb_level_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: The Nanosecond Portion Of The Time Currently Rounded To The Nearest Microsecond

siac_cts_output_cta_v2_11_b.nanoseconds = {}

-- Size: Nanoseconds
siac_cts_output_cta_v2_11_b.nanoseconds.size = 4

-- Parse: Nanoseconds
siac_cts_output_cta_v2_11_b.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
siac_cts_output_cta_v2_11_b.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
siac_cts_output_cta_v2_11_b.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.nanoseconds.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.nanoseconds.parse(range)
  local display = siac_cts_output_cta_v2_11_b.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Extensions: Identifies the number of manual or automatic extensions the applicable
-- auction has received

siac_cts_output_cta_v2_11_b.number_of_extensions = {}

-- Size: Number Of Extensions
siac_cts_output_cta_v2_11_b.number_of_extensions.size = 1

-- Parse: Number Of Extensions
siac_cts_output_cta_v2_11_b.number_of_extensions.parse = TvbRange.uint

-- Display: Number Of Extensions
siac_cts_output_cta_v2_11_b.number_of_extensions.display = function(value)
  return "Number Of Extensions: "..value
end

-- Dissect: Number Of Extensions
siac_cts_output_cta_v2_11_b.number_of_extensions.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.number_of_extensions.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.number_of_extensions.parse(range)
  local display = siac_cts_output_cta_v2_11_b.number_of_extensions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.number_of_extensions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Participants: Represents the actual number of Participants for which an issue will be
-- reported

siac_cts_output_cta_v2_11_b.number_of_participants = {}

-- Size: Number Of Participants
siac_cts_output_cta_v2_11_b.number_of_participants.size = 1

-- Parse: Number Of Participants
siac_cts_output_cta_v2_11_b.number_of_participants.parse = TvbRange.uint

-- Display: Number Of Participants
siac_cts_output_cta_v2_11_b.number_of_participants.display = function(value)
  return "Number Of Participants: "..value
end

-- Dissect: Number Of Participants
siac_cts_output_cta_v2_11_b.number_of_participants.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.number_of_participants.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.number_of_participants.parse(range)
  local display = siac_cts_output_cta_v2_11_b.number_of_participants.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.number_of_participants, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Index Value: Represents the value of the index calculation formula using the current offer
-- values of the component securities. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.offer_index_value = {}

-- Size: Offer Index Value
siac_cts_output_cta_v2_11_b.offer_index_value.size = 8

-- Parse: Offer Index Value
siac_cts_output_cta_v2_11_b.offer_index_value.parse = TvbRange.int64

-- Display: Offer Index Value
siac_cts_output_cta_v2_11_b.offer_index_value.display = function(value)
  return "Offer Index Value: "..value
end

-- Translate: Offer Index Value
siac_cts_output_cta_v2_11_b.offer_index_value.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Offer Index Value
siac_cts_output_cta_v2_11_b.offer_index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.offer_index_value.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.offer_index_value.parse(range)
  local value = siac_cts_output_cta_v2_11_b.offer_index_value.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.offer_index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.offer_index_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Price: Represents the first qualifying price paid for a security during the trading day. Has
-- implied 6 decimal places

siac_cts_output_cta_v2_11_b.open_price = {}

-- Size: Open Price
siac_cts_output_cta_v2_11_b.open_price.size = 8

-- Parse: Open Price
siac_cts_output_cta_v2_11_b.open_price.parse = TvbRange.uint64

-- Display: Open Price
siac_cts_output_cta_v2_11_b.open_price.display = function(value)
  return "Open Price: "..value
end

-- Translate: Open Price
siac_cts_output_cta_v2_11_b.open_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Open Price
siac_cts_output_cta_v2_11_b.open_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.open_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.open_price.parse(range)
  local value = siac_cts_output_cta_v2_11_b.open_price.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.open_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.open_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Fractional Trade Volume: Original total number of shares which traded in a single
-- transaction. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.original_fractional_trade_volume = {}

-- Size: Original Fractional Trade Volume
siac_cts_output_cta_v2_11_b.original_fractional_trade_volume.size = 8

-- Parse: Original Fractional Trade Volume
siac_cts_output_cta_v2_11_b.original_fractional_trade_volume.parse = TvbRange.uint64

-- Display: Original Fractional Trade Volume
siac_cts_output_cta_v2_11_b.original_fractional_trade_volume.display = function(value)
  return "Original Fractional Trade Volume: "..value
end

-- Translate: Original Fractional Trade Volume
siac_cts_output_cta_v2_11_b.original_fractional_trade_volume.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Original Fractional Trade Volume
siac_cts_output_cta_v2_11_b.original_fractional_trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.original_fractional_trade_volume.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.original_fractional_trade_volume.parse(range)
  local value = siac_cts_output_cta_v2_11_b.original_fractional_trade_volume.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.original_fractional_trade_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.original_fractional_trade_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Participant Reference Number: Contains the Participant Reference Number of transaction
-- to be corrected, cancelled or errored

siac_cts_output_cta_v2_11_b.original_participant_reference_number = {}

-- Size: Original Participant Reference Number
siac_cts_output_cta_v2_11_b.original_participant_reference_number.size = 8

-- Parse: Original Participant Reference Number
siac_cts_output_cta_v2_11_b.original_participant_reference_number.parse = TvbRange.int64

-- Display: Original Participant Reference Number
siac_cts_output_cta_v2_11_b.original_participant_reference_number.display = function(value)
  return "Original Participant Reference Number: "..value
end

-- Dissect: Original Participant Reference Number
siac_cts_output_cta_v2_11_b.original_participant_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.original_participant_reference_number.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.original_participant_reference_number.parse(range)
  local display = siac_cts_output_cta_v2_11_b.original_participant_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.original_participant_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Sale Condition: Original sale condition associated with a trade

siac_cts_output_cta_v2_11_b.original_sale_condition = {}

-- Size: Original Sale Condition
siac_cts_output_cta_v2_11_b.original_sale_condition.size = 4

-- Display: Original Sale Condition
siac_cts_output_cta_v2_11_b.original_sale_condition.display = function(value)
  return "Original Sale Condition: "..value
end

-- Dissect: Original Sale Condition
siac_cts_output_cta_v2_11_b.original_sale_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.original_sale_condition.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cts_output_cta_v2_11_b.original_sale_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.original_sale_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Sellers Sale Days: Original number of days that may elapse before delivery of the
-- security

siac_cts_output_cta_v2_11_b.original_sellers_sale_days = {}

-- Size: Original Sellers Sale Days
siac_cts_output_cta_v2_11_b.original_sellers_sale_days.size = 1

-- Parse: Original Sellers Sale Days
siac_cts_output_cta_v2_11_b.original_sellers_sale_days.parse = TvbRange.uint

-- Display: Original Sellers Sale Days
siac_cts_output_cta_v2_11_b.original_sellers_sale_days.display = function(value)
  return "Original Sellers Sale Days: "..value
end

-- Dissect: Original Sellers Sale Days
siac_cts_output_cta_v2_11_b.original_sellers_sale_days.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.original_sellers_sale_days.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.original_sellers_sale_days.parse(range)
  local display = siac_cts_output_cta_v2_11_b.original_sellers_sale_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.original_sellers_sale_days, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Short Sale Restriction Indicator

siac_cts_output_cta_v2_11_b.original_short_sale_restriction_indicator = {}

-- Size: Original Short Sale Restriction Indicator
siac_cts_output_cta_v2_11_b.original_short_sale_restriction_indicator.size = 1

-- Parse: Original Short Sale Restriction Indicator
siac_cts_output_cta_v2_11_b.original_short_sale_restriction_indicator.parse = TvbRange.string

-- Display: Original Short Sale Restriction Indicator
siac_cts_output_cta_v2_11_b.original_short_sale_restriction_indicator.display = function(value)
  return "Original Short Sale Restriction Indicator: "..value
end

-- Dissect: Original Short Sale Restriction Indicator
siac_cts_output_cta_v2_11_b.original_short_sale_restriction_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.original_short_sale_restriction_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.original_short_sale_restriction_indicator.parse(range)
  local display = siac_cts_output_cta_v2_11_b.original_short_sale_restriction_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.original_short_sale_restriction_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Stop Stock Indicator

siac_cts_output_cta_v2_11_b.original_stop_stock_indicator = {}

-- Size: Original Stop Stock Indicator
siac_cts_output_cta_v2_11_b.original_stop_stock_indicator.size = 1

-- Parse: Original Stop Stock Indicator
siac_cts_output_cta_v2_11_b.original_stop_stock_indicator.parse = TvbRange.string

-- Display: Original Stop Stock Indicator
siac_cts_output_cta_v2_11_b.original_stop_stock_indicator.display = function(value)
  return "Original Stop Stock Indicator: "..value
end

-- Dissect: Original Stop Stock Indicator
siac_cts_output_cta_v2_11_b.original_stop_stock_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.original_stop_stock_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.original_stop_stock_indicator.parse(range)
  local display = siac_cts_output_cta_v2_11_b.original_stop_stock_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.original_stop_stock_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Price: Original monetary value of an individual share of security. Has implied 6
-- decimal places

siac_cts_output_cta_v2_11_b.original_trade_price = {}

-- Size: Original Trade Price
siac_cts_output_cta_v2_11_b.original_trade_price.size = 8

-- Parse: Original Trade Price
siac_cts_output_cta_v2_11_b.original_trade_price.parse = TvbRange.uint64

-- Display: Original Trade Price
siac_cts_output_cta_v2_11_b.original_trade_price.display = function(value)
  return "Original Trade Price: "..value
end

-- Translate: Original Trade Price
siac_cts_output_cta_v2_11_b.original_trade_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Original Trade Price
siac_cts_output_cta_v2_11_b.original_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.original_trade_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.original_trade_price.parse(range)
  local value = siac_cts_output_cta_v2_11_b.original_trade_price.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.original_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.original_trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Through Exempt Indicator

siac_cts_output_cta_v2_11_b.original_trade_through_exempt_indicator = {}

-- Size: Original Trade Through Exempt Indicator
siac_cts_output_cta_v2_11_b.original_trade_through_exempt_indicator.size = 1

-- Parse: Original Trade Through Exempt Indicator
siac_cts_output_cta_v2_11_b.original_trade_through_exempt_indicator.parse = TvbRange.string

-- Display: Original Trade Through Exempt Indicator
siac_cts_output_cta_v2_11_b.original_trade_through_exempt_indicator.display = function(value)
  return "Original Trade Through Exempt Indicator: "..value
end

-- Dissect: Original Trade Through Exempt Indicator
siac_cts_output_cta_v2_11_b.original_trade_through_exempt_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.original_trade_through_exempt_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.original_trade_through_exempt_indicator.parse(range)
  local display = siac_cts_output_cta_v2_11_b.original_trade_through_exempt_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.original_trade_through_exempt_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Volume: Original total number of shares which traded in a single transaction for
-- an individual security

siac_cts_output_cta_v2_11_b.original_trade_volume = {}

-- Size: Original Trade Volume
siac_cts_output_cta_v2_11_b.original_trade_volume.size = 4

-- Parse: Original Trade Volume
siac_cts_output_cta_v2_11_b.original_trade_volume.parse = TvbRange.uint

-- Display: Original Trade Volume
siac_cts_output_cta_v2_11_b.original_trade_volume.display = function(value)
  return "Original Trade Volume: "..value
end

-- Dissect: Original Trade Volume
siac_cts_output_cta_v2_11_b.original_trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.original_trade_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.original_trade_volume.parse(range)
  local display = siac_cts_output_cta_v2_11_b.original_trade_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.original_trade_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Fractional Total Volume: Participant total volume of shares traded. Has implied 6
-- decimal places

siac_cts_output_cta_v2_11_b.participant_fractional_total_volume = {}

-- Size: Participant Fractional Total Volume
siac_cts_output_cta_v2_11_b.participant_fractional_total_volume.size = 8

-- Parse: Participant Fractional Total Volume
siac_cts_output_cta_v2_11_b.participant_fractional_total_volume.parse = TvbRange.uint64

-- Display: Participant Fractional Total Volume
siac_cts_output_cta_v2_11_b.participant_fractional_total_volume.display = function(value)
  return "Participant Fractional Total Volume: "..value
end

-- Translate: Participant Fractional Total Volume
siac_cts_output_cta_v2_11_b.participant_fractional_total_volume.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Participant Fractional Total Volume
siac_cts_output_cta_v2_11_b.participant_fractional_total_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.participant_fractional_total_volume.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.participant_fractional_total_volume.parse(range)
  local value = siac_cts_output_cta_v2_11_b.participant_fractional_total_volume.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.participant_fractional_total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.participant_fractional_total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant High Price: Participant highest price paid during the trading day. Has implied 6
-- decimal places

siac_cts_output_cta_v2_11_b.participant_high_price = {}

-- Size: Participant High Price
siac_cts_output_cta_v2_11_b.participant_high_price.size = 8

-- Parse: Participant High Price
siac_cts_output_cta_v2_11_b.participant_high_price.parse = TvbRange.uint64

-- Display: Participant High Price
siac_cts_output_cta_v2_11_b.participant_high_price.display = function(value)
  return "Participant High Price: "..value
end

-- Translate: Participant High Price
siac_cts_output_cta_v2_11_b.participant_high_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Participant High Price
siac_cts_output_cta_v2_11_b.participant_high_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.participant_high_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.participant_high_price.parse(range)
  local value = siac_cts_output_cta_v2_11_b.participant_high_price.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.participant_high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.participant_high_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Identifies the Participant or Processor that initiated the message

siac_cts_output_cta_v2_11_b.participant_id = {}

-- Size: Participant Id
siac_cts_output_cta_v2_11_b.participant_id.size = 1

-- Parse: Participant Id
siac_cts_output_cta_v2_11_b.participant_id.parse = TvbRange.string

-- Display: Participant Id
siac_cts_output_cta_v2_11_b.participant_id.labels = {
  ["A"] = "Participant Id: Nyse American Llc Nyse American (A)",
  ["B"] = "Participant Id: Nasdaq Omx Bx Inc Nasdaq Omx Bx (B)",
  ["C"] = "Participant Id: Nyse National Inc Nyse National (C)",
  ["D"] = "Participant Id: Finra Alternative Display Facility Adf (D)",
  ["F"] = "Participant Id: Texas Stock Exchange Llc Txse (F)",
  ["G"] = "Participant Id: 24X National Exchange LLC (24X) (G)",
  ["H"] = "Participant Id: Miax Pearl Exchange Llc Miax (H)",
  ["I"] = "Participant Id: International Securities Exchange Llc Ise (I)",
  ["J"] = "Participant Id: Cboe Edga Exchange Inc Cboe Edga (J)",
  ["K"] = "Participant Id: Cboe Edgx Exchange Inc Cboe Edgx (K)",
  ["L"] = "Participant Id: Long Term Stock Exchange Inc Ltse (L)",
  ["M"] = "Participant Id: Nyse Texas Inc Nyse Texas (M)",
  ["N"] = "Participant Id: New York Stock Exchange Llc Nyse (N)",
  ["P"] = "Participant Id: Nyse Arca Inc Nyse Arca (P)",
  ["S"] = "Participant Id: Consolidated Tape System Cts (S)",
  ["T"] = "Participant Id: Nasdaq Stock Market Llc Nasdaq (T)",
  ["U"] = "Participant Id: Members Exchange Llc Memx (U)",
  ["V"] = "Participant Id: Investors Exchange Llc Iex (V)",
  ["W"] = "Participant Id: Cboe Stock Exchange Inc Cbsx (W)",
  ["X"] = "Participant Id: Nasdaq Omx Psx Inc Nasdaq Omx Psx (X)",
  ["Y"] = "Participant Id: Cboe Byx Exchange Inc Cboe Byx (Y)",
  ["Z"] = "Participant Id: Cboe Bzx Exchange Inc Cboe Bzx (Z)",
}

siac_cts_output_cta_v2_11_b.participant_id.display = function(value)
  return siac_cts_output_cta_v2_11_b.participant_id.labels[value] or "Participant Id: Unknown("..value..")"
end

-- Dissect: Participant Id
siac_cts_output_cta_v2_11_b.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.participant_id.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.participant_id.parse(range)
  local display = siac_cts_output_cta_v2_11_b.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Last Price: Participant last price. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.participant_last_price = {}

-- Size: Participant Last Price
siac_cts_output_cta_v2_11_b.participant_last_price.size = 8

-- Parse: Participant Last Price
siac_cts_output_cta_v2_11_b.participant_last_price.parse = TvbRange.uint64

-- Display: Participant Last Price
siac_cts_output_cta_v2_11_b.participant_last_price.display = function(value)
  return "Participant Last Price: "..value
end

-- Translate: Participant Last Price
siac_cts_output_cta_v2_11_b.participant_last_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Participant Last Price
siac_cts_output_cta_v2_11_b.participant_last_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.participant_last_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.participant_last_price.parse(range)
  local value = siac_cts_output_cta_v2_11_b.participant_last_price.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.participant_last_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.participant_last_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Low Price: Participant lowest price paid during the trading day. Has implied 6
-- decimal places

siac_cts_output_cta_v2_11_b.participant_low_price = {}

-- Size: Participant Low Price
siac_cts_output_cta_v2_11_b.participant_low_price.size = 8

-- Parse: Participant Low Price
siac_cts_output_cta_v2_11_b.participant_low_price.parse = TvbRange.uint64

-- Display: Participant Low Price
siac_cts_output_cta_v2_11_b.participant_low_price.display = function(value)
  return "Participant Low Price: "..value
end

-- Translate: Participant Low Price
siac_cts_output_cta_v2_11_b.participant_low_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Participant Low Price
siac_cts_output_cta_v2_11_b.participant_low_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.participant_low_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.participant_low_price.parse(range)
  local value = siac_cts_output_cta_v2_11_b.participant_low_price.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.participant_low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.participant_low_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Open High Low Last Indicator: Identifies the Participant Open/High/Low/Last
-- applicable to the transaction

siac_cts_output_cta_v2_11_b.participant_open_high_low_last_indicator = {}

-- Size: Participant Open High Low Last Indicator
siac_cts_output_cta_v2_11_b.participant_open_high_low_last_indicator.size = 1

-- Parse: Participant Open High Low Last Indicator
siac_cts_output_cta_v2_11_b.participant_open_high_low_last_indicator.parse = TvbRange.string

-- Display: Participant Open High Low Last Indicator
siac_cts_output_cta_v2_11_b.participant_open_high_low_last_indicator.labels = {
  ["A"] = "Participant Open High Low Last Indicator: None (A)",
  ["B"] = "Participant Open High Low Last Indicator: High (B)",
  ["C"] = "Participant Open High Low Last Indicator: Low (C)",
  ["D"] = "Participant Open High Low Last Indicator: Last (D)",
  ["E"] = "Participant Open High Low Last Indicator: High Last (E)",
  ["F"] = "Participant Open High Low Last Indicator: Low Last (F)",
  ["G"] = "Participant Open High Low Last Indicator: Unused (G)",
  ["H"] = "Participant Open High Low Last Indicator: Open (H)",
  ["I"] = "Participant Open High Low Last Indicator: Open High (I)",
  ["J"] = "Participant Open High Low Last Indicator: Open Low (J)",
  ["K"] = "Participant Open High Low Last Indicator: Open High Low Last (K)",
  ["L"] = "Participant Open High Low Last Indicator: Open Last (L)",
  ["M"] = "Participant Open High Low Last Indicator: Open High Low (M)",
  ["N"] = "Participant Open High Low Last Indicator: Open High Last (N)",
  ["O"] = "Participant Open High Low Last Indicator: Open Low Last (O)",
  ["P"] = "Participant Open High Low Last Indicator: High Low (P)",
  ["Q"] = "Participant Open High Low Last Indicator: High Low Last (Q)",
}

siac_cts_output_cta_v2_11_b.participant_open_high_low_last_indicator.display = function(value)
  return siac_cts_output_cta_v2_11_b.participant_open_high_low_last_indicator.labels[value] or "Participant Open High Low Last Indicator: Unknown("..value..")"
end

-- Dissect: Participant Open High Low Last Indicator
siac_cts_output_cta_v2_11_b.participant_open_high_low_last_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.participant_open_high_low_last_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.participant_open_high_low_last_indicator.parse(range)
  local display = siac_cts_output_cta_v2_11_b.participant_open_high_low_last_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.participant_open_high_low_last_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Open Price: Participant first qualifying price paid during the trading day. Has
-- implied 6 decimal places

siac_cts_output_cta_v2_11_b.participant_open_price = {}

-- Size: Participant Open Price
siac_cts_output_cta_v2_11_b.participant_open_price.size = 8

-- Parse: Participant Open Price
siac_cts_output_cta_v2_11_b.participant_open_price.parse = TvbRange.uint64

-- Display: Participant Open Price
siac_cts_output_cta_v2_11_b.participant_open_price.display = function(value)
  return "Participant Open Price: "..value
end

-- Translate: Participant Open Price
siac_cts_output_cta_v2_11_b.participant_open_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Participant Open Price
siac_cts_output_cta_v2_11_b.participant_open_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.participant_open_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.participant_open_price.parse(range)
  local value = siac_cts_output_cta_v2_11_b.participant_open_price.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.participant_open_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.participant_open_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Previous Close Price Date: Participant date the security last traded. Represented in
-- seconds since Epoch

siac_cts_output_cta_v2_11_b.participant_previous_close_price_date = {}

-- Size: Participant Previous Close Price Date
siac_cts_output_cta_v2_11_b.participant_previous_close_price_date.size = 4

-- Parse: Participant Previous Close Price Date
siac_cts_output_cta_v2_11_b.participant_previous_close_price_date.parse = TvbRange.uint

-- Dissect: Participant Previous Close Price Date
siac_cts_output_cta_v2_11_b.participant_previous_close_price_date.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.participant_previous_close_price_date.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.participant_previous_close_price_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_siac_cts_output_cta_v2_11_b.fields.participant_previous_close_price_date
  if siac_cts_output_cta_v2_11_b.timestamp_format == 3 then field = omi_siac_cts_output_cta_v2_11_b.fields.participant_previous_close_price_date_utc end

  if value == 0 then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Participant Previous Close Price Date: Not Provided")
    return offset + length, value
  end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Participant Reference Number: Contains the Participant Reference Number

siac_cts_output_cta_v2_11_b.participant_reference_number = {}

-- Size: Participant Reference Number
siac_cts_output_cta_v2_11_b.participant_reference_number.size = 8

-- Parse: Participant Reference Number
siac_cts_output_cta_v2_11_b.participant_reference_number.parse = TvbRange.int64

-- Display: Participant Reference Number
siac_cts_output_cta_v2_11_b.participant_reference_number.display = function(value)
  return "Participant Reference Number: "..value
end

-- Dissect: Participant Reference Number
siac_cts_output_cta_v2_11_b.participant_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.participant_reference_number.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.participant_reference_number.parse(range)
  local display = siac_cts_output_cta_v2_11_b.participant_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.participant_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Tick: Participant tick direction

siac_cts_output_cta_v2_11_b.participant_tick = {}

-- Size: Participant Tick
siac_cts_output_cta_v2_11_b.participant_tick.size = 1

-- Parse: Participant Tick
siac_cts_output_cta_v2_11_b.participant_tick.parse = TvbRange.string

-- Display: Participant Tick
siac_cts_output_cta_v2_11_b.participant_tick.display = function(value)
  return "Participant Tick: "..value
end

-- Dissect: Participant Tick
siac_cts_output_cta_v2_11_b.participant_tick.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.participant_tick.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.participant_tick.parse(range)
  local display = siac_cts_output_cta_v2_11_b.participant_tick.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.participant_tick, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Total Volume: Contains the Participant Total Volume of shares traded for a security
-- at the time of the trade correction or cancel/error

siac_cts_output_cta_v2_11_b.participant_total_volume = {}

-- Size: Participant Total Volume
siac_cts_output_cta_v2_11_b.participant_total_volume.size = 4

-- Parse: Participant Total Volume
siac_cts_output_cta_v2_11_b.participant_total_volume.parse = TvbRange.uint

-- Display: Participant Total Volume
siac_cts_output_cta_v2_11_b.participant_total_volume.display = function(value)
  return "Participant Total Volume: "..value
end

-- Dissect: Participant Total Volume
siac_cts_output_cta_v2_11_b.participant_total_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.participant_total_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.participant_total_volume.parse(range)
  local display = siac_cts_output_cta_v2_11_b.participant_total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.participant_total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Close Price: Represents the last qualifying price paid for a security during the trading
-- day. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.previous_close_price = {}

-- Size: Previous Close Price
siac_cts_output_cta_v2_11_b.previous_close_price.size = 8

-- Parse: Previous Close Price
siac_cts_output_cta_v2_11_b.previous_close_price.parse = TvbRange.uint64

-- Display: Previous Close Price
siac_cts_output_cta_v2_11_b.previous_close_price.display = function(value)
  return "Previous Close Price: "..value
end

-- Translate: Previous Close Price
siac_cts_output_cta_v2_11_b.previous_close_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Previous Close Price
siac_cts_output_cta_v2_11_b.previous_close_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.previous_close_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.previous_close_price.parse(range)
  local value = siac_cts_output_cta_v2_11_b.previous_close_price.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.previous_close_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.previous_close_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Close Price Date: Represents the date the security last traded. Represented in seconds
-- since Epoch

siac_cts_output_cta_v2_11_b.previous_close_price_date = {}

-- Size: Previous Close Price Date
siac_cts_output_cta_v2_11_b.previous_close_price_date.size = 4

-- Parse: Previous Close Price Date
siac_cts_output_cta_v2_11_b.previous_close_price_date.parse = TvbRange.uint

-- Dissect: Previous Close Price Date
siac_cts_output_cta_v2_11_b.previous_close_price_date.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.previous_close_price_date.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.previous_close_price_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_siac_cts_output_cta_v2_11_b.fields.previous_close_price_date
  if siac_cts_output_cta_v2_11_b.timestamp_format == 3 then field = omi_siac_cts_output_cta_v2_11_b.fields.previous_close_price_date_utc end

  if value == 0 then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Previous Close Price Date: Not Provided")
    return offset + length, value
  end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Primary Listing Market Participant Id: Identifies the Primary Listing Market of the security
-- symbol

siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id = {}

-- Size: Primary Listing Market Participant Id
siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.size = 1

-- Parse: Primary Listing Market Participant Id
siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.parse = TvbRange.string

-- Display: Primary Listing Market Participant Id
siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.display = function(value)
  if value == " " then
    return "Primary Listing Market Participant Id: Primary Listing Market Participant Id Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Primary Listing Market Participant Id: Nyse American (A)"
  end
  if value == "B" then
    return "Primary Listing Market Participant Id: Nasdaq Bx (B)"
  end
  if value == "C" then
    return "Primary Listing Market Participant Id: Nyse National (C)"
  end
  if value == "D" then
    return "Primary Listing Market Participant Id: Finra Adf (D)"
  end
  if value == "F" then
    return "Primary Listing Market Participant Id: Texas Stock Exchange (F)"
  end
  if value == "G" then
    return "Primary Listing Market Participant Id: 24X (G)"
  end
  if value == "H" then
    return "Primary Listing Market Participant Id: Miax Pearl (H)"
  end
  if value == "I" then
    return "Primary Listing Market Participant Id: Ise (I)"
  end
  if value == "J" then
    return "Primary Listing Market Participant Id: Cboe Edga (J)"
  end
  if value == "K" then
    return "Primary Listing Market Participant Id: Cboe Edgx (K)"
  end
  if value == "L" then
    return "Primary Listing Market Participant Id: Ltse (L)"
  end
  if value == "M" then
    return "Primary Listing Market Participant Id: Nyse Texas (M)"
  end
  if value == "N" then
    return "Primary Listing Market Participant Id: Nyse (N)"
  end
  if value == "P" then
    return "Primary Listing Market Participant Id: Nyse Arca (P)"
  end
  if value == "T" then
    return "Primary Listing Market Participant Id: Nasdaq (T)"
  end
  if value == "U" then
    return "Primary Listing Market Participant Id: Members Exchange (U)"
  end
  if value == "V" then
    return "Primary Listing Market Participant Id: Iex (V)"
  end
  if value == "W" then
    return "Primary Listing Market Participant Id: Cbsx (W)"
  end
  if value == "X" then
    return "Primary Listing Market Participant Id: Nasdaq Omx Psx (X)"
  end
  if value == "Y" then
    return "Primary Listing Market Participant Id: Cboe Byx (Y)"
  end
  if value == "Z" then
    return "Primary Listing Market Participant Id: Cboe Bzx (Z)"
  end

  return "Primary Listing Market Participant Id: Unknown("..value..")"
end

-- Dissect: Primary Listing Market Participant Id
siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.parse(range)
  local display = siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.primary_listing_market_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Listing Market Previous Closing Price: Represents the previous closing price for the
-- primary listing market. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.primary_listing_market_previous_closing_price = {}

-- Size: Primary Listing Market Previous Closing Price
siac_cts_output_cta_v2_11_b.primary_listing_market_previous_closing_price.size = 8

-- Parse: Primary Listing Market Previous Closing Price
siac_cts_output_cta_v2_11_b.primary_listing_market_previous_closing_price.parse = TvbRange.uint64

-- Display: Primary Listing Market Previous Closing Price
siac_cts_output_cta_v2_11_b.primary_listing_market_previous_closing_price.display = function(value)
  return "Primary Listing Market Previous Closing Price: "..value
end

-- Translate: Primary Listing Market Previous Closing Price
siac_cts_output_cta_v2_11_b.primary_listing_market_previous_closing_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Primary Listing Market Previous Closing Price
siac_cts_output_cta_v2_11_b.primary_listing_market_previous_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.primary_listing_market_previous_closing_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.primary_listing_market_previous_closing_price.parse(range)
  local value = siac_cts_output_cta_v2_11_b.primary_listing_market_previous_closing_price.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.primary_listing_market_previous_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.primary_listing_market_previous_closing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prior Day Message Type: Identifies the type of Prior Day message

siac_cts_output_cta_v2_11_b.prior_day_message_type = {}

-- Size: Prior Day Message Type
siac_cts_output_cta_v2_11_b.prior_day_message_type.size = 1

-- Parse: Prior Day Message Type
siac_cts_output_cta_v2_11_b.prior_day_message_type.parse = TvbRange.string

-- Display: Prior Day Message Type
siac_cts_output_cta_v2_11_b.prior_day_message_type.labels = {
  ["C"] = "Prior Day Message Type: Prior Day Trade Correction (C)",
  ["O"] = "Prior Day Message Type: Fractional Prior Day Trade Correction (O)",
  ["T"] = "Prior Day Message Type: Prior Day Trade (T)",
  ["R"] = "Prior Day Message Type: Fractional Prior Day Trade (R)",
  ["X"] = "Prior Day Message Type: Prior Day Trade Cancel Error (X)",
  ["E"] = "Prior Day Message Type: Fractional Prior Day Trade Cancel Error (E)",
}

siac_cts_output_cta_v2_11_b.prior_day_message_type.display = function(value)
  return siac_cts_output_cta_v2_11_b.prior_day_message_type.labels[value] or "Prior Day Message Type: Unknown("..value..")"
end

-- Dissect: Prior Day Message Type
siac_cts_output_cta_v2_11_b.prior_day_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.prior_day_message_type.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.prior_day_message_type.parse(range)
  local display = siac_cts_output_cta_v2_11_b.prior_day_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.prior_day_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prior Security Symbol: Contains the prior Security Symbol

siac_cts_output_cta_v2_11_b.prior_security_symbol = {}

-- Size: Prior Security Symbol
siac_cts_output_cta_v2_11_b.prior_security_symbol.size = 11

-- Display: Prior Security Symbol
siac_cts_output_cta_v2_11_b.prior_security_symbol.display = function(value)
  return "Prior Security Symbol: "..value
end

-- Dissect: Prior Security Symbol
siac_cts_output_cta_v2_11_b.prior_security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.prior_security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cts_output_cta_v2_11_b.prior_security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.prior_security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved: Space-filled. Field is reserved for future use

siac_cts_output_cta_v2_11_b.reserved = {}

-- Size: Reserved
siac_cts_output_cta_v2_11_b.reserved.size = 1

-- Parse: Reserved
siac_cts_output_cta_v2_11_b.reserved.parse = TvbRange.bytes

-- Display: Reserved
siac_cts_output_cta_v2_11_b.reserved.display = function(value)
  return "Reserved: "..value
end

-- Dissect: Reserved
siac_cts_output_cta_v2_11_b.reserved.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.reserved.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.reserved.parse(range):tohex(false, " ")
  local display = siac_cts_output_cta_v2_11_b.reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.reserved, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 128: Space-filled. Field is reserved for future use

siac_cts_output_cta_v2_11_b.reserved_128 = {}

-- Size: Reserved 128
siac_cts_output_cta_v2_11_b.reserved_128.size = 128

-- Parse: Reserved 128
siac_cts_output_cta_v2_11_b.reserved_128.parse = TvbRange.bytes

-- Display: Reserved 128
siac_cts_output_cta_v2_11_b.reserved_128.display = function(value)
  return "Reserved 128: "..value
end

-- Dissect: Reserved 128
siac_cts_output_cta_v2_11_b.reserved_128.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.reserved_128.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.reserved_128.parse(range):tohex(false, " ")
  local display = siac_cts_output_cta_v2_11_b.reserved_128.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.reserved_128, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 62: Space-filled. Field is reserved for future use

siac_cts_output_cta_v2_11_b.reserved_62 = {}

-- Size: Reserved 62
siac_cts_output_cta_v2_11_b.reserved_62.size = 62

-- Parse: Reserved 62
siac_cts_output_cta_v2_11_b.reserved_62.parse = TvbRange.bytes

-- Display: Reserved 62
siac_cts_output_cta_v2_11_b.reserved_62.display = function(value)
  return "Reserved 62: "..value
end

-- Dissect: Reserved 62
siac_cts_output_cta_v2_11_b.reserved_62.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.reserved_62.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.reserved_62.parse(range):tohex(false, " ")
  local display = siac_cts_output_cta_v2_11_b.reserved_62.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.reserved_62, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Retransmission Indicator

siac_cts_output_cta_v2_11_b.retransmission_indicator = {}

-- Size: Retransmission Indicator
siac_cts_output_cta_v2_11_b.retransmission_indicator.size = 1

-- Parse: Retransmission Indicator
siac_cts_output_cta_v2_11_b.retransmission_indicator.parse = TvbRange.string

-- Display: Retransmission Indicator
siac_cts_output_cta_v2_11_b.retransmission_indicator.display = function(value)
  return "Retransmission Indicator: "..value
end

-- Dissect: Retransmission Indicator
siac_cts_output_cta_v2_11_b.retransmission_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.retransmission_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.retransmission_indicator.parse(range)
  local display = siac_cts_output_cta_v2_11_b.retransmission_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.retransmission_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Round-lot size for a symbol can consist of 1, 10, 40 or 100 shares

siac_cts_output_cta_v2_11_b.round_lot_size = {}

-- Size: Round Lot Size
siac_cts_output_cta_v2_11_b.round_lot_size.size = 2

-- Parse: Round Lot Size
siac_cts_output_cta_v2_11_b.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
siac_cts_output_cta_v2_11_b.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
siac_cts_output_cta_v2_11_b.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.round_lot_size.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.round_lot_size.parse(range)
  local display = siac_cts_output_cta_v2_11_b.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sale Condition 1: Denotes the sale condition associated with a trade

siac_cts_output_cta_v2_11_b.sale_condition_1 = {}

-- Size: Sale Condition 1
siac_cts_output_cta_v2_11_b.sale_condition_1.size = 1

-- Parse: Sale Condition 1
siac_cts_output_cta_v2_11_b.sale_condition_1.parse = TvbRange.string

-- Display: Sale Condition 1
siac_cts_output_cta_v2_11_b.sale_condition_1.display = function(value)
  if value == " " then
    return "Sale Condition 1: Regular Sale (<whitespace>)"
  end
  if value == "B" then
    return "Sale Condition 1: Average Price Trade (B)"
  end
  if value == "C" then
    return "Sale Condition 1: Cash Trade Same Day Clearing (C)"
  end
  if value == "E" then
    return "Sale Condition 1: Automatic Execution (E)"
  end
  if value == "F" then
    return "Sale Condition 1: Inter Market Sweep Order (F)"
  end
  if value == "H" then
    return "Sale Condition 1: Price Variation Trade (H)"
  end
  if value == "I" then
    return "Sale Condition 1: Odd Lot Trade (I)"
  end
  if value == "K" then
    return "Sale Condition 1: Rule 127 Nyse Only Or Rule 155 Nyse American Only (K)"
  end
  if value == "L" then
    return "Sale Condition 1: Sold Last Late Reporting (L)"
  end
  if value == "M" then
    return "Sale Condition 1: Market Center Official Close (M)"
  end
  if value == "N" then
    return "Sale Condition 1: Reserved N (N)"
  end
  if value == "O" then
    return "Sale Condition 1: Market Center Opening Trade (O)"
  end
  if value == "P" then
    return "Sale Condition 1: Prior Reference Price (P)"
  end
  if value == "Q" then
    return "Sale Condition 1: Market Center Official Open (Q)"
  end
  if value == "R" then
    return "Sale Condition 1: Seller (R)"
  end
  if value == "T" then
    return "Sale Condition 1: Extended Hours Trade (T)"
  end
  if value == "U" then
    return "Sale Condition 1: Extended Hours Sold Out Of Sequence (U)"
  end
  if value == "V" then
    return "Sale Condition 1: Contingent Trade (V)"
  end
  if value == "X" then
    return "Sale Condition 1: Cross Periodic Auction Trade (X)"
  end
  if value == "Z" then
    return "Sale Condition 1: Sold Out Of Sequence (Z)"
  end
  if value == "4" then
    return "Sale Condition 1: Derivatively Priced (4)"
  end
  if value == "5" then
    return "Sale Condition 1: Market Center Reopening Trade (5)"
  end
  if value == "6" then
    return "Sale Condition 1: Market Center Closing Trade (6)"
  end
  if value == "7" then
    return "Sale Condition 1: Qualified Contingent Trade (7)"
  end
  if value == "8" then
    return "Sale Condition 1: Reserved 8 (8)"
  end
  if value == "9" then
    return "Sale Condition 1: Corrected Consolidated Close Price As Per Listing Market (9)"
  end

  return "Sale Condition 1: Unknown("..value..")"
end

-- Dissect: Sale Condition 1
siac_cts_output_cta_v2_11_b.sale_condition_1.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.sale_condition_1.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.sale_condition_1.parse(range)
  local display = siac_cts_output_cta_v2_11_b.sale_condition_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.sale_condition_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sale Condition Category: In the Short Trade format, identifies the Sale Condition Category level
-- associated with a trade

siac_cts_output_cta_v2_11_b.sale_condition_category = {}

-- Size: Sale Condition Category
siac_cts_output_cta_v2_11_b.sale_condition_category.size = 1

-- Parse: Sale Condition Category
siac_cts_output_cta_v2_11_b.sale_condition_category.parse = TvbRange.string

-- Display: Sale Condition Category
siac_cts_output_cta_v2_11_b.sale_condition_category.display = function(value)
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
siac_cts_output_cta_v2_11_b.sale_condition_category.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.sale_condition_category.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.sale_condition_category.parse(range)
  local display = siac_cts_output_cta_v2_11_b.sale_condition_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.sale_condition_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved: Space-filled. Field is reserved for future use

siac_cts_output_cta_v2_11_b.second_reserved = {}

-- Size: Second Reserved
siac_cts_output_cta_v2_11_b.second_reserved.size = 1

-- Parse: Second Reserved
siac_cts_output_cta_v2_11_b.second_reserved.parse = TvbRange.bytes

-- Display: Second Reserved
siac_cts_output_cta_v2_11_b.second_reserved.display = function(value)
  return "Second Reserved: "..value
end

-- Dissect: Second Reserved
siac_cts_output_cta_v2_11_b.second_reserved.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.second_reserved.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.second_reserved.parse(range):tohex(false, " ")
  local display = siac_cts_output_cta_v2_11_b.second_reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.second_reserved, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Contains The Number Seconds From Epoch 111970000000 Utc

siac_cts_output_cta_v2_11_b.seconds = {}

-- Size: Seconds
siac_cts_output_cta_v2_11_b.seconds.size = 4

-- Parse: Seconds
siac_cts_output_cta_v2_11_b.seconds.parse = TvbRange.uint

-- Dissect: Seconds
siac_cts_output_cta_v2_11_b.seconds.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.seconds.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_siac_cts_output_cta_v2_11_b.fields.seconds
  if siac_cts_output_cta_v2_11_b.timestamp_format == 3 then field = omi_siac_cts_output_cta_v2_11_b.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Security Status: Identifies the trading status applicable to the transaction

siac_cts_output_cta_v2_11_b.security_status = {}

-- Size: Security Status
siac_cts_output_cta_v2_11_b.security_status.size = 1

-- Parse: Security Status
siac_cts_output_cta_v2_11_b.security_status.parse = TvbRange.string

-- Display: Security Status
siac_cts_output_cta_v2_11_b.security_status.display = function(value)
  if value == " " then
    return "Security Status: Security Status Not Applicable (<whitespace>)"
  end
  if value == "1" then
    return "Security Status: Reserved 1 (1)"
  end
  if value == "2" then
    return "Security Status: Trading Halt (2)"
  end
  if value == "3" then
    return "Security Status: Resume (3)"
  end
  if value == "4" then
    return "Security Status: Reserved 4 (4)"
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
  if value == "B" then
    return "Security Status: Reserved B (B)"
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
    return "Security Status: Limit Up Limit Down (F)"
  end

  return "Security Status: Unknown("..value..")"
end

-- Dissect: Security Status
siac_cts_output_cta_v2_11_b.security_status.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.security_status.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.security_status.parse(range)
  local display = siac_cts_output_cta_v2_11_b.security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.security_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Identifies the Security Symbol. Left justified, space-filled

siac_cts_output_cta_v2_11_b.security_symbol = {}

-- Size: Security Symbol
siac_cts_output_cta_v2_11_b.security_symbol.size = 11

-- Display: Security Symbol
siac_cts_output_cta_v2_11_b.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
siac_cts_output_cta_v2_11_b.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cts_output_cta_v2_11_b.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol 5: Identifies the Security Symbol. Left justified, space-filled

siac_cts_output_cta_v2_11_b.security_symbol_5 = {}

-- Size: Security Symbol 5
siac_cts_output_cta_v2_11_b.security_symbol_5.size = 5

-- Display: Security Symbol 5
siac_cts_output_cta_v2_11_b.security_symbol_5.display = function(value)
  return "Security Symbol 5: "..value
end

-- Dissect: Security Symbol 5
siac_cts_output_cta_v2_11_b.security_symbol_5.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.security_symbol_5.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cts_output_cta_v2_11_b.security_symbol_5.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.security_symbol_5, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Volume: Represents the reported imbalance of sell orders without matching buy orders for the
-- security for a Participant

siac_cts_output_cta_v2_11_b.sell_volume = {}

-- Size: Sell Volume
siac_cts_output_cta_v2_11_b.sell_volume.size = 4

-- Parse: Sell Volume
siac_cts_output_cta_v2_11_b.sell_volume.parse = TvbRange.uint

-- Display: Sell Volume
siac_cts_output_cta_v2_11_b.sell_volume.display = function(value)
  return "Sell Volume: "..value
end

-- Dissect: Sell Volume
siac_cts_output_cta_v2_11_b.sell_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.sell_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.sell_volume.parse(range)
  local display = siac_cts_output_cta_v2_11_b.sell_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.sell_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sellers Sale Days: Specifies the number of days that may elapse before delivery of the security.
-- Allowed values 2 through 60 days

siac_cts_output_cta_v2_11_b.sellers_sale_days = {}

-- Size: Sellers Sale Days
siac_cts_output_cta_v2_11_b.sellers_sale_days.size = 1

-- Parse: Sellers Sale Days
siac_cts_output_cta_v2_11_b.sellers_sale_days.parse = TvbRange.uint

-- Display: Sellers Sale Days
siac_cts_output_cta_v2_11_b.sellers_sale_days.display = function(value)
  return "Sellers Sale Days: "..value
end

-- Dissect: Sellers Sale Days
siac_cts_output_cta_v2_11_b.sellers_sale_days.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.sellers_sale_days.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.sellers_sale_days.parse(range)
  local display = siac_cts_output_cta_v2_11_b.sellers_sale_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.sellers_sale_days, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Restriction Indicator: Identifies whether or not a Short Sale Restriction is in effect
-- for a security

siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator = {}

-- Size: Short Sale Restriction Indicator
siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.size = 1

-- Parse: Short Sale Restriction Indicator
siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.parse = TvbRange.string

-- Display: Short Sale Restriction Indicator
siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.display = function(value)
  if value == " " then
    return "Short Sale Restriction Indicator: Short Sale Restriction Not In Effect (<whitespace>)"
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
siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.parse(range)
  local display = siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.short_sale_restriction_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stop Stock Indicator: Identifies whether the transaction constituted a stopped order

siac_cts_output_cta_v2_11_b.stop_stock_indicator = {}

-- Size: Stop Stock Indicator
siac_cts_output_cta_v2_11_b.stop_stock_indicator.size = 1

-- Parse: Stop Stock Indicator
siac_cts_output_cta_v2_11_b.stop_stock_indicator.parse = TvbRange.string

-- Display: Stop Stock Indicator
siac_cts_output_cta_v2_11_b.stop_stock_indicator.labels = {
  ["0"] = "Stop Stock Indicator: Stop Stock Not Applicable (0)",
  ["1"] = "Stop Stock Indicator: Stop Stock (1)",
}

siac_cts_output_cta_v2_11_b.stop_stock_indicator.display = function(value)
  return siac_cts_output_cta_v2_11_b.stop_stock_indicator.labels[value] or "Stop Stock Indicator: Unknown("..value..")"
end

-- Dissect: Stop Stock Indicator
siac_cts_output_cta_v2_11_b.stop_stock_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.stop_stock_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.stop_stock_indicator.parse(range)
  local display = siac_cts_output_cta_v2_11_b.stop_stock_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.stop_stock_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Summary Message Type: Identifies the type of Summary message

siac_cts_output_cta_v2_11_b.summary_message_type = {}

-- Size: Summary Message Type
siac_cts_output_cta_v2_11_b.summary_message_type.size = 1

-- Parse: Summary Message Type
siac_cts_output_cta_v2_11_b.summary_message_type.parse = TvbRange.string

-- Display: Summary Message Type
siac_cts_output_cta_v2_11_b.summary_message_type.labels = {
  ["A"] = "Summary Message Type: Consolidated Start Of Day Summary (A)",
  ["B"] = "Summary Message Type: Participant Start Of Day Summary (B)",
  ["C"] = "Summary Message Type: Consolidated End Of Day Summary (C)",
  ["T"] = "Summary Message Type: Fractional Consolidated End Of Day Summary (T)",
  ["D"] = "Summary Message Type: Participant End Of Day Summary (D)",
  ["P"] = "Summary Message Type: Fractional Participant End Of Day Summary (P)",
}

siac_cts_output_cta_v2_11_b.summary_message_type.display = function(value)
  return siac_cts_output_cta_v2_11_b.summary_message_type.labels[value] or "Summary Message Type: Unknown("..value..")"
end

-- Dissect: Summary Message Type
siac_cts_output_cta_v2_11_b.summary_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.summary_message_type.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.summary_message_type.parse(range)
  local display = siac_cts_output_cta_v2_11_b.summary_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.summary_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Summary Participant Id: Identifies the Participant whose summary information is provided

siac_cts_output_cta_v2_11_b.summary_participant_id = {}

-- Size: Summary Participant Id
siac_cts_output_cta_v2_11_b.summary_participant_id.size = 1

-- Parse: Summary Participant Id
siac_cts_output_cta_v2_11_b.summary_participant_id.parse = TvbRange.string

-- Display: Summary Participant Id
siac_cts_output_cta_v2_11_b.summary_participant_id.display = function(value)
  return "Summary Participant Id: "..value
end

-- Dissect: Summary Participant Id
siac_cts_output_cta_v2_11_b.summary_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.summary_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.summary_participant_id.parse(range)
  local display = siac_cts_output_cta_v2_11_b.summary_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.summary_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Test: Identifies whether the security symbol is a test symbol

siac_cts_output_cta_v2_11_b.test = {}

-- Size: Test
siac_cts_output_cta_v2_11_b.test.size = 1

-- Parse: Test
siac_cts_output_cta_v2_11_b.test.parse = TvbRange.string

-- Display: Test
siac_cts_output_cta_v2_11_b.test.labels = {
  ["0"] = "Test: Not A Test Symbol (0)",
  ["1"] = "Test: Test Symbol (1)",
}

siac_cts_output_cta_v2_11_b.test.display = function(value)
  return siac_cts_output_cta_v2_11_b.test.labels[value] or "Test: Unknown("..value..")"
end

-- Dissect: Test
siac_cts_output_cta_v2_11_b.test.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.test.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.test.parse(range)
  local display = siac_cts_output_cta_v2_11_b.test.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.test, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick: Represents for a Participant the upward, downward or unchanged price movement in a
-- security's trades

siac_cts_output_cta_v2_11_b.tick = {}

-- Size: Tick
siac_cts_output_cta_v2_11_b.tick.size = 1

-- Parse: Tick
siac_cts_output_cta_v2_11_b.tick.parse = TvbRange.string

-- Display: Tick
siac_cts_output_cta_v2_11_b.tick.display = function(value)
  if value == " " then
    return "Tick: Tick Not Applicable (<whitespace>)"
  end
  if value == "1" then
    return "Tick: Up Tick (1)"
  end
  if value == "2" then
    return "Tick: Down Tick (2)"
  end
  if value == "3" then
    return "Tick: Zero Up Tick (3)"
  end
  if value == "4" then
    return "Tick: Zero Down Tick (4)"
  end

  return "Tick: Unknown("..value..")"
end

-- Dissect: Tick
siac_cts_output_cta_v2_11_b.tick.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.tick.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.tick.parse(range)
  local display = siac_cts_output_cta_v2_11_b.tick.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.tick, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Trades: Contains the total number of trade transactions executed from a Market Center

siac_cts_output_cta_v2_11_b.total_trades = {}

-- Size: Total Trades
siac_cts_output_cta_v2_11_b.total_trades.size = 4

-- Parse: Total Trades
siac_cts_output_cta_v2_11_b.total_trades.parse = TvbRange.uint

-- Display: Total Trades
siac_cts_output_cta_v2_11_b.total_trades.display = function(value)
  return "Total Trades: "..value
end

-- Dissect: Total Trades
siac_cts_output_cta_v2_11_b.total_trades.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.total_trades.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.total_trades.parse(range)
  local display = siac_cts_output_cta_v2_11_b.total_trades.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.total_trades, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Volume: Contains Total Volume of shares traded in a security either on a Consolidated or an
-- individual Participant basis at the time it is disseminated

siac_cts_output_cta_v2_11_b.total_volume = {}

-- Size: Total Volume
siac_cts_output_cta_v2_11_b.total_volume.size = 8

-- Parse: Total Volume
siac_cts_output_cta_v2_11_b.total_volume.parse = TvbRange.uint64

-- Display: Total Volume
siac_cts_output_cta_v2_11_b.total_volume.display = function(value)
  return "Total Volume: "..value
end

-- Dissect: Total Volume
siac_cts_output_cta_v2_11_b.total_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.total_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.total_volume.parse(range)
  local display = siac_cts_output_cta_v2_11_b.total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Message Type: Identifies the type of Trade message

siac_cts_output_cta_v2_11_b.trade_message_type = {}

-- Size: Trade Message Type
siac_cts_output_cta_v2_11_b.trade_message_type.size = 1

-- Parse: Trade Message Type
siac_cts_output_cta_v2_11_b.trade_message_type.parse = TvbRange.string

-- Display: Trade Message Type
siac_cts_output_cta_v2_11_b.trade_message_type.labels = {
  ["A"] = "Trade Message Type: Auction Status (A)",
  ["C"] = "Trade Message Type: Trade Correction (C)",
  ["O"] = "Trade Message Type: Fractional Trade Correction (O)",
  ["L"] = "Trade Message Type: Long Trade (L)",
  ["R"] = "Trade Message Type: Fractional Long Trade (R)",
  ["S"] = "Trade Message Type: Trading Status (S)",
  ["T"] = "Trade Message Type: Short Trade (T)",
  ["H"] = "Trade Message Type: Fractional Short Trade (H)",
  ["X"] = "Trade Message Type: Trade Cancel Error (X)",
  ["E"] = "Trade Message Type: Fractional Trade Cancel Error (E)",
}

siac_cts_output_cta_v2_11_b.trade_message_type.display = function(value)
  return siac_cts_output_cta_v2_11_b.trade_message_type.labels[value] or "Trade Message Type: Unknown("..value..")"
end

-- Dissect: Trade Message Type
siac_cts_output_cta_v2_11_b.trade_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.trade_message_type.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.trade_message_type.parse(range)
  local display = siac_cts_output_cta_v2_11_b.trade_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.trade_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: Represents the monetary value of an individual share of security at the time of the
-- trade. Has implied 6 decimal places

siac_cts_output_cta_v2_11_b.trade_price = {}

-- Size: Trade Price
siac_cts_output_cta_v2_11_b.trade_price.size = 8

-- Parse: Trade Price
siac_cts_output_cta_v2_11_b.trade_price.parse = TvbRange.uint64

-- Display: Trade Price
siac_cts_output_cta_v2_11_b.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
siac_cts_output_cta_v2_11_b.trade_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Trade Price
siac_cts_output_cta_v2_11_b.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.trade_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.trade_price.parse(range)
  local value = siac_cts_output_cta_v2_11_b.trade_price.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price 2: Represents the monetary value of an individual share of security at the time of
-- the trade. Has implied 2 decimal places

siac_cts_output_cta_v2_11_b.trade_price_2 = {}

-- Size: Trade Price 2
siac_cts_output_cta_v2_11_b.trade_price_2.size = 2

-- Parse: Trade Price 2
siac_cts_output_cta_v2_11_b.trade_price_2.parse = TvbRange.uint

-- Display: Trade Price 2
siac_cts_output_cta_v2_11_b.trade_price_2.display = function(value)
  return "Trade Price 2: "..value
end

-- Translate: Trade Price 2
siac_cts_output_cta_v2_11_b.trade_price_2.translate = function(raw)
  return raw/100
end

-- Dissect: Trade Price 2
siac_cts_output_cta_v2_11_b.trade_price_2.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.trade_price_2.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_11_b.trade_price_2.parse(range)
  local value = siac_cts_output_cta_v2_11_b.trade_price_2.translate(raw)
  local display = siac_cts_output_cta_v2_11_b.trade_price_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.trade_price_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Reporting Facility Id: Identifies the Participant with whom a Trade Reporting Facility
-- (TRF) has been formed. Space-filled

siac_cts_output_cta_v2_11_b.trade_reporting_facility_id = {}

-- Size: Trade Reporting Facility Id
siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.size = 1

-- Parse: Trade Reporting Facility Id
siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.parse = TvbRange.string

-- Display: Trade Reporting Facility Id
siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.display = function(value)
  if value == " " then
    return "Trade Reporting Facility Id: Trf Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Trade Reporting Facility Id: Not Currently Active A (A)"
  end
  if value == "B" then
    return "Trade Reporting Facility Id: Finra Nasdaq Trf Chicago (B)"
  end
  if value == "C" then
    return "Trade Reporting Facility Id: Not Currently Active C (C)"
  end
  if value == "D" then
    return "Trade Reporting Facility Id: Not Currently Active D (D)"
  end
  if value == "I" then
    return "Trade Reporting Facility Id: Not Currently Active I (I)"
  end
  if value == "J" then
    return "Trade Reporting Facility Id: Not Currently Active J (J)"
  end
  if value == "K" then
    return "Trade Reporting Facility Id: Not Currently Active K (K)"
  end
  if value == "M" then
    return "Trade Reporting Facility Id: Not Currently Active M (M)"
  end
  if value == "N" then
    return "Trade Reporting Facility Id: Finra Nyse Trf (N)"
  end
  if value == "P" then
    return "Trade Reporting Facility Id: Not Currently Active P (P)"
  end
  if value == "T" then
    return "Trade Reporting Facility Id: Finra Nasdaq Trf Carteret (T)"
  end
  if value == "V" then
    return "Trade Reporting Facility Id: Not Currently Active V (V)"
  end
  if value == "W" then
    return "Trade Reporting Facility Id: Not Currently Active W (W)"
  end
  if value == "X" then
    return "Trade Reporting Facility Id: Not Currently Active X (X)"
  end
  if value == "Y" then
    return "Trade Reporting Facility Id: Not Currently Active Y (Y)"
  end
  if value == "Z" then
    return "Trade Reporting Facility Id: Not Currently Active Z (Z)"
  end

  return "Trade Reporting Facility Id: Unknown("..value..")"
end

-- Dissect: Trade Reporting Facility Id
siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.parse(range)
  local display = siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.trade_reporting_facility_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Through Exempt Indicator: Denotes whether or not a trade is exempt (Rule 611)

siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator = {}

-- Size: Trade Through Exempt Indicator
siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.size = 1

-- Parse: Trade Through Exempt Indicator
siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.parse = TvbRange.string

-- Display: Trade Through Exempt Indicator
siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.labels = {
  ["0"] = "Trade Through Exempt Indicator: Not A Trade Through Exemption (0)",
  ["1"] = "Trade Through Exempt Indicator: Trade Through Exemption (1)",
}

siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.display = function(value)
  return siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.labels[value] or "Trade Through Exempt Indicator: Unknown("..value..")"
end

-- Dissect: Trade Through Exempt Indicator
siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.parse(range)
  local display = siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.trade_through_exempt_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Total Volume: Contains the total number of shares traded for an individual security

siac_cts_output_cta_v2_11_b.trade_total_volume = {}

-- Size: Trade Total Volume
siac_cts_output_cta_v2_11_b.trade_total_volume.size = 8

-- Parse: Trade Total Volume
siac_cts_output_cta_v2_11_b.trade_total_volume.parse = TvbRange.uint64

-- Display: Trade Total Volume
siac_cts_output_cta_v2_11_b.trade_total_volume.display = function(value)
  return "Trade Total Volume: "..value
end

-- Dissect: Trade Total Volume
siac_cts_output_cta_v2_11_b.trade_total_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.trade_total_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.trade_total_volume.parse(range)
  local display = siac_cts_output_cta_v2_11_b.trade_total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.trade_total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Volume: Contains the total number of shares traded in a single transaction for an
-- individual security

siac_cts_output_cta_v2_11_b.trade_volume = {}

-- Size: Trade Volume
siac_cts_output_cta_v2_11_b.trade_volume.size = 4

-- Parse: Trade Volume
siac_cts_output_cta_v2_11_b.trade_volume.parse = TvbRange.uint

-- Display: Trade Volume
siac_cts_output_cta_v2_11_b.trade_volume.display = function(value)
  return "Trade Volume: "..value
end

-- Dissect: Trade Volume
siac_cts_output_cta_v2_11_b.trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.trade_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.trade_volume.parse(range)
  local display = siac_cts_output_cta_v2_11_b.trade_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.trade_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Volume 2: Contains the total number of shares traded in a single transaction for an
-- individual security (short form)

siac_cts_output_cta_v2_11_b.trade_volume_2 = {}

-- Size: Trade Volume 2
siac_cts_output_cta_v2_11_b.trade_volume_2.size = 2

-- Parse: Trade Volume 2
siac_cts_output_cta_v2_11_b.trade_volume_2.parse = TvbRange.uint

-- Display: Trade Volume 2
siac_cts_output_cta_v2_11_b.trade_volume_2.display = function(value)
  return "Trade Volume 2: "..value
end

-- Dissect: Trade Volume 2
siac_cts_output_cta_v2_11_b.trade_volume_2.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.trade_volume_2.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.trade_volume_2.parse(range)
  local display = siac_cts_output_cta_v2_11_b.trade_volume_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.trade_volume_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Id: Identifies the transaction

siac_cts_output_cta_v2_11_b.transaction_id = {}

-- Size: Transaction Id
siac_cts_output_cta_v2_11_b.transaction_id.size = 4

-- Parse: Transaction Id
siac_cts_output_cta_v2_11_b.transaction_id.parse = TvbRange.uint

-- Display: Transaction Id
siac_cts_output_cta_v2_11_b.transaction_id.display = function(value)
  return "Transaction Id: "..value
end

-- Dissect: Transaction Id
siac_cts_output_cta_v2_11_b.transaction_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.transaction_id.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.transaction_id.parse(range)
  local display = siac_cts_output_cta_v2_11_b.transaction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.transaction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Designates The Cta Binary Version

siac_cts_output_cta_v2_11_b.version = {}

-- Size: Version
siac_cts_output_cta_v2_11_b.version.size = 1

-- Parse: Version
siac_cts_output_cta_v2_11_b.version.parse = TvbRange.uint

-- Display: Version
siac_cts_output_cta_v2_11_b.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
siac_cts_output_cta_v2_11_b.version.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_11_b.version.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_11_b.version.parse(range)
  local display = siac_cts_output_cta_v2_11_b.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Siac Cts Output Cta 2.11.b
-----------------------------------------------------------------------

-- ***********************************************************************
-- Timestamp 2

siac_cts_output_cta_v2_11_b.timestamp_2 = {}

-- Size: Timestamp 2
siac_cts_output_cta_v2_11_b.timestamp_2.size =
  siac_cts_output_cta_v2_11_b.seconds.size + 
  siac_cts_output_cta_v2_11_b.nanoseconds.size

-- Display: Timestamp 2
siac_cts_output_cta_v2_11_b.timestamp_2.display = function(packet, parent, value)
  -- Check null value
  if value == nil or value == UInt64(0) then
    return "Not Applicable"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cts_output_cta_v2_11_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Timestamp 2
siac_cts_output_cta_v2_11_b.timestamp_2.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: unsigned integer
  index, seconds = siac_cts_output_cta_v2_11_b.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: unsigned integer
  index, nanoseconds = siac_cts_output_cta_v2_11_b.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local timestamp_2 = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, timestamp_2
end

-- Dissect: Timestamp 2
siac_cts_output_cta_v2_11_b.timestamp_2.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cts_output_cta_v2_11_b.timestamp_2.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cts_output_cta_v2_11_b.fields.timestamp_2_utc
    if siac_cts_output_cta_v2_11_b.timestamp_format == 2 then field = omi_siac_cts_output_cta_v2_11_b.fields.timestamp_2 end
    if seconds == 0 and nanoseconds == 0 then
      -- Null: keeps the field's type, reads as its name
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(0, 0))
      parent:set_text("Timestamp 2: Not Applicable")
    else
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    end
    local index = siac_cts_output_cta_v2_11_b.timestamp_2.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.timestamp_2.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sale Condition 4

siac_cts_output_cta_v2_11_b.sale_condition_4 = {}

-- Size: Sale Condition 4
siac_cts_output_cta_v2_11_b.sale_condition_4.size =
  siac_cts_output_cta_v2_11_b.category_1.size + 
  siac_cts_output_cta_v2_11_b.category_2.size + 
  siac_cts_output_cta_v2_11_b.category_3.size + 
  siac_cts_output_cta_v2_11_b.category_4.size

-- Display: Sale Condition 4
siac_cts_output_cta_v2_11_b.sale_condition_4.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sale Condition 4
siac_cts_output_cta_v2_11_b.sale_condition_4.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Category 1: Char
  index, category_1 = siac_cts_output_cta_v2_11_b.category_1.dissect(buffer, index, packet, parent)

  -- Category 2: Char
  index, category_2 = siac_cts_output_cta_v2_11_b.category_2.dissect(buffer, index, packet, parent)

  -- Category 3: Char
  index, category_3 = siac_cts_output_cta_v2_11_b.category_3.dissect(buffer, index, packet, parent)

  -- Category 4: Char
  index, category_4 = siac_cts_output_cta_v2_11_b.category_4.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sale Condition 4
siac_cts_output_cta_v2_11_b.sale_condition_4.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.sale_condition_4, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.sale_condition_4.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.sale_condition_4.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.sale_condition_4.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Timestamp 1

siac_cts_output_cta_v2_11_b.timestamp_1 = {}

-- Size: Timestamp 1
siac_cts_output_cta_v2_11_b.timestamp_1.size =
  siac_cts_output_cta_v2_11_b.seconds.size + 
  siac_cts_output_cta_v2_11_b.nanoseconds.size

-- Display: Timestamp 1
siac_cts_output_cta_v2_11_b.timestamp_1.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cts_output_cta_v2_11_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Timestamp 1
siac_cts_output_cta_v2_11_b.timestamp_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: unsigned integer
  index, seconds = siac_cts_output_cta_v2_11_b.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: unsigned integer
  index, nanoseconds = siac_cts_output_cta_v2_11_b.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local timestamp_1 = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, timestamp_1
end

-- Dissect: Timestamp 1
siac_cts_output_cta_v2_11_b.timestamp_1.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cts_output_cta_v2_11_b.timestamp_1.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cts_output_cta_v2_11_b.fields.timestamp_1_utc
    if siac_cts_output_cta_v2_11_b.timestamp_format == 2 then field = omi_siac_cts_output_cta_v2_11_b.fields.timestamp_1 end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = siac_cts_output_cta_v2_11_b.timestamp_1.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.timestamp_1.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Trade Cancel Error Message: Used to cancel or error CTA eligible securities, Local
-- Issues or Bond information. Volume is represented as a fractional value

siac_cts_output_cta_v2_11_b.fractional_trade_cancel_error_message = {}

-- Size: Fractional Trade Cancel Error Message
siac_cts_output_cta_v2_11_b.fractional_trade_cancel_error_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.sale_condition_4.size + 
  siac_cts_output_cta_v2_11_b.trade_price.size + 
  siac_cts_output_cta_v2_11_b.fractional_trade_volume.size + 
  siac_cts_output_cta_v2_11_b.sellers_sale_days.size + 
  siac_cts_output_cta_v2_11_b.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_11_b.original_participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.timestamp_2.size + 
  siac_cts_output_cta_v2_11_b.cancel_error_action.size + 
  siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_11_b.financial_status_indicator.size + 
  siac_cts_output_cta_v2_11_b.consolidated_previous_close_price_date.size + 
  siac_cts_output_cta_v2_11_b.consolidated_last_participant_id.size + 
  siac_cts_output_cta_v2_11_b.consolidated_last_price.size + 
  siac_cts_output_cta_v2_11_b.consolidated_high_price.size + 
  siac_cts_output_cta_v2_11_b.consolidated_low_price.size + 
  siac_cts_output_cta_v2_11_b.consolidated_fractional_total_volume.size + 
  siac_cts_output_cta_v2_11_b.consolidated_tick.size + 
  siac_cts_output_cta_v2_11_b.participant_previous_close_price_date.size + 
  siac_cts_output_cta_v2_11_b.participant_last_price.size + 
  siac_cts_output_cta_v2_11_b.participant_high_price.size + 
  siac_cts_output_cta_v2_11_b.participant_low_price.size + 
  siac_cts_output_cta_v2_11_b.participant_open_price.size + 
  siac_cts_output_cta_v2_11_b.participant_fractional_total_volume.size + 
  siac_cts_output_cta_v2_11_b.participant_tick.size

-- Display: Fractional Trade Cancel Error Message
siac_cts_output_cta_v2_11_b.fractional_trade_cancel_error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Trade Cancel Error Message
siac_cts_output_cta_v2_11_b.fractional_trade_cancel_error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Condition 4: Struct of 4 fields
  index, sale_condition_4 = siac_cts_output_cta_v2_11_b.sale_condition_4.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_11_b.trade_price.dissect(buffer, index, packet, parent)

  -- Fractional Trade Volume: Long
  index, fractional_trade_volume = siac_cts_output_cta_v2_11_b.fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_11_b.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_11_b.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Original Participant Reference Number: Signed Long
  index, original_participant_reference_number = siac_cts_output_cta_v2_11_b.original_participant_reference_number.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cts_output_cta_v2_11_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Cancel Error Action: Char
  index, cancel_error_action = siac_cts_output_cta_v2_11_b.cancel_error_action.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_11_b.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Consolidated Previous Close Price Date: Integer
  index, consolidated_previous_close_price_date = siac_cts_output_cta_v2_11_b.consolidated_previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Consolidated Last Participant Id: Char
  index, consolidated_last_participant_id = siac_cts_output_cta_v2_11_b.consolidated_last_participant_id.dissect(buffer, index, packet, parent)

  -- Consolidated Last Price: Long
  index, consolidated_last_price = siac_cts_output_cta_v2_11_b.consolidated_last_price.dissect(buffer, index, packet, parent)

  -- Consolidated High Price: Long
  index, consolidated_high_price = siac_cts_output_cta_v2_11_b.consolidated_high_price.dissect(buffer, index, packet, parent)

  -- Consolidated Low Price: Long
  index, consolidated_low_price = siac_cts_output_cta_v2_11_b.consolidated_low_price.dissect(buffer, index, packet, parent)

  -- Consolidated Fractional Total Volume: Long
  index, consolidated_fractional_total_volume = siac_cts_output_cta_v2_11_b.consolidated_fractional_total_volume.dissect(buffer, index, packet, parent)

  -- Consolidated Tick: Char
  index, consolidated_tick = siac_cts_output_cta_v2_11_b.consolidated_tick.dissect(buffer, index, packet, parent)

  -- Participant Previous Close Price Date: Integer
  index, participant_previous_close_price_date = siac_cts_output_cta_v2_11_b.participant_previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Participant Last Price: Long
  index, participant_last_price = siac_cts_output_cta_v2_11_b.participant_last_price.dissect(buffer, index, packet, parent)

  -- Participant High Price: Long
  index, participant_high_price = siac_cts_output_cta_v2_11_b.participant_high_price.dissect(buffer, index, packet, parent)

  -- Participant Low Price: Long
  index, participant_low_price = siac_cts_output_cta_v2_11_b.participant_low_price.dissect(buffer, index, packet, parent)

  -- Participant Open Price: Long
  index, participant_open_price = siac_cts_output_cta_v2_11_b.participant_open_price.dissect(buffer, index, packet, parent)

  -- Participant Fractional Total Volume: Long
  index, participant_fractional_total_volume = siac_cts_output_cta_v2_11_b.participant_fractional_total_volume.dissect(buffer, index, packet, parent)

  -- Participant Tick: Char
  index, participant_tick = siac_cts_output_cta_v2_11_b.participant_tick.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Trade Cancel Error Message
siac_cts_output_cta_v2_11_b.fractional_trade_cancel_error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.fractional_trade_cancel_error_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.fractional_trade_cancel_error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.fractional_trade_cancel_error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.fractional_trade_cancel_error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Short Trade Message: Used to report trade information for CTA eligible Equity only.
-- Volume is represented as a fractional value. Not published by CTS currently, message type is
-- reserved for future use

siac_cts_output_cta_v2_11_b.fractional_short_trade_message = {}

-- Size: Fractional Short Trade Message
siac_cts_output_cta_v2_11_b.fractional_short_trade_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol_5.size + 
  siac_cts_output_cta_v2_11_b.sale_condition_1.size + 
  siac_cts_output_cta_v2_11_b.sale_condition_category.size + 
  siac_cts_output_cta_v2_11_b.trade_price_2.size + 
  siac_cts_output_cta_v2_11_b.fractional_trade_volume_4.size + 
  siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_11_b.consolidated_high_low_last_indicator.size + 
  siac_cts_output_cta_v2_11_b.participant_open_high_low_last_indicator.size

-- Display: Fractional Short Trade Message
siac_cts_output_cta_v2_11_b.fractional_short_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Short Trade Message
siac_cts_output_cta_v2_11_b.fractional_short_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol 5: Char[]
  index, security_symbol_5 = siac_cts_output_cta_v2_11_b.security_symbol_5.dissect(buffer, index, packet, parent)

  -- Sale Condition 1: Char
  index, sale_condition_1 = siac_cts_output_cta_v2_11_b.sale_condition_1.dissect(buffer, index, packet, parent)

  -- Sale Condition Category: Char
  index, sale_condition_category = siac_cts_output_cta_v2_11_b.sale_condition_category.dissect(buffer, index, packet, parent)

  -- Trade Price 2: Short
  index, trade_price_2 = siac_cts_output_cta_v2_11_b.trade_price_2.dissect(buffer, index, packet, parent)

  -- Fractional Trade Volume 4: Integer
  index, fractional_trade_volume_4 = siac_cts_output_cta_v2_11_b.fractional_trade_volume_4.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Consolidated High Low Last Indicator: Char
  index, consolidated_high_low_last_indicator = siac_cts_output_cta_v2_11_b.consolidated_high_low_last_indicator.dissect(buffer, index, packet, parent)

  -- Participant Open High Low Last Indicator: Char
  index, participant_open_high_low_last_indicator = siac_cts_output_cta_v2_11_b.participant_open_high_low_last_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Short Trade Message
siac_cts_output_cta_v2_11_b.fractional_short_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.fractional_short_trade_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.fractional_short_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.fractional_short_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.fractional_short_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Message: Transmitted when a Participant in a CTA eligible security, Local Issue or
-- a Bond elects to notify CTS of a Trading Halt, a Trading Resume, a Price Indication or a Market
-- Imbalance

siac_cts_output_cta_v2_11_b.trading_status_message = {}

-- Size: Trading Status Message
siac_cts_output_cta_v2_11_b.trading_status_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.last_price.size + 
  siac_cts_output_cta_v2_11_b.high_indication_price_upper_limit_price_band.size + 
  siac_cts_output_cta_v2_11_b.low_indication_price_lower_limit_price_band.size + 
  siac_cts_output_cta_v2_11_b.buy_volume.size + 
  siac_cts_output_cta_v2_11_b.sell_volume.size + 
  siac_cts_output_cta_v2_11_b.security_status.size + 
  siac_cts_output_cta_v2_11_b.halt_reason.size + 
  siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_11_b.financial_status_indicator.size + 
  siac_cts_output_cta_v2_11_b.limit_up_limit_down_luld_indicator.size

-- Display: Trading Status Message
siac_cts_output_cta_v2_11_b.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
siac_cts_output_cta_v2_11_b.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Last Price: Long
  index, last_price = siac_cts_output_cta_v2_11_b.last_price.dissect(buffer, index, packet, parent)

  -- High Indication Price Upper Limit Price Band: Long
  index, high_indication_price_upper_limit_price_band = siac_cts_output_cta_v2_11_b.high_indication_price_upper_limit_price_band.dissect(buffer, index, packet, parent)

  -- Low Indication Price Lower Limit Price Band: Long
  index, low_indication_price_lower_limit_price_band = siac_cts_output_cta_v2_11_b.low_indication_price_lower_limit_price_band.dissect(buffer, index, packet, parent)

  -- Buy Volume: Integer
  index, buy_volume = siac_cts_output_cta_v2_11_b.buy_volume.dissect(buffer, index, packet, parent)

  -- Sell Volume: Integer
  index, sell_volume = siac_cts_output_cta_v2_11_b.sell_volume.dissect(buffer, index, packet, parent)

  -- Security Status: Char
  index, security_status = siac_cts_output_cta_v2_11_b.security_status.dissect(buffer, index, packet, parent)

  -- Halt Reason: Char
  index, halt_reason = siac_cts_output_cta_v2_11_b.halt_reason.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_11_b.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Limit Up Limit Down Luld Indicator: Char
  index, limit_up_limit_down_luld_indicator = siac_cts_output_cta_v2_11_b.limit_up_limit_down_luld_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Status Message
siac_cts_output_cta_v2_11_b.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.trading_status_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Long Trade Message: Used to report trade information for CTA eligible Equity, Local
-- Issue or Bonds. Volume is represented as a fractional value

siac_cts_output_cta_v2_11_b.fractional_long_trade_message = {}

-- Size: Fractional Long Trade Message
siac_cts_output_cta_v2_11_b.fractional_long_trade_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.sale_condition_4.size + 
  siac_cts_output_cta_v2_11_b.trade_price.size + 
  siac_cts_output_cta_v2_11_b.fractional_trade_volume.size + 
  siac_cts_output_cta_v2_11_b.sellers_sale_days.size + 
  siac_cts_output_cta_v2_11_b.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_2.size + 
  siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_11_b.financial_status_indicator.size + 
  siac_cts_output_cta_v2_11_b.held_trade_indicator.size + 
  siac_cts_output_cta_v2_11_b.consolidated_high_low_last_indicator.size + 
  siac_cts_output_cta_v2_11_b.participant_open_high_low_last_indicator.size

-- Display: Fractional Long Trade Message
siac_cts_output_cta_v2_11_b.fractional_long_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Long Trade Message
siac_cts_output_cta_v2_11_b.fractional_long_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Condition 4: Struct of 4 fields
  index, sale_condition_4 = siac_cts_output_cta_v2_11_b.sale_condition_4.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_11_b.trade_price.dissect(buffer, index, packet, parent)

  -- Fractional Trade Volume: Long
  index, fractional_trade_volume = siac_cts_output_cta_v2_11_b.fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_11_b.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_11_b.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cts_output_cta_v2_11_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_11_b.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Held Trade Indicator: Char
  index, held_trade_indicator = siac_cts_output_cta_v2_11_b.held_trade_indicator.dissect(buffer, index, packet, parent)

  -- Consolidated High Low Last Indicator: Char
  index, consolidated_high_low_last_indicator = siac_cts_output_cta_v2_11_b.consolidated_high_low_last_indicator.dissect(buffer, index, packet, parent)

  -- Participant Open High Low Last Indicator: Char
  index, participant_open_high_low_last_indicator = siac_cts_output_cta_v2_11_b.participant_open_high_low_last_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Long Trade Message
siac_cts_output_cta_v2_11_b.fractional_long_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.fractional_long_trade_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.fractional_long_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.fractional_long_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.fractional_long_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Trade Correction Message: Used to correct CTA eligible Equity, Local Issue or Bond
-- information. Volume is represented as a fractional value

siac_cts_output_cta_v2_11_b.fractional_trade_correction_message = {}

-- Size: Fractional Trade Correction Message
siac_cts_output_cta_v2_11_b.fractional_trade_correction_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.corrected_sale_condition.size + 
  siac_cts_output_cta_v2_11_b.corrected_trade_price.size + 
  siac_cts_output_cta_v2_11_b.corrected_fractional_trade_volume.size + 
  siac_cts_output_cta_v2_11_b.corrected_sellers_sale_days.size + 
  siac_cts_output_cta_v2_11_b.corrected_stop_stock_indicator.size + 
  siac_cts_output_cta_v2_11_b.corrected_trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_11_b.corrected_short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_2.size + 
  siac_cts_output_cta_v2_11_b.original_participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.original_sale_condition.size + 
  siac_cts_output_cta_v2_11_b.original_trade_price.size + 
  siac_cts_output_cta_v2_11_b.original_fractional_trade_volume.size + 
  siac_cts_output_cta_v2_11_b.original_sellers_sale_days.size + 
  siac_cts_output_cta_v2_11_b.original_stop_stock_indicator.size + 
  siac_cts_output_cta_v2_11_b.original_trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_11_b.original_short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_11_b.financial_status_indicator.size + 
  siac_cts_output_cta_v2_11_b.consolidated_previous_close_price_date.size + 
  siac_cts_output_cta_v2_11_b.consolidated_last_participant_id.size + 
  siac_cts_output_cta_v2_11_b.consolidated_last_price.size + 
  siac_cts_output_cta_v2_11_b.consolidated_high_price.size + 
  siac_cts_output_cta_v2_11_b.consolidated_low_price.size + 
  siac_cts_output_cta_v2_11_b.consolidated_fractional_total_volume.size + 
  siac_cts_output_cta_v2_11_b.consolidated_tick.size + 
  siac_cts_output_cta_v2_11_b.participant_previous_close_price_date.size + 
  siac_cts_output_cta_v2_11_b.participant_last_price.size + 
  siac_cts_output_cta_v2_11_b.participant_high_price.size + 
  siac_cts_output_cta_v2_11_b.participant_low_price.size + 
  siac_cts_output_cta_v2_11_b.participant_open_price.size + 
  siac_cts_output_cta_v2_11_b.participant_fractional_total_volume.size + 
  siac_cts_output_cta_v2_11_b.participant_tick.size

-- Display: Fractional Trade Correction Message
siac_cts_output_cta_v2_11_b.fractional_trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Trade Correction Message
siac_cts_output_cta_v2_11_b.fractional_trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Corrected Sale Condition: Char[]
  index, corrected_sale_condition = siac_cts_output_cta_v2_11_b.corrected_sale_condition.dissect(buffer, index, packet, parent)

  -- Corrected Trade Price: Long
  index, corrected_trade_price = siac_cts_output_cta_v2_11_b.corrected_trade_price.dissect(buffer, index, packet, parent)

  -- Corrected Fractional Trade Volume: Long
  index, corrected_fractional_trade_volume = siac_cts_output_cta_v2_11_b.corrected_fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Corrected Sellers Sale Days: Byte
  index, corrected_sellers_sale_days = siac_cts_output_cta_v2_11_b.corrected_sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Corrected Stop Stock Indicator: Char
  index, corrected_stop_stock_indicator = siac_cts_output_cta_v2_11_b.corrected_stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Corrected Trade Through Exempt Indicator: Char
  index, corrected_trade_through_exempt_indicator = siac_cts_output_cta_v2_11_b.corrected_trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Corrected Short Sale Restriction Indicator: Char
  index, corrected_short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.corrected_short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cts_output_cta_v2_11_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Original Participant Reference Number: Signed Long
  index, original_participant_reference_number = siac_cts_output_cta_v2_11_b.original_participant_reference_number.dissect(buffer, index, packet, parent)

  -- Original Sale Condition: Char[]
  index, original_sale_condition = siac_cts_output_cta_v2_11_b.original_sale_condition.dissect(buffer, index, packet, parent)

  -- Original Trade Price: Long
  index, original_trade_price = siac_cts_output_cta_v2_11_b.original_trade_price.dissect(buffer, index, packet, parent)

  -- Original Fractional Trade Volume: Long
  index, original_fractional_trade_volume = siac_cts_output_cta_v2_11_b.original_fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Original Sellers Sale Days: Byte
  index, original_sellers_sale_days = siac_cts_output_cta_v2_11_b.original_sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Original Stop Stock Indicator: Char
  index, original_stop_stock_indicator = siac_cts_output_cta_v2_11_b.original_stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Original Trade Through Exempt Indicator: Char
  index, original_trade_through_exempt_indicator = siac_cts_output_cta_v2_11_b.original_trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Original Short Sale Restriction Indicator: Char
  index, original_short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.original_short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_11_b.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Consolidated Previous Close Price Date: Integer
  index, consolidated_previous_close_price_date = siac_cts_output_cta_v2_11_b.consolidated_previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Consolidated Last Participant Id: Char
  index, consolidated_last_participant_id = siac_cts_output_cta_v2_11_b.consolidated_last_participant_id.dissect(buffer, index, packet, parent)

  -- Consolidated Last Price: Long
  index, consolidated_last_price = siac_cts_output_cta_v2_11_b.consolidated_last_price.dissect(buffer, index, packet, parent)

  -- Consolidated High Price: Long
  index, consolidated_high_price = siac_cts_output_cta_v2_11_b.consolidated_high_price.dissect(buffer, index, packet, parent)

  -- Consolidated Low Price: Long
  index, consolidated_low_price = siac_cts_output_cta_v2_11_b.consolidated_low_price.dissect(buffer, index, packet, parent)

  -- Consolidated Fractional Total Volume: Long
  index, consolidated_fractional_total_volume = siac_cts_output_cta_v2_11_b.consolidated_fractional_total_volume.dissect(buffer, index, packet, parent)

  -- Consolidated Tick: Char
  index, consolidated_tick = siac_cts_output_cta_v2_11_b.consolidated_tick.dissect(buffer, index, packet, parent)

  -- Participant Previous Close Price Date: Integer
  index, participant_previous_close_price_date = siac_cts_output_cta_v2_11_b.participant_previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Participant Last Price: Long
  index, participant_last_price = siac_cts_output_cta_v2_11_b.participant_last_price.dissect(buffer, index, packet, parent)

  -- Participant High Price: Long
  index, participant_high_price = siac_cts_output_cta_v2_11_b.participant_high_price.dissect(buffer, index, packet, parent)

  -- Participant Low Price: Long
  index, participant_low_price = siac_cts_output_cta_v2_11_b.participant_low_price.dissect(buffer, index, packet, parent)

  -- Participant Open Price: Long
  index, participant_open_price = siac_cts_output_cta_v2_11_b.participant_open_price.dissect(buffer, index, packet, parent)

  -- Participant Fractional Total Volume: Long
  index, participant_fractional_total_volume = siac_cts_output_cta_v2_11_b.participant_fractional_total_volume.dissect(buffer, index, packet, parent)

  -- Participant Tick: Char
  index, participant_tick = siac_cts_output_cta_v2_11_b.participant_tick.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Trade Correction Message
siac_cts_output_cta_v2_11_b.fractional_trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.fractional_trade_correction_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.fractional_trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.fractional_trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.fractional_trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Cancel Error Message: Used to cancel or error CTA eligible securities, Local Issues or Bond
-- information. To be descoped when Fractional Trade Volume publication is activated

siac_cts_output_cta_v2_11_b.trade_cancel_error_message = {}

-- Size: Trade Cancel Error Message
siac_cts_output_cta_v2_11_b.trade_cancel_error_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.sale_condition_4.size + 
  siac_cts_output_cta_v2_11_b.trade_price.size + 
  siac_cts_output_cta_v2_11_b.trade_volume.size + 
  siac_cts_output_cta_v2_11_b.sellers_sale_days.size + 
  siac_cts_output_cta_v2_11_b.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_11_b.original_participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.timestamp_2.size + 
  siac_cts_output_cta_v2_11_b.cancel_error_action.size + 
  siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_11_b.financial_status_indicator.size + 
  siac_cts_output_cta_v2_11_b.consolidated_previous_close_price_date.size + 
  siac_cts_output_cta_v2_11_b.consolidated_last_participant_id.size + 
  siac_cts_output_cta_v2_11_b.consolidated_last_price.size + 
  siac_cts_output_cta_v2_11_b.consolidated_high_price.size + 
  siac_cts_output_cta_v2_11_b.consolidated_low_price.size + 
  siac_cts_output_cta_v2_11_b.consolidated_total_volume.size + 
  siac_cts_output_cta_v2_11_b.consolidated_tick.size + 
  siac_cts_output_cta_v2_11_b.participant_previous_close_price_date.size + 
  siac_cts_output_cta_v2_11_b.participant_last_price.size + 
  siac_cts_output_cta_v2_11_b.participant_high_price.size + 
  siac_cts_output_cta_v2_11_b.participant_low_price.size + 
  siac_cts_output_cta_v2_11_b.participant_open_price.size + 
  siac_cts_output_cta_v2_11_b.participant_total_volume.size + 
  siac_cts_output_cta_v2_11_b.participant_tick.size

-- Display: Trade Cancel Error Message
siac_cts_output_cta_v2_11_b.trade_cancel_error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Error Message
siac_cts_output_cta_v2_11_b.trade_cancel_error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Condition 4: Struct of 4 fields
  index, sale_condition_4 = siac_cts_output_cta_v2_11_b.sale_condition_4.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_11_b.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: Integer
  index, trade_volume = siac_cts_output_cta_v2_11_b.trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_11_b.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_11_b.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Original Participant Reference Number: Signed Long
  index, original_participant_reference_number = siac_cts_output_cta_v2_11_b.original_participant_reference_number.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cts_output_cta_v2_11_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Cancel Error Action: Char
  index, cancel_error_action = siac_cts_output_cta_v2_11_b.cancel_error_action.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_11_b.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Consolidated Previous Close Price Date: Integer
  index, consolidated_previous_close_price_date = siac_cts_output_cta_v2_11_b.consolidated_previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Consolidated Last Participant Id: Char
  index, consolidated_last_participant_id = siac_cts_output_cta_v2_11_b.consolidated_last_participant_id.dissect(buffer, index, packet, parent)

  -- Consolidated Last Price: Long
  index, consolidated_last_price = siac_cts_output_cta_v2_11_b.consolidated_last_price.dissect(buffer, index, packet, parent)

  -- Consolidated High Price: Long
  index, consolidated_high_price = siac_cts_output_cta_v2_11_b.consolidated_high_price.dissect(buffer, index, packet, parent)

  -- Consolidated Low Price: Long
  index, consolidated_low_price = siac_cts_output_cta_v2_11_b.consolidated_low_price.dissect(buffer, index, packet, parent)

  -- Consolidated Total Volume: Integer
  index, consolidated_total_volume = siac_cts_output_cta_v2_11_b.consolidated_total_volume.dissect(buffer, index, packet, parent)

  -- Consolidated Tick: Char
  index, consolidated_tick = siac_cts_output_cta_v2_11_b.consolidated_tick.dissect(buffer, index, packet, parent)

  -- Participant Previous Close Price Date: Integer
  index, participant_previous_close_price_date = siac_cts_output_cta_v2_11_b.participant_previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Participant Last Price: Long
  index, participant_last_price = siac_cts_output_cta_v2_11_b.participant_last_price.dissect(buffer, index, packet, parent)

  -- Participant High Price: Long
  index, participant_high_price = siac_cts_output_cta_v2_11_b.participant_high_price.dissect(buffer, index, packet, parent)

  -- Participant Low Price: Long
  index, participant_low_price = siac_cts_output_cta_v2_11_b.participant_low_price.dissect(buffer, index, packet, parent)

  -- Participant Open Price: Long
  index, participant_open_price = siac_cts_output_cta_v2_11_b.participant_open_price.dissect(buffer, index, packet, parent)

  -- Participant Total Volume: Integer
  index, participant_total_volume = siac_cts_output_cta_v2_11_b.participant_total_volume.dissect(buffer, index, packet, parent)

  -- Participant Tick: Char
  index, participant_tick = siac_cts_output_cta_v2_11_b.participant_tick.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Error Message
siac_cts_output_cta_v2_11_b.trade_cancel_error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.trade_cancel_error_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.trade_cancel_error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.trade_cancel_error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.trade_cancel_error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Short Trade Message: Used to report trade information for CTA eligible Equity only. To be
-- descoped when Fractional Trade Volume publication is activated

siac_cts_output_cta_v2_11_b.short_trade_message = {}

-- Size: Short Trade Message
siac_cts_output_cta_v2_11_b.short_trade_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol_5.size + 
  siac_cts_output_cta_v2_11_b.sale_condition_1.size + 
  siac_cts_output_cta_v2_11_b.sale_condition_category.size + 
  siac_cts_output_cta_v2_11_b.trade_price_2.size + 
  siac_cts_output_cta_v2_11_b.trade_volume_2.size + 
  siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_11_b.consolidated_high_low_last_indicator.size + 
  siac_cts_output_cta_v2_11_b.participant_open_high_low_last_indicator.size

-- Display: Short Trade Message
siac_cts_output_cta_v2_11_b.short_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Short Trade Message
siac_cts_output_cta_v2_11_b.short_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol 5: Char[]
  index, security_symbol_5 = siac_cts_output_cta_v2_11_b.security_symbol_5.dissect(buffer, index, packet, parent)

  -- Sale Condition 1: Char
  index, sale_condition_1 = siac_cts_output_cta_v2_11_b.sale_condition_1.dissect(buffer, index, packet, parent)

  -- Sale Condition Category: Char
  index, sale_condition_category = siac_cts_output_cta_v2_11_b.sale_condition_category.dissect(buffer, index, packet, parent)

  -- Trade Price 2: Short
  index, trade_price_2 = siac_cts_output_cta_v2_11_b.trade_price_2.dissect(buffer, index, packet, parent)

  -- Trade Volume 2: Short
  index, trade_volume_2 = siac_cts_output_cta_v2_11_b.trade_volume_2.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Consolidated High Low Last Indicator: Char
  index, consolidated_high_low_last_indicator = siac_cts_output_cta_v2_11_b.consolidated_high_low_last_indicator.dissect(buffer, index, packet, parent)

  -- Participant Open High Low Last Indicator: Char
  index, participant_open_high_low_last_indicator = siac_cts_output_cta_v2_11_b.participant_open_high_low_last_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Short Trade Message
siac_cts_output_cta_v2_11_b.short_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.short_trade_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.short_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.short_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.short_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Trade Message: Used to report trade information for CTA eligible Equity, Local Issue or
-- Bonds. To be descoped when Fractional Trade Volume publication is activated

siac_cts_output_cta_v2_11_b.long_trade_message = {}

-- Size: Long Trade Message
siac_cts_output_cta_v2_11_b.long_trade_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.sale_condition_4.size + 
  siac_cts_output_cta_v2_11_b.trade_price.size + 
  siac_cts_output_cta_v2_11_b.trade_volume.size + 
  siac_cts_output_cta_v2_11_b.sellers_sale_days.size + 
  siac_cts_output_cta_v2_11_b.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_2.size + 
  siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_11_b.financial_status_indicator.size + 
  siac_cts_output_cta_v2_11_b.held_trade_indicator.size + 
  siac_cts_output_cta_v2_11_b.consolidated_high_low_last_indicator.size + 
  siac_cts_output_cta_v2_11_b.participant_open_high_low_last_indicator.size

-- Display: Long Trade Message
siac_cts_output_cta_v2_11_b.long_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Trade Message
siac_cts_output_cta_v2_11_b.long_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Condition 4: Struct of 4 fields
  index, sale_condition_4 = siac_cts_output_cta_v2_11_b.sale_condition_4.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_11_b.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: Integer
  index, trade_volume = siac_cts_output_cta_v2_11_b.trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_11_b.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_11_b.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cts_output_cta_v2_11_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_11_b.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Held Trade Indicator: Char
  index, held_trade_indicator = siac_cts_output_cta_v2_11_b.held_trade_indicator.dissect(buffer, index, packet, parent)

  -- Consolidated High Low Last Indicator: Char
  index, consolidated_high_low_last_indicator = siac_cts_output_cta_v2_11_b.consolidated_high_low_last_indicator.dissect(buffer, index, packet, parent)

  -- Participant Open High Low Last Indicator: Char
  index, participant_open_high_low_last_indicator = siac_cts_output_cta_v2_11_b.participant_open_high_low_last_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Trade Message
siac_cts_output_cta_v2_11_b.long_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.long_trade_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.long_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.long_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.long_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Correction Message: Used to correct CTA eligible Equity, Local Issue or Bond information.
-- To be descoped when Fractional Trade Volume publication is activated

siac_cts_output_cta_v2_11_b.trade_correction_message = {}

-- Size: Trade Correction Message
siac_cts_output_cta_v2_11_b.trade_correction_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.corrected_sale_condition.size + 
  siac_cts_output_cta_v2_11_b.corrected_trade_price.size + 
  siac_cts_output_cta_v2_11_b.corrected_trade_volume.size + 
  siac_cts_output_cta_v2_11_b.corrected_sellers_sale_days.size + 
  siac_cts_output_cta_v2_11_b.corrected_stop_stock_indicator.size + 
  siac_cts_output_cta_v2_11_b.corrected_trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_11_b.corrected_short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_2.size + 
  siac_cts_output_cta_v2_11_b.original_participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.original_sale_condition.size + 
  siac_cts_output_cta_v2_11_b.original_trade_price.size + 
  siac_cts_output_cta_v2_11_b.original_trade_volume.size + 
  siac_cts_output_cta_v2_11_b.original_sellers_sale_days.size + 
  siac_cts_output_cta_v2_11_b.original_stop_stock_indicator.size + 
  siac_cts_output_cta_v2_11_b.original_trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_11_b.original_short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_11_b.financial_status_indicator.size + 
  siac_cts_output_cta_v2_11_b.consolidated_previous_close_price_date.size + 
  siac_cts_output_cta_v2_11_b.consolidated_last_participant_id.size + 
  siac_cts_output_cta_v2_11_b.consolidated_last_price.size + 
  siac_cts_output_cta_v2_11_b.consolidated_high_price.size + 
  siac_cts_output_cta_v2_11_b.consolidated_low_price.size + 
  siac_cts_output_cta_v2_11_b.consolidated_total_volume.size + 
  siac_cts_output_cta_v2_11_b.consolidated_tick.size + 
  siac_cts_output_cta_v2_11_b.participant_previous_close_price_date.size + 
  siac_cts_output_cta_v2_11_b.participant_last_price.size + 
  siac_cts_output_cta_v2_11_b.participant_high_price.size + 
  siac_cts_output_cta_v2_11_b.participant_low_price.size + 
  siac_cts_output_cta_v2_11_b.participant_open_price.size + 
  siac_cts_output_cta_v2_11_b.participant_total_volume.size + 
  siac_cts_output_cta_v2_11_b.participant_tick.size

-- Display: Trade Correction Message
siac_cts_output_cta_v2_11_b.trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Correction Message
siac_cts_output_cta_v2_11_b.trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Corrected Sale Condition: Char[]
  index, corrected_sale_condition = siac_cts_output_cta_v2_11_b.corrected_sale_condition.dissect(buffer, index, packet, parent)

  -- Corrected Trade Price: Long
  index, corrected_trade_price = siac_cts_output_cta_v2_11_b.corrected_trade_price.dissect(buffer, index, packet, parent)

  -- Corrected Trade Volume: Integer
  index, corrected_trade_volume = siac_cts_output_cta_v2_11_b.corrected_trade_volume.dissect(buffer, index, packet, parent)

  -- Corrected Sellers Sale Days: Byte
  index, corrected_sellers_sale_days = siac_cts_output_cta_v2_11_b.corrected_sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Corrected Stop Stock Indicator: Char
  index, corrected_stop_stock_indicator = siac_cts_output_cta_v2_11_b.corrected_stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Corrected Trade Through Exempt Indicator: Char
  index, corrected_trade_through_exempt_indicator = siac_cts_output_cta_v2_11_b.corrected_trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Corrected Short Sale Restriction Indicator: Char
  index, corrected_short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.corrected_short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cts_output_cta_v2_11_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Original Participant Reference Number: Signed Long
  index, original_participant_reference_number = siac_cts_output_cta_v2_11_b.original_participant_reference_number.dissect(buffer, index, packet, parent)

  -- Original Sale Condition: Char[]
  index, original_sale_condition = siac_cts_output_cta_v2_11_b.original_sale_condition.dissect(buffer, index, packet, parent)

  -- Original Trade Price: Long
  index, original_trade_price = siac_cts_output_cta_v2_11_b.original_trade_price.dissect(buffer, index, packet, parent)

  -- Original Trade Volume: Integer
  index, original_trade_volume = siac_cts_output_cta_v2_11_b.original_trade_volume.dissect(buffer, index, packet, parent)

  -- Original Sellers Sale Days: Byte
  index, original_sellers_sale_days = siac_cts_output_cta_v2_11_b.original_sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Original Stop Stock Indicator: Char
  index, original_stop_stock_indicator = siac_cts_output_cta_v2_11_b.original_stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Original Trade Through Exempt Indicator: Char
  index, original_trade_through_exempt_indicator = siac_cts_output_cta_v2_11_b.original_trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Original Short Sale Restriction Indicator: Char
  index, original_short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.original_short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_11_b.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Consolidated Previous Close Price Date: Integer
  index, consolidated_previous_close_price_date = siac_cts_output_cta_v2_11_b.consolidated_previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Consolidated Last Participant Id: Char
  index, consolidated_last_participant_id = siac_cts_output_cta_v2_11_b.consolidated_last_participant_id.dissect(buffer, index, packet, parent)

  -- Consolidated Last Price: Long
  index, consolidated_last_price = siac_cts_output_cta_v2_11_b.consolidated_last_price.dissect(buffer, index, packet, parent)

  -- Consolidated High Price: Long
  index, consolidated_high_price = siac_cts_output_cta_v2_11_b.consolidated_high_price.dissect(buffer, index, packet, parent)

  -- Consolidated Low Price: Long
  index, consolidated_low_price = siac_cts_output_cta_v2_11_b.consolidated_low_price.dissect(buffer, index, packet, parent)

  -- Consolidated Total Volume: Integer
  index, consolidated_total_volume = siac_cts_output_cta_v2_11_b.consolidated_total_volume.dissect(buffer, index, packet, parent)

  -- Consolidated Tick: Char
  index, consolidated_tick = siac_cts_output_cta_v2_11_b.consolidated_tick.dissect(buffer, index, packet, parent)

  -- Participant Previous Close Price Date: Integer
  index, participant_previous_close_price_date = siac_cts_output_cta_v2_11_b.participant_previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Participant Last Price: Long
  index, participant_last_price = siac_cts_output_cta_v2_11_b.participant_last_price.dissect(buffer, index, packet, parent)

  -- Participant High Price: Long
  index, participant_high_price = siac_cts_output_cta_v2_11_b.participant_high_price.dissect(buffer, index, packet, parent)

  -- Participant Low Price: Long
  index, participant_low_price = siac_cts_output_cta_v2_11_b.participant_low_price.dissect(buffer, index, packet, parent)

  -- Participant Open Price: Long
  index, participant_open_price = siac_cts_output_cta_v2_11_b.participant_open_price.dissect(buffer, index, packet, parent)

  -- Participant Total Volume: Integer
  index, participant_total_volume = siac_cts_output_cta_v2_11_b.participant_total_volume.dissect(buffer, index, packet, parent)

  -- Participant Tick: Char
  index, participant_tick = siac_cts_output_cta_v2_11_b.participant_tick.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Correction Message
siac_cts_output_cta_v2_11_b.trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.trade_correction_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Status Message: Used when a Participant in a CTA eligible security, Local Issue or a Bond
-- requires Auction Information

siac_cts_output_cta_v2_11_b.auction_status_message = {}

-- Size: Auction Status Message
siac_cts_output_cta_v2_11_b.auction_status_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.auction_collar_reference_price.size + 
  siac_cts_output_cta_v2_11_b.auction_collar_upper_threshold_price.size + 
  siac_cts_output_cta_v2_11_b.auction_collar_lower_threshold_price.size + 
  siac_cts_output_cta_v2_11_b.number_of_extensions.size + 
  siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_11_b.financial_status_indicator.size + 
  siac_cts_output_cta_v2_11_b.reserved_62.size

-- Display: Auction Status Message
siac_cts_output_cta_v2_11_b.auction_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Status Message
siac_cts_output_cta_v2_11_b.auction_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Auction Collar Reference Price: Long
  index, auction_collar_reference_price = siac_cts_output_cta_v2_11_b.auction_collar_reference_price.dissect(buffer, index, packet, parent)

  -- Auction Collar Upper Threshold Price: Long
  index, auction_collar_upper_threshold_price = siac_cts_output_cta_v2_11_b.auction_collar_upper_threshold_price.dissect(buffer, index, packet, parent)

  -- Auction Collar Lower Threshold Price: Long
  index, auction_collar_lower_threshold_price = siac_cts_output_cta_v2_11_b.auction_collar_lower_threshold_price.dissect(buffer, index, packet, parent)

  -- Number Of Extensions: Byte
  index, number_of_extensions = siac_cts_output_cta_v2_11_b.number_of_extensions.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_11_b.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Reserved 62: Char[]
  if show.padding then
    index, reserved_62 = siac_cts_output_cta_v2_11_b.reserved_62.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cts_output_cta_v2_11_b.reserved_62.size
  end

  return index
end

-- Dissect: Auction Status Message
siac_cts_output_cta_v2_11_b.auction_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.auction_status_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.auction_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.auction_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.auction_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message Payload: Branch

siac_cts_output_cta_v2_11_b.trade_message_payload = {}

-- Dispatch: Trade Message Payload
siac_cts_output_cta_v2_11_b.trade_message_payload.dispatch = {
  ["A"] = siac_cts_output_cta_v2_11_b.auction_status_message.dissect,
  ["C"] = siac_cts_output_cta_v2_11_b.trade_correction_message.dissect,
  ["L"] = siac_cts_output_cta_v2_11_b.long_trade_message.dissect,
  ["T"] = siac_cts_output_cta_v2_11_b.short_trade_message.dissect,
  ["X"] = siac_cts_output_cta_v2_11_b.trade_cancel_error_message.dissect,
  ["O"] = siac_cts_output_cta_v2_11_b.fractional_trade_correction_message.dissect,
  ["R"] = siac_cts_output_cta_v2_11_b.fractional_long_trade_message.dissect,
  ["S"] = siac_cts_output_cta_v2_11_b.trading_status_message.dissect,
  ["H"] = siac_cts_output_cta_v2_11_b.fractional_short_trade_message.dissect,
  ["E"] = siac_cts_output_cta_v2_11_b.fractional_trade_cancel_error_message.dissect,
}

-- Dissect: Trade Message Payload
siac_cts_output_cta_v2_11_b.trade_message_payload.dissect = function(buffer, offset, packet, parent, trade_message_type)
  local dissect = siac_cts_output_cta_v2_11_b.trade_message_payload.dispatch[trade_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Trade Message: Trade Category Trade Messages Are Used To Report Cta Eligible Equity Local Issue
-- Or Bond Information

siac_cts_output_cta_v2_11_b.trade_message = {}

-- Calculate size of: Trade Message
siac_cts_output_cta_v2_11_b.trade_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cts_output_cta_v2_11_b.trade_message_type.size

  -- Calculate runtime size of Trade Message Payload field
  local trade_message_payload_offset = offset + index
  local trade_message_payload_type = buffer(trade_message_payload_offset - 1, 1):string()
  index = index + siac_cts_output_cta_v2_11_b.trade_message_payload.size(buffer, trade_message_payload_offset, trade_message_payload_type)

  return index
end

-- Display: Trade Message
siac_cts_output_cta_v2_11_b.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
siac_cts_output_cta_v2_11_b.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trade Message Type: Char
  index, trade_message_type = siac_cts_output_cta_v2_11_b.trade_message_type.dissect(buffer, index, packet, parent)

  -- Trade Message Payload: Runtime Type with 10 branches
  index = siac_cts_output_cta_v2_11_b.trade_message_payload.dissect(buffer, index, packet, parent, trade_message_type)

  return index
end

-- Dissect: Trade Message
siac_cts_output_cta_v2_11_b.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.trade_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Participant End Of Day Summary Message: Provides by security, the Participant Open,
-- High, Low, Last, Volume and Tick information for CTA eligible securities, Local Issues and Bonds.
-- Volume is represented as a fractional value

siac_cts_output_cta_v2_11_b.fractional_participant_end_of_day_summary_message = {}

-- Size: Fractional Participant End Of Day Summary Message
siac_cts_output_cta_v2_11_b.fractional_participant_end_of_day_summary_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.summary_participant_id.size + 
  siac_cts_output_cta_v2_11_b.previous_close_price_date.size + 
  siac_cts_output_cta_v2_11_b.last_price.size + 
  siac_cts_output_cta_v2_11_b.high_price.size + 
  siac_cts_output_cta_v2_11_b.low_price.size + 
  siac_cts_output_cta_v2_11_b.open_price.size + 
  siac_cts_output_cta_v2_11_b.fractional_total_volume.size + 
  siac_cts_output_cta_v2_11_b.tick.size

-- Display: Fractional Participant End Of Day Summary Message
siac_cts_output_cta_v2_11_b.fractional_participant_end_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Participant End Of Day Summary Message
siac_cts_output_cta_v2_11_b.fractional_participant_end_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Summary Participant Id: Char
  index, summary_participant_id = siac_cts_output_cta_v2_11_b.summary_participant_id.dissect(buffer, index, packet, parent)

  -- Previous Close Price Date: Integer
  index, previous_close_price_date = siac_cts_output_cta_v2_11_b.previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Last Price: Long
  index, last_price = siac_cts_output_cta_v2_11_b.last_price.dissect(buffer, index, packet, parent)

  -- High Price: Long
  index, high_price = siac_cts_output_cta_v2_11_b.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: Long
  index, low_price = siac_cts_output_cta_v2_11_b.low_price.dissect(buffer, index, packet, parent)

  -- Open Price: Long
  index, open_price = siac_cts_output_cta_v2_11_b.open_price.dissect(buffer, index, packet, parent)

  -- Fractional Total Volume: Long
  index, fractional_total_volume = siac_cts_output_cta_v2_11_b.fractional_total_volume.dissect(buffer, index, packet, parent)

  -- Tick: Char
  index, tick = siac_cts_output_cta_v2_11_b.tick.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Participant End Of Day Summary Message
siac_cts_output_cta_v2_11_b.fractional_participant_end_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.fractional_participant_end_of_day_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.fractional_participant_end_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.fractional_participant_end_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.fractional_participant_end_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Participant End Of Day Summary Message: Provides by security, the Participant Open, High, Low,
-- Last, Volume and Tick information for CTA eligible securities, Local Issues and Bonds. To be
-- descoped when Fractional Trade Volume publication is activated

siac_cts_output_cta_v2_11_b.participant_end_of_day_summary_message = {}

-- Size: Participant End Of Day Summary Message
siac_cts_output_cta_v2_11_b.participant_end_of_day_summary_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.summary_participant_id.size + 
  siac_cts_output_cta_v2_11_b.previous_close_price_date.size + 
  siac_cts_output_cta_v2_11_b.last_price.size + 
  siac_cts_output_cta_v2_11_b.high_price.size + 
  siac_cts_output_cta_v2_11_b.low_price.size + 
  siac_cts_output_cta_v2_11_b.open_price.size + 
  siac_cts_output_cta_v2_11_b.total_volume.size + 
  siac_cts_output_cta_v2_11_b.tick.size

-- Display: Participant End Of Day Summary Message
siac_cts_output_cta_v2_11_b.participant_end_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Participant End Of Day Summary Message
siac_cts_output_cta_v2_11_b.participant_end_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Summary Participant Id: Char
  index, summary_participant_id = siac_cts_output_cta_v2_11_b.summary_participant_id.dissect(buffer, index, packet, parent)

  -- Previous Close Price Date: Integer
  index, previous_close_price_date = siac_cts_output_cta_v2_11_b.previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Last Price: Long
  index, last_price = siac_cts_output_cta_v2_11_b.last_price.dissect(buffer, index, packet, parent)

  -- High Price: Long
  index, high_price = siac_cts_output_cta_v2_11_b.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: Long
  index, low_price = siac_cts_output_cta_v2_11_b.low_price.dissect(buffer, index, packet, parent)

  -- Open Price: Long
  index, open_price = siac_cts_output_cta_v2_11_b.open_price.dissect(buffer, index, packet, parent)

  -- Total Volume: Long
  index, total_volume = siac_cts_output_cta_v2_11_b.total_volume.dissect(buffer, index, packet, parent)

  -- Tick: Char
  index, tick = siac_cts_output_cta_v2_11_b.tick.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Participant End Of Day Summary Message
siac_cts_output_cta_v2_11_b.participant_end_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.participant_end_of_day_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.participant_end_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.participant_end_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.participant_end_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Consolidated End Of Day Summary Message: Provides by security, the Consolidated High,
-- Low, Last and Volume for CTA eligible Equity, Local Issues and Bonds. Volume is represented as a
-- fractional value

siac_cts_output_cta_v2_11_b.fractional_consolidated_end_of_day_summary_message = {}

-- Size: Fractional Consolidated End Of Day Summary Message
siac_cts_output_cta_v2_11_b.fractional_consolidated_end_of_day_summary_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.last_participant_id.size + 
  siac_cts_output_cta_v2_11_b.previous_close_price_date.size + 
  siac_cts_output_cta_v2_11_b.last_price.size + 
  siac_cts_output_cta_v2_11_b.high_price.size + 
  siac_cts_output_cta_v2_11_b.low_price.size + 
  siac_cts_output_cta_v2_11_b.fractional_total_volume.size + 
  siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_11_b.financial_status_indicator.size + 
  siac_cts_output_cta_v2_11_b.number_of_participants.size

-- Display: Fractional Consolidated End Of Day Summary Message
siac_cts_output_cta_v2_11_b.fractional_consolidated_end_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Consolidated End Of Day Summary Message
siac_cts_output_cta_v2_11_b.fractional_consolidated_end_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Last Participant Id: Char
  index, last_participant_id = siac_cts_output_cta_v2_11_b.last_participant_id.dissect(buffer, index, packet, parent)

  -- Previous Close Price Date: Integer
  index, previous_close_price_date = siac_cts_output_cta_v2_11_b.previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Last Price: Long
  index, last_price = siac_cts_output_cta_v2_11_b.last_price.dissect(buffer, index, packet, parent)

  -- High Price: Long
  index, high_price = siac_cts_output_cta_v2_11_b.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: Long
  index, low_price = siac_cts_output_cta_v2_11_b.low_price.dissect(buffer, index, packet, parent)

  -- Fractional Total Volume: Long
  index, fractional_total_volume = siac_cts_output_cta_v2_11_b.fractional_total_volume.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_11_b.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Number Of Participants: Byte
  index, number_of_participants = siac_cts_output_cta_v2_11_b.number_of_participants.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Consolidated End Of Day Summary Message
siac_cts_output_cta_v2_11_b.fractional_consolidated_end_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.fractional_consolidated_end_of_day_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.fractional_consolidated_end_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.fractional_consolidated_end_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.fractional_consolidated_end_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Consolidated End Of Day Summary Message: Provides by security, the Consolidated High, Low, Last
-- and Volume for CTA eligible Equity, Local Issues and Bonds. To be descoped when Fractional Trade
-- Volume publication is activated

siac_cts_output_cta_v2_11_b.consolidated_end_of_day_summary_message = {}

-- Size: Consolidated End Of Day Summary Message
siac_cts_output_cta_v2_11_b.consolidated_end_of_day_summary_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.last_participant_id.size + 
  siac_cts_output_cta_v2_11_b.previous_close_price_date.size + 
  siac_cts_output_cta_v2_11_b.last_price.size + 
  siac_cts_output_cta_v2_11_b.high_price.size + 
  siac_cts_output_cta_v2_11_b.low_price.size + 
  siac_cts_output_cta_v2_11_b.total_volume.size + 
  siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_11_b.financial_status_indicator.size + 
  siac_cts_output_cta_v2_11_b.number_of_participants.size

-- Display: Consolidated End Of Day Summary Message
siac_cts_output_cta_v2_11_b.consolidated_end_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated End Of Day Summary Message
siac_cts_output_cta_v2_11_b.consolidated_end_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Last Participant Id: Char
  index, last_participant_id = siac_cts_output_cta_v2_11_b.last_participant_id.dissect(buffer, index, packet, parent)

  -- Previous Close Price Date: Integer
  index, previous_close_price_date = siac_cts_output_cta_v2_11_b.previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Last Price: Long
  index, last_price = siac_cts_output_cta_v2_11_b.last_price.dissect(buffer, index, packet, parent)

  -- High Price: Long
  index, high_price = siac_cts_output_cta_v2_11_b.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: Long
  index, low_price = siac_cts_output_cta_v2_11_b.low_price.dissect(buffer, index, packet, parent)

  -- Total Volume: Long
  index, total_volume = siac_cts_output_cta_v2_11_b.total_volume.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_11_b.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Number Of Participants: Byte
  index, number_of_participants = siac_cts_output_cta_v2_11_b.number_of_participants.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated End Of Day Summary Message
siac_cts_output_cta_v2_11_b.consolidated_end_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.consolidated_end_of_day_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.consolidated_end_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.consolidated_end_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.consolidated_end_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Participant Start Of Day Summary Message: Provides, by security, Participant previous close price
-- and previous close price date information for CTA eligible Equity, Local Issues and Bonds

siac_cts_output_cta_v2_11_b.participant_start_of_day_summary_message = {}

-- Size: Participant Start Of Day Summary Message
siac_cts_output_cta_v2_11_b.participant_start_of_day_summary_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.summary_participant_id.size + 
  siac_cts_output_cta_v2_11_b.previous_close_price_date.size + 
  siac_cts_output_cta_v2_11_b.previous_close_price.size

-- Display: Participant Start Of Day Summary Message
siac_cts_output_cta_v2_11_b.participant_start_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Participant Start Of Day Summary Message
siac_cts_output_cta_v2_11_b.participant_start_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Summary Participant Id: Char
  index, summary_participant_id = siac_cts_output_cta_v2_11_b.summary_participant_id.dissect(buffer, index, packet, parent)

  -- Previous Close Price Date: Integer
  index, previous_close_price_date = siac_cts_output_cta_v2_11_b.previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Previous Close Price: Long
  index, previous_close_price = siac_cts_output_cta_v2_11_b.previous_close_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Participant Start Of Day Summary Message
siac_cts_output_cta_v2_11_b.participant_start_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.participant_start_of_day_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.participant_start_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.participant_start_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.participant_start_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Consolidated Start Of Day Summary Message: Provides, by security, consolidated previous close
-- price and previous close price date information for CTA eligible Equity, Local Issues and Bonds

siac_cts_output_cta_v2_11_b.consolidated_start_of_day_summary_message = {}

-- Size: Consolidated Start Of Day Summary Message
siac_cts_output_cta_v2_11_b.consolidated_start_of_day_summary_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.summary_participant_id.size + 
  siac_cts_output_cta_v2_11_b.previous_close_price_date.size + 
  siac_cts_output_cta_v2_11_b.previous_close_price.size + 
  siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_11_b.financial_status_indicator.size + 
  siac_cts_output_cta_v2_11_b.number_of_participants.size

-- Display: Consolidated Start Of Day Summary Message
siac_cts_output_cta_v2_11_b.consolidated_start_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Start Of Day Summary Message
siac_cts_output_cta_v2_11_b.consolidated_start_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Summary Participant Id: Char
  index, summary_participant_id = siac_cts_output_cta_v2_11_b.summary_participant_id.dissect(buffer, index, packet, parent)

  -- Previous Close Price Date: Integer
  index, previous_close_price_date = siac_cts_output_cta_v2_11_b.previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Previous Close Price: Long
  index, previous_close_price = siac_cts_output_cta_v2_11_b.previous_close_price.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_11_b.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Number Of Participants: Byte
  index, number_of_participants = siac_cts_output_cta_v2_11_b.number_of_participants.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated Start Of Day Summary Message
siac_cts_output_cta_v2_11_b.consolidated_start_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.consolidated_start_of_day_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.consolidated_start_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.consolidated_start_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.consolidated_start_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Summary Message Payload: Branch

siac_cts_output_cta_v2_11_b.summary_message_payload = {}

-- Dispatch: Summary Message Payload
siac_cts_output_cta_v2_11_b.summary_message_payload.dispatch = {
  ["A"] = siac_cts_output_cta_v2_11_b.consolidated_start_of_day_summary_message.dissect,
  ["B"] = siac_cts_output_cta_v2_11_b.participant_start_of_day_summary_message.dissect,
  ["C"] = siac_cts_output_cta_v2_11_b.consolidated_end_of_day_summary_message.dissect,
  ["T"] = siac_cts_output_cta_v2_11_b.fractional_consolidated_end_of_day_summary_message.dissect,
  ["D"] = siac_cts_output_cta_v2_11_b.participant_end_of_day_summary_message.dissect,
  ["P"] = siac_cts_output_cta_v2_11_b.fractional_participant_end_of_day_summary_message.dissect,
}

-- Dissect: Summary Message Payload
siac_cts_output_cta_v2_11_b.summary_message_payload.dissect = function(buffer, offset, packet, parent, summary_message_type)
  local dissect = siac_cts_output_cta_v2_11_b.summary_message_payload.dispatch[summary_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Summary Message: Summary Category Summary Messages Are Used To Provide Cta Eligible Equity Local
-- Issue And Bond Summary Information By Security

siac_cts_output_cta_v2_11_b.summary_message = {}

-- Calculate size of: Summary Message
siac_cts_output_cta_v2_11_b.summary_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cts_output_cta_v2_11_b.summary_message_type.size

  -- Calculate runtime size of Summary Message Payload field
  local summary_message_payload_offset = offset + index
  local summary_message_payload_type = buffer(summary_message_payload_offset - 1, 1):string()
  index = index + siac_cts_output_cta_v2_11_b.summary_message_payload.size(buffer, summary_message_payload_offset, summary_message_payload_type)

  return index
end

-- Display: Summary Message
siac_cts_output_cta_v2_11_b.summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Summary Message
siac_cts_output_cta_v2_11_b.summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Summary Message Type: Char
  index, summary_message_type = siac_cts_output_cta_v2_11_b.summary_message_type.dissect(buffer, index, packet, parent)

  -- Summary Message Payload: Runtime Type with 6 branches
  index = siac_cts_output_cta_v2_11_b.summary_message_payload.dissect(buffer, index, packet, parent, summary_message_type)

  return index
end

-- Dissect: Summary Message
siac_cts_output_cta_v2_11_b.summary_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Prior Day Trade Date and Time: The date and time the prior day trade was executed

siac_cts_output_cta_v2_11_b.prior_day_trade_date_and_time = {}

-- Size: Prior Day Trade Date and Time
siac_cts_output_cta_v2_11_b.prior_day_trade_date_and_time.size =
  siac_cts_output_cta_v2_11_b.seconds.size + 
  siac_cts_output_cta_v2_11_b.nanoseconds.size

-- Display: Prior Day Trade Date and Time
siac_cts_output_cta_v2_11_b.prior_day_trade_date_and_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil or value == UInt64(0) then
    return "Not Applicable"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cts_output_cta_v2_11_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Prior Day Trade Date and Time
siac_cts_output_cta_v2_11_b.prior_day_trade_date_and_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: unsigned integer
  index, seconds = siac_cts_output_cta_v2_11_b.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: unsigned integer
  index, nanoseconds = siac_cts_output_cta_v2_11_b.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local prior_day_trade_date_and_time = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, prior_day_trade_date_and_time
end

-- Dissect: Prior Day Trade Date and Time
siac_cts_output_cta_v2_11_b.prior_day_trade_date_and_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cts_output_cta_v2_11_b.prior_day_trade_date_and_time.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cts_output_cta_v2_11_b.fields.prior_day_trade_date_and_time_utc
    if siac_cts_output_cta_v2_11_b.timestamp_format == 2 then field = omi_siac_cts_output_cta_v2_11_b.fields.prior_day_trade_date_and_time end
    if seconds == 0 and nanoseconds == 0 then
      -- Null: keeps the field's type, reads as its name
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(0, 0))
      parent:set_text("Prior Day Trade Date and Time: Not Applicable")
    else
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    end
    local index = siac_cts_output_cta_v2_11_b.prior_day_trade_date_and_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.prior_day_trade_date_and_time.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Prior Day Trade Cancel Error Message: Used to report the cancellation of a trade or
-- error a trade that never took place but was reported, for transactions originally reported
-- earlier than the current day. Volume is represented as a fractional value

siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_cancel_error_message = {}

-- Size: Fractional Prior Day Trade Cancel Error Message
siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_cancel_error_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.sale_condition_4.size + 
  siac_cts_output_cta_v2_11_b.trade_price.size + 
  siac_cts_output_cta_v2_11_b.fractional_trade_volume.size + 
  siac_cts_output_cta_v2_11_b.sellers_sale_days.size + 
  siac_cts_output_cta_v2_11_b.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_11_b.prior_day_trade_date_and_time.size + 
  siac_cts_output_cta_v2_11_b.cancel_error_action.size

-- Display: Fractional Prior Day Trade Cancel Error Message
siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_cancel_error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Prior Day Trade Cancel Error Message
siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_cancel_error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Condition 4: Struct of 4 fields
  index, sale_condition_4 = siac_cts_output_cta_v2_11_b.sale_condition_4.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_11_b.trade_price.dissect(buffer, index, packet, parent)

  -- Fractional Trade Volume: Long
  index, fractional_trade_volume = siac_cts_output_cta_v2_11_b.fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_11_b.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_11_b.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Prior Day Trade Date and Time: Struct of 2 fields
  index, prior_day_trade_date_and_time = siac_cts_output_cta_v2_11_b.prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  -- Cancel Error Action: Char
  index, cancel_error_action = siac_cts_output_cta_v2_11_b.cancel_error_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Prior Day Trade Cancel Error Message
siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_cancel_error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.fractional_prior_day_trade_cancel_error_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_cancel_error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_cancel_error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_cancel_error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Prior Day Trade Message: Used to report a CTA Equity, Local Issue or Bond transaction
-- which occurred earlier than the current trading day and was not reported. Volume is represented
-- as a fractional value

siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_message = {}

-- Size: Fractional Prior Day Trade Message
siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.sale_condition_4.size + 
  siac_cts_output_cta_v2_11_b.trade_price.size + 
  siac_cts_output_cta_v2_11_b.fractional_trade_volume.size + 
  siac_cts_output_cta_v2_11_b.sellers_sale_days.size + 
  siac_cts_output_cta_v2_11_b.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_11_b.prior_day_trade_date_and_time.size

-- Display: Fractional Prior Day Trade Message
siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Prior Day Trade Message
siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Condition 4: Struct of 4 fields
  index, sale_condition_4 = siac_cts_output_cta_v2_11_b.sale_condition_4.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_11_b.trade_price.dissect(buffer, index, packet, parent)

  -- Fractional Trade Volume: Long
  index, fractional_trade_volume = siac_cts_output_cta_v2_11_b.fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_11_b.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_11_b.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Prior Day Trade Date and Time: Struct of 2 fields
  index, prior_day_trade_date_and_time = siac_cts_output_cta_v2_11_b.prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Prior Day Trade Message
siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.fractional_prior_day_trade_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Original Prior Day Trade Date and Time: The original prior day trade date and time

siac_cts_output_cta_v2_11_b.original_prior_day_trade_date_and_time = {}

-- Size: Original Prior Day Trade Date and Time
siac_cts_output_cta_v2_11_b.original_prior_day_trade_date_and_time.size =
  siac_cts_output_cta_v2_11_b.seconds.size + 
  siac_cts_output_cta_v2_11_b.nanoseconds.size

-- Display: Original Prior Day Trade Date and Time
siac_cts_output_cta_v2_11_b.original_prior_day_trade_date_and_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil or value == UInt64(0) then
    return "Not Applicable"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cts_output_cta_v2_11_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Original Prior Day Trade Date and Time
siac_cts_output_cta_v2_11_b.original_prior_day_trade_date_and_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: unsigned integer
  index, seconds = siac_cts_output_cta_v2_11_b.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: unsigned integer
  index, nanoseconds = siac_cts_output_cta_v2_11_b.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local original_prior_day_trade_date_and_time = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, original_prior_day_trade_date_and_time
end

-- Dissect: Original Prior Day Trade Date and Time
siac_cts_output_cta_v2_11_b.original_prior_day_trade_date_and_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cts_output_cta_v2_11_b.original_prior_day_trade_date_and_time.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cts_output_cta_v2_11_b.fields.original_prior_day_trade_date_and_time_utc
    if siac_cts_output_cta_v2_11_b.timestamp_format == 2 then field = omi_siac_cts_output_cta_v2_11_b.fields.original_prior_day_trade_date_and_time end
    if seconds == 0 and nanoseconds == 0 then
      -- Null: keeps the field's type, reads as its name
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(0, 0))
      parent:set_text("Original Prior Day Trade Date and Time: Not Applicable")
    else
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    end
    local index = siac_cts_output_cta_v2_11_b.original_prior_day_trade_date_and_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.original_prior_day_trade_date_and_time.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Corrected Prior Day Trade Date and Time: The corrected prior day trade date and time

siac_cts_output_cta_v2_11_b.corrected_prior_day_trade_date_and_time = {}

-- Size: Corrected Prior Day Trade Date and Time
siac_cts_output_cta_v2_11_b.corrected_prior_day_trade_date_and_time.size =
  siac_cts_output_cta_v2_11_b.seconds.size + 
  siac_cts_output_cta_v2_11_b.nanoseconds.size

-- Display: Corrected Prior Day Trade Date and Time
siac_cts_output_cta_v2_11_b.corrected_prior_day_trade_date_and_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil or value == UInt64(0) then
    return "Not Applicable"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cts_output_cta_v2_11_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Corrected Prior Day Trade Date and Time
siac_cts_output_cta_v2_11_b.corrected_prior_day_trade_date_and_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: unsigned integer
  index, seconds = siac_cts_output_cta_v2_11_b.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: unsigned integer
  index, nanoseconds = siac_cts_output_cta_v2_11_b.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local corrected_prior_day_trade_date_and_time = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, corrected_prior_day_trade_date_and_time
end

-- Dissect: Corrected Prior Day Trade Date and Time
siac_cts_output_cta_v2_11_b.corrected_prior_day_trade_date_and_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cts_output_cta_v2_11_b.corrected_prior_day_trade_date_and_time.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cts_output_cta_v2_11_b.fields.corrected_prior_day_trade_date_and_time_utc
    if siac_cts_output_cta_v2_11_b.timestamp_format == 2 then field = omi_siac_cts_output_cta_v2_11_b.fields.corrected_prior_day_trade_date_and_time end
    if seconds == 0 and nanoseconds == 0 then
      -- Null: keeps the field's type, reads as its name
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(0, 0))
      parent:set_text("Corrected Prior Day Trade Date and Time: Not Applicable")
    else
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    end
    local index = siac_cts_output_cta_v2_11_b.corrected_prior_day_trade_date_and_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.corrected_prior_day_trade_date_and_time.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Prior Day Trade Correction Message: Used to correct a transaction originally reported
-- on a trading day earlier than the current trading day. Volume is represented as a fractional
-- value

siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_correction_message = {}

-- Size: Fractional Prior Day Trade Correction Message
siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_correction_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.corrected_sale_condition.size + 
  siac_cts_output_cta_v2_11_b.corrected_trade_price.size + 
  siac_cts_output_cta_v2_11_b.corrected_fractional_trade_volume.size + 
  siac_cts_output_cta_v2_11_b.corrected_sellers_sale_days.size + 
  siac_cts_output_cta_v2_11_b.corrected_stop_stock_indicator.size + 
  siac_cts_output_cta_v2_11_b.corrected_trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_11_b.corrected_short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.corrected_prior_day_trade_date_and_time.size + 
  siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_11_b.original_sale_condition.size + 
  siac_cts_output_cta_v2_11_b.original_trade_price.size + 
  siac_cts_output_cta_v2_11_b.original_fractional_trade_volume.size + 
  siac_cts_output_cta_v2_11_b.original_sellers_sale_days.size + 
  siac_cts_output_cta_v2_11_b.original_stop_stock_indicator.size + 
  siac_cts_output_cta_v2_11_b.original_trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_11_b.original_short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.original_prior_day_trade_date_and_time.size

-- Display: Fractional Prior Day Trade Correction Message
siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Prior Day Trade Correction Message
siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Corrected Sale Condition: Char[]
  index, corrected_sale_condition = siac_cts_output_cta_v2_11_b.corrected_sale_condition.dissect(buffer, index, packet, parent)

  -- Corrected Trade Price: Long
  index, corrected_trade_price = siac_cts_output_cta_v2_11_b.corrected_trade_price.dissect(buffer, index, packet, parent)

  -- Corrected Fractional Trade Volume: Long
  index, corrected_fractional_trade_volume = siac_cts_output_cta_v2_11_b.corrected_fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Corrected Sellers Sale Days: Byte
  index, corrected_sellers_sale_days = siac_cts_output_cta_v2_11_b.corrected_sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Corrected Stop Stock Indicator: Char
  index, corrected_stop_stock_indicator = siac_cts_output_cta_v2_11_b.corrected_stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Corrected Trade Through Exempt Indicator: Char
  index, corrected_trade_through_exempt_indicator = siac_cts_output_cta_v2_11_b.corrected_trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Corrected Short Sale Restriction Indicator: Char
  index, corrected_short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.corrected_short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Corrected Prior Day Trade Date and Time: Struct of 2 fields
  index, corrected_prior_day_trade_date_and_time = siac_cts_output_cta_v2_11_b.corrected_prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Original Sale Condition: Char[]
  index, original_sale_condition = siac_cts_output_cta_v2_11_b.original_sale_condition.dissect(buffer, index, packet, parent)

  -- Original Trade Price: Long
  index, original_trade_price = siac_cts_output_cta_v2_11_b.original_trade_price.dissect(buffer, index, packet, parent)

  -- Original Fractional Trade Volume: Long
  index, original_fractional_trade_volume = siac_cts_output_cta_v2_11_b.original_fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Original Sellers Sale Days: Byte
  index, original_sellers_sale_days = siac_cts_output_cta_v2_11_b.original_sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Original Stop Stock Indicator: Char
  index, original_stop_stock_indicator = siac_cts_output_cta_v2_11_b.original_stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Original Trade Through Exempt Indicator: Char
  index, original_trade_through_exempt_indicator = siac_cts_output_cta_v2_11_b.original_trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Original Short Sale Restriction Indicator: Char
  index, original_short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.original_short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Original Prior Day Trade Date and Time: Struct of 2 fields
  index, original_prior_day_trade_date_and_time = siac_cts_output_cta_v2_11_b.original_prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Prior Day Trade Correction Message
siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.fractional_prior_day_trade_correction_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Prior Day Trade Cancel Error Message: Used to report the cancellation of a trade or error a trade
-- that never took place but was reported, for transactions originally reported earlier than the
-- current day. To be descoped when Fractional Trade Volume publication is activated

siac_cts_output_cta_v2_11_b.prior_day_trade_cancel_error_message = {}

-- Size: Prior Day Trade Cancel Error Message
siac_cts_output_cta_v2_11_b.prior_day_trade_cancel_error_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.sale_condition_4.size + 
  siac_cts_output_cta_v2_11_b.trade_price.size + 
  siac_cts_output_cta_v2_11_b.trade_volume.size + 
  siac_cts_output_cta_v2_11_b.sellers_sale_days.size + 
  siac_cts_output_cta_v2_11_b.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_11_b.prior_day_trade_date_and_time.size + 
  siac_cts_output_cta_v2_11_b.cancel_error_action.size

-- Display: Prior Day Trade Cancel Error Message
siac_cts_output_cta_v2_11_b.prior_day_trade_cancel_error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Prior Day Trade Cancel Error Message
siac_cts_output_cta_v2_11_b.prior_day_trade_cancel_error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Condition 4: Struct of 4 fields
  index, sale_condition_4 = siac_cts_output_cta_v2_11_b.sale_condition_4.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_11_b.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: Integer
  index, trade_volume = siac_cts_output_cta_v2_11_b.trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_11_b.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_11_b.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Prior Day Trade Date and Time: Struct of 2 fields
  index, prior_day_trade_date_and_time = siac_cts_output_cta_v2_11_b.prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  -- Cancel Error Action: Char
  index, cancel_error_action = siac_cts_output_cta_v2_11_b.cancel_error_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Prior Day Trade Cancel Error Message
siac_cts_output_cta_v2_11_b.prior_day_trade_cancel_error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.prior_day_trade_cancel_error_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.prior_day_trade_cancel_error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.prior_day_trade_cancel_error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.prior_day_trade_cancel_error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Prior Day Trade Message: Used to report a CTA Equity, Local Issue or Bond transaction which
-- occurred earlier than the current trading day and was not reported. To be descoped when
-- Fractional Trade Volume publication is activated

siac_cts_output_cta_v2_11_b.prior_day_trade_message = {}

-- Size: Prior Day Trade Message
siac_cts_output_cta_v2_11_b.prior_day_trade_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.sale_condition_4.size + 
  siac_cts_output_cta_v2_11_b.trade_price.size + 
  siac_cts_output_cta_v2_11_b.trade_volume.size + 
  siac_cts_output_cta_v2_11_b.sellers_sale_days.size + 
  siac_cts_output_cta_v2_11_b.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_11_b.prior_day_trade_date_and_time.size

-- Display: Prior Day Trade Message
siac_cts_output_cta_v2_11_b.prior_day_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Prior Day Trade Message
siac_cts_output_cta_v2_11_b.prior_day_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Condition 4: Struct of 4 fields
  index, sale_condition_4 = siac_cts_output_cta_v2_11_b.sale_condition_4.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_11_b.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: Integer
  index, trade_volume = siac_cts_output_cta_v2_11_b.trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_11_b.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_11_b.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_11_b.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Prior Day Trade Date and Time: Struct of 2 fields
  index, prior_day_trade_date_and_time = siac_cts_output_cta_v2_11_b.prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Prior Day Trade Message
siac_cts_output_cta_v2_11_b.prior_day_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.prior_day_trade_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.prior_day_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.prior_day_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.prior_day_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Prior Day Trade Correction Message: Used to correct a transaction originally reported on a
-- trading day earlier than the current trading day. To be descoped when Fractional Trade Volume
-- publication is activated

siac_cts_output_cta_v2_11_b.prior_day_trade_correction_message = {}

-- Size: Prior Day Trade Correction Message
siac_cts_output_cta_v2_11_b.prior_day_trade_correction_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.corrected_sale_condition.size + 
  siac_cts_output_cta_v2_11_b.corrected_trade_price.size + 
  siac_cts_output_cta_v2_11_b.corrected_trade_volume.size + 
  siac_cts_output_cta_v2_11_b.corrected_sellers_sale_days.size + 
  siac_cts_output_cta_v2_11_b.corrected_stop_stock_indicator.size + 
  siac_cts_output_cta_v2_11_b.corrected_trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_11_b.corrected_short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.corrected_prior_day_trade_date_and_time.size + 
  siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_11_b.original_sale_condition.size + 
  siac_cts_output_cta_v2_11_b.original_trade_price.size + 
  siac_cts_output_cta_v2_11_b.original_trade_volume.size + 
  siac_cts_output_cta_v2_11_b.original_sellers_sale_days.size + 
  siac_cts_output_cta_v2_11_b.original_stop_stock_indicator.size + 
  siac_cts_output_cta_v2_11_b.original_trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_11_b.original_short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.original_prior_day_trade_date_and_time.size

-- Display: Prior Day Trade Correction Message
siac_cts_output_cta_v2_11_b.prior_day_trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Prior Day Trade Correction Message
siac_cts_output_cta_v2_11_b.prior_day_trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Corrected Sale Condition: Char[]
  index, corrected_sale_condition = siac_cts_output_cta_v2_11_b.corrected_sale_condition.dissect(buffer, index, packet, parent)

  -- Corrected Trade Price: Long
  index, corrected_trade_price = siac_cts_output_cta_v2_11_b.corrected_trade_price.dissect(buffer, index, packet, parent)

  -- Corrected Trade Volume: Integer
  index, corrected_trade_volume = siac_cts_output_cta_v2_11_b.corrected_trade_volume.dissect(buffer, index, packet, parent)

  -- Corrected Sellers Sale Days: Byte
  index, corrected_sellers_sale_days = siac_cts_output_cta_v2_11_b.corrected_sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Corrected Stop Stock Indicator: Char
  index, corrected_stop_stock_indicator = siac_cts_output_cta_v2_11_b.corrected_stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Corrected Trade Through Exempt Indicator: Char
  index, corrected_trade_through_exempt_indicator = siac_cts_output_cta_v2_11_b.corrected_trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Corrected Short Sale Restriction Indicator: Char
  index, corrected_short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.corrected_short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Corrected Prior Day Trade Date and Time: Struct of 2 fields
  index, corrected_prior_day_trade_date_and_time = siac_cts_output_cta_v2_11_b.corrected_prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_11_b.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Original Sale Condition: Char[]
  index, original_sale_condition = siac_cts_output_cta_v2_11_b.original_sale_condition.dissect(buffer, index, packet, parent)

  -- Original Trade Price: Long
  index, original_trade_price = siac_cts_output_cta_v2_11_b.original_trade_price.dissect(buffer, index, packet, parent)

  -- Original Trade Volume: Integer
  index, original_trade_volume = siac_cts_output_cta_v2_11_b.original_trade_volume.dissect(buffer, index, packet, parent)

  -- Original Sellers Sale Days: Byte
  index, original_sellers_sale_days = siac_cts_output_cta_v2_11_b.original_sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Original Stop Stock Indicator: Char
  index, original_stop_stock_indicator = siac_cts_output_cta_v2_11_b.original_stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Original Trade Through Exempt Indicator: Char
  index, original_trade_through_exempt_indicator = siac_cts_output_cta_v2_11_b.original_trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Original Short Sale Restriction Indicator: Char
  index, original_short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.original_short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Original Prior Day Trade Date and Time: Struct of 2 fields
  index, original_prior_day_trade_date_and_time = siac_cts_output_cta_v2_11_b.original_prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Prior Day Trade Correction Message
siac_cts_output_cta_v2_11_b.prior_day_trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.prior_day_trade_correction_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.prior_day_trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.prior_day_trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.prior_day_trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Prior Day Message Payload: Branch

siac_cts_output_cta_v2_11_b.prior_day_message_payload = {}

-- Dispatch: Prior Day Message Payload
siac_cts_output_cta_v2_11_b.prior_day_message_payload.dispatch = {
  ["C"] = siac_cts_output_cta_v2_11_b.prior_day_trade_correction_message.dissect,
  ["T"] = siac_cts_output_cta_v2_11_b.prior_day_trade_message.dissect,
  ["X"] = siac_cts_output_cta_v2_11_b.prior_day_trade_cancel_error_message.dissect,
  ["O"] = siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_correction_message.dissect,
  ["R"] = siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_message.dissect,
  ["E"] = siac_cts_output_cta_v2_11_b.fractional_prior_day_trade_cancel_error_message.dissect,
}

-- Dissect: Prior Day Message Payload
siac_cts_output_cta_v2_11_b.prior_day_message_payload.dissect = function(buffer, offset, packet, parent, prior_day_message_type)
  local dissect = siac_cts_output_cta_v2_11_b.prior_day_message_payload.dispatch[prior_day_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Prior Day Message: Prior Day Category Prior Day Messages Are Used To Report Cta Eligible Equity
-- Local Issue Or Bond Trades Corrections Cancels Or Errors For Transactions That Occurred Earlier
-- Than The Current Trading Day And Had Not Been Reported

siac_cts_output_cta_v2_11_b.prior_day_message = {}

-- Calculate size of: Prior Day Message
siac_cts_output_cta_v2_11_b.prior_day_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cts_output_cta_v2_11_b.prior_day_message_type.size

  -- Calculate runtime size of Prior Day Message Payload field
  local prior_day_message_payload_offset = offset + index
  local prior_day_message_payload_type = buffer(prior_day_message_payload_offset - 1, 1):string()
  index = index + siac_cts_output_cta_v2_11_b.prior_day_message_payload.size(buffer, prior_day_message_payload_offset, prior_day_message_payload_type)

  return index
end

-- Display: Prior Day Message
siac_cts_output_cta_v2_11_b.prior_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Prior Day Message
siac_cts_output_cta_v2_11_b.prior_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Prior Day Message Type: Char
  index, prior_day_message_type = siac_cts_output_cta_v2_11_b.prior_day_message_type.dissect(buffer, index, packet, parent)

  -- Prior Day Message Payload: Runtime Type with 6 branches
  index = siac_cts_output_cta_v2_11_b.prior_day_message_payload.dissect(buffer, index, packet, parent, prior_day_message_type)

  return index
end

-- Dissect: Prior Day Message
siac_cts_output_cta_v2_11_b.prior_day_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.prior_day_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.prior_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.prior_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.prior_day_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Crossing Session Summary Message: Used to report the total volume and dollar value of trades
-- transacted after the close of a Participant's regular session

siac_cts_output_cta_v2_11_b.crossing_session_summary_message = {}

-- Size: Crossing Session Summary Message
siac_cts_output_cta_v2_11_b.crossing_session_summary_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.crossing_session_i_total_trades_volume.size + 
  siac_cts_output_cta_v2_11_b.crossing_session_ii_dollar_value.size + 
  siac_cts_output_cta_v2_11_b.crossing_session_ii_total_trades_volume.size

-- Display: Crossing Session Summary Message
siac_cts_output_cta_v2_11_b.crossing_session_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Crossing Session Summary Message
siac_cts_output_cta_v2_11_b.crossing_session_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Crossing Session I Total Trades Volume: Long
  index, crossing_session_i_total_trades_volume = siac_cts_output_cta_v2_11_b.crossing_session_i_total_trades_volume.dissect(buffer, index, packet, parent)

  -- Crossing Session Ii Dollar Value: Long
  index, crossing_session_ii_dollar_value = siac_cts_output_cta_v2_11_b.crossing_session_ii_dollar_value.dissect(buffer, index, packet, parent)

  -- Crossing Session Ii Total Trades Volume: Long
  index, crossing_session_ii_total_trades_volume = siac_cts_output_cta_v2_11_b.crossing_session_ii_total_trades_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Crossing Session Summary Message
siac_cts_output_cta_v2_11_b.crossing_session_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.crossing_session_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.crossing_session_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.crossing_session_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.crossing_session_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Approximate Trades And Total Dollar Value Message: Allows a Participant to report the total
-- trades and total dollar value of trades at their respective market centers

siac_cts_output_cta_v2_11_b.approximate_trades_and_total_dollar_value_message = {}

-- Size: Approximate Trades And Total Dollar Value Message
siac_cts_output_cta_v2_11_b.approximate_trades_and_total_dollar_value_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.total_trades.size + 
  siac_cts_output_cta_v2_11_b.dollar_value.size

-- Display: Approximate Trades And Total Dollar Value Message
siac_cts_output_cta_v2_11_b.approximate_trades_and_total_dollar_value_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Approximate Trades And Total Dollar Value Message
siac_cts_output_cta_v2_11_b.approximate_trades_and_total_dollar_value_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Total Trades: Integer
  index, total_trades = siac_cts_output_cta_v2_11_b.total_trades.dissect(buffer, index, packet, parent)

  -- Dollar Value: Long
  index, dollar_value = siac_cts_output_cta_v2_11_b.dollar_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Approximate Trades And Total Dollar Value Message
siac_cts_output_cta_v2_11_b.approximate_trades_and_total_dollar_value_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.approximate_trades_and_total_dollar_value_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.approximate_trades_and_total_dollar_value_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.approximate_trades_and_total_dollar_value_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.approximate_trades_and_total_dollar_value_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Participant: Active Participants

siac_cts_output_cta_v2_11_b.participant = {}

-- Size: Participant
siac_cts_output_cta_v2_11_b.participant.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.fractional_trade_total_volume.size

-- Display: Participant
siac_cts_output_cta_v2_11_b.participant.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Participant
siac_cts_output_cta_v2_11_b.participant.fields = function(buffer, offset, packet, parent, participant_index)
  local index = offset

  -- Implicit Participant Index
  if participant_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.participant_index, participant_index)
    tree.set_generated(iteration)
  end

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Fractional Trade Total Volume: Long
  index, fractional_trade_total_volume = siac_cts_output_cta_v2_11_b.fractional_trade_total_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Participant
siac_cts_output_cta_v2_11_b.participant.dissect = function(buffer, offset, packet, parent, participant_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.participant, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.participant.fields(buffer, offset, packet, parent, participant_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.participant.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.participant.fields(buffer, offset, packet, parent, participant_index)
  end
end

-- ***********************************************************************
-- Fractional Approximate Adjusted Volume Market Center Message: Used to report the volume of
-- adjusted trading activity for each Participant. Volume is represented as a fractional value

siac_cts_output_cta_v2_11_b.fractional_approximate_adjusted_volume_market_center_message = {}

-- Calculate size of: Fractional Approximate Adjusted Volume Market Center Message
siac_cts_output_cta_v2_11_b.fractional_approximate_adjusted_volume_market_center_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cts_output_cta_v2_11_b.participant_id.size

  index = index + siac_cts_output_cta_v2_11_b.timestamp_1.size

  index = index + siac_cts_output_cta_v2_11_b.message_id.size

  index = index + siac_cts_output_cta_v2_11_b.transaction_id.size

  index = index + siac_cts_output_cta_v2_11_b.participant_reference_number.size

  index = index + siac_cts_output_cta_v2_11_b.number_of_participants.size

  -- Calculate field size from count
  local participant_count = buffer(offset + index - 1, 1):uint()
  index = index + participant_count * 9

  return index
end

-- Display: Fractional Approximate Adjusted Volume Market Center Message
siac_cts_output_cta_v2_11_b.fractional_approximate_adjusted_volume_market_center_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Approximate Adjusted Volume Market Center Message
siac_cts_output_cta_v2_11_b.fractional_approximate_adjusted_volume_market_center_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Number Of Participants: Byte
  index, number_of_participants = siac_cts_output_cta_v2_11_b.number_of_participants.dissect(buffer, index, packet, parent)

  -- Repeating: Participant
  for participant_index = 1, number_of_participants do
    index, participant = siac_cts_output_cta_v2_11_b.participant.dissect(buffer, index, packet, parent, participant_index)
  end

  return index
end

-- Dissect: Fractional Approximate Adjusted Volume Market Center Message
siac_cts_output_cta_v2_11_b.fractional_approximate_adjusted_volume_market_center_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.fractional_approximate_adjusted_volume_market_center_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.fractional_approximate_adjusted_volume_market_center_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.fractional_approximate_adjusted_volume_market_center_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.fractional_approximate_adjusted_volume_market_center_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Approximate Volume Participant: Active Participants for Approximate Adjusted Volume Market Center

siac_cts_output_cta_v2_11_b.approximate_volume_participant = {}

-- Size: Approximate Volume Participant
siac_cts_output_cta_v2_11_b.approximate_volume_participant.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.trade_total_volume.size

-- Display: Approximate Volume Participant
siac_cts_output_cta_v2_11_b.approximate_volume_participant.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Approximate Volume Participant
siac_cts_output_cta_v2_11_b.approximate_volume_participant.fields = function(buffer, offset, packet, parent, approximate_volume_participant_index)
  local index = offset

  -- Implicit Approximate Volume Participant Index
  if approximate_volume_participant_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.approximate_volume_participant_index, approximate_volume_participant_index)
    tree.set_generated(iteration)
  end

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Trade Total Volume: Long
  index, trade_total_volume = siac_cts_output_cta_v2_11_b.trade_total_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Approximate Volume Participant
siac_cts_output_cta_v2_11_b.approximate_volume_participant.dissect = function(buffer, offset, packet, parent, approximate_volume_participant_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.approximate_volume_participant, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.approximate_volume_participant.fields(buffer, offset, packet, parent, approximate_volume_participant_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.approximate_volume_participant.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.approximate_volume_participant.fields(buffer, offset, packet, parent, approximate_volume_participant_index)
  end
end

-- ***********************************************************************
-- Approximate Adjusted Volume Market Center Message: Used to report the volume of adjusted trading
-- activity for each Participant. To be descoped when Fractional Trade Volume publication is
-- activated

siac_cts_output_cta_v2_11_b.approximate_adjusted_volume_market_center_message = {}

-- Calculate size of: Approximate Adjusted Volume Market Center Message
siac_cts_output_cta_v2_11_b.approximate_adjusted_volume_market_center_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cts_output_cta_v2_11_b.participant_id.size

  index = index + siac_cts_output_cta_v2_11_b.timestamp_1.size

  index = index + siac_cts_output_cta_v2_11_b.message_id.size

  index = index + siac_cts_output_cta_v2_11_b.transaction_id.size

  index = index + siac_cts_output_cta_v2_11_b.participant_reference_number.size

  index = index + siac_cts_output_cta_v2_11_b.number_of_participants.size

  -- Calculate field size from count
  local approximate_volume_participant_count = buffer(offset + index - 1, 1):uint()
  index = index + approximate_volume_participant_count * 9

  return index
end

-- Display: Approximate Adjusted Volume Market Center Message
siac_cts_output_cta_v2_11_b.approximate_adjusted_volume_market_center_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Approximate Adjusted Volume Market Center Message
siac_cts_output_cta_v2_11_b.approximate_adjusted_volume_market_center_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Number Of Participants: Byte
  index, number_of_participants = siac_cts_output_cta_v2_11_b.number_of_participants.dissect(buffer, index, packet, parent)

  -- Repeating: Approximate Volume Participant
  for approximate_volume_participant_index = 1, number_of_participants do
    index, approximate_volume_participant = siac_cts_output_cta_v2_11_b.approximate_volume_participant.dissect(buffer, index, packet, parent, approximate_volume_participant_index)
  end

  return index
end

-- Dissect: Approximate Adjusted Volume Market Center Message
siac_cts_output_cta_v2_11_b.approximate_adjusted_volume_market_center_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.approximate_adjusted_volume_market_center_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.approximate_adjusted_volume_market_center_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.approximate_adjusted_volume_market_center_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.approximate_adjusted_volume_market_center_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Wide Circuit Breaker Status Message: Reports the Market-Wide Circuit Breaker threshold
-- Level that has been breached

siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_status_message = {}

-- Size: Market Wide Circuit Breaker Status Message
siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_status_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_level_indicator.size + 
  siac_cts_output_cta_v2_11_b.reserved.size

-- Display: Market Wide Circuit Breaker Status Message
siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Wide Circuit Breaker Status Message
siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Market Wide Circuit Breaker Level Indicator: Char
  index, market_wide_circuit_breaker_level_indicator = siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_level_indicator.dissect(buffer, index, packet, parent)

  -- Reserved: Char
  if show.padding then
    index, reserved = siac_cts_output_cta_v2_11_b.reserved.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cts_output_cta_v2_11_b.reserved.size
  end

  return index
end

-- Dissect: Market Wide Circuit Breaker Status Message
siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.market_wide_circuit_breaker_status_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Wide Circuit Breaker Decline Level Status Message: Reports the calculated Level 1, Level 2
-- and Level 3 threshold values for the current trading day necessary to trigger a circuit breaker

siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_decline_level_status_message = {}

-- Size: Market Wide Circuit Breaker Decline Level Status Message
siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_decline_level_status_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.mwcb_level_1.size + 
  siac_cts_output_cta_v2_11_b.mwcb_level_2.size + 
  siac_cts_output_cta_v2_11_b.mwcb_level_3.size + 
  siac_cts_output_cta_v2_11_b.reserved.size

-- Display: Market Wide Circuit Breaker Decline Level Status Message
siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_decline_level_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Wide Circuit Breaker Decline Level Status Message
siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_decline_level_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Mwcb Level 1: Signed Long
  index, mwcb_level_1 = siac_cts_output_cta_v2_11_b.mwcb_level_1.dissect(buffer, index, packet, parent)

  -- Mwcb Level 2: Signed Long
  index, mwcb_level_2 = siac_cts_output_cta_v2_11_b.mwcb_level_2.dissect(buffer, index, packet, parent)

  -- Mwcb Level 3: Signed Long
  index, mwcb_level_3 = siac_cts_output_cta_v2_11_b.mwcb_level_3.dissect(buffer, index, packet, parent)

  -- Reserved: Char
  if show.padding then
    index, reserved = siac_cts_output_cta_v2_11_b.reserved.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cts_output_cta_v2_11_b.reserved.size
  end

  return index
end

-- Dissect: Market Wide Circuit Breaker Decline Level Status Message
siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_decline_level_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.market_wide_circuit_breaker_decline_level_status_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_decline_level_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_decline_level_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_decline_level_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Status Message Payload: Branch

siac_cts_output_cta_v2_11_b.market_status_message_payload = {}

-- Dispatch: Market Status Message Payload
siac_cts_output_cta_v2_11_b.market_status_message_payload.dispatch = {
  ["K"] = siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_decline_level_status_message.dissect,
  ["L"] = siac_cts_output_cta_v2_11_b.market_wide_circuit_breaker_status_message.dissect,
  ["N"] = siac_cts_output_cta_v2_11_b.approximate_adjusted_volume_market_center_message.dissect,
  ["V"] = siac_cts_output_cta_v2_11_b.fractional_approximate_adjusted_volume_market_center_message.dissect,
  ["O"] = siac_cts_output_cta_v2_11_b.approximate_trades_and_total_dollar_value_message.dissect,
  ["P"] = siac_cts_output_cta_v2_11_b.crossing_session_summary_message.dissect,
}

-- Dissect: Market Status Message Payload
siac_cts_output_cta_v2_11_b.market_status_message_payload.dissect = function(buffer, offset, packet, parent, market_status_message_type)
  local dissect = siac_cts_output_cta_v2_11_b.market_status_message_payload.dispatch[market_status_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Market Status Message: Market Status Category Market Status Messages Are Used To Provide Market
-- Data Information

siac_cts_output_cta_v2_11_b.market_status_message = {}

-- Calculate size of: Market Status Message
siac_cts_output_cta_v2_11_b.market_status_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cts_output_cta_v2_11_b.market_status_message_type.size

  -- Calculate runtime size of Market Status Message Payload field
  local market_status_message_payload_offset = offset + index
  local market_status_message_payload_type = buffer(market_status_message_payload_offset - 1, 1):string()
  index = index + siac_cts_output_cta_v2_11_b.market_status_message_payload.size(buffer, market_status_message_payload_offset, market_status_message_payload_type)

  return index
end

-- Display: Market Status Message
siac_cts_output_cta_v2_11_b.market_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Status Message
siac_cts_output_cta_v2_11_b.market_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Status Message Type: Char
  index, market_status_message_type = siac_cts_output_cta_v2_11_b.market_status_message_type.dissect(buffer, index, packet, parent)

  -- Market Status Message Payload: Runtime Type with 6 branches
  index = siac_cts_output_cta_v2_11_b.market_status_message_payload.dissect(buffer, index, packet, parent, market_status_message_type)

  return index
end

-- Dissect: Market Status Message
siac_cts_output_cta_v2_11_b.market_status_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.market_status_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.market_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.market_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.market_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bid And Offer Index Message: The Bid and Offer Index message contains the index Bid and Offer
-- index values

siac_cts_output_cta_v2_11_b.bid_and_offer_index_message = {}

-- Size: Bid And Offer Index Message
siac_cts_output_cta_v2_11_b.bid_and_offer_index_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.index_symbol.size + 
  siac_cts_output_cta_v2_11_b.bid_index_value.size + 
  siac_cts_output_cta_v2_11_b.offer_index_value.size

-- Display: Bid And Offer Index Message
siac_cts_output_cta_v2_11_b.bid_and_offer_index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bid And Offer Index Message
siac_cts_output_cta_v2_11_b.bid_and_offer_index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Index Symbol: Char[]
  index, index_symbol = siac_cts_output_cta_v2_11_b.index_symbol.dissect(buffer, index, packet, parent)

  -- Bid Index Value: Signed Long
  index, bid_index_value = siac_cts_output_cta_v2_11_b.bid_index_value.dissect(buffer, index, packet, parent)

  -- Offer Index Value: Signed Long
  index, offer_index_value = siac_cts_output_cta_v2_11_b.offer_index_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bid And Offer Index Message
siac_cts_output_cta_v2_11_b.bid_and_offer_index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.bid_and_offer_index_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.bid_and_offer_index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.bid_and_offer_index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.bid_and_offer_index_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Index Message: The Index message contains the index and the index value

siac_cts_output_cta_v2_11_b.index_message = {}

-- Size: Index Message
siac_cts_output_cta_v2_11_b.index_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.index_symbol.size + 
  siac_cts_output_cta_v2_11_b.index_value.size

-- Display: Index Message
siac_cts_output_cta_v2_11_b.index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Message
siac_cts_output_cta_v2_11_b.index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Index Symbol: Char[]
  index, index_symbol = siac_cts_output_cta_v2_11_b.index_symbol.dissect(buffer, index, packet, parent)

  -- Index Value: Signed Long
  index, index_value = siac_cts_output_cta_v2_11_b.index_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Index Message
siac_cts_output_cta_v2_11_b.index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.index_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.index_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Indices Message Payload: Branch

siac_cts_output_cta_v2_11_b.indices_message_payload = {}

-- Dispatch: Indices Message Payload
siac_cts_output_cta_v2_11_b.indices_message_payload.dispatch = {
  ["I"] = siac_cts_output_cta_v2_11_b.index_message.dissect,
  ["Q"] = siac_cts_output_cta_v2_11_b.bid_and_offer_index_message.dissect,
}

-- Dissect: Indices Message Payload
siac_cts_output_cta_v2_11_b.indices_message_payload.dissect = function(buffer, offset, packet, parent, indices_message_type)
  local dissect = siac_cts_output_cta_v2_11_b.indices_message_payload.dispatch[indices_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Indices Message: Index Category Index Messages Are Used To Provide Index Value Information Of A
-- Security

siac_cts_output_cta_v2_11_b.indices_message = {}

-- Calculate size of: Indices Message
siac_cts_output_cta_v2_11_b.indices_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cts_output_cta_v2_11_b.indices_message_type.size

  -- Calculate runtime size of Indices Message Payload field
  local indices_message_payload_offset = offset + index
  local indices_message_payload_type = buffer(indices_message_payload_offset - 1, 1):string()
  index = index + siac_cts_output_cta_v2_11_b.indices_message_payload.size(buffer, indices_message_payload_offset, indices_message_payload_type)

  return index
end

-- Display: Indices Message
siac_cts_output_cta_v2_11_b.indices_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Indices Message
siac_cts_output_cta_v2_11_b.indices_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Indices Message Type: Char
  index, indices_message_type = siac_cts_output_cta_v2_11_b.indices_message_type.dissect(buffer, index, packet, parent)

  -- Indices Message Payload: Runtime Type with 2 branches
  index = siac_cts_output_cta_v2_11_b.indices_message_payload.dissect(buffer, index, packet, parent, indices_message_type)

  return index
end

-- Dissect: Indices Message
siac_cts_output_cta_v2_11_b.indices_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.indices_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.indices_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.indices_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.indices_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Day Message: Transmitted over the multicast lines to advise all Data Recipients that there
-- are no further messages to be transmitted for the day

siac_cts_output_cta_v2_11_b.end_of_day_message = {}

-- Size: End Of Day Message
siac_cts_output_cta_v2_11_b.end_of_day_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size

-- Display: End Of Day Message
siac_cts_output_cta_v2_11_b.end_of_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Day Message
siac_cts_output_cta_v2_11_b.end_of_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Day Message
siac_cts_output_cta_v2_11_b.end_of_day_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.end_of_day_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.end_of_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.end_of_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.end_of_day_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Line Integrity Message: Transmitted over the multicast lines at frequent intervals to verify
-- continued integrity of multicast transmission

siac_cts_output_cta_v2_11_b.line_integrity_message = {}

-- Size: Line Integrity Message
siac_cts_output_cta_v2_11_b.line_integrity_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size

-- Display: Line Integrity Message
siac_cts_output_cta_v2_11_b.line_integrity_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Line Integrity Message
siac_cts_output_cta_v2_11_b.line_integrity_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Line Integrity Message
siac_cts_output_cta_v2_11_b.line_integrity_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.line_integrity_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.line_integrity_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.line_integrity_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.line_integrity_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Disaster Recovery Data Center Activation Message: Signifies that the Consolidated Tape System has
-- switched processing from the Primary Data Center to the Disaster Recovery Data Center

siac_cts_output_cta_v2_11_b.disaster_recovery_data_center_activation_message = {}

-- Size: Disaster Recovery Data Center Activation Message
siac_cts_output_cta_v2_11_b.disaster_recovery_data_center_activation_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size

-- Display: Disaster Recovery Data Center Activation Message
siac_cts_output_cta_v2_11_b.disaster_recovery_data_center_activation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Disaster Recovery Data Center Activation Message
siac_cts_output_cta_v2_11_b.disaster_recovery_data_center_activation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Disaster Recovery Data Center Activation Message
siac_cts_output_cta_v2_11_b.disaster_recovery_data_center_activation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.disaster_recovery_data_center_activation_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.disaster_recovery_data_center_activation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.disaster_recovery_data_center_activation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.disaster_recovery_data_center_activation_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reset Block Sequence Number Message: Transmitted when the Block Sequence Number on an output
-- multicast line requires resetting

siac_cts_output_cta_v2_11_b.reset_block_sequence_number_message = {}

-- Size: Reset Block Sequence Number Message
siac_cts_output_cta_v2_11_b.reset_block_sequence_number_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size

-- Display: Reset Block Sequence Number Message
siac_cts_output_cta_v2_11_b.reset_block_sequence_number_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reset Block Sequence Number Message
siac_cts_output_cta_v2_11_b.reset_block_sequence_number_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reset Block Sequence Number Message
siac_cts_output_cta_v2_11_b.reset_block_sequence_number_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.reset_block_sequence_number_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.reset_block_sequence_number_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.reset_block_sequence_number_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.reset_block_sequence_number_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Start Of Day Message: Signals the start of normal data dissemination over the multicast lines

siac_cts_output_cta_v2_11_b.start_of_day_message = {}

-- Size: Start Of Day Message
siac_cts_output_cta_v2_11_b.start_of_day_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size

-- Display: Start Of Day Message
siac_cts_output_cta_v2_11_b.start_of_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Day Message
siac_cts_output_cta_v2_11_b.start_of_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Day Message
siac_cts_output_cta_v2_11_b.start_of_day_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.start_of_day_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.start_of_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.start_of_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.start_of_day_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Control Message Payload: Branch

siac_cts_output_cta_v2_11_b.control_message_payload = {}

-- Dispatch: Control Message Payload
siac_cts_output_cta_v2_11_b.control_message_payload.dispatch = {
  ["A"] = siac_cts_output_cta_v2_11_b.start_of_day_message.dissect,
  ["L"] = siac_cts_output_cta_v2_11_b.reset_block_sequence_number_message.dissect,
  ["P"] = siac_cts_output_cta_v2_11_b.disaster_recovery_data_center_activation_message.dissect,
  ["T"] = siac_cts_output_cta_v2_11_b.line_integrity_message.dissect,
  ["Z"] = siac_cts_output_cta_v2_11_b.end_of_day_message.dissect,
}

-- Dissect: Control Message Payload
siac_cts_output_cta_v2_11_b.control_message_payload.dissect = function(buffer, offset, packet, parent, control_message_type)
  local dissect = siac_cts_output_cta_v2_11_b.control_message_payload.dispatch[control_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Control Message: Control Category

siac_cts_output_cta_v2_11_b.control_message = {}

-- Calculate size of: Control Message
siac_cts_output_cta_v2_11_b.control_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cts_output_cta_v2_11_b.control_message_type.size

  -- Calculate runtime size of Control Message Payload field
  local control_message_payload_offset = offset + index
  local control_message_payload_type = buffer(control_message_payload_offset - 1, 1):string()
  index = index + siac_cts_output_cta_v2_11_b.control_message_payload.size(buffer, control_message_payload_offset, control_message_payload_type)

  return index
end

-- Display: Control Message
siac_cts_output_cta_v2_11_b.control_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Control Message
siac_cts_output_cta_v2_11_b.control_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Control Message Type: Char
  index, control_message_type = siac_cts_output_cta_v2_11_b.control_message_type.dissect(buffer, index, packet, parent)

  -- Control Message Payload: Runtime Type with 5 branches
  index = siac_cts_output_cta_v2_11_b.control_message_payload.dissect(buffer, index, packet, parent, control_message_type)

  return index
end

-- Dissect: Control Message
siac_cts_output_cta_v2_11_b.control_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.control_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.control_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.control_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.control_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Reference Data Message

siac_cts_output_cta_v2_11_b.symbol_reference_data_message = {}

-- Size: Symbol Reference Data Message
siac_cts_output_cta_v2_11_b.symbol_reference_data_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cts_output_cta_v2_11_b.security_symbol.size + 
  siac_cts_output_cta_v2_11_b.prior_security_symbol.size + 
  siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_11_b.primary_listing_market_previous_closing_price.size + 
  siac_cts_output_cta_v2_11_b.consolidated_closing_price.size + 
  siac_cts_output_cta_v2_11_b.round_lot_size.size + 
  siac_cts_output_cta_v2_11_b.minimum_price_increment_indicator.size + 
  siac_cts_output_cta_v2_11_b.luld_tier.size + 
  siac_cts_output_cta_v2_11_b.luld_leverage_ratio.size + 
  siac_cts_output_cta_v2_11_b.test.size + 
  siac_cts_output_cta_v2_11_b.ipo.size + 
  siac_cts_output_cta_v2_11_b.financial_status_indicator.size + 
  siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_11_b.halt_reason.size + 
  siac_cts_output_cta_v2_11_b.instrument_type.size + 
  siac_cts_output_cta_v2_11_b.reserved.size + 
  siac_cts_output_cta_v2_11_b.second_reserved.size + 
  siac_cts_output_cta_v2_11_b.reserved_128.size

-- Display: Symbol Reference Data Message
siac_cts_output_cta_v2_11_b.symbol_reference_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Reference Data Message
siac_cts_output_cta_v2_11_b.symbol_reference_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Prior Security Symbol: Char[]
  index, prior_security_symbol = siac_cts_output_cta_v2_11_b.prior_security_symbol.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Previous Closing Price: Long
  index, primary_listing_market_previous_closing_price = siac_cts_output_cta_v2_11_b.primary_listing_market_previous_closing_price.dissect(buffer, index, packet, parent)

  -- Consolidated Closing Price: Long
  index, consolidated_closing_price = siac_cts_output_cta_v2_11_b.consolidated_closing_price.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Short
  index, round_lot_size = siac_cts_output_cta_v2_11_b.round_lot_size.dissect(buffer, index, packet, parent)

  -- Minimum Price Increment Indicator: Char
  index, minimum_price_increment_indicator = siac_cts_output_cta_v2_11_b.minimum_price_increment_indicator.dissect(buffer, index, packet, parent)

  -- Luld Tier: Char
  index, luld_tier = siac_cts_output_cta_v2_11_b.luld_tier.dissect(buffer, index, packet, parent)

  -- Luld Leverage Ratio: Integer
  index, luld_leverage_ratio = siac_cts_output_cta_v2_11_b.luld_leverage_ratio.dissect(buffer, index, packet, parent)

  -- Test: Char
  index, test = siac_cts_output_cta_v2_11_b.test.dissect(buffer, index, packet, parent)

  -- Ipo: Char
  index, ipo = siac_cts_output_cta_v2_11_b.ipo.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_11_b.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_11_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Halt Reason: Char
  index, halt_reason = siac_cts_output_cta_v2_11_b.halt_reason.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Reserved: Char
  if show.padding then
    index, reserved = siac_cts_output_cta_v2_11_b.reserved.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cts_output_cta_v2_11_b.reserved.size
  end

  -- Second Reserved: Char
  if show.padding then
    index, second_reserved = siac_cts_output_cta_v2_11_b.second_reserved.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cts_output_cta_v2_11_b.second_reserved.size
  end

  -- Reserved 128: Char[]
  if show.padding then
    index, reserved_128 = siac_cts_output_cta_v2_11_b.reserved_128.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cts_output_cta_v2_11_b.reserved_128.size
  end

  return index
end

-- Dissect: Symbol Reference Data Message
siac_cts_output_cta_v2_11_b.symbol_reference_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.symbol_reference_data_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.symbol_reference_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.symbol_reference_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.symbol_reference_data_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Start Of Day Summary Message: Used to signal the end of Start of Day Summary message
-- iterations

siac_cts_output_cta_v2_11_b.end_of_start_of_day_summary_message = {}

-- Size: End Of Start Of Day Summary Message
siac_cts_output_cta_v2_11_b.end_of_start_of_day_summary_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size

-- Display: End Of Start Of Day Summary Message
siac_cts_output_cta_v2_11_b.end_of_start_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Start Of Day Summary Message
siac_cts_output_cta_v2_11_b.end_of_start_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Start Of Day Summary Message
siac_cts_output_cta_v2_11_b.end_of_start_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.end_of_start_of_day_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.end_of_start_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.end_of_start_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.end_of_start_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Start Of Start Of Day Summary Message: Used to signal the start of Start of Day Summary message
-- iterations

siac_cts_output_cta_v2_11_b.start_of_start_of_day_summary_message = {}

-- Size: Start Of Start Of Day Summary Message
siac_cts_output_cta_v2_11_b.start_of_start_of_day_summary_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size

-- Display: Start Of Start Of Day Summary Message
siac_cts_output_cta_v2_11_b.start_of_start_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Start Of Day Summary Message
siac_cts_output_cta_v2_11_b.start_of_start_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Start Of Day Summary Message
siac_cts_output_cta_v2_11_b.start_of_start_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.start_of_start_of_day_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.start_of_start_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.start_of_start_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.start_of_start_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of End Of Day Summary Message: Used to signal the end of Consolidated End of Day Summary and
-- Participant End of Day Summary message iterations

siac_cts_output_cta_v2_11_b.end_of_end_of_day_summary_message = {}

-- Size: End Of End Of Day Summary Message
siac_cts_output_cta_v2_11_b.end_of_end_of_day_summary_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size

-- Display: End Of End Of Day Summary Message
siac_cts_output_cta_v2_11_b.end_of_end_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of End Of Day Summary Message
siac_cts_output_cta_v2_11_b.end_of_end_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of End Of Day Summary Message
siac_cts_output_cta_v2_11_b.end_of_end_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.end_of_end_of_day_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.end_of_end_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.end_of_end_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.end_of_end_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Start Of End Of Day Summary Message: Used to signal the start of Consolidated End of Day Summary
-- and Participant End of Day Summary message iterations

siac_cts_output_cta_v2_11_b.start_of_end_of_day_summary_message = {}

-- Size: Start Of End Of Day Summary Message
siac_cts_output_cta_v2_11_b.start_of_end_of_day_summary_message.size =
  siac_cts_output_cta_v2_11_b.participant_id.size + 
  siac_cts_output_cta_v2_11_b.timestamp_1.size + 
  siac_cts_output_cta_v2_11_b.message_id.size + 
  siac_cts_output_cta_v2_11_b.transaction_id.size + 
  siac_cts_output_cta_v2_11_b.participant_reference_number.size

-- Display: Start Of End Of Day Summary Message
siac_cts_output_cta_v2_11_b.start_of_end_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of End Of Day Summary Message
siac_cts_output_cta_v2_11_b.start_of_end_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of End Of Day Summary Message
siac_cts_output_cta_v2_11_b.start_of_end_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.start_of_end_of_day_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.start_of_end_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.start_of_end_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.start_of_end_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Administrative Message Payload: Branch

siac_cts_output_cta_v2_11_b.administrative_message_payload = {}

-- Dispatch: Administrative Message Payload
siac_cts_output_cta_v2_11_b.administrative_message_payload.dispatch = {
  ["A"] = siac_cts_output_cta_v2_11_b.start_of_end_of_day_summary_message.dissect,
  ["B"] = siac_cts_output_cta_v2_11_b.end_of_end_of_day_summary_message.dissect,
  ["C"] = siac_cts_output_cta_v2_11_b.start_of_start_of_day_summary_message.dissect,
  ["D"] = siac_cts_output_cta_v2_11_b.end_of_start_of_day_summary_message.dissect,
  ["S"] = siac_cts_output_cta_v2_11_b.symbol_reference_data_message.dissect,
}

-- Dissect: Administrative Message Payload
siac_cts_output_cta_v2_11_b.administrative_message_payload.dissect = function(buffer, offset, packet, parent, administrative_message_type)
  local dissect = siac_cts_output_cta_v2_11_b.administrative_message_payload.dispatch[administrative_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Administrative Message: Administrative Category

siac_cts_output_cta_v2_11_b.administrative_message = {}

-- Calculate size of: Administrative Message
siac_cts_output_cta_v2_11_b.administrative_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cts_output_cta_v2_11_b.administrative_message_type.size

  -- Calculate runtime size of Administrative Message Payload field
  local administrative_message_payload_offset = offset + index
  local administrative_message_payload_type = buffer(administrative_message_payload_offset - 1, 1):string()
  index = index + siac_cts_output_cta_v2_11_b.administrative_message_payload.size(buffer, administrative_message_payload_offset, administrative_message_payload_type)

  return index
end

-- Display: Administrative Message
siac_cts_output_cta_v2_11_b.administrative_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Administrative Message
siac_cts_output_cta_v2_11_b.administrative_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Administrative Message Type: Char
  index, administrative_message_type = siac_cts_output_cta_v2_11_b.administrative_message_type.dissect(buffer, index, packet, parent)

  -- Administrative Message Payload: Runtime Type with 5 branches
  index = siac_cts_output_cta_v2_11_b.administrative_message_payload.dissect(buffer, index, packet, parent, administrative_message_type)

  return index
end

-- Dissect: Administrative Message
siac_cts_output_cta_v2_11_b.administrative_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.administrative_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.administrative_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.administrative_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.administrative_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Category Payload: Branch

siac_cts_output_cta_v2_11_b.category_payload = {}

-- Dispatch: Category Payload
siac_cts_output_cta_v2_11_b.category_payload.dispatch = {
  ["A"] = siac_cts_output_cta_v2_11_b.administrative_message.dissect,
  ["C"] = siac_cts_output_cta_v2_11_b.control_message.dissect,
  ["I"] = siac_cts_output_cta_v2_11_b.indices_message.dissect,
  ["M"] = siac_cts_output_cta_v2_11_b.market_status_message.dissect,
  ["P"] = siac_cts_output_cta_v2_11_b.prior_day_message.dissect,
  ["S"] = siac_cts_output_cta_v2_11_b.summary_message.dissect,
  ["T"] = siac_cts_output_cta_v2_11_b.trade_message.dissect,
}

-- Dissect: Category Payload
siac_cts_output_cta_v2_11_b.category_payload.dissect = function(buffer, offset, packet, parent, message_category)
  local dissect = siac_cts_output_cta_v2_11_b.category_payload.dispatch[message_category]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message: Repeating message block

siac_cts_output_cta_v2_11_b.message = {}

-- Display: Message
siac_cts_output_cta_v2_11_b.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
siac_cts_output_cta_v2_11_b.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and siac_cts_output_cta_v2_11_b.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.message_sequence_number, UInt64.new(siac_cts_output_cta_v2_11_b.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = siac_cts_output_cta_v2_11_b.message_length.dissect(buffer, index, packet, parent)

  -- Message Category: 1 Byte Ascii String Enum with 7 values
  index, message_category = siac_cts_output_cta_v2_11_b.message_category.dissect(buffer, index, packet, parent)

  -- Category Payload: Runtime Type with 7 branches
  index = siac_cts_output_cta_v2_11_b.category_payload.dissect(buffer, index, packet, parent, message_category)

  return index
end

-- Dissect: Message
siac_cts_output_cta_v2_11_b.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.headers then
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(siac_cts_output_cta_v2_11_b.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_siac_cts_output_cta_v2_11_b.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_siac_cts_output_cta_v2_11_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = siac_cts_output_cta_v2_11_b.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(siac_cts_output_cta_v2_11_b.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_siac_cts_output_cta_v2_11_b.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_siac_cts_output_cta_v2_11_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- SIP Block Timestamp: Cta packet timestamp

siac_cts_output_cta_v2_11_b.sip_block_timestamp = {}

-- Size: SIP Block Timestamp
siac_cts_output_cta_v2_11_b.sip_block_timestamp.size =
  siac_cts_output_cta_v2_11_b.seconds.size + 
  siac_cts_output_cta_v2_11_b.nanoseconds.size

-- Display: SIP Block Timestamp
siac_cts_output_cta_v2_11_b.sip_block_timestamp.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cts_output_cta_v2_11_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: SIP Block Timestamp
siac_cts_output_cta_v2_11_b.sip_block_timestamp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: unsigned integer
  index, seconds = siac_cts_output_cta_v2_11_b.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: unsigned integer
  index, nanoseconds = siac_cts_output_cta_v2_11_b.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local sip_block_timestamp = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, sip_block_timestamp
end

-- Dissect: SIP Block Timestamp
siac_cts_output_cta_v2_11_b.sip_block_timestamp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cts_output_cta_v2_11_b.sip_block_timestamp.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cts_output_cta_v2_11_b.fields.sip_block_timestamp_utc
    if siac_cts_output_cta_v2_11_b.timestamp_format == 2 then field = omi_siac_cts_output_cta_v2_11_b.fields.sip_block_timestamp end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = siac_cts_output_cta_v2_11_b.sip_block_timestamp.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.sip_block_timestamp.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Block Header: Cta Output packet header

siac_cts_output_cta_v2_11_b.block_header = {}

-- Size: Block Header
siac_cts_output_cta_v2_11_b.block_header.size =
  siac_cts_output_cta_v2_11_b.version.size + 
  siac_cts_output_cta_v2_11_b.block_size.size + 
  siac_cts_output_cta_v2_11_b.data_feed_indicator.size + 
  siac_cts_output_cta_v2_11_b.retransmission_indicator.size + 
  siac_cts_output_cta_v2_11_b.block_sequence_number.size + 
  siac_cts_output_cta_v2_11_b.messages_in_block.size + 
  siac_cts_output_cta_v2_11_b.sip_block_timestamp.size + 
  siac_cts_output_cta_v2_11_b.block_checksum.size

-- Display: Block Header
siac_cts_output_cta_v2_11_b.block_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Block Header
siac_cts_output_cta_v2_11_b.block_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Version: unsigned integer
  index, version = siac_cts_output_cta_v2_11_b.version.dissect(buffer, index, packet, parent)

  -- Block Size: unsigned integer
  index, block_size = siac_cts_output_cta_v2_11_b.block_size.dissect(buffer, index, packet, parent)

  -- Data Feed Indicator: char
  index, data_feed_indicator = siac_cts_output_cta_v2_11_b.data_feed_indicator.dissect(buffer, index, packet, parent)

  -- Retransmission Indicator: char
  index, retransmission_indicator = siac_cts_output_cta_v2_11_b.retransmission_indicator.dissect(buffer, index, packet, parent)

  -- Block Sequence Number: unsigned integer
  index, block_sequence_number = siac_cts_output_cta_v2_11_b.block_sequence_number.dissect(buffer, index, packet, parent)

  -- Messages In Block: unsigned integer
  index, messages_in_block = siac_cts_output_cta_v2_11_b.messages_in_block.dissect(buffer, index, packet, parent)

  -- SIP Block Timestamp: Struct of 2 fields
  index, sip_block_timestamp = siac_cts_output_cta_v2_11_b.sip_block_timestamp.dissect(buffer, index, packet, parent)

  -- Block Checksum: unsigned integer
  index, block_checksum = siac_cts_output_cta_v2_11_b.block_checksum.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  siac_cts_output_cta_v2_11_b.packet_sequence = block_sequence_number

  return index
end

-- Dissect: Block Header
siac_cts_output_cta_v2_11_b.block_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_11_b.fields.block_header, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_11_b.block_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_11_b.block_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_11_b.block_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Cta Udp Packet

siac_cts_output_cta_v2_11_b.packet = {}

-- Verify required size of Udp packet
siac_cts_output_cta_v2_11_b.packet.requiredsize = function(buffer)
  return buffer:len() >= siac_cts_output_cta_v2_11_b.block_header.size
end

-- Dissect Packet
siac_cts_output_cta_v2_11_b.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Block Header: Struct of 8 fields
  index, block_header = siac_cts_output_cta_v2_11_b.block_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Messages In Block
  local messages_in_block = buffer(index - 11, 1):uint()

  -- Repeating: Message
  for message_index = 1, messages_in_block do

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):uint()

    -- Runtime Size Of: Message
    index, message = siac_cts_output_cta_v2_11_b.message.dissect(buffer, index, packet, parent, message_length, message_index)
  end

  -- Runtime optional field: Block Pad Byte
  local block_pad_byte = nil

  local block_pad_byte_exists = (index % 2 ~= 0)

  if block_pad_byte_exists then
    index, block_pad_byte = siac_cts_output_cta_v2_11_b.block_pad_byte.dissect(buffer, index, packet, parent)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_siac_cts_output_cta_v2_11_b.init()
end

-- Dissector for Siac Cts Output Cta 2.11.b
function omi_siac_cts_output_cta_v2_11_b.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_siac_cts_output_cta_v2_11_b.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_siac_cts_output_cta_v2_11_b, buffer(), omi_siac_cts_output_cta_v2_11_b.description, "("..buffer:len().." Bytes)")
  return siac_cts_output_cta_v2_11_b.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Data Feed Indicator Field
siac_cts_output_cta_v2_11_b.data_feed_indicator.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 3 + 1 then
    return false
  end

  -- Attempt to read field
  local value = buffer(3, 1):string()

  if value == "T" then
    return true
  end

  return false
end

-- Dissector Heuristic for Siac Cts Output Cta 2.11.b (Udp)
local function omi_siac_cts_output_cta_v2_11_b_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not siac_cts_output_cta_v2_11_b.packet.requiredsize(buffer) then return false end

  -- Verify Data Feed Indicator
  if not siac_cts_output_cta_v2_11_b.data_feed_indicator.verify(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_siac_cts_output_cta_v2_11_b
  omi_siac_cts_output_cta_v2_11_b.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Siac Cts Output Cta 2.11.b
omi_siac_cts_output_cta_v2_11_b:register_heuristic("udp", omi_siac_cts_output_cta_v2_11_b_udp_heuristic)

-- Register Siac Cts Output Cta 2.11.b for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_siac_cts_output_cta_v2_11_b)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: The Securities Industry Automation Corporation
--   Version: 2.11.b
--   Date: Thursday, January 29, 2026
--   Specification: CTS_Pillar_Output_Specification.pdf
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
