-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Siac Cqs Output Cta 1.91 Protocol
local omi_siac_cqs_output_cta_v1_91 = Proto("Omi.Siac.Cqs.Output.Cta.v1.91", "Siac Cqs Output Cta 1.91")

-- Protocol table
local siac_cqs_output_cta_v1_91 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Siac Cqs Output Cta 1.91 Fields
omi_siac_cqs_output_cta_v1_91.fields.adf_timestamp_utc = ProtoField.new("Adf Timestamp", "siac.cqs.output.cta.v1.91.adftimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_siac_cqs_output_cta_v1_91.fields.adf_timestamp = ProtoField.new("Adf Timestamp", "siac.cqs.output.cta.v1.91.adftimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_siac_cqs_output_cta_v1_91.fields.administrative_message = ProtoField.new("Administrative Message", "siac.cqs.output.cta.v1.91.administrativemessage", ftypes.STRING, nil, nil, nil, "Administrative Messages Header")
omi_siac_cqs_output_cta_v1_91.fields.administrative_message_type = ProtoField.new("Administrative Message Type", "siac.cqs.output.cta.v1.91.administrativemessagetype", ftypes.STRING)
omi_siac_cqs_output_cta_v1_91.fields.auction_collar_lower_threshold_price = ProtoField.new("Auction Collar Lower Threshold Price", "siac.cqs.output.cta.v1.91.auctioncollarlowerthresholdprice", ftypes.DOUBLE, nil, nil, nil, "Latest lower threshold price of the Auction Collar")
omi_siac_cqs_output_cta_v1_91.fields.auction_collar_reference_price = ProtoField.new("Auction Collar Reference Price", "siac.cqs.output.cta.v1.91.auctioncollarreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Price used by the exchange to establish the Auction Collar")
omi_siac_cqs_output_cta_v1_91.fields.auction_collar_upper_threshold_price = ProtoField.new("Auction Collar Upper Threshold Price", "siac.cqs.output.cta.v1.91.auctioncollarupperthresholdprice", ftypes.DOUBLE, nil, nil, nil, "Latest upper threshold price of the Auction Collar")
omi_siac_cqs_output_cta_v1_91.fields.best_bid_participant_id = ProtoField.new("Best Bid Participant Id", "siac.cqs.output.cta.v1.91.bestbidparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant that submitted the Best Bid on a consolidated basis.")
omi_siac_cqs_output_cta_v1_91.fields.best_bid_price_long = ProtoField.new("Best Bid Price Long", "siac.cqs.output.cta.v1.91.bestbidpricelong", ftypes.DOUBLE, nil, nil, nil, "Represents the Best Offer Price on a consolidated basis")
omi_siac_cqs_output_cta_v1_91.fields.best_bid_price_short = ProtoField.new("Best Bid Price Short", "siac.cqs.output.cta.v1.91.bestbidpriceshort", ftypes.DOUBLE, nil, nil, nil, "Represents the Best Offer Price on a consolidated basis")
omi_siac_cqs_output_cta_v1_91.fields.best_bid_quote_condition = ProtoField.new("Best Bid Quote Condition", "siac.cqs.output.cta.v1.91.bestbidquotecondition", ftypes.STRING, nil, nil, nil, "Identifies the Quote Condition associated with the Best Offer Price on a consolidated basis.")
omi_siac_cqs_output_cta_v1_91.fields.best_bid_size_long = ProtoField.new("Best Bid Size Long", "siac.cqs.output.cta.v1.91.bestbidsizelong", ftypes.UINT32, nil, nil, nil, "Represents the Best Bid Size associated with the Best Bid Price on a consolidated basis")
omi_siac_cqs_output_cta_v1_91.fields.best_bid_size_short = ProtoField.new("Best Bid Size Short", "siac.cqs.output.cta.v1.91.bestbidsizeshort", ftypes.UINT16, nil, nil, nil, "Represents the Best Offer Bid associated with the Best Bid Price on a consolidated basis")
omi_siac_cqs_output_cta_v1_91.fields.best_offer_participant_id = ProtoField.new("Best Offer Participant Id", "siac.cqs.output.cta.v1.91.bestofferparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant that submitted the Best Bid on a consolidated basis.")
omi_siac_cqs_output_cta_v1_91.fields.best_offer_price_long = ProtoField.new("Best Offer Price Long", "siac.cqs.output.cta.v1.91.bestofferpricelong", ftypes.DOUBLE, nil, nil, nil, "Represents the Best Offer Price on a consolidated basis")
omi_siac_cqs_output_cta_v1_91.fields.best_offer_price_short = ProtoField.new("Best Offer Price Short", "siac.cqs.output.cta.v1.91.bestofferpriceshort", ftypes.DOUBLE, nil, nil, nil, "Represents the Best Offer Price on a consolidated basis")
omi_siac_cqs_output_cta_v1_91.fields.best_offer_quote_condition = ProtoField.new("Best Offer Quote Condition", "siac.cqs.output.cta.v1.91.bestofferquotecondition", ftypes.STRING, nil, nil, nil, "Identifies the Quote Condition associated with the Best Offer Price on a consolidated basis.")
omi_siac_cqs_output_cta_v1_91.fields.best_offer_size_long = ProtoField.new("Best Offer Size Long", "siac.cqs.output.cta.v1.91.bestoffersizelong", ftypes.UINT32, nil, nil, nil, "Represents the Best Offer Size associated with the Best Bid Price on a consolidated basis")
omi_siac_cqs_output_cta_v1_91.fields.best_offer_size_short = ProtoField.new("Best Offer Size Short", "siac.cqs.output.cta.v1.91.bestoffersizeshort", ftypes.UINT16, nil, nil, nil, "Represents the Best Offer Size associated with the Best Bid Price on a consolidated basis")
omi_siac_cqs_output_cta_v1_91.fields.bid_price_long = ProtoField.new("Bid Price Long", "siac.cqs.output.cta.v1.91.bidpricelong", ftypes.DOUBLE, nil, nil, nil, "Represents the highest price a prospective buyer is prepared to pay at a particular time for a security")
omi_siac_cqs_output_cta_v1_91.fields.bid_price_lower_limit_price_band = ProtoField.new("Bid Price Lower Limit Price Band", "siac.cqs.output.cta.v1.91.bidpricelowerlimitpriceband", ftypes.DOUBLE, nil, nil, nil, "Represents the lower price band value for a security.")
omi_siac_cqs_output_cta_v1_91.fields.bid_price_short = ProtoField.new("Bid Price Short", "siac.cqs.output.cta.v1.91.bidpriceshort", ftypes.DOUBLE, nil, nil, nil, "Represents the highest price a prospective buyer is prepared to pay at a particular time for a security")
omi_siac_cqs_output_cta_v1_91.fields.bid_size_long = ProtoField.new("Bid Size Long", "siac.cqs.output.cta.v1.91.bidsizelong", ftypes.UINT32, nil, nil, nil, "The Bid Size identifies the number of round-lots, for a security")
omi_siac_cqs_output_cta_v1_91.fields.bid_size_short = ProtoField.new("Bid Size Short", "siac.cqs.output.cta.v1.91.bidsizeshort", ftypes.UINT16, nil, nil, nil, "The Bid Size identifies the number of round-lots, for a security")
omi_siac_cqs_output_cta_v1_91.fields.block_checksum = ProtoField.new("Block Checksum", "siac.cqs.output.cta.v1.91.blockchecksum", ftypes.UINT16, nil, nil, nil, "Lower 2 bytes of the 4 byte sum of all the bytes in the block, excluding this Block Checksum field")
omi_siac_cqs_output_cta_v1_91.fields.block_pad_byte = ProtoField.new("Block Pad Byte", "siac.cqs.output.cta.v1.91.blockpadbyte", ftypes.UINT8, nil, nil, nil, "Cta Block Pad Byte")
omi_siac_cqs_output_cta_v1_91.fields.block_sequence_number = ProtoField.new("Block Sequence Number", "siac.cqs.output.cta.v1.91.blocksequencenumber", ftypes.UINT32, nil, nil, nil, "All transmission blocks are assigned a sequential Block Sequence Number")
omi_siac_cqs_output_cta_v1_91.fields.block_size = ProtoField.new("Block Size", "siac.cqs.output.cta.v1.91.blocksize", ftypes.UINT16, nil, nil, nil, "Indicate size in bytes of the entire transmission bloc")
omi_siac_cqs_output_cta_v1_91.fields.control_message = ProtoField.new("Control Message", "siac.cqs.output.cta.v1.91.controlmessage", ftypes.STRING, nil, nil, nil, "Control Messages Header")
omi_siac_cqs_output_cta_v1_91.fields.control_message_type = ProtoField.new("Control Message Type", "siac.cqs.output.cta.v1.91.controlmessagetype", ftypes.STRING)
omi_siac_cqs_output_cta_v1_91.fields.data_feed_indicator = ProtoField.new("Data Feed Indicator", "siac.cqs.output.cta.v1.91.datafeedindicator", ftypes.STRING, nil, nil, nil, "Q for Consolidated Quotation System")
omi_siac_cqs_output_cta_v1_91.fields.financial_status_indicator = ProtoField.new("Financial Status Indicator", "siac.cqs.output.cta.v1.91.financialstatusindicator", ftypes.STRING, nil, nil, nil, "Identifies the financial status of the security.")
omi_siac_cqs_output_cta_v1_91.fields.finra_bbo_indicator = ProtoField.new("Finra Bbo Indicator", "siac.cqs.output.cta.v1.91.finrabboindicator", ftypes.STRING, nil, nil, nil, "For FINRA ADF, represents the FINRA BBO state of the FINRA ADF quote")
omi_siac_cqs_output_cta_v1_91.fields.finra_bbo_luld_indicator = ProtoField.new("Finra Bbo Luld Indicator", "siac.cqs.output.cta.v1.91.finrabboluldindicator", ftypes.STRING, nil, nil, nil, "Indicates the affect that the Limit Up-Limit Down Price Bands have on the FINRA Best Bid and FINRA Best Offer")
omi_siac_cqs_output_cta_v1_91.fields.finra_best_bid_market_maker_id = ProtoField.new("Finra Best Bid Market Maker Id", "siac.cqs.output.cta.v1.91.finrabestbidmarketmakerid", ftypes.STRING, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Bid Market Maker identifier of the Market Maker that had the FINRA Best Bid (FBBO).")
omi_siac_cqs_output_cta_v1_91.fields.finra_best_bid_price = ProtoField.new("Finra Best Bid Price", "siac.cqs.output.cta.v1.91.finrabestbidprice", ftypes.DOUBLE, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Bid Price that is the FINRA Best Bid (FBBO")
omi_siac_cqs_output_cta_v1_91.fields.finra_best_bid_quote_condition = ProtoField.new("Finra Best Bid Quote Condition", "siac.cqs.output.cta.v1.91.finrabestbidquotecondition", ftypes.STRING, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Bid Price that is the FINRA Best Bid (FBBO")
omi_siac_cqs_output_cta_v1_91.fields.finra_best_bid_size = ProtoField.new("Finra Best Bid Size", "siac.cqs.output.cta.v1.91.finrabestbidsize", ftypes.UINT32, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Bid Size associated with the FINRA Best Bid Price that had the FINRA Best Bid")
omi_siac_cqs_output_cta_v1_91.fields.finra_best_offer_market_maker_id = ProtoField.new("Finra Best Offer Market Maker Id", "siac.cqs.output.cta.v1.91.finrabestoffermarketmakerid", ftypes.STRING, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Offer Market Maker identifier of the Market Maker that had the FINRA Best Offer")
omi_siac_cqs_output_cta_v1_91.fields.finra_best_offer_price = ProtoField.new("Finra Best Offer Price", "siac.cqs.output.cta.v1.91.finrabestofferprice", ftypes.DOUBLE, nil, nil, nil, "Contains the FINRAADF provided Best FINRA Offer Price that is the FINRA Best Offer")
omi_siac_cqs_output_cta_v1_91.fields.finra_best_offer_quote_condition = ProtoField.new("Finra Best Offer Quote Condition", "siac.cqs.output.cta.v1.91.finrabestofferquotecondition", ftypes.STRING, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Offer Quote Condition associated with the Best FINRA Offer Price that had the FINRA Best Offer")
omi_siac_cqs_output_cta_v1_91.fields.finra_best_offer_size = ProtoField.new("Finra Best Offer Size", "siac.cqs.output.cta.v1.91.finrabestoffersize", ftypes.UINT32, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Offer Size associated with the FINRA Best Offer Price that had the FINRA Best Offer")
omi_siac_cqs_output_cta_v1_91.fields.finra_market_maker_id = ProtoField.new("Finra Market Maker Id", "siac.cqs.output.cta.v1.91.finramarketmakerid", ftypes.STRING, nil, nil, nil, "Contains the FINRA Market Maker ID of the quoting participant on FINRA's Alternative Display Facility (ADF) or the FINRA ADF Identifier")
omi_siac_cqs_output_cta_v1_91.fields.future = ProtoField.new("Future", "siac.cqs.output.cta.v1.91.future", ftypes.STRING, nil, nil, nil, "Field is reserved for future use.")
omi_siac_cqs_output_cta_v1_91.fields.instrument_type = ProtoField.new("Instrument Type", "siac.cqs.output.cta.v1.91.instrumenttype", ftypes.STRING, nil, nil, nil, "Identifies the instrument type relevant to the quote")
omi_siac_cqs_output_cta_v1_91.fields.luld_indicator = ProtoField.new("Luld Indicator", "siac.cqs.output.cta.v1.91.luldindicator", ftypes.STRING, nil, nil, nil, "Indicates the affect the Quote has on the Limit Up-Limit Down Price Band range.")
omi_siac_cqs_output_cta_v1_91.fields.market_condition = ProtoField.new("Market Condition", "siac.cqs.output.cta.v1.91.marketcondition", ftypes.STRING, nil, nil, nil, "Identifies the market condition of a quote for a security.")
omi_siac_cqs_output_cta_v1_91.fields.market_status_message = ProtoField.new("Market Status Message", "siac.cqs.output.cta.v1.91.marketstatusmessage", ftypes.STRING, nil, nil, nil, "Market Status Messages Header")
omi_siac_cqs_output_cta_v1_91.fields.market_status_message_type = ProtoField.new("Market Status Message Type", "siac.cqs.output.cta.v1.91.marketstatusmessagetype", ftypes.STRING)
omi_siac_cqs_output_cta_v1_91.fields.market_wide_circuit_breaker_level_indicator = ProtoField.new("Market Wide Circuit Breaker Level Indicator", "siac.cqs.output.cta.v1.91.marketwidecircuitbreakerlevelindicator", ftypes.STRING, nil, nil, nil, "Identifies the threshold level that was breached")
omi_siac_cqs_output_cta_v1_91.fields.message_category = ProtoField.new("Message Category", "siac.cqs.output.cta.v1.91.messagecategory", ftypes.STRING, nil, nil, nil, "The Message Category represents the message classification")
omi_siac_cqs_output_cta_v1_91.fields.message_id = ProtoField.new("Message Id", "siac.cqs.output.cta.v1.91.messageid", ftypes.UINT8, nil, nil, nil, "The Message ID identifies the individual message within the block beginning with number one")
omi_siac_cqs_output_cta_v1_91.fields.message_length = ProtoField.new("Message Length", "siac.cqs.output.cta.v1.91.messagelength", ftypes.UINT16, nil, nil, nil, "The Message Length identifies the total message length inclusive of the Message Header and Message Body")
omi_siac_cqs_output_cta_v1_91.fields.messages_in_block = ProtoField.new("Messages In Block", "siac.cqs.output.cta.v1.91.messagesinblock", ftypes.UINT8, nil, nil, nil, "The number of messages contained in the transmission block")
omi_siac_cqs_output_cta_v1_91.fields.mwcb_level_1 = ProtoField.new("Mwcb Level 1", "siac.cqs.output.cta.v1.91.mwcblevel1", ftypes.DOUBLE, nil, nil, nil, "Identifies the daily established drop level value. Level 1 = 7% of Previous Close S&P 500 Value. Has implied 6 decimal places")
omi_siac_cqs_output_cta_v1_91.fields.mwcb_level_2 = ProtoField.new("Mwcb Level 2", "siac.cqs.output.cta.v1.91.mwcblevel2", ftypes.DOUBLE, nil, nil, nil, "Identifies the daily established drop level value (trigger value) associated with each Decline Level 13%")
omi_siac_cqs_output_cta_v1_91.fields.mwcb_level_3 = ProtoField.new("Mwcb Level 3", "siac.cqs.output.cta.v1.91.mwcblevel3", ftypes.DOUBLE, nil, nil, nil, "Identifies the daily established drop level value (trigger value) associated with each Decline Level 20%")
omi_siac_cqs_output_cta_v1_91.fields.nanoseconds = ProtoField.new("Nanoseconds", "siac.cqs.output.cta.v1.91.nanoseconds", ftypes.UINT32, nil, nil, nil, "Nanosecond portion of the time")
omi_siac_cqs_output_cta_v1_91.fields.national_bbo_indicator = ProtoField.new("National Bbo Indicator", "siac.cqs.output.cta.v1.91.nationalbboindicator", ftypes.STRING, nil, nil, nil, "Indicates the affect the new quote has on the National BBO.")
omi_siac_cqs_output_cta_v1_91.fields.national_bbo_luld_indicator = ProtoField.new("National Bbo Luld Indicator", "siac.cqs.output.cta.v1.91.nationalbboluldindicator", ftypes.STRING, nil, nil, nil, "Indicates the affect that the Limit Up-Limit Down Price Band changes have on the National Best Bid and National Best Offer")
omi_siac_cqs_output_cta_v1_91.fields.national_best_bid_long_appendage = ProtoField.new("National Best Bid Long Appendage", "siac.cqs.output.cta.v1.91.nationalbestbidlongappendage", ftypes.STRING)
omi_siac_cqs_output_cta_v1_91.fields.national_best_bid_short_appendage = ProtoField.new("National Best Bid Short Appendage", "siac.cqs.output.cta.v1.91.nationalbestbidshortappendage", ftypes.STRING)
omi_siac_cqs_output_cta_v1_91.fields.national_best_offer_long_appendage = ProtoField.new("National Best Offer Long Appendage", "siac.cqs.output.cta.v1.91.nationalbestofferlongappendage", ftypes.STRING)
omi_siac_cqs_output_cta_v1_91.fields.national_best_offer_short_appendage = ProtoField.new("National Best Offer Short Appendage", "siac.cqs.output.cta.v1.91.nationalbestoffershortappendage", ftypes.STRING)
omi_siac_cqs_output_cta_v1_91.fields.number_of_extensions = ProtoField.new("Number Of Extensions", "siac.cqs.output.cta.v1.91.numberofextensions", ftypes.UINT8, nil, nil, nil, "Identifies the number of manual or automatic extensions the applicable auction has received")
omi_siac_cqs_output_cta_v1_91.fields.offer_price_long = ProtoField.new("Offer Price Long", "siac.cqs.output.cta.v1.91.offerpricelong", ftypes.DOUBLE, nil, nil, nil, "Represents the lowest price acceptable to a prospective seller at a particular time for a security")
omi_siac_cqs_output_cta_v1_91.fields.offer_price_short = ProtoField.new("Offer Price Short", "siac.cqs.output.cta.v1.91.offerpriceshort", ftypes.DOUBLE, nil, nil, nil, "Represents the lowest price acceptable to a prospective seller at a particular time for a security")
omi_siac_cqs_output_cta_v1_91.fields.offer_price_upper_limit_price_band = ProtoField.new("Offer Price Upper Limit Price Band", "siac.cqs.output.cta.v1.91.offerpriceupperlimitpriceband", ftypes.DOUBLE, nil, nil, nil, "represents the upper price band value for a security.")
omi_siac_cqs_output_cta_v1_91.fields.offer_size_long = ProtoField.new("Offer Size Long", "siac.cqs.output.cta.v1.91.offersizelong", ftypes.UINT32, nil, nil, nil, "The Offer Size identifies the number of round-lots, for a security")
omi_siac_cqs_output_cta_v1_91.fields.offer_size_short = ProtoField.new("Offer Size Short", "siac.cqs.output.cta.v1.91.offersizeshort", ftypes.UINT16, nil, nil, nil, "The Offer Size identifies the number of round-lots, for a security")
omi_siac_cqs_output_cta_v1_91.fields.participant_id = ProtoField.new("Participant Id", "siac.cqs.output.cta.v1.91.participantid", ftypes.STRING, nil, nil, nil, "Participant or Processor that generated the message")
omi_siac_cqs_output_cta_v1_91.fields.participant_reference_number = ProtoField.new("Participant Reference Number", "siac.cqs.output.cta.v1.91.participantreferencenumber", ftypes.INT64, nil, nil, nil, "Participant Reference Number is a pass-thru of the inbound Participant Reference number assigned to a transaction")
omi_siac_cqs_output_cta_v1_91.fields.participant_timestamp_utc = ProtoField.new("Participant Timestamp", "siac.cqs.output.cta.v1.91.participanttimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_siac_cqs_output_cta_v1_91.fields.participant_timestamp = ProtoField.new("Participant Timestamp", "siac.cqs.output.cta.v1.91.participanttimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_siac_cqs_output_cta_v1_91.fields.primary_listing_market_participant_id = ProtoField.new("Primary Listing Market Participant Id", "siac.cqs.output.cta.v1.91.primarylistingmarketparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Primary Listing Market for a security")
omi_siac_cqs_output_cta_v1_91.fields.quote_condition = ProtoField.new("Quote Condition", "siac.cqs.output.cta.v1.91.quotecondition", ftypes.STRING, nil, nil, nil, "Denotes a particular condition applicable to the quote.")
omi_siac_cqs_output_cta_v1_91.fields.quote_message = ProtoField.new("Quote Message", "siac.cqs.output.cta.v1.91.quotemessage", ftypes.STRING, nil, nil, nil, "Quote Messages")
omi_siac_cqs_output_cta_v1_91.fields.quote_message_type = ProtoField.new("Quote Message Type", "siac.cqs.output.cta.v1.91.quotemessagetype", ftypes.STRING)
omi_siac_cqs_output_cta_v1_91.fields.reserved = ProtoField.new("Reserved", "siac.cqs.output.cta.v1.91.reserved", ftypes.BYTES, nil, nil, nil, "Field is reserved for future use.")
omi_siac_cqs_output_cta_v1_91.fields.retail_interest_indicator = ProtoField.new("Retail Interest Indicator", "siac.cqs.output.cta.v1.91.retailinterestindicator", ftypes.STRING, nil, nil, nil, "When Retail Price Improvement (RPI) interest is priced better than the Protected Best Bid or Offer (PBBO) by a minimum of $0.001, an indication of interest on the Bid, Offer, or both the Bid and Offer will identify that interest will be eligible to interact with incoming Retail Order interest.")
omi_siac_cqs_output_cta_v1_91.fields.retransmission_indicator = ProtoField.new("Retransmission Indicator", "siac.cqs.output.cta.v1.91.retransmissionindicator", ftypes.STRING, nil, nil, nil, "Indicates an original message or a retransmitted block")
omi_siac_cqs_output_cta_v1_91.fields.seconds_utc = ProtoField.new("Seconds", "siac.cqs.output.cta.v1.91.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "contains the number of seconds from Epoch 1/1/1970, 00:00:00 UTC")
omi_siac_cqs_output_cta_v1_91.fields.seconds = ProtoField.new("Seconds", "siac.cqs.output.cta.v1.91.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "contains the number of seconds from Epoch 1/1/1970, 00:00:00 UTC")
omi_siac_cqs_output_cta_v1_91.fields.security_status_indicator = ProtoField.new("Security Status Indicator", "siac.cqs.output.cta.v1.91.securitystatusindicator", ftypes.STRING, nil, nil, nil, "The Security Status Indicator field is used to report trading suspensions in a security, price indications, trading range indications, LULD Price Bands and Market Wide Circuit Breaker activity")
omi_siac_cqs_output_cta_v1_91.fields.security_symbol_long = ProtoField.new("Security Symbol Long", "siac.cqs.output.cta.v1.91.securitysymbollong", ftypes.STRING, nil, nil, nil, "Contains the security symbol")
omi_siac_cqs_output_cta_v1_91.fields.security_symbol_short = ProtoField.new("Security Symbol Short", "siac.cqs.output.cta.v1.91.securitysymbolshort", ftypes.STRING, nil, nil, nil, "Contains the security symbol")
omi_siac_cqs_output_cta_v1_91.fields.settlement_condition = ProtoField.new("Settlement Condition", "siac.cqs.output.cta.v1.91.settlementcondition", ftypes.STRING, nil, nil, nil, "Identifies the settlement condition for a security")
omi_siac_cqs_output_cta_v1_91.fields.short_sale_restriction_indicator = ProtoField.new("Short Sale Restriction Indicator", "siac.cqs.output.cta.v1.91.shortsalerestrictionindicator", ftypes.STRING, nil, nil, nil, "Identifies whether or not a Short Sale Restriction is in effect")
omi_siac_cqs_output_cta_v1_91.fields.sip_block_timestamp_utc = ProtoField.new("Sip Block Timestamp", "siac.cqs.output.cta.v1.91.sipblocktimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_siac_cqs_output_cta_v1_91.fields.sip_block_timestamp = ProtoField.new("Sip Block Timestamp", "siac.cqs.output.cta.v1.91.sipblocktimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_siac_cqs_output_cta_v1_91.fields.sip_generated_message_identifier = ProtoField.new("Sip Generated Message Identifier", "siac.cqs.output.cta.v1.91.sipgeneratedmessageidentifier", ftypes.STRING, nil, nil, nil, "Identifies CQS as the originator of a message")
omi_siac_cqs_output_cta_v1_91.fields.text = ProtoField.new("Text", "siac.cqs.output.cta.v1.91.text", ftypes.STRING, nil, nil, nil, "Free form text")
omi_siac_cqs_output_cta_v1_91.fields.transaction_id = ProtoField.new("Transaction Id", "siac.cqs.output.cta.v1.91.transactionid", ftypes.UINT32, nil, nil, nil, "The Transaction Id will be populated by CQS and is Reserved for Internal Use only")
omi_siac_cqs_output_cta_v1_91.fields.version = ProtoField.new("Version", "siac.cqs.output.cta.v1.91.version", ftypes.UINT8, nil, nil, nil, "CQS binary protocol version")

-- Siac Cqs Output Cta 1.91 Framing
omi_siac_cqs_output_cta_v1_91.fields.block_header = ProtoField.new("Block Header", "siac.cqs.output.cta.v1.91.blockheader", ftypes.STRING, nil, nil, nil, "Cta Output packet header")
omi_siac_cqs_output_cta_v1_91.fields.message = ProtoField.new("Message", "siac.cqs.output.cta.v1.91.message", ftypes.STRING, nil, nil, nil, "Repeating message block")
omi_siac_cqs_output_cta_v1_91.fields.packet = ProtoField.new("Packet", "siac.cqs.output.cta.v1.91.packet", ftypes.STRING, nil, nil, nil, "Cta Udp Packet")

-- Siac Cqs Output 1.91 Application Messages
omi_siac_cqs_output_cta_v1_91.fields.administrative_unformatted_message = ProtoField.new("Administrative Unformatted Message", "siac.cqs.output.cta.v1.91.administrativeunformattedmessage", ftypes.STRING, nil, nil, nil, "The Administrative Unformatted (free form text) Category A message is designed to facilitate non-computerized miscellaneous information messages to CQS")
omi_siac_cqs_output_cta_v1_91.fields.auction_status_message = ProtoField.new("Auction Status Message", "siac.cqs.output.cta.v1.91.auctionstatusmessage", ftypes.STRING, nil, nil, nil, "The Auction Status message is used when a Participant in a Cta eligible security")
omi_siac_cqs_output_cta_v1_91.fields.disaster_recovery_data_center_activation_message = ProtoField.new("Disaster Recovery Data Center Activation Message", "siac.cqs.output.cta.v1.91.disasterrecoverydatacenteractivationmessage", ftypes.STRING, nil, nil, nil, "The Disaster Recovery Data Center Activation message is transmitted to signify that the Consolidated Quotation System (CQS) has switched processing from the Primary Data Center to the Disaster Recovery Data Center")
omi_siac_cqs_output_cta_v1_91.fields.end_of_day_message = ProtoField.new("End Of Day Message", "siac.cqs.output.cta.v1.91.endofdaymessage", ftypes.STRING, nil, nil, nil, "The End of Day message is transmitted over the multicast lines to advise all Data Recipients that there are no further messages of any type transmitted for the day")
omi_siac_cqs_output_cta_v1_91.fields.end_of_test_cycle_message = ProtoField.new("End Of Test Cycle Message", "siac.cqs.output.cta.v1.91.endoftestcyclemessage", ftypes.STRING, nil, nil, nil, "The End of Test Cycle message is transmitted to signal the end of the transmission of the repeated free form text test message cycles")
omi_siac_cqs_output_cta_v1_91.fields.finra_close_message = ProtoField.new("Finra Close Message", "siac.cqs.output.cta.v1.91.finraclosemessage", ftypes.STRING, nil, nil, nil, "The FINRA Close message is transmitted by FINRA to CQS to indicate the Close state of FINRA Market Maker(s).")
omi_siac_cqs_output_cta_v1_91.fields.finra_open_message = ProtoField.new("Finra Open Message", "siac.cqs.output.cta.v1.91.finraopenmessage", ftypes.STRING, nil, nil, nil, "The FINRA Open message is transmitted by FINRA to CQS")
omi_siac_cqs_output_cta_v1_91.fields.line_integrity_message = ProtoField.new("Line Integrity Message", "siac.cqs.output.cta.v1.91.lineintegritymessage", ftypes.STRING, nil, nil, nil, "The Line Integrity message is transmitted over the multicast lines at intervals of sixty (60) seconds to verify continued integrity of multicast transmission")
omi_siac_cqs_output_cta_v1_91.fields.long_quote_message = ProtoField.new("Long Quote Message", "siac.cqs.output.cta.v1.91.longquotemessage", ftypes.STRING, nil, nil, nil, "The Long Quote message is used to report quote data for a Cta eligible Equity, Local Issue or Bonds.")
omi_siac_cqs_output_cta_v1_91.fields.market_wide_circuit_breaker_decline_level_status_message = ProtoField.new("Market Wide Circuit Breaker Decline Level Status Message", "siac.cqs.output.cta.v1.91.marketwidecircuitbreakerdeclinelevelstatusmessage", ftypes.STRING, nil, nil, nil, "The Market-Wide Circuit Breaker Decline Level Status message is used to report the calculated Level 1, Level 2 and Level 3 threshold values for the current trading day necessary to trigger a circuit breaker")
omi_siac_cqs_output_cta_v1_91.fields.market_wide_circuit_breaker_status_message = ProtoField.new("Market Wide Circuit Breaker Status Message", "siac.cqs.output.cta.v1.91.marketwidecircuitbreakerstatusmessage", ftypes.STRING, nil, nil, nil, "The Market-Wide Circuit Breaker Status message is used to report the Market-Wide Circuit Breaker threshold Level that has been breached.")
omi_siac_cqs_output_cta_v1_91.fields.reset_block_sequence_number_message = ProtoField.new("Reset Block Sequence Number Message", "siac.cqs.output.cta.v1.91.resetblocksequencenumbermessage", ftypes.STRING, nil, nil, nil, "The Reset Block Sequence Number message is transmitted when the block sequence number on an output multicast line requires resetting.")
omi_siac_cqs_output_cta_v1_91.fields.short_quote_message = ProtoField.new("Short Quote Message", "siac.cqs.output.cta.v1.91.shortquotemessage", ftypes.STRING, nil, nil, nil, "The Auction Status message is used when a Participant in a Cta eligible security")
omi_siac_cqs_output_cta_v1_91.fields.special_long_quote_message = ProtoField.new("Special Long Quote Message", "siac.cqs.output.cta.v1.91.speciallongquotemessage", ftypes.STRING, nil, nil, nil, "The Special Quote (FINRA ADF) with FINRA BBO Information message is used only by FINRA to report the FINRA Best Bid and FINRA Best Offer for their Market Makers for Cta eligible Equity, Local Issue or Bond information Makers inclusive of changes to any existing FINRA BBO.")
omi_siac_cqs_output_cta_v1_91.fields.start_of_day_message = ProtoField.new("Start Of Day Message", "siac.cqs.output.cta.v1.91.startofdaymessage", ftypes.STRING, nil, nil, nil, "The Start of Day message signals the start of normal data dissemination over the multicast lines")
omi_siac_cqs_output_cta_v1_91.fields.start_of_test_cycle_message = ProtoField.new("Start Of Test Cycle Message", "siac.cqs.output.cta.v1.91.startoftestcyclemessage", ftypes.STRING, nil, nil, nil, "The Start of Test Cycle message is transmitted to signal the beginning of the transmission of test message cycles")

-- Siac Cqs Output Cta 1.91 Generated Fields
omi_siac_cqs_output_cta_v1_91.fields.message_index = ProtoField.new("Message Index", "siac.cqs.output.cta.v1.91.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_siac_cqs_output_cta_v1_91.experts.undecoded = ProtoExpert.new("siac.cqs.output.cta.v1.91.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_siac_cqs_output_cta_v1_91.experts.trailing_bytes = ProtoExpert.new("siac.cqs.output.cta.v1.91.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_siac_cqs_output_cta_v1_91.experts.block_checksum_incorrect = ProtoExpert.new("siac.cqs.output.cta.v1.91.blockchecksumincorrect", "Block Checksum incorrect: not the checksum of the bytes it covers", expert.group.CHECKSUM, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Siac Cqs Output Cta 1.91 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
siac_cqs_output_cta_v1_91.timestamp_format = 3

-- Checksums are verified only where the reader asks
siac_cqs_output_cta_v1_91.verify_checksums = false


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Siac Cqs Output Cta 1.91 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Siac Cqs Output Cta 1.91 Show Options
omi_siac_cqs_output_cta_v1_91.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_siac_cqs_output_cta_v1_91.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_siac_cqs_output_cta_v1_91.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_siac_cqs_output_cta_v1_91.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_siac_cqs_output_cta_v1_91.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_siac_cqs_output_cta_v1_91.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

omi_siac_cqs_output_cta_v1_91.prefs.verify_checksums = Pref.bool("Verify Checksums", false, "Compute each checksum the protocol carries and compare it with the one sent. Off by default: a capture taken on the sending host often holds checksums filled in after it was captured")

-- Handle changed preferences
function omi_siac_cqs_output_cta_v1_91.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_siac_cqs_output_cta_v1_91.prefs.show_application_messages then
    show.application_messages = omi_siac_cqs_output_cta_v1_91.prefs.show_application_messages
  end
  if show.headers ~= omi_siac_cqs_output_cta_v1_91.prefs.show_headers then
    show.headers = omi_siac_cqs_output_cta_v1_91.prefs.show_headers
  end
  if show.padding ~= omi_siac_cqs_output_cta_v1_91.prefs.show_padding then
    show.padding = omi_siac_cqs_output_cta_v1_91.prefs.show_padding
  end
  if show.structs ~= omi_siac_cqs_output_cta_v1_91.prefs.show_structs then
    show.structs = omi_siac_cqs_output_cta_v1_91.prefs.show_structs
  end
  if show.indexes ~= omi_siac_cqs_output_cta_v1_91.prefs.show_indexes then
    show.indexes = omi_siac_cqs_output_cta_v1_91.prefs.show_indexes
  end
  if siac_cqs_output_cta_v1_91.timestamp_format ~= omi_siac_cqs_output_cta_v1_91.prefs.timestamp_format then
    siac_cqs_output_cta_v1_91.timestamp_format = omi_siac_cqs_output_cta_v1_91.prefs.timestamp_format
  end
  if siac_cqs_output_cta_v1_91.verify_checksums ~= omi_siac_cqs_output_cta_v1_91.prefs.verify_checksums then
    siac_cqs_output_cta_v1_91.verify_checksums = omi_siac_cqs_output_cta_v1_91.prefs.verify_checksums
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
-- Siac Cqs Output Cta 1.91 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Administrative Message Type

siac_cqs_output_cta_v1_91.administrative_message_type = {}

-- Size: Administrative Message Type
siac_cqs_output_cta_v1_91.administrative_message_type.size = 1

-- Parse: Administrative Message Type
siac_cqs_output_cta_v1_91.administrative_message_type.parse = TvbRange.string

-- Display: Administrative Message Type
siac_cqs_output_cta_v1_91.administrative_message_type.labels = {
  ["H"] = "Administrative Message Type: Administrative Unformatted Message (H)",
}

siac_cqs_output_cta_v1_91.administrative_message_type.display = function(value)
  return siac_cqs_output_cta_v1_91.administrative_message_type.labels[value] or "Administrative Message Type: Unknown("..value..")"
end

-- Dissect: Administrative Message Type
siac_cqs_output_cta_v1_91.administrative_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.administrative_message_type.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.administrative_message_type.parse(range)
  local display = siac_cqs_output_cta_v1_91.administrative_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.administrative_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Lower Threshold Price: Latest lower threshold price of the Auction Collar

siac_cqs_output_cta_v1_91.auction_collar_lower_threshold_price = {}

-- Size: Auction Collar Lower Threshold Price
siac_cqs_output_cta_v1_91.auction_collar_lower_threshold_price.size = 8

-- Parse: Auction Collar Lower Threshold Price
siac_cqs_output_cta_v1_91.auction_collar_lower_threshold_price.parse = TvbRange.uint64

-- Display: Auction Collar Lower Threshold Price
siac_cqs_output_cta_v1_91.auction_collar_lower_threshold_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return "Auction Collar Lower Threshold Price: Not Populated"
  end

  return "Auction Collar Lower Threshold Price: "..value
end

-- Translate: Auction Collar Lower Threshold Price
siac_cqs_output_cta_v1_91.auction_collar_lower_threshold_price.translate = function(raw)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Lower Threshold Price
siac_cqs_output_cta_v1_91.auction_collar_lower_threshold_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.auction_collar_lower_threshold_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v1_91.auction_collar_lower_threshold_price.parse(range)
  local value = siac_cqs_output_cta_v1_91.auction_collar_lower_threshold_price.translate(raw)
  local display = siac_cqs_output_cta_v1_91.auction_collar_lower_threshold_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.auction_collar_lower_threshold_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Reference Price: Price used by the exchange to establish the Auction Collar

siac_cqs_output_cta_v1_91.auction_collar_reference_price = {}

-- Size: Auction Collar Reference Price
siac_cqs_output_cta_v1_91.auction_collar_reference_price.size = 8

-- Parse: Auction Collar Reference Price
siac_cqs_output_cta_v1_91.auction_collar_reference_price.parse = TvbRange.uint64

-- Display: Auction Collar Reference Price
siac_cqs_output_cta_v1_91.auction_collar_reference_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return "Auction Collar Reference Price: Not Populated"
  end

  return "Auction Collar Reference Price: "..value
end

-- Translate: Auction Collar Reference Price
siac_cqs_output_cta_v1_91.auction_collar_reference_price.translate = function(raw)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Reference Price
siac_cqs_output_cta_v1_91.auction_collar_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.auction_collar_reference_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v1_91.auction_collar_reference_price.parse(range)
  local value = siac_cqs_output_cta_v1_91.auction_collar_reference_price.translate(raw)
  local display = siac_cqs_output_cta_v1_91.auction_collar_reference_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.auction_collar_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Upper Threshold Price: Latest upper threshold price of the Auction Collar

siac_cqs_output_cta_v1_91.auction_collar_upper_threshold_price = {}

-- Size: Auction Collar Upper Threshold Price
siac_cqs_output_cta_v1_91.auction_collar_upper_threshold_price.size = 8

-- Parse: Auction Collar Upper Threshold Price
siac_cqs_output_cta_v1_91.auction_collar_upper_threshold_price.parse = TvbRange.uint64

-- Display: Auction Collar Upper Threshold Price
siac_cqs_output_cta_v1_91.auction_collar_upper_threshold_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return "Auction Collar Upper Threshold Price: Not Populated"
  end

  return "Auction Collar Upper Threshold Price: "..value
end

-- Translate: Auction Collar Upper Threshold Price
siac_cqs_output_cta_v1_91.auction_collar_upper_threshold_price.translate = function(raw)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Upper Threshold Price
siac_cqs_output_cta_v1_91.auction_collar_upper_threshold_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.auction_collar_upper_threshold_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v1_91.auction_collar_upper_threshold_price.parse(range)
  local value = siac_cqs_output_cta_v1_91.auction_collar_upper_threshold_price.translate(raw)
  local display = siac_cqs_output_cta_v1_91.auction_collar_upper_threshold_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.auction_collar_upper_threshold_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Participant Id: Identifies the Participant that submitted the Best Bid on a consolidated
-- basis.

siac_cqs_output_cta_v1_91.best_bid_participant_id = {}

-- Size: Best Bid Participant Id
siac_cqs_output_cta_v1_91.best_bid_participant_id.size = 1

-- Parse: Best Bid Participant Id
siac_cqs_output_cta_v1_91.best_bid_participant_id.parse = TvbRange.string

-- Display: Best Bid Participant Id
siac_cqs_output_cta_v1_91.best_bid_participant_id.labels = {
  ["A"] = "Best Bid Participant Id: Nyse American (A)",
  ["B"] = "Best Bid Participant Id: Nasdaq Bx (B)",
  ["C"] = "Best Bid Participant Id: Nyse National (C)",
  ["D"] = "Best Bid Participant Id: Finra Adf (D)",
  ["I"] = "Best Bid Participant Id: Ise (I)",
  ["J"] = "Best Bid Participant Id: Cboe Edga (J)",
  ["K"] = "Best Bid Participant Id: Cboe Edgx (K)",
  ["L"] = "Best Bid Participant Id: Ltse (L)",
  ["M"] = "Best Bid Participant Id: Nyse Chicago (M)",
  ["N"] = "Best Bid Participant Id: Nyse (N)",
  ["P"] = "Best Bid Participant Id: Nyse Arca (P)",
  ["S"] = "Best Bid Participant Id: Cqs (S)",
  ["T"] = "Best Bid Participant Id: Nasdaq (T)",
  ["V"] = "Best Bid Participant Id: Iex (V)",
  ["W"] = "Best Bid Participant Id: Cbsx (W)",
  ["X"] = "Best Bid Participant Id: Nasdaq Psx (X)",
  ["Y"] = "Best Bid Participant Id: Cboe Byx (Y)",
  ["Z"] = "Best Bid Participant Id: Cboe Bzx (Z)",
}

siac_cqs_output_cta_v1_91.best_bid_participant_id.display = function(value)
  return siac_cqs_output_cta_v1_91.best_bid_participant_id.labels[value] or "Best Bid Participant Id: Unknown("..value..")"
end

-- Dissect: Best Bid Participant Id
siac_cqs_output_cta_v1_91.best_bid_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.best_bid_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.best_bid_participant_id.parse(range)
  local display = siac_cqs_output_cta_v1_91.best_bid_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.best_bid_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Price Long: Represents the Best Offer Price on a consolidated basis

siac_cqs_output_cta_v1_91.best_bid_price_long = {}

-- Size: Best Bid Price Long
siac_cqs_output_cta_v1_91.best_bid_price_long.size = 8

-- Parse: Best Bid Price Long
siac_cqs_output_cta_v1_91.best_bid_price_long.parse = TvbRange.uint64

-- Display: Best Bid Price Long
siac_cqs_output_cta_v1_91.best_bid_price_long.display = function(value)
  return "Best Bid Price Long: "..value
end

-- Translate: Best Bid Price Long
siac_cqs_output_cta_v1_91.best_bid_price_long.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Best Bid Price Long
siac_cqs_output_cta_v1_91.best_bid_price_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.best_bid_price_long.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v1_91.best_bid_price_long.parse(range)
  local value = siac_cqs_output_cta_v1_91.best_bid_price_long.translate(raw)
  local display = siac_cqs_output_cta_v1_91.best_bid_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.best_bid_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Price Short: Represents the Best Offer Price on a consolidated basis

siac_cqs_output_cta_v1_91.best_bid_price_short = {}

-- Size: Best Bid Price Short
siac_cqs_output_cta_v1_91.best_bid_price_short.size = 2

-- Parse: Best Bid Price Short
siac_cqs_output_cta_v1_91.best_bid_price_short.parse = TvbRange.uint

-- Display: Best Bid Price Short
siac_cqs_output_cta_v1_91.best_bid_price_short.display = function(value)
  return "Best Bid Price Short: "..value
end

-- Translate: Best Bid Price Short
siac_cqs_output_cta_v1_91.best_bid_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Best Bid Price Short
siac_cqs_output_cta_v1_91.best_bid_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.best_bid_price_short.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v1_91.best_bid_price_short.parse(range)
  local value = siac_cqs_output_cta_v1_91.best_bid_price_short.translate(raw)
  local display = siac_cqs_output_cta_v1_91.best_bid_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.best_bid_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Quote Condition: Identifies the Quote Condition associated with the Best Offer Price on
-- a consolidated basis.

siac_cqs_output_cta_v1_91.best_bid_quote_condition = {}

-- Size: Best Bid Quote Condition
siac_cqs_output_cta_v1_91.best_bid_quote_condition.size = 1

-- Parse: Best Bid Quote Condition
siac_cqs_output_cta_v1_91.best_bid_quote_condition.parse = TvbRange.string

-- Display: Best Bid Quote Condition
siac_cqs_output_cta_v1_91.best_bid_quote_condition.display = function(value)
  return "Best Bid Quote Condition: "..value
end

-- Dissect: Best Bid Quote Condition
siac_cqs_output_cta_v1_91.best_bid_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.best_bid_quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.best_bid_quote_condition.parse(range)
  local display = siac_cqs_output_cta_v1_91.best_bid_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.best_bid_quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Size Long: Represents the Best Bid Size associated with the Best Bid Price on a
-- consolidated basis

siac_cqs_output_cta_v1_91.best_bid_size_long = {}

-- Size: Best Bid Size Long
siac_cqs_output_cta_v1_91.best_bid_size_long.size = 4

-- Parse: Best Bid Size Long
siac_cqs_output_cta_v1_91.best_bid_size_long.parse = TvbRange.uint

-- Display: Best Bid Size Long
siac_cqs_output_cta_v1_91.best_bid_size_long.display = function(value)
  return "Best Bid Size Long: "..value
end

-- Dissect: Best Bid Size Long
siac_cqs_output_cta_v1_91.best_bid_size_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.best_bid_size_long.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.best_bid_size_long.parse(range)
  local display = siac_cqs_output_cta_v1_91.best_bid_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.best_bid_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Size Short: Represents the Best Offer Bid associated with the Best Bid Price on a
-- consolidated basis

siac_cqs_output_cta_v1_91.best_bid_size_short = {}

-- Size: Best Bid Size Short
siac_cqs_output_cta_v1_91.best_bid_size_short.size = 2

-- Parse: Best Bid Size Short
siac_cqs_output_cta_v1_91.best_bid_size_short.parse = TvbRange.uint

-- Display: Best Bid Size Short
siac_cqs_output_cta_v1_91.best_bid_size_short.display = function(value)
  return "Best Bid Size Short: "..value
end

-- Dissect: Best Bid Size Short
siac_cqs_output_cta_v1_91.best_bid_size_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.best_bid_size_short.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.best_bid_size_short.parse(range)
  local display = siac_cqs_output_cta_v1_91.best_bid_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.best_bid_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Participant Id: Identifies the Participant that submitted the Best Bid on a
-- consolidated basis.

siac_cqs_output_cta_v1_91.best_offer_participant_id = {}

-- Size: Best Offer Participant Id
siac_cqs_output_cta_v1_91.best_offer_participant_id.size = 1

-- Parse: Best Offer Participant Id
siac_cqs_output_cta_v1_91.best_offer_participant_id.parse = TvbRange.string

-- Display: Best Offer Participant Id
siac_cqs_output_cta_v1_91.best_offer_participant_id.labels = {
  ["A"] = "Best Offer Participant Id: Nyse American (A)",
  ["B"] = "Best Offer Participant Id: Nasdaq Bx (B)",
  ["C"] = "Best Offer Participant Id: Nyse National (C)",
  ["D"] = "Best Offer Participant Id: Finra Adf (D)",
  ["I"] = "Best Offer Participant Id: Ise (I)",
  ["J"] = "Best Offer Participant Id: Cboe Edga (J)",
  ["K"] = "Best Offer Participant Id: Cboe Edgx (K)",
  ["L"] = "Best Offer Participant Id: Ltse (L)",
  ["M"] = "Best Offer Participant Id: Nyse Chicago (M)",
  ["N"] = "Best Offer Participant Id: Nyse (N)",
  ["P"] = "Best Offer Participant Id: Nyse Arca (P)",
  ["S"] = "Best Offer Participant Id: Cqs (S)",
  ["T"] = "Best Offer Participant Id: Nasdaq (T)",
  ["V"] = "Best Offer Participant Id: Iex (V)",
  ["W"] = "Best Offer Participant Id: Cbsx (W)",
  ["X"] = "Best Offer Participant Id: Nasdaq Psx (X)",
  ["Y"] = "Best Offer Participant Id: Cboe Byx (Y)",
  ["Z"] = "Best Offer Participant Id: Cboe Bzx (Z)",
}

siac_cqs_output_cta_v1_91.best_offer_participant_id.display = function(value)
  return siac_cqs_output_cta_v1_91.best_offer_participant_id.labels[value] or "Best Offer Participant Id: Unknown("..value..")"
end

-- Dissect: Best Offer Participant Id
siac_cqs_output_cta_v1_91.best_offer_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.best_offer_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.best_offer_participant_id.parse(range)
  local display = siac_cqs_output_cta_v1_91.best_offer_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.best_offer_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Price Long: Represents the Best Offer Price on a consolidated basis

siac_cqs_output_cta_v1_91.best_offer_price_long = {}

-- Size: Best Offer Price Long
siac_cqs_output_cta_v1_91.best_offer_price_long.size = 8

-- Parse: Best Offer Price Long
siac_cqs_output_cta_v1_91.best_offer_price_long.parse = TvbRange.uint64

-- Display: Best Offer Price Long
siac_cqs_output_cta_v1_91.best_offer_price_long.display = function(value)
  return "Best Offer Price Long: "..value
end

-- Translate: Best Offer Price Long
siac_cqs_output_cta_v1_91.best_offer_price_long.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Best Offer Price Long
siac_cqs_output_cta_v1_91.best_offer_price_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.best_offer_price_long.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v1_91.best_offer_price_long.parse(range)
  local value = siac_cqs_output_cta_v1_91.best_offer_price_long.translate(raw)
  local display = siac_cqs_output_cta_v1_91.best_offer_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.best_offer_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Price Short: Represents the Best Offer Price on a consolidated basis

siac_cqs_output_cta_v1_91.best_offer_price_short = {}

-- Size: Best Offer Price Short
siac_cqs_output_cta_v1_91.best_offer_price_short.size = 2

-- Parse: Best Offer Price Short
siac_cqs_output_cta_v1_91.best_offer_price_short.parse = TvbRange.uint

-- Display: Best Offer Price Short
siac_cqs_output_cta_v1_91.best_offer_price_short.display = function(value)
  return "Best Offer Price Short: "..value
end

-- Translate: Best Offer Price Short
siac_cqs_output_cta_v1_91.best_offer_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Best Offer Price Short
siac_cqs_output_cta_v1_91.best_offer_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.best_offer_price_short.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v1_91.best_offer_price_short.parse(range)
  local value = siac_cqs_output_cta_v1_91.best_offer_price_short.translate(raw)
  local display = siac_cqs_output_cta_v1_91.best_offer_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.best_offer_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Quote Condition: Identifies the Quote Condition associated with the Best Offer Price
-- on a consolidated basis.

siac_cqs_output_cta_v1_91.best_offer_quote_condition = {}

-- Size: Best Offer Quote Condition
siac_cqs_output_cta_v1_91.best_offer_quote_condition.size = 1

-- Parse: Best Offer Quote Condition
siac_cqs_output_cta_v1_91.best_offer_quote_condition.parse = TvbRange.string

-- Display: Best Offer Quote Condition
siac_cqs_output_cta_v1_91.best_offer_quote_condition.display = function(value)
  return "Best Offer Quote Condition: "..value
end

-- Dissect: Best Offer Quote Condition
siac_cqs_output_cta_v1_91.best_offer_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.best_offer_quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.best_offer_quote_condition.parse(range)
  local display = siac_cqs_output_cta_v1_91.best_offer_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.best_offer_quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Size Long: Represents the Best Offer Size associated with the Best Bid Price on a
-- consolidated basis

siac_cqs_output_cta_v1_91.best_offer_size_long = {}

-- Size: Best Offer Size Long
siac_cqs_output_cta_v1_91.best_offer_size_long.size = 4

-- Parse: Best Offer Size Long
siac_cqs_output_cta_v1_91.best_offer_size_long.parse = TvbRange.uint

-- Display: Best Offer Size Long
siac_cqs_output_cta_v1_91.best_offer_size_long.display = function(value)
  return "Best Offer Size Long: "..value
end

-- Dissect: Best Offer Size Long
siac_cqs_output_cta_v1_91.best_offer_size_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.best_offer_size_long.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.best_offer_size_long.parse(range)
  local display = siac_cqs_output_cta_v1_91.best_offer_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.best_offer_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Size Short: Represents the Best Offer Size associated with the Best Bid Price on a
-- consolidated basis

siac_cqs_output_cta_v1_91.best_offer_size_short = {}

-- Size: Best Offer Size Short
siac_cqs_output_cta_v1_91.best_offer_size_short.size = 2

-- Parse: Best Offer Size Short
siac_cqs_output_cta_v1_91.best_offer_size_short.parse = TvbRange.uint

-- Display: Best Offer Size Short
siac_cqs_output_cta_v1_91.best_offer_size_short.display = function(value)
  return "Best Offer Size Short: "..value
end

-- Dissect: Best Offer Size Short
siac_cqs_output_cta_v1_91.best_offer_size_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.best_offer_size_short.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.best_offer_size_short.parse(range)
  local display = siac_cqs_output_cta_v1_91.best_offer_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.best_offer_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Long: Represents the highest price a prospective buyer is prepared to pay at a
-- particular time for a security

siac_cqs_output_cta_v1_91.bid_price_long = {}

-- Size: Bid Price Long
siac_cqs_output_cta_v1_91.bid_price_long.size = 8

-- Parse: Bid Price Long
siac_cqs_output_cta_v1_91.bid_price_long.parse = TvbRange.uint64

-- Display: Bid Price Long
siac_cqs_output_cta_v1_91.bid_price_long.display = function(value)
  return "Bid Price Long: "..value
end

-- Translate: Bid Price Long
siac_cqs_output_cta_v1_91.bid_price_long.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Bid Price Long
siac_cqs_output_cta_v1_91.bid_price_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.bid_price_long.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v1_91.bid_price_long.parse(range)
  local value = siac_cqs_output_cta_v1_91.bid_price_long.translate(raw)
  local display = siac_cqs_output_cta_v1_91.bid_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.bid_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Lower Limit Price Band: Represents the lower price band value for a security.

siac_cqs_output_cta_v1_91.bid_price_lower_limit_price_band = {}

-- Size: Bid Price Lower Limit Price Band
siac_cqs_output_cta_v1_91.bid_price_lower_limit_price_band.size = 8

-- Parse: Bid Price Lower Limit Price Band
siac_cqs_output_cta_v1_91.bid_price_lower_limit_price_band.parse = TvbRange.uint64

-- Display: Bid Price Lower Limit Price Band
siac_cqs_output_cta_v1_91.bid_price_lower_limit_price_band.display = function(value)
  return "Bid Price Lower Limit Price Band: "..value
end

-- Translate: Bid Price Lower Limit Price Band
siac_cqs_output_cta_v1_91.bid_price_lower_limit_price_band.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Bid Price Lower Limit Price Band
siac_cqs_output_cta_v1_91.bid_price_lower_limit_price_band.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.bid_price_lower_limit_price_band.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v1_91.bid_price_lower_limit_price_band.parse(range)
  local value = siac_cqs_output_cta_v1_91.bid_price_lower_limit_price_band.translate(raw)
  local display = siac_cqs_output_cta_v1_91.bid_price_lower_limit_price_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.bid_price_lower_limit_price_band, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Short: Represents the highest price a prospective buyer is prepared to pay at a
-- particular time for a security

siac_cqs_output_cta_v1_91.bid_price_short = {}

-- Size: Bid Price Short
siac_cqs_output_cta_v1_91.bid_price_short.size = 2

-- Parse: Bid Price Short
siac_cqs_output_cta_v1_91.bid_price_short.parse = TvbRange.uint

-- Display: Bid Price Short
siac_cqs_output_cta_v1_91.bid_price_short.display = function(value)
  return "Bid Price Short: "..value
end

-- Translate: Bid Price Short
siac_cqs_output_cta_v1_91.bid_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Price Short
siac_cqs_output_cta_v1_91.bid_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.bid_price_short.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v1_91.bid_price_short.parse(range)
  local value = siac_cqs_output_cta_v1_91.bid_price_short.translate(raw)
  local display = siac_cqs_output_cta_v1_91.bid_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.bid_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Long: The Bid Size identifies the number of round-lots, for a security

siac_cqs_output_cta_v1_91.bid_size_long = {}

-- Size: Bid Size Long
siac_cqs_output_cta_v1_91.bid_size_long.size = 4

-- Parse: Bid Size Long
siac_cqs_output_cta_v1_91.bid_size_long.parse = TvbRange.uint

-- Display: Bid Size Long
siac_cqs_output_cta_v1_91.bid_size_long.display = function(value)
  return "Bid Size Long: "..value
end

-- Dissect: Bid Size Long
siac_cqs_output_cta_v1_91.bid_size_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.bid_size_long.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.bid_size_long.parse(range)
  local display = siac_cqs_output_cta_v1_91.bid_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.bid_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Short: The Bid Size identifies the number of round-lots, for a security

siac_cqs_output_cta_v1_91.bid_size_short = {}

-- Size: Bid Size Short
siac_cqs_output_cta_v1_91.bid_size_short.size = 2

-- Parse: Bid Size Short
siac_cqs_output_cta_v1_91.bid_size_short.parse = TvbRange.uint

-- Display: Bid Size Short
siac_cqs_output_cta_v1_91.bid_size_short.display = function(value)
  return "Bid Size Short: "..value
end

-- Dissect: Bid Size Short
siac_cqs_output_cta_v1_91.bid_size_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.bid_size_short.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.bid_size_short.parse(range)
  local display = siac_cqs_output_cta_v1_91.bid_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.bid_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Checksum: Lower 2 bytes of the 4 byte sum of all the bytes in the block, excluding this
-- Block Checksum field

siac_cqs_output_cta_v1_91.block_checksum = {}

-- Size: Block Checksum
siac_cqs_output_cta_v1_91.block_checksum.size = 2

-- Parse: Block Checksum
siac_cqs_output_cta_v1_91.block_checksum.parse = TvbRange.uint

-- Display: Block Checksum
siac_cqs_output_cta_v1_91.block_checksum.display = function(value)
  return "Block Checksum: "..value
end

-- Dissect: Block Checksum
siac_cqs_output_cta_v1_91.block_checksum.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.block_checksum.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.block_checksum.parse(range)
  local display = siac_cqs_output_cta_v1_91.block_checksum.display(value, buffer, offset, packet, parent)

  local item = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.block_checksum, range, value, display)

  -- Verified only where the reader asks: the sum of the bytes covered, its own left out
  if siac_cqs_output_cta_v1_91.verify_checksums then
    local start = offset - 18
    local computed = checksum_sum(buffer(start, buffer:len() - start), offset - start, length, 65536)

    if computed == nil then
      tree.append_text(item, " [unverified]")
    elseif computed == value then
      tree.append_text(item, " [correct]")
    else
      tree.append_text(item, " [incorrect, should be "..computed.."]")
      item:add_proto_expert_info(omi_siac_cqs_output_cta_v1_91.experts.block_checksum_incorrect, "Block Checksum incorrect: "..value..", should be "..computed)
    end
  else
    tree.append_text(item, " [unverified]")
  end

  return offset + length, value
end

-- ***********************************************************************
-- Block Pad Byte: Cta Block Pad Byte

siac_cqs_output_cta_v1_91.block_pad_byte = {}

-- Size: Block Pad Byte
siac_cqs_output_cta_v1_91.block_pad_byte.size = 1

-- Parse: Block Pad Byte
siac_cqs_output_cta_v1_91.block_pad_byte.parse = TvbRange.uint

-- Display: Block Pad Byte
siac_cqs_output_cta_v1_91.block_pad_byte.display = function(value)
  return "Block Pad Byte: "..value
end

-- Dissect: Block Pad Byte
siac_cqs_output_cta_v1_91.block_pad_byte.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.block_pad_byte.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.block_pad_byte.parse(range)
  local display = siac_cqs_output_cta_v1_91.block_pad_byte.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.block_pad_byte, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Sequence Number: All transmission blocks are assigned a sequential Block Sequence Number

siac_cqs_output_cta_v1_91.block_sequence_number = {}

-- Size: Block Sequence Number
siac_cqs_output_cta_v1_91.block_sequence_number.size = 4

-- Parse: Block Sequence Number
siac_cqs_output_cta_v1_91.block_sequence_number.parse = TvbRange.uint

-- Display: Block Sequence Number
siac_cqs_output_cta_v1_91.block_sequence_number.display = function(value)
  return "Block Sequence Number: "..value
end

-- Dissect: Block Sequence Number
siac_cqs_output_cta_v1_91.block_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.block_sequence_number.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.block_sequence_number.parse(range)
  local display = siac_cqs_output_cta_v1_91.block_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.block_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Size: Indicate size in bytes of the entire transmission bloc

siac_cqs_output_cta_v1_91.block_size = {}

-- Size: Block Size
siac_cqs_output_cta_v1_91.block_size.size = 2

-- Parse: Block Size
siac_cqs_output_cta_v1_91.block_size.parse = TvbRange.uint

-- Display: Block Size
siac_cqs_output_cta_v1_91.block_size.display = function(value)
  return "Block Size: "..value
end

-- Dissect: Block Size
siac_cqs_output_cta_v1_91.block_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.block_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.block_size.parse(range)
  local display = siac_cqs_output_cta_v1_91.block_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.block_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Control Message Type

siac_cqs_output_cta_v1_91.control_message_type = {}

-- Size: Control Message Type
siac_cqs_output_cta_v1_91.control_message_type.size = 1

-- Parse: Control Message Type
siac_cqs_output_cta_v1_91.control_message_type.parse = TvbRange.string

-- Display: Control Message Type
siac_cqs_output_cta_v1_91.control_message_type.labels = {
  ["A"] = "Control Message Type: Start Of Day Message (A)",
  ["C"] = "Control Message Type: Finra Close Message (C)",
  ["L"] = "Control Message Type: Reset Block Sequence Number Message (L)",
  ["M"] = "Control Message Type: Start Of Test Cycle Message (M)",
  ["N"] = "Control Message Type: End Of Test Cycle Message (N)",
  ["O"] = "Control Message Type: Finra Open Message (O)",
  ["P"] = "Control Message Type: Disaster Recovery Data Center Activation Message (P)",
  ["T"] = "Control Message Type: Line Integrity Message (T)",
  ["Z"] = "Control Message Type: End Of Day Message (Z)",
}

siac_cqs_output_cta_v1_91.control_message_type.display = function(value)
  return siac_cqs_output_cta_v1_91.control_message_type.labels[value] or "Control Message Type: Unknown("..value..")"
end

-- Dissect: Control Message Type
siac_cqs_output_cta_v1_91.control_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.control_message_type.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.control_message_type.parse(range)
  local display = siac_cqs_output_cta_v1_91.control_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.control_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Data Feed Indicator: Q for Consolidated Quotation System

siac_cqs_output_cta_v1_91.data_feed_indicator = {}

-- Size: Data Feed Indicator
siac_cqs_output_cta_v1_91.data_feed_indicator.size = 1

-- Parse: Data Feed Indicator
siac_cqs_output_cta_v1_91.data_feed_indicator.parse = TvbRange.string

-- Display: Data Feed Indicator
siac_cqs_output_cta_v1_91.data_feed_indicator.display = function(value)
  return "Data Feed Indicator: "..value
end

-- Dissect: Data Feed Indicator
siac_cqs_output_cta_v1_91.data_feed_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.data_feed_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.data_feed_indicator.parse(range)
  local display = siac_cqs_output_cta_v1_91.data_feed_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.data_feed_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Status Indicator: Identifies the financial status of the security.

siac_cqs_output_cta_v1_91.financial_status_indicator = {}

-- Size: Financial Status Indicator
siac_cqs_output_cta_v1_91.financial_status_indicator.size = 1

-- Parse: Financial Status Indicator
siac_cqs_output_cta_v1_91.financial_status_indicator.parse = TvbRange.string

-- Display: Financial Status Indicator
siac_cqs_output_cta_v1_91.financial_status_indicator.labels = {
  ["0"] = "Financial Status Indicator: Financial Status Not Applicable (0)",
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

siac_cqs_output_cta_v1_91.financial_status_indicator.display = function(value)
  return siac_cqs_output_cta_v1_91.financial_status_indicator.labels[value] or "Financial Status Indicator: Unknown("..value..")"
end

-- Dissect: Financial Status Indicator
siac_cqs_output_cta_v1_91.financial_status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.financial_status_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.financial_status_indicator.parse(range)
  local display = siac_cqs_output_cta_v1_91.financial_status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.financial_status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Bbo Indicator: For FINRA ADF, represents the FINRA BBO state of the FINRA ADF quote

siac_cqs_output_cta_v1_91.finra_bbo_indicator = {}

-- Size: Finra Bbo Indicator
siac_cqs_output_cta_v1_91.finra_bbo_indicator.size = 1

-- Parse: Finra Bbo Indicator
siac_cqs_output_cta_v1_91.finra_bbo_indicator.parse = TvbRange.string

-- Display: Finra Bbo Indicator
siac_cqs_output_cta_v1_91.finra_bbo_indicator.display = function(value)
  if value == " " then
    return "Finra Bbo Indicator: Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Finra Bbo Indicator: No Finra Bbo Change (A)"
  end
  if value == "B" then
    return "Finra Bbo Indicator: No Finra Bbo Exists (B)"
  end

  return "Finra Bbo Indicator: Unknown("..value..")"
end

-- Dissect: Finra Bbo Indicator
siac_cqs_output_cta_v1_91.finra_bbo_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.finra_bbo_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.finra_bbo_indicator.parse(range)
  local display = siac_cqs_output_cta_v1_91.finra_bbo_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.finra_bbo_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Bbo Luld Indicator: Indicates the affect that the Limit Up-Limit Down Price Bands have on
-- the FINRA Best Bid and FINRA Best Offer

siac_cqs_output_cta_v1_91.finra_bbo_luld_indicator = {}

-- Size: Finra Bbo Luld Indicator
siac_cqs_output_cta_v1_91.finra_bbo_luld_indicator.size = 1

-- Parse: Finra Bbo Luld Indicator
siac_cqs_output_cta_v1_91.finra_bbo_luld_indicator.parse = TvbRange.string

-- Display: Finra Bbo Luld Indicator
siac_cqs_output_cta_v1_91.finra_bbo_luld_indicator.display = function(value)
  if value == " " then
    return "Finra Bbo Luld Indicator: Limit Up Limit Down Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Finra Bbo Luld Indicator: Finra Best Bid And Or Finra Best Offer Are Executable (A)"
  end
  if value == "B" then
    return "Finra Bbo Luld Indicator: Finra Best Bid Below Lower Limit Price Band And Finra Best Bid Is Non Executable (B)"
  end
  if value == "C" then
    return "Finra Bbo Luld Indicator: Finra Best Offer Above Upper Limit Price Band And Finra Best Offer Is Non Executable (C)"
  end
  if value == "D" then
    return "Finra Bbo Luld Indicator: Best Bid Below Lower Limit Price Band And Best Offer Above Upper Limit Price Band Best Bid And Best Offer Are Non Executable For Finra (D)"
  end

  return "Finra Bbo Luld Indicator: Unknown("..value..")"
end

-- Dissect: Finra Bbo Luld Indicator
siac_cqs_output_cta_v1_91.finra_bbo_luld_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.finra_bbo_luld_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.finra_bbo_luld_indicator.parse(range)
  local display = siac_cqs_output_cta_v1_91.finra_bbo_luld_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.finra_bbo_luld_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Bid Market Maker Id: Contains the FINRA ADF provided FINRA Best Bid Market Maker
-- identifier of the Market Maker that had the FINRA Best Bid (FBBO).

siac_cqs_output_cta_v1_91.finra_best_bid_market_maker_id = {}

-- Size: Finra Best Bid Market Maker Id
siac_cqs_output_cta_v1_91.finra_best_bid_market_maker_id.size = 4

-- Display: Finra Best Bid Market Maker Id
siac_cqs_output_cta_v1_91.finra_best_bid_market_maker_id.display = function(value)
  return "Finra Best Bid Market Maker Id: "..value
end

-- Dissect: Finra Best Bid Market Maker Id
siac_cqs_output_cta_v1_91.finra_best_bid_market_maker_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.finra_best_bid_market_maker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_output_cta_v1_91.finra_best_bid_market_maker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.finra_best_bid_market_maker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Bid Price: Contains the FINRA ADF provided FINRA Best Bid Price that is the FINRA Best
-- Bid (FBBO

siac_cqs_output_cta_v1_91.finra_best_bid_price = {}

-- Size: Finra Best Bid Price
siac_cqs_output_cta_v1_91.finra_best_bid_price.size = 8

-- Parse: Finra Best Bid Price
siac_cqs_output_cta_v1_91.finra_best_bid_price.parse = TvbRange.uint64

-- Display: Finra Best Bid Price
siac_cqs_output_cta_v1_91.finra_best_bid_price.display = function(value)
  return "Finra Best Bid Price: "..value
end

-- Translate: Finra Best Bid Price
siac_cqs_output_cta_v1_91.finra_best_bid_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Finra Best Bid Price
siac_cqs_output_cta_v1_91.finra_best_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.finra_best_bid_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v1_91.finra_best_bid_price.parse(range)
  local value = siac_cqs_output_cta_v1_91.finra_best_bid_price.translate(raw)
  local display = siac_cqs_output_cta_v1_91.finra_best_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.finra_best_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Bid Quote Condition: Contains the FINRA ADF provided FINRA Best Bid Price that is the
-- FINRA Best Bid (FBBO

siac_cqs_output_cta_v1_91.finra_best_bid_quote_condition = {}

-- Size: Finra Best Bid Quote Condition
siac_cqs_output_cta_v1_91.finra_best_bid_quote_condition.size = 1

-- Parse: Finra Best Bid Quote Condition
siac_cqs_output_cta_v1_91.finra_best_bid_quote_condition.parse = TvbRange.string

-- Display: Finra Best Bid Quote Condition
siac_cqs_output_cta_v1_91.finra_best_bid_quote_condition.display = function(value)
  return "Finra Best Bid Quote Condition: "..value
end

-- Dissect: Finra Best Bid Quote Condition
siac_cqs_output_cta_v1_91.finra_best_bid_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.finra_best_bid_quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.finra_best_bid_quote_condition.parse(range)
  local display = siac_cqs_output_cta_v1_91.finra_best_bid_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.finra_best_bid_quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Bid Size: Contains the FINRA ADF provided FINRA Best Bid Size associated with the
-- FINRA Best Bid Price that had the FINRA Best Bid

siac_cqs_output_cta_v1_91.finra_best_bid_size = {}

-- Size: Finra Best Bid Size
siac_cqs_output_cta_v1_91.finra_best_bid_size.size = 4

-- Parse: Finra Best Bid Size
siac_cqs_output_cta_v1_91.finra_best_bid_size.parse = TvbRange.uint

-- Display: Finra Best Bid Size
siac_cqs_output_cta_v1_91.finra_best_bid_size.display = function(value)
  return "Finra Best Bid Size: "..value
end

-- Dissect: Finra Best Bid Size
siac_cqs_output_cta_v1_91.finra_best_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.finra_best_bid_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.finra_best_bid_size.parse(range)
  local display = siac_cqs_output_cta_v1_91.finra_best_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.finra_best_bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Offer Market Maker Id: Contains the FINRA ADF provided FINRA Best Offer Market Maker
-- identifier of the Market Maker that had the FINRA Best Offer

siac_cqs_output_cta_v1_91.finra_best_offer_market_maker_id = {}

-- Size: Finra Best Offer Market Maker Id
siac_cqs_output_cta_v1_91.finra_best_offer_market_maker_id.size = 4

-- Display: Finra Best Offer Market Maker Id
siac_cqs_output_cta_v1_91.finra_best_offer_market_maker_id.display = function(value)
  return "Finra Best Offer Market Maker Id: "..value
end

-- Dissect: Finra Best Offer Market Maker Id
siac_cqs_output_cta_v1_91.finra_best_offer_market_maker_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.finra_best_offer_market_maker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_output_cta_v1_91.finra_best_offer_market_maker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.finra_best_offer_market_maker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Offer Price: Contains the FINRAADF provided Best FINRA Offer Price that is the FINRA
-- Best Offer

siac_cqs_output_cta_v1_91.finra_best_offer_price = {}

-- Size: Finra Best Offer Price
siac_cqs_output_cta_v1_91.finra_best_offer_price.size = 8

-- Parse: Finra Best Offer Price
siac_cqs_output_cta_v1_91.finra_best_offer_price.parse = TvbRange.uint64

-- Display: Finra Best Offer Price
siac_cqs_output_cta_v1_91.finra_best_offer_price.display = function(value)
  return "Finra Best Offer Price: "..value
end

-- Translate: Finra Best Offer Price
siac_cqs_output_cta_v1_91.finra_best_offer_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Finra Best Offer Price
siac_cqs_output_cta_v1_91.finra_best_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.finra_best_offer_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v1_91.finra_best_offer_price.parse(range)
  local value = siac_cqs_output_cta_v1_91.finra_best_offer_price.translate(raw)
  local display = siac_cqs_output_cta_v1_91.finra_best_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.finra_best_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Offer Quote Condition: Contains the FINRA ADF provided FINRA Best Offer Quote
-- Condition associated with the Best FINRA Offer Price that had the FINRA Best Offer

siac_cqs_output_cta_v1_91.finra_best_offer_quote_condition = {}

-- Size: Finra Best Offer Quote Condition
siac_cqs_output_cta_v1_91.finra_best_offer_quote_condition.size = 1

-- Parse: Finra Best Offer Quote Condition
siac_cqs_output_cta_v1_91.finra_best_offer_quote_condition.parse = TvbRange.string

-- Display: Finra Best Offer Quote Condition
siac_cqs_output_cta_v1_91.finra_best_offer_quote_condition.display = function(value)
  return "Finra Best Offer Quote Condition: "..value
end

-- Dissect: Finra Best Offer Quote Condition
siac_cqs_output_cta_v1_91.finra_best_offer_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.finra_best_offer_quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.finra_best_offer_quote_condition.parse(range)
  local display = siac_cqs_output_cta_v1_91.finra_best_offer_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.finra_best_offer_quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Offer Size: Contains the FINRA ADF provided FINRA Best Offer Size associated with the
-- FINRA Best Offer Price that had the FINRA Best Offer

siac_cqs_output_cta_v1_91.finra_best_offer_size = {}

-- Size: Finra Best Offer Size
siac_cqs_output_cta_v1_91.finra_best_offer_size.size = 4

-- Parse: Finra Best Offer Size
siac_cqs_output_cta_v1_91.finra_best_offer_size.parse = TvbRange.uint

-- Display: Finra Best Offer Size
siac_cqs_output_cta_v1_91.finra_best_offer_size.display = function(value)
  return "Finra Best Offer Size: "..value
end

-- Dissect: Finra Best Offer Size
siac_cqs_output_cta_v1_91.finra_best_offer_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.finra_best_offer_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.finra_best_offer_size.parse(range)
  local display = siac_cqs_output_cta_v1_91.finra_best_offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.finra_best_offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Market Maker Id: Contains the FINRA Market Maker ID of the quoting participant on FINRA's
-- Alternative Display Facility (ADF) or the FINRA ADF Identifier

siac_cqs_output_cta_v1_91.finra_market_maker_id = {}

-- Size: Finra Market Maker Id
siac_cqs_output_cta_v1_91.finra_market_maker_id.size = 4

-- Display: Finra Market Maker Id
siac_cqs_output_cta_v1_91.finra_market_maker_id.display = function(value)
  return "Finra Market Maker Id: "..value
end

-- Dissect: Finra Market Maker Id
siac_cqs_output_cta_v1_91.finra_market_maker_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.finra_market_maker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_output_cta_v1_91.finra_market_maker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.finra_market_maker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Future: Field is reserved for future use.

siac_cqs_output_cta_v1_91.future = {}

-- Size: Future
siac_cqs_output_cta_v1_91.future.size = 1

-- Parse: Future
siac_cqs_output_cta_v1_91.future.parse = TvbRange.string

-- Display: Future
siac_cqs_output_cta_v1_91.future.display = function(value)
  return "Future: "..value
end

-- Dissect: Future
siac_cqs_output_cta_v1_91.future.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.future.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.future.parse(range)
  local display = siac_cqs_output_cta_v1_91.future.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.future, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Type: Identifies the instrument type relevant to the quote

siac_cqs_output_cta_v1_91.instrument_type = {}

-- Size: Instrument Type
siac_cqs_output_cta_v1_91.instrument_type.size = 1

-- Parse: Instrument Type
siac_cqs_output_cta_v1_91.instrument_type.parse = TvbRange.string

-- Display: Instrument Type
siac_cqs_output_cta_v1_91.instrument_type.labels = {
  ["0"] = "Instrument Type: Cta Eligible Equity (0)",
  ["1"] = "Instrument Type: Local Issue (1)",
  ["2"] = "Instrument Type: Corporate Bond (2)",
  ["3"] = "Instrument Type: Government Bond (3)",
}

siac_cqs_output_cta_v1_91.instrument_type.display = function(value)
  return siac_cqs_output_cta_v1_91.instrument_type.labels[value] or "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
siac_cqs_output_cta_v1_91.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.instrument_type.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.instrument_type.parse(range)
  local display = siac_cqs_output_cta_v1_91.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.instrument_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luld Indicator: Indicates the affect the Quote has on the Limit Up-Limit Down Price Band range.

siac_cqs_output_cta_v1_91.luld_indicator = {}

-- Size: Luld Indicator
siac_cqs_output_cta_v1_91.luld_indicator.size = 1

-- Parse: Luld Indicator
siac_cqs_output_cta_v1_91.luld_indicator.parse = TvbRange.string

-- Display: Luld Indicator
siac_cqs_output_cta_v1_91.luld_indicator.display = function(value)
  if value == " " then
    return "Luld Indicator: Limit Up Limit Down Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Luld Indicator: Bid Is Non Executable (A)"
  end
  if value == "B" then
    return "Luld Indicator: Offer Is Non Executable (B)"
  end

  return "Luld Indicator: Unknown("..value..")"
end

-- Dissect: Luld Indicator
siac_cqs_output_cta_v1_91.luld_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.luld_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.luld_indicator.parse(range)
  local display = siac_cqs_output_cta_v1_91.luld_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.luld_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Condition: Identifies the market condition of a quote for a security.

siac_cqs_output_cta_v1_91.market_condition = {}

-- Size: Market Condition
siac_cqs_output_cta_v1_91.market_condition.size = 1

-- Parse: Market Condition
siac_cqs_output_cta_v1_91.market_condition.parse = TvbRange.string

-- Display: Market Condition
siac_cqs_output_cta_v1_91.market_condition.display = function(value)
  if value == " " then
    return "Market Condition: Normal Auction Market (<whitespace>)"
  end
  if value == "A" then
    return "Market Condition: Crossed Market (A)"
  end
  if value == "B" then
    return "Market Condition: Locked Market (B)"
  end

  return "Market Condition: Unknown("..value..")"
end

-- Dissect: Market Condition
siac_cqs_output_cta_v1_91.market_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.market_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.market_condition.parse(range)
  local display = siac_cqs_output_cta_v1_91.market_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.market_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Status Message Type

siac_cqs_output_cta_v1_91.market_status_message_type = {}

-- Size: Market Status Message Type
siac_cqs_output_cta_v1_91.market_status_message_type.size = 1

-- Parse: Market Status Message Type
siac_cqs_output_cta_v1_91.market_status_message_type.parse = TvbRange.string

-- Display: Market Status Message Type
siac_cqs_output_cta_v1_91.market_status_message_type.labels = {
  ["K"] = "Market Status Message Type: Market Wide Circuit Breaker Decline Level Status Message (K)",
  ["L"] = "Market Status Message Type: Market Wide Circuit Breaker Status Message (L)",
}

siac_cqs_output_cta_v1_91.market_status_message_type.display = function(value)
  return siac_cqs_output_cta_v1_91.market_status_message_type.labels[value] or "Market Status Message Type: Unknown("..value..")"
end

-- Dissect: Market Status Message Type
siac_cqs_output_cta_v1_91.market_status_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.market_status_message_type.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.market_status_message_type.parse(range)
  local display = siac_cqs_output_cta_v1_91.market_status_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.market_status_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Wide Circuit Breaker Level Indicator: Identifies the threshold level that was breached

siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_level_indicator = {}

-- Size: Market Wide Circuit Breaker Level Indicator
siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_level_indicator.size = 1

-- Parse: Market Wide Circuit Breaker Level Indicator
siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_level_indicator.parse = TvbRange.string

-- Display: Market Wide Circuit Breaker Level Indicator
siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_level_indicator.display = function(value)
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
siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_level_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_level_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_level_indicator.parse(range)
  local display = siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_level_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.market_wide_circuit_breaker_level_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Category: The Message Category represents the message classification

siac_cqs_output_cta_v1_91.message_category = {}

-- Size: Message Category
siac_cqs_output_cta_v1_91.message_category.size = 1

-- Parse: Message Category
siac_cqs_output_cta_v1_91.message_category.parse = TvbRange.string

-- Display: Message Category
siac_cqs_output_cta_v1_91.message_category.labels = {
  ["A"] = "Message Category: Administrative (A)",
  ["C"] = "Message Category: Control (C)",
  ["M"] = "Message Category: Market Status (M)",
  ["Q"] = "Message Category: Quote (Q)",
}

siac_cqs_output_cta_v1_91.message_category.display = function(value)
  return siac_cqs_output_cta_v1_91.message_category.labels[value] or "Message Category: Unknown("..value..")"
end

-- Dissect: Message Category
siac_cqs_output_cta_v1_91.message_category.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.message_category.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.message_category.parse(range)
  local display = siac_cqs_output_cta_v1_91.message_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.message_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Id: The Message ID identifies the individual message within the block beginning with
-- number one

siac_cqs_output_cta_v1_91.message_id = {}

-- Size: Message Id
siac_cqs_output_cta_v1_91.message_id.size = 1

-- Parse: Message Id
siac_cqs_output_cta_v1_91.message_id.parse = TvbRange.uint

-- Display: Message Id
siac_cqs_output_cta_v1_91.message_id.display = function(value)
  return "Message Id: "..value
end

-- Dissect: Message Id
siac_cqs_output_cta_v1_91.message_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.message_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.message_id.parse(range)
  local display = siac_cqs_output_cta_v1_91.message_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.message_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: The Message Length identifies the total message length inclusive of the Message
-- Header and Message Body

siac_cqs_output_cta_v1_91.message_length = {}

-- Size: Message Length
siac_cqs_output_cta_v1_91.message_length.size = 2

-- Parse: Message Length
siac_cqs_output_cta_v1_91.message_length.parse = TvbRange.uint

-- Display: Message Length
siac_cqs_output_cta_v1_91.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
siac_cqs_output_cta_v1_91.message_length.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.message_length.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.message_length.parse(range)
  local display = siac_cqs_output_cta_v1_91.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Messages In Block: The number of messages contained in the transmission block

siac_cqs_output_cta_v1_91.messages_in_block = {}

-- Size: Messages In Block
siac_cqs_output_cta_v1_91.messages_in_block.size = 1

-- Parse: Messages In Block
siac_cqs_output_cta_v1_91.messages_in_block.parse = TvbRange.uint

-- Display: Messages In Block
siac_cqs_output_cta_v1_91.messages_in_block.display = function(value)
  return "Messages In Block: "..value
end

-- Dissect: Messages In Block
siac_cqs_output_cta_v1_91.messages_in_block.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.messages_in_block.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.messages_in_block.parse(range)
  local display = siac_cqs_output_cta_v1_91.messages_in_block.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.messages_in_block, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 1: Identifies the daily established drop level value. Level 1 = 7% of Previous Close
-- S&P 500 Value. Has implied 6 decimal places

siac_cqs_output_cta_v1_91.mwcb_level_1 = {}

-- Size: Mwcb Level 1
siac_cqs_output_cta_v1_91.mwcb_level_1.size = 8

-- Parse: Mwcb Level 1
siac_cqs_output_cta_v1_91.mwcb_level_1.parse = TvbRange.int64

-- Display: Mwcb Level 1
siac_cqs_output_cta_v1_91.mwcb_level_1.display = function(value)
  return "Mwcb Level 1: "..value
end

-- Translate: Mwcb Level 1
siac_cqs_output_cta_v1_91.mwcb_level_1.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mwcb Level 1
siac_cqs_output_cta_v1_91.mwcb_level_1.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.mwcb_level_1.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v1_91.mwcb_level_1.parse(range)
  local value = siac_cqs_output_cta_v1_91.mwcb_level_1.translate(raw)
  local display = siac_cqs_output_cta_v1_91.mwcb_level_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.mwcb_level_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 2: Identifies the daily established drop level value (trigger value) associated with
-- each Decline Level 13%

siac_cqs_output_cta_v1_91.mwcb_level_2 = {}

-- Size: Mwcb Level 2
siac_cqs_output_cta_v1_91.mwcb_level_2.size = 8

-- Parse: Mwcb Level 2
siac_cqs_output_cta_v1_91.mwcb_level_2.parse = TvbRange.int64

-- Display: Mwcb Level 2
siac_cqs_output_cta_v1_91.mwcb_level_2.display = function(value)
  return "Mwcb Level 2: "..value
end

-- Translate: Mwcb Level 2
siac_cqs_output_cta_v1_91.mwcb_level_2.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mwcb Level 2
siac_cqs_output_cta_v1_91.mwcb_level_2.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.mwcb_level_2.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v1_91.mwcb_level_2.parse(range)
  local value = siac_cqs_output_cta_v1_91.mwcb_level_2.translate(raw)
  local display = siac_cqs_output_cta_v1_91.mwcb_level_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.mwcb_level_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 3: Identifies the daily established drop level value (trigger value) associated with
-- each Decline Level 20%

siac_cqs_output_cta_v1_91.mwcb_level_3 = {}

-- Size: Mwcb Level 3
siac_cqs_output_cta_v1_91.mwcb_level_3.size = 8

-- Parse: Mwcb Level 3
siac_cqs_output_cta_v1_91.mwcb_level_3.parse = TvbRange.int64

-- Display: Mwcb Level 3
siac_cqs_output_cta_v1_91.mwcb_level_3.display = function(value)
  return "Mwcb Level 3: "..value
end

-- Translate: Mwcb Level 3
siac_cqs_output_cta_v1_91.mwcb_level_3.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mwcb Level 3
siac_cqs_output_cta_v1_91.mwcb_level_3.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.mwcb_level_3.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v1_91.mwcb_level_3.parse(range)
  local value = siac_cqs_output_cta_v1_91.mwcb_level_3.translate(raw)
  local display = siac_cqs_output_cta_v1_91.mwcb_level_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.mwcb_level_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Nanosecond portion of the time

siac_cqs_output_cta_v1_91.nanoseconds = {}

-- Size: Nanoseconds
siac_cqs_output_cta_v1_91.nanoseconds.size = 4

-- Parse: Nanoseconds
siac_cqs_output_cta_v1_91.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
siac_cqs_output_cta_v1_91.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
siac_cqs_output_cta_v1_91.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.nanoseconds.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.nanoseconds.parse(range)
  local display = siac_cqs_output_cta_v1_91.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Bbo Indicator: Indicates the affect the new quote has on the National BBO.

siac_cqs_output_cta_v1_91.national_bbo_indicator = {}

-- Size: National Bbo Indicator
siac_cqs_output_cta_v1_91.national_bbo_indicator.size = 1

-- Parse: National Bbo Indicator
siac_cqs_output_cta_v1_91.national_bbo_indicator.parse = TvbRange.string

-- Display: National Bbo Indicator
siac_cqs_output_cta_v1_91.national_bbo_indicator.display = function(value)
  if value == " " then
    return "National Bbo Indicator: Not Included (<whitespace>)"
  end
  if value == "A" then
    return "National Bbo Indicator: No Best Bid Change Or Best Offer Change (A)"
  end
  if value == "B" then
    return "National Bbo Indicator: No Best Bid Change Quote Contains Best Offer (B)"
  end
  if value == "C" then
    return "National Bbo Indicator: No Best Bid Change Best Offer Short Appendage (C)"
  end
  if value == "D" then
    return "National Bbo Indicator: No Best Bid Change Best Offer Long Appendage (D)"
  end
  if value == "E" then
    return "National Bbo Indicator: No Best Bid Change No Best Offer (E)"
  end
  if value == "F" then
    return "National Bbo Indicator: Quote Contains Best Bid No Best Offer Change (F)"
  end
  if value == "G" then
    return "National Bbo Indicator: Quote Contains Best Bid Quote Contains Best Offer (G)"
  end
  if value == "H" then
    return "National Bbo Indicator: Quote Contains Best Bid Best Offer Short Appendage (H)"
  end
  if value == "I" then
    return "National Bbo Indicator: Quote Contains Best Bid Best Offer Long Appendage (I)"
  end
  if value == "J" then
    return "National Bbo Indicator: Quote Contains Best Bid No Best Offer (J)"
  end
  if value == "K" then
    return "National Bbo Indicator: No Best Bid No Best Offer Change (K)"
  end
  if value == "L" then
    return "National Bbo Indicator: No Best Bid Quote Contains Best Offer (L)"
  end
  if value == "M" then
    return "National Bbo Indicator: No Best Bid Best Offer Short Appendage (M)"
  end
  if value == "N" then
    return "National Bbo Indicator: No Best Bid Best Offer Long Appendage (N)"
  end
  if value == "O" then
    return "National Bbo Indicator: No Best Bid No Best Offer (O)"
  end
  if value == "P" then
    return "National Bbo Indicator: Best Bid Short Appendage No Best Offer Change (P)"
  end
  if value == "Q" then
    return "National Bbo Indicator: Best Bid Long Appendage No Best Offer Change (Q)"
  end
  if value == "R" then
    return "National Bbo Indicator: Best Bid Short Appendage Quote Contains Best Offer (R)"
  end
  if value == "S" then
    return "National Bbo Indicator: Best Bid Long Appendage Quote Contains Best Offer (S)"
  end
  if value == "T" then
    return "National Bbo Indicator: Best Bid Short Appendage Best Offer Short Appendage (T)"
  end
  if value == "U" then
    return "National Bbo Indicator: Best Bid Long Appendage Best Offer Long Appendage (U)"
  end
  if value == "V" then
    return "National Bbo Indicator: Best Bid Short Appendage No Best Offer (V)"
  end
  if value == "W" then
    return "National Bbo Indicator: Best Bid Long Appendage No Best Offer (W)"
  end

  return "National Bbo Indicator: Unknown("..value..")"
end

-- Dissect: National Bbo Indicator
siac_cqs_output_cta_v1_91.national_bbo_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.national_bbo_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.national_bbo_indicator.parse(range)
  local display = siac_cqs_output_cta_v1_91.national_bbo_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.national_bbo_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Bbo Luld Indicator: Indicates the affect that the Limit Up-Limit Down Price Band changes
-- have on the National Best Bid and National Best Offer

siac_cqs_output_cta_v1_91.national_bbo_luld_indicator = {}

-- Size: National Bbo Luld Indicator
siac_cqs_output_cta_v1_91.national_bbo_luld_indicator.size = 1

-- Parse: National Bbo Luld Indicator
siac_cqs_output_cta_v1_91.national_bbo_luld_indicator.parse = TvbRange.string

-- Display: National Bbo Luld Indicator
siac_cqs_output_cta_v1_91.national_bbo_luld_indicator.display = function(value)
  if value == " " then
    return "National Bbo Luld Indicator: Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "National Bbo Luld Indicator: National Best Bid And Or National Best Offer Are Executable (A)"
  end
  if value == "B" then
    return "National Bbo Luld Indicator: National Best Bid Below Lower Limit Price Band And Is Non Executable (B)"
  end
  if value == "C" then
    return "National Bbo Luld Indicator: National Best Offer Above Upper Limit Price Band And Is Non Executable (C)"
  end
  if value == "D" then
    return "National Bbo Luld Indicator: National Best Bid Below Lower Limit Price Band And National Best Offer Above Upper Limit Price Band Both Are Non Executable (D)"
  end
  if value == "E" then
    return "National Bbo Luld Indicator: National Best Bid Equals Upper Limit Price Band And Is In Limit State (E)"
  end
  if value == "F" then
    return "National Bbo Luld Indicator: National Best Offer Equals Lower Limit Price Band And Is In Limit State (F)"
  end
  if value == "G" then
    return "National Bbo Luld Indicator: National Best Bid Equals Upper Limit Price Band And Is In Limit State And National Best Offer Above Upper Limit Price Band And Is Non Executable (G)"
  end
  if value == "H" then
    return "National Bbo Luld Indicator: National Best Bid Below Lower Limit Price Band And Is Non Executable And National Best Offer Equals Lower Limit Price Band And Is In Limit State (H)"
  end
  if value == "I" then
    return "National Bbo Luld Indicator: National Best Bid Equals Upper Limit Price Band And National Best Offer Equals Lower Limit Price Band (I)"
  end

  return "National Bbo Luld Indicator: Unknown("..value..")"
end

-- Dissect: National Bbo Luld Indicator
siac_cqs_output_cta_v1_91.national_bbo_luld_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.national_bbo_luld_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.national_bbo_luld_indicator.parse(range)
  local display = siac_cqs_output_cta_v1_91.national_bbo_luld_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.national_bbo_luld_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Extensions: Identifies the number of manual or automatic extensions the applicable
-- auction has received

siac_cqs_output_cta_v1_91.number_of_extensions = {}

-- Size: Number Of Extensions
siac_cqs_output_cta_v1_91.number_of_extensions.size = 1

-- Parse: Number Of Extensions
siac_cqs_output_cta_v1_91.number_of_extensions.parse = TvbRange.uint

-- Display: Number Of Extensions
siac_cqs_output_cta_v1_91.number_of_extensions.display = function(value)
  return "Number Of Extensions: "..value
end

-- Dissect: Number Of Extensions
siac_cqs_output_cta_v1_91.number_of_extensions.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.number_of_extensions.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.number_of_extensions.parse(range)
  local display = siac_cqs_output_cta_v1_91.number_of_extensions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.number_of_extensions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price Long: Represents the lowest price acceptable to a prospective seller at a particular
-- time for a security

siac_cqs_output_cta_v1_91.offer_price_long = {}

-- Size: Offer Price Long
siac_cqs_output_cta_v1_91.offer_price_long.size = 8

-- Parse: Offer Price Long
siac_cqs_output_cta_v1_91.offer_price_long.parse = TvbRange.uint64

-- Display: Offer Price Long
siac_cqs_output_cta_v1_91.offer_price_long.display = function(value)
  return "Offer Price Long: "..value
end

-- Translate: Offer Price Long
siac_cqs_output_cta_v1_91.offer_price_long.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Offer Price Long
siac_cqs_output_cta_v1_91.offer_price_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.offer_price_long.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v1_91.offer_price_long.parse(range)
  local value = siac_cqs_output_cta_v1_91.offer_price_long.translate(raw)
  local display = siac_cqs_output_cta_v1_91.offer_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.offer_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price Short: Represents the lowest price acceptable to a prospective seller at a particular
-- time for a security

siac_cqs_output_cta_v1_91.offer_price_short = {}

-- Size: Offer Price Short
siac_cqs_output_cta_v1_91.offer_price_short.size = 2

-- Parse: Offer Price Short
siac_cqs_output_cta_v1_91.offer_price_short.parse = TvbRange.uint

-- Display: Offer Price Short
siac_cqs_output_cta_v1_91.offer_price_short.display = function(value)
  return "Offer Price Short: "..value
end

-- Translate: Offer Price Short
siac_cqs_output_cta_v1_91.offer_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Offer Price Short
siac_cqs_output_cta_v1_91.offer_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.offer_price_short.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v1_91.offer_price_short.parse(range)
  local value = siac_cqs_output_cta_v1_91.offer_price_short.translate(raw)
  local display = siac_cqs_output_cta_v1_91.offer_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.offer_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price Upper Limit Price Band: represents the upper price band value for a security.

siac_cqs_output_cta_v1_91.offer_price_upper_limit_price_band = {}

-- Size: Offer Price Upper Limit Price Band
siac_cqs_output_cta_v1_91.offer_price_upper_limit_price_band.size = 8

-- Parse: Offer Price Upper Limit Price Band
siac_cqs_output_cta_v1_91.offer_price_upper_limit_price_band.parse = TvbRange.uint64

-- Display: Offer Price Upper Limit Price Band
siac_cqs_output_cta_v1_91.offer_price_upper_limit_price_band.display = function(value)
  return "Offer Price Upper Limit Price Band: "..value
end

-- Translate: Offer Price Upper Limit Price Band
siac_cqs_output_cta_v1_91.offer_price_upper_limit_price_band.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Offer Price Upper Limit Price Band
siac_cqs_output_cta_v1_91.offer_price_upper_limit_price_band.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.offer_price_upper_limit_price_band.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v1_91.offer_price_upper_limit_price_band.parse(range)
  local value = siac_cqs_output_cta_v1_91.offer_price_upper_limit_price_band.translate(raw)
  local display = siac_cqs_output_cta_v1_91.offer_price_upper_limit_price_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.offer_price_upper_limit_price_band, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size Long: The Offer Size identifies the number of round-lots, for a security

siac_cqs_output_cta_v1_91.offer_size_long = {}

-- Size: Offer Size Long
siac_cqs_output_cta_v1_91.offer_size_long.size = 4

-- Parse: Offer Size Long
siac_cqs_output_cta_v1_91.offer_size_long.parse = TvbRange.uint

-- Display: Offer Size Long
siac_cqs_output_cta_v1_91.offer_size_long.display = function(value)
  return "Offer Size Long: "..value
end

-- Dissect: Offer Size Long
siac_cqs_output_cta_v1_91.offer_size_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.offer_size_long.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.offer_size_long.parse(range)
  local display = siac_cqs_output_cta_v1_91.offer_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.offer_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size Short: The Offer Size identifies the number of round-lots, for a security

siac_cqs_output_cta_v1_91.offer_size_short = {}

-- Size: Offer Size Short
siac_cqs_output_cta_v1_91.offer_size_short.size = 2

-- Parse: Offer Size Short
siac_cqs_output_cta_v1_91.offer_size_short.parse = TvbRange.uint

-- Display: Offer Size Short
siac_cqs_output_cta_v1_91.offer_size_short.display = function(value)
  return "Offer Size Short: "..value
end

-- Dissect: Offer Size Short
siac_cqs_output_cta_v1_91.offer_size_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.offer_size_short.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.offer_size_short.parse(range)
  local display = siac_cqs_output_cta_v1_91.offer_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.offer_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Participant or Processor that generated the message

siac_cqs_output_cta_v1_91.participant_id = {}

-- Size: Participant Id
siac_cqs_output_cta_v1_91.participant_id.size = 1

-- Parse: Participant Id
siac_cqs_output_cta_v1_91.participant_id.parse = TvbRange.string

-- Display: Participant Id
siac_cqs_output_cta_v1_91.participant_id.labels = {
  ["A"] = "Participant Id: Nyse American (A)",
  ["B"] = "Participant Id: Nasdaq Bx (B)",
  ["C"] = "Participant Id: Nyse National (C)",
  ["D"] = "Participant Id: Finra Adf (D)",
  ["I"] = "Participant Id: Ise (I)",
  ["J"] = "Participant Id: Cboe Edga (J)",
  ["K"] = "Participant Id: Cboe Edgx (K)",
  ["L"] = "Participant Id: Ltse (L)",
  ["M"] = "Participant Id: Nyse Chicago (M)",
  ["N"] = "Participant Id: Nyse (N)",
  ["P"] = "Participant Id: Nyse Arca (P)",
  ["S"] = "Participant Id: Cqs (S)",
  ["T"] = "Participant Id: Nasdaq (T)",
  ["V"] = "Participant Id: Iex (V)",
  ["W"] = "Participant Id: Cbsx (W)",
  ["X"] = "Participant Id: Nasdaq Psx (X)",
  ["Y"] = "Participant Id: Cboe Byx (Y)",
  ["Z"] = "Participant Id: Cboe Bzx (Z)",
}

siac_cqs_output_cta_v1_91.participant_id.display = function(value)
  return siac_cqs_output_cta_v1_91.participant_id.labels[value] or "Participant Id: Unknown("..value..")"
end

-- Dissect: Participant Id
siac_cqs_output_cta_v1_91.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.participant_id.parse(range)
  local display = siac_cqs_output_cta_v1_91.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Reference Number: Participant Reference Number is a pass-thru of the inbound
-- Participant Reference number assigned to a transaction

siac_cqs_output_cta_v1_91.participant_reference_number = {}

-- Size: Participant Reference Number
siac_cqs_output_cta_v1_91.participant_reference_number.size = 8

-- Parse: Participant Reference Number
siac_cqs_output_cta_v1_91.participant_reference_number.parse = TvbRange.int64

-- Display: Participant Reference Number
siac_cqs_output_cta_v1_91.participant_reference_number.display = function(value)
  return "Participant Reference Number: "..value
end

-- Dissect: Participant Reference Number
siac_cqs_output_cta_v1_91.participant_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.participant_reference_number.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.participant_reference_number.parse(range)
  local display = siac_cqs_output_cta_v1_91.participant_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.participant_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Listing Market Participant Id: Identifies the Primary Listing Market for a security

siac_cqs_output_cta_v1_91.primary_listing_market_participant_id = {}

-- Size: Primary Listing Market Participant Id
siac_cqs_output_cta_v1_91.primary_listing_market_participant_id.size = 1

-- Parse: Primary Listing Market Participant Id
siac_cqs_output_cta_v1_91.primary_listing_market_participant_id.parse = TvbRange.string

-- Display: Primary Listing Market Participant Id
siac_cqs_output_cta_v1_91.primary_listing_market_participant_id.display = function(value)
  if value == " " then
    return "Primary Listing Market Participant Id: Primary Listing Market Participant Id Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Primary Listing Market Participant Id: Nyse American (A)"
  end
  if value == "B" then
    return "Primary Listing Market Participant Id: Nasdaq Omx Bx (B)"
  end
  if value == "C" then
    return "Primary Listing Market Participant Id: Nyse National (C)"
  end
  if value == "D" then
    return "Primary Listing Market Participant Id: Finra Adf (D)"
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
  if value == "M" then
    return "Primary Listing Market Participant Id: Nyse Chicago (M)"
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
siac_cqs_output_cta_v1_91.primary_listing_market_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.primary_listing_market_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.primary_listing_market_participant_id.parse(range)
  local display = siac_cqs_output_cta_v1_91.primary_listing_market_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.primary_listing_market_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Condition: Denotes a particular condition applicable to the quote.

siac_cqs_output_cta_v1_91.quote_condition = {}

-- Size: Quote Condition
siac_cqs_output_cta_v1_91.quote_condition.size = 1

-- Parse: Quote Condition
siac_cqs_output_cta_v1_91.quote_condition.parse = TvbRange.string

-- Display: Quote Condition
siac_cqs_output_cta_v1_91.quote_condition.display = function(value)
  if value == " " then
    return "Quote Condition: Quote Condition Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Quote Condition: Slow Quote On Offer Side (A)"
  end
  if value == "B" then
    return "Quote Condition: Slow Quote On Bid Side (B)"
  end
  if value == "C" then
    return "Quote Condition: Closing (C)"
  end
  if value == "E" then
    return "Quote Condition: Slow Quote Due To Lrp Or Gap Quote On The Bid Side (E)"
  end
  if value == "F" then
    return "Quote Condition: Slow Quote Due To Lrp Or Gap Quote On The Offer Side (F)"
  end
  if value == "H" then
    return "Quote Condition: Slow Quote On The Bid And Offer Sides (H)"
  end
  if value == "L" then
    return "Quote Condition: Closed Market Maker (L)"
  end
  if value == "N" then
    return "Quote Condition: Non Firm Quote (N)"
  end
  if value == "O" then
    return "Quote Condition: Opening Quote (O)"
  end
  if value == "R" then
    return "Quote Condition: Regular Finra Open (R)"
  end
  if value == "U" then
    return "Quote Condition: Slow Quote Due To Liquidity Replenishment Point Or Gap Quote On Both The Bid And Offer Sides (U)"
  end
  if value == "W" then
    return "Quote Condition: Slow Quote Due To Set Slow List On Both The Bid And Offer Sides (W)"
  end
  if value == "4" then
    return "Quote Condition: On Demand Intra Day Auction (4)"
  end

  return "Quote Condition: Unknown("..value..")"
end

-- Dissect: Quote Condition
siac_cqs_output_cta_v1_91.quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.quote_condition.parse(range)
  local display = siac_cqs_output_cta_v1_91.quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Message Type

siac_cqs_output_cta_v1_91.quote_message_type = {}

-- Size: Quote Message Type
siac_cqs_output_cta_v1_91.quote_message_type.size = 1

-- Parse: Quote Message Type
siac_cqs_output_cta_v1_91.quote_message_type.parse = TvbRange.string

-- Display: Quote Message Type
siac_cqs_output_cta_v1_91.quote_message_type.labels = {
  ["A"] = "Quote Message Type: Auction Status Message (A)",
  ["L"] = "Quote Message Type: Long Quote Message (L)",
  ["Q"] = "Quote Message Type: Short Quote Message (Q)",
  ["S"] = "Quote Message Type: Special Long Quote Message (S)",
}

siac_cqs_output_cta_v1_91.quote_message_type.display = function(value)
  return siac_cqs_output_cta_v1_91.quote_message_type.labels[value] or "Quote Message Type: Unknown("..value..")"
end

-- Dissect: Quote Message Type
siac_cqs_output_cta_v1_91.quote_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.quote_message_type.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.quote_message_type.parse(range)
  local display = siac_cqs_output_cta_v1_91.quote_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.quote_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved: Field is reserved for future use.

siac_cqs_output_cta_v1_91.reserved = {}

-- Size: Reserved
siac_cqs_output_cta_v1_91.reserved.size = 1

-- Parse: Reserved
siac_cqs_output_cta_v1_91.reserved.parse = TvbRange.bytes

-- Display: Reserved
siac_cqs_output_cta_v1_91.reserved.display = function(value)
  return "Reserved: "..value
end

-- Dissect: Reserved
siac_cqs_output_cta_v1_91.reserved.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.reserved.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.reserved.parse(range):tohex(false, " ")
  local display = siac_cqs_output_cta_v1_91.reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.reserved, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Retail Interest Indicator: When Retail Price Improvement (RPI) interest is priced better than the
-- Protected Best Bid or Offer (PBBO) by a minimum of $0.001, an indication of interest on the Bid,
-- Offer, or both the Bid and Offer will identify that interest will be eligible to interact with
-- incoming Retail Order interest.

siac_cqs_output_cta_v1_91.retail_interest_indicator = {}

-- Size: Retail Interest Indicator
siac_cqs_output_cta_v1_91.retail_interest_indicator.size = 1

-- Parse: Retail Interest Indicator
siac_cqs_output_cta_v1_91.retail_interest_indicator.parse = TvbRange.string

-- Display: Retail Interest Indicator
siac_cqs_output_cta_v1_91.retail_interest_indicator.display = function(value)
  if value == " " then
    return "Retail Interest Indicator: Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Retail Interest Indicator: Retail Interest On Bid Quote (A)"
  end
  if value == "B" then
    return "Retail Interest Indicator: Retail Interest On Offer Quote (B)"
  end
  if value == "C" then
    return "Retail Interest Indicator: Retail Interest On Both The Bid And Offer Quotes (C)"
  end

  return "Retail Interest Indicator: Unknown("..value..")"
end

-- Dissect: Retail Interest Indicator
siac_cqs_output_cta_v1_91.retail_interest_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.retail_interest_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.retail_interest_indicator.parse(range)
  local display = siac_cqs_output_cta_v1_91.retail_interest_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.retail_interest_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Retransmission Indicator: Indicates an original message or a retransmitted block

siac_cqs_output_cta_v1_91.retransmission_indicator = {}

-- Size: Retransmission Indicator
siac_cqs_output_cta_v1_91.retransmission_indicator.size = 1

-- Parse: Retransmission Indicator
siac_cqs_output_cta_v1_91.retransmission_indicator.parse = TvbRange.string

-- Display: Retransmission Indicator
siac_cqs_output_cta_v1_91.retransmission_indicator.labels = {
  ["O"] = "Retransmission Indicator: Original (O)",
  ["V"] = "Retransmission Indicator: Retransmitted (V)",
}

siac_cqs_output_cta_v1_91.retransmission_indicator.display = function(value)
  return siac_cqs_output_cta_v1_91.retransmission_indicator.labels[value] or "Retransmission Indicator: Unknown("..value..")"
end

-- Dissect: Retransmission Indicator
siac_cqs_output_cta_v1_91.retransmission_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.retransmission_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.retransmission_indicator.parse(range)
  local display = siac_cqs_output_cta_v1_91.retransmission_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.retransmission_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: contains the number of seconds from Epoch 1/1/1970, 00:00:00 UTC

siac_cqs_output_cta_v1_91.seconds = {}

-- Size: Seconds
siac_cqs_output_cta_v1_91.seconds.size = 4

-- Parse: Seconds
siac_cqs_output_cta_v1_91.seconds.parse = TvbRange.uint

-- Dissect: Seconds
siac_cqs_output_cta_v1_91.seconds.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.seconds.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_siac_cqs_output_cta_v1_91.fields.seconds
  if siac_cqs_output_cta_v1_91.timestamp_format == 3 then field = omi_siac_cqs_output_cta_v1_91.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Security Status Indicator: The Security Status Indicator field is used to report trading
-- suspensions in a security, price indications, trading range indications, LULD Price Bands and
-- Market Wide Circuit Breaker activity

siac_cqs_output_cta_v1_91.security_status_indicator = {}

-- Size: Security Status Indicator
siac_cqs_output_cta_v1_91.security_status_indicator.size = 1

-- Parse: Security Status Indicator
siac_cqs_output_cta_v1_91.security_status_indicator.parse = TvbRange.string

-- Display: Security Status Indicator
siac_cqs_output_cta_v1_91.security_status_indicator.display = function(value)
  if value == " " then
    return "Security Status Indicator: Not Applicable (<whitespace>)"
  end
  if value == "D" then
    return "Security Status Indicator: News Dissemination (D)"
  end
  if value == "G" then
    return "Security Status Indicator: Trading Range Indication (G)"
  end
  if value == "I" then
    return "Security Status Indicator: Order Imbalance (I)"
  end
  if value == "M" then
    return "Security Status Indicator: Luld Trading Pause (M)"
  end
  if value == "P" then
    return "Security Status Indicator: News Pending (P)"
  end
  if value == "T" then
    return "Security Status Indicator: Resume (T)"
  end
  if value == "X" then
    return "Security Status Indicator: Operational (X)"
  end
  if value == "Y" then
    return "Security Status Indicator: Sup Penny Trading (Y)"
  end
  if value == "Z" then
    return "Security Status Indicator: No Open No Resume (Z)"
  end
  if value == "0" then
    return "Security Status Indicator: Luld Price Band (0)"
  end
  if value == "1" then
    return "Security Status Indicator: Market Wide Circuit Breaker Level 1 Breached (1)"
  end
  if value == "2" then
    return "Security Status Indicator: Market Wide Circuit Breaker Level 2 Breached (2)"
  end
  if value == "3" then
    return "Security Status Indicator: Market Wide Circuit Breaker Level 3 Breached (3)"
  end
  if value == "9" then
    return "Security Status Indicator: Republished Luld Price Band (9)"
  end

  return "Security Status Indicator: Unknown("..value..")"
end

-- Dissect: Security Status Indicator
siac_cqs_output_cta_v1_91.security_status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.security_status_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.security_status_indicator.parse(range)
  local display = siac_cqs_output_cta_v1_91.security_status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.security_status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol Long: Contains the security symbol

siac_cqs_output_cta_v1_91.security_symbol_long = {}

-- Size: Security Symbol Long
siac_cqs_output_cta_v1_91.security_symbol_long.size = 11

-- Display: Security Symbol Long
siac_cqs_output_cta_v1_91.security_symbol_long.display = function(value)
  return "Security Symbol Long: "..value
end

-- Dissect: Security Symbol Long
siac_cqs_output_cta_v1_91.security_symbol_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.security_symbol_long.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_output_cta_v1_91.security_symbol_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.security_symbol_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol Short: Contains the security symbol

siac_cqs_output_cta_v1_91.security_symbol_short = {}

-- Size: Security Symbol Short
siac_cqs_output_cta_v1_91.security_symbol_short.size = 5

-- Display: Security Symbol Short
siac_cqs_output_cta_v1_91.security_symbol_short.display = function(value)
  return "Security Symbol Short: "..value
end

-- Dissect: Security Symbol Short
siac_cqs_output_cta_v1_91.security_symbol_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.security_symbol_short.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_output_cta_v1_91.security_symbol_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.security_symbol_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Condition: Identifies the settlement condition for a security

siac_cqs_output_cta_v1_91.settlement_condition = {}

-- Size: Settlement Condition
siac_cqs_output_cta_v1_91.settlement_condition.size = 1

-- Parse: Settlement Condition
siac_cqs_output_cta_v1_91.settlement_condition.parse = TvbRange.string

-- Display: Settlement Condition
siac_cqs_output_cta_v1_91.settlement_condition.display = function(value)
  if value == " " then
    return "Settlement Condition: Regular Way Settlement (<whitespace>)"
  end
  if value == "A" then
    return "Settlement Condition: Cash Only Settlement (A)"
  end
  if value == "B" then
    return "Settlement Condition: Next Day Only Settlement (B)"
  end

  return "Settlement Condition: Unknown("..value..")"
end

-- Dissect: Settlement Condition
siac_cqs_output_cta_v1_91.settlement_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.settlement_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.settlement_condition.parse(range)
  local display = siac_cqs_output_cta_v1_91.settlement_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.settlement_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Restriction Indicator: Identifies whether or not a Short Sale Restriction is in effect

siac_cqs_output_cta_v1_91.short_sale_restriction_indicator = {}

-- Size: Short Sale Restriction Indicator
siac_cqs_output_cta_v1_91.short_sale_restriction_indicator.size = 1

-- Parse: Short Sale Restriction Indicator
siac_cqs_output_cta_v1_91.short_sale_restriction_indicator.parse = TvbRange.string

-- Display: Short Sale Restriction Indicator
siac_cqs_output_cta_v1_91.short_sale_restriction_indicator.display = function(value)
  if value == " " then
    return "Short Sale Restriction Indicator: Not In Effect (<whitespace>)"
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
siac_cqs_output_cta_v1_91.short_sale_restriction_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.short_sale_restriction_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.short_sale_restriction_indicator.parse(range)
  local display = siac_cqs_output_cta_v1_91.short_sale_restriction_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.short_sale_restriction_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sip Generated Message Identifier: Identifies CQS as the originator of a message

siac_cqs_output_cta_v1_91.sip_generated_message_identifier = {}

-- Size: Sip Generated Message Identifier
siac_cqs_output_cta_v1_91.sip_generated_message_identifier.size = 1

-- Parse: Sip Generated Message Identifier
siac_cqs_output_cta_v1_91.sip_generated_message_identifier.parse = TvbRange.string

-- Display: Sip Generated Message Identifier
siac_cqs_output_cta_v1_91.sip_generated_message_identifier.display = function(value)
  if value == " " then
    return "Sip Generated Message Identifier: Not Applicable (<whitespace>)"
  end
  if value == "S" then
    return "Sip Generated Message Identifier: Consolidated Quotation System (S)"
  end

  return "Sip Generated Message Identifier: Unknown("..value..")"
end

-- Dissect: Sip Generated Message Identifier
siac_cqs_output_cta_v1_91.sip_generated_message_identifier.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.sip_generated_message_identifier.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.sip_generated_message_identifier.parse(range)
  local display = siac_cqs_output_cta_v1_91.sip_generated_message_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.sip_generated_message_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text: Free form text

siac_cqs_output_cta_v1_91.text = {}

-- Size: Text
siac_cqs_output_cta_v1_91.text.size = 4

-- Display: Text
siac_cqs_output_cta_v1_91.text.display = function(value)
  return "Text: "..value
end

-- Dissect: Text
siac_cqs_output_cta_v1_91.text.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.text.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_output_cta_v1_91.text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Id: The Transaction Id will be populated by CQS and is Reserved for Internal Use only

siac_cqs_output_cta_v1_91.transaction_id = {}

-- Size: Transaction Id
siac_cqs_output_cta_v1_91.transaction_id.size = 4

-- Parse: Transaction Id
siac_cqs_output_cta_v1_91.transaction_id.parse = TvbRange.uint

-- Display: Transaction Id
siac_cqs_output_cta_v1_91.transaction_id.display = function(value)
  return "Transaction Id: "..value
end

-- Dissect: Transaction Id
siac_cqs_output_cta_v1_91.transaction_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.transaction_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.transaction_id.parse(range)
  local display = siac_cqs_output_cta_v1_91.transaction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.transaction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: CQS binary protocol version

siac_cqs_output_cta_v1_91.version = {}

-- Size: Version
siac_cqs_output_cta_v1_91.version.size = 1

-- Parse: Version
siac_cqs_output_cta_v1_91.version.parse = TvbRange.uint

-- Display: Version
siac_cqs_output_cta_v1_91.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
siac_cqs_output_cta_v1_91.version.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v1_91.version.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v1_91.version.parse(range)
  local display = siac_cqs_output_cta_v1_91.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Siac Cqs Output Cta 1.91
-----------------------------------------------------------------------

-- ***********************************************************************
-- National Best Offer Short Appendage

siac_cqs_output_cta_v1_91.national_best_offer_short_appendage = {}

-- Size: National Best Offer Short Appendage
siac_cqs_output_cta_v1_91.national_best_offer_short_appendage.size =
  siac_cqs_output_cta_v1_91.best_offer_participant_id.size + 
  siac_cqs_output_cta_v1_91.best_offer_price_short.size + 
  siac_cqs_output_cta_v1_91.best_offer_size_short.size

-- Display: National Best Offer Short Appendage
siac_cqs_output_cta_v1_91.national_best_offer_short_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: National Best Offer Short Appendage
siac_cqs_output_cta_v1_91.national_best_offer_short_appendage.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Best Offer Participant Id: Char
  index, best_offer_participant_id = siac_cqs_output_cta_v1_91.best_offer_participant_id.dissect(buffer, index, packet, parent)

  -- Best Offer Price Short: Short
  index, best_offer_price_short = siac_cqs_output_cta_v1_91.best_offer_price_short.dissect(buffer, index, packet, parent)

  -- Best Offer Size Short: Short
  index, best_offer_size_short = siac_cqs_output_cta_v1_91.best_offer_size_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: National Best Offer Short Appendage
siac_cqs_output_cta_v1_91.national_best_offer_short_appendage.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.national_best_offer_short_appendage, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.national_best_offer_short_appendage.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.national_best_offer_short_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.national_best_offer_short_appendage.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- National Best Bid Short Appendage

siac_cqs_output_cta_v1_91.national_best_bid_short_appendage = {}

-- Size: National Best Bid Short Appendage
siac_cqs_output_cta_v1_91.national_best_bid_short_appendage.size =
  siac_cqs_output_cta_v1_91.best_bid_participant_id.size + 
  siac_cqs_output_cta_v1_91.best_bid_price_short.size + 
  siac_cqs_output_cta_v1_91.best_bid_size_short.size

-- Display: National Best Bid Short Appendage
siac_cqs_output_cta_v1_91.national_best_bid_short_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: National Best Bid Short Appendage
siac_cqs_output_cta_v1_91.national_best_bid_short_appendage.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Best Bid Participant Id: Char
  index, best_bid_participant_id = siac_cqs_output_cta_v1_91.best_bid_participant_id.dissect(buffer, index, packet, parent)

  -- Best Bid Price Short: Short
  index, best_bid_price_short = siac_cqs_output_cta_v1_91.best_bid_price_short.dissect(buffer, index, packet, parent)

  -- Best Bid Size Short: Short
  index, best_bid_size_short = siac_cqs_output_cta_v1_91.best_bid_size_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: National Best Bid Short Appendage
siac_cqs_output_cta_v1_91.national_best_bid_short_appendage.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.national_best_bid_short_appendage, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.national_best_bid_short_appendage.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.national_best_bid_short_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.national_best_bid_short_appendage.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- National Best Offer Long Appendage

siac_cqs_output_cta_v1_91.national_best_offer_long_appendage = {}

-- Size: National Best Offer Long Appendage
siac_cqs_output_cta_v1_91.national_best_offer_long_appendage.size =
  siac_cqs_output_cta_v1_91.best_offer_participant_id.size + 
  siac_cqs_output_cta_v1_91.best_offer_quote_condition.size + 
  siac_cqs_output_cta_v1_91.best_offer_price_long.size + 
  siac_cqs_output_cta_v1_91.best_offer_size_long.size + 
  siac_cqs_output_cta_v1_91.finra_best_offer_market_maker_id.size

-- Display: National Best Offer Long Appendage
siac_cqs_output_cta_v1_91.national_best_offer_long_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: National Best Offer Long Appendage
siac_cqs_output_cta_v1_91.national_best_offer_long_appendage.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Best Offer Participant Id: Char
  index, best_offer_participant_id = siac_cqs_output_cta_v1_91.best_offer_participant_id.dissect(buffer, index, packet, parent)

  -- Best Offer Quote Condition: Char
  index, best_offer_quote_condition = siac_cqs_output_cta_v1_91.best_offer_quote_condition.dissect(buffer, index, packet, parent)

  -- Best Offer Price Long: Long
  index, best_offer_price_long = siac_cqs_output_cta_v1_91.best_offer_price_long.dissect(buffer, index, packet, parent)

  -- Best Offer Size Long: Integer
  index, best_offer_size_long = siac_cqs_output_cta_v1_91.best_offer_size_long.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Market Maker Id: Char[]
  index, finra_best_offer_market_maker_id = siac_cqs_output_cta_v1_91.finra_best_offer_market_maker_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: National Best Offer Long Appendage
siac_cqs_output_cta_v1_91.national_best_offer_long_appendage.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.national_best_offer_long_appendage, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.national_best_offer_long_appendage.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.national_best_offer_long_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.national_best_offer_long_appendage.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- National Best Bid Long Appendage

siac_cqs_output_cta_v1_91.national_best_bid_long_appendage = {}

-- Size: National Best Bid Long Appendage
siac_cqs_output_cta_v1_91.national_best_bid_long_appendage.size =
  siac_cqs_output_cta_v1_91.best_bid_participant_id.size + 
  siac_cqs_output_cta_v1_91.best_bid_quote_condition.size + 
  siac_cqs_output_cta_v1_91.best_bid_price_long.size + 
  siac_cqs_output_cta_v1_91.best_bid_size_long.size + 
  siac_cqs_output_cta_v1_91.finra_best_bid_market_maker_id.size

-- Display: National Best Bid Long Appendage
siac_cqs_output_cta_v1_91.national_best_bid_long_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: National Best Bid Long Appendage
siac_cqs_output_cta_v1_91.national_best_bid_long_appendage.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Best Bid Participant Id: Char
  index, best_bid_participant_id = siac_cqs_output_cta_v1_91.best_bid_participant_id.dissect(buffer, index, packet, parent)

  -- Best Bid Quote Condition: Char
  index, best_bid_quote_condition = siac_cqs_output_cta_v1_91.best_bid_quote_condition.dissect(buffer, index, packet, parent)

  -- Best Bid Price Long: Long
  index, best_bid_price_long = siac_cqs_output_cta_v1_91.best_bid_price_long.dissect(buffer, index, packet, parent)

  -- Best Bid Size Long: Integer
  index, best_bid_size_long = siac_cqs_output_cta_v1_91.best_bid_size_long.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Market Maker Id: Char[]
  index, finra_best_bid_market_maker_id = siac_cqs_output_cta_v1_91.finra_best_bid_market_maker_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: National Best Bid Long Appendage
siac_cqs_output_cta_v1_91.national_best_bid_long_appendage.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.national_best_bid_long_appendage, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.national_best_bid_long_appendage.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.national_best_bid_long_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.national_best_bid_long_appendage.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Adf Timestamp

siac_cqs_output_cta_v1_91.adf_timestamp = {}

-- Size: Adf Timestamp
siac_cqs_output_cta_v1_91.adf_timestamp.size =
  siac_cqs_output_cta_v1_91.seconds.size + 
  siac_cqs_output_cta_v1_91.nanoseconds.size

-- Display: Adf Timestamp
siac_cqs_output_cta_v1_91.adf_timestamp.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cqs_output_cta_v1_91.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Adf Timestamp
siac_cqs_output_cta_v1_91.adf_timestamp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = siac_cqs_output_cta_v1_91.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = siac_cqs_output_cta_v1_91.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local adf_timestamp = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, adf_timestamp
end

-- Dissect: Adf Timestamp
siac_cqs_output_cta_v1_91.adf_timestamp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cqs_output_cta_v1_91.adf_timestamp.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cqs_output_cta_v1_91.fields.adf_timestamp_utc
    if siac_cqs_output_cta_v1_91.timestamp_format == 2 then field = omi_siac_cqs_output_cta_v1_91.fields.adf_timestamp end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = siac_cqs_output_cta_v1_91.adf_timestamp.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.adf_timestamp.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Participant Timestamp

siac_cqs_output_cta_v1_91.participant_timestamp = {}

-- Size: Participant Timestamp
siac_cqs_output_cta_v1_91.participant_timestamp.size =
  siac_cqs_output_cta_v1_91.seconds.size + 
  siac_cqs_output_cta_v1_91.nanoseconds.size

-- Display: Participant Timestamp
siac_cqs_output_cta_v1_91.participant_timestamp.display = function(packet, parent, value)
  -- Check null value
  if value == nil or value == UInt64(0) then
    return "Not Provided"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cqs_output_cta_v1_91.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Participant Timestamp
siac_cqs_output_cta_v1_91.participant_timestamp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = siac_cqs_output_cta_v1_91.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = siac_cqs_output_cta_v1_91.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local participant_timestamp = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, participant_timestamp
end

-- Dissect: Participant Timestamp
siac_cqs_output_cta_v1_91.participant_timestamp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cqs_output_cta_v1_91.participant_timestamp.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cqs_output_cta_v1_91.fields.participant_timestamp_utc
    if siac_cqs_output_cta_v1_91.timestamp_format == 2 then field = omi_siac_cqs_output_cta_v1_91.fields.participant_timestamp end
    if seconds == 0 and nanoseconds == 0 then
      -- Null: keeps the field's type, reads as its name
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(0, 0))
      parent:set_text("Participant Timestamp: Not Provided")
    else
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    end
    local index = siac_cqs_output_cta_v1_91.participant_timestamp.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.participant_timestamp.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Special Long Quote Message: The Special Quote (FINRA ADF) with FINRA BBO Information message is
-- used only by FINRA to report the FINRA Best Bid and FINRA Best Offer for their Market Makers for
-- Cta eligible Equity, Local Issue or Bond information Makers inclusive of changes to any existing
-- FINRA BBO.

siac_cqs_output_cta_v1_91.special_long_quote_message = {}

-- Calculate size of: Special Long Quote Message
siac_cqs_output_cta_v1_91.special_long_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_output_cta_v1_91.participant_id.size

  index = index + siac_cqs_output_cta_v1_91.participant_timestamp.size

  index = index + siac_cqs_output_cta_v1_91.message_id.size

  index = index + siac_cqs_output_cta_v1_91.transaction_id.size

  index = index + siac_cqs_output_cta_v1_91.participant_reference_number.size

  index = index + siac_cqs_output_cta_v1_91.security_symbol_long.size

  index = index + siac_cqs_output_cta_v1_91.instrument_type.size

  index = index + siac_cqs_output_cta_v1_91.quote_condition.size

  index = index + siac_cqs_output_cta_v1_91.security_status_indicator.size

  index = index + siac_cqs_output_cta_v1_91.bid_price_long.size

  index = index + siac_cqs_output_cta_v1_91.bid_size_long.size

  index = index + siac_cqs_output_cta_v1_91.offer_price_long.size

  index = index + siac_cqs_output_cta_v1_91.offer_size_long.size

  index = index + siac_cqs_output_cta_v1_91.retail_interest_indicator.size

  index = index + siac_cqs_output_cta_v1_91.settlement_condition.size

  index = index + siac_cqs_output_cta_v1_91.market_condition.size

  index = index + siac_cqs_output_cta_v1_91.finra_market_maker_id.size

  index = index + siac_cqs_output_cta_v1_91.finra_best_bid_quote_condition.size

  index = index + siac_cqs_output_cta_v1_91.finra_best_bid_price.size

  index = index + siac_cqs_output_cta_v1_91.finra_best_bid_size.size

  index = index + siac_cqs_output_cta_v1_91.finra_best_bid_market_maker_id.size

  index = index + siac_cqs_output_cta_v1_91.finra_best_offer_quote_condition.size

  index = index + siac_cqs_output_cta_v1_91.finra_best_offer_price.size

  index = index + siac_cqs_output_cta_v1_91.finra_best_offer_size.size

  index = index + siac_cqs_output_cta_v1_91.finra_best_offer_market_maker_id.size

  index = index + siac_cqs_output_cta_v1_91.adf_timestamp.size

  index = index + siac_cqs_output_cta_v1_91.short_sale_restriction_indicator.size

  index = index + siac_cqs_output_cta_v1_91.primary_listing_market_participant_id.size

  index = index + siac_cqs_output_cta_v1_91.financial_status_indicator.size

  index = index + siac_cqs_output_cta_v1_91.sip_generated_message_identifier.size

  index = index + siac_cqs_output_cta_v1_91.finra_bbo_luld_indicator.size

  index = index + siac_cqs_output_cta_v1_91.national_bbo_luld_indicator.size

  index = index + siac_cqs_output_cta_v1_91.national_bbo_indicator.size

  local national_bbo_indicator = buffer(offset + 115, 1):string()

  if national_bbo_indicator == "U" then
    index = index + siac_cqs_output_cta_v1_91.national_best_bid_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 115, 1):string()

  if national_bbo_indicator == "U" then
    index = index + siac_cqs_output_cta_v1_91.national_best_offer_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 115, 1):string()

  if national_bbo_indicator == "T" then
    index = index + siac_cqs_output_cta_v1_91.national_best_bid_short_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 115, 1):string()

  if national_bbo_indicator == "T" then
    index = index + siac_cqs_output_cta_v1_91.national_best_offer_short_appendage.size

  end

  return index
end

-- Display: Special Long Quote Message
siac_cqs_output_cta_v1_91.special_long_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Special Long Quote Message
siac_cqs_output_cta_v1_91.special_long_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v1_91.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Timestamp: Struct of 2 fields
  index, participant_timestamp = siac_cqs_output_cta_v1_91.participant_timestamp.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v1_91.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v1_91.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v1_91.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol Long: Char[]
  index, security_symbol_long = siac_cqs_output_cta_v1_91.security_symbol_long.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cqs_output_cta_v1_91.instrument_type.dissect(buffer, index, packet, parent)

  -- Quote Condition: Char
  index, quote_condition = siac_cqs_output_cta_v1_91.quote_condition.dissect(buffer, index, packet, parent)

  -- Security Status Indicator: Char
  index, security_status_indicator = siac_cqs_output_cta_v1_91.security_status_indicator.dissect(buffer, index, packet, parent)

  -- Bid Price Long: Long
  index, bid_price_long = siac_cqs_output_cta_v1_91.bid_price_long.dissect(buffer, index, packet, parent)

  -- Bid Size Long: Integer
  index, bid_size_long = siac_cqs_output_cta_v1_91.bid_size_long.dissect(buffer, index, packet, parent)

  -- Offer Price Long: Long
  index, offer_price_long = siac_cqs_output_cta_v1_91.offer_price_long.dissect(buffer, index, packet, parent)

  -- Offer Size Long: Integer
  index, offer_size_long = siac_cqs_output_cta_v1_91.offer_size_long.dissect(buffer, index, packet, parent)

  -- Retail Interest Indicator: Char
  index, retail_interest_indicator = siac_cqs_output_cta_v1_91.retail_interest_indicator.dissect(buffer, index, packet, parent)

  -- Settlement Condition: Char
  index, settlement_condition = siac_cqs_output_cta_v1_91.settlement_condition.dissect(buffer, index, packet, parent)

  -- Market Condition: Char
  index, market_condition = siac_cqs_output_cta_v1_91.market_condition.dissect(buffer, index, packet, parent)

  -- Finra Market Maker Id: Char[]
  index, finra_market_maker_id = siac_cqs_output_cta_v1_91.finra_market_maker_id.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Quote Condition: Char
  index, finra_best_bid_quote_condition = siac_cqs_output_cta_v1_91.finra_best_bid_quote_condition.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Price: Long
  index, finra_best_bid_price = siac_cqs_output_cta_v1_91.finra_best_bid_price.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Size: Integer
  index, finra_best_bid_size = siac_cqs_output_cta_v1_91.finra_best_bid_size.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Market Maker Id: Char[]
  index, finra_best_bid_market_maker_id = siac_cqs_output_cta_v1_91.finra_best_bid_market_maker_id.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Quote Condition: Char
  index, finra_best_offer_quote_condition = siac_cqs_output_cta_v1_91.finra_best_offer_quote_condition.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Price: Long
  index, finra_best_offer_price = siac_cqs_output_cta_v1_91.finra_best_offer_price.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Size: Integer
  index, finra_best_offer_size = siac_cqs_output_cta_v1_91.finra_best_offer_size.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Market Maker Id: Char[]
  index, finra_best_offer_market_maker_id = siac_cqs_output_cta_v1_91.finra_best_offer_market_maker_id.dissect(buffer, index, packet, parent)

  -- Adf Timestamp: Struct of 2 fields
  index, adf_timestamp = siac_cqs_output_cta_v1_91.adf_timestamp.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cqs_output_cta_v1_91.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cqs_output_cta_v1_91.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cqs_output_cta_v1_91.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Sip Generated Message Identifier: Char
  index, sip_generated_message_identifier = siac_cqs_output_cta_v1_91.sip_generated_message_identifier.dissect(buffer, index, packet, parent)

  -- Finra Bbo Luld Indicator: Char
  index, finra_bbo_luld_indicator = siac_cqs_output_cta_v1_91.finra_bbo_luld_indicator.dissect(buffer, index, packet, parent)

  -- National Bbo Luld Indicator: Char
  index, national_bbo_luld_indicator = siac_cqs_output_cta_v1_91.national_bbo_luld_indicator.dissect(buffer, index, packet, parent)

  -- National Bbo Indicator: Char
  index, national_bbo_indicator = siac_cqs_output_cta_v1_91.national_bbo_indicator.dissect(buffer, index, packet, parent)

  -- Runtime optional field: National Best Bid Long Appendage
  local national_best_bid_long_appendage = nil

  local national_best_bid_long_appendage_exists = national_bbo_indicator == "U"

  if national_best_bid_long_appendage_exists then
    index, national_best_bid_long_appendage = siac_cqs_output_cta_v1_91.national_best_bid_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Offer Long Appendage
  local national_best_offer_long_appendage = nil

  local national_best_offer_long_appendage_exists = national_bbo_indicator == "U"

  if national_best_offer_long_appendage_exists then
    index, national_best_offer_long_appendage = siac_cqs_output_cta_v1_91.national_best_offer_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid Short Appendage
  local national_best_bid_short_appendage = nil

  local national_best_bid_short_appendage_exists = national_bbo_indicator == "T"

  if national_best_bid_short_appendage_exists then
    index, national_best_bid_short_appendage = siac_cqs_output_cta_v1_91.national_best_bid_short_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Offer Short Appendage
  local national_best_offer_short_appendage = nil

  local national_best_offer_short_appendage_exists = national_bbo_indicator == "T"

  if national_best_offer_short_appendage_exists then
    index, national_best_offer_short_appendage = siac_cqs_output_cta_v1_91.national_best_offer_short_appendage.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Special Long Quote Message
siac_cqs_output_cta_v1_91.special_long_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.special_long_quote_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.special_long_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.special_long_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.special_long_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Short Quote Message: The Auction Status message is used when a Participant in a Cta eligible
-- security

siac_cqs_output_cta_v1_91.short_quote_message = {}

-- Calculate size of: Short Quote Message
siac_cqs_output_cta_v1_91.short_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_output_cta_v1_91.participant_id.size

  index = index + siac_cqs_output_cta_v1_91.participant_timestamp.size

  index = index + siac_cqs_output_cta_v1_91.message_id.size

  index = index + siac_cqs_output_cta_v1_91.transaction_id.size

  index = index + siac_cqs_output_cta_v1_91.participant_reference_number.size

  index = index + siac_cqs_output_cta_v1_91.security_symbol_short.size

  index = index + siac_cqs_output_cta_v1_91.bid_price_short.size

  index = index + siac_cqs_output_cta_v1_91.bid_size_short.size

  index = index + siac_cqs_output_cta_v1_91.offer_price_short.size

  index = index + siac_cqs_output_cta_v1_91.offer_size_short.size

  index = index + siac_cqs_output_cta_v1_91.primary_listing_market_participant_id.size

  index = index + siac_cqs_output_cta_v1_91.national_bbo_indicator.size

  local national_bbo_indicator = buffer(offset + 36, 1):string()

  if national_bbo_indicator == "U" then
    index = index + siac_cqs_output_cta_v1_91.national_best_bid_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 36, 1):string()

  if national_bbo_indicator == "U" then
    index = index + siac_cqs_output_cta_v1_91.national_best_offer_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 36, 1):string()

  if national_bbo_indicator == "T" then
    index = index + siac_cqs_output_cta_v1_91.national_best_bid_short_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 36, 1):string()

  if national_bbo_indicator == "T" then
    index = index + siac_cqs_output_cta_v1_91.national_best_offer_short_appendage.size

  end

  return index
end

-- Display: Short Quote Message
siac_cqs_output_cta_v1_91.short_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Short Quote Message
siac_cqs_output_cta_v1_91.short_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v1_91.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Timestamp: Struct of 2 fields
  index, participant_timestamp = siac_cqs_output_cta_v1_91.participant_timestamp.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v1_91.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v1_91.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v1_91.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol Short: Char[]
  index, security_symbol_short = siac_cqs_output_cta_v1_91.security_symbol_short.dissect(buffer, index, packet, parent)

  -- Bid Price Short: Short
  index, bid_price_short = siac_cqs_output_cta_v1_91.bid_price_short.dissect(buffer, index, packet, parent)

  -- Bid Size Short: Short
  index, bid_size_short = siac_cqs_output_cta_v1_91.bid_size_short.dissect(buffer, index, packet, parent)

  -- Offer Price Short: Short
  index, offer_price_short = siac_cqs_output_cta_v1_91.offer_price_short.dissect(buffer, index, packet, parent)

  -- Offer Size Short: Short
  index, offer_size_short = siac_cqs_output_cta_v1_91.offer_size_short.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cqs_output_cta_v1_91.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- National Bbo Indicator: Char
  index, national_bbo_indicator = siac_cqs_output_cta_v1_91.national_bbo_indicator.dissect(buffer, index, packet, parent)

  -- Runtime optional field: National Best Bid Long Appendage
  local national_best_bid_long_appendage = nil

  local national_best_bid_long_appendage_exists = national_bbo_indicator == "U"

  if national_best_bid_long_appendage_exists then
    index, national_best_bid_long_appendage = siac_cqs_output_cta_v1_91.national_best_bid_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Offer Long Appendage
  local national_best_offer_long_appendage = nil

  local national_best_offer_long_appendage_exists = national_bbo_indicator == "U"

  if national_best_offer_long_appendage_exists then
    index, national_best_offer_long_appendage = siac_cqs_output_cta_v1_91.national_best_offer_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid Short Appendage
  local national_best_bid_short_appendage = nil

  local national_best_bid_short_appendage_exists = national_bbo_indicator == "T"

  if national_best_bid_short_appendage_exists then
    index, national_best_bid_short_appendage = siac_cqs_output_cta_v1_91.national_best_bid_short_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Offer Short Appendage
  local national_best_offer_short_appendage = nil

  local national_best_offer_short_appendage_exists = national_bbo_indicator == "T"

  if national_best_offer_short_appendage_exists then
    index, national_best_offer_short_appendage = siac_cqs_output_cta_v1_91.national_best_offer_short_appendage.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Short Quote Message
siac_cqs_output_cta_v1_91.short_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.short_quote_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.short_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.short_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.short_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Quote Message: The Long Quote message is used to report quote data for a Cta eligible
-- Equity, Local Issue or Bonds.

siac_cqs_output_cta_v1_91.long_quote_message = {}

-- Calculate size of: Long Quote Message
siac_cqs_output_cta_v1_91.long_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_output_cta_v1_91.participant_id.size

  index = index + siac_cqs_output_cta_v1_91.participant_timestamp.size

  index = index + siac_cqs_output_cta_v1_91.message_id.size

  index = index + siac_cqs_output_cta_v1_91.transaction_id.size

  index = index + siac_cqs_output_cta_v1_91.participant_reference_number.size

  index = index + siac_cqs_output_cta_v1_91.security_symbol_long.size

  index = index + siac_cqs_output_cta_v1_91.instrument_type.size

  index = index + siac_cqs_output_cta_v1_91.quote_condition.size

  index = index + siac_cqs_output_cta_v1_91.security_status_indicator.size

  index = index + siac_cqs_output_cta_v1_91.bid_price_lower_limit_price_band.size

  index = index + siac_cqs_output_cta_v1_91.bid_size_long.size

  index = index + siac_cqs_output_cta_v1_91.offer_price_upper_limit_price_band.size

  index = index + siac_cqs_output_cta_v1_91.offer_size_long.size

  index = index + siac_cqs_output_cta_v1_91.retail_interest_indicator.size

  index = index + siac_cqs_output_cta_v1_91.settlement_condition.size

  index = index + siac_cqs_output_cta_v1_91.market_condition.size

  index = index + siac_cqs_output_cta_v1_91.finra_market_maker_id.size

  index = index + siac_cqs_output_cta_v1_91.finra_bbo_indicator.size

  index = index + siac_cqs_output_cta_v1_91.adf_timestamp.size

  index = index + siac_cqs_output_cta_v1_91.short_sale_restriction_indicator.size

  index = index + siac_cqs_output_cta_v1_91.primary_listing_market_participant_id.size

  index = index + siac_cqs_output_cta_v1_91.financial_status_indicator.size

  index = index + siac_cqs_output_cta_v1_91.sip_generated_message_identifier.size

  index = index + siac_cqs_output_cta_v1_91.luld_indicator.size

  index = index + siac_cqs_output_cta_v1_91.national_bbo_luld_indicator.size

  index = index + siac_cqs_output_cta_v1_91.national_bbo_indicator.size

  local national_bbo_indicator = buffer(offset + 82, 1):string()

  if national_bbo_indicator == "U" then
    index = index + siac_cqs_output_cta_v1_91.national_best_bid_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 82, 1):string()

  if national_bbo_indicator == "U" then
    index = index + siac_cqs_output_cta_v1_91.national_best_offer_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 82, 1):string()

  if national_bbo_indicator == "T" then
    index = index + siac_cqs_output_cta_v1_91.national_best_bid_short_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 82, 1):string()

  if national_bbo_indicator == "T" then
    index = index + siac_cqs_output_cta_v1_91.national_best_offer_short_appendage.size

  end

  return index
end

-- Display: Long Quote Message
siac_cqs_output_cta_v1_91.long_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Quote Message
siac_cqs_output_cta_v1_91.long_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v1_91.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Timestamp: Struct of 2 fields
  index, participant_timestamp = siac_cqs_output_cta_v1_91.participant_timestamp.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v1_91.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v1_91.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v1_91.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol Long: Char[]
  index, security_symbol_long = siac_cqs_output_cta_v1_91.security_symbol_long.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cqs_output_cta_v1_91.instrument_type.dissect(buffer, index, packet, parent)

  -- Quote Condition: Char
  index, quote_condition = siac_cqs_output_cta_v1_91.quote_condition.dissect(buffer, index, packet, parent)

  -- Security Status Indicator: Char
  index, security_status_indicator = siac_cqs_output_cta_v1_91.security_status_indicator.dissect(buffer, index, packet, parent)

  -- Bid Price Lower Limit Price Band: Long
  index, bid_price_lower_limit_price_band = siac_cqs_output_cta_v1_91.bid_price_lower_limit_price_band.dissect(buffer, index, packet, parent)

  -- Bid Size Long: Integer
  index, bid_size_long = siac_cqs_output_cta_v1_91.bid_size_long.dissect(buffer, index, packet, parent)

  -- Offer Price Upper Limit Price Band: Long
  index, offer_price_upper_limit_price_band = siac_cqs_output_cta_v1_91.offer_price_upper_limit_price_band.dissect(buffer, index, packet, parent)

  -- Offer Size Long: Integer
  index, offer_size_long = siac_cqs_output_cta_v1_91.offer_size_long.dissect(buffer, index, packet, parent)

  -- Retail Interest Indicator: Char
  index, retail_interest_indicator = siac_cqs_output_cta_v1_91.retail_interest_indicator.dissect(buffer, index, packet, parent)

  -- Settlement Condition: Char
  index, settlement_condition = siac_cqs_output_cta_v1_91.settlement_condition.dissect(buffer, index, packet, parent)

  -- Market Condition: Char
  index, market_condition = siac_cqs_output_cta_v1_91.market_condition.dissect(buffer, index, packet, parent)

  -- Finra Market Maker Id: Char[]
  index, finra_market_maker_id = siac_cqs_output_cta_v1_91.finra_market_maker_id.dissect(buffer, index, packet, parent)

  -- Finra Bbo Indicator: Char
  index, finra_bbo_indicator = siac_cqs_output_cta_v1_91.finra_bbo_indicator.dissect(buffer, index, packet, parent)

  -- Adf Timestamp: Struct of 2 fields
  index, adf_timestamp = siac_cqs_output_cta_v1_91.adf_timestamp.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cqs_output_cta_v1_91.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cqs_output_cta_v1_91.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cqs_output_cta_v1_91.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Sip Generated Message Identifier: Char
  index, sip_generated_message_identifier = siac_cqs_output_cta_v1_91.sip_generated_message_identifier.dissect(buffer, index, packet, parent)

  -- Luld Indicator: Char
  index, luld_indicator = siac_cqs_output_cta_v1_91.luld_indicator.dissect(buffer, index, packet, parent)

  -- National Bbo Luld Indicator: Char
  index, national_bbo_luld_indicator = siac_cqs_output_cta_v1_91.national_bbo_luld_indicator.dissect(buffer, index, packet, parent)

  -- National Bbo Indicator: Char
  index, national_bbo_indicator = siac_cqs_output_cta_v1_91.national_bbo_indicator.dissect(buffer, index, packet, parent)

  -- Runtime optional field: National Best Bid Long Appendage
  local national_best_bid_long_appendage = nil

  local national_best_bid_long_appendage_exists = national_bbo_indicator == "U"

  if national_best_bid_long_appendage_exists then
    index, national_best_bid_long_appendage = siac_cqs_output_cta_v1_91.national_best_bid_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Offer Long Appendage
  local national_best_offer_long_appendage = nil

  local national_best_offer_long_appendage_exists = national_bbo_indicator == "U"

  if national_best_offer_long_appendage_exists then
    index, national_best_offer_long_appendage = siac_cqs_output_cta_v1_91.national_best_offer_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid Short Appendage
  local national_best_bid_short_appendage = nil

  local national_best_bid_short_appendage_exists = national_bbo_indicator == "T"

  if national_best_bid_short_appendage_exists then
    index, national_best_bid_short_appendage = siac_cqs_output_cta_v1_91.national_best_bid_short_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Offer Short Appendage
  local national_best_offer_short_appendage = nil

  local national_best_offer_short_appendage_exists = national_bbo_indicator == "T"

  if national_best_offer_short_appendage_exists then
    index, national_best_offer_short_appendage = siac_cqs_output_cta_v1_91.national_best_offer_short_appendage.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Long Quote Message
siac_cqs_output_cta_v1_91.long_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.long_quote_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.long_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.long_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.long_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Status Message: The Auction Status message is used when a Participant in a Cta eligible
-- security

siac_cqs_output_cta_v1_91.auction_status_message = {}

-- Size: Auction Status Message
siac_cqs_output_cta_v1_91.auction_status_message.size =
  siac_cqs_output_cta_v1_91.participant_id.size + 
  siac_cqs_output_cta_v1_91.participant_timestamp.size + 
  siac_cqs_output_cta_v1_91.message_id.size + 
  siac_cqs_output_cta_v1_91.transaction_id.size + 
  siac_cqs_output_cta_v1_91.participant_reference_number.size + 
  siac_cqs_output_cta_v1_91.security_symbol_long.size + 
  siac_cqs_output_cta_v1_91.instrument_type.size + 
  siac_cqs_output_cta_v1_91.auction_collar_reference_price.size + 
  siac_cqs_output_cta_v1_91.auction_collar_upper_threshold_price.size + 
  siac_cqs_output_cta_v1_91.auction_collar_lower_threshold_price.size + 
  siac_cqs_output_cta_v1_91.number_of_extensions.size + 
  siac_cqs_output_cta_v1_91.short_sale_restriction_indicator.size + 
  siac_cqs_output_cta_v1_91.primary_listing_market_participant_id.size + 
  siac_cqs_output_cta_v1_91.financial_status_indicator.size + 
  siac_cqs_output_cta_v1_91.future.size

-- Display: Auction Status Message
siac_cqs_output_cta_v1_91.auction_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Status Message
siac_cqs_output_cta_v1_91.auction_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v1_91.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Timestamp: Struct of 2 fields
  index, participant_timestamp = siac_cqs_output_cta_v1_91.participant_timestamp.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v1_91.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v1_91.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v1_91.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol Long: Char[]
  index, security_symbol_long = siac_cqs_output_cta_v1_91.security_symbol_long.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cqs_output_cta_v1_91.instrument_type.dissect(buffer, index, packet, parent)

  -- Auction Collar Reference Price: Long
  index, auction_collar_reference_price = siac_cqs_output_cta_v1_91.auction_collar_reference_price.dissect(buffer, index, packet, parent)

  -- Auction Collar Upper Threshold Price: Long
  index, auction_collar_upper_threshold_price = siac_cqs_output_cta_v1_91.auction_collar_upper_threshold_price.dissect(buffer, index, packet, parent)

  -- Auction Collar Lower Threshold Price: Long
  index, auction_collar_lower_threshold_price = siac_cqs_output_cta_v1_91.auction_collar_lower_threshold_price.dissect(buffer, index, packet, parent)

  -- Number Of Extensions: Byte
  index, number_of_extensions = siac_cqs_output_cta_v1_91.number_of_extensions.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cqs_output_cta_v1_91.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cqs_output_cta_v1_91.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cqs_output_cta_v1_91.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Future: Char[]
  index, future = siac_cqs_output_cta_v1_91.future.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Status Message
siac_cqs_output_cta_v1_91.auction_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.auction_status_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.auction_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.auction_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.auction_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Message Payload: Branch

siac_cqs_output_cta_v1_91.quote_message_payload = {}

-- Dispatch: Quote Message Payload
siac_cqs_output_cta_v1_91.quote_message_payload.dispatch = {
  ["A"] = siac_cqs_output_cta_v1_91.auction_status_message.dissect,
  ["L"] = siac_cqs_output_cta_v1_91.long_quote_message.dissect,
  ["Q"] = siac_cqs_output_cta_v1_91.short_quote_message.dissect,
  ["S"] = siac_cqs_output_cta_v1_91.special_long_quote_message.dissect,
}

-- Dissect: Quote Message Payload
siac_cqs_output_cta_v1_91.quote_message_payload.dissect = function(buffer, offset, packet, parent, quote_message_type)
  local dissect = siac_cqs_output_cta_v1_91.quote_message_payload.dispatch[quote_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Quote Message: Quote Messages

siac_cqs_output_cta_v1_91.quote_message = {}

-- Calculate size of: Quote Message
siac_cqs_output_cta_v1_91.quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_output_cta_v1_91.quote_message_type.size

  -- Calculate runtime size of Quote Message Payload field
  local quote_message_payload_offset = offset + index
  local quote_message_payload_type = buffer(quote_message_payload_offset - 1, 1):string()
  index = index + siac_cqs_output_cta_v1_91.quote_message_payload.size(buffer, quote_message_payload_offset, quote_message_payload_type)

  return index
end

-- Display: Quote Message
siac_cqs_output_cta_v1_91.quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Message
siac_cqs_output_cta_v1_91.quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Quote Message Type: 1 Byte Ascii String Enum with 4 values
  index, quote_message_type = siac_cqs_output_cta_v1_91.quote_message_type.dissect(buffer, index, packet, parent)

  -- Quote Message Payload: Runtime Type with 4 branches
  index = siac_cqs_output_cta_v1_91.quote_message_payload.dissect(buffer, index, packet, parent, quote_message_type)

  return index
end

-- Dissect: Quote Message
siac_cqs_output_cta_v1_91.quote_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.quote_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Wide Circuit Breaker Status Message: The Market-Wide Circuit Breaker Status message is
-- used to report the Market-Wide Circuit Breaker threshold Level that has been breached.

siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_status_message = {}

-- Size: Market Wide Circuit Breaker Status Message
siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_status_message.size =
  siac_cqs_output_cta_v1_91.participant_id.size + 
  siac_cqs_output_cta_v1_91.participant_timestamp.size + 
  siac_cqs_output_cta_v1_91.message_id.size + 
  siac_cqs_output_cta_v1_91.transaction_id.size + 
  siac_cqs_output_cta_v1_91.participant_reference_number.size + 
  siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_level_indicator.size + 
  siac_cqs_output_cta_v1_91.reserved.size

-- Display: Market Wide Circuit Breaker Status Message
siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Wide Circuit Breaker Status Message
siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v1_91.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Timestamp: Struct of 2 fields
  index, participant_timestamp = siac_cqs_output_cta_v1_91.participant_timestamp.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v1_91.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v1_91.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v1_91.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Market Wide Circuit Breaker Level Indicator: Char
  index, market_wide_circuit_breaker_level_indicator = siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_level_indicator.dissect(buffer, index, packet, parent)

  -- Reserved: Byte
  if show.padding then
    index, reserved = siac_cqs_output_cta_v1_91.reserved.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cqs_output_cta_v1_91.reserved.size
  end

  return index
end

-- Dissect: Market Wide Circuit Breaker Status Message
siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.market_wide_circuit_breaker_status_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Wide Circuit Breaker Decline Level Status Message: The Market-Wide Circuit Breaker Decline
-- Level Status message is used to report the calculated Level 1, Level 2 and Level 3 threshold
-- values for the current trading day necessary to trigger a circuit breaker

siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_decline_level_status_message = {}

-- Size: Market Wide Circuit Breaker Decline Level Status Message
siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_decline_level_status_message.size =
  siac_cqs_output_cta_v1_91.participant_id.size + 
  siac_cqs_output_cta_v1_91.participant_timestamp.size + 
  siac_cqs_output_cta_v1_91.message_id.size + 
  siac_cqs_output_cta_v1_91.transaction_id.size + 
  siac_cqs_output_cta_v1_91.participant_reference_number.size + 
  siac_cqs_output_cta_v1_91.mwcb_level_1.size + 
  siac_cqs_output_cta_v1_91.mwcb_level_2.size + 
  siac_cqs_output_cta_v1_91.mwcb_level_3.size + 
  siac_cqs_output_cta_v1_91.reserved.size

-- Display: Market Wide Circuit Breaker Decline Level Status Message
siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_decline_level_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Wide Circuit Breaker Decline Level Status Message
siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_decline_level_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v1_91.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Timestamp: Struct of 2 fields
  index, participant_timestamp = siac_cqs_output_cta_v1_91.participant_timestamp.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v1_91.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v1_91.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v1_91.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Mwcb Level 1: Signed Long
  index, mwcb_level_1 = siac_cqs_output_cta_v1_91.mwcb_level_1.dissect(buffer, index, packet, parent)

  -- Mwcb Level 2: Signed Long
  index, mwcb_level_2 = siac_cqs_output_cta_v1_91.mwcb_level_2.dissect(buffer, index, packet, parent)

  -- Mwcb Level 3: Signed Long
  index, mwcb_level_3 = siac_cqs_output_cta_v1_91.mwcb_level_3.dissect(buffer, index, packet, parent)

  -- Reserved: Byte
  if show.padding then
    index, reserved = siac_cqs_output_cta_v1_91.reserved.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cqs_output_cta_v1_91.reserved.size
  end

  return index
end

-- Dissect: Market Wide Circuit Breaker Decline Level Status Message
siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_decline_level_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.market_wide_circuit_breaker_decline_level_status_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_decline_level_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_decline_level_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_decline_level_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Status Message Payload: Branch

siac_cqs_output_cta_v1_91.market_status_message_payload = {}

-- Dispatch: Market Status Message Payload
siac_cqs_output_cta_v1_91.market_status_message_payload.dispatch = {
  ["K"] = siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_decline_level_status_message.dissect,
  ["L"] = siac_cqs_output_cta_v1_91.market_wide_circuit_breaker_status_message.dissect,
}

-- Dissect: Market Status Message Payload
siac_cqs_output_cta_v1_91.market_status_message_payload.dissect = function(buffer, offset, packet, parent, market_status_message_type)
  local dissect = siac_cqs_output_cta_v1_91.market_status_message_payload.dispatch[market_status_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Market Status Message: Market Status Messages Header

siac_cqs_output_cta_v1_91.market_status_message = {}

-- Calculate size of: Market Status Message
siac_cqs_output_cta_v1_91.market_status_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_output_cta_v1_91.market_status_message_type.size

  -- Calculate runtime size of Market Status Message Payload field
  local market_status_message_payload_offset = offset + index
  local market_status_message_payload_type = buffer(market_status_message_payload_offset - 1, 1):string()
  index = index + siac_cqs_output_cta_v1_91.market_status_message_payload.size(buffer, market_status_message_payload_offset, market_status_message_payload_type)

  return index
end

-- Display: Market Status Message
siac_cqs_output_cta_v1_91.market_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Status Message
siac_cqs_output_cta_v1_91.market_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Status Message Type: 1 Byte Ascii String Enum with 2 values
  index, market_status_message_type = siac_cqs_output_cta_v1_91.market_status_message_type.dissect(buffer, index, packet, parent)

  -- Market Status Message Payload: Runtime Type with 2 branches
  index = siac_cqs_output_cta_v1_91.market_status_message_payload.dissect(buffer, index, packet, parent, market_status_message_type)

  return index
end

-- Dissect: Market Status Message
siac_cqs_output_cta_v1_91.market_status_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.market_status_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.market_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.market_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.market_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Day Message: The End of Day message is transmitted over the multicast lines to advise all
-- Data Recipients that there are no further messages of any type transmitted for the day

siac_cqs_output_cta_v1_91.end_of_day_message = {}

-- Size: End Of Day Message
siac_cqs_output_cta_v1_91.end_of_day_message.size =
  siac_cqs_output_cta_v1_91.participant_id.size + 
  siac_cqs_output_cta_v1_91.participant_timestamp.size + 
  siac_cqs_output_cta_v1_91.message_id.size + 
  siac_cqs_output_cta_v1_91.transaction_id.size + 
  siac_cqs_output_cta_v1_91.participant_reference_number.size

-- Display: End Of Day Message
siac_cqs_output_cta_v1_91.end_of_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Day Message
siac_cqs_output_cta_v1_91.end_of_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v1_91.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Timestamp: Struct of 2 fields
  index, participant_timestamp = siac_cqs_output_cta_v1_91.participant_timestamp.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v1_91.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v1_91.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v1_91.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Day Message
siac_cqs_output_cta_v1_91.end_of_day_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.end_of_day_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.end_of_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.end_of_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.end_of_day_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Line Integrity Message: The Line Integrity message is transmitted over the multicast lines at
-- intervals of sixty (60) seconds to verify continued integrity of multicast transmission

siac_cqs_output_cta_v1_91.line_integrity_message = {}

-- Size: Line Integrity Message
siac_cqs_output_cta_v1_91.line_integrity_message.size =
  siac_cqs_output_cta_v1_91.participant_id.size + 
  siac_cqs_output_cta_v1_91.participant_timestamp.size + 
  siac_cqs_output_cta_v1_91.message_id.size + 
  siac_cqs_output_cta_v1_91.transaction_id.size + 
  siac_cqs_output_cta_v1_91.participant_reference_number.size

-- Display: Line Integrity Message
siac_cqs_output_cta_v1_91.line_integrity_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Line Integrity Message
siac_cqs_output_cta_v1_91.line_integrity_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v1_91.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Timestamp: Struct of 2 fields
  index, participant_timestamp = siac_cqs_output_cta_v1_91.participant_timestamp.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v1_91.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v1_91.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v1_91.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Line Integrity Message
siac_cqs_output_cta_v1_91.line_integrity_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.line_integrity_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.line_integrity_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.line_integrity_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.line_integrity_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Disaster Recovery Data Center Activation Message: The Disaster Recovery Data Center Activation
-- message is transmitted to signify that the Consolidated Quotation System (CQS) has switched
-- processing from the Primary Data Center to the Disaster Recovery Data Center

siac_cqs_output_cta_v1_91.disaster_recovery_data_center_activation_message = {}

-- Size: Disaster Recovery Data Center Activation Message
siac_cqs_output_cta_v1_91.disaster_recovery_data_center_activation_message.size =
  siac_cqs_output_cta_v1_91.participant_id.size + 
  siac_cqs_output_cta_v1_91.participant_timestamp.size + 
  siac_cqs_output_cta_v1_91.message_id.size + 
  siac_cqs_output_cta_v1_91.transaction_id.size + 
  siac_cqs_output_cta_v1_91.participant_reference_number.size

-- Display: Disaster Recovery Data Center Activation Message
siac_cqs_output_cta_v1_91.disaster_recovery_data_center_activation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Disaster Recovery Data Center Activation Message
siac_cqs_output_cta_v1_91.disaster_recovery_data_center_activation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v1_91.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Timestamp: Struct of 2 fields
  index, participant_timestamp = siac_cqs_output_cta_v1_91.participant_timestamp.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v1_91.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v1_91.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v1_91.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Disaster Recovery Data Center Activation Message
siac_cqs_output_cta_v1_91.disaster_recovery_data_center_activation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.disaster_recovery_data_center_activation_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.disaster_recovery_data_center_activation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.disaster_recovery_data_center_activation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.disaster_recovery_data_center_activation_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Finra Open Message: The FINRA Open message is transmitted by FINRA to CQS

siac_cqs_output_cta_v1_91.finra_open_message = {}

-- Size: Finra Open Message
siac_cqs_output_cta_v1_91.finra_open_message.size =
  siac_cqs_output_cta_v1_91.participant_id.size + 
  siac_cqs_output_cta_v1_91.participant_timestamp.size + 
  siac_cqs_output_cta_v1_91.message_id.size + 
  siac_cqs_output_cta_v1_91.transaction_id.size + 
  siac_cqs_output_cta_v1_91.participant_reference_number.size

-- Display: Finra Open Message
siac_cqs_output_cta_v1_91.finra_open_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Finra Open Message
siac_cqs_output_cta_v1_91.finra_open_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v1_91.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Timestamp: Struct of 2 fields
  index, participant_timestamp = siac_cqs_output_cta_v1_91.participant_timestamp.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v1_91.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v1_91.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v1_91.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Finra Open Message
siac_cqs_output_cta_v1_91.finra_open_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.finra_open_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.finra_open_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.finra_open_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.finra_open_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Test Cycle Message: The End of Test Cycle message is transmitted to signal the end of the
-- transmission of the repeated free form text test message cycles

siac_cqs_output_cta_v1_91.end_of_test_cycle_message = {}

-- Size: End Of Test Cycle Message
siac_cqs_output_cta_v1_91.end_of_test_cycle_message.size =
  siac_cqs_output_cta_v1_91.participant_id.size + 
  siac_cqs_output_cta_v1_91.participant_timestamp.size + 
  siac_cqs_output_cta_v1_91.message_id.size + 
  siac_cqs_output_cta_v1_91.transaction_id.size + 
  siac_cqs_output_cta_v1_91.participant_reference_number.size

-- Display: End Of Test Cycle Message
siac_cqs_output_cta_v1_91.end_of_test_cycle_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Test Cycle Message
siac_cqs_output_cta_v1_91.end_of_test_cycle_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v1_91.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Timestamp: Struct of 2 fields
  index, participant_timestamp = siac_cqs_output_cta_v1_91.participant_timestamp.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v1_91.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v1_91.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v1_91.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Test Cycle Message
siac_cqs_output_cta_v1_91.end_of_test_cycle_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.end_of_test_cycle_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.end_of_test_cycle_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.end_of_test_cycle_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.end_of_test_cycle_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Start Of Test Cycle Message: The Start of Test Cycle message is transmitted to signal the
-- beginning of the transmission of test message cycles

siac_cqs_output_cta_v1_91.start_of_test_cycle_message = {}

-- Size: Start Of Test Cycle Message
siac_cqs_output_cta_v1_91.start_of_test_cycle_message.size =
  siac_cqs_output_cta_v1_91.participant_id.size + 
  siac_cqs_output_cta_v1_91.participant_timestamp.size + 
  siac_cqs_output_cta_v1_91.message_id.size + 
  siac_cqs_output_cta_v1_91.transaction_id.size + 
  siac_cqs_output_cta_v1_91.participant_reference_number.size

-- Display: Start Of Test Cycle Message
siac_cqs_output_cta_v1_91.start_of_test_cycle_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Test Cycle Message
siac_cqs_output_cta_v1_91.start_of_test_cycle_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v1_91.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Timestamp: Struct of 2 fields
  index, participant_timestamp = siac_cqs_output_cta_v1_91.participant_timestamp.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v1_91.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v1_91.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v1_91.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Test Cycle Message
siac_cqs_output_cta_v1_91.start_of_test_cycle_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.start_of_test_cycle_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.start_of_test_cycle_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.start_of_test_cycle_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.start_of_test_cycle_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reset Block Sequence Number Message: The Reset Block Sequence Number message is transmitted when
-- the block sequence number on an output multicast line requires resetting.

siac_cqs_output_cta_v1_91.reset_block_sequence_number_message = {}

-- Size: Reset Block Sequence Number Message
siac_cqs_output_cta_v1_91.reset_block_sequence_number_message.size =
  siac_cqs_output_cta_v1_91.participant_id.size + 
  siac_cqs_output_cta_v1_91.participant_timestamp.size + 
  siac_cqs_output_cta_v1_91.message_id.size + 
  siac_cqs_output_cta_v1_91.transaction_id.size + 
  siac_cqs_output_cta_v1_91.participant_reference_number.size

-- Display: Reset Block Sequence Number Message
siac_cqs_output_cta_v1_91.reset_block_sequence_number_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reset Block Sequence Number Message
siac_cqs_output_cta_v1_91.reset_block_sequence_number_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v1_91.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Timestamp: Struct of 2 fields
  index, participant_timestamp = siac_cqs_output_cta_v1_91.participant_timestamp.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v1_91.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v1_91.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v1_91.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reset Block Sequence Number Message
siac_cqs_output_cta_v1_91.reset_block_sequence_number_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.reset_block_sequence_number_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.reset_block_sequence_number_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.reset_block_sequence_number_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.reset_block_sequence_number_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Finra Close Message: The FINRA Close message is transmitted by FINRA to CQS to indicate the Close
-- state of FINRA Market Maker(s).

siac_cqs_output_cta_v1_91.finra_close_message = {}

-- Size: Finra Close Message
siac_cqs_output_cta_v1_91.finra_close_message.size =
  siac_cqs_output_cta_v1_91.participant_id.size + 
  siac_cqs_output_cta_v1_91.participant_timestamp.size + 
  siac_cqs_output_cta_v1_91.message_id.size + 
  siac_cqs_output_cta_v1_91.transaction_id.size + 
  siac_cqs_output_cta_v1_91.participant_reference_number.size

-- Display: Finra Close Message
siac_cqs_output_cta_v1_91.finra_close_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Finra Close Message
siac_cqs_output_cta_v1_91.finra_close_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v1_91.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Timestamp: Struct of 2 fields
  index, participant_timestamp = siac_cqs_output_cta_v1_91.participant_timestamp.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v1_91.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v1_91.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v1_91.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Finra Close Message
siac_cqs_output_cta_v1_91.finra_close_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.finra_close_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.finra_close_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.finra_close_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.finra_close_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Start Of Day Message: The Start of Day message signals the start of normal data dissemination
-- over the multicast lines

siac_cqs_output_cta_v1_91.start_of_day_message = {}

-- Size: Start Of Day Message
siac_cqs_output_cta_v1_91.start_of_day_message.size =
  siac_cqs_output_cta_v1_91.participant_id.size + 
  siac_cqs_output_cta_v1_91.participant_timestamp.size + 
  siac_cqs_output_cta_v1_91.message_id.size + 
  siac_cqs_output_cta_v1_91.transaction_id.size + 
  siac_cqs_output_cta_v1_91.participant_reference_number.size

-- Display: Start Of Day Message
siac_cqs_output_cta_v1_91.start_of_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Day Message
siac_cqs_output_cta_v1_91.start_of_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v1_91.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Timestamp: Struct of 2 fields
  index, participant_timestamp = siac_cqs_output_cta_v1_91.participant_timestamp.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v1_91.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v1_91.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v1_91.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Day Message
siac_cqs_output_cta_v1_91.start_of_day_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.start_of_day_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.start_of_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.start_of_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.start_of_day_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Control Message Payload: Branch

siac_cqs_output_cta_v1_91.control_message_payload = {}

-- Dispatch: Control Message Payload
siac_cqs_output_cta_v1_91.control_message_payload.dispatch = {
  ["A"] = siac_cqs_output_cta_v1_91.start_of_day_message.dissect,
  ["C"] = siac_cqs_output_cta_v1_91.finra_close_message.dissect,
  ["L"] = siac_cqs_output_cta_v1_91.reset_block_sequence_number_message.dissect,
  ["M"] = siac_cqs_output_cta_v1_91.start_of_test_cycle_message.dissect,
  ["N"] = siac_cqs_output_cta_v1_91.end_of_test_cycle_message.dissect,
  ["O"] = siac_cqs_output_cta_v1_91.finra_open_message.dissect,
  ["P"] = siac_cqs_output_cta_v1_91.disaster_recovery_data_center_activation_message.dissect,
  ["T"] = siac_cqs_output_cta_v1_91.line_integrity_message.dissect,
  ["Z"] = siac_cqs_output_cta_v1_91.end_of_day_message.dissect,
}

-- Dissect: Control Message Payload
siac_cqs_output_cta_v1_91.control_message_payload.dissect = function(buffer, offset, packet, parent, control_message_type)
  local dissect = siac_cqs_output_cta_v1_91.control_message_payload.dispatch[control_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Control Message: Control Messages Header

siac_cqs_output_cta_v1_91.control_message = {}

-- Calculate size of: Control Message
siac_cqs_output_cta_v1_91.control_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_output_cta_v1_91.control_message_type.size

  -- Calculate runtime size of Control Message Payload field
  local control_message_payload_offset = offset + index
  local control_message_payload_type = buffer(control_message_payload_offset - 1, 1):string()
  index = index + siac_cqs_output_cta_v1_91.control_message_payload.size(buffer, control_message_payload_offset, control_message_payload_type)

  return index
end

-- Display: Control Message
siac_cqs_output_cta_v1_91.control_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Control Message
siac_cqs_output_cta_v1_91.control_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Control Message Type: 1 Byte Ascii String Enum with 9 values
  index, control_message_type = siac_cqs_output_cta_v1_91.control_message_type.dissect(buffer, index, packet, parent)

  -- Control Message Payload: Runtime Type with 9 branches
  index = siac_cqs_output_cta_v1_91.control_message_payload.dissect(buffer, index, packet, parent, control_message_type)

  return index
end

-- Dissect: Control Message
siac_cqs_output_cta_v1_91.control_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.control_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.control_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.control_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.control_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Administrative Unformatted Message: The Administrative Unformatted (free form text) Category A
-- message is designed to facilitate non-computerized miscellaneous information messages to CQS

siac_cqs_output_cta_v1_91.administrative_unformatted_message = {}

-- Size: Administrative Unformatted Message
siac_cqs_output_cta_v1_91.administrative_unformatted_message.size =
  siac_cqs_output_cta_v1_91.participant_id.size + 
  siac_cqs_output_cta_v1_91.participant_timestamp.size + 
  siac_cqs_output_cta_v1_91.message_id.size + 
  siac_cqs_output_cta_v1_91.transaction_id.size + 
  siac_cqs_output_cta_v1_91.participant_reference_number.size + 
  siac_cqs_output_cta_v1_91.text.size

-- Display: Administrative Unformatted Message
siac_cqs_output_cta_v1_91.administrative_unformatted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Administrative Unformatted Message
siac_cqs_output_cta_v1_91.administrative_unformatted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v1_91.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Timestamp: Struct of 2 fields
  index, participant_timestamp = siac_cqs_output_cta_v1_91.participant_timestamp.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v1_91.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v1_91.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v1_91.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Text: Varchar[]
  index, text = siac_cqs_output_cta_v1_91.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Administrative Unformatted Message
siac_cqs_output_cta_v1_91.administrative_unformatted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.administrative_unformatted_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.administrative_unformatted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.administrative_unformatted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.administrative_unformatted_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Administrative Message Payload: Branch

siac_cqs_output_cta_v1_91.administrative_message_payload = {}

-- Dispatch: Administrative Message Payload
siac_cqs_output_cta_v1_91.administrative_message_payload.dispatch = {
  ["H"] = siac_cqs_output_cta_v1_91.administrative_unformatted_message.dissect,
}

-- Dissect: Administrative Message Payload
siac_cqs_output_cta_v1_91.administrative_message_payload.dissect = function(buffer, offset, packet, parent, administrative_message_type)
  local dissect = siac_cqs_output_cta_v1_91.administrative_message_payload.dispatch[administrative_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Administrative Message: Administrative Messages Header

siac_cqs_output_cta_v1_91.administrative_message = {}

-- Calculate size of: Administrative Message
siac_cqs_output_cta_v1_91.administrative_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_output_cta_v1_91.administrative_message_type.size

  -- Calculate runtime size of Administrative Message Payload field
  local administrative_message_payload_offset = offset + index
  local administrative_message_payload_type = buffer(administrative_message_payload_offset - 1, 1):string()
  index = index + siac_cqs_output_cta_v1_91.administrative_message_payload.size(buffer, administrative_message_payload_offset, administrative_message_payload_type)

  return index
end

-- Display: Administrative Message
siac_cqs_output_cta_v1_91.administrative_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Administrative Message
siac_cqs_output_cta_v1_91.administrative_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Administrative Message Type: 1 Byte Ascii String Enum with 1 values
  index, administrative_message_type = siac_cqs_output_cta_v1_91.administrative_message_type.dissect(buffer, index, packet, parent)

  -- Administrative Message Payload: Runtime Type with 1 branches
  index = siac_cqs_output_cta_v1_91.administrative_message_payload.dissect(buffer, index, packet, parent, administrative_message_type)

  return index
end

-- Dissect: Administrative Message
siac_cqs_output_cta_v1_91.administrative_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.administrative_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.administrative_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.administrative_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.administrative_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Category Payload: Branch

siac_cqs_output_cta_v1_91.category_payload = {}

-- Dispatch: Category Payload
siac_cqs_output_cta_v1_91.category_payload.dispatch = {
  ["A"] = siac_cqs_output_cta_v1_91.administrative_message.dissect,
  ["C"] = siac_cqs_output_cta_v1_91.control_message.dissect,
  ["M"] = siac_cqs_output_cta_v1_91.market_status_message.dissect,
  ["Q"] = siac_cqs_output_cta_v1_91.quote_message.dissect,
}

-- Dissect: Category Payload
siac_cqs_output_cta_v1_91.category_payload.dissect = function(buffer, offset, packet, parent, message_category)
  local dissect = siac_cqs_output_cta_v1_91.category_payload.dispatch[message_category]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message: Repeating message block

siac_cqs_output_cta_v1_91.message = {}

-- Display: Message
siac_cqs_output_cta_v1_91.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
siac_cqs_output_cta_v1_91.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Length: Short
  index, message_length = siac_cqs_output_cta_v1_91.message_length.dissect(buffer, index, packet, parent)

  -- Message Category: Char
  index, message_category = siac_cqs_output_cta_v1_91.message_category.dissect(buffer, index, packet, parent)

  -- Category Payload: Runtime Type with 4 branches
  index = siac_cqs_output_cta_v1_91.category_payload.dissect(buffer, index, packet, parent, message_category)

  return index
end

-- Dissect: Message
siac_cqs_output_cta_v1_91.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.headers then
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(siac_cqs_output_cta_v1_91.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_siac_cqs_output_cta_v1_91.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_siac_cqs_output_cta_v1_91.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = siac_cqs_output_cta_v1_91.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(siac_cqs_output_cta_v1_91.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_siac_cqs_output_cta_v1_91.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_siac_cqs_output_cta_v1_91.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Sip Block Timestamp

siac_cqs_output_cta_v1_91.sip_block_timestamp = {}

-- Size: Sip Block Timestamp
siac_cqs_output_cta_v1_91.sip_block_timestamp.size =
  siac_cqs_output_cta_v1_91.seconds.size + 
  siac_cqs_output_cta_v1_91.nanoseconds.size

-- Display: Sip Block Timestamp
siac_cqs_output_cta_v1_91.sip_block_timestamp.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cqs_output_cta_v1_91.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Sip Block Timestamp
siac_cqs_output_cta_v1_91.sip_block_timestamp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = siac_cqs_output_cta_v1_91.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = siac_cqs_output_cta_v1_91.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local sip_block_timestamp = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, sip_block_timestamp
end

-- Dissect: Sip Block Timestamp
siac_cqs_output_cta_v1_91.sip_block_timestamp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cqs_output_cta_v1_91.sip_block_timestamp.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cqs_output_cta_v1_91.fields.sip_block_timestamp_utc
    if siac_cqs_output_cta_v1_91.timestamp_format == 2 then field = omi_siac_cqs_output_cta_v1_91.fields.sip_block_timestamp end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = siac_cqs_output_cta_v1_91.sip_block_timestamp.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.sip_block_timestamp.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Block Header: Cta Output packet header

siac_cqs_output_cta_v1_91.block_header = {}

-- Size: Block Header
siac_cqs_output_cta_v1_91.block_header.size =
  siac_cqs_output_cta_v1_91.version.size + 
  siac_cqs_output_cta_v1_91.block_size.size + 
  siac_cqs_output_cta_v1_91.data_feed_indicator.size + 
  siac_cqs_output_cta_v1_91.retransmission_indicator.size + 
  siac_cqs_output_cta_v1_91.block_sequence_number.size + 
  siac_cqs_output_cta_v1_91.messages_in_block.size + 
  siac_cqs_output_cta_v1_91.sip_block_timestamp.size + 
  siac_cqs_output_cta_v1_91.block_checksum.size

-- Display: Block Header
siac_cqs_output_cta_v1_91.block_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Block Header
siac_cqs_output_cta_v1_91.block_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Version: Byte
  index, version = siac_cqs_output_cta_v1_91.version.dissect(buffer, index, packet, parent)

  -- Block Size: Short
  index, block_size = siac_cqs_output_cta_v1_91.block_size.dissect(buffer, index, packet, parent)

  -- Data Feed Indicator: Char
  index, data_feed_indicator = siac_cqs_output_cta_v1_91.data_feed_indicator.dissect(buffer, index, packet, parent)

  -- Retransmission Indicator: Char
  index, retransmission_indicator = siac_cqs_output_cta_v1_91.retransmission_indicator.dissect(buffer, index, packet, parent)

  -- Block Sequence Number: Integer
  index, block_sequence_number = siac_cqs_output_cta_v1_91.block_sequence_number.dissect(buffer, index, packet, parent)

  -- Messages In Block: Byte
  index, messages_in_block = siac_cqs_output_cta_v1_91.messages_in_block.dissect(buffer, index, packet, parent)

  -- Sip Block Timestamp: Struct of 2 fields
  index, sip_block_timestamp = siac_cqs_output_cta_v1_91.sip_block_timestamp.dissect(buffer, index, packet, parent)

  -- Block Checksum: Short
  index, block_checksum = siac_cqs_output_cta_v1_91.block_checksum.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Block Header
siac_cqs_output_cta_v1_91.block_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v1_91.fields.block_header, buffer(offset, 0))
    local index = siac_cqs_output_cta_v1_91.block_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v1_91.block_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v1_91.block_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Cta Udp Packet

siac_cqs_output_cta_v1_91.packet = {}

-- Verify required size of Udp packet
siac_cqs_output_cta_v1_91.packet.requiredsize = function(buffer)
  return buffer:len() >= siac_cqs_output_cta_v1_91.block_header.size
end

-- Dissect Packet
siac_cqs_output_cta_v1_91.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Block Header: Struct of 8 fields
  index, block_header = siac_cqs_output_cta_v1_91.block_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Messages In Block
  local messages_in_block = buffer(index - 11, 1):uint()

  -- Repeating: Message
  for message_index = 1, messages_in_block do

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):uint()

    -- Runtime Size Of: Message
    index, message = siac_cqs_output_cta_v1_91.message.dissect(buffer, index, packet, parent, message_length, message_index)
  end

  -- Runtime optional field: Block Pad Byte
  local block_pad_byte = nil

  local block_pad_byte_exists = (index % 2 ~= 0)

  if block_pad_byte_exists then
    index, block_pad_byte = siac_cqs_output_cta_v1_91.block_pad_byte.dissect(buffer, index, packet, parent)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_siac_cqs_output_cta_v1_91.init()
end

-- Dissector for Siac Cqs Output Cta 1.91
function omi_siac_cqs_output_cta_v1_91.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_siac_cqs_output_cta_v1_91.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_siac_cqs_output_cta_v1_91, buffer(), omi_siac_cqs_output_cta_v1_91.description, "("..buffer:len().." Bytes)")
  return siac_cqs_output_cta_v1_91.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Siac Cqs Output Cta 1.91 (Udp)
local function omi_siac_cqs_output_cta_v1_91_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not siac_cqs_output_cta_v1_91.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_siac_cqs_output_cta_v1_91
  omi_siac_cqs_output_cta_v1_91.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Siac Cqs Output Cta 1.91
omi_siac_cqs_output_cta_v1_91:register_heuristic("udp", omi_siac_cqs_output_cta_v1_91_udp_heuristic)

-- Register Siac Cqs Output Cta 1.91 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_siac_cqs_output_cta_v1_91)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: The Securities Industry Automation Corporation
--   Version: 1.91
--   Date: Thursday, January 2, 2020
--   Specification: CQS_Binary_Output_Specification_legacy.pdf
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
