-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Siac Cts Output Cta 2.10 Protocol
local omi_siac_cts_output_cta_v2_10 = Proto("Omi.Siac.Cts.Output.Cta.v2.10", "Siac Cts Output Cta 2.10")

-- Protocol table
local siac_cts_output_cta_v2_10 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Siac Cts Output Cta 2.10 Fields
omi_siac_cts_output_cta_v2_10.fields.administrative_message = ProtoField.new("Administrative Message", "siac.cts.output.cta.v2.10.administrativemessage", ftypes.STRING, nil, nil, nil, "Administrative Message Header")
omi_siac_cts_output_cta_v2_10.fields.administrative_message_type = ProtoField.new("Administrative Message Type", "siac.cts.output.cta.v2.10.administrativemessagetype", ftypes.STRING)
omi_siac_cts_output_cta_v2_10.fields.auction_collar_lower_threshold_price = ProtoField.new("Auction Collar Lower Threshold Price", "siac.cts.output.cta.v2.10.auctioncollarlowerthresholdprice", ftypes.DOUBLE, nil, nil, nil, "Represents the latest lower threshold price of the Auction Collar. The lower threshold price of the Auction Collar is the lowest price of the auction collar, if any")
omi_siac_cts_output_cta_v2_10.fields.auction_collar_reference_price = ProtoField.new("Auction Collar Reference Price", "siac.cts.output.cta.v2.10.auctioncollarreferenceprice", ftypes.DOUBLE, nil, nil, nil, "The Auction Collar Reference Price represents the price used by the exchange to establish the Auction Collar")
omi_siac_cts_output_cta_v2_10.fields.auction_collar_upper_threshold_price = ProtoField.new("Auction Collar Upper Threshold Price", "siac.cts.output.cta.v2.10.auctioncollarupperthresholdprice", ftypes.DOUBLE, nil, nil, nil, "Represents the latest upper threshold price of the Auction Collar")
omi_siac_cts_output_cta_v2_10.fields.bid_index_value = ProtoField.new("Bid Index Value", "siac.cts.output.cta.v2.10.bidindexvalue", ftypes.DOUBLE, nil, nil, nil, "The Bid Index Value represents the value of the index’s calculation formula using the current Bid values of the component securities.")
omi_siac_cts_output_cta_v2_10.fields.block_checksum = ProtoField.new("Block Checksum", "siac.cts.output.cta.v2.10.blockchecksum", ftypes.UINT16, nil, nil, nil, "Lower 2 bytes of the 4 byte sum of all the bytes in the block, excluding this Block Checksum field")
omi_siac_cts_output_cta_v2_10.fields.block_pad_byte = ProtoField.new("Block Pad Byte", "siac.cts.output.cta.v2.10.blockpadbyte", ftypes.UINT8, nil, nil, nil, "Cta Block Pad Byte")
omi_siac_cts_output_cta_v2_10.fields.block_sequence_number = ProtoField.new("Block Sequence Number", "siac.cts.output.cta.v2.10.blocksequencenumber", ftypes.UINT32, nil, nil, nil, "All transmission blocks are assigned a sequential Block Sequence Number")
omi_siac_cts_output_cta_v2_10.fields.block_size = ProtoField.new("Block Size", "siac.cts.output.cta.v2.10.blocksize", ftypes.UINT16, nil, nil, nil, "Indicate size in bytes of the entire transmission bloc")
omi_siac_cts_output_cta_v2_10.fields.buy_volume = ProtoField.new("Buy Volume", "siac.cts.output.cta.v2.10.buyvolume", ftypes.UINT32, nil, nil, nil, "The Buy Volume represents the reported imbalance of buy orders without matching sell orders for the security for a Participant.")
omi_siac_cts_output_cta_v2_10.fields.cancel_error_action = ProtoField.new("Cancel Error Action", "siac.cts.output.cta.v2.10.cancelerroraction", ftypes.STRING, nil, nil, nil, "Denotes whether the referenced transaction is to be cancelled or error")
omi_siac_cts_output_cta_v2_10.fields.consolidated_data = ProtoField.new("Consolidated Data", "siac.cts.output.cta.v2.10.consolidateddata", ftypes.STRING)
omi_siac_cts_output_cta_v2_10.fields.consolidated_high_low_last_indicator = ProtoField.new("Consolidated High Low Last Indicator", "siac.cts.output.cta.v2.10.consolidatedhighlowlastindicator", ftypes.STRING, nil, nil, nil, "Identifies the Consolidated High/Low/Last Price applicable to the trade.")
omi_siac_cts_output_cta_v2_10.fields.control_message = ProtoField.new("Control Message", "siac.cts.output.cta.v2.10.controlmessage", ftypes.STRING, nil, nil, nil, "Control Message Header")
omi_siac_cts_output_cta_v2_10.fields.control_message_type = ProtoField.new("Control Message Type", "siac.cts.output.cta.v2.10.controlmessagetype", ftypes.STRING)
omi_siac_cts_output_cta_v2_10.fields.corrected_trade = ProtoField.new("Corrected Trade", "siac.cts.output.cta.v2.10.correctedtrade", ftypes.STRING)
omi_siac_cts_output_cta_v2_10.fields.crossing_session_i_total_trades_volume = ProtoField.new("Crossing Session I Total Trades Volume", "siac.cts.output.cta.v2.10.crossingsessionitotaltradesvolume", ftypes.UINT64, nil, nil, nil, "Contains the number of shares traded at the Participant’s close price and taking place after the close of a Participant’s regular session.")
omi_siac_cts_output_cta_v2_10.fields.crossing_session_ii_dollar_value = ProtoField.new("Crossing Session Ii Dollar Value", "siac.cts.output.cta.v2.10.crossingsessioniidollarvalue", ftypes.DOUBLE, nil, nil, nil, "Contains the Dollar Value traded after the close of a Participant’s regular session.")
omi_siac_cts_output_cta_v2_10.fields.crossing_session_ii_total_trades_volume = ProtoField.new("Crossing Session Ii Total Trades Volume", "siac.cts.output.cta.v2.10.crossingsessioniitotaltradesvolume", ftypes.UINT64, nil, nil, nil, "Contains the number of shares traded after the close of a Participant’s regular session.")
omi_siac_cts_output_cta_v2_10.fields.data_feed_indicator = ProtoField.new("Data Feed Indicator", "siac.cts.output.cta.v2.10.datafeedindicator", ftypes.STRING, nil, nil, nil, "T for Consolidated Tape System (CTS)")
omi_siac_cts_output_cta_v2_10.fields.dollar_value = ProtoField.new("Dollar Value", "siac.cts.output.cta.v2.10.dollarvalue", ftypes.DOUBLE, nil, nil, nil, "The Dollar Value represents the total dollar worth of the daily trade transactions.")
omi_siac_cts_output_cta_v2_10.fields.extended_hours_or_sequence_type = ProtoField.new("Extended Hours Or Sequence Type", "siac.cts.output.cta.v2.10.extendedhoursorsequencetype", ftypes.STRING, nil, nil, nil, "Category 3: Extended Hours Or Sequence Type")
omi_siac_cts_output_cta_v2_10.fields.financial_status_indicator = ProtoField.new("Financial Status Indicator", "siac.cts.output.cta.v2.10.financialstatusindicator", ftypes.STRING, nil, nil, nil, "Identifies the financial status of the security.")
omi_siac_cts_output_cta_v2_10.fields.fractional_consolidated_data = ProtoField.new("Fractional Consolidated Data", "siac.cts.output.cta.v2.10.fractionalconsolidateddata", ftypes.STRING)
omi_siac_cts_output_cta_v2_10.fields.fractional_corrected_trade = ProtoField.new("Fractional Corrected Trade", "siac.cts.output.cta.v2.10.fractionalcorrectedtrade", ftypes.STRING)
omi_siac_cts_output_cta_v2_10.fields.fractional_original_trade = ProtoField.new("Fractional Original Trade", "siac.cts.output.cta.v2.10.fractionaloriginaltrade", ftypes.STRING)
omi_siac_cts_output_cta_v2_10.fields.fractional_participant_data = ProtoField.new("Fractional Participant Data", "siac.cts.output.cta.v2.10.fractionalparticipantdata", ftypes.STRING)
omi_siac_cts_output_cta_v2_10.fields.fractional_participants = ProtoField.new("Fractional Participants", "siac.cts.output.cta.v2.10.fractionalparticipants", ftypes.STRING, nil, nil, nil, "Active Fractional Participants")
omi_siac_cts_output_cta_v2_10.fields.fractional_prior_day_corrected_trade = ProtoField.new("Fractional Prior Day Corrected Trade", "siac.cts.output.cta.v2.10.fractionalpriordaycorrectedtrade", ftypes.STRING)
omi_siac_cts_output_cta_v2_10.fields.fractional_prior_day_original_trade = ProtoField.new("Fractional Prior Day Original Trade", "siac.cts.output.cta.v2.10.fractionalpriordayoriginaltrade", ftypes.STRING)
omi_siac_cts_output_cta_v2_10.fields.fractional_total_volume = ProtoField.new("Fractional Total Volume", "siac.cts.output.cta.v2.10.fractionaltotalvolume", ftypes.DOUBLE, nil, nil, nil, "Contains Total Volume of shares traded in a security either on a Consolidated or an individual Participant basis at the time it is disseminated")
omi_siac_cts_output_cta_v2_10.fields.fractional_trade_total_volume = ProtoField.new("Fractional Trade Total Volume", "siac.cts.output.cta.v2.10.fractionaltradetotalvolume", ftypes.DOUBLE, nil, nil, nil, "Contains the total number of shares traded for each Participant.")
omi_siac_cts_output_cta_v2_10.fields.fractional_trade_volume = ProtoField.new("Fractional Trade Volume", "siac.cts.output.cta.v2.10.fractionaltradevolume", ftypes.DOUBLE, nil, nil, nil, "The Fractional Trade Volume contains the total number of shares which traded in a single transaction for an individual security.")
omi_siac_cts_output_cta_v2_10.fields.fractional_trade_volume_short = ProtoField.new("Fractional Trade Volume Short", "siac.cts.output.cta.v2.10.fractionaltradevolumeshort", ftypes.DOUBLE, nil, nil, nil, "The Fractional Trade Volume contains the total number of shares which traded in a single transaction for an individual security.")
omi_siac_cts_output_cta_v2_10.fields.future_use = ProtoField.new("Future Use", "siac.cts.output.cta.v2.10.futureuse", ftypes.STRING, nil, nil, nil, "Field is reserved for future use.")
omi_siac_cts_output_cta_v2_10.fields.halt_reason = ProtoField.new("Halt Reason", "siac.cts.output.cta.v2.10.haltreason", ftypes.STRING, nil, nil, nil, "Denotes the reason for the Opening Delay or Trading Halt")
omi_siac_cts_output_cta_v2_10.fields.held_trade_indicator = ProtoField.new("Held Trade Indicator", "siac.cts.output.cta.v2.10.heldtradeindicator", ftypes.STRING, nil, nil, nil, "The Held Trade Indicator reflects whether this trade qualifies for the Participant or Consolidated Last Price at the time it is disseminated")
omi_siac_cts_output_cta_v2_10.fields.high_indication_price_upper_limit_price_band = ProtoField.new("High Indication Price Upper Limit Price Band", "siac.cts.output.cta.v2.10.highindicationpriceupperlimitpriceband", ftypes.DOUBLE, nil, nil, nil, "Represents an approximation of what the high end Offer price of a security's trading range may be, or the upper price band value for a security. Has implied 6 decimal places")
omi_siac_cts_output_cta_v2_10.fields.high_price = ProtoField.new("High Price", "siac.cts.output.cta.v2.10.highprice", ftypes.DOUBLE, nil, nil, nil, "The High Price represents the highest price paid for a security during the trading day")
omi_siac_cts_output_cta_v2_10.fields.index_symbol = ProtoField.new("Index Symbol", "siac.cts.output.cta.v2.10.indexsymbol", ftypes.STRING, nil, nil, nil, "Contains the Index symbol")
omi_siac_cts_output_cta_v2_10.fields.index_value = ProtoField.new("Index Value", "siac.cts.output.cta.v2.10.indexvalue", ftypes.DOUBLE, nil, nil, nil, "The Index Value represents a statistical composite that measures changes in the economy or in financial markets")
omi_siac_cts_output_cta_v2_10.fields.indices_message = ProtoField.new("Indices Message", "siac.cts.output.cta.v2.10.indicesmessage", ftypes.STRING, nil, nil, nil, "Index Messages Header")
omi_siac_cts_output_cta_v2_10.fields.indices_message_type = ProtoField.new("Indices Message Type", "siac.cts.output.cta.v2.10.indicesmessagetype", ftypes.STRING)
omi_siac_cts_output_cta_v2_10.fields.initiating_participant_id = ProtoField.new("Initiating Participant Id", "siac.cts.output.cta.v2.10.initiatingparticipantid", ftypes.STRING, nil, nil, nil, "Participant or Processor that generated the message")
omi_siac_cts_output_cta_v2_10.fields.instrument_type = ProtoField.new("Instrument Type", "siac.cts.output.cta.v2.10.instrumenttype", ftypes.STRING, nil, nil, nil, "Identifies the instrument type relevant to the trade")
omi_siac_cts_output_cta_v2_10.fields.last_participant_id = ProtoField.new("Last Participant Id", "siac.cts.output.cta.v2.10.lastparticipantid", ftypes.STRING, nil, nil, nil, "Refer to Participant ID field description for Participant codes")
omi_siac_cts_output_cta_v2_10.fields.last_price = ProtoField.new("Last Price", "siac.cts.output.cta.v2.10.lastprice", ftypes.DOUBLE, nil, nil, nil, "The Last Price represents the last price for that security either on a Consolidated or an individual Participant basis at the time it is disseminated")
omi_siac_cts_output_cta_v2_10.fields.limit_up_limit_down_indicator = ProtoField.new("Limit Up Limit Down Indicator", "siac.cts.output.cta.v2.10.limituplimitdownindicator", ftypes.STRING, nil, nil, nil, "Identifies the Limit Up-Limit Down action related to a security")
omi_siac_cts_output_cta_v2_10.fields.low_indication_price_lower_limit_price_band = ProtoField.new("Low Indication Price Lower Limit Price Band", "siac.cts.output.cta.v2.10.lowindicationpricelowerlimitpriceband", ftypes.DOUBLE, nil, nil, nil, "The Low Indication Price represents an approximation of what the low end \"Bid\" price of a security's trading range may be")
omi_siac_cts_output_cta_v2_10.fields.low_price = ProtoField.new("Low Price", "siac.cts.output.cta.v2.10.lowprice", ftypes.DOUBLE, nil, nil, nil, "The Low Price represents the lowest price paid for a security during the trading day")
omi_siac_cts_output_cta_v2_10.fields.market_status_message = ProtoField.new("Market Status Message", "siac.cts.output.cta.v2.10.marketstatusmessage", ftypes.STRING, nil, nil, nil, "Market Status Message Header")
omi_siac_cts_output_cta_v2_10.fields.market_status_message_type = ProtoField.new("Market Status Message Type", "siac.cts.output.cta.v2.10.marketstatusmessagetype", ftypes.STRING)
omi_siac_cts_output_cta_v2_10.fields.market_wide_circuit_breaker_level_indicator = ProtoField.new("Market Wide Circuit Breaker Level Indicator", "siac.cts.output.cta.v2.10.marketwidecircuitbreakerlevelindicator", ftypes.STRING, nil, nil, nil, "Identifies the daily established drop level value associated with decline Level 1: 7% of Previous Close SP 500 Value")
omi_siac_cts_output_cta_v2_10.fields.message_category = ProtoField.new("Message Category", "siac.cts.output.cta.v2.10.messagecategory", ftypes.STRING, nil, nil, nil, "The Message Category represents the message classification")
omi_siac_cts_output_cta_v2_10.fields.message_id = ProtoField.new("Message Id", "siac.cts.output.cta.v2.10.messageid", ftypes.UINT8, nil, nil, nil, "The Message ID identifies the individual message within the block beginning with number one")
omi_siac_cts_output_cta_v2_10.fields.message_length = ProtoField.new("Message Length", "siac.cts.output.cta.v2.10.messagelength", ftypes.UINT16, nil, nil, nil, "The Message Length identifies the total message length inclusive of the Message Header and Message Body")
omi_siac_cts_output_cta_v2_10.fields.messages_in_block = ProtoField.new("Messages In Block", "siac.cts.output.cta.v2.10.messagesinblock", ftypes.UINT8, nil, nil, nil, "The number of messages contained in the transmission block")
omi_siac_cts_output_cta_v2_10.fields.mwcb_level_1 = ProtoField.new("Mwcb Level 1", "siac.cts.output.cta.v2.10.mwcblevel1", ftypes.DOUBLE, nil, nil, nil, "Identifies the daily established drop level value (trigger value) associated with each Decline Level 7%")
omi_siac_cts_output_cta_v2_10.fields.mwcb_level_2 = ProtoField.new("Mwcb Level 2", "siac.cts.output.cta.v2.10.mwcblevel2", ftypes.DOUBLE, nil, nil, nil, "Decline Level 13% of Previous Close")
omi_siac_cts_output_cta_v2_10.fields.mwcb_level_3 = ProtoField.new("Mwcb Level 3", "siac.cts.output.cta.v2.10.mwcblevel3", ftypes.DOUBLE, nil, nil, nil, "Decline Level 20% of Previous Close")
omi_siac_cts_output_cta_v2_10.fields.nanoseconds = ProtoField.new("Nanoseconds", "siac.cts.output.cta.v2.10.nanoseconds", ftypes.UINT32, nil, nil, nil, "Nanosecond portion of the time")
omi_siac_cts_output_cta_v2_10.fields.number_of_extensions = ProtoField.new("Number Of Extensions", "siac.cts.output.cta.v2.10.numberofextensions", ftypes.UINT8, nil, nil, nil, "Identifies the number of manual or automatic extensions the applicable auction has received")
omi_siac_cts_output_cta_v2_10.fields.number_of_participants = ProtoField.new("Number Of Participants", "siac.cts.output.cta.v2.10.numberofparticipants", ftypes.UINT8, nil, nil, nil, "Represents the actual number of Participants for which an issue will be reported.")
omi_siac_cts_output_cta_v2_10.fields.offer_index_value = ProtoField.new("Offer Index Value", "siac.cts.output.cta.v2.10.offerindexvalue", ftypes.DOUBLE, nil, nil, nil, "Represents the value of the index calculation formula using the current offer values of the component securities")
omi_siac_cts_output_cta_v2_10.fields.open_price = ProtoField.new("Open Price", "siac.cts.output.cta.v2.10.openprice", ftypes.DOUBLE, nil, nil, nil, "The Open Price represents the first qualifying price paid for a security during the trading day.")
omi_siac_cts_output_cta_v2_10.fields.original_participant_reference_number = ProtoField.new("Original Participant Reference Number", "siac.cts.output.cta.v2.10.originalparticipantreferencenumber", ftypes.INT64, nil, nil, nil, "Contains the Participant Reference Number of transaction to be corrected, cancelled or error")
omi_siac_cts_output_cta_v2_10.fields.original_trade = ProtoField.new("Original Trade", "siac.cts.output.cta.v2.10.originaltrade", ftypes.STRING)
omi_siac_cts_output_cta_v2_10.fields.participant_data = ProtoField.new("Participant Data", "siac.cts.output.cta.v2.10.participantdata", ftypes.STRING)
omi_siac_cts_output_cta_v2_10.fields.participant_id = ProtoField.new("Participant Id", "siac.cts.output.cta.v2.10.participantid", ftypes.STRING, nil, nil, nil, "Participant or Processor that generated the message")
omi_siac_cts_output_cta_v2_10.fields.participant_open_high_low_last_indicator = ProtoField.new("Participant Open High Low Last Indicator", "siac.cts.output.cta.v2.10.participantopenhighlowlastindicator", ftypes.STRING, nil, nil, nil, "Identifies the Participant Open/High/Low/Last applicable to the transaction")
omi_siac_cts_output_cta_v2_10.fields.participant_reference_number = ProtoField.new("Participant Reference Number", "siac.cts.output.cta.v2.10.participantreferencenumber", ftypes.INT64, nil, nil, nil, "Participant Reference Number is a pass-thru of the inbound Participant Reference number assigned to a transaction")
omi_siac_cts_output_cta_v2_10.fields.participants = ProtoField.new("Participants", "siac.cts.output.cta.v2.10.participants", ftypes.STRING, nil, nil, nil, "Active Participants")
omi_siac_cts_output_cta_v2_10.fields.previous_close_price = ProtoField.new("Previous Close Price", "siac.cts.output.cta.v2.10.previouscloseprice", ftypes.DOUBLE, nil, nil, nil, "The Previous Close Price represents the last qualifying price paid for a security during the trading day")
omi_siac_cts_output_cta_v2_10.fields.previous_close_price_date = ProtoField.new("Previous Close Price Date", "siac.cts.output.cta.v2.10.previousclosepricedate", ftypes.UINT32, nil, nil, nil, "Represents the date the security last traded")
omi_siac_cts_output_cta_v2_10.fields.primary_listing_market_participant_id = ProtoField.new("Primary Listing Market Participant Id", "siac.cts.output.cta.v2.10.primarylistingmarketparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Primary Listing Market of the security symbol")
omi_siac_cts_output_cta_v2_10.fields.prior_day_corrected_trade = ProtoField.new("Prior Day Corrected Trade", "siac.cts.output.cta.v2.10.priordaycorrectedtrade", ftypes.STRING)
omi_siac_cts_output_cta_v2_10.fields.prior_day_message = ProtoField.new("Prior Day Message", "siac.cts.output.cta.v2.10.priordaymessage", ftypes.STRING, nil, nil, nil, "Prior Day Messages")
omi_siac_cts_output_cta_v2_10.fields.prior_day_message_type = ProtoField.new("Prior Day Message Type", "siac.cts.output.cta.v2.10.priordaymessagetype", ftypes.STRING)
omi_siac_cts_output_cta_v2_10.fields.prior_day_original_trade = ProtoField.new("Prior Day Original Trade", "siac.cts.output.cta.v2.10.priordayoriginaltrade", ftypes.STRING)
omi_siac_cts_output_cta_v2_10.fields.prior_day_trade_date_and_time_utc = ProtoField.new("Prior Day Trade Date And Time", "siac.cts.output.cta.v2.10.priordaytradedateandtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_siac_cts_output_cta_v2_10.fields.prior_day_trade_date_and_time = ProtoField.new("Prior Day Trade Date And Time", "siac.cts.output.cta.v2.10.priordaytradedateandtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_siac_cts_output_cta_v2_10.fields.reserved = ProtoField.new("Reserved", "siac.cts.output.cta.v2.10.reserved", ftypes.BYTES, nil, nil, nil, "Field is reserved for future use.")
omi_siac_cts_output_cta_v2_10.fields.retransmission_indicator = ProtoField.new("Retransmission Indicator", "siac.cts.output.cta.v2.10.retransmissionindicator", ftypes.STRING, nil, nil, nil, "Indicates an original message or a retransmitted block")
omi_siac_cts_output_cta_v2_10.fields.sale_condition = ProtoField.new("Sale Condition", "siac.cts.output.cta.v2.10.salecondition", ftypes.STRING, nil, nil, nil, "Denotes the sale condition associated with a trade")
omi_siac_cts_output_cta_v2_10.fields.sale_condition_category = ProtoField.new("Sale Condition Category", "siac.cts.output.cta.v2.10.saleconditioncategory", ftypes.STRING, nil, nil, nil, "Identifies the Sale Condition Category level associated with a trade")
omi_siac_cts_output_cta_v2_10.fields.sale_conditions = ProtoField.new("Sale Conditions", "siac.cts.output.cta.v2.10.saleconditions", ftypes.STRING)
omi_siac_cts_output_cta_v2_10.fields.seconds_utc = ProtoField.new("Seconds", "siac.cts.output.cta.v2.10.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "contains the number of seconds from Epoch 1/1/1970, 00:00:00 UTC")
omi_siac_cts_output_cta_v2_10.fields.seconds = ProtoField.new("Seconds", "siac.cts.output.cta.v2.10.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "contains the number of seconds from Epoch 1/1/1970, 00:00:00 UTC")
omi_siac_cts_output_cta_v2_10.fields.security_status = ProtoField.new("Security Status", "siac.cts.output.cta.v2.10.securitystatus", ftypes.STRING, nil, nil, nil, "Identifies the trading status applicable to the transaction")
omi_siac_cts_output_cta_v2_10.fields.security_symbol = ProtoField.new("Security Symbol", "siac.cts.output.cta.v2.10.securitysymbol", ftypes.STRING, nil, nil, nil, "Contains the security symbol")
omi_siac_cts_output_cta_v2_10.fields.security_symbol_short = ProtoField.new("Security Symbol Short", "siac.cts.output.cta.v2.10.securitysymbolshort", ftypes.STRING, nil, nil, nil, "Contains the security symbol")
omi_siac_cts_output_cta_v2_10.fields.sell_volume = ProtoField.new("Sell Volume", "siac.cts.output.cta.v2.10.sellvolume", ftypes.UINT32, nil, nil, nil, "Represents the reported imbalance of sell orders without matching buy orders for the security for a Participant")
omi_siac_cts_output_cta_v2_10.fields.sellers_sale_days = ProtoField.new("Sellers Sale Days", "siac.cts.output.cta.v2.10.sellerssaledays", ftypes.UINT8, nil, nil, nil, "Specifies the number of days that may elapse before delivery of the security")
omi_siac_cts_output_cta_v2_10.fields.settlement_type = ProtoField.new("Settlement Type", "siac.cts.output.cta.v2.10.settlementtype", ftypes.STRING, nil, nil, nil, "Category 1: Settlement Type")
omi_siac_cts_output_cta_v2_10.fields.short_sale_restriction_indicator = ProtoField.new("Short Sale Restriction Indicator", "siac.cts.output.cta.v2.10.shortsalerestrictionindicator", ftypes.STRING, nil, nil, nil, "Identifies whether or not a Short Sale Restriction is in effect for a security")
omi_siac_cts_output_cta_v2_10.fields.sip_block_timestamp_utc = ProtoField.new("Sip Block Timestamp", "siac.cts.output.cta.v2.10.sipblocktimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_siac_cts_output_cta_v2_10.fields.sip_block_timestamp = ProtoField.new("Sip Block Timestamp", "siac.cts.output.cta.v2.10.sipblocktimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_siac_cts_output_cta_v2_10.fields.sro_trade_detail = ProtoField.new("Sro Trade Detail", "siac.cts.output.cta.v2.10.srotradedetail", ftypes.STRING, nil, nil, nil, "Category 4: SRO Trade Detail")
omi_siac_cts_output_cta_v2_10.fields.stop_stock_indicator = ProtoField.new("Stop Stock Indicator", "siac.cts.output.cta.v2.10.stopstockindicator", ftypes.STRING, nil, nil, nil, "The transaction that constituted the trade-through was the execution by a trading center of an order for which, at the time of receipt of the order, the trading center had guaranteed an execution at no worse than a specified price")
omi_siac_cts_output_cta_v2_10.fields.summary_message = ProtoField.new("Summary Message", "siac.cts.output.cta.v2.10.summarymessage", ftypes.STRING, nil, nil, nil, "Summary Messages")
omi_siac_cts_output_cta_v2_10.fields.summary_message_type = ProtoField.new("Summary Message Type", "siac.cts.output.cta.v2.10.summarymessagetype", ftypes.STRING)
omi_siac_cts_output_cta_v2_10.fields.summary_participant_id = ProtoField.new("Summary Participant Id", "siac.cts.output.cta.v2.10.summaryparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant whose summary information is provided")
omi_siac_cts_output_cta_v2_10.fields.tick = ProtoField.new("Tick", "siac.cts.output.cta.v2.10.tick", ftypes.STRING, nil, nil, nil, "Represents for a Participant the upward, downward or unchanged price movement in a security's trades")
omi_siac_cts_output_cta_v2_10.fields.timestamp_1_utc = ProtoField.new("Timestamp 1", "siac.cts.output.cta.v2.10.timestamp1.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_siac_cts_output_cta_v2_10.fields.timestamp_1 = ProtoField.new("Timestamp 1", "siac.cts.output.cta.v2.10.timestamp1", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_siac_cts_output_cta_v2_10.fields.timestamp_2_utc = ProtoField.new("Timestamp 2", "siac.cts.output.cta.v2.10.timestamp2.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_siac_cts_output_cta_v2_10.fields.timestamp_2 = ProtoField.new("Timestamp 2", "siac.cts.output.cta.v2.10.timestamp2", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_siac_cts_output_cta_v2_10.fields.total_trades = ProtoField.new("Total Trades", "siac.cts.output.cta.v2.10.totaltrades", ftypes.UINT32, nil, nil, nil, "Contains the total number of trade transactions executed from a Market Center")
omi_siac_cts_output_cta_v2_10.fields.total_volume = ProtoField.new("Total Volume", "siac.cts.output.cta.v2.10.totalvolume", ftypes.UINT64, nil, nil, nil, "Contains Total Volume of shares traded in a security either on a Consolidated or an individual Participant basis at the time it is disseminated")
omi_siac_cts_output_cta_v2_10.fields.total_volume_short = ProtoField.new("Total Volume Short", "siac.cts.output.cta.v2.10.totalvolumeshort", ftypes.UINT32, nil, nil, nil, "Contains Total Volume of shares traded in a security either on a Consolidated or an individual Participant basis at the time it is disseminated")
omi_siac_cts_output_cta_v2_10.fields.trade_message = ProtoField.new("Trade Message", "siac.cts.output.cta.v2.10.trademessage", ftypes.STRING, nil, nil, nil, "Trade Messages")
omi_siac_cts_output_cta_v2_10.fields.trade_message_type = ProtoField.new("Trade Message Type", "siac.cts.output.cta.v2.10.trademessagetype", ftypes.STRING)
omi_siac_cts_output_cta_v2_10.fields.trade_price = ProtoField.new("Trade Price", "siac.cts.output.cta.v2.10.tradeprice", ftypes.DOUBLE, nil, nil, nil, "The Trade Price is the monetary value of an individual share of security at the time of the trade")
omi_siac_cts_output_cta_v2_10.fields.trade_price_short = ProtoField.new("Trade Price Short", "siac.cts.output.cta.v2.10.tradepriceshort", ftypes.DOUBLE, nil, nil, nil, "The Trade Price is the monetary value of an individual share of security at the time of the trade")
omi_siac_cts_output_cta_v2_10.fields.trade_reporting_facility_id = ProtoField.new("Trade Reporting Facility Id", "siac.cts.output.cta.v2.10.tradereportingfacilityid", ftypes.STRING, nil, nil, nil, "Identifies the Participant with whom a Trade Reporting Facility has been formed")
omi_siac_cts_output_cta_v2_10.fields.trade_through_exempt_indicator = ProtoField.new("Trade Through Exempt Indicator", "siac.cts.output.cta.v2.10.tradethroughexemptindicator", ftypes.STRING, nil, nil, nil, "Denotes whether or not a trade is exempt (Rule 611) and when used jointly with certain Sale Conditions, will more fully describe the characteristics of a particular trade")
omi_siac_cts_output_cta_v2_10.fields.trade_through_exempt_reason = ProtoField.new("Trade Through Exempt Reason", "siac.cts.output.cta.v2.10.tradethroughexemptreason", ftypes.STRING, nil, nil, nil, "Category 2: Reason for Trade-Through Exemption / Other Reason")
omi_siac_cts_output_cta_v2_10.fields.trade_total_volume = ProtoField.new("Trade Total Volume", "siac.cts.output.cta.v2.10.tradetotalvolume", ftypes.UINT64, nil, nil, nil, "Contains the total number of shares traded in a single transaction for an individual security")
omi_siac_cts_output_cta_v2_10.fields.trade_volume = ProtoField.new("Trade Volume", "siac.cts.output.cta.v2.10.tradevolume", ftypes.UINT32, nil, nil, nil, "Contains the total number of shares traded in a single transaction for an individual security")
omi_siac_cts_output_cta_v2_10.fields.trade_volume_short = ProtoField.new("Trade Volume Short", "siac.cts.output.cta.v2.10.tradevolumeshort", ftypes.UINT16, nil, nil, nil, "Contains the total number of shares traded in a single transaction for an individual security")
omi_siac_cts_output_cta_v2_10.fields.transaction_id = ProtoField.new("Transaction Id", "siac.cts.output.cta.v2.10.transactionid", ftypes.UINT32, nil, nil, nil, "The Transaction Id will be populated by CQS and is Reserved for Internal Use only")
omi_siac_cts_output_cta_v2_10.fields.version = ProtoField.new("Version", "siac.cts.output.cta.v2.10.version", ftypes.UINT8, nil, nil, nil, "CQS binary protocol version")

-- Siac Cts Output Cta 2.10 Framing
omi_siac_cts_output_cta_v2_10.fields.block_header = ProtoField.new("Block Header", "siac.cts.output.cta.v2.10.blockheader", ftypes.STRING, nil, nil, nil, "Cta Output packet header")
omi_siac_cts_output_cta_v2_10.fields.message = ProtoField.new("Message", "siac.cts.output.cta.v2.10.message", ftypes.STRING, nil, nil, nil, "Repeating message block")
omi_siac_cts_output_cta_v2_10.fields.packet = ProtoField.new("Packet", "siac.cts.output.cta.v2.10.packet", ftypes.STRING, nil, nil, nil, "Cta Udp Packet")

-- Siac Cts Output 2.10 Application Messages
omi_siac_cts_output_cta_v2_10.fields.approximate_adjusted_volume_market_center_message = ProtoField.new("Approximate Adjusted Volume Market Center Message", "siac.cts.output.cta.v2.10.approximateadjustedvolumemarketcentermessage", ftypes.STRING, nil, nil, nil, "Approximate Adjusted Volume Market Center message is used to report the volume of adjusted trading activity for each Participant.")
omi_siac_cts_output_cta_v2_10.fields.approximate_trades_and_total_dollar_value_message = ProtoField.new("Approximate Trades And Total Dollar Value Message", "siac.cts.output.cta.v2.10.approximatetradesandtotaldollarvaluemessage", ftypes.STRING, nil, nil, nil, "The Approximate Trades and Total Dollar Value message allows a Participant to report the total trades and total dollar value of trades at their respective market centers.")
omi_siac_cts_output_cta_v2_10.fields.auction_status_message = ProtoField.new("Auction Status Message", "siac.cts.output.cta.v2.10.auctionstatusmessage", ftypes.STRING, nil, nil, nil, "The Auction Status message is used when a Participant in a Cta eligible security, Local Issue or a Bond requires Auction Information")
omi_siac_cts_output_cta_v2_10.fields.bid_and_offer_index_message = ProtoField.new("Bid And Offer Index Message", "siac.cts.output.cta.v2.10.bidandofferindexmessage", ftypes.STRING, nil, nil, nil, "The Bid and Offer Index message contains the index Bid and Offer index values")
omi_siac_cts_output_cta_v2_10.fields.consolidated_end_of_day_summary_message = ProtoField.new("Consolidated End Of Day Summary Message", "siac.cts.output.cta.v2.10.consolidatedendofdaysummarymessage", ftypes.STRING, nil, nil, nil, "The Consolidated End of Day Summary messages are transmitted shortly before the \"Goodnight\" messages")
omi_siac_cts_output_cta_v2_10.fields.consolidated_start_of_day_summary_message = ProtoField.new("Consolidated Start Of Day Summary Message", "siac.cts.output.cta.v2.10.consolidatedstartofdaysummarymessage", ftypes.STRING, nil, nil, nil, "The Consolidated Start of Day Summary messages are transmitted shortly after the Multicast Line ‘Start of Day’ message")
omi_siac_cts_output_cta_v2_10.fields.crossing_session_summary_message = ProtoField.new("Crossing Session Summary Message", "siac.cts.output.cta.v2.10.crossingsessionsummarymessage", ftypes.STRING, nil, nil, nil, "The Crossing Session message is used to report the total volume and dollar value of trades transacted after the close of a Participant’s regular session.")
omi_siac_cts_output_cta_v2_10.fields.disaster_recovery_data_center_activation_message = ProtoField.new("Disaster Recovery Data Center Activation Message", "siac.cts.output.cta.v2.10.disasterrecoverydatacenteractivationmessage", ftypes.STRING, nil, nil, nil, "The Disaster Recovery Data Center Activation message is transmitted to signify that the Consolidated Quotation System (CQS) has switched processing from the Primary Data Center to the Disaster Recovery Data Center")
omi_siac_cts_output_cta_v2_10.fields.end_of_day_message = ProtoField.new("End Of Day Message", "siac.cts.output.cta.v2.10.endofdaymessage", ftypes.STRING, nil, nil, nil, "The End of Day message is transmitted over the multicast lines to advise all Data Recipients that there are no further messages of any type transmitted for the day")
omi_siac_cts_output_cta_v2_10.fields.end_of_end_of_day_summary_message = ProtoField.new("End Of End Of Day Summary Message", "siac.cts.output.cta.v2.10.endofendofdaysummarymessage", ftypes.STRING, nil, nil, nil, "The End of End of Day message signals the end of Consolidated End of Day Summary and Participant End of Day Summary message iterations")
omi_siac_cts_output_cta_v2_10.fields.end_of_start_of_day_summary_message = ProtoField.new("End Of Start Of Day Summary Message", "siac.cts.output.cta.v2.10.endofstartofdaysummarymessage", ftypes.STRING, nil, nil, nil, "The End of Start of Day message signals the start of Start of Day Summary message iterations")
omi_siac_cts_output_cta_v2_10.fields.fractional_approximate_adjusted_volume_market_center_message = ProtoField.new("Fractional Approximate Adjusted Volume Market Center Message", "siac.cts.output.cta.v2.10.fractionalapproximateadjustedvolumemarketcentermessage", ftypes.STRING, nil, nil, nil, "Approximate Adjusted Volume Market Center message is used to report the volume of adjusted trading activity for each Participant.")
omi_siac_cts_output_cta_v2_10.fields.fractional_consolidated_end_of_day_summary_message = ProtoField.new("Fractional Consolidated End Of Day Summary Message", "siac.cts.output.cta.v2.10.fractionalconsolidatedendofdaysummarymessage", ftypes.STRING, nil, nil, nil, "The Consolidated End of Day Summary messages are transmitted shortly before the \"Goodnight\" messages")
omi_siac_cts_output_cta_v2_10.fields.fractional_long_trade_message = ProtoField.new("Fractional Long Trade Message", "siac.cts.output.cta.v2.10.fractionallongtrademessage", ftypes.STRING, nil, nil, nil, "The Long Trade message is used to report trade information for Cta eligible Equity, Local Issue or Bonds.")
omi_siac_cts_output_cta_v2_10.fields.fractional_participant_end_of_day_summary_message = ProtoField.new("Fractional Participant End Of Day Summary Message", "siac.cts.output.cta.v2.10.fractionalparticipantendofdaysummarymessage", ftypes.STRING, nil, nil, nil, "The Participant End of Day Summary messages are transmitted shortly before the ‘Goodnight’ messages.")
omi_siac_cts_output_cta_v2_10.fields.fractional_prior_day_trade_cancel_error_message = ProtoField.new("Fractional Prior Day Trade Cancel Error Message", "siac.cts.output.cta.v2.10.fractionalpriordaytradecancelerrormessage", ftypes.STRING, nil, nil, nil, "The Fractional Prior Day Trade message is used to report a Cta Equity, Local Issue or Bond transaction which occurred earlier than the current trading day and was not reported.")
omi_siac_cts_output_cta_v2_10.fields.fractional_prior_day_trade_correction_message = ProtoField.new("Fractional Prior Day Trade Correction Message", "siac.cts.output.cta.v2.10.fractionalpriordaytradecorrectionmessage", ftypes.STRING, nil, nil, nil, "Prior Day messages are used to report CTA eligible Equity, Local Issue or Bond trades, corrections, cancels or errors for transactions that occurred earlier than the current trading day and had not been reported")
omi_siac_cts_output_cta_v2_10.fields.fractional_prior_day_trade_message = ProtoField.new("Fractional Prior Day Trade Message", "siac.cts.output.cta.v2.10.fractionalpriordaytrademessage", ftypes.STRING, nil, nil, nil, "The Prior Day Trade message is used to report a Cta Equity, Local Issue or Bond transaction which occurred earlier than the current trading day and was not reported.")
omi_siac_cts_output_cta_v2_10.fields.fractional_short_trade_message = ProtoField.new("Fractional Short Trade Message", "siac.cts.output.cta.v2.10.fractionalshorttrademessage", ftypes.STRING, nil, nil, nil, "The Short Trade message is used to report trade information for Cta eligible Equity only (not used for Local Issues or Bonds) if the trade meets message format requirements otherwise Long Trade message is used.")
omi_siac_cts_output_cta_v2_10.fields.fractional_trade_cancel_error_message = ProtoField.new("Fractional Trade Cancel Error Message", "siac.cts.output.cta.v2.10.fractionaltradecancelerrormessage", ftypes.STRING, nil, nil, nil, "The Trade Cancel/Error message is used cancel or error Cta eligible securities, Local Issues or Bond information.")
omi_siac_cts_output_cta_v2_10.fields.fractional_trade_correction_message = ProtoField.new("Fractional Trade Correction Message", "siac.cts.output.cta.v2.10.fractionaltradecorrectionmessage", ftypes.STRING, nil, nil, nil, "The Trade Correction message is used to correct Cta eligible Equity, Local Issue or Bond information.")
omi_siac_cts_output_cta_v2_10.fields.index_message = ProtoField.new("Index Message", "siac.cts.output.cta.v2.10.indexmessage", ftypes.STRING, nil, nil, nil, "The Index message contains the index and the index value")
omi_siac_cts_output_cta_v2_10.fields.line_integrity_message = ProtoField.new("Line Integrity Message", "siac.cts.output.cta.v2.10.lineintegritymessage", ftypes.STRING, nil, nil, nil, "The Line Integrity message is transmitted over the multicast lines at intervals of sixty (60) seconds to verify continued integrity of multicast transmission")
omi_siac_cts_output_cta_v2_10.fields.long_trade_message = ProtoField.new("Long Trade Message", "siac.cts.output.cta.v2.10.longtrademessage", ftypes.STRING, nil, nil, nil, "The Long Trade message is used to report trade information for Cta eligible Equity, Local Issue or Bonds.")
omi_siac_cts_output_cta_v2_10.fields.market_wide_circuit_breaker_decline_level_status_message = ProtoField.new("Market Wide Circuit Breaker Decline Level Status Message", "siac.cts.output.cta.v2.10.marketwidecircuitbreakerdeclinelevelstatusmessage", ftypes.STRING, nil, nil, nil, "The Market-Wide Circuit Breaker Decline Level Status message is used to report the calculated Level 1, Level 2 and Level 3 threshold values for the current trading day necessary to trigger a circuit breaker")
omi_siac_cts_output_cta_v2_10.fields.market_wide_circuit_breaker_status_message = ProtoField.new("Market Wide Circuit Breaker Status Message", "siac.cts.output.cta.v2.10.marketwidecircuitbreakerstatusmessage", ftypes.STRING, nil, nil, nil, "The Market-Wide Circuit Breaker Status message is used to report the Market-Wide Circuit Breaker threshold Level that has been breached.")
omi_siac_cts_output_cta_v2_10.fields.participant_end_of_day_summary_message = ProtoField.new("Participant End Of Day Summary Message", "siac.cts.output.cta.v2.10.participantendofdaysummarymessage", ftypes.STRING, nil, nil, nil, "The Participant End of Day Summary messages are transmitted shortly before the ‘Goodnight’ messages.")
omi_siac_cts_output_cta_v2_10.fields.participant_start_of_day_summary_message = ProtoField.new("Participant Start Of Day Summary Message", "siac.cts.output.cta.v2.10.participantstartofdaysummarymessage", ftypes.STRING, nil, nil, nil, "The Participant Start of Day Summary messages are transmitted shortly after the Multicast Line ‘Start of Day’ message")
omi_siac_cts_output_cta_v2_10.fields.prior_day_trade_cancel_error_message = ProtoField.new("Prior Day Trade Cancel Error Message", "siac.cts.output.cta.v2.10.priordaytradecancelerrormessage", ftypes.STRING, nil, nil, nil, "The Prior Day Trade message is used to report a Cta Equity, Local Issue or Bond transaction which occurred earlier than the current trading day and was not reported.")
omi_siac_cts_output_cta_v2_10.fields.prior_day_trade_correction_message = ProtoField.new("Prior Day Trade Correction Message", "siac.cts.output.cta.v2.10.priordaytradecorrectionmessage", ftypes.STRING, nil, nil, nil, "Prior Day messages are used to report CTA eligible Equity, Local Issue or Bond trades, corrections, cancels or errors for transactions that occurred earlier than the current trading day and had not been reported")
omi_siac_cts_output_cta_v2_10.fields.prior_day_trade_message = ProtoField.new("Prior Day Trade Message", "siac.cts.output.cta.v2.10.priordaytrademessage", ftypes.STRING, nil, nil, nil, "The Prior Day Trade message is used to report a Cta Equity, Local Issue or Bond transaction which occurred earlier than the current trading day and was not reported.")
omi_siac_cts_output_cta_v2_10.fields.reset_block_sequence_number_message = ProtoField.new("Reset Block Sequence Number Message", "siac.cts.output.cta.v2.10.resetblocksequencenumbermessage", ftypes.STRING, nil, nil, nil, "The Reset Block Sequence Number message is transmitted when the block sequence number on an output multicast line requires resetting.")
omi_siac_cts_output_cta_v2_10.fields.short_trade_message = ProtoField.new("Short Trade Message", "siac.cts.output.cta.v2.10.shorttrademessage", ftypes.STRING, nil, nil, nil, "The Short Trade message is used to report trade information for Cta eligible Equity only (not used for Local Issues or Bonds) if the trade meets message format requirements otherwise Long Trade message is used.")
omi_siac_cts_output_cta_v2_10.fields.start_of_day_message = ProtoField.new("Start Of Day Message", "siac.cts.output.cta.v2.10.startofdaymessage", ftypes.STRING, nil, nil, nil, "The Start of Day message signals the start of normal data dissemination over the multicast lines")
omi_siac_cts_output_cta_v2_10.fields.start_of_end_of_day_summary_message = ProtoField.new("Start Of End Of Day Summary Message", "siac.cts.output.cta.v2.10.startofendofdaysummarymessage", ftypes.STRING, nil, nil, nil, "The Start of End of Day message signals the start of Consolidated End of Day Summary and Participant End of Day Summary message iterations")
omi_siac_cts_output_cta_v2_10.fields.start_of_start_of_day_summary_message = ProtoField.new("Start Of Start Of Day Summary Message", "siac.cts.output.cta.v2.10.startofstartofdaysummarymessage", ftypes.STRING, nil, nil, nil, "The Start of Start of Day message signals the end of Consolidated End of Day Summary and Participant End of Day Summary message iterations")
omi_siac_cts_output_cta_v2_10.fields.trade_cancel_error_message = ProtoField.new("Trade Cancel Error Message", "siac.cts.output.cta.v2.10.tradecancelerrormessage", ftypes.STRING, nil, nil, nil, "The Trade Cancel/Error message is used cancel or error Cta eligible securities, Local Issues or Bond information.")
omi_siac_cts_output_cta_v2_10.fields.trade_correction_message = ProtoField.new("Trade Correction Message", "siac.cts.output.cta.v2.10.tradecorrectionmessage", ftypes.STRING, nil, nil, nil, "The Trade Correction message is used to correct Cta eligible Equity, Local Issue or Bond information.")
omi_siac_cts_output_cta_v2_10.fields.trading_status_message = ProtoField.new("Trading Status Message", "siac.cts.output.cta.v2.10.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "The Trading Status message is transmitted when a Participant in a Cta eligible security, Local Issue or a Bond elects to notify CTS of an Opening Delay, a Trading Halt, a Trading Resume, a Price Indication or a Market Imbalance.")

-- Siac Cts Output Cta 2.10 Generated Fields
omi_siac_cts_output_cta_v2_10.fields.fractional_participants_index = ProtoField.new("Fractional Participants Index", "siac.cts.output.cta.v2.10.fractionalparticipantsindex", ftypes.UINT16)
omi_siac_cts_output_cta_v2_10.fields.message_index = ProtoField.new("Message Index", "siac.cts.output.cta.v2.10.messageindex", ftypes.UINT16)
omi_siac_cts_output_cta_v2_10.fields.participants_index = ProtoField.new("Participants Index", "siac.cts.output.cta.v2.10.participantsindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_siac_cts_output_cta_v2_10.experts.undecoded = ProtoExpert.new("siac.cts.output.cta.v2.10.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_siac_cts_output_cta_v2_10.experts.trailing_bytes = ProtoExpert.new("siac.cts.output.cta.v2.10.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_siac_cts_output_cta_v2_10.experts.block_checksum_incorrect = ProtoExpert.new("siac.cts.output.cta.v2.10.blockchecksumincorrect", "Block Checksum incorrect: not the checksum of the bytes it covers", expert.group.CHECKSUM, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Siac Cts Output Cta 2.10 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
siac_cts_output_cta_v2_10.timestamp_format = 3

-- Checksums are verified only where the reader asks
siac_cts_output_cta_v2_10.verify_checksums = false


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Siac Cts Output Cta 2.10 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.repeating_groups = true
show.padding = false
show.indexes = true

-- Register Siac Cts Output Cta 2.10 Show Options
omi_siac_cts_output_cta_v2_10.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_siac_cts_output_cta_v2_10.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_siac_cts_output_cta_v2_10.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_siac_cts_output_cta_v2_10.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_siac_cts_output_cta_v2_10.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_siac_cts_output_cta_v2_10.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_siac_cts_output_cta_v2_10.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

omi_siac_cts_output_cta_v2_10.prefs.verify_checksums = Pref.bool("Verify Checksums", false, "Compute each checksum the protocol carries and compare it with the one sent. Off by default: a capture taken on the sending host often holds checksums filled in after it was captured")

-- Handle changed preferences
function omi_siac_cts_output_cta_v2_10.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_siac_cts_output_cta_v2_10.prefs.show_application_messages then
    show.application_messages = omi_siac_cts_output_cta_v2_10.prefs.show_application_messages
  end
  if show.headers ~= omi_siac_cts_output_cta_v2_10.prefs.show_headers then
    show.headers = omi_siac_cts_output_cta_v2_10.prefs.show_headers
  end
  if show.padding ~= omi_siac_cts_output_cta_v2_10.prefs.show_padding then
    show.padding = omi_siac_cts_output_cta_v2_10.prefs.show_padding
  end
  if show.repeating_groups ~= omi_siac_cts_output_cta_v2_10.prefs.show_repeating_groups then
    show.repeating_groups = omi_siac_cts_output_cta_v2_10.prefs.show_repeating_groups
  end
  if show.structs ~= omi_siac_cts_output_cta_v2_10.prefs.show_structs then
    show.structs = omi_siac_cts_output_cta_v2_10.prefs.show_structs
  end
  if show.indexes ~= omi_siac_cts_output_cta_v2_10.prefs.show_indexes then
    show.indexes = omi_siac_cts_output_cta_v2_10.prefs.show_indexes
  end
  if siac_cts_output_cta_v2_10.timestamp_format ~= omi_siac_cts_output_cta_v2_10.prefs.timestamp_format then
    siac_cts_output_cta_v2_10.timestamp_format = omi_siac_cts_output_cta_v2_10.prefs.timestamp_format
  end
  if siac_cts_output_cta_v2_10.verify_checksums ~= omi_siac_cts_output_cta_v2_10.prefs.verify_checksums then
    siac_cts_output_cta_v2_10.verify_checksums = omi_siac_cts_output_cta_v2_10.prefs.verify_checksums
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
-- Siac Cts Output Cta 2.10 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Administrative Message Type

siac_cts_output_cta_v2_10.administrative_message_type = {}

-- Size: Administrative Message Type
siac_cts_output_cta_v2_10.administrative_message_type.size = 1

-- Parse: Administrative Message Type
siac_cts_output_cta_v2_10.administrative_message_type.parse = TvbRange.string

-- Display: Administrative Message Type
siac_cts_output_cta_v2_10.administrative_message_type.labels = {
  ["A"] = "Administrative Message Type: Start Of End Of Day Summary Message (A)",
  ["B"] = "Administrative Message Type: End Of End Of Day Summary Message (B)",
  ["C"] = "Administrative Message Type: Start Of Start Of Day Summary Message (C)",
  ["D"] = "Administrative Message Type: End Of Start Of Day Summary Message (D)",
}

siac_cts_output_cta_v2_10.administrative_message_type.display = function(value)
  return siac_cts_output_cta_v2_10.administrative_message_type.labels[value] or "Administrative Message Type: Unknown("..value..")"
end

-- Dissect: Administrative Message Type
siac_cts_output_cta_v2_10.administrative_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.administrative_message_type.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.administrative_message_type.parse(range)
  local display = siac_cts_output_cta_v2_10.administrative_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.administrative_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Lower Threshold Price: Represents the latest lower threshold price of the Auction
-- Collar. The lower threshold price of the Auction Collar is the lowest price of the auction
-- collar, if any

siac_cts_output_cta_v2_10.auction_collar_lower_threshold_price = {}

-- Size: Auction Collar Lower Threshold Price
siac_cts_output_cta_v2_10.auction_collar_lower_threshold_price.size = 8

-- Parse: Auction Collar Lower Threshold Price
siac_cts_output_cta_v2_10.auction_collar_lower_threshold_price.parse = TvbRange.uint64

-- Display: Auction Collar Lower Threshold Price
siac_cts_output_cta_v2_10.auction_collar_lower_threshold_price.display = function(value)
  return "Auction Collar Lower Threshold Price: "..value
end

-- Translate: Auction Collar Lower Threshold Price
siac_cts_output_cta_v2_10.auction_collar_lower_threshold_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Lower Threshold Price
siac_cts_output_cta_v2_10.auction_collar_lower_threshold_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.auction_collar_lower_threshold_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.auction_collar_lower_threshold_price.parse(range)
  local value = siac_cts_output_cta_v2_10.auction_collar_lower_threshold_price.translate(raw)
  local display = siac_cts_output_cta_v2_10.auction_collar_lower_threshold_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.auction_collar_lower_threshold_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Reference Price: The Auction Collar Reference Price represents the price used by
-- the exchange to establish the Auction Collar

siac_cts_output_cta_v2_10.auction_collar_reference_price = {}

-- Size: Auction Collar Reference Price
siac_cts_output_cta_v2_10.auction_collar_reference_price.size = 8

-- Parse: Auction Collar Reference Price
siac_cts_output_cta_v2_10.auction_collar_reference_price.parse = TvbRange.uint64

-- Display: Auction Collar Reference Price
siac_cts_output_cta_v2_10.auction_collar_reference_price.display = function(value)
  return "Auction Collar Reference Price: "..value
end

-- Translate: Auction Collar Reference Price
siac_cts_output_cta_v2_10.auction_collar_reference_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Reference Price
siac_cts_output_cta_v2_10.auction_collar_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.auction_collar_reference_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.auction_collar_reference_price.parse(range)
  local value = siac_cts_output_cta_v2_10.auction_collar_reference_price.translate(raw)
  local display = siac_cts_output_cta_v2_10.auction_collar_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.auction_collar_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Upper Threshold Price: Represents the latest upper threshold price of the Auction
-- Collar

siac_cts_output_cta_v2_10.auction_collar_upper_threshold_price = {}

-- Size: Auction Collar Upper Threshold Price
siac_cts_output_cta_v2_10.auction_collar_upper_threshold_price.size = 8

-- Parse: Auction Collar Upper Threshold Price
siac_cts_output_cta_v2_10.auction_collar_upper_threshold_price.parse = TvbRange.uint64

-- Display: Auction Collar Upper Threshold Price
siac_cts_output_cta_v2_10.auction_collar_upper_threshold_price.display = function(value)
  return "Auction Collar Upper Threshold Price: "..value
end

-- Translate: Auction Collar Upper Threshold Price
siac_cts_output_cta_v2_10.auction_collar_upper_threshold_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Upper Threshold Price
siac_cts_output_cta_v2_10.auction_collar_upper_threshold_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.auction_collar_upper_threshold_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.auction_collar_upper_threshold_price.parse(range)
  local value = siac_cts_output_cta_v2_10.auction_collar_upper_threshold_price.translate(raw)
  local display = siac_cts_output_cta_v2_10.auction_collar_upper_threshold_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.auction_collar_upper_threshold_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Index Value: The Bid Index Value represents the value of the index’s calculation formula
-- using the current Bid values of the component securities.

siac_cts_output_cta_v2_10.bid_index_value = {}

-- Size: Bid Index Value
siac_cts_output_cta_v2_10.bid_index_value.size = 8

-- Parse: Bid Index Value
siac_cts_output_cta_v2_10.bid_index_value.parse = TvbRange.int64

-- Display: Bid Index Value
siac_cts_output_cta_v2_10.bid_index_value.display = function(value)
  return "Bid Index Value: "..value
end

-- Translate: Bid Index Value
siac_cts_output_cta_v2_10.bid_index_value.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Bid Index Value
siac_cts_output_cta_v2_10.bid_index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.bid_index_value.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.bid_index_value.parse(range)
  local value = siac_cts_output_cta_v2_10.bid_index_value.translate(raw)
  local display = siac_cts_output_cta_v2_10.bid_index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.bid_index_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Checksum: Lower 2 bytes of the 4 byte sum of all the bytes in the block, excluding this
-- Block Checksum field

siac_cts_output_cta_v2_10.block_checksum = {}

-- Size: Block Checksum
siac_cts_output_cta_v2_10.block_checksum.size = 2

-- Parse: Block Checksum
siac_cts_output_cta_v2_10.block_checksum.parse = TvbRange.uint

-- Display: Block Checksum
siac_cts_output_cta_v2_10.block_checksum.display = function(value)
  return "Block Checksum: "..value
end

-- Dissect: Block Checksum
siac_cts_output_cta_v2_10.block_checksum.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.block_checksum.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.block_checksum.parse(range)
  local display = siac_cts_output_cta_v2_10.block_checksum.display(value, buffer, offset, packet, parent)

  local item = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.block_checksum, range, value, display)

  -- Verified only where the reader asks: the sum of the bytes covered, its own left out
  if siac_cts_output_cta_v2_10.verify_checksums then
    local start = offset - 18
    local computed = checksum_sum(buffer(start, buffer:len() - start), offset - start, length, 65536)

    if computed == nil then
      tree.append_text(item, " [unverified]")
    elseif computed == value then
      tree.append_text(item, " [correct]")
    else
      tree.append_text(item, " [incorrect, should be "..computed.."]")
      item:add_proto_expert_info(omi_siac_cts_output_cta_v2_10.experts.block_checksum_incorrect, "Block Checksum incorrect: "..value..", should be "..computed)
    end
  else
    tree.append_text(item, " [unverified]")
  end

  return offset + length, value
end

-- ***********************************************************************
-- Block Pad Byte: Cta Block Pad Byte

siac_cts_output_cta_v2_10.block_pad_byte = {}

-- Size: Block Pad Byte
siac_cts_output_cta_v2_10.block_pad_byte.size = 1

-- Parse: Block Pad Byte
siac_cts_output_cta_v2_10.block_pad_byte.parse = TvbRange.uint

-- Display: Block Pad Byte
siac_cts_output_cta_v2_10.block_pad_byte.display = function(value)
  return "Block Pad Byte: "..value
end

-- Dissect: Block Pad Byte
siac_cts_output_cta_v2_10.block_pad_byte.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.block_pad_byte.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.block_pad_byte.parse(range)
  local display = siac_cts_output_cta_v2_10.block_pad_byte.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.block_pad_byte, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Sequence Number: All transmission blocks are assigned a sequential Block Sequence Number

siac_cts_output_cta_v2_10.block_sequence_number = {}

-- Size: Block Sequence Number
siac_cts_output_cta_v2_10.block_sequence_number.size = 4

-- Parse: Block Sequence Number
siac_cts_output_cta_v2_10.block_sequence_number.parse = TvbRange.uint

-- Display: Block Sequence Number
siac_cts_output_cta_v2_10.block_sequence_number.display = function(value)
  return "Block Sequence Number: "..value
end

-- Dissect: Block Sequence Number
siac_cts_output_cta_v2_10.block_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.block_sequence_number.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.block_sequence_number.parse(range)
  local display = siac_cts_output_cta_v2_10.block_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.block_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Size: Indicate size in bytes of the entire transmission bloc

siac_cts_output_cta_v2_10.block_size = {}

-- Size: Block Size
siac_cts_output_cta_v2_10.block_size.size = 2

-- Parse: Block Size
siac_cts_output_cta_v2_10.block_size.parse = TvbRange.uint

-- Display: Block Size
siac_cts_output_cta_v2_10.block_size.display = function(value)
  return "Block Size: "..value
end

-- Dissect: Block Size
siac_cts_output_cta_v2_10.block_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.block_size.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.block_size.parse(range)
  local display = siac_cts_output_cta_v2_10.block_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.block_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Volume: The Buy Volume represents the reported imbalance of buy orders without matching sell
-- orders for the security for a Participant.

siac_cts_output_cta_v2_10.buy_volume = {}

-- Size: Buy Volume
siac_cts_output_cta_v2_10.buy_volume.size = 4

-- Parse: Buy Volume
siac_cts_output_cta_v2_10.buy_volume.parse = TvbRange.uint

-- Display: Buy Volume
siac_cts_output_cta_v2_10.buy_volume.display = function(value)
  return "Buy Volume: "..value
end

-- Dissect: Buy Volume
siac_cts_output_cta_v2_10.buy_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.buy_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.buy_volume.parse(range)
  local display = siac_cts_output_cta_v2_10.buy_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.buy_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Error Action: Denotes whether the referenced transaction is to be cancelled or error

siac_cts_output_cta_v2_10.cancel_error_action = {}

-- Size: Cancel Error Action
siac_cts_output_cta_v2_10.cancel_error_action.size = 1

-- Parse: Cancel Error Action
siac_cts_output_cta_v2_10.cancel_error_action.parse = TvbRange.string

-- Display: Cancel Error Action
siac_cts_output_cta_v2_10.cancel_error_action.labels = {
  ["1"] = "Cancel Error Action: Cancel (1)",
  ["2"] = "Cancel Error Action: Error (2)",
}

siac_cts_output_cta_v2_10.cancel_error_action.display = function(value)
  return siac_cts_output_cta_v2_10.cancel_error_action.labels[value] or "Cancel Error Action: Unknown("..value..")"
end

-- Dissect: Cancel Error Action
siac_cts_output_cta_v2_10.cancel_error_action.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.cancel_error_action.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.cancel_error_action.parse(range)
  local display = siac_cts_output_cta_v2_10.cancel_error_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.cancel_error_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated High Low Last Indicator: Identifies the Consolidated High/Low/Last Price applicable
-- to the trade.

siac_cts_output_cta_v2_10.consolidated_high_low_last_indicator = {}

-- Size: Consolidated High Low Last Indicator
siac_cts_output_cta_v2_10.consolidated_high_low_last_indicator.size = 1

-- Parse: Consolidated High Low Last Indicator
siac_cts_output_cta_v2_10.consolidated_high_low_last_indicator.parse = TvbRange.string

-- Display: Consolidated High Low Last Indicator
siac_cts_output_cta_v2_10.consolidated_high_low_last_indicator.labels = {
  ["A"] = "Consolidated High Low Last Indicator: None (A)",
  ["B"] = "Consolidated High Low Last Indicator: High (B)",
  ["C"] = "Consolidated High Low Last Indicator: Low (C)",
  ["D"] = "Consolidated High Low Last Indicator: Last (D)",
  ["E"] = "Consolidated High Low Last Indicator: High Last (E)",
  ["F"] = "Consolidated High Low Last Indicator: Low Last (F)",
  ["G"] = "Consolidated High Low Last Indicator: High Low Last (G)",
  ["H"] = "Consolidated High Low Last Indicator: High Low (H)",
}

siac_cts_output_cta_v2_10.consolidated_high_low_last_indicator.display = function(value)
  return siac_cts_output_cta_v2_10.consolidated_high_low_last_indicator.labels[value] or "Consolidated High Low Last Indicator: Unknown("..value..")"
end

-- Dissect: Consolidated High Low Last Indicator
siac_cts_output_cta_v2_10.consolidated_high_low_last_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.consolidated_high_low_last_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.consolidated_high_low_last_indicator.parse(range)
  local display = siac_cts_output_cta_v2_10.consolidated_high_low_last_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.consolidated_high_low_last_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Control Message Type

siac_cts_output_cta_v2_10.control_message_type = {}

-- Size: Control Message Type
siac_cts_output_cta_v2_10.control_message_type.size = 1

-- Parse: Control Message Type
siac_cts_output_cta_v2_10.control_message_type.parse = TvbRange.string

-- Display: Control Message Type
siac_cts_output_cta_v2_10.control_message_type.labels = {
  ["A"] = "Control Message Type: Start Of Day Message (A)",
  ["L"] = "Control Message Type: Reset Block Sequence Number Message (L)",
  ["P"] = "Control Message Type: Disaster Recovery Data Center Activation Message (P)",
  ["T"] = "Control Message Type: Line Integrity Message (T)",
  ["Z"] = "Control Message Type: End Of Day Message (Z)",
}

siac_cts_output_cta_v2_10.control_message_type.display = function(value)
  return siac_cts_output_cta_v2_10.control_message_type.labels[value] or "Control Message Type: Unknown("..value..")"
end

-- Dissect: Control Message Type
siac_cts_output_cta_v2_10.control_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.control_message_type.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.control_message_type.parse(range)
  local display = siac_cts_output_cta_v2_10.control_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.control_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Crossing Session I Total Trades Volume: Contains the number of shares traded at the Participant’s
-- close price and taking place after the close of a Participant’s regular session.

siac_cts_output_cta_v2_10.crossing_session_i_total_trades_volume = {}

-- Size: Crossing Session I Total Trades Volume
siac_cts_output_cta_v2_10.crossing_session_i_total_trades_volume.size = 8

-- Parse: Crossing Session I Total Trades Volume
siac_cts_output_cta_v2_10.crossing_session_i_total_trades_volume.parse = TvbRange.uint64

-- Display: Crossing Session I Total Trades Volume
siac_cts_output_cta_v2_10.crossing_session_i_total_trades_volume.display = function(value)
  return "Crossing Session I Total Trades Volume: "..value
end

-- Dissect: Crossing Session I Total Trades Volume
siac_cts_output_cta_v2_10.crossing_session_i_total_trades_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.crossing_session_i_total_trades_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.crossing_session_i_total_trades_volume.parse(range)
  local display = siac_cts_output_cta_v2_10.crossing_session_i_total_trades_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.crossing_session_i_total_trades_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Crossing Session Ii Dollar Value: Contains the Dollar Value traded after the close of a
-- Participant’s regular session.

siac_cts_output_cta_v2_10.crossing_session_ii_dollar_value = {}

-- Size: Crossing Session Ii Dollar Value
siac_cts_output_cta_v2_10.crossing_session_ii_dollar_value.size = 8

-- Parse: Crossing Session Ii Dollar Value
siac_cts_output_cta_v2_10.crossing_session_ii_dollar_value.parse = TvbRange.uint64

-- Display: Crossing Session Ii Dollar Value
siac_cts_output_cta_v2_10.crossing_session_ii_dollar_value.display = function(value)
  return "Crossing Session Ii Dollar Value: "..value
end

-- Translate: Crossing Session Ii Dollar Value
siac_cts_output_cta_v2_10.crossing_session_ii_dollar_value.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Crossing Session Ii Dollar Value
siac_cts_output_cta_v2_10.crossing_session_ii_dollar_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.crossing_session_ii_dollar_value.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.crossing_session_ii_dollar_value.parse(range)
  local value = siac_cts_output_cta_v2_10.crossing_session_ii_dollar_value.translate(raw)
  local display = siac_cts_output_cta_v2_10.crossing_session_ii_dollar_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.crossing_session_ii_dollar_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Crossing Session Ii Total Trades Volume: Contains the number of shares traded after the close of
-- a Participant’s regular session.

siac_cts_output_cta_v2_10.crossing_session_ii_total_trades_volume = {}

-- Size: Crossing Session Ii Total Trades Volume
siac_cts_output_cta_v2_10.crossing_session_ii_total_trades_volume.size = 8

-- Parse: Crossing Session Ii Total Trades Volume
siac_cts_output_cta_v2_10.crossing_session_ii_total_trades_volume.parse = TvbRange.uint64

-- Display: Crossing Session Ii Total Trades Volume
siac_cts_output_cta_v2_10.crossing_session_ii_total_trades_volume.display = function(value)
  return "Crossing Session Ii Total Trades Volume: "..value
end

-- Dissect: Crossing Session Ii Total Trades Volume
siac_cts_output_cta_v2_10.crossing_session_ii_total_trades_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.crossing_session_ii_total_trades_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.crossing_session_ii_total_trades_volume.parse(range)
  local display = siac_cts_output_cta_v2_10.crossing_session_ii_total_trades_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.crossing_session_ii_total_trades_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Data Feed Indicator: T for Consolidated Tape System (CTS)

siac_cts_output_cta_v2_10.data_feed_indicator = {}

-- Size: Data Feed Indicator
siac_cts_output_cta_v2_10.data_feed_indicator.size = 1

-- Parse: Data Feed Indicator
siac_cts_output_cta_v2_10.data_feed_indicator.parse = TvbRange.string

-- Display: Data Feed Indicator
siac_cts_output_cta_v2_10.data_feed_indicator.display = function(value)
  if value == "T" then
    return "Data Feed Indicator: Consolidated Tape System (T)"
  end

  return "Data Feed Indicator: Unknown("..value..")"
end

-- Dissect: Data Feed Indicator
siac_cts_output_cta_v2_10.data_feed_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.data_feed_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.data_feed_indicator.parse(range)
  local display = siac_cts_output_cta_v2_10.data_feed_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.data_feed_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Dollar Value: The Dollar Value represents the total dollar worth of the daily trade transactions.

siac_cts_output_cta_v2_10.dollar_value = {}

-- Size: Dollar Value
siac_cts_output_cta_v2_10.dollar_value.size = 8

-- Parse: Dollar Value
siac_cts_output_cta_v2_10.dollar_value.parse = TvbRange.uint64

-- Display: Dollar Value
siac_cts_output_cta_v2_10.dollar_value.display = function(value)
  return "Dollar Value: "..value
end

-- Translate: Dollar Value
siac_cts_output_cta_v2_10.dollar_value.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Dollar Value
siac_cts_output_cta_v2_10.dollar_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.dollar_value.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.dollar_value.parse(range)
  local value = siac_cts_output_cta_v2_10.dollar_value.translate(raw)
  local display = siac_cts_output_cta_v2_10.dollar_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.dollar_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Extended Hours Or Sequence Type: Category 3: Extended Hours Or Sequence Type

siac_cts_output_cta_v2_10.extended_hours_or_sequence_type = {}

-- Size: Extended Hours Or Sequence Type
siac_cts_output_cta_v2_10.extended_hours_or_sequence_type.size = 1

-- Parse: Extended Hours Or Sequence Type
siac_cts_output_cta_v2_10.extended_hours_or_sequence_type.parse = TvbRange.string

-- Display: Extended Hours Or Sequence Type
siac_cts_output_cta_v2_10.extended_hours_or_sequence_type.display = function(value)
  if value == " " then
    return "Extended Hours Or Sequence Type: Not Extended Hours Or Sold Out Of Sequence (<whitespace>)"
  end
  if value == "L" then
    return "Extended Hours Or Sequence Type: Sold Last (L)"
  end
  if value == "T" then
    return "Extended Hours Or Sequence Type: Extended Hours Trade (T)"
  end
  if value == "U" then
    return "Extended Hours Or Sequence Type: Extended Hours Sold (U)"
  end
  if value == "Z" then
    return "Extended Hours Or Sequence Type: Sold Out Of Sequence (Z)"
  end

  return "Extended Hours Or Sequence Type: Unknown("..value..")"
end

-- Dissect: Extended Hours Or Sequence Type
siac_cts_output_cta_v2_10.extended_hours_or_sequence_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.extended_hours_or_sequence_type.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.extended_hours_or_sequence_type.parse(range)
  local display = siac_cts_output_cta_v2_10.extended_hours_or_sequence_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.extended_hours_or_sequence_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Status Indicator: Identifies the financial status of the security.

siac_cts_output_cta_v2_10.financial_status_indicator = {}

-- Size: Financial Status Indicator
siac_cts_output_cta_v2_10.financial_status_indicator.size = 1

-- Parse: Financial Status Indicator
siac_cts_output_cta_v2_10.financial_status_indicator.parse = TvbRange.string

-- Display: Financial Status Indicator
siac_cts_output_cta_v2_10.financial_status_indicator.labels = {
  ["0"] = "Financial Status Indicator: Not Applicable (0)",
  ["1"] = "Financial Status Indicator: Bankrupt (1)",
  ["2"] = "Financial Status Indicator: Below Continuing Listing Standards (2)",
  ["3"] = "Financial Status Indicator: Bankrupt And Below Continuing Listing Standards (3)",
  ["4"] = "Financial Status Indicator: Late Filing (4)",
  ["5"] = "Financial Status Indicator: Bankrupt And Late Filing (5)",
  ["6"] = "Financial Status Indicator: Below Continuing Listing Standards And Late Filing (6)",
  ["7"] = "Financial Status Indicator: Bankrupt Below Continuing Listing Standards And Late Filing (7)",
  ["8"] = "Financial Status Indicator: Creations Suspended (8)",
  ["9"] = "Financial Status Indicator: Redemptions Suspended (9)",
  ["A"] = "Financial Status Indicator: Liquidation (A)",
}

siac_cts_output_cta_v2_10.financial_status_indicator.display = function(value)
  return siac_cts_output_cta_v2_10.financial_status_indicator.labels[value] or "Financial Status Indicator: Unknown("..value..")"
end

-- Dissect: Financial Status Indicator
siac_cts_output_cta_v2_10.financial_status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.financial_status_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.financial_status_indicator.parse(range)
  local display = siac_cts_output_cta_v2_10.financial_status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.financial_status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fractional Total Volume: Contains Total Volume of shares traded in a security either on a
-- Consolidated or an individual Participant basis at the time it is disseminated

siac_cts_output_cta_v2_10.fractional_total_volume = {}

-- Size: Fractional Total Volume
siac_cts_output_cta_v2_10.fractional_total_volume.size = 8

-- Parse: Fractional Total Volume
siac_cts_output_cta_v2_10.fractional_total_volume.parse = TvbRange.uint64

-- Display: Fractional Total Volume
siac_cts_output_cta_v2_10.fractional_total_volume.display = function(value)
  return "Fractional Total Volume: "..value
end

-- Translate: Fractional Total Volume
siac_cts_output_cta_v2_10.fractional_total_volume.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Fractional Total Volume
siac_cts_output_cta_v2_10.fractional_total_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.fractional_total_volume.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.fractional_total_volume.parse(range)
  local value = siac_cts_output_cta_v2_10.fractional_total_volume.translate(raw)
  local display = siac_cts_output_cta_v2_10.fractional_total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fractional Trade Total Volume: Contains the total number of shares traded for each Participant.

siac_cts_output_cta_v2_10.fractional_trade_total_volume = {}

-- Size: Fractional Trade Total Volume
siac_cts_output_cta_v2_10.fractional_trade_total_volume.size = 8

-- Parse: Fractional Trade Total Volume
siac_cts_output_cta_v2_10.fractional_trade_total_volume.parse = TvbRange.uint64

-- Display: Fractional Trade Total Volume
siac_cts_output_cta_v2_10.fractional_trade_total_volume.display = function(value)
  return "Fractional Trade Total Volume: "..value
end

-- Translate: Fractional Trade Total Volume
siac_cts_output_cta_v2_10.fractional_trade_total_volume.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Fractional Trade Total Volume
siac_cts_output_cta_v2_10.fractional_trade_total_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.fractional_trade_total_volume.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.fractional_trade_total_volume.parse(range)
  local value = siac_cts_output_cta_v2_10.fractional_trade_total_volume.translate(raw)
  local display = siac_cts_output_cta_v2_10.fractional_trade_total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_trade_total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fractional Trade Volume: The Fractional Trade Volume contains the total number of shares which
-- traded in a single transaction for an individual security.

siac_cts_output_cta_v2_10.fractional_trade_volume = {}

-- Size: Fractional Trade Volume
siac_cts_output_cta_v2_10.fractional_trade_volume.size = 8

-- Parse: Fractional Trade Volume
siac_cts_output_cta_v2_10.fractional_trade_volume.parse = TvbRange.uint64

-- Display: Fractional Trade Volume
siac_cts_output_cta_v2_10.fractional_trade_volume.display = function(value)
  return "Fractional Trade Volume: "..value
end

-- Translate: Fractional Trade Volume
siac_cts_output_cta_v2_10.fractional_trade_volume.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Fractional Trade Volume
siac_cts_output_cta_v2_10.fractional_trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.fractional_trade_volume.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.fractional_trade_volume.parse(range)
  local value = siac_cts_output_cta_v2_10.fractional_trade_volume.translate(raw)
  local display = siac_cts_output_cta_v2_10.fractional_trade_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_trade_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fractional Trade Volume Short: The Fractional Trade Volume contains the total number of shares
-- which traded in a single transaction for an individual security.

siac_cts_output_cta_v2_10.fractional_trade_volume_short = {}

-- Size: Fractional Trade Volume Short
siac_cts_output_cta_v2_10.fractional_trade_volume_short.size = 4

-- Parse: Fractional Trade Volume Short
siac_cts_output_cta_v2_10.fractional_trade_volume_short.parse = TvbRange.uint

-- Display: Fractional Trade Volume Short
siac_cts_output_cta_v2_10.fractional_trade_volume_short.display = function(value)
  return "Fractional Trade Volume Short: "..value
end

-- Translate: Fractional Trade Volume Short
siac_cts_output_cta_v2_10.fractional_trade_volume_short.translate = function(raw)
  return raw/1000000
end

-- Dissect: Fractional Trade Volume Short
siac_cts_output_cta_v2_10.fractional_trade_volume_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.fractional_trade_volume_short.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.fractional_trade_volume_short.parse(range)
  local value = siac_cts_output_cta_v2_10.fractional_trade_volume_short.translate(raw)
  local display = siac_cts_output_cta_v2_10.fractional_trade_volume_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_trade_volume_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Future Use: Field is reserved for future use.

siac_cts_output_cta_v2_10.future_use = {}

-- Size: Future Use
siac_cts_output_cta_v2_10.future_use.size = 62

-- Display: Future Use
siac_cts_output_cta_v2_10.future_use.display = function(value)
  return "Future Use: "..value
end

-- Dissect: Future Use
siac_cts_output_cta_v2_10.future_use.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.future_use.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cts_output_cta_v2_10.future_use.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.future_use, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Halt Reason: Denotes the reason for the Opening Delay or Trading Halt

siac_cts_output_cta_v2_10.halt_reason = {}

-- Size: Halt Reason
siac_cts_output_cta_v2_10.halt_reason.size = 1

-- Parse: Halt Reason
siac_cts_output_cta_v2_10.halt_reason.parse = TvbRange.string

-- Display: Halt Reason
siac_cts_output_cta_v2_10.halt_reason.display = function(value)
  if value == " " then
    return "Halt Reason: Not Applicable (<whitespace>)"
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
    return "Halt Reason: Limit Up Limit Down Trading Pause (M)"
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
    return "Halt Reason: Subpenny Trading (Y)"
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
siac_cts_output_cta_v2_10.halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.halt_reason.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.halt_reason.parse(range)
  local display = siac_cts_output_cta_v2_10.halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.halt_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Held Trade Indicator: The Held Trade Indicator reflects whether this trade qualifies for the
-- Participant or Consolidated Last Price at the time it is disseminated

siac_cts_output_cta_v2_10.held_trade_indicator = {}

-- Size: Held Trade Indicator
siac_cts_output_cta_v2_10.held_trade_indicator.size = 1

-- Parse: Held Trade Indicator
siac_cts_output_cta_v2_10.held_trade_indicator.parse = TvbRange.string

-- Display: Held Trade Indicator
siac_cts_output_cta_v2_10.held_trade_indicator.display = function(value)
  if value == " " then
    return "Held Trade Indicator: Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Held Trade Indicator: Cannot Be Used As A Last Sale For Both Participant And Consolidated Basis (A)"
  end
  if value == "B" then
    return "Held Trade Indicator: Can Be Used As A Last Sale For Participant But Not Consolidated Basis (B)"
  end
  if value == "C" then
    return "Held Trade Indicator: Can Be Used As A Last Sale For Participant And Consolidated Basis (C)"
  end

  return "Held Trade Indicator: Unknown("..value..")"
end

-- Dissect: Held Trade Indicator
siac_cts_output_cta_v2_10.held_trade_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.held_trade_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.held_trade_indicator.parse(range)
  local display = siac_cts_output_cta_v2_10.held_trade_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.held_trade_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Indication Price Upper Limit Price Band: Represents an approximation of what the high end
-- Offer price of a security's trading range may be, or the upper price band value for a security.
-- Has implied 6 decimal places

siac_cts_output_cta_v2_10.high_indication_price_upper_limit_price_band = {}

-- Size: High Indication Price Upper Limit Price Band
siac_cts_output_cta_v2_10.high_indication_price_upper_limit_price_band.size = 8

-- Parse: High Indication Price Upper Limit Price Band
siac_cts_output_cta_v2_10.high_indication_price_upper_limit_price_band.parse = TvbRange.uint64

-- Display: High Indication Price Upper Limit Price Band
siac_cts_output_cta_v2_10.high_indication_price_upper_limit_price_band.display = function(value)
  return "High Indication Price Upper Limit Price Band: "..value
end

-- Translate: High Indication Price Upper Limit Price Band
siac_cts_output_cta_v2_10.high_indication_price_upper_limit_price_band.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: High Indication Price Upper Limit Price Band
siac_cts_output_cta_v2_10.high_indication_price_upper_limit_price_band.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.high_indication_price_upper_limit_price_band.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.high_indication_price_upper_limit_price_band.parse(range)
  local value = siac_cts_output_cta_v2_10.high_indication_price_upper_limit_price_band.translate(raw)
  local display = siac_cts_output_cta_v2_10.high_indication_price_upper_limit_price_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.high_indication_price_upper_limit_price_band, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Price: The High Price represents the highest price paid for a security during the trading
-- day

siac_cts_output_cta_v2_10.high_price = {}

-- Size: High Price
siac_cts_output_cta_v2_10.high_price.size = 8

-- Parse: High Price
siac_cts_output_cta_v2_10.high_price.parse = TvbRange.uint64

-- Display: High Price
siac_cts_output_cta_v2_10.high_price.display = function(value)
  return "High Price: "..value
end

-- Translate: High Price
siac_cts_output_cta_v2_10.high_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: High Price
siac_cts_output_cta_v2_10.high_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.high_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.high_price.parse(range)
  local value = siac_cts_output_cta_v2_10.high_price.translate(raw)
  local display = siac_cts_output_cta_v2_10.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.high_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Symbol: Contains the Index symbol

siac_cts_output_cta_v2_10.index_symbol = {}

-- Size: Index Symbol
siac_cts_output_cta_v2_10.index_symbol.size = 11

-- Display: Index Symbol
siac_cts_output_cta_v2_10.index_symbol.display = function(value)
  return "Index Symbol: "..value
end

-- Dissect: Index Symbol
siac_cts_output_cta_v2_10.index_symbol.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.index_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cts_output_cta_v2_10.index_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.index_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Index Value: The Index Value represents a statistical composite that measures changes in the
-- economy or in financial markets

siac_cts_output_cta_v2_10.index_value = {}

-- Size: Index Value
siac_cts_output_cta_v2_10.index_value.size = 8

-- Parse: Index Value
siac_cts_output_cta_v2_10.index_value.parse = TvbRange.int64

-- Display: Index Value
siac_cts_output_cta_v2_10.index_value.display = function(value)
  return "Index Value: "..value
end

-- Translate: Index Value
siac_cts_output_cta_v2_10.index_value.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Index Value
siac_cts_output_cta_v2_10.index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.index_value.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.index_value.parse(range)
  local value = siac_cts_output_cta_v2_10.index_value.translate(raw)
  local display = siac_cts_output_cta_v2_10.index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.index_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indices Message Type

siac_cts_output_cta_v2_10.indices_message_type = {}

-- Size: Indices Message Type
siac_cts_output_cta_v2_10.indices_message_type.size = 1

-- Parse: Indices Message Type
siac_cts_output_cta_v2_10.indices_message_type.parse = TvbRange.string

-- Display: Indices Message Type
siac_cts_output_cta_v2_10.indices_message_type.labels = {
  ["I"] = "Indices Message Type: Index Message (I)",
  ["Q"] = "Indices Message Type: Bid And Offer Index Message (Q)",
}

siac_cts_output_cta_v2_10.indices_message_type.display = function(value)
  return siac_cts_output_cta_v2_10.indices_message_type.labels[value] or "Indices Message Type: Unknown("..value..")"
end

-- Dissect: Indices Message Type
siac_cts_output_cta_v2_10.indices_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.indices_message_type.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.indices_message_type.parse(range)
  local display = siac_cts_output_cta_v2_10.indices_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.indices_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Initiating Participant Id: Participant or Processor that generated the message

siac_cts_output_cta_v2_10.initiating_participant_id = {}

-- Size: Initiating Participant Id
siac_cts_output_cta_v2_10.initiating_participant_id.size = 1

-- Parse: Initiating Participant Id
siac_cts_output_cta_v2_10.initiating_participant_id.parse = TvbRange.string

-- Display: Initiating Participant Id
siac_cts_output_cta_v2_10.initiating_participant_id.labels = {
  ["A"] = "Initiating Participant Id: Nyse American (A)",
  ["B"] = "Initiating Participant Id: Nasdaq Bx (B)",
  ["C"] = "Initiating Participant Id: Nyse National (C)",
  ["D"] = "Initiating Participant Id: Adf (D)",
  ["H"] = "Initiating Participant Id: Miax (H)",
  ["I"] = "Initiating Participant Id: Ise (I)",
  ["J"] = "Initiating Participant Id: Cboe Edga (J)",
  ["K"] = "Initiating Participant Id: Cboe Edgx (K)",
  ["L"] = "Initiating Participant Id: Ltse (L)",
  ["M"] = "Initiating Participant Id: Nyse Chicago (M)",
  ["N"] = "Initiating Participant Id: Nyse (N)",
  ["P"] = "Initiating Participant Id: Nyse Arca (P)",
  ["S"] = "Initiating Participant Id: Cts (S)",
  ["T"] = "Initiating Participant Id: Nasdaq (T)",
  ["U"] = "Initiating Participant Id: Members Exchange (U)",
  ["V"] = "Initiating Participant Id: Iex (V)",
  ["W"] = "Initiating Participant Id: Cbsx (W)",
  ["X"] = "Initiating Participant Id: Nasdaq Psx (X)",
  ["Y"] = "Initiating Participant Id: Cboe Byx (Y)",
  ["Z"] = "Initiating Participant Id: Cboe Bzx (Z)",
}

siac_cts_output_cta_v2_10.initiating_participant_id.display = function(value)
  return siac_cts_output_cta_v2_10.initiating_participant_id.labels[value] or "Initiating Participant Id: Unknown("..value..")"
end

-- Dissect: Initiating Participant Id
siac_cts_output_cta_v2_10.initiating_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.initiating_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.initiating_participant_id.parse(range)
  local display = siac_cts_output_cta_v2_10.initiating_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.initiating_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Type: Identifies the instrument type relevant to the trade

siac_cts_output_cta_v2_10.instrument_type = {}

-- Size: Instrument Type
siac_cts_output_cta_v2_10.instrument_type.size = 1

-- Parse: Instrument Type
siac_cts_output_cta_v2_10.instrument_type.parse = TvbRange.string

-- Display: Instrument Type
siac_cts_output_cta_v2_10.instrument_type.labels = {
  ["0"] = "Instrument Type: Cta Eligible Equity (0)",
  ["1"] = "Instrument Type: Local Issue (1)",
  ["2"] = "Instrument Type: Corporate Bond (2)",
  ["3"] = "Instrument Type: Government Bond (3)",
}

siac_cts_output_cta_v2_10.instrument_type.display = function(value)
  return siac_cts_output_cta_v2_10.instrument_type.labels[value] or "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
siac_cts_output_cta_v2_10.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.instrument_type.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.instrument_type.parse(range)
  local display = siac_cts_output_cta_v2_10.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.instrument_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Participant Id: Refer to Participant ID field description for Participant codes

siac_cts_output_cta_v2_10.last_participant_id = {}

-- Size: Last Participant Id
siac_cts_output_cta_v2_10.last_participant_id.size = 1

-- Parse: Last Participant Id
siac_cts_output_cta_v2_10.last_participant_id.parse = TvbRange.string

-- Display: Last Participant Id
siac_cts_output_cta_v2_10.last_participant_id.labels = {
  ["A"] = "Last Participant Id: Nyse American (A)",
  ["B"] = "Last Participant Id: Nasdaq Bx (B)",
  ["C"] = "Last Participant Id: Nyse National (C)",
  ["D"] = "Last Participant Id: Finra Adf (D)",
  ["I"] = "Last Participant Id: Ise (I)",
  ["J"] = "Last Participant Id: Cboe Edga (J)",
  ["K"] = "Last Participant Id: Cboe Edgx (K)",
  ["L"] = "Last Participant Id: Ltse (L)",
  ["M"] = "Last Participant Id: Nyse Chicago (M)",
  ["N"] = "Last Participant Id: Nyse (N)",
  ["P"] = "Last Participant Id: Nyse Arca (P)",
  ["S"] = "Last Participant Id: Cts (S)",
  ["T"] = "Last Participant Id: Nasdaq (T)",
  ["V"] = "Last Participant Id: Iex (V)",
  ["W"] = "Last Participant Id: Cbsx (W)",
  ["X"] = "Last Participant Id: Nasdaq Psx (X)",
  ["Y"] = "Last Participant Id: Cboe Byx (Y)",
  ["Z"] = "Last Participant Id: Cboe Bzx (Z)",
}

siac_cts_output_cta_v2_10.last_participant_id.display = function(value)
  return siac_cts_output_cta_v2_10.last_participant_id.labels[value] or "Last Participant Id: Unknown("..value..")"
end

-- Dissect: Last Participant Id
siac_cts_output_cta_v2_10.last_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.last_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.last_participant_id.parse(range)
  local display = siac_cts_output_cta_v2_10.last_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.last_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Price: The Last Price represents the last price for that security either on a Consolidated
-- or an individual Participant basis at the time it is disseminated

siac_cts_output_cta_v2_10.last_price = {}

-- Size: Last Price
siac_cts_output_cta_v2_10.last_price.size = 8

-- Parse: Last Price
siac_cts_output_cta_v2_10.last_price.parse = TvbRange.uint64

-- Display: Last Price
siac_cts_output_cta_v2_10.last_price.display = function(value)
  return "Last Price: "..value
end

-- Translate: Last Price
siac_cts_output_cta_v2_10.last_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Last Price
siac_cts_output_cta_v2_10.last_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.last_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.last_price.parse(range)
  local value = siac_cts_output_cta_v2_10.last_price.translate(raw)
  local display = siac_cts_output_cta_v2_10.last_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.last_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Limit Up Limit Down Indicator: Identifies the Limit Up-Limit Down action related to a security

siac_cts_output_cta_v2_10.limit_up_limit_down_indicator = {}

-- Size: Limit Up Limit Down Indicator
siac_cts_output_cta_v2_10.limit_up_limit_down_indicator.size = 1

-- Parse: Limit Up Limit Down Indicator
siac_cts_output_cta_v2_10.limit_up_limit_down_indicator.parse = TvbRange.string

-- Display: Limit Up Limit Down Indicator
siac_cts_output_cta_v2_10.limit_up_limit_down_indicator.display = function(value)
  if value == " " then
    return "Limit Up Limit Down Indicator: Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Limit Up Limit Down Indicator: Limit Up Limit Down Price Band (A)"
  end
  if value == "B" then
    return "Limit Up Limit Down Indicator: Republished Limit Up Limit Down Price Band (B)"
  end
  if value == "C" then
    return "Limit Up Limit Down Indicator: National Best Bid Limit State Entered (C)"
  end
  if value == "D" then
    return "Limit Up Limit Down Indicator: National Best Bid Limit State Exited (D)"
  end
  if value == "E" then
    return "Limit Up Limit Down Indicator: National Best Offer Limit State Entered (E)"
  end
  if value == "F" then
    return "Limit Up Limit Down Indicator: National Best Offer Limit State Exited (F)"
  end
  if value == "G" then
    return "Limit Up Limit Down Indicator: National Best Bid And National Best Offer Limit State Entered (G)"
  end
  if value == "H" then
    return "Limit Up Limit Down Indicator: National Best Bid And National Best Offer Limit State Exited (H)"
  end
  if value == "I" then
    return "Limit Up Limit Down Indicator: National Best Bid Limit State Entered And National Best Offer Limit State Exited (I)"
  end
  if value == "J" then
    return "Limit Up Limit Down Indicator: National Best Bid Limit State Exited And National Best Offer Limit State Entered (J)"
  end

  return "Limit Up Limit Down Indicator: Unknown("..value..")"
end

-- Dissect: Limit Up Limit Down Indicator
siac_cts_output_cta_v2_10.limit_up_limit_down_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.limit_up_limit_down_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.limit_up_limit_down_indicator.parse(range)
  local display = siac_cts_output_cta_v2_10.limit_up_limit_down_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.limit_up_limit_down_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Indication Price Lower Limit Price Band: The Low Indication Price represents an approximation
-- of what the low end "Bid" price of a security's trading range may be

siac_cts_output_cta_v2_10.low_indication_price_lower_limit_price_band = {}

-- Size: Low Indication Price Lower Limit Price Band
siac_cts_output_cta_v2_10.low_indication_price_lower_limit_price_band.size = 8

-- Parse: Low Indication Price Lower Limit Price Band
siac_cts_output_cta_v2_10.low_indication_price_lower_limit_price_band.parse = TvbRange.uint64

-- Display: Low Indication Price Lower Limit Price Band
siac_cts_output_cta_v2_10.low_indication_price_lower_limit_price_band.display = function(value)
  return "Low Indication Price Lower Limit Price Band: "..value
end

-- Translate: Low Indication Price Lower Limit Price Band
siac_cts_output_cta_v2_10.low_indication_price_lower_limit_price_band.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Low Indication Price Lower Limit Price Band
siac_cts_output_cta_v2_10.low_indication_price_lower_limit_price_band.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.low_indication_price_lower_limit_price_band.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.low_indication_price_lower_limit_price_band.parse(range)
  local value = siac_cts_output_cta_v2_10.low_indication_price_lower_limit_price_band.translate(raw)
  local display = siac_cts_output_cta_v2_10.low_indication_price_lower_limit_price_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.low_indication_price_lower_limit_price_band, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Price: The Low Price represents the lowest price paid for a security during the trading day

siac_cts_output_cta_v2_10.low_price = {}

-- Size: Low Price
siac_cts_output_cta_v2_10.low_price.size = 8

-- Parse: Low Price
siac_cts_output_cta_v2_10.low_price.parse = TvbRange.uint64

-- Display: Low Price
siac_cts_output_cta_v2_10.low_price.display = function(value)
  return "Low Price: "..value
end

-- Translate: Low Price
siac_cts_output_cta_v2_10.low_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Low Price
siac_cts_output_cta_v2_10.low_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.low_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.low_price.parse(range)
  local value = siac_cts_output_cta_v2_10.low_price.translate(raw)
  local display = siac_cts_output_cta_v2_10.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.low_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Status Message Type

siac_cts_output_cta_v2_10.market_status_message_type = {}

-- Size: Market Status Message Type
siac_cts_output_cta_v2_10.market_status_message_type.size = 1

-- Parse: Market Status Message Type
siac_cts_output_cta_v2_10.market_status_message_type.parse = TvbRange.string

-- Display: Market Status Message Type
siac_cts_output_cta_v2_10.market_status_message_type.labels = {
  ["K"] = "Market Status Message Type: Market Wide Circuit Breaker Decline Level Status Message (K)",
  ["L"] = "Market Status Message Type: Market Wide Circuit Breaker Status Message (L)",
  ["N"] = "Market Status Message Type: Approximate Adjusted Volume Market Center Message (N)",
  ["V"] = "Market Status Message Type: Fractional Approximate Adjusted Volume Market Center Message (V)",
  ["O"] = "Market Status Message Type: Approximate Trades And Total Dollar Value Message (O)",
  ["P"] = "Market Status Message Type: Crossing Session Summary Message (P)",
}

siac_cts_output_cta_v2_10.market_status_message_type.display = function(value)
  return siac_cts_output_cta_v2_10.market_status_message_type.labels[value] or "Market Status Message Type: Unknown("..value..")"
end

-- Dissect: Market Status Message Type
siac_cts_output_cta_v2_10.market_status_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.market_status_message_type.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.market_status_message_type.parse(range)
  local display = siac_cts_output_cta_v2_10.market_status_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.market_status_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Wide Circuit Breaker Level Indicator: Identifies the daily established drop level value
-- associated with decline Level 1: 7% of Previous Close SP 500 Value

siac_cts_output_cta_v2_10.market_wide_circuit_breaker_level_indicator = {}

-- Size: Market Wide Circuit Breaker Level Indicator
siac_cts_output_cta_v2_10.market_wide_circuit_breaker_level_indicator.size = 1

-- Parse: Market Wide Circuit Breaker Level Indicator
siac_cts_output_cta_v2_10.market_wide_circuit_breaker_level_indicator.parse = TvbRange.string

-- Display: Market Wide Circuit Breaker Level Indicator
siac_cts_output_cta_v2_10.market_wide_circuit_breaker_level_indicator.display = function(value)
  if value == " " then
    return "Market Wide Circuit Breaker Level Indicator: Not Applicable (<whitespace>)"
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
siac_cts_output_cta_v2_10.market_wide_circuit_breaker_level_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.market_wide_circuit_breaker_level_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.market_wide_circuit_breaker_level_indicator.parse(range)
  local display = siac_cts_output_cta_v2_10.market_wide_circuit_breaker_level_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.market_wide_circuit_breaker_level_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Category: The Message Category represents the message classification

siac_cts_output_cta_v2_10.message_category = {}

-- Size: Message Category
siac_cts_output_cta_v2_10.message_category.size = 1

-- Parse: Message Category
siac_cts_output_cta_v2_10.message_category.parse = TvbRange.string

-- Display: Message Category
siac_cts_output_cta_v2_10.message_category.labels = {
  ["A"] = "Message Category: Administrative (A)",
  ["C"] = "Message Category: Control (C)",
  ["I"] = "Message Category: Indices (I)",
  ["M"] = "Message Category: Market Status (M)",
  ["P"] = "Message Category: Prior Day (P)",
  ["S"] = "Message Category: Summary (S)",
  ["T"] = "Message Category: Trade (T)",
}

siac_cts_output_cta_v2_10.message_category.display = function(value)
  return siac_cts_output_cta_v2_10.message_category.labels[value] or "Message Category: Unknown("..value..")"
end

-- Dissect: Message Category
siac_cts_output_cta_v2_10.message_category.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.message_category.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.message_category.parse(range)
  local display = siac_cts_output_cta_v2_10.message_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.message_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Id: The Message ID identifies the individual message within the block beginning with
-- number one

siac_cts_output_cta_v2_10.message_id = {}

-- Size: Message Id
siac_cts_output_cta_v2_10.message_id.size = 1

-- Parse: Message Id
siac_cts_output_cta_v2_10.message_id.parse = TvbRange.uint

-- Display: Message Id
siac_cts_output_cta_v2_10.message_id.display = function(value)
  return "Message Id: "..value
end

-- Dissect: Message Id
siac_cts_output_cta_v2_10.message_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.message_id.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.message_id.parse(range)
  local display = siac_cts_output_cta_v2_10.message_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.message_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: The Message Length identifies the total message length inclusive of the Message
-- Header and Message Body

siac_cts_output_cta_v2_10.message_length = {}

-- Size: Message Length
siac_cts_output_cta_v2_10.message_length.size = 2

-- Parse: Message Length
siac_cts_output_cta_v2_10.message_length.parse = TvbRange.uint

-- Display: Message Length
siac_cts_output_cta_v2_10.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
siac_cts_output_cta_v2_10.message_length.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.message_length.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.message_length.parse(range)
  local display = siac_cts_output_cta_v2_10.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Messages In Block: The number of messages contained in the transmission block

siac_cts_output_cta_v2_10.messages_in_block = {}

-- Size: Messages In Block
siac_cts_output_cta_v2_10.messages_in_block.size = 1

-- Parse: Messages In Block
siac_cts_output_cta_v2_10.messages_in_block.parse = TvbRange.uint

-- Display: Messages In Block
siac_cts_output_cta_v2_10.messages_in_block.display = function(value)
  return "Messages In Block: "..value
end

-- Dissect: Messages In Block
siac_cts_output_cta_v2_10.messages_in_block.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.messages_in_block.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.messages_in_block.parse(range)
  local display = siac_cts_output_cta_v2_10.messages_in_block.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.messages_in_block, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 1: Identifies the daily established drop level value (trigger value) associated with
-- each Decline Level 7%

siac_cts_output_cta_v2_10.mwcb_level_1 = {}

-- Size: Mwcb Level 1
siac_cts_output_cta_v2_10.mwcb_level_1.size = 8

-- Parse: Mwcb Level 1
siac_cts_output_cta_v2_10.mwcb_level_1.parse = TvbRange.int64

-- Display: Mwcb Level 1
siac_cts_output_cta_v2_10.mwcb_level_1.display = function(value)
  return "Mwcb Level 1: "..value
end

-- Translate: Mwcb Level 1
siac_cts_output_cta_v2_10.mwcb_level_1.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mwcb Level 1
siac_cts_output_cta_v2_10.mwcb_level_1.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.mwcb_level_1.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.mwcb_level_1.parse(range)
  local value = siac_cts_output_cta_v2_10.mwcb_level_1.translate(raw)
  local display = siac_cts_output_cta_v2_10.mwcb_level_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.mwcb_level_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 2: Decline Level 13% of Previous Close

siac_cts_output_cta_v2_10.mwcb_level_2 = {}

-- Size: Mwcb Level 2
siac_cts_output_cta_v2_10.mwcb_level_2.size = 8

-- Parse: Mwcb Level 2
siac_cts_output_cta_v2_10.mwcb_level_2.parse = TvbRange.int64

-- Display: Mwcb Level 2
siac_cts_output_cta_v2_10.mwcb_level_2.display = function(value)
  return "Mwcb Level 2: "..value
end

-- Translate: Mwcb Level 2
siac_cts_output_cta_v2_10.mwcb_level_2.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mwcb Level 2
siac_cts_output_cta_v2_10.mwcb_level_2.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.mwcb_level_2.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.mwcb_level_2.parse(range)
  local value = siac_cts_output_cta_v2_10.mwcb_level_2.translate(raw)
  local display = siac_cts_output_cta_v2_10.mwcb_level_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.mwcb_level_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 3: Decline Level 20% of Previous Close

siac_cts_output_cta_v2_10.mwcb_level_3 = {}

-- Size: Mwcb Level 3
siac_cts_output_cta_v2_10.mwcb_level_3.size = 8

-- Parse: Mwcb Level 3
siac_cts_output_cta_v2_10.mwcb_level_3.parse = TvbRange.int64

-- Display: Mwcb Level 3
siac_cts_output_cta_v2_10.mwcb_level_3.display = function(value)
  return "Mwcb Level 3: "..value
end

-- Translate: Mwcb Level 3
siac_cts_output_cta_v2_10.mwcb_level_3.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mwcb Level 3
siac_cts_output_cta_v2_10.mwcb_level_3.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.mwcb_level_3.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.mwcb_level_3.parse(range)
  local value = siac_cts_output_cta_v2_10.mwcb_level_3.translate(raw)
  local display = siac_cts_output_cta_v2_10.mwcb_level_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.mwcb_level_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Nanosecond portion of the time

siac_cts_output_cta_v2_10.nanoseconds = {}

-- Size: Nanoseconds
siac_cts_output_cta_v2_10.nanoseconds.size = 4

-- Parse: Nanoseconds
siac_cts_output_cta_v2_10.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
siac_cts_output_cta_v2_10.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
siac_cts_output_cta_v2_10.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.nanoseconds.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.nanoseconds.parse(range)
  local display = siac_cts_output_cta_v2_10.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Extensions: Identifies the number of manual or automatic extensions the applicable
-- auction has received

siac_cts_output_cta_v2_10.number_of_extensions = {}

-- Size: Number Of Extensions
siac_cts_output_cta_v2_10.number_of_extensions.size = 1

-- Parse: Number Of Extensions
siac_cts_output_cta_v2_10.number_of_extensions.parse = TvbRange.uint

-- Display: Number Of Extensions
siac_cts_output_cta_v2_10.number_of_extensions.display = function(value)
  return "Number Of Extensions: "..value
end

-- Dissect: Number Of Extensions
siac_cts_output_cta_v2_10.number_of_extensions.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.number_of_extensions.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.number_of_extensions.parse(range)
  local display = siac_cts_output_cta_v2_10.number_of_extensions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.number_of_extensions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Participants: Represents the actual number of Participants for which an issue will be
-- reported.

siac_cts_output_cta_v2_10.number_of_participants = {}

-- Size: Number Of Participants
siac_cts_output_cta_v2_10.number_of_participants.size = 1

-- Parse: Number Of Participants
siac_cts_output_cta_v2_10.number_of_participants.parse = TvbRange.uint

-- Display: Number Of Participants
siac_cts_output_cta_v2_10.number_of_participants.display = function(value)
  return "Number Of Participants: "..value
end

-- Dissect: Number Of Participants
siac_cts_output_cta_v2_10.number_of_participants.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.number_of_participants.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.number_of_participants.parse(range)
  local display = siac_cts_output_cta_v2_10.number_of_participants.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.number_of_participants, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Index Value: Represents the value of the index calculation formula using the current offer
-- values of the component securities

siac_cts_output_cta_v2_10.offer_index_value = {}

-- Size: Offer Index Value
siac_cts_output_cta_v2_10.offer_index_value.size = 8

-- Parse: Offer Index Value
siac_cts_output_cta_v2_10.offer_index_value.parse = TvbRange.int64

-- Display: Offer Index Value
siac_cts_output_cta_v2_10.offer_index_value.display = function(value)
  return "Offer Index Value: "..value
end

-- Translate: Offer Index Value
siac_cts_output_cta_v2_10.offer_index_value.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Offer Index Value
siac_cts_output_cta_v2_10.offer_index_value.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.offer_index_value.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.offer_index_value.parse(range)
  local value = siac_cts_output_cta_v2_10.offer_index_value.translate(raw)
  local display = siac_cts_output_cta_v2_10.offer_index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.offer_index_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Price: The Open Price represents the first qualifying price paid for a security during the
-- trading day.

siac_cts_output_cta_v2_10.open_price = {}

-- Size: Open Price
siac_cts_output_cta_v2_10.open_price.size = 8

-- Parse: Open Price
siac_cts_output_cta_v2_10.open_price.parse = TvbRange.uint64

-- Display: Open Price
siac_cts_output_cta_v2_10.open_price.display = function(value)
  return "Open Price: "..value
end

-- Translate: Open Price
siac_cts_output_cta_v2_10.open_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Open Price
siac_cts_output_cta_v2_10.open_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.open_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.open_price.parse(range)
  local value = siac_cts_output_cta_v2_10.open_price.translate(raw)
  local display = siac_cts_output_cta_v2_10.open_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.open_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Participant Reference Number: Contains the Participant Reference Number of transaction
-- to be corrected, cancelled or error

siac_cts_output_cta_v2_10.original_participant_reference_number = {}

-- Size: Original Participant Reference Number
siac_cts_output_cta_v2_10.original_participant_reference_number.size = 8

-- Parse: Original Participant Reference Number
siac_cts_output_cta_v2_10.original_participant_reference_number.parse = TvbRange.int64

-- Display: Original Participant Reference Number
siac_cts_output_cta_v2_10.original_participant_reference_number.display = function(value)
  return "Original Participant Reference Number: "..value
end

-- Dissect: Original Participant Reference Number
siac_cts_output_cta_v2_10.original_participant_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.original_participant_reference_number.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.original_participant_reference_number.parse(range)
  local display = siac_cts_output_cta_v2_10.original_participant_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.original_participant_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Participant or Processor that generated the message

siac_cts_output_cta_v2_10.participant_id = {}

-- Size: Participant Id
siac_cts_output_cta_v2_10.participant_id.size = 1

-- Parse: Participant Id
siac_cts_output_cta_v2_10.participant_id.parse = TvbRange.string

-- Display: Participant Id
siac_cts_output_cta_v2_10.participant_id.labels = {
  ["A"] = "Participant Id: Nyse American (A)",
  ["B"] = "Participant Id: Nasdaq Bx (B)",
  ["C"] = "Participant Id: Nyse National (C)",
  ["D"] = "Participant Id: Adf (D)",
  ["H"] = "Participant Id: Miax (H)",
  ["I"] = "Participant Id: Ise (I)",
  ["J"] = "Participant Id: Cboe Edga (J)",
  ["K"] = "Participant Id: Cboe Edgx (K)",
  ["L"] = "Participant Id: Ltse (L)",
  ["M"] = "Participant Id: Nyse Chicago (M)",
  ["N"] = "Participant Id: Nyse (N)",
  ["P"] = "Participant Id: Nyse Arca (P)",
  ["S"] = "Participant Id: Cts (S)",
  ["T"] = "Participant Id: Nasdaq (T)",
  ["U"] = "Participant Id: Members Exchange (U)",
  ["V"] = "Participant Id: Iex (V)",
  ["W"] = "Participant Id: Cbsx (W)",
  ["X"] = "Participant Id: Nasdaq Psx (X)",
  ["Y"] = "Participant Id: Cboe Byx (Y)",
  ["Z"] = "Participant Id: Cboe Bzx (Z)",
}

siac_cts_output_cta_v2_10.participant_id.display = function(value)
  return siac_cts_output_cta_v2_10.participant_id.labels[value] or "Participant Id: Unknown("..value..")"
end

-- Dissect: Participant Id
siac_cts_output_cta_v2_10.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.participant_id.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.participant_id.parse(range)
  local display = siac_cts_output_cta_v2_10.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Open High Low Last Indicator: Identifies the Participant Open/High/Low/Last
-- applicable to the transaction

siac_cts_output_cta_v2_10.participant_open_high_low_last_indicator = {}

-- Size: Participant Open High Low Last Indicator
siac_cts_output_cta_v2_10.participant_open_high_low_last_indicator.size = 1

-- Parse: Participant Open High Low Last Indicator
siac_cts_output_cta_v2_10.participant_open_high_low_last_indicator.parse = TvbRange.string

-- Display: Participant Open High Low Last Indicator
siac_cts_output_cta_v2_10.participant_open_high_low_last_indicator.labels = {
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

siac_cts_output_cta_v2_10.participant_open_high_low_last_indicator.display = function(value)
  return siac_cts_output_cta_v2_10.participant_open_high_low_last_indicator.labels[value] or "Participant Open High Low Last Indicator: Unknown("..value..")"
end

-- Dissect: Participant Open High Low Last Indicator
siac_cts_output_cta_v2_10.participant_open_high_low_last_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.participant_open_high_low_last_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.participant_open_high_low_last_indicator.parse(range)
  local display = siac_cts_output_cta_v2_10.participant_open_high_low_last_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.participant_open_high_low_last_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Reference Number: Participant Reference Number is a pass-thru of the inbound
-- Participant Reference number assigned to a transaction

siac_cts_output_cta_v2_10.participant_reference_number = {}

-- Size: Participant Reference Number
siac_cts_output_cta_v2_10.participant_reference_number.size = 8

-- Parse: Participant Reference Number
siac_cts_output_cta_v2_10.participant_reference_number.parse = TvbRange.int64

-- Display: Participant Reference Number
siac_cts_output_cta_v2_10.participant_reference_number.display = function(value)
  return "Participant Reference Number: "..value
end

-- Dissect: Participant Reference Number
siac_cts_output_cta_v2_10.participant_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.participant_reference_number.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.participant_reference_number.parse(range)
  local display = siac_cts_output_cta_v2_10.participant_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.participant_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Close Price: The Previous Close Price represents the last qualifying price paid for a
-- security during the trading day

siac_cts_output_cta_v2_10.previous_close_price = {}

-- Size: Previous Close Price
siac_cts_output_cta_v2_10.previous_close_price.size = 8

-- Parse: Previous Close Price
siac_cts_output_cta_v2_10.previous_close_price.parse = TvbRange.uint64

-- Display: Previous Close Price
siac_cts_output_cta_v2_10.previous_close_price.display = function(value)
  return "Previous Close Price: "..value
end

-- Translate: Previous Close Price
siac_cts_output_cta_v2_10.previous_close_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Previous Close Price
siac_cts_output_cta_v2_10.previous_close_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.previous_close_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.previous_close_price.parse(range)
  local value = siac_cts_output_cta_v2_10.previous_close_price.translate(raw)
  local display = siac_cts_output_cta_v2_10.previous_close_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.previous_close_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Close Price Date: Represents the date the security last traded

siac_cts_output_cta_v2_10.previous_close_price_date = {}

-- Size: Previous Close Price Date
siac_cts_output_cta_v2_10.previous_close_price_date.size = 4

-- Parse: Previous Close Price Date
siac_cts_output_cta_v2_10.previous_close_price_date.parse = TvbRange.uint

-- Display: Previous Close Price Date
siac_cts_output_cta_v2_10.previous_close_price_date.display = function(value)
  return "Previous Close Price Date: "..value
end

-- Dissect: Previous Close Price Date
siac_cts_output_cta_v2_10.previous_close_price_date.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.previous_close_price_date.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.previous_close_price_date.parse(range)
  local display = siac_cts_output_cta_v2_10.previous_close_price_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.previous_close_price_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Listing Market Participant Id: Identifies the Primary Listing Market of the security
-- symbol

siac_cts_output_cta_v2_10.primary_listing_market_participant_id = {}

-- Size: Primary Listing Market Participant Id
siac_cts_output_cta_v2_10.primary_listing_market_participant_id.size = 1

-- Parse: Primary Listing Market Participant Id
siac_cts_output_cta_v2_10.primary_listing_market_participant_id.parse = TvbRange.string

-- Display: Primary Listing Market Participant Id
siac_cts_output_cta_v2_10.primary_listing_market_participant_id.labels = {
  ["A"] = "Primary Listing Market Participant Id: Nyse American (A)",
  ["B"] = "Primary Listing Market Participant Id: Nasdaq Bx (B)",
  ["C"] = "Primary Listing Market Participant Id: Nyse National (C)",
  ["D"] = "Primary Listing Market Participant Id: Finra Adf (D)",
  ["I"] = "Primary Listing Market Participant Id: Ise (I)",
  ["J"] = "Primary Listing Market Participant Id: Cboe Edga (J)",
  ["K"] = "Primary Listing Market Participant Id: Cboe Edgx (K)",
  ["M"] = "Primary Listing Market Participant Id: Nyse Chicago (M)",
  ["N"] = "Primary Listing Market Participant Id: Nyse (N)",
  ["P"] = "Primary Listing Market Participant Id: Nyse Arca (P)",
  ["T"] = "Primary Listing Market Participant Id: Nasdaq (T)",
  ["V"] = "Primary Listing Market Participant Id: Iex (V)",
  ["W"] = "Primary Listing Market Participant Id: Cbsx (W)",
  ["X"] = "Primary Listing Market Participant Id: Nasdaq Psx (X)",
  ["Y"] = "Primary Listing Market Participant Id: Cboe Byx (Y)",
  ["Z"] = "Primary Listing Market Participant Id: Cboe Bzx (Z)",
}

siac_cts_output_cta_v2_10.primary_listing_market_participant_id.display = function(value)
  return siac_cts_output_cta_v2_10.primary_listing_market_participant_id.labels[value] or "Primary Listing Market Participant Id: Unknown("..value..")"
end

-- Dissect: Primary Listing Market Participant Id
siac_cts_output_cta_v2_10.primary_listing_market_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.primary_listing_market_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.primary_listing_market_participant_id.parse(range)
  local display = siac_cts_output_cta_v2_10.primary_listing_market_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.primary_listing_market_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prior Day Message Type

siac_cts_output_cta_v2_10.prior_day_message_type = {}

-- Size: Prior Day Message Type
siac_cts_output_cta_v2_10.prior_day_message_type.size = 1

-- Parse: Prior Day Message Type
siac_cts_output_cta_v2_10.prior_day_message_type.parse = TvbRange.string

-- Display: Prior Day Message Type
siac_cts_output_cta_v2_10.prior_day_message_type.labels = {
  ["C"] = "Prior Day Message Type: Prior Day Trade Correction Message (C)",
  ["O"] = "Prior Day Message Type: Fractional Prior Day Trade Correction Message (O)",
  ["T"] = "Prior Day Message Type: Prior Day Trade Message (T)",
  ["R"] = "Prior Day Message Type: Fractional Prior Day Trade Message (R)",
  ["X"] = "Prior Day Message Type: Prior Day Trade Cancel Error Message (X)",
  ["E"] = "Prior Day Message Type: Fractional Prior Day Trade Cancel Error Message (E)",
}

siac_cts_output_cta_v2_10.prior_day_message_type.display = function(value)
  return siac_cts_output_cta_v2_10.prior_day_message_type.labels[value] or "Prior Day Message Type: Unknown("..value..")"
end

-- Dissect: Prior Day Message Type
siac_cts_output_cta_v2_10.prior_day_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.prior_day_message_type.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.prior_day_message_type.parse(range)
  local display = siac_cts_output_cta_v2_10.prior_day_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.prior_day_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved: Field is reserved for future use.

siac_cts_output_cta_v2_10.reserved = {}

-- Size: Reserved
siac_cts_output_cta_v2_10.reserved.size = 1

-- Parse: Reserved
siac_cts_output_cta_v2_10.reserved.parse = TvbRange.bytes

-- Display: Reserved
siac_cts_output_cta_v2_10.reserved.display = function(value)
  return "Reserved: "..value
end

-- Dissect: Reserved
siac_cts_output_cta_v2_10.reserved.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.reserved.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.reserved.parse(range):tohex(false, " ")
  local display = siac_cts_output_cta_v2_10.reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.reserved, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Retransmission Indicator: Indicates an original message or a retransmitted block

siac_cts_output_cta_v2_10.retransmission_indicator = {}

-- Size: Retransmission Indicator
siac_cts_output_cta_v2_10.retransmission_indicator.size = 1

-- Parse: Retransmission Indicator
siac_cts_output_cta_v2_10.retransmission_indicator.parse = TvbRange.string

-- Display: Retransmission Indicator
siac_cts_output_cta_v2_10.retransmission_indicator.labels = {
  ["O"] = "Retransmission Indicator: Original (O)",
  ["V"] = "Retransmission Indicator: Retransmitted (V)",
}

siac_cts_output_cta_v2_10.retransmission_indicator.display = function(value)
  return siac_cts_output_cta_v2_10.retransmission_indicator.labels[value] or "Retransmission Indicator: Unknown("..value..")"
end

-- Dissect: Retransmission Indicator
siac_cts_output_cta_v2_10.retransmission_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.retransmission_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.retransmission_indicator.parse(range)
  local display = siac_cts_output_cta_v2_10.retransmission_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.retransmission_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sale Condition: Denotes the sale condition associated with a trade

siac_cts_output_cta_v2_10.sale_condition = {}

-- Size: Sale Condition
siac_cts_output_cta_v2_10.sale_condition.size = 1

-- Parse: Sale Condition
siac_cts_output_cta_v2_10.sale_condition.parse = TvbRange.string

-- Display: Sale Condition
siac_cts_output_cta_v2_10.sale_condition.display = function(value)
  if value == " " then
    return "Sale Condition: Regular Sale (<whitespace>)"
  end
  if value == "B" then
    return "Sale Condition: Average Price Trade (B)"
  end
  if value == "C" then
    return "Sale Condition: Cash Trade (C)"
  end
  if value == "E" then
    return "Sale Condition: Automatic Execution (E)"
  end
  if value == "F" then
    return "Sale Condition: Intermarket Sweep Order (F)"
  end
  if value == "H" then
    return "Sale Condition: Price Variation Trade (H)"
  end
  if value == "I" then
    return "Sale Condition: Odd Lot Trade (I)"
  end
  if value == "K" then
    return "Sale Condition: Rule 127 Or 155 (K)"
  end
  if value == "L" then
    return "Sale Condition: Sold Last (L)"
  end
  if value == "M" then
    return "Sale Condition: Market Center Official Close (M)"
  end
  if value == "N" then
    return "Sale Condition: Next Day Trade (N)"
  end
  if value == "O" then
    return "Sale Condition: Market Center Opening Trade (O)"
  end
  if value == "P" then
    return "Sale Condition: Prior Reference Price (P)"
  end
  if value == "Q" then
    return "Sale Condition: Market Center Official Open (Q)"
  end
  if value == "R" then
    return "Sale Condition: Seller (R)"
  end
  if value == "T" then
    return "Sale Condition: Extended Hours Trade (T)"
  end
  if value == "U" then
    return "Sale Condition: Extended Hours Sold (U)"
  end
  if value == "V" then
    return "Sale Condition: Contingent Trade (V)"
  end
  if value == "X" then
    return "Sale Condition: Cross Trade (X)"
  end
  if value == "Z" then
    return "Sale Condition: Sold (Z)"
  end
  if value == "4" then
    return "Sale Condition: Derivatively Priced (4)"
  end
  if value == "5" then
    return "Sale Condition: Market Center Reopening Trade (5)"
  end
  if value == "6" then
    return "Sale Condition: Market Center Closing Trade (6)"
  end
  if value == "7" then
    return "Sale Condition: Qualified Contingent Trade (7)"
  end
  if value == "8" then
    return "Sale Condition: Reserved (8)"
  end
  if value == "9" then
    return "Sale Condition: Corrected Consolidated Close Price As Per Listing Market (9)"
  end

  return "Sale Condition: Unknown("..value..")"
end

-- Dissect: Sale Condition
siac_cts_output_cta_v2_10.sale_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.sale_condition.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.sale_condition.parse(range)
  local display = siac_cts_output_cta_v2_10.sale_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.sale_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sale Condition Category: Identifies the Sale Condition Category level associated with a trade

siac_cts_output_cta_v2_10.sale_condition_category = {}

-- Size: Sale Condition Category
siac_cts_output_cta_v2_10.sale_condition_category.size = 1

-- Parse: Sale Condition Category
siac_cts_output_cta_v2_10.sale_condition_category.parse = TvbRange.string

-- Display: Sale Condition Category
siac_cts_output_cta_v2_10.sale_condition_category.display = function(value)
  if value == " " then
    return "Sale Condition Category: Not Applicable (<whitespace>)"
  end
  if value == "1" then
    return "Sale Condition Category: Category 1 (1)"
  end
  if value == "2" then
    return "Sale Condition Category: Category 2 (2)"
  end
  if value == "3" then
    return "Sale Condition Category: Category 3 (3)"
  end
  if value == "4" then
    return "Sale Condition Category: Category 4 (4)"
  end

  return "Sale Condition Category: Unknown("..value..")"
end

-- Dissect: Sale Condition Category
siac_cts_output_cta_v2_10.sale_condition_category.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.sale_condition_category.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.sale_condition_category.parse(range)
  local display = siac_cts_output_cta_v2_10.sale_condition_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.sale_condition_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: contains the number of seconds from Epoch 1/1/1970, 00:00:00 UTC

siac_cts_output_cta_v2_10.seconds = {}

-- Size: Seconds
siac_cts_output_cta_v2_10.seconds.size = 4

-- Parse: Seconds
siac_cts_output_cta_v2_10.seconds.parse = TvbRange.uint

-- Dissect: Seconds
siac_cts_output_cta_v2_10.seconds.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.seconds.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_siac_cts_output_cta_v2_10.fields.seconds
  if siac_cts_output_cta_v2_10.timestamp_format == 3 then field = omi_siac_cts_output_cta_v2_10.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Security Status: Identifies the trading status applicable to the transaction

siac_cts_output_cta_v2_10.security_status = {}

-- Size: Security Status
siac_cts_output_cta_v2_10.security_status.size = 1

-- Parse: Security Status
siac_cts_output_cta_v2_10.security_status.parse = TvbRange.string

-- Display: Security Status
siac_cts_output_cta_v2_10.security_status.display = function(value)
  if value == " " then
    return "Security Status: Not Applicable (<whitespace>)"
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
    return "Security Status: Market On Close Imbalance Buy (9)"
  end
  if value == "A" then
    return "Security Status: Market On Close Imbalance Sell (A)"
  end
  if value == "C" then
    return "Security Status: No Market Imbalance (C)"
  end
  if value == "D" then
    return "Security Status: No Market On Close Imbalance (D)"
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
siac_cts_output_cta_v2_10.security_status.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.security_status.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.security_status.parse(range)
  local display = siac_cts_output_cta_v2_10.security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.security_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Contains the security symbol

siac_cts_output_cta_v2_10.security_symbol = {}

-- Size: Security Symbol
siac_cts_output_cta_v2_10.security_symbol.size = 11

-- Display: Security Symbol
siac_cts_output_cta_v2_10.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
siac_cts_output_cta_v2_10.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cts_output_cta_v2_10.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol Short: Contains the security symbol

siac_cts_output_cta_v2_10.security_symbol_short = {}

-- Size: Security Symbol Short
siac_cts_output_cta_v2_10.security_symbol_short.size = 5

-- Display: Security Symbol Short
siac_cts_output_cta_v2_10.security_symbol_short.display = function(value)
  return "Security Symbol Short: "..value
end

-- Dissect: Security Symbol Short
siac_cts_output_cta_v2_10.security_symbol_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.security_symbol_short.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cts_output_cta_v2_10.security_symbol_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.security_symbol_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Volume: Represents the reported imbalance of sell orders without matching buy orders for the
-- security for a Participant

siac_cts_output_cta_v2_10.sell_volume = {}

-- Size: Sell Volume
siac_cts_output_cta_v2_10.sell_volume.size = 4

-- Parse: Sell Volume
siac_cts_output_cta_v2_10.sell_volume.parse = TvbRange.uint

-- Display: Sell Volume
siac_cts_output_cta_v2_10.sell_volume.display = function(value)
  return "Sell Volume: "..value
end

-- Dissect: Sell Volume
siac_cts_output_cta_v2_10.sell_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.sell_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.sell_volume.parse(range)
  local display = siac_cts_output_cta_v2_10.sell_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.sell_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sellers Sale Days: Specifies the number of days that may elapse before delivery of the security

siac_cts_output_cta_v2_10.sellers_sale_days = {}

-- Size: Sellers Sale Days
siac_cts_output_cta_v2_10.sellers_sale_days.size = 1

-- Parse: Sellers Sale Days
siac_cts_output_cta_v2_10.sellers_sale_days.parse = TvbRange.uint

-- Display: Sellers Sale Days
siac_cts_output_cta_v2_10.sellers_sale_days.display = function(value)
  return "Sellers Sale Days: "..value
end

-- Dissect: Sellers Sale Days
siac_cts_output_cta_v2_10.sellers_sale_days.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.sellers_sale_days.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.sellers_sale_days.parse(range)
  local display = siac_cts_output_cta_v2_10.sellers_sale_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.sellers_sale_days, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Type: Category 1: Settlement Type

siac_cts_output_cta_v2_10.settlement_type = {}

-- Size: Settlement Type
siac_cts_output_cta_v2_10.settlement_type.size = 1

-- Parse: Settlement Type
siac_cts_output_cta_v2_10.settlement_type.parse = TvbRange.string

-- Display: Settlement Type
siac_cts_output_cta_v2_10.settlement_type.display = function(value)
  if value == " " then
    return "Settlement Type: Regular Settlement (<whitespace>)"
  end
  if value == "C" then
    return "Settlement Type: Cash Trade (C)"
  end
  if value == "N" then
    return "Settlement Type: Next Day Trade (N)"
  end
  if value == "R" then
    return "Settlement Type: Seller (R)"
  end

  return "Settlement Type: Unknown("..value..")"
end

-- Dissect: Settlement Type
siac_cts_output_cta_v2_10.settlement_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.settlement_type.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.settlement_type.parse(range)
  local display = siac_cts_output_cta_v2_10.settlement_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.settlement_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Restriction Indicator: Identifies whether or not a Short Sale Restriction is in effect
-- for a security

siac_cts_output_cta_v2_10.short_sale_restriction_indicator = {}

-- Size: Short Sale Restriction Indicator
siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size = 1

-- Parse: Short Sale Restriction Indicator
siac_cts_output_cta_v2_10.short_sale_restriction_indicator.parse = TvbRange.string

-- Display: Short Sale Restriction Indicator
siac_cts_output_cta_v2_10.short_sale_restriction_indicator.display = function(value)
  if value == " " then
    return "Short Sale Restriction Indicator: Not In Effect (<whitespace>)"
  end
  if value == "A" then
    return "Short Sale Restriction Indicator: Activated (A)"
  end
  if value == "C" then
    return "Short Sale Restriction Indicator: Continued (C)"
  end
  if value == "D" then
    return "Short Sale Restriction Indicator: Deactivated (D)"
  end
  if value == "E" then
    return "Short Sale Restriction Indicator: Restriction In Effect (E)"
  end

  return "Short Sale Restriction Indicator: Unknown("..value..")"
end

-- Dissect: Short Sale Restriction Indicator
siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.parse(range)
  local display = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.short_sale_restriction_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sro Trade Detail: Category 4: SRO Trade Detail

siac_cts_output_cta_v2_10.sro_trade_detail = {}

-- Size: Sro Trade Detail
siac_cts_output_cta_v2_10.sro_trade_detail.size = 1

-- Parse: Sro Trade Detail
siac_cts_output_cta_v2_10.sro_trade_detail.parse = TvbRange.string

-- Display: Sro Trade Detail
siac_cts_output_cta_v2_10.sro_trade_detail.display = function(value)
  if value == " " then
    return "Sro Trade Detail: No Sro Required Trade Detail (<whitespace>)"
  end
  if value == "B" then
    return "Sro Trade Detail: Average Price Trade (B)"
  end
  if value == "E" then
    return "Sro Trade Detail: Automatic Execution (E)"
  end
  if value == "H" then
    return "Sro Trade Detail: Price Variation Trade (H)"
  end
  if value == "I" then
    return "Sro Trade Detail: Odd Lot Trade (I)"
  end
  if value == "K" then
    return "Sro Trade Detail: Rule 127 Or 155 (K)"
  end
  if value == "M" then
    return "Sro Trade Detail: Market Center Official Close (M)"
  end
  if value == "P" then
    return "Sro Trade Detail: Prior Reference Price (P)"
  end
  if value == "Q" then
    return "Sro Trade Detail: Market Center Official Open (Q)"
  end
  if value == "V" then
    return "Sro Trade Detail: Contingent Trade (V)"
  end
  if value == "X" then
    return "Sro Trade Detail: Cross Trade (X)"
  end

  return "Sro Trade Detail: Unknown("..value..")"
end

-- Dissect: Sro Trade Detail
siac_cts_output_cta_v2_10.sro_trade_detail.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.sro_trade_detail.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.sro_trade_detail.parse(range)
  local display = siac_cts_output_cta_v2_10.sro_trade_detail.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.sro_trade_detail, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stop Stock Indicator: The transaction that constituted the trade-through was the execution by a
-- trading center of an order for which, at the time of receipt of the order, the trading center had
-- guaranteed an execution at no worse than a specified price

siac_cts_output_cta_v2_10.stop_stock_indicator = {}

-- Size: Stop Stock Indicator
siac_cts_output_cta_v2_10.stop_stock_indicator.size = 1

-- Parse: Stop Stock Indicator
siac_cts_output_cta_v2_10.stop_stock_indicator.parse = TvbRange.string

-- Display: Stop Stock Indicator
siac_cts_output_cta_v2_10.stop_stock_indicator.labels = {
  ["0"] = "Stop Stock Indicator: Not Applicable (0)",
  ["1"] = "Stop Stock Indicator: Stop Stock (1)",
}

siac_cts_output_cta_v2_10.stop_stock_indicator.display = function(value)
  return siac_cts_output_cta_v2_10.stop_stock_indicator.labels[value] or "Stop Stock Indicator: Unknown("..value..")"
end

-- Dissect: Stop Stock Indicator
siac_cts_output_cta_v2_10.stop_stock_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.stop_stock_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.stop_stock_indicator.parse(range)
  local display = siac_cts_output_cta_v2_10.stop_stock_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.stop_stock_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Summary Message Type

siac_cts_output_cta_v2_10.summary_message_type = {}

-- Size: Summary Message Type
siac_cts_output_cta_v2_10.summary_message_type.size = 1

-- Parse: Summary Message Type
siac_cts_output_cta_v2_10.summary_message_type.parse = TvbRange.string

-- Display: Summary Message Type
siac_cts_output_cta_v2_10.summary_message_type.labels = {
  ["A"] = "Summary Message Type: Consolidated Start Of Day Summary Message (A)",
  ["B"] = "Summary Message Type: Participant Start Of Day Summary Message (B)",
  ["C"] = "Summary Message Type: Consolidated End Of Day Summary Message (C)",
  ["T"] = "Summary Message Type: Fractional Consolidated End Of Day Summary Message (T)",
  ["D"] = "Summary Message Type: Participant End Of Day Summary Message (D)",
  ["P"] = "Summary Message Type: Fractional Participant End Of Day Summary Message (P)",
}

siac_cts_output_cta_v2_10.summary_message_type.display = function(value)
  return siac_cts_output_cta_v2_10.summary_message_type.labels[value] or "Summary Message Type: Unknown("..value..")"
end

-- Dissect: Summary Message Type
siac_cts_output_cta_v2_10.summary_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.summary_message_type.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.summary_message_type.parse(range)
  local display = siac_cts_output_cta_v2_10.summary_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.summary_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Summary Participant Id: Identifies the Participant whose summary information is provided

siac_cts_output_cta_v2_10.summary_participant_id = {}

-- Size: Summary Participant Id
siac_cts_output_cta_v2_10.summary_participant_id.size = 1

-- Parse: Summary Participant Id
siac_cts_output_cta_v2_10.summary_participant_id.parse = TvbRange.string

-- Display: Summary Participant Id
siac_cts_output_cta_v2_10.summary_participant_id.display = function(value)
  return "Summary Participant Id: "..value
end

-- Dissect: Summary Participant Id
siac_cts_output_cta_v2_10.summary_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.summary_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.summary_participant_id.parse(range)
  local display = siac_cts_output_cta_v2_10.summary_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.summary_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick: Represents for a Participant the upward, downward or unchanged price movement in a
-- security's trades

siac_cts_output_cta_v2_10.tick = {}

-- Size: Tick
siac_cts_output_cta_v2_10.tick.size = 1

-- Parse: Tick
siac_cts_output_cta_v2_10.tick.parse = TvbRange.string

-- Display: Tick
siac_cts_output_cta_v2_10.tick.display = function(value)
  if value == " " then
    return "Tick: Not Applicable (<whitespace>)"
  end
  if value == "1" then
    return "Tick: Upward (1)"
  end
  if value == "2" then
    return "Tick: Downward (2)"
  end
  if value == "3" then
    return "Tick: Unchanged Upward (3)"
  end
  if value == "4" then
    return "Tick: Unchanged Downward (4)"
  end

  return "Tick: Unknown("..value..")"
end

-- Dissect: Tick
siac_cts_output_cta_v2_10.tick.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.tick.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.tick.parse(range)
  local display = siac_cts_output_cta_v2_10.tick.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.tick, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Trades: Contains the total number of trade transactions executed from a Market Center

siac_cts_output_cta_v2_10.total_trades = {}

-- Size: Total Trades
siac_cts_output_cta_v2_10.total_trades.size = 4

-- Parse: Total Trades
siac_cts_output_cta_v2_10.total_trades.parse = TvbRange.uint

-- Display: Total Trades
siac_cts_output_cta_v2_10.total_trades.display = function(value)
  return "Total Trades: "..value
end

-- Dissect: Total Trades
siac_cts_output_cta_v2_10.total_trades.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.total_trades.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.total_trades.parse(range)
  local display = siac_cts_output_cta_v2_10.total_trades.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.total_trades, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Volume: Contains Total Volume of shares traded in a security either on a Consolidated or an
-- individual Participant basis at the time it is disseminated

siac_cts_output_cta_v2_10.total_volume = {}

-- Size: Total Volume
siac_cts_output_cta_v2_10.total_volume.size = 8

-- Parse: Total Volume
siac_cts_output_cta_v2_10.total_volume.parse = TvbRange.uint64

-- Display: Total Volume
siac_cts_output_cta_v2_10.total_volume.display = function(value)
  return "Total Volume: "..value
end

-- Dissect: Total Volume
siac_cts_output_cta_v2_10.total_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.total_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.total_volume.parse(range)
  local display = siac_cts_output_cta_v2_10.total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Volume Short: Contains Total Volume of shares traded in a security either on a Consolidated
-- or an individual Participant basis at the time it is disseminated

siac_cts_output_cta_v2_10.total_volume_short = {}

-- Size: Total Volume Short
siac_cts_output_cta_v2_10.total_volume_short.size = 4

-- Parse: Total Volume Short
siac_cts_output_cta_v2_10.total_volume_short.parse = TvbRange.uint

-- Display: Total Volume Short
siac_cts_output_cta_v2_10.total_volume_short.display = function(value)
  return "Total Volume Short: "..value
end

-- Dissect: Total Volume Short
siac_cts_output_cta_v2_10.total_volume_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.total_volume_short.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.total_volume_short.parse(range)
  local display = siac_cts_output_cta_v2_10.total_volume_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.total_volume_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Message Type

siac_cts_output_cta_v2_10.trade_message_type = {}

-- Size: Trade Message Type
siac_cts_output_cta_v2_10.trade_message_type.size = 1

-- Parse: Trade Message Type
siac_cts_output_cta_v2_10.trade_message_type.parse = TvbRange.string

-- Display: Trade Message Type
siac_cts_output_cta_v2_10.trade_message_type.labels = {
  ["A"] = "Trade Message Type: Auction Status Message (A)",
  ["C"] = "Trade Message Type: Trade Correction Message (C)",
  ["O"] = "Trade Message Type: Fractional Trade Correction Message (O)",
  ["L"] = "Trade Message Type: Long Trade Message (L)",
  ["R"] = "Trade Message Type: Fractional Long Trade Message (R)",
  ["S"] = "Trade Message Type: Trading Status Message (S)",
  ["T"] = "Trade Message Type: Short Trade Message (T)",
  ["H"] = "Trade Message Type: Fractional Short Trade Message (H)",
  ["X"] = "Trade Message Type: Trade Cancel Error Message (X)",
  ["E"] = "Trade Message Type: Fractional Trade Cancel Error Message (E)",
}

siac_cts_output_cta_v2_10.trade_message_type.display = function(value)
  return siac_cts_output_cta_v2_10.trade_message_type.labels[value] or "Trade Message Type: Unknown("..value..")"
end

-- Dissect: Trade Message Type
siac_cts_output_cta_v2_10.trade_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.trade_message_type.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.trade_message_type.parse(range)
  local display = siac_cts_output_cta_v2_10.trade_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.trade_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: The Trade Price is the monetary value of an individual share of security at the time
-- of the trade

siac_cts_output_cta_v2_10.trade_price = {}

-- Size: Trade Price
siac_cts_output_cta_v2_10.trade_price.size = 8

-- Parse: Trade Price
siac_cts_output_cta_v2_10.trade_price.parse = TvbRange.uint64

-- Display: Trade Price
siac_cts_output_cta_v2_10.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
siac_cts_output_cta_v2_10.trade_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Trade Price
siac_cts_output_cta_v2_10.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.trade_price.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.trade_price.parse(range)
  local value = siac_cts_output_cta_v2_10.trade_price.translate(raw)
  local display = siac_cts_output_cta_v2_10.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price Short: The Trade Price is the monetary value of an individual share of security at
-- the time of the trade

siac_cts_output_cta_v2_10.trade_price_short = {}

-- Size: Trade Price Short
siac_cts_output_cta_v2_10.trade_price_short.size = 2

-- Parse: Trade Price Short
siac_cts_output_cta_v2_10.trade_price_short.parse = TvbRange.uint

-- Display: Trade Price Short
siac_cts_output_cta_v2_10.trade_price_short.display = function(value)
  return "Trade Price Short: "..value
end

-- Translate: Trade Price Short
siac_cts_output_cta_v2_10.trade_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Trade Price Short
siac_cts_output_cta_v2_10.trade_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.trade_price_short.size
  local range = buffer(offset, length)
  local raw = siac_cts_output_cta_v2_10.trade_price_short.parse(range)
  local value = siac_cts_output_cta_v2_10.trade_price_short.translate(raw)
  local display = siac_cts_output_cta_v2_10.trade_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.trade_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Reporting Facility Id: Identifies the Participant with whom a Trade Reporting Facility has
-- been formed

siac_cts_output_cta_v2_10.trade_reporting_facility_id = {}

-- Size: Trade Reporting Facility Id
siac_cts_output_cta_v2_10.trade_reporting_facility_id.size = 1

-- Parse: Trade Reporting Facility Id
siac_cts_output_cta_v2_10.trade_reporting_facility_id.parse = TvbRange.string

-- Display: Trade Reporting Facility Id
siac_cts_output_cta_v2_10.trade_reporting_facility_id.display = function(value)
  if value == " " then
    return "Trade Reporting Facility Id: Not Applicable (<whitespace>)"
  end
  if value == "B" then
    return "Trade Reporting Facility Id: Finra Nasdaq Chicago (B)"
  end
  if value == "N" then
    return "Trade Reporting Facility Id: Finra Nyse (N)"
  end
  if value == "T" then
    return "Trade Reporting Facility Id: Finra Nasdaq Carteret (T)"
  end

  return "Trade Reporting Facility Id: Unknown("..value..")"
end

-- Dissect: Trade Reporting Facility Id
siac_cts_output_cta_v2_10.trade_reporting_facility_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.trade_reporting_facility_id.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.trade_reporting_facility_id.parse(range)
  local display = siac_cts_output_cta_v2_10.trade_reporting_facility_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.trade_reporting_facility_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Through Exempt Indicator: Denotes whether or not a trade is exempt (Rule 611) and when used
-- jointly with certain Sale Conditions, will more fully describe the characteristics of a
-- particular trade

siac_cts_output_cta_v2_10.trade_through_exempt_indicator = {}

-- Size: Trade Through Exempt Indicator
siac_cts_output_cta_v2_10.trade_through_exempt_indicator.size = 1

-- Parse: Trade Through Exempt Indicator
siac_cts_output_cta_v2_10.trade_through_exempt_indicator.parse = TvbRange.string

-- Display: Trade Through Exempt Indicator
siac_cts_output_cta_v2_10.trade_through_exempt_indicator.labels = {
  ["0"] = "Trade Through Exempt Indicator: Not A Trade Through Exemption (0)",
  ["1"] = "Trade Through Exempt Indicator: Trade Through Exemption (1)",
}

siac_cts_output_cta_v2_10.trade_through_exempt_indicator.display = function(value)
  return siac_cts_output_cta_v2_10.trade_through_exempt_indicator.labels[value] or "Trade Through Exempt Indicator: Unknown("..value..")"
end

-- Dissect: Trade Through Exempt Indicator
siac_cts_output_cta_v2_10.trade_through_exempt_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.trade_through_exempt_indicator.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.trade_through_exempt_indicator.parse(range)
  local display = siac_cts_output_cta_v2_10.trade_through_exempt_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.trade_through_exempt_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Through Exempt Reason: Category 2: Reason for Trade-Through Exemption / Other Reason

siac_cts_output_cta_v2_10.trade_through_exempt_reason = {}

-- Size: Trade Through Exempt Reason
siac_cts_output_cta_v2_10.trade_through_exempt_reason.size = 1

-- Parse: Trade Through Exempt Reason
siac_cts_output_cta_v2_10.trade_through_exempt_reason.parse = TvbRange.string

-- Display: Trade Through Exempt Reason
siac_cts_output_cta_v2_10.trade_through_exempt_reason.display = function(value)
  if value == " " then
    return "Trade Through Exempt Reason: No Reason (<whitespace>)"
  end
  if value == "F" then
    return "Trade Through Exempt Reason: Intermarket Sweep Order (F)"
  end
  if value == "O" then
    return "Trade Through Exempt Reason: Market Center Opening Trade (O)"
  end
  if value == "4" then
    return "Trade Through Exempt Reason: Derivatively Priced (4)"
  end
  if value == "5" then
    return "Trade Through Exempt Reason: Market Center Reopening Trade (5)"
  end
  if value == "6" then
    return "Trade Through Exempt Reason: Market Center Closing Trade (6)"
  end
  if value == "7" then
    return "Trade Through Exempt Reason: Qualified Contingent Trade (7)"
  end
  if value == "8" then
    return "Trade Through Exempt Reason: Reserved (8)"
  end
  if value == "9" then
    return "Trade Through Exempt Reason: Corrected Consolidated Close Price As Per Listing Market (9)"
  end

  return "Trade Through Exempt Reason: Unknown("..value..")"
end

-- Dissect: Trade Through Exempt Reason
siac_cts_output_cta_v2_10.trade_through_exempt_reason.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.trade_through_exempt_reason.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.trade_through_exempt_reason.parse(range)
  local display = siac_cts_output_cta_v2_10.trade_through_exempt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.trade_through_exempt_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Total Volume: Contains the total number of shares traded in a single transaction for an
-- individual security

siac_cts_output_cta_v2_10.trade_total_volume = {}

-- Size: Trade Total Volume
siac_cts_output_cta_v2_10.trade_total_volume.size = 8

-- Parse: Trade Total Volume
siac_cts_output_cta_v2_10.trade_total_volume.parse = TvbRange.uint64

-- Display: Trade Total Volume
siac_cts_output_cta_v2_10.trade_total_volume.display = function(value)
  return "Trade Total Volume: "..value
end

-- Dissect: Trade Total Volume
siac_cts_output_cta_v2_10.trade_total_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.trade_total_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.trade_total_volume.parse(range)
  local display = siac_cts_output_cta_v2_10.trade_total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.trade_total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Volume: Contains the total number of shares traded in a single transaction for an
-- individual security

siac_cts_output_cta_v2_10.trade_volume = {}

-- Size: Trade Volume
siac_cts_output_cta_v2_10.trade_volume.size = 4

-- Parse: Trade Volume
siac_cts_output_cta_v2_10.trade_volume.parse = TvbRange.uint

-- Display: Trade Volume
siac_cts_output_cta_v2_10.trade_volume.display = function(value)
  return "Trade Volume: "..value
end

-- Dissect: Trade Volume
siac_cts_output_cta_v2_10.trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.trade_volume.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.trade_volume.parse(range)
  local display = siac_cts_output_cta_v2_10.trade_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.trade_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Volume Short: Contains the total number of shares traded in a single transaction for an
-- individual security

siac_cts_output_cta_v2_10.trade_volume_short = {}

-- Size: Trade Volume Short
siac_cts_output_cta_v2_10.trade_volume_short.size = 2

-- Parse: Trade Volume Short
siac_cts_output_cta_v2_10.trade_volume_short.parse = TvbRange.uint

-- Display: Trade Volume Short
siac_cts_output_cta_v2_10.trade_volume_short.display = function(value)
  return "Trade Volume Short: "..value
end

-- Dissect: Trade Volume Short
siac_cts_output_cta_v2_10.trade_volume_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.trade_volume_short.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.trade_volume_short.parse(range)
  local display = siac_cts_output_cta_v2_10.trade_volume_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.trade_volume_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Id: The Transaction Id will be populated by CQS and is Reserved for Internal Use only

siac_cts_output_cta_v2_10.transaction_id = {}

-- Size: Transaction Id
siac_cts_output_cta_v2_10.transaction_id.size = 4

-- Parse: Transaction Id
siac_cts_output_cta_v2_10.transaction_id.parse = TvbRange.uint

-- Display: Transaction Id
siac_cts_output_cta_v2_10.transaction_id.display = function(value)
  return "Transaction Id: "..value
end

-- Dissect: Transaction Id
siac_cts_output_cta_v2_10.transaction_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.transaction_id.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.transaction_id.parse(range)
  local display = siac_cts_output_cta_v2_10.transaction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.transaction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: CQS binary protocol version

siac_cts_output_cta_v2_10.version = {}

-- Size: Version
siac_cts_output_cta_v2_10.version.size = 1

-- Parse: Version
siac_cts_output_cta_v2_10.version.parse = TvbRange.uint

-- Display: Version
siac_cts_output_cta_v2_10.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
siac_cts_output_cta_v2_10.version.dissect = function(buffer, offset, packet, parent)
  local length = siac_cts_output_cta_v2_10.version.size
  local range = buffer(offset, length)
  local value = siac_cts_output_cta_v2_10.version.parse(range)
  local display = siac_cts_output_cta_v2_10.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Siac Cts Output Cta 2.10
-----------------------------------------------------------------------

-- ***********************************************************************
-- Fractional Participant Data

siac_cts_output_cta_v2_10.fractional_participant_data = {}

-- Size: Fractional Participant Data
siac_cts_output_cta_v2_10.fractional_participant_data.size =
  siac_cts_output_cta_v2_10.previous_close_price_date.size + 
  siac_cts_output_cta_v2_10.last_price.size + 
  siac_cts_output_cta_v2_10.high_price.size + 
  siac_cts_output_cta_v2_10.low_price.size + 
  siac_cts_output_cta_v2_10.open_price.size + 
  siac_cts_output_cta_v2_10.fractional_total_volume.size + 
  siac_cts_output_cta_v2_10.tick.size

-- Display: Fractional Participant Data
siac_cts_output_cta_v2_10.fractional_participant_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Participant Data
siac_cts_output_cta_v2_10.fractional_participant_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Previous Close Price Date: Integer
  index, previous_close_price_date = siac_cts_output_cta_v2_10.previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Last Price: Long
  index, last_price = siac_cts_output_cta_v2_10.last_price.dissect(buffer, index, packet, parent)

  -- High Price: Long
  index, high_price = siac_cts_output_cta_v2_10.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: Long
  index, low_price = siac_cts_output_cta_v2_10.low_price.dissect(buffer, index, packet, parent)

  -- Open Price: Long
  index, open_price = siac_cts_output_cta_v2_10.open_price.dissect(buffer, index, packet, parent)

  -- Fractional Total Volume: Long
  index, fractional_total_volume = siac_cts_output_cta_v2_10.fractional_total_volume.dissect(buffer, index, packet, parent)

  -- Tick: Char
  index, tick = siac_cts_output_cta_v2_10.tick.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Participant Data
siac_cts_output_cta_v2_10.fractional_participant_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_participant_data, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.fractional_participant_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.fractional_participant_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.fractional_participant_data.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Consolidated Data

siac_cts_output_cta_v2_10.fractional_consolidated_data = {}

-- Size: Fractional Consolidated Data
siac_cts_output_cta_v2_10.fractional_consolidated_data.size =
  siac_cts_output_cta_v2_10.previous_close_price_date.size + 
  siac_cts_output_cta_v2_10.last_participant_id.size + 
  siac_cts_output_cta_v2_10.last_price.size + 
  siac_cts_output_cta_v2_10.high_price.size + 
  siac_cts_output_cta_v2_10.low_price.size + 
  siac_cts_output_cta_v2_10.fractional_total_volume.size + 
  siac_cts_output_cta_v2_10.tick.size

-- Display: Fractional Consolidated Data
siac_cts_output_cta_v2_10.fractional_consolidated_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Consolidated Data
siac_cts_output_cta_v2_10.fractional_consolidated_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Previous Close Price Date: Integer
  index, previous_close_price_date = siac_cts_output_cta_v2_10.previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Last Participant Id: Char
  index, last_participant_id = siac_cts_output_cta_v2_10.last_participant_id.dissect(buffer, index, packet, parent)

  -- Last Price: Long
  index, last_price = siac_cts_output_cta_v2_10.last_price.dissect(buffer, index, packet, parent)

  -- High Price: Long
  index, high_price = siac_cts_output_cta_v2_10.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: Long
  index, low_price = siac_cts_output_cta_v2_10.low_price.dissect(buffer, index, packet, parent)

  -- Fractional Total Volume: Long
  index, fractional_total_volume = siac_cts_output_cta_v2_10.fractional_total_volume.dissect(buffer, index, packet, parent)

  -- Tick: Char
  index, tick = siac_cts_output_cta_v2_10.tick.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Consolidated Data
siac_cts_output_cta_v2_10.fractional_consolidated_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_consolidated_data, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.fractional_consolidated_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.fractional_consolidated_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.fractional_consolidated_data.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Timestamp 2

siac_cts_output_cta_v2_10.timestamp_2 = {}

-- Size: Timestamp 2
siac_cts_output_cta_v2_10.timestamp_2.size =
  siac_cts_output_cta_v2_10.seconds.size + 
  siac_cts_output_cta_v2_10.nanoseconds.size

-- Display: Timestamp 2
siac_cts_output_cta_v2_10.timestamp_2.display = function(packet, parent, value)
  -- Check null value
  if value == nil or value == UInt64(0) then
    return "Not Applicable"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cts_output_cta_v2_10.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Timestamp 2
siac_cts_output_cta_v2_10.timestamp_2.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = siac_cts_output_cta_v2_10.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = siac_cts_output_cta_v2_10.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local timestamp_2 = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, timestamp_2
end

-- Dissect: Timestamp 2
siac_cts_output_cta_v2_10.timestamp_2.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cts_output_cta_v2_10.timestamp_2.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cts_output_cta_v2_10.fields.timestamp_2_utc
    if siac_cts_output_cta_v2_10.timestamp_format == 2 then field = omi_siac_cts_output_cta_v2_10.fields.timestamp_2 end
    if seconds == 0 and nanoseconds == 0 then
      -- Null: keeps the field's type, reads as its name
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(0, 0))
      parent:set_text("Timestamp 2: Not Applicable")
    else
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    end
    local index = siac_cts_output_cta_v2_10.timestamp_2.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.timestamp_2.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sale Conditions

siac_cts_output_cta_v2_10.sale_conditions = {}

-- Size: Sale Conditions
siac_cts_output_cta_v2_10.sale_conditions.size =
  siac_cts_output_cta_v2_10.settlement_type.size + 
  siac_cts_output_cta_v2_10.trade_through_exempt_reason.size + 
  siac_cts_output_cta_v2_10.extended_hours_or_sequence_type.size + 
  siac_cts_output_cta_v2_10.sro_trade_detail.size

-- Display: Sale Conditions
siac_cts_output_cta_v2_10.sale_conditions.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sale Conditions
siac_cts_output_cta_v2_10.sale_conditions.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Settlement Type: Char
  index, settlement_type = siac_cts_output_cta_v2_10.settlement_type.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Reason: Char
  index, trade_through_exempt_reason = siac_cts_output_cta_v2_10.trade_through_exempt_reason.dissect(buffer, index, packet, parent)

  -- Extended Hours Or Sequence Type: Char
  index, extended_hours_or_sequence_type = siac_cts_output_cta_v2_10.extended_hours_or_sequence_type.dissect(buffer, index, packet, parent)

  -- Sro Trade Detail: Char
  index, sro_trade_detail = siac_cts_output_cta_v2_10.sro_trade_detail.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sale Conditions
siac_cts_output_cta_v2_10.sale_conditions.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.sale_conditions, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.sale_conditions.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.sale_conditions.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.sale_conditions.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Timestamp 1

siac_cts_output_cta_v2_10.timestamp_1 = {}

-- Size: Timestamp 1
siac_cts_output_cta_v2_10.timestamp_1.size =
  siac_cts_output_cta_v2_10.seconds.size + 
  siac_cts_output_cta_v2_10.nanoseconds.size

-- Display: Timestamp 1
siac_cts_output_cta_v2_10.timestamp_1.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cts_output_cta_v2_10.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Timestamp 1
siac_cts_output_cta_v2_10.timestamp_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = siac_cts_output_cta_v2_10.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = siac_cts_output_cta_v2_10.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local timestamp_1 = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, timestamp_1
end

-- Dissect: Timestamp 1
siac_cts_output_cta_v2_10.timestamp_1.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cts_output_cta_v2_10.timestamp_1.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cts_output_cta_v2_10.fields.timestamp_1_utc
    if siac_cts_output_cta_v2_10.timestamp_format == 2 then field = omi_siac_cts_output_cta_v2_10.fields.timestamp_1 end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = siac_cts_output_cta_v2_10.timestamp_1.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.timestamp_1.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Trade Cancel Error Message: The Trade Cancel/Error message is used cancel or error Cta
-- eligible securities, Local Issues or Bond information.

siac_cts_output_cta_v2_10.fractional_trade_cancel_error_message = {}

-- Size: Fractional Trade Cancel Error Message
siac_cts_output_cta_v2_10.fractional_trade_cancel_error_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol.size + 
  siac_cts_output_cta_v2_10.instrument_type.size + 
  siac_cts_output_cta_v2_10.sale_conditions.size + 
  siac_cts_output_cta_v2_10.trade_price.size + 
  siac_cts_output_cta_v2_10.fractional_trade_volume.size + 
  siac_cts_output_cta_v2_10.sellers_sale_days.size + 
  siac_cts_output_cta_v2_10.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_10.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_10.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_10.original_participant_reference_number.size + 
  siac_cts_output_cta_v2_10.timestamp_2.size + 
  siac_cts_output_cta_v2_10.cancel_error_action.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_10.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_10.financial_status_indicator.size + 
  siac_cts_output_cta_v2_10.fractional_consolidated_data.size + 
  siac_cts_output_cta_v2_10.fractional_participant_data.size

-- Display: Fractional Trade Cancel Error Message
siac_cts_output_cta_v2_10.fractional_trade_cancel_error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Trade Cancel Error Message
siac_cts_output_cta_v2_10.fractional_trade_cancel_error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_10.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_10.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Conditions: Struct of 4 fields
  index, sale_conditions = siac_cts_output_cta_v2_10.sale_conditions.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_10.trade_price.dissect(buffer, index, packet, parent)

  -- Fractional Trade Volume: Long
  index, fractional_trade_volume = siac_cts_output_cta_v2_10.fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_10.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_10.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_10.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_10.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Original Participant Reference Number: Signed Long
  index, original_participant_reference_number = siac_cts_output_cta_v2_10.original_participant_reference_number.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cts_output_cta_v2_10.timestamp_2.dissect(buffer, index, packet, parent)

  -- Cancel Error Action: Char
  index, cancel_error_action = siac_cts_output_cta_v2_10.cancel_error_action.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_10.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_10.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Fractional Consolidated Data: Struct of 7 fields
  index, fractional_consolidated_data = siac_cts_output_cta_v2_10.fractional_consolidated_data.dissect(buffer, index, packet, parent)

  -- Fractional Participant Data: Struct of 7 fields
  index, fractional_participant_data = siac_cts_output_cta_v2_10.fractional_participant_data.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Trade Cancel Error Message
siac_cts_output_cta_v2_10.fractional_trade_cancel_error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_trade_cancel_error_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.fractional_trade_cancel_error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.fractional_trade_cancel_error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.fractional_trade_cancel_error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Participant Data

siac_cts_output_cta_v2_10.participant_data = {}

-- Size: Participant Data
siac_cts_output_cta_v2_10.participant_data.size =
  siac_cts_output_cta_v2_10.previous_close_price_date.size + 
  siac_cts_output_cta_v2_10.last_price.size + 
  siac_cts_output_cta_v2_10.high_price.size + 
  siac_cts_output_cta_v2_10.low_price.size + 
  siac_cts_output_cta_v2_10.open_price.size + 
  siac_cts_output_cta_v2_10.total_volume_short.size + 
  siac_cts_output_cta_v2_10.tick.size

-- Display: Participant Data
siac_cts_output_cta_v2_10.participant_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Participant Data
siac_cts_output_cta_v2_10.participant_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Previous Close Price Date: Integer
  index, previous_close_price_date = siac_cts_output_cta_v2_10.previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Last Price: Long
  index, last_price = siac_cts_output_cta_v2_10.last_price.dissect(buffer, index, packet, parent)

  -- High Price: Long
  index, high_price = siac_cts_output_cta_v2_10.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: Long
  index, low_price = siac_cts_output_cta_v2_10.low_price.dissect(buffer, index, packet, parent)

  -- Open Price: Long
  index, open_price = siac_cts_output_cta_v2_10.open_price.dissect(buffer, index, packet, parent)

  -- Total Volume Short: Integer
  index, total_volume_short = siac_cts_output_cta_v2_10.total_volume_short.dissect(buffer, index, packet, parent)

  -- Tick: Char
  index, tick = siac_cts_output_cta_v2_10.tick.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Participant Data
siac_cts_output_cta_v2_10.participant_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.participant_data, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.participant_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.participant_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.participant_data.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Consolidated Data

siac_cts_output_cta_v2_10.consolidated_data = {}

-- Size: Consolidated Data
siac_cts_output_cta_v2_10.consolidated_data.size =
  siac_cts_output_cta_v2_10.previous_close_price_date.size + 
  siac_cts_output_cta_v2_10.last_participant_id.size + 
  siac_cts_output_cta_v2_10.last_price.size + 
  siac_cts_output_cta_v2_10.high_price.size + 
  siac_cts_output_cta_v2_10.low_price.size + 
  siac_cts_output_cta_v2_10.total_volume_short.size + 
  siac_cts_output_cta_v2_10.tick.size

-- Display: Consolidated Data
siac_cts_output_cta_v2_10.consolidated_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Data
siac_cts_output_cta_v2_10.consolidated_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Previous Close Price Date: Integer
  index, previous_close_price_date = siac_cts_output_cta_v2_10.previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Last Participant Id: Char
  index, last_participant_id = siac_cts_output_cta_v2_10.last_participant_id.dissect(buffer, index, packet, parent)

  -- Last Price: Long
  index, last_price = siac_cts_output_cta_v2_10.last_price.dissect(buffer, index, packet, parent)

  -- High Price: Long
  index, high_price = siac_cts_output_cta_v2_10.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: Long
  index, low_price = siac_cts_output_cta_v2_10.low_price.dissect(buffer, index, packet, parent)

  -- Total Volume Short: Integer
  index, total_volume_short = siac_cts_output_cta_v2_10.total_volume_short.dissect(buffer, index, packet, parent)

  -- Tick: Char
  index, tick = siac_cts_output_cta_v2_10.tick.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated Data
siac_cts_output_cta_v2_10.consolidated_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.consolidated_data, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.consolidated_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.consolidated_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.consolidated_data.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Cancel Error Message: The Trade Cancel/Error message is used cancel or error Cta eligible
-- securities, Local Issues or Bond information.

siac_cts_output_cta_v2_10.trade_cancel_error_message = {}

-- Size: Trade Cancel Error Message
siac_cts_output_cta_v2_10.trade_cancel_error_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol.size + 
  siac_cts_output_cta_v2_10.instrument_type.size + 
  siac_cts_output_cta_v2_10.sale_conditions.size + 
  siac_cts_output_cta_v2_10.trade_price.size + 
  siac_cts_output_cta_v2_10.trade_volume.size + 
  siac_cts_output_cta_v2_10.sellers_sale_days.size + 
  siac_cts_output_cta_v2_10.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_10.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_10.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_10.original_participant_reference_number.size + 
  siac_cts_output_cta_v2_10.timestamp_2.size + 
  siac_cts_output_cta_v2_10.cancel_error_action.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_10.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_10.financial_status_indicator.size + 
  siac_cts_output_cta_v2_10.consolidated_data.size + 
  siac_cts_output_cta_v2_10.participant_data.size

-- Display: Trade Cancel Error Message
siac_cts_output_cta_v2_10.trade_cancel_error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Error Message
siac_cts_output_cta_v2_10.trade_cancel_error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_10.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_10.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Conditions: Struct of 4 fields
  index, sale_conditions = siac_cts_output_cta_v2_10.sale_conditions.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_10.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: Integer
  index, trade_volume = siac_cts_output_cta_v2_10.trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_10.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_10.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_10.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_10.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Original Participant Reference Number: Signed Long
  index, original_participant_reference_number = siac_cts_output_cta_v2_10.original_participant_reference_number.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cts_output_cta_v2_10.timestamp_2.dissect(buffer, index, packet, parent)

  -- Cancel Error Action: Char
  index, cancel_error_action = siac_cts_output_cta_v2_10.cancel_error_action.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_10.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_10.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Consolidated Data: Struct of 7 fields
  index, consolidated_data = siac_cts_output_cta_v2_10.consolidated_data.dissect(buffer, index, packet, parent)

  -- Participant Data: Struct of 7 fields
  index, participant_data = siac_cts_output_cta_v2_10.participant_data.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Error Message
siac_cts_output_cta_v2_10.trade_cancel_error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.trade_cancel_error_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.trade_cancel_error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.trade_cancel_error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.trade_cancel_error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Short Trade Message: The Short Trade message is used to report trade information for
-- Cta eligible Equity only (not used for Local Issues or Bonds) if the trade meets message format
-- requirements otherwise Long Trade message is used.

siac_cts_output_cta_v2_10.fractional_short_trade_message = {}

-- Size: Fractional Short Trade Message
siac_cts_output_cta_v2_10.fractional_short_trade_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol_short.size + 
  siac_cts_output_cta_v2_10.sale_condition.size + 
  siac_cts_output_cta_v2_10.sale_condition_category.size + 
  siac_cts_output_cta_v2_10.trade_price_short.size + 
  siac_cts_output_cta_v2_10.fractional_trade_volume_short.size + 
  siac_cts_output_cta_v2_10.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_10.consolidated_high_low_last_indicator.size + 
  siac_cts_output_cta_v2_10.participant_open_high_low_last_indicator.size

-- Display: Fractional Short Trade Message
siac_cts_output_cta_v2_10.fractional_short_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Short Trade Message
siac_cts_output_cta_v2_10.fractional_short_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol Short: Char[]
  index, security_symbol_short = siac_cts_output_cta_v2_10.security_symbol_short.dissect(buffer, index, packet, parent)

  -- Sale Condition: Char
  index, sale_condition = siac_cts_output_cta_v2_10.sale_condition.dissect(buffer, index, packet, parent)

  -- Sale Condition Category: Char
  index, sale_condition_category = siac_cts_output_cta_v2_10.sale_condition_category.dissect(buffer, index, packet, parent)

  -- Trade Price Short: Short
  index, trade_price_short = siac_cts_output_cta_v2_10.trade_price_short.dissect(buffer, index, packet, parent)

  -- Fractional Trade Volume Short: Integer
  index, fractional_trade_volume_short = siac_cts_output_cta_v2_10.fractional_trade_volume_short.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_10.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Consolidated High Low Last Indicator: Char
  index, consolidated_high_low_last_indicator = siac_cts_output_cta_v2_10.consolidated_high_low_last_indicator.dissect(buffer, index, packet, parent)

  -- Participant Open High Low Last Indicator: Char
  index, participant_open_high_low_last_indicator = siac_cts_output_cta_v2_10.participant_open_high_low_last_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Short Trade Message
siac_cts_output_cta_v2_10.fractional_short_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_short_trade_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.fractional_short_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.fractional_short_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.fractional_short_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Short Trade Message: The Short Trade message is used to report trade information for Cta eligible
-- Equity only (not used for Local Issues or Bonds) if the trade meets message format requirements
-- otherwise Long Trade message is used.

siac_cts_output_cta_v2_10.short_trade_message = {}

-- Size: Short Trade Message
siac_cts_output_cta_v2_10.short_trade_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol_short.size + 
  siac_cts_output_cta_v2_10.sale_condition.size + 
  siac_cts_output_cta_v2_10.sale_condition_category.size + 
  siac_cts_output_cta_v2_10.trade_price_short.size + 
  siac_cts_output_cta_v2_10.trade_volume_short.size + 
  siac_cts_output_cta_v2_10.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_10.consolidated_high_low_last_indicator.size + 
  siac_cts_output_cta_v2_10.participant_open_high_low_last_indicator.size

-- Display: Short Trade Message
siac_cts_output_cta_v2_10.short_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Short Trade Message
siac_cts_output_cta_v2_10.short_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol Short: Char[]
  index, security_symbol_short = siac_cts_output_cta_v2_10.security_symbol_short.dissect(buffer, index, packet, parent)

  -- Sale Condition: Char
  index, sale_condition = siac_cts_output_cta_v2_10.sale_condition.dissect(buffer, index, packet, parent)

  -- Sale Condition Category: Char
  index, sale_condition_category = siac_cts_output_cta_v2_10.sale_condition_category.dissect(buffer, index, packet, parent)

  -- Trade Price Short: Short
  index, trade_price_short = siac_cts_output_cta_v2_10.trade_price_short.dissect(buffer, index, packet, parent)

  -- Trade Volume Short: Short
  index, trade_volume_short = siac_cts_output_cta_v2_10.trade_volume_short.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_10.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Consolidated High Low Last Indicator: Char
  index, consolidated_high_low_last_indicator = siac_cts_output_cta_v2_10.consolidated_high_low_last_indicator.dissect(buffer, index, packet, parent)

  -- Participant Open High Low Last Indicator: Char
  index, participant_open_high_low_last_indicator = siac_cts_output_cta_v2_10.participant_open_high_low_last_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Short Trade Message
siac_cts_output_cta_v2_10.short_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.short_trade_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.short_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.short_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.short_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Message: The Trading Status message is transmitted when a Participant in a Cta
-- eligible security, Local Issue or a Bond elects to notify CTS of an Opening Delay, a Trading
-- Halt, a Trading Resume, a Price Indication or a Market Imbalance.

siac_cts_output_cta_v2_10.trading_status_message = {}

-- Size: Trading Status Message
siac_cts_output_cta_v2_10.trading_status_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol.size + 
  siac_cts_output_cta_v2_10.instrument_type.size + 
  siac_cts_output_cta_v2_10.last_price.size + 
  siac_cts_output_cta_v2_10.high_indication_price_upper_limit_price_band.size + 
  siac_cts_output_cta_v2_10.low_indication_price_lower_limit_price_band.size + 
  siac_cts_output_cta_v2_10.buy_volume.size + 
  siac_cts_output_cta_v2_10.sell_volume.size + 
  siac_cts_output_cta_v2_10.security_status.size + 
  siac_cts_output_cta_v2_10.halt_reason.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_10.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_10.financial_status_indicator.size + 
  siac_cts_output_cta_v2_10.limit_up_limit_down_indicator.size

-- Display: Trading Status Message
siac_cts_output_cta_v2_10.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
siac_cts_output_cta_v2_10.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_10.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_10.instrument_type.dissect(buffer, index, packet, parent)

  -- Last Price: Long
  index, last_price = siac_cts_output_cta_v2_10.last_price.dissect(buffer, index, packet, parent)

  -- High Indication Price Upper Limit Price Band: Long
  index, high_indication_price_upper_limit_price_band = siac_cts_output_cta_v2_10.high_indication_price_upper_limit_price_band.dissect(buffer, index, packet, parent)

  -- Low Indication Price Lower Limit Price Band: Long
  index, low_indication_price_lower_limit_price_band = siac_cts_output_cta_v2_10.low_indication_price_lower_limit_price_band.dissect(buffer, index, packet, parent)

  -- Buy Volume: Integer
  index, buy_volume = siac_cts_output_cta_v2_10.buy_volume.dissect(buffer, index, packet, parent)

  -- Sell Volume: Integer
  index, sell_volume = siac_cts_output_cta_v2_10.sell_volume.dissect(buffer, index, packet, parent)

  -- Security Status: Char
  index, security_status = siac_cts_output_cta_v2_10.security_status.dissect(buffer, index, packet, parent)

  -- Halt Reason: Char
  index, halt_reason = siac_cts_output_cta_v2_10.halt_reason.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_10.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_10.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Limit Up Limit Down Indicator: Char
  index, limit_up_limit_down_indicator = siac_cts_output_cta_v2_10.limit_up_limit_down_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Status Message
siac_cts_output_cta_v2_10.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.trading_status_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Long Trade Message: The Long Trade message is used to report trade information for Cta
-- eligible Equity, Local Issue or Bonds.

siac_cts_output_cta_v2_10.fractional_long_trade_message = {}

-- Size: Fractional Long Trade Message
siac_cts_output_cta_v2_10.fractional_long_trade_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol.size + 
  siac_cts_output_cta_v2_10.instrument_type.size + 
  siac_cts_output_cta_v2_10.sale_conditions.size + 
  siac_cts_output_cta_v2_10.trade_price.size + 
  siac_cts_output_cta_v2_10.fractional_trade_volume.size + 
  siac_cts_output_cta_v2_10.sellers_sale_days.size + 
  siac_cts_output_cta_v2_10.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_10.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_10.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_10.timestamp_2.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_10.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_10.financial_status_indicator.size + 
  siac_cts_output_cta_v2_10.held_trade_indicator.size + 
  siac_cts_output_cta_v2_10.consolidated_high_low_last_indicator.size + 
  siac_cts_output_cta_v2_10.participant_open_high_low_last_indicator.size

-- Display: Fractional Long Trade Message
siac_cts_output_cta_v2_10.fractional_long_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Long Trade Message
siac_cts_output_cta_v2_10.fractional_long_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_10.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_10.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Conditions: Struct of 4 fields
  index, sale_conditions = siac_cts_output_cta_v2_10.sale_conditions.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_10.trade_price.dissect(buffer, index, packet, parent)

  -- Fractional Trade Volume: Long
  index, fractional_trade_volume = siac_cts_output_cta_v2_10.fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_10.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_10.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_10.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_10.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cts_output_cta_v2_10.timestamp_2.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_10.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_10.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Held Trade Indicator: Char
  index, held_trade_indicator = siac_cts_output_cta_v2_10.held_trade_indicator.dissect(buffer, index, packet, parent)

  -- Consolidated High Low Last Indicator: Char
  index, consolidated_high_low_last_indicator = siac_cts_output_cta_v2_10.consolidated_high_low_last_indicator.dissect(buffer, index, packet, parent)

  -- Participant Open High Low Last Indicator: Char
  index, participant_open_high_low_last_indicator = siac_cts_output_cta_v2_10.participant_open_high_low_last_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Long Trade Message
siac_cts_output_cta_v2_10.fractional_long_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_long_trade_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.fractional_long_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.fractional_long_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.fractional_long_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Trade Message: The Long Trade message is used to report trade information for Cta eligible
-- Equity, Local Issue or Bonds.

siac_cts_output_cta_v2_10.long_trade_message = {}

-- Size: Long Trade Message
siac_cts_output_cta_v2_10.long_trade_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol.size + 
  siac_cts_output_cta_v2_10.instrument_type.size + 
  siac_cts_output_cta_v2_10.sale_conditions.size + 
  siac_cts_output_cta_v2_10.trade_price.size + 
  siac_cts_output_cta_v2_10.trade_volume.size + 
  siac_cts_output_cta_v2_10.sellers_sale_days.size + 
  siac_cts_output_cta_v2_10.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_10.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_10.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_10.timestamp_2.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_10.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_10.financial_status_indicator.size + 
  siac_cts_output_cta_v2_10.held_trade_indicator.size + 
  siac_cts_output_cta_v2_10.consolidated_high_low_last_indicator.size + 
  siac_cts_output_cta_v2_10.participant_open_high_low_last_indicator.size

-- Display: Long Trade Message
siac_cts_output_cta_v2_10.long_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Trade Message
siac_cts_output_cta_v2_10.long_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_10.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_10.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Conditions: Struct of 4 fields
  index, sale_conditions = siac_cts_output_cta_v2_10.sale_conditions.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_10.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: Integer
  index, trade_volume = siac_cts_output_cta_v2_10.trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_10.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_10.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_10.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_10.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cts_output_cta_v2_10.timestamp_2.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_10.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_10.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Held Trade Indicator: Char
  index, held_trade_indicator = siac_cts_output_cta_v2_10.held_trade_indicator.dissect(buffer, index, packet, parent)

  -- Consolidated High Low Last Indicator: Char
  index, consolidated_high_low_last_indicator = siac_cts_output_cta_v2_10.consolidated_high_low_last_indicator.dissect(buffer, index, packet, parent)

  -- Participant Open High Low Last Indicator: Char
  index, participant_open_high_low_last_indicator = siac_cts_output_cta_v2_10.participant_open_high_low_last_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Trade Message
siac_cts_output_cta_v2_10.long_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.long_trade_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.long_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.long_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.long_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Original Trade

siac_cts_output_cta_v2_10.fractional_original_trade = {}

-- Size: Fractional Original Trade
siac_cts_output_cta_v2_10.fractional_original_trade.size =
  siac_cts_output_cta_v2_10.sale_conditions.size + 
  siac_cts_output_cta_v2_10.trade_price.size + 
  siac_cts_output_cta_v2_10.fractional_trade_volume.size + 
  siac_cts_output_cta_v2_10.sellers_sale_days.size + 
  siac_cts_output_cta_v2_10.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_10.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size

-- Display: Fractional Original Trade
siac_cts_output_cta_v2_10.fractional_original_trade.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Original Trade
siac_cts_output_cta_v2_10.fractional_original_trade.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sale Conditions: Struct of 4 fields
  index, sale_conditions = siac_cts_output_cta_v2_10.sale_conditions.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_10.trade_price.dissect(buffer, index, packet, parent)

  -- Fractional Trade Volume: Long
  index, fractional_trade_volume = siac_cts_output_cta_v2_10.fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_10.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_10.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_10.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Original Trade
siac_cts_output_cta_v2_10.fractional_original_trade.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_original_trade, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.fractional_original_trade.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.fractional_original_trade.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.fractional_original_trade.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Corrected Trade

siac_cts_output_cta_v2_10.fractional_corrected_trade = {}

-- Size: Fractional Corrected Trade
siac_cts_output_cta_v2_10.fractional_corrected_trade.size =
  siac_cts_output_cta_v2_10.sale_conditions.size + 
  siac_cts_output_cta_v2_10.trade_price.size + 
  siac_cts_output_cta_v2_10.fractional_trade_volume.size + 
  siac_cts_output_cta_v2_10.sellers_sale_days.size + 
  siac_cts_output_cta_v2_10.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_10.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size

-- Display: Fractional Corrected Trade
siac_cts_output_cta_v2_10.fractional_corrected_trade.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Corrected Trade
siac_cts_output_cta_v2_10.fractional_corrected_trade.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sale Conditions: Struct of 4 fields
  index, sale_conditions = siac_cts_output_cta_v2_10.sale_conditions.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_10.trade_price.dissect(buffer, index, packet, parent)

  -- Fractional Trade Volume: Long
  index, fractional_trade_volume = siac_cts_output_cta_v2_10.fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_10.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_10.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_10.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Corrected Trade
siac_cts_output_cta_v2_10.fractional_corrected_trade.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_corrected_trade, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.fractional_corrected_trade.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.fractional_corrected_trade.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.fractional_corrected_trade.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Trade Correction Message: The Trade Correction message is used to correct Cta eligible
-- Equity, Local Issue or Bond information.

siac_cts_output_cta_v2_10.fractional_trade_correction_message = {}

-- Size: Fractional Trade Correction Message
siac_cts_output_cta_v2_10.fractional_trade_correction_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol.size + 
  siac_cts_output_cta_v2_10.instrument_type.size + 
  siac_cts_output_cta_v2_10.fractional_corrected_trade.size + 
  siac_cts_output_cta_v2_10.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_10.timestamp_2.size + 
  siac_cts_output_cta_v2_10.original_participant_reference_number.size + 
  siac_cts_output_cta_v2_10.fractional_original_trade.size + 
  siac_cts_output_cta_v2_10.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_10.financial_status_indicator.size + 
  siac_cts_output_cta_v2_10.fractional_consolidated_data.size + 
  siac_cts_output_cta_v2_10.fractional_participant_data.size

-- Display: Fractional Trade Correction Message
siac_cts_output_cta_v2_10.fractional_trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Trade Correction Message
siac_cts_output_cta_v2_10.fractional_trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_10.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_10.instrument_type.dissect(buffer, index, packet, parent)

  -- Fractional Corrected Trade: Struct of 7 fields
  index, fractional_corrected_trade = siac_cts_output_cta_v2_10.fractional_corrected_trade.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_10.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cts_output_cta_v2_10.timestamp_2.dissect(buffer, index, packet, parent)

  -- Original Participant Reference Number: Signed Long
  index, original_participant_reference_number = siac_cts_output_cta_v2_10.original_participant_reference_number.dissect(buffer, index, packet, parent)

  -- Fractional Original Trade: Struct of 7 fields
  index, fractional_original_trade = siac_cts_output_cta_v2_10.fractional_original_trade.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_10.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_10.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Fractional Consolidated Data: Struct of 7 fields
  index, fractional_consolidated_data = siac_cts_output_cta_v2_10.fractional_consolidated_data.dissect(buffer, index, packet, parent)

  -- Fractional Participant Data: Struct of 7 fields
  index, fractional_participant_data = siac_cts_output_cta_v2_10.fractional_participant_data.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Trade Correction Message
siac_cts_output_cta_v2_10.fractional_trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_trade_correction_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.fractional_trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.fractional_trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.fractional_trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Original Trade

siac_cts_output_cta_v2_10.original_trade = {}

-- Size: Original Trade
siac_cts_output_cta_v2_10.original_trade.size =
  siac_cts_output_cta_v2_10.sale_conditions.size + 
  siac_cts_output_cta_v2_10.trade_price.size + 
  siac_cts_output_cta_v2_10.trade_volume.size + 
  siac_cts_output_cta_v2_10.sellers_sale_days.size + 
  siac_cts_output_cta_v2_10.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_10.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size

-- Display: Original Trade
siac_cts_output_cta_v2_10.original_trade.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Original Trade
siac_cts_output_cta_v2_10.original_trade.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sale Conditions: Struct of 4 fields
  index, sale_conditions = siac_cts_output_cta_v2_10.sale_conditions.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_10.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: Integer
  index, trade_volume = siac_cts_output_cta_v2_10.trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_10.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_10.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_10.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Original Trade
siac_cts_output_cta_v2_10.original_trade.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.original_trade, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.original_trade.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.original_trade.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.original_trade.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Corrected Trade

siac_cts_output_cta_v2_10.corrected_trade = {}

-- Size: Corrected Trade
siac_cts_output_cta_v2_10.corrected_trade.size =
  siac_cts_output_cta_v2_10.sale_conditions.size + 
  siac_cts_output_cta_v2_10.trade_price.size + 
  siac_cts_output_cta_v2_10.trade_volume.size + 
  siac_cts_output_cta_v2_10.sellers_sale_days.size + 
  siac_cts_output_cta_v2_10.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_10.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size

-- Display: Corrected Trade
siac_cts_output_cta_v2_10.corrected_trade.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Corrected Trade
siac_cts_output_cta_v2_10.corrected_trade.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sale Conditions: Struct of 4 fields
  index, sale_conditions = siac_cts_output_cta_v2_10.sale_conditions.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_10.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: Integer
  index, trade_volume = siac_cts_output_cta_v2_10.trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_10.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_10.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_10.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Corrected Trade
siac_cts_output_cta_v2_10.corrected_trade.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.corrected_trade, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.corrected_trade.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.corrected_trade.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.corrected_trade.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Correction Message: The Trade Correction message is used to correct Cta eligible Equity,
-- Local Issue or Bond information.

siac_cts_output_cta_v2_10.trade_correction_message = {}

-- Size: Trade Correction Message
siac_cts_output_cta_v2_10.trade_correction_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol.size + 
  siac_cts_output_cta_v2_10.instrument_type.size + 
  siac_cts_output_cta_v2_10.corrected_trade.size + 
  siac_cts_output_cta_v2_10.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_10.timestamp_2.size + 
  siac_cts_output_cta_v2_10.original_participant_reference_number.size + 
  siac_cts_output_cta_v2_10.original_trade.size + 
  siac_cts_output_cta_v2_10.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_10.financial_status_indicator.size + 
  siac_cts_output_cta_v2_10.consolidated_data.size + 
  siac_cts_output_cta_v2_10.participant_data.size

-- Display: Trade Correction Message
siac_cts_output_cta_v2_10.trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Correction Message
siac_cts_output_cta_v2_10.trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_10.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_10.instrument_type.dissect(buffer, index, packet, parent)

  -- Corrected Trade: Struct of 7 fields
  index, corrected_trade = siac_cts_output_cta_v2_10.corrected_trade.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_10.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cts_output_cta_v2_10.timestamp_2.dissect(buffer, index, packet, parent)

  -- Original Participant Reference Number: Signed Long
  index, original_participant_reference_number = siac_cts_output_cta_v2_10.original_participant_reference_number.dissect(buffer, index, packet, parent)

  -- Original Trade: Struct of 7 fields
  index, original_trade = siac_cts_output_cta_v2_10.original_trade.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_10.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_10.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Consolidated Data: Struct of 7 fields
  index, consolidated_data = siac_cts_output_cta_v2_10.consolidated_data.dissect(buffer, index, packet, parent)

  -- Participant Data: Struct of 7 fields
  index, participant_data = siac_cts_output_cta_v2_10.participant_data.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Correction Message
siac_cts_output_cta_v2_10.trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.trade_correction_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Status Message: The Auction Status message is used when a Participant in a Cta eligible
-- security, Local Issue or a Bond requires Auction Information

siac_cts_output_cta_v2_10.auction_status_message = {}

-- Size: Auction Status Message
siac_cts_output_cta_v2_10.auction_status_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol.size + 
  siac_cts_output_cta_v2_10.instrument_type.size + 
  siac_cts_output_cta_v2_10.auction_collar_reference_price.size + 
  siac_cts_output_cta_v2_10.auction_collar_upper_threshold_price.size + 
  siac_cts_output_cta_v2_10.auction_collar_lower_threshold_price.size + 
  siac_cts_output_cta_v2_10.number_of_extensions.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_10.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_10.financial_status_indicator.size + 
  siac_cts_output_cta_v2_10.future_use.size

-- Display: Auction Status Message
siac_cts_output_cta_v2_10.auction_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Status Message
siac_cts_output_cta_v2_10.auction_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_10.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_10.instrument_type.dissect(buffer, index, packet, parent)

  -- Auction Collar Reference Price: Long
  index, auction_collar_reference_price = siac_cts_output_cta_v2_10.auction_collar_reference_price.dissect(buffer, index, packet, parent)

  -- Auction Collar Upper Threshold Price: Long
  index, auction_collar_upper_threshold_price = siac_cts_output_cta_v2_10.auction_collar_upper_threshold_price.dissect(buffer, index, packet, parent)

  -- Auction Collar Lower Threshold Price: Long
  index, auction_collar_lower_threshold_price = siac_cts_output_cta_v2_10.auction_collar_lower_threshold_price.dissect(buffer, index, packet, parent)

  -- Number Of Extensions: Byte
  index, number_of_extensions = siac_cts_output_cta_v2_10.number_of_extensions.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_10.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_10.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Future Use: Char[]
  index, future_use = siac_cts_output_cta_v2_10.future_use.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Status Message
siac_cts_output_cta_v2_10.auction_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.auction_status_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.auction_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.auction_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.auction_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message Payload: Branch

siac_cts_output_cta_v2_10.trade_message_payload = {}

-- Dispatch: Trade Message Payload
siac_cts_output_cta_v2_10.trade_message_payload.dispatch = {
  ["A"] = siac_cts_output_cta_v2_10.auction_status_message.dissect,
  ["C"] = siac_cts_output_cta_v2_10.trade_correction_message.dissect,
  ["O"] = siac_cts_output_cta_v2_10.fractional_trade_correction_message.dissect,
  ["L"] = siac_cts_output_cta_v2_10.long_trade_message.dissect,
  ["R"] = siac_cts_output_cta_v2_10.fractional_long_trade_message.dissect,
  ["S"] = siac_cts_output_cta_v2_10.trading_status_message.dissect,
  ["T"] = siac_cts_output_cta_v2_10.short_trade_message.dissect,
  ["H"] = siac_cts_output_cta_v2_10.fractional_short_trade_message.dissect,
  ["X"] = siac_cts_output_cta_v2_10.trade_cancel_error_message.dissect,
  ["E"] = siac_cts_output_cta_v2_10.fractional_trade_cancel_error_message.dissect,
}

-- Dissect: Trade Message Payload
siac_cts_output_cta_v2_10.trade_message_payload.dissect = function(buffer, offset, packet, parent, trade_message_type)
  local dissect = siac_cts_output_cta_v2_10.trade_message_payload.dispatch[trade_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Trade Message: Trade Messages

siac_cts_output_cta_v2_10.trade_message = {}

-- Calculate size of: Trade Message
siac_cts_output_cta_v2_10.trade_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cts_output_cta_v2_10.trade_message_type.size

  -- Calculate runtime size of Trade Message Payload field
  local trade_message_payload_offset = offset + index
  local trade_message_payload_type = buffer(trade_message_payload_offset - 1, 1):string()
  index = index + siac_cts_output_cta_v2_10.trade_message_payload.size(buffer, trade_message_payload_offset, trade_message_payload_type)

  return index
end

-- Display: Trade Message
siac_cts_output_cta_v2_10.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
siac_cts_output_cta_v2_10.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trade Message Type: 1 Byte Ascii String Enum with 10 values
  index, trade_message_type = siac_cts_output_cta_v2_10.trade_message_type.dissect(buffer, index, packet, parent)

  -- Trade Message Payload: Runtime Type with 10 branches
  index = siac_cts_output_cta_v2_10.trade_message_payload.dissect(buffer, index, packet, parent, trade_message_type)

  return index
end

-- Dissect: Trade Message
siac_cts_output_cta_v2_10.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.trade_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Participant End Of Day Summary Message: The Participant End of Day Summary messages
-- are transmitted shortly before the ‘Goodnight’ messages.

siac_cts_output_cta_v2_10.fractional_participant_end_of_day_summary_message = {}

-- Size: Fractional Participant End Of Day Summary Message
siac_cts_output_cta_v2_10.fractional_participant_end_of_day_summary_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol.size + 
  siac_cts_output_cta_v2_10.instrument_type.size + 
  siac_cts_output_cta_v2_10.initiating_participant_id.size + 
  siac_cts_output_cta_v2_10.previous_close_price_date.size + 
  siac_cts_output_cta_v2_10.last_price.size + 
  siac_cts_output_cta_v2_10.high_price.size + 
  siac_cts_output_cta_v2_10.low_price.size + 
  siac_cts_output_cta_v2_10.open_price.size + 
  siac_cts_output_cta_v2_10.fractional_total_volume.size + 
  siac_cts_output_cta_v2_10.tick.size

-- Display: Fractional Participant End Of Day Summary Message
siac_cts_output_cta_v2_10.fractional_participant_end_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Participant End Of Day Summary Message
siac_cts_output_cta_v2_10.fractional_participant_end_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_10.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_10.instrument_type.dissect(buffer, index, packet, parent)

  -- Initiating Participant Id: Char
  index, initiating_participant_id = siac_cts_output_cta_v2_10.initiating_participant_id.dissect(buffer, index, packet, parent)

  -- Previous Close Price Date: Integer
  index, previous_close_price_date = siac_cts_output_cta_v2_10.previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Last Price: Long
  index, last_price = siac_cts_output_cta_v2_10.last_price.dissect(buffer, index, packet, parent)

  -- High Price: Long
  index, high_price = siac_cts_output_cta_v2_10.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: Long
  index, low_price = siac_cts_output_cta_v2_10.low_price.dissect(buffer, index, packet, parent)

  -- Open Price: Long
  index, open_price = siac_cts_output_cta_v2_10.open_price.dissect(buffer, index, packet, parent)

  -- Fractional Total Volume: Long
  index, fractional_total_volume = siac_cts_output_cta_v2_10.fractional_total_volume.dissect(buffer, index, packet, parent)

  -- Tick: Char
  index, tick = siac_cts_output_cta_v2_10.tick.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Participant End Of Day Summary Message
siac_cts_output_cta_v2_10.fractional_participant_end_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_participant_end_of_day_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.fractional_participant_end_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.fractional_participant_end_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.fractional_participant_end_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Participant End Of Day Summary Message: The Participant End of Day Summary messages are
-- transmitted shortly before the ‘Goodnight’ messages.

siac_cts_output_cta_v2_10.participant_end_of_day_summary_message = {}

-- Size: Participant End Of Day Summary Message
siac_cts_output_cta_v2_10.participant_end_of_day_summary_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol.size + 
  siac_cts_output_cta_v2_10.instrument_type.size + 
  siac_cts_output_cta_v2_10.initiating_participant_id.size + 
  siac_cts_output_cta_v2_10.previous_close_price_date.size + 
  siac_cts_output_cta_v2_10.last_price.size + 
  siac_cts_output_cta_v2_10.high_price.size + 
  siac_cts_output_cta_v2_10.low_price.size + 
  siac_cts_output_cta_v2_10.open_price.size + 
  siac_cts_output_cta_v2_10.total_volume.size + 
  siac_cts_output_cta_v2_10.tick.size

-- Display: Participant End Of Day Summary Message
siac_cts_output_cta_v2_10.participant_end_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Participant End Of Day Summary Message
siac_cts_output_cta_v2_10.participant_end_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_10.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_10.instrument_type.dissect(buffer, index, packet, parent)

  -- Initiating Participant Id: Char
  index, initiating_participant_id = siac_cts_output_cta_v2_10.initiating_participant_id.dissect(buffer, index, packet, parent)

  -- Previous Close Price Date: Integer
  index, previous_close_price_date = siac_cts_output_cta_v2_10.previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Last Price: Long
  index, last_price = siac_cts_output_cta_v2_10.last_price.dissect(buffer, index, packet, parent)

  -- High Price: Long
  index, high_price = siac_cts_output_cta_v2_10.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: Long
  index, low_price = siac_cts_output_cta_v2_10.low_price.dissect(buffer, index, packet, parent)

  -- Open Price: Long
  index, open_price = siac_cts_output_cta_v2_10.open_price.dissect(buffer, index, packet, parent)

  -- Total Volume: Long
  index, total_volume = siac_cts_output_cta_v2_10.total_volume.dissect(buffer, index, packet, parent)

  -- Tick: Char
  index, tick = siac_cts_output_cta_v2_10.tick.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Participant End Of Day Summary Message
siac_cts_output_cta_v2_10.participant_end_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.participant_end_of_day_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.participant_end_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.participant_end_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.participant_end_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Consolidated End Of Day Summary Message: The Consolidated End of Day Summary messages
-- are transmitted shortly before the "Goodnight" messages

siac_cts_output_cta_v2_10.fractional_consolidated_end_of_day_summary_message = {}

-- Size: Fractional Consolidated End Of Day Summary Message
siac_cts_output_cta_v2_10.fractional_consolidated_end_of_day_summary_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol.size + 
  siac_cts_output_cta_v2_10.instrument_type.size + 
  siac_cts_output_cta_v2_10.last_participant_id.size + 
  siac_cts_output_cta_v2_10.previous_close_price_date.size + 
  siac_cts_output_cta_v2_10.last_price.size + 
  siac_cts_output_cta_v2_10.high_price.size + 
  siac_cts_output_cta_v2_10.low_price.size + 
  siac_cts_output_cta_v2_10.fractional_total_volume.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_10.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_10.financial_status_indicator.size + 
  siac_cts_output_cta_v2_10.number_of_participants.size

-- Display: Fractional Consolidated End Of Day Summary Message
siac_cts_output_cta_v2_10.fractional_consolidated_end_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Consolidated End Of Day Summary Message
siac_cts_output_cta_v2_10.fractional_consolidated_end_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_10.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_10.instrument_type.dissect(buffer, index, packet, parent)

  -- Last Participant Id: Char
  index, last_participant_id = siac_cts_output_cta_v2_10.last_participant_id.dissect(buffer, index, packet, parent)

  -- Previous Close Price Date: Integer
  index, previous_close_price_date = siac_cts_output_cta_v2_10.previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Last Price: Long
  index, last_price = siac_cts_output_cta_v2_10.last_price.dissect(buffer, index, packet, parent)

  -- High Price: Long
  index, high_price = siac_cts_output_cta_v2_10.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: Long
  index, low_price = siac_cts_output_cta_v2_10.low_price.dissect(buffer, index, packet, parent)

  -- Fractional Total Volume: Long
  index, fractional_total_volume = siac_cts_output_cta_v2_10.fractional_total_volume.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_10.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_10.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Number Of Participants: Byte
  index, number_of_participants = siac_cts_output_cta_v2_10.number_of_participants.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Consolidated End Of Day Summary Message
siac_cts_output_cta_v2_10.fractional_consolidated_end_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_consolidated_end_of_day_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.fractional_consolidated_end_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.fractional_consolidated_end_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.fractional_consolidated_end_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Consolidated End Of Day Summary Message: The Consolidated End of Day Summary messages are
-- transmitted shortly before the "Goodnight" messages

siac_cts_output_cta_v2_10.consolidated_end_of_day_summary_message = {}

-- Size: Consolidated End Of Day Summary Message
siac_cts_output_cta_v2_10.consolidated_end_of_day_summary_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol.size + 
  siac_cts_output_cta_v2_10.instrument_type.size + 
  siac_cts_output_cta_v2_10.last_participant_id.size + 
  siac_cts_output_cta_v2_10.previous_close_price_date.size + 
  siac_cts_output_cta_v2_10.last_price.size + 
  siac_cts_output_cta_v2_10.high_price.size + 
  siac_cts_output_cta_v2_10.low_price.size + 
  siac_cts_output_cta_v2_10.total_volume.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_10.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_10.financial_status_indicator.size + 
  siac_cts_output_cta_v2_10.number_of_participants.size

-- Display: Consolidated End Of Day Summary Message
siac_cts_output_cta_v2_10.consolidated_end_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated End Of Day Summary Message
siac_cts_output_cta_v2_10.consolidated_end_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_10.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_10.instrument_type.dissect(buffer, index, packet, parent)

  -- Last Participant Id: Char
  index, last_participant_id = siac_cts_output_cta_v2_10.last_participant_id.dissect(buffer, index, packet, parent)

  -- Previous Close Price Date: Integer
  index, previous_close_price_date = siac_cts_output_cta_v2_10.previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Last Price: Long
  index, last_price = siac_cts_output_cta_v2_10.last_price.dissect(buffer, index, packet, parent)

  -- High Price: Long
  index, high_price = siac_cts_output_cta_v2_10.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: Long
  index, low_price = siac_cts_output_cta_v2_10.low_price.dissect(buffer, index, packet, parent)

  -- Total Volume: Long
  index, total_volume = siac_cts_output_cta_v2_10.total_volume.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_10.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_10.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Number Of Participants: Byte
  index, number_of_participants = siac_cts_output_cta_v2_10.number_of_participants.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated End Of Day Summary Message
siac_cts_output_cta_v2_10.consolidated_end_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.consolidated_end_of_day_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.consolidated_end_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.consolidated_end_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.consolidated_end_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Participant Start Of Day Summary Message: The Participant Start of Day Summary messages are
-- transmitted shortly after the Multicast Line ‘Start of Day’ message

siac_cts_output_cta_v2_10.participant_start_of_day_summary_message = {}

-- Size: Participant Start Of Day Summary Message
siac_cts_output_cta_v2_10.participant_start_of_day_summary_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol.size + 
  siac_cts_output_cta_v2_10.instrument_type.size + 
  siac_cts_output_cta_v2_10.summary_participant_id.size + 
  siac_cts_output_cta_v2_10.previous_close_price_date.size + 
  siac_cts_output_cta_v2_10.previous_close_price.size

-- Display: Participant Start Of Day Summary Message
siac_cts_output_cta_v2_10.participant_start_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Participant Start Of Day Summary Message
siac_cts_output_cta_v2_10.participant_start_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_10.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_10.instrument_type.dissect(buffer, index, packet, parent)

  -- Summary Participant Id: Char
  index, summary_participant_id = siac_cts_output_cta_v2_10.summary_participant_id.dissect(buffer, index, packet, parent)

  -- Previous Close Price Date: Integer
  index, previous_close_price_date = siac_cts_output_cta_v2_10.previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Previous Close Price: Long
  index, previous_close_price = siac_cts_output_cta_v2_10.previous_close_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Participant Start Of Day Summary Message
siac_cts_output_cta_v2_10.participant_start_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.participant_start_of_day_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.participant_start_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.participant_start_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.participant_start_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Consolidated Start Of Day Summary Message: The Consolidated Start of Day Summary messages are
-- transmitted shortly after the Multicast Line ‘Start of Day’ message

siac_cts_output_cta_v2_10.consolidated_start_of_day_summary_message = {}

-- Size: Consolidated Start Of Day Summary Message
siac_cts_output_cta_v2_10.consolidated_start_of_day_summary_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol.size + 
  siac_cts_output_cta_v2_10.instrument_type.size + 
  siac_cts_output_cta_v2_10.summary_participant_id.size + 
  siac_cts_output_cta_v2_10.previous_close_price_date.size + 
  siac_cts_output_cta_v2_10.previous_close_price.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_10.primary_listing_market_participant_id.size + 
  siac_cts_output_cta_v2_10.financial_status_indicator.size + 
  siac_cts_output_cta_v2_10.number_of_participants.size

-- Display: Consolidated Start Of Day Summary Message
siac_cts_output_cta_v2_10.consolidated_start_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Start Of Day Summary Message
siac_cts_output_cta_v2_10.consolidated_start_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_10.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_10.instrument_type.dissect(buffer, index, packet, parent)

  -- Summary Participant Id: Char
  index, summary_participant_id = siac_cts_output_cta_v2_10.summary_participant_id.dissect(buffer, index, packet, parent)

  -- Previous Close Price Date: Integer
  index, previous_close_price_date = siac_cts_output_cta_v2_10.previous_close_price_date.dissect(buffer, index, packet, parent)

  -- Previous Close Price: Long
  index, previous_close_price = siac_cts_output_cta_v2_10.previous_close_price.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cts_output_cta_v2_10.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cts_output_cta_v2_10.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Number Of Participants: Byte
  index, number_of_participants = siac_cts_output_cta_v2_10.number_of_participants.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated Start Of Day Summary Message
siac_cts_output_cta_v2_10.consolidated_start_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.consolidated_start_of_day_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.consolidated_start_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.consolidated_start_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.consolidated_start_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Summary Message Payload: Branch

siac_cts_output_cta_v2_10.summary_message_payload = {}

-- Dispatch: Summary Message Payload
siac_cts_output_cta_v2_10.summary_message_payload.dispatch = {
  ["A"] = siac_cts_output_cta_v2_10.consolidated_start_of_day_summary_message.dissect,
  ["B"] = siac_cts_output_cta_v2_10.participant_start_of_day_summary_message.dissect,
  ["C"] = siac_cts_output_cta_v2_10.consolidated_end_of_day_summary_message.dissect,
  ["T"] = siac_cts_output_cta_v2_10.fractional_consolidated_end_of_day_summary_message.dissect,
  ["D"] = siac_cts_output_cta_v2_10.participant_end_of_day_summary_message.dissect,
  ["P"] = siac_cts_output_cta_v2_10.fractional_participant_end_of_day_summary_message.dissect,
}

-- Dissect: Summary Message Payload
siac_cts_output_cta_v2_10.summary_message_payload.dissect = function(buffer, offset, packet, parent, summary_message_type)
  local dissect = siac_cts_output_cta_v2_10.summary_message_payload.dispatch[summary_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Summary Message: Summary Messages

siac_cts_output_cta_v2_10.summary_message = {}

-- Calculate size of: Summary Message
siac_cts_output_cta_v2_10.summary_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cts_output_cta_v2_10.summary_message_type.size

  -- Calculate runtime size of Summary Message Payload field
  local summary_message_payload_offset = offset + index
  local summary_message_payload_type = buffer(summary_message_payload_offset - 1, 1):string()
  index = index + siac_cts_output_cta_v2_10.summary_message_payload.size(buffer, summary_message_payload_offset, summary_message_payload_type)

  return index
end

-- Display: Summary Message
siac_cts_output_cta_v2_10.summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Summary Message
siac_cts_output_cta_v2_10.summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Summary Message Type: 1 Byte Ascii String Enum with 6 values
  index, summary_message_type = siac_cts_output_cta_v2_10.summary_message_type.dissect(buffer, index, packet, parent)

  -- Summary Message Payload: Runtime Type with 6 branches
  index = siac_cts_output_cta_v2_10.summary_message_payload.dissect(buffer, index, packet, parent, summary_message_type)

  return index
end

-- Dissect: Summary Message
siac_cts_output_cta_v2_10.summary_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Prior Day Trade Date And Time

siac_cts_output_cta_v2_10.prior_day_trade_date_and_time = {}

-- Size: Prior Day Trade Date And Time
siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.size =
  siac_cts_output_cta_v2_10.seconds.size + 
  siac_cts_output_cta_v2_10.nanoseconds.size

-- Display: Prior Day Trade Date And Time
siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil or value == UInt64(0) then
    return "Not Applicable"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cts_output_cta_v2_10.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Prior Day Trade Date And Time
siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = siac_cts_output_cta_v2_10.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = siac_cts_output_cta_v2_10.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local prior_day_trade_date_and_time = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, prior_day_trade_date_and_time
end

-- Dissect: Prior Day Trade Date And Time
siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cts_output_cta_v2_10.fields.prior_day_trade_date_and_time_utc
    if siac_cts_output_cta_v2_10.timestamp_format == 2 then field = omi_siac_cts_output_cta_v2_10.fields.prior_day_trade_date_and_time end
    if seconds == 0 and nanoseconds == 0 then
      -- Null: keeps the field's type, reads as its name
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(0, 0))
      parent:set_text("Prior Day Trade Date And Time: Not Applicable")
    else
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    end
    local index = siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Prior Day Trade Cancel Error Message: The Fractional Prior Day Trade message is used
-- to report a Cta Equity, Local Issue or Bond transaction which occurred earlier than the current
-- trading day and was not reported.

siac_cts_output_cta_v2_10.fractional_prior_day_trade_cancel_error_message = {}

-- Size: Fractional Prior Day Trade Cancel Error Message
siac_cts_output_cta_v2_10.fractional_prior_day_trade_cancel_error_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol.size + 
  siac_cts_output_cta_v2_10.instrument_type.size + 
  siac_cts_output_cta_v2_10.sale_conditions.size + 
  siac_cts_output_cta_v2_10.trade_price.size + 
  siac_cts_output_cta_v2_10.fractional_trade_volume.size + 
  siac_cts_output_cta_v2_10.sellers_sale_days.size + 
  siac_cts_output_cta_v2_10.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_10.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_10.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.size + 
  siac_cts_output_cta_v2_10.cancel_error_action.size

-- Display: Fractional Prior Day Trade Cancel Error Message
siac_cts_output_cta_v2_10.fractional_prior_day_trade_cancel_error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Prior Day Trade Cancel Error Message
siac_cts_output_cta_v2_10.fractional_prior_day_trade_cancel_error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_10.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_10.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Conditions: Struct of 4 fields
  index, sale_conditions = siac_cts_output_cta_v2_10.sale_conditions.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_10.trade_price.dissect(buffer, index, packet, parent)

  -- Fractional Trade Volume: Long
  index, fractional_trade_volume = siac_cts_output_cta_v2_10.fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_10.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_10.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_10.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_10.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Prior Day Trade Date And Time: Struct of 2 fields
  index, prior_day_trade_date_and_time = siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  -- Cancel Error Action: Char
  index, cancel_error_action = siac_cts_output_cta_v2_10.cancel_error_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Prior Day Trade Cancel Error Message
siac_cts_output_cta_v2_10.fractional_prior_day_trade_cancel_error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_prior_day_trade_cancel_error_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.fractional_prior_day_trade_cancel_error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.fractional_prior_day_trade_cancel_error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.fractional_prior_day_trade_cancel_error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Prior Day Trade Cancel Error Message: The Prior Day Trade message is used to report a Cta Equity,
-- Local Issue or Bond transaction which occurred earlier than the current trading day and was not
-- reported.

siac_cts_output_cta_v2_10.prior_day_trade_cancel_error_message = {}

-- Size: Prior Day Trade Cancel Error Message
siac_cts_output_cta_v2_10.prior_day_trade_cancel_error_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol.size + 
  siac_cts_output_cta_v2_10.instrument_type.size + 
  siac_cts_output_cta_v2_10.sale_conditions.size + 
  siac_cts_output_cta_v2_10.trade_price.size + 
  siac_cts_output_cta_v2_10.trade_volume.size + 
  siac_cts_output_cta_v2_10.sellers_sale_days.size + 
  siac_cts_output_cta_v2_10.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_10.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_10.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.size + 
  siac_cts_output_cta_v2_10.cancel_error_action.size

-- Display: Prior Day Trade Cancel Error Message
siac_cts_output_cta_v2_10.prior_day_trade_cancel_error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Prior Day Trade Cancel Error Message
siac_cts_output_cta_v2_10.prior_day_trade_cancel_error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_10.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_10.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Conditions: Struct of 4 fields
  index, sale_conditions = siac_cts_output_cta_v2_10.sale_conditions.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_10.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: Integer
  index, trade_volume = siac_cts_output_cta_v2_10.trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_10.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_10.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_10.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_10.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Prior Day Trade Date And Time: Struct of 2 fields
  index, prior_day_trade_date_and_time = siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  -- Cancel Error Action: Char
  index, cancel_error_action = siac_cts_output_cta_v2_10.cancel_error_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Prior Day Trade Cancel Error Message
siac_cts_output_cta_v2_10.prior_day_trade_cancel_error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.prior_day_trade_cancel_error_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.prior_day_trade_cancel_error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.prior_day_trade_cancel_error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.prior_day_trade_cancel_error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Prior Day Trade Message: The Prior Day Trade message is used to report a Cta Equity,
-- Local Issue or Bond transaction which occurred earlier than the current trading day and was not
-- reported.

siac_cts_output_cta_v2_10.fractional_prior_day_trade_message = {}

-- Size: Fractional Prior Day Trade Message
siac_cts_output_cta_v2_10.fractional_prior_day_trade_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol.size + 
  siac_cts_output_cta_v2_10.instrument_type.size + 
  siac_cts_output_cta_v2_10.sale_conditions.size + 
  siac_cts_output_cta_v2_10.trade_price.size + 
  siac_cts_output_cta_v2_10.fractional_trade_volume.size + 
  siac_cts_output_cta_v2_10.sellers_sale_days.size + 
  siac_cts_output_cta_v2_10.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_10.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_10.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.size

-- Display: Fractional Prior Day Trade Message
siac_cts_output_cta_v2_10.fractional_prior_day_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Prior Day Trade Message
siac_cts_output_cta_v2_10.fractional_prior_day_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_10.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_10.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Conditions: Struct of 4 fields
  index, sale_conditions = siac_cts_output_cta_v2_10.sale_conditions.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_10.trade_price.dissect(buffer, index, packet, parent)

  -- Fractional Trade Volume: Long
  index, fractional_trade_volume = siac_cts_output_cta_v2_10.fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_10.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_10.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_10.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_10.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Prior Day Trade Date And Time: Struct of 2 fields
  index, prior_day_trade_date_and_time = siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Prior Day Trade Message
siac_cts_output_cta_v2_10.fractional_prior_day_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_prior_day_trade_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.fractional_prior_day_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.fractional_prior_day_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.fractional_prior_day_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Prior Day Trade Message: The Prior Day Trade message is used to report a Cta Equity, Local Issue
-- or Bond transaction which occurred earlier than the current trading day and was not reported.

siac_cts_output_cta_v2_10.prior_day_trade_message = {}

-- Size: Prior Day Trade Message
siac_cts_output_cta_v2_10.prior_day_trade_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol.size + 
  siac_cts_output_cta_v2_10.instrument_type.size + 
  siac_cts_output_cta_v2_10.sale_conditions.size + 
  siac_cts_output_cta_v2_10.trade_price.size + 
  siac_cts_output_cta_v2_10.trade_volume.size + 
  siac_cts_output_cta_v2_10.sellers_sale_days.size + 
  siac_cts_output_cta_v2_10.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_10.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_10.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.size

-- Display: Prior Day Trade Message
siac_cts_output_cta_v2_10.prior_day_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Prior Day Trade Message
siac_cts_output_cta_v2_10.prior_day_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_10.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_10.instrument_type.dissect(buffer, index, packet, parent)

  -- Sale Conditions: Struct of 4 fields
  index, sale_conditions = siac_cts_output_cta_v2_10.sale_conditions.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_10.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: Integer
  index, trade_volume = siac_cts_output_cta_v2_10.trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_10.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_10.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_10.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_10.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Prior Day Trade Date And Time: Struct of 2 fields
  index, prior_day_trade_date_and_time = siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Prior Day Trade Message
siac_cts_output_cta_v2_10.prior_day_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.prior_day_trade_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.prior_day_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.prior_day_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.prior_day_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Prior Day Original Trade

siac_cts_output_cta_v2_10.fractional_prior_day_original_trade = {}

-- Size: Fractional Prior Day Original Trade
siac_cts_output_cta_v2_10.fractional_prior_day_original_trade.size =
  siac_cts_output_cta_v2_10.sale_conditions.size + 
  siac_cts_output_cta_v2_10.trade_price.size + 
  siac_cts_output_cta_v2_10.fractional_trade_volume.size + 
  siac_cts_output_cta_v2_10.sellers_sale_days.size + 
  siac_cts_output_cta_v2_10.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_10.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.size

-- Display: Fractional Prior Day Original Trade
siac_cts_output_cta_v2_10.fractional_prior_day_original_trade.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Prior Day Original Trade
siac_cts_output_cta_v2_10.fractional_prior_day_original_trade.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sale Conditions: Struct of 4 fields
  index, sale_conditions = siac_cts_output_cta_v2_10.sale_conditions.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_10.trade_price.dissect(buffer, index, packet, parent)

  -- Fractional Trade Volume: Long
  index, fractional_trade_volume = siac_cts_output_cta_v2_10.fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_10.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_10.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_10.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Prior Day Trade Date And Time: Struct of 2 fields
  index, prior_day_trade_date_and_time = siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Prior Day Original Trade
siac_cts_output_cta_v2_10.fractional_prior_day_original_trade.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_prior_day_original_trade, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.fractional_prior_day_original_trade.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.fractional_prior_day_original_trade.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.fractional_prior_day_original_trade.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Prior Day Corrected Trade

siac_cts_output_cta_v2_10.fractional_prior_day_corrected_trade = {}

-- Size: Fractional Prior Day Corrected Trade
siac_cts_output_cta_v2_10.fractional_prior_day_corrected_trade.size =
  siac_cts_output_cta_v2_10.sale_conditions.size + 
  siac_cts_output_cta_v2_10.trade_price.size + 
  siac_cts_output_cta_v2_10.fractional_trade_volume.size + 
  siac_cts_output_cta_v2_10.sellers_sale_days.size + 
  siac_cts_output_cta_v2_10.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_10.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.size

-- Display: Fractional Prior Day Corrected Trade
siac_cts_output_cta_v2_10.fractional_prior_day_corrected_trade.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Prior Day Corrected Trade
siac_cts_output_cta_v2_10.fractional_prior_day_corrected_trade.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sale Conditions: Struct of 4 fields
  index, sale_conditions = siac_cts_output_cta_v2_10.sale_conditions.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_10.trade_price.dissect(buffer, index, packet, parent)

  -- Fractional Trade Volume: Long
  index, fractional_trade_volume = siac_cts_output_cta_v2_10.fractional_trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_10.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_10.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_10.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Prior Day Trade Date And Time: Struct of 2 fields
  index, prior_day_trade_date_and_time = siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Prior Day Corrected Trade
siac_cts_output_cta_v2_10.fractional_prior_day_corrected_trade.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_prior_day_corrected_trade, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.fractional_prior_day_corrected_trade.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.fractional_prior_day_corrected_trade.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.fractional_prior_day_corrected_trade.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Prior Day Trade Correction Message: Prior Day messages are used to report CTA eligible
-- Equity, Local Issue or Bond trades, corrections, cancels or errors for transactions that occurred
-- earlier than the current trading day and had not been reported

siac_cts_output_cta_v2_10.fractional_prior_day_trade_correction_message = {}

-- Size: Fractional Prior Day Trade Correction Message
siac_cts_output_cta_v2_10.fractional_prior_day_trade_correction_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol.size + 
  siac_cts_output_cta_v2_10.instrument_type.size + 
  siac_cts_output_cta_v2_10.fractional_prior_day_corrected_trade.size + 
  siac_cts_output_cta_v2_10.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_10.fractional_prior_day_original_trade.size

-- Display: Fractional Prior Day Trade Correction Message
siac_cts_output_cta_v2_10.fractional_prior_day_trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Prior Day Trade Correction Message
siac_cts_output_cta_v2_10.fractional_prior_day_trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_10.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_10.instrument_type.dissect(buffer, index, packet, parent)

  -- Fractional Prior Day Corrected Trade: Struct of 8 fields
  index, fractional_prior_day_corrected_trade = siac_cts_output_cta_v2_10.fractional_prior_day_corrected_trade.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_10.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Fractional Prior Day Original Trade: Struct of 8 fields
  index, fractional_prior_day_original_trade = siac_cts_output_cta_v2_10.fractional_prior_day_original_trade.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Prior Day Trade Correction Message
siac_cts_output_cta_v2_10.fractional_prior_day_trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_prior_day_trade_correction_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.fractional_prior_day_trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.fractional_prior_day_trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.fractional_prior_day_trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Prior Day Original Trade

siac_cts_output_cta_v2_10.prior_day_original_trade = {}

-- Size: Prior Day Original Trade
siac_cts_output_cta_v2_10.prior_day_original_trade.size =
  siac_cts_output_cta_v2_10.sale_conditions.size + 
  siac_cts_output_cta_v2_10.trade_price.size + 
  siac_cts_output_cta_v2_10.trade_volume.size + 
  siac_cts_output_cta_v2_10.sellers_sale_days.size + 
  siac_cts_output_cta_v2_10.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_10.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.size

-- Display: Prior Day Original Trade
siac_cts_output_cta_v2_10.prior_day_original_trade.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Prior Day Original Trade
siac_cts_output_cta_v2_10.prior_day_original_trade.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sale Conditions: Struct of 4 fields
  index, sale_conditions = siac_cts_output_cta_v2_10.sale_conditions.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_10.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: Integer
  index, trade_volume = siac_cts_output_cta_v2_10.trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_10.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_10.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_10.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Prior Day Trade Date And Time: Struct of 2 fields
  index, prior_day_trade_date_and_time = siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Prior Day Original Trade
siac_cts_output_cta_v2_10.prior_day_original_trade.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.prior_day_original_trade, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.prior_day_original_trade.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.prior_day_original_trade.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.prior_day_original_trade.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Prior Day Corrected Trade

siac_cts_output_cta_v2_10.prior_day_corrected_trade = {}

-- Size: Prior Day Corrected Trade
siac_cts_output_cta_v2_10.prior_day_corrected_trade.size =
  siac_cts_output_cta_v2_10.sale_conditions.size + 
  siac_cts_output_cta_v2_10.trade_price.size + 
  siac_cts_output_cta_v2_10.trade_volume.size + 
  siac_cts_output_cta_v2_10.sellers_sale_days.size + 
  siac_cts_output_cta_v2_10.stop_stock_indicator.size + 
  siac_cts_output_cta_v2_10.trade_through_exempt_indicator.size + 
  siac_cts_output_cta_v2_10.short_sale_restriction_indicator.size + 
  siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.size

-- Display: Prior Day Corrected Trade
siac_cts_output_cta_v2_10.prior_day_corrected_trade.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Prior Day Corrected Trade
siac_cts_output_cta_v2_10.prior_day_corrected_trade.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sale Conditions: Struct of 4 fields
  index, sale_conditions = siac_cts_output_cta_v2_10.sale_conditions.dissect(buffer, index, packet, parent)

  -- Trade Price: Long
  index, trade_price = siac_cts_output_cta_v2_10.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: Integer
  index, trade_volume = siac_cts_output_cta_v2_10.trade_volume.dissect(buffer, index, packet, parent)

  -- Sellers Sale Days: Byte
  index, sellers_sale_days = siac_cts_output_cta_v2_10.sellers_sale_days.dissect(buffer, index, packet, parent)

  -- Stop Stock Indicator: Char
  index, stop_stock_indicator = siac_cts_output_cta_v2_10.stop_stock_indicator.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt Indicator: Char
  index, trade_through_exempt_indicator = siac_cts_output_cta_v2_10.trade_through_exempt_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cts_output_cta_v2_10.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Prior Day Trade Date And Time: Struct of 2 fields
  index, prior_day_trade_date_and_time = siac_cts_output_cta_v2_10.prior_day_trade_date_and_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Prior Day Corrected Trade
siac_cts_output_cta_v2_10.prior_day_corrected_trade.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.prior_day_corrected_trade, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.prior_day_corrected_trade.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.prior_day_corrected_trade.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.prior_day_corrected_trade.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Prior Day Trade Correction Message: Prior Day messages are used to report CTA eligible Equity,
-- Local Issue or Bond trades, corrections, cancels or errors for transactions that occurred earlier
-- than the current trading day and had not been reported

siac_cts_output_cta_v2_10.prior_day_trade_correction_message = {}

-- Size: Prior Day Trade Correction Message
siac_cts_output_cta_v2_10.prior_day_trade_correction_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.security_symbol.size + 
  siac_cts_output_cta_v2_10.instrument_type.size + 
  siac_cts_output_cta_v2_10.prior_day_corrected_trade.size + 
  siac_cts_output_cta_v2_10.trade_reporting_facility_id.size + 
  siac_cts_output_cta_v2_10.prior_day_original_trade.size

-- Display: Prior Day Trade Correction Message
siac_cts_output_cta_v2_10.prior_day_trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Prior Day Trade Correction Message
siac_cts_output_cta_v2_10.prior_day_trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cts_output_cta_v2_10.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cts_output_cta_v2_10.instrument_type.dissect(buffer, index, packet, parent)

  -- Prior Day Corrected Trade: Struct of 8 fields
  index, prior_day_corrected_trade = siac_cts_output_cta_v2_10.prior_day_corrected_trade.dissect(buffer, index, packet, parent)

  -- Trade Reporting Facility Id: Char
  index, trade_reporting_facility_id = siac_cts_output_cta_v2_10.trade_reporting_facility_id.dissect(buffer, index, packet, parent)

  -- Prior Day Original Trade: Struct of 8 fields
  index, prior_day_original_trade = siac_cts_output_cta_v2_10.prior_day_original_trade.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Prior Day Trade Correction Message
siac_cts_output_cta_v2_10.prior_day_trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.prior_day_trade_correction_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.prior_day_trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.prior_day_trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.prior_day_trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Prior Day Message Payload: Branch

siac_cts_output_cta_v2_10.prior_day_message_payload = {}

-- Dispatch: Prior Day Message Payload
siac_cts_output_cta_v2_10.prior_day_message_payload.dispatch = {
  ["C"] = siac_cts_output_cta_v2_10.prior_day_trade_correction_message.dissect,
  ["O"] = siac_cts_output_cta_v2_10.fractional_prior_day_trade_correction_message.dissect,
  ["T"] = siac_cts_output_cta_v2_10.prior_day_trade_message.dissect,
  ["R"] = siac_cts_output_cta_v2_10.fractional_prior_day_trade_message.dissect,
  ["X"] = siac_cts_output_cta_v2_10.prior_day_trade_cancel_error_message.dissect,
  ["E"] = siac_cts_output_cta_v2_10.fractional_prior_day_trade_cancel_error_message.dissect,
}

-- Dissect: Prior Day Message Payload
siac_cts_output_cta_v2_10.prior_day_message_payload.dissect = function(buffer, offset, packet, parent, prior_day_message_type)
  local dissect = siac_cts_output_cta_v2_10.prior_day_message_payload.dispatch[prior_day_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Prior Day Message: Prior Day Messages

siac_cts_output_cta_v2_10.prior_day_message = {}

-- Calculate size of: Prior Day Message
siac_cts_output_cta_v2_10.prior_day_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cts_output_cta_v2_10.prior_day_message_type.size

  -- Calculate runtime size of Prior Day Message Payload field
  local prior_day_message_payload_offset = offset + index
  local prior_day_message_payload_type = buffer(prior_day_message_payload_offset - 1, 1):string()
  index = index + siac_cts_output_cta_v2_10.prior_day_message_payload.size(buffer, prior_day_message_payload_offset, prior_day_message_payload_type)

  return index
end

-- Display: Prior Day Message
siac_cts_output_cta_v2_10.prior_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Prior Day Message
siac_cts_output_cta_v2_10.prior_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Prior Day Message Type: 1 Byte Ascii String Enum with 6 values
  index, prior_day_message_type = siac_cts_output_cta_v2_10.prior_day_message_type.dissect(buffer, index, packet, parent)

  -- Prior Day Message Payload: Runtime Type with 6 branches
  index = siac_cts_output_cta_v2_10.prior_day_message_payload.dissect(buffer, index, packet, parent, prior_day_message_type)

  return index
end

-- Dissect: Prior Day Message
siac_cts_output_cta_v2_10.prior_day_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.prior_day_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.prior_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.prior_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.prior_day_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Crossing Session Summary Message: The Crossing Session message is used to report the total volume
-- and dollar value of trades transacted after the close of a Participant’s regular session.

siac_cts_output_cta_v2_10.crossing_session_summary_message = {}

-- Size: Crossing Session Summary Message
siac_cts_output_cta_v2_10.crossing_session_summary_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.crossing_session_i_total_trades_volume.size + 
  siac_cts_output_cta_v2_10.crossing_session_ii_dollar_value.size + 
  siac_cts_output_cta_v2_10.crossing_session_ii_total_trades_volume.size

-- Display: Crossing Session Summary Message
siac_cts_output_cta_v2_10.crossing_session_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Crossing Session Summary Message
siac_cts_output_cta_v2_10.crossing_session_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Crossing Session I Total Trades Volume: Long
  index, crossing_session_i_total_trades_volume = siac_cts_output_cta_v2_10.crossing_session_i_total_trades_volume.dissect(buffer, index, packet, parent)

  -- Crossing Session Ii Dollar Value: Long
  index, crossing_session_ii_dollar_value = siac_cts_output_cta_v2_10.crossing_session_ii_dollar_value.dissect(buffer, index, packet, parent)

  -- Crossing Session Ii Total Trades Volume: Long
  index, crossing_session_ii_total_trades_volume = siac_cts_output_cta_v2_10.crossing_session_ii_total_trades_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Crossing Session Summary Message
siac_cts_output_cta_v2_10.crossing_session_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.crossing_session_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.crossing_session_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.crossing_session_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.crossing_session_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Approximate Trades And Total Dollar Value Message: The Approximate Trades and Total Dollar Value
-- message allows a Participant to report the total trades and total dollar value of trades at their
-- respective market centers.

siac_cts_output_cta_v2_10.approximate_trades_and_total_dollar_value_message = {}

-- Size: Approximate Trades And Total Dollar Value Message
siac_cts_output_cta_v2_10.approximate_trades_and_total_dollar_value_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.total_trades.size + 
  siac_cts_output_cta_v2_10.dollar_value.size

-- Display: Approximate Trades And Total Dollar Value Message
siac_cts_output_cta_v2_10.approximate_trades_and_total_dollar_value_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Approximate Trades And Total Dollar Value Message
siac_cts_output_cta_v2_10.approximate_trades_and_total_dollar_value_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Total Trades: Integer
  index, total_trades = siac_cts_output_cta_v2_10.total_trades.dissect(buffer, index, packet, parent)

  -- Dollar Value: Long
  index, dollar_value = siac_cts_output_cta_v2_10.dollar_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Approximate Trades And Total Dollar Value Message
siac_cts_output_cta_v2_10.approximate_trades_and_total_dollar_value_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.approximate_trades_and_total_dollar_value_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.approximate_trades_and_total_dollar_value_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.approximate_trades_and_total_dollar_value_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.approximate_trades_and_total_dollar_value_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Participants: Active Fractional Participants

siac_cts_output_cta_v2_10.fractional_participants = {}

-- Size: Fractional Participants
siac_cts_output_cta_v2_10.fractional_participants.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.fractional_trade_total_volume.size

-- Display: Fractional Participants
siac_cts_output_cta_v2_10.fractional_participants.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Participants
siac_cts_output_cta_v2_10.fractional_participants.fields = function(buffer, offset, packet, parent, fractional_participants_index)
  local index = offset

  -- Implicit Fractional Participants Index
  if fractional_participants_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_participants_index, fractional_participants_index)
    tree.set_generated(iteration)
  end

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Fractional Trade Total Volume: Long
  index, fractional_trade_total_volume = siac_cts_output_cta_v2_10.fractional_trade_total_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Participants
siac_cts_output_cta_v2_10.fractional_participants.dissect = function(buffer, offset, packet, parent, fractional_participants_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_participants, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.fractional_participants.fields(buffer, offset, packet, parent, fractional_participants_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.fractional_participants.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.fractional_participants.fields(buffer, offset, packet, parent, fractional_participants_index)
  end
end

-- ***********************************************************************
-- Fractional Approximate Adjusted Volume Market Center Message: Approximate Adjusted Volume Market
-- Center message is used to report the volume of adjusted trading activity for each Participant.

siac_cts_output_cta_v2_10.fractional_approximate_adjusted_volume_market_center_message = {}

-- Calculate size of: Fractional Approximate Adjusted Volume Market Center Message
siac_cts_output_cta_v2_10.fractional_approximate_adjusted_volume_market_center_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cts_output_cta_v2_10.participant_id.size

  index = index + siac_cts_output_cta_v2_10.timestamp_1.size

  index = index + siac_cts_output_cta_v2_10.message_id.size

  index = index + siac_cts_output_cta_v2_10.transaction_id.size

  index = index + siac_cts_output_cta_v2_10.participant_reference_number.size

  index = index + siac_cts_output_cta_v2_10.number_of_participants.size

  -- Calculate field size from count
  local fractional_participants_count = buffer(offset + index - 1, 1):uint()
  index = index + fractional_participants_count * 9

  return index
end

-- Display: Fractional Approximate Adjusted Volume Market Center Message
siac_cts_output_cta_v2_10.fractional_approximate_adjusted_volume_market_center_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Approximate Adjusted Volume Market Center Message
siac_cts_output_cta_v2_10.fractional_approximate_adjusted_volume_market_center_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Number Of Participants: Byte
  index, number_of_participants = siac_cts_output_cta_v2_10.number_of_participants.dissect(buffer, index, packet, parent)

  -- Repeating: Fractional Participants
  for fractional_participants_index = 1, number_of_participants do
    index, fractional_participants = siac_cts_output_cta_v2_10.fractional_participants.dissect(buffer, index, packet, parent, fractional_participants_index)
  end

  return index
end

-- Dissect: Fractional Approximate Adjusted Volume Market Center Message
siac_cts_output_cta_v2_10.fractional_approximate_adjusted_volume_market_center_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.fractional_approximate_adjusted_volume_market_center_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.fractional_approximate_adjusted_volume_market_center_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.fractional_approximate_adjusted_volume_market_center_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.fractional_approximate_adjusted_volume_market_center_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Participants: Active Participants

siac_cts_output_cta_v2_10.participants = {}

-- Size: Participants
siac_cts_output_cta_v2_10.participants.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.trade_total_volume.size

-- Display: Participants
siac_cts_output_cta_v2_10.participants.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Participants
siac_cts_output_cta_v2_10.participants.fields = function(buffer, offset, packet, parent, participants_index)
  local index = offset

  -- Implicit Participants Index
  if participants_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.participants_index, participants_index)
    tree.set_generated(iteration)
  end

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Trade Total Volume: Long
  index, trade_total_volume = siac_cts_output_cta_v2_10.trade_total_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Participants
siac_cts_output_cta_v2_10.participants.dissect = function(buffer, offset, packet, parent, participants_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.participants, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.participants.fields(buffer, offset, packet, parent, participants_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.participants.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.participants.fields(buffer, offset, packet, parent, participants_index)
  end
end

-- ***********************************************************************
-- Approximate Adjusted Volume Market Center Message: Approximate Adjusted Volume Market Center
-- message is used to report the volume of adjusted trading activity for each Participant.

siac_cts_output_cta_v2_10.approximate_adjusted_volume_market_center_message = {}

-- Calculate size of: Approximate Adjusted Volume Market Center Message
siac_cts_output_cta_v2_10.approximate_adjusted_volume_market_center_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cts_output_cta_v2_10.participant_id.size

  index = index + siac_cts_output_cta_v2_10.timestamp_1.size

  index = index + siac_cts_output_cta_v2_10.message_id.size

  index = index + siac_cts_output_cta_v2_10.transaction_id.size

  index = index + siac_cts_output_cta_v2_10.participant_reference_number.size

  index = index + siac_cts_output_cta_v2_10.number_of_participants.size

  -- Calculate field size from count
  local participants_count = buffer(offset + index - 1, 1):uint()
  index = index + participants_count * 9

  return index
end

-- Display: Approximate Adjusted Volume Market Center Message
siac_cts_output_cta_v2_10.approximate_adjusted_volume_market_center_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Approximate Adjusted Volume Market Center Message
siac_cts_output_cta_v2_10.approximate_adjusted_volume_market_center_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Number Of Participants: Byte
  index, number_of_participants = siac_cts_output_cta_v2_10.number_of_participants.dissect(buffer, index, packet, parent)

  -- Repeating: Participants
  for participants_index = 1, number_of_participants do
    index, participants = siac_cts_output_cta_v2_10.participants.dissect(buffer, index, packet, parent, participants_index)
  end

  return index
end

-- Dissect: Approximate Adjusted Volume Market Center Message
siac_cts_output_cta_v2_10.approximate_adjusted_volume_market_center_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.approximate_adjusted_volume_market_center_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.approximate_adjusted_volume_market_center_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.approximate_adjusted_volume_market_center_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.approximate_adjusted_volume_market_center_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Wide Circuit Breaker Status Message: The Market-Wide Circuit Breaker Status message is
-- used to report the Market-Wide Circuit Breaker threshold Level that has been breached.

siac_cts_output_cta_v2_10.market_wide_circuit_breaker_status_message = {}

-- Size: Market Wide Circuit Breaker Status Message
siac_cts_output_cta_v2_10.market_wide_circuit_breaker_status_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.market_wide_circuit_breaker_level_indicator.size + 
  siac_cts_output_cta_v2_10.reserved.size

-- Display: Market Wide Circuit Breaker Status Message
siac_cts_output_cta_v2_10.market_wide_circuit_breaker_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Wide Circuit Breaker Status Message
siac_cts_output_cta_v2_10.market_wide_circuit_breaker_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Market Wide Circuit Breaker Level Indicator: Char
  index, market_wide_circuit_breaker_level_indicator = siac_cts_output_cta_v2_10.market_wide_circuit_breaker_level_indicator.dissect(buffer, index, packet, parent)

  -- Reserved: Byte
  if show.padding then
    index, reserved = siac_cts_output_cta_v2_10.reserved.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cts_output_cta_v2_10.reserved.size
  end

  return index
end

-- Dissect: Market Wide Circuit Breaker Status Message
siac_cts_output_cta_v2_10.market_wide_circuit_breaker_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.market_wide_circuit_breaker_status_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.market_wide_circuit_breaker_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.market_wide_circuit_breaker_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.market_wide_circuit_breaker_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Wide Circuit Breaker Decline Level Status Message: The Market-Wide Circuit Breaker Decline
-- Level Status message is used to report the calculated Level 1, Level 2 and Level 3 threshold
-- values for the current trading day necessary to trigger a circuit breaker

siac_cts_output_cta_v2_10.market_wide_circuit_breaker_decline_level_status_message = {}

-- Size: Market Wide Circuit Breaker Decline Level Status Message
siac_cts_output_cta_v2_10.market_wide_circuit_breaker_decline_level_status_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.mwcb_level_1.size + 
  siac_cts_output_cta_v2_10.mwcb_level_2.size + 
  siac_cts_output_cta_v2_10.mwcb_level_3.size + 
  siac_cts_output_cta_v2_10.reserved.size

-- Display: Market Wide Circuit Breaker Decline Level Status Message
siac_cts_output_cta_v2_10.market_wide_circuit_breaker_decline_level_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Wide Circuit Breaker Decline Level Status Message
siac_cts_output_cta_v2_10.market_wide_circuit_breaker_decline_level_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Mwcb Level 1: Signed Long
  index, mwcb_level_1 = siac_cts_output_cta_v2_10.mwcb_level_1.dissect(buffer, index, packet, parent)

  -- Mwcb Level 2: Signed Long
  index, mwcb_level_2 = siac_cts_output_cta_v2_10.mwcb_level_2.dissect(buffer, index, packet, parent)

  -- Mwcb Level 3: Signed Long
  index, mwcb_level_3 = siac_cts_output_cta_v2_10.mwcb_level_3.dissect(buffer, index, packet, parent)

  -- Reserved: Byte
  if show.padding then
    index, reserved = siac_cts_output_cta_v2_10.reserved.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cts_output_cta_v2_10.reserved.size
  end

  return index
end

-- Dissect: Market Wide Circuit Breaker Decline Level Status Message
siac_cts_output_cta_v2_10.market_wide_circuit_breaker_decline_level_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.market_wide_circuit_breaker_decline_level_status_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.market_wide_circuit_breaker_decline_level_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.market_wide_circuit_breaker_decline_level_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.market_wide_circuit_breaker_decline_level_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Status Message Payload: Branch

siac_cts_output_cta_v2_10.market_status_message_payload = {}

-- Dispatch: Market Status Message Payload
siac_cts_output_cta_v2_10.market_status_message_payload.dispatch = {
  ["K"] = siac_cts_output_cta_v2_10.market_wide_circuit_breaker_decline_level_status_message.dissect,
  ["L"] = siac_cts_output_cta_v2_10.market_wide_circuit_breaker_status_message.dissect,
  ["N"] = siac_cts_output_cta_v2_10.approximate_adjusted_volume_market_center_message.dissect,
  ["V"] = siac_cts_output_cta_v2_10.fractional_approximate_adjusted_volume_market_center_message.dissect,
  ["O"] = siac_cts_output_cta_v2_10.approximate_trades_and_total_dollar_value_message.dissect,
  ["P"] = siac_cts_output_cta_v2_10.crossing_session_summary_message.dissect,
}

-- Dissect: Market Status Message Payload
siac_cts_output_cta_v2_10.market_status_message_payload.dissect = function(buffer, offset, packet, parent, market_status_message_type)
  local dissect = siac_cts_output_cta_v2_10.market_status_message_payload.dispatch[market_status_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Market Status Message: Market Status Message Header

siac_cts_output_cta_v2_10.market_status_message = {}

-- Calculate size of: Market Status Message
siac_cts_output_cta_v2_10.market_status_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cts_output_cta_v2_10.market_status_message_type.size

  -- Calculate runtime size of Market Status Message Payload field
  local market_status_message_payload_offset = offset + index
  local market_status_message_payload_type = buffer(market_status_message_payload_offset - 1, 1):string()
  index = index + siac_cts_output_cta_v2_10.market_status_message_payload.size(buffer, market_status_message_payload_offset, market_status_message_payload_type)

  return index
end

-- Display: Market Status Message
siac_cts_output_cta_v2_10.market_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Status Message
siac_cts_output_cta_v2_10.market_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Status Message Type: 1 Byte Ascii String Enum with 6 values
  index, market_status_message_type = siac_cts_output_cta_v2_10.market_status_message_type.dissect(buffer, index, packet, parent)

  -- Market Status Message Payload: Runtime Type with 6 branches
  index = siac_cts_output_cta_v2_10.market_status_message_payload.dissect(buffer, index, packet, parent, market_status_message_type)

  return index
end

-- Dissect: Market Status Message
siac_cts_output_cta_v2_10.market_status_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.market_status_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.market_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.market_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.market_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Bid And Offer Index Message: The Bid and Offer Index message contains the index Bid and Offer
-- index values

siac_cts_output_cta_v2_10.bid_and_offer_index_message = {}

-- Size: Bid And Offer Index Message
siac_cts_output_cta_v2_10.bid_and_offer_index_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.index_symbol.size + 
  siac_cts_output_cta_v2_10.bid_index_value.size + 
  siac_cts_output_cta_v2_10.offer_index_value.size

-- Display: Bid And Offer Index Message
siac_cts_output_cta_v2_10.bid_and_offer_index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bid And Offer Index Message
siac_cts_output_cta_v2_10.bid_and_offer_index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Index Symbol: Char[]
  index, index_symbol = siac_cts_output_cta_v2_10.index_symbol.dissect(buffer, index, packet, parent)

  -- Bid Index Value: Signed Long
  index, bid_index_value = siac_cts_output_cta_v2_10.bid_index_value.dissect(buffer, index, packet, parent)

  -- Offer Index Value: Signed Long
  index, offer_index_value = siac_cts_output_cta_v2_10.offer_index_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bid And Offer Index Message
siac_cts_output_cta_v2_10.bid_and_offer_index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.bid_and_offer_index_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.bid_and_offer_index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.bid_and_offer_index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.bid_and_offer_index_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Index Message: The Index message contains the index and the index value

siac_cts_output_cta_v2_10.index_message = {}

-- Size: Index Message
siac_cts_output_cta_v2_10.index_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size + 
  siac_cts_output_cta_v2_10.index_symbol.size + 
  siac_cts_output_cta_v2_10.index_value.size

-- Display: Index Message
siac_cts_output_cta_v2_10.index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Message
siac_cts_output_cta_v2_10.index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Index Symbol: Char[]
  index, index_symbol = siac_cts_output_cta_v2_10.index_symbol.dissect(buffer, index, packet, parent)

  -- Index Value: Signed Long
  index, index_value = siac_cts_output_cta_v2_10.index_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Index Message
siac_cts_output_cta_v2_10.index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.index_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.index_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Indices Message Payload: Branch

siac_cts_output_cta_v2_10.indices_message_payload = {}

-- Dispatch: Indices Message Payload
siac_cts_output_cta_v2_10.indices_message_payload.dispatch = {
  ["I"] = siac_cts_output_cta_v2_10.index_message.dissect,
  ["Q"] = siac_cts_output_cta_v2_10.bid_and_offer_index_message.dissect,
}

-- Dissect: Indices Message Payload
siac_cts_output_cta_v2_10.indices_message_payload.dissect = function(buffer, offset, packet, parent, indices_message_type)
  local dissect = siac_cts_output_cta_v2_10.indices_message_payload.dispatch[indices_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Indices Message: Index Messages Header

siac_cts_output_cta_v2_10.indices_message = {}

-- Calculate size of: Indices Message
siac_cts_output_cta_v2_10.indices_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cts_output_cta_v2_10.indices_message_type.size

  -- Calculate runtime size of Indices Message Payload field
  local indices_message_payload_offset = offset + index
  local indices_message_payload_type = buffer(indices_message_payload_offset - 1, 1):string()
  index = index + siac_cts_output_cta_v2_10.indices_message_payload.size(buffer, indices_message_payload_offset, indices_message_payload_type)

  return index
end

-- Display: Indices Message
siac_cts_output_cta_v2_10.indices_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Indices Message
siac_cts_output_cta_v2_10.indices_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Indices Message Type: 1 Byte Ascii String Enum with 2 values
  index, indices_message_type = siac_cts_output_cta_v2_10.indices_message_type.dissect(buffer, index, packet, parent)

  -- Indices Message Payload: Runtime Type with 2 branches
  index = siac_cts_output_cta_v2_10.indices_message_payload.dissect(buffer, index, packet, parent, indices_message_type)

  return index
end

-- Dissect: Indices Message
siac_cts_output_cta_v2_10.indices_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.indices_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.indices_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.indices_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.indices_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Day Message: The End of Day message is transmitted over the multicast lines to advise all
-- Data Recipients that there are no further messages of any type transmitted for the day

siac_cts_output_cta_v2_10.end_of_day_message = {}

-- Size: End Of Day Message
siac_cts_output_cta_v2_10.end_of_day_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size

-- Display: End Of Day Message
siac_cts_output_cta_v2_10.end_of_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Day Message
siac_cts_output_cta_v2_10.end_of_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Day Message
siac_cts_output_cta_v2_10.end_of_day_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.end_of_day_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.end_of_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.end_of_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.end_of_day_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Line Integrity Message: The Line Integrity message is transmitted over the multicast lines at
-- intervals of sixty (60) seconds to verify continued integrity of multicast transmission

siac_cts_output_cta_v2_10.line_integrity_message = {}

-- Size: Line Integrity Message
siac_cts_output_cta_v2_10.line_integrity_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size

-- Display: Line Integrity Message
siac_cts_output_cta_v2_10.line_integrity_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Line Integrity Message
siac_cts_output_cta_v2_10.line_integrity_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Line Integrity Message
siac_cts_output_cta_v2_10.line_integrity_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.line_integrity_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.line_integrity_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.line_integrity_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.line_integrity_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Disaster Recovery Data Center Activation Message: The Disaster Recovery Data Center Activation
-- message is transmitted to signify that the Consolidated Quotation System (CQS) has switched
-- processing from the Primary Data Center to the Disaster Recovery Data Center

siac_cts_output_cta_v2_10.disaster_recovery_data_center_activation_message = {}

-- Size: Disaster Recovery Data Center Activation Message
siac_cts_output_cta_v2_10.disaster_recovery_data_center_activation_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size

-- Display: Disaster Recovery Data Center Activation Message
siac_cts_output_cta_v2_10.disaster_recovery_data_center_activation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Disaster Recovery Data Center Activation Message
siac_cts_output_cta_v2_10.disaster_recovery_data_center_activation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Disaster Recovery Data Center Activation Message
siac_cts_output_cta_v2_10.disaster_recovery_data_center_activation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.disaster_recovery_data_center_activation_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.disaster_recovery_data_center_activation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.disaster_recovery_data_center_activation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.disaster_recovery_data_center_activation_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reset Block Sequence Number Message: The Reset Block Sequence Number message is transmitted when
-- the block sequence number on an output multicast line requires resetting.

siac_cts_output_cta_v2_10.reset_block_sequence_number_message = {}

-- Size: Reset Block Sequence Number Message
siac_cts_output_cta_v2_10.reset_block_sequence_number_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size

-- Display: Reset Block Sequence Number Message
siac_cts_output_cta_v2_10.reset_block_sequence_number_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reset Block Sequence Number Message
siac_cts_output_cta_v2_10.reset_block_sequence_number_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reset Block Sequence Number Message
siac_cts_output_cta_v2_10.reset_block_sequence_number_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.reset_block_sequence_number_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.reset_block_sequence_number_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.reset_block_sequence_number_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.reset_block_sequence_number_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Start Of Day Message: The Start of Day message signals the start of normal data dissemination
-- over the multicast lines

siac_cts_output_cta_v2_10.start_of_day_message = {}

-- Size: Start Of Day Message
siac_cts_output_cta_v2_10.start_of_day_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size

-- Display: Start Of Day Message
siac_cts_output_cta_v2_10.start_of_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Day Message
siac_cts_output_cta_v2_10.start_of_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Day Message
siac_cts_output_cta_v2_10.start_of_day_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.start_of_day_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.start_of_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.start_of_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.start_of_day_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Control Message Payload: Branch

siac_cts_output_cta_v2_10.control_message_payload = {}

-- Dispatch: Control Message Payload
siac_cts_output_cta_v2_10.control_message_payload.dispatch = {
  ["A"] = siac_cts_output_cta_v2_10.start_of_day_message.dissect,
  ["L"] = siac_cts_output_cta_v2_10.reset_block_sequence_number_message.dissect,
  ["P"] = siac_cts_output_cta_v2_10.disaster_recovery_data_center_activation_message.dissect,
  ["T"] = siac_cts_output_cta_v2_10.line_integrity_message.dissect,
  ["Z"] = siac_cts_output_cta_v2_10.end_of_day_message.dissect,
}

-- Dissect: Control Message Payload
siac_cts_output_cta_v2_10.control_message_payload.dissect = function(buffer, offset, packet, parent, control_message_type)
  local dissect = siac_cts_output_cta_v2_10.control_message_payload.dispatch[control_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Control Message: Control Message Header

siac_cts_output_cta_v2_10.control_message = {}

-- Calculate size of: Control Message
siac_cts_output_cta_v2_10.control_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cts_output_cta_v2_10.control_message_type.size

  -- Calculate runtime size of Control Message Payload field
  local control_message_payload_offset = offset + index
  local control_message_payload_type = buffer(control_message_payload_offset - 1, 1):string()
  index = index + siac_cts_output_cta_v2_10.control_message_payload.size(buffer, control_message_payload_offset, control_message_payload_type)

  return index
end

-- Display: Control Message
siac_cts_output_cta_v2_10.control_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Control Message
siac_cts_output_cta_v2_10.control_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Control Message Type: 1 Byte Ascii String Enum with 5 values
  index, control_message_type = siac_cts_output_cta_v2_10.control_message_type.dissect(buffer, index, packet, parent)

  -- Control Message Payload: Runtime Type with 5 branches
  index = siac_cts_output_cta_v2_10.control_message_payload.dissect(buffer, index, packet, parent, control_message_type)

  return index
end

-- Dissect: Control Message
siac_cts_output_cta_v2_10.control_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.control_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.control_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.control_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.control_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Start Of Day Summary Message: The End of Start of Day message signals the start of Start
-- of Day Summary message iterations

siac_cts_output_cta_v2_10.end_of_start_of_day_summary_message = {}

-- Size: End Of Start Of Day Summary Message
siac_cts_output_cta_v2_10.end_of_start_of_day_summary_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size

-- Display: End Of Start Of Day Summary Message
siac_cts_output_cta_v2_10.end_of_start_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Start Of Day Summary Message
siac_cts_output_cta_v2_10.end_of_start_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Start Of Day Summary Message
siac_cts_output_cta_v2_10.end_of_start_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.end_of_start_of_day_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.end_of_start_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.end_of_start_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.end_of_start_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Start Of Start Of Day Summary Message: The Start of Start of Day message signals the end of
-- Consolidated End of Day Summary and Participant End of Day Summary message iterations

siac_cts_output_cta_v2_10.start_of_start_of_day_summary_message = {}

-- Size: Start Of Start Of Day Summary Message
siac_cts_output_cta_v2_10.start_of_start_of_day_summary_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size

-- Display: Start Of Start Of Day Summary Message
siac_cts_output_cta_v2_10.start_of_start_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Start Of Day Summary Message
siac_cts_output_cta_v2_10.start_of_start_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Start Of Day Summary Message
siac_cts_output_cta_v2_10.start_of_start_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.start_of_start_of_day_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.start_of_start_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.start_of_start_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.start_of_start_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of End Of Day Summary Message: The End of End of Day message signals the end of Consolidated
-- End of Day Summary and Participant End of Day Summary message iterations

siac_cts_output_cta_v2_10.end_of_end_of_day_summary_message = {}

-- Size: End Of End Of Day Summary Message
siac_cts_output_cta_v2_10.end_of_end_of_day_summary_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size

-- Display: End Of End Of Day Summary Message
siac_cts_output_cta_v2_10.end_of_end_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of End Of Day Summary Message
siac_cts_output_cta_v2_10.end_of_end_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of End Of Day Summary Message
siac_cts_output_cta_v2_10.end_of_end_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.end_of_end_of_day_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.end_of_end_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.end_of_end_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.end_of_end_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Start Of End Of Day Summary Message: The Start of End of Day message signals the start of
-- Consolidated End of Day Summary and Participant End of Day Summary message iterations

siac_cts_output_cta_v2_10.start_of_end_of_day_summary_message = {}

-- Size: Start Of End Of Day Summary Message
siac_cts_output_cta_v2_10.start_of_end_of_day_summary_message.size =
  siac_cts_output_cta_v2_10.participant_id.size + 
  siac_cts_output_cta_v2_10.timestamp_1.size + 
  siac_cts_output_cta_v2_10.message_id.size + 
  siac_cts_output_cta_v2_10.transaction_id.size + 
  siac_cts_output_cta_v2_10.participant_reference_number.size

-- Display: Start Of End Of Day Summary Message
siac_cts_output_cta_v2_10.start_of_end_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of End Of Day Summary Message
siac_cts_output_cta_v2_10.start_of_end_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cts_output_cta_v2_10.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cts_output_cta_v2_10.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cts_output_cta_v2_10.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cts_output_cta_v2_10.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cts_output_cta_v2_10.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of End Of Day Summary Message
siac_cts_output_cta_v2_10.start_of_end_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.start_of_end_of_day_summary_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.start_of_end_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.start_of_end_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.start_of_end_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Administrative Message Payload: Branch

siac_cts_output_cta_v2_10.administrative_message_payload = {}

-- Dispatch: Administrative Message Payload
siac_cts_output_cta_v2_10.administrative_message_payload.dispatch = {
  ["A"] = siac_cts_output_cta_v2_10.start_of_end_of_day_summary_message.dissect,
  ["B"] = siac_cts_output_cta_v2_10.end_of_end_of_day_summary_message.dissect,
  ["C"] = siac_cts_output_cta_v2_10.start_of_start_of_day_summary_message.dissect,
  ["D"] = siac_cts_output_cta_v2_10.end_of_start_of_day_summary_message.dissect,
}

-- Dissect: Administrative Message Payload
siac_cts_output_cta_v2_10.administrative_message_payload.dissect = function(buffer, offset, packet, parent, administrative_message_type)
  local dissect = siac_cts_output_cta_v2_10.administrative_message_payload.dispatch[administrative_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Administrative Message: Administrative Message Header

siac_cts_output_cta_v2_10.administrative_message = {}

-- Calculate size of: Administrative Message
siac_cts_output_cta_v2_10.administrative_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cts_output_cta_v2_10.administrative_message_type.size

  -- Calculate runtime size of Administrative Message Payload field
  local administrative_message_payload_offset = offset + index
  local administrative_message_payload_type = buffer(administrative_message_payload_offset - 1, 1):string()
  index = index + siac_cts_output_cta_v2_10.administrative_message_payload.size(buffer, administrative_message_payload_offset, administrative_message_payload_type)

  return index
end

-- Display: Administrative Message
siac_cts_output_cta_v2_10.administrative_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Administrative Message
siac_cts_output_cta_v2_10.administrative_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Administrative Message Type: 1 Byte Ascii String Enum with 4 values
  index, administrative_message_type = siac_cts_output_cta_v2_10.administrative_message_type.dissect(buffer, index, packet, parent)

  -- Administrative Message Payload: Runtime Type with 4 branches
  index = siac_cts_output_cta_v2_10.administrative_message_payload.dissect(buffer, index, packet, parent, administrative_message_type)

  return index
end

-- Dissect: Administrative Message
siac_cts_output_cta_v2_10.administrative_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.administrative_message, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.administrative_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.administrative_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.administrative_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Category Payload: Branch

siac_cts_output_cta_v2_10.category_payload = {}

-- Dispatch: Category Payload
siac_cts_output_cta_v2_10.category_payload.dispatch = {
  ["A"] = siac_cts_output_cta_v2_10.administrative_message.dissect,
  ["C"] = siac_cts_output_cta_v2_10.control_message.dissect,
  ["I"] = siac_cts_output_cta_v2_10.indices_message.dissect,
  ["M"] = siac_cts_output_cta_v2_10.market_status_message.dissect,
  ["P"] = siac_cts_output_cta_v2_10.prior_day_message.dissect,
  ["S"] = siac_cts_output_cta_v2_10.summary_message.dissect,
  ["T"] = siac_cts_output_cta_v2_10.trade_message.dissect,
}

-- Dissect: Category Payload
siac_cts_output_cta_v2_10.category_payload.dissect = function(buffer, offset, packet, parent, message_category)
  local dissect = siac_cts_output_cta_v2_10.category_payload.dispatch[message_category]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message: Repeating message block

siac_cts_output_cta_v2_10.message = {}

-- Display: Message
siac_cts_output_cta_v2_10.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
siac_cts_output_cta_v2_10.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Length: Short
  index, message_length = siac_cts_output_cta_v2_10.message_length.dissect(buffer, index, packet, parent)

  -- Message Category: Char
  index, message_category = siac_cts_output_cta_v2_10.message_category.dissect(buffer, index, packet, parent)

  -- Category Payload: Runtime Type with 7 branches
  index = siac_cts_output_cta_v2_10.category_payload.dissect(buffer, index, packet, parent, message_category)

  return index
end

-- Dissect: Message
siac_cts_output_cta_v2_10.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.headers then
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(siac_cts_output_cta_v2_10.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_siac_cts_output_cta_v2_10.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_siac_cts_output_cta_v2_10.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = siac_cts_output_cta_v2_10.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(siac_cts_output_cta_v2_10.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_siac_cts_output_cta_v2_10.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_siac_cts_output_cta_v2_10.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Sip Block Timestamp

siac_cts_output_cta_v2_10.sip_block_timestamp = {}

-- Size: Sip Block Timestamp
siac_cts_output_cta_v2_10.sip_block_timestamp.size =
  siac_cts_output_cta_v2_10.seconds.size + 
  siac_cts_output_cta_v2_10.nanoseconds.size

-- Display: Sip Block Timestamp
siac_cts_output_cta_v2_10.sip_block_timestamp.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cts_output_cta_v2_10.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Sip Block Timestamp
siac_cts_output_cta_v2_10.sip_block_timestamp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = siac_cts_output_cta_v2_10.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = siac_cts_output_cta_v2_10.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local sip_block_timestamp = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, sip_block_timestamp
end

-- Dissect: Sip Block Timestamp
siac_cts_output_cta_v2_10.sip_block_timestamp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cts_output_cta_v2_10.sip_block_timestamp.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cts_output_cta_v2_10.fields.sip_block_timestamp_utc
    if siac_cts_output_cta_v2_10.timestamp_format == 2 then field = omi_siac_cts_output_cta_v2_10.fields.sip_block_timestamp end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = siac_cts_output_cta_v2_10.sip_block_timestamp.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.sip_block_timestamp.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Block Header: Cta Output packet header

siac_cts_output_cta_v2_10.block_header = {}

-- Size: Block Header
siac_cts_output_cta_v2_10.block_header.size =
  siac_cts_output_cta_v2_10.version.size + 
  siac_cts_output_cta_v2_10.block_size.size + 
  siac_cts_output_cta_v2_10.data_feed_indicator.size + 
  siac_cts_output_cta_v2_10.retransmission_indicator.size + 
  siac_cts_output_cta_v2_10.block_sequence_number.size + 
  siac_cts_output_cta_v2_10.messages_in_block.size + 
  siac_cts_output_cta_v2_10.sip_block_timestamp.size + 
  siac_cts_output_cta_v2_10.block_checksum.size

-- Display: Block Header
siac_cts_output_cta_v2_10.block_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Block Header
siac_cts_output_cta_v2_10.block_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Version: Byte
  index, version = siac_cts_output_cta_v2_10.version.dissect(buffer, index, packet, parent)

  -- Block Size: Short
  index, block_size = siac_cts_output_cta_v2_10.block_size.dissect(buffer, index, packet, parent)

  -- Data Feed Indicator: Char
  index, data_feed_indicator = siac_cts_output_cta_v2_10.data_feed_indicator.dissect(buffer, index, packet, parent)

  -- Retransmission Indicator: Char
  index, retransmission_indicator = siac_cts_output_cta_v2_10.retransmission_indicator.dissect(buffer, index, packet, parent)

  -- Block Sequence Number: Integer
  index, block_sequence_number = siac_cts_output_cta_v2_10.block_sequence_number.dissect(buffer, index, packet, parent)

  -- Messages In Block: Byte
  index, messages_in_block = siac_cts_output_cta_v2_10.messages_in_block.dissect(buffer, index, packet, parent)

  -- Sip Block Timestamp: Struct of 2 fields
  index, sip_block_timestamp = siac_cts_output_cta_v2_10.sip_block_timestamp.dissect(buffer, index, packet, parent)

  -- Block Checksum: Short
  index, block_checksum = siac_cts_output_cta_v2_10.block_checksum.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Block Header
siac_cts_output_cta_v2_10.block_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cts_output_cta_v2_10.fields.block_header, buffer(offset, 0))
    local index = siac_cts_output_cta_v2_10.block_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cts_output_cta_v2_10.block_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cts_output_cta_v2_10.block_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Cta Udp Packet

siac_cts_output_cta_v2_10.packet = {}

-- Verify required size of Udp packet
siac_cts_output_cta_v2_10.packet.requiredsize = function(buffer)
  return buffer:len() >= siac_cts_output_cta_v2_10.block_header.size
end

-- Dissect Packet
siac_cts_output_cta_v2_10.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Block Header: Struct of 8 fields
  index, block_header = siac_cts_output_cta_v2_10.block_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Messages In Block
  local messages_in_block = buffer(index - 11, 1):uint()

  -- Repeating: Message
  for message_index = 1, messages_in_block do

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):uint()

    -- Runtime Size Of: Message
    index, message = siac_cts_output_cta_v2_10.message.dissect(buffer, index, packet, parent, message_length, message_index)
  end

  -- Runtime optional field: Block Pad Byte
  local block_pad_byte = nil

  local block_pad_byte_exists = (index % 2 ~= 0)

  if block_pad_byte_exists then
    index, block_pad_byte = siac_cts_output_cta_v2_10.block_pad_byte.dissect(buffer, index, packet, parent)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_siac_cts_output_cta_v2_10.init()
end

-- Dissector for Siac Cts Output Cta 2.10
function omi_siac_cts_output_cta_v2_10.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_siac_cts_output_cta_v2_10.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_siac_cts_output_cta_v2_10, buffer(), omi_siac_cts_output_cta_v2_10.description, "("..buffer:len().." Bytes)")
  return siac_cts_output_cta_v2_10.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Data Feed Indicator Field
siac_cts_output_cta_v2_10.data_feed_indicator.verify = function(buffer)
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

-- Dissector Heuristic for Siac Cts Output Cta 2.10 (Udp)
local function omi_siac_cts_output_cta_v2_10_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not siac_cts_output_cta_v2_10.packet.requiredsize(buffer) then return false end

  -- Verify Data Feed Indicator
  if not siac_cts_output_cta_v2_10.data_feed_indicator.verify(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_siac_cts_output_cta_v2_10
  omi_siac_cts_output_cta_v2_10.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Siac Cts Output Cta 2.10
omi_siac_cts_output_cta_v2_10:register_heuristic("udp", omi_siac_cts_output_cta_v2_10_udp_heuristic)

-- Register Siac Cts Output Cta 2.10 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_siac_cts_output_cta_v2_10)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: The Securities Industry Automation Corporation
--   Version: 2.10
--   Date: Wednesday, June 12, 2024
--   Specification: Siac.Cts.Output.Cta.v2.10.b.pdf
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
