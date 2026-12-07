-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Siac Cqs Output Cta 2.11.b Protocol
local omi_siac_cqs_output_cta_v2_11_b = Proto("Omi.Siac.Cqs.Output.Cta.v2.11.b", "Siac Cqs Output Cta 2.11.b")

-- Protocol table
local siac_cqs_output_cta_v2_11_b = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Siac Cqs Output Cta 2.11.b Fields
omi_siac_cqs_output_cta_v2_11_b.fields.administrative_message = ProtoField.new("Administrative Message", "siac.cqs.output.cta.v2.11.b.administrativemessage", ftypes.STRING, nil, nil, nil, "Administrative Category")
omi_siac_cqs_output_cta_v2_11_b.fields.administrative_message_type = ProtoField.new("Administrative Message Type", "siac.cqs.output.cta.v2.11.b.administrativemessagetype", ftypes.STRING, nil, nil, nil, "Identifies the type of Administrative message")
omi_siac_cqs_output_cta_v2_11_b.fields.auction_collar_lower_threshold_price = ProtoField.new("Auction Collar Lower Threshold Price", "siac.cqs.output.cta.v2.11.b.auctioncollarlowerthresholdprice", ftypes.DOUBLE, nil, nil, nil, "Represents the latest lower threshold price of the Auction Collar")
omi_siac_cqs_output_cta_v2_11_b.fields.auction_collar_reference_price = ProtoField.new("Auction Collar Reference Price", "siac.cqs.output.cta.v2.11.b.auctioncollarreferenceprice", ftypes.DOUBLE, nil, nil, nil, "Represents the price used by the exchange to establish the Auction Collar")
omi_siac_cqs_output_cta_v2_11_b.fields.auction_collar_upper_threshold_price = ProtoField.new("Auction Collar Upper Threshold Price", "siac.cqs.output.cta.v2.11.b.auctioncollarupperthresholdprice", ftypes.DOUBLE, nil, nil, nil, "Represents the latest upper threshold price of the Auction Collar")
omi_siac_cqs_output_cta_v2_11_b.fields.best_bid_participant_id = ProtoField.new("Best Bid Participant Id", "siac.cqs.output.cta.v2.11.b.bestbidparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant that submitted the Best Bid on a consolidated basis")
omi_siac_cqs_output_cta_v2_11_b.fields.best_bid_price_long = ProtoField.new("Best Bid Price Long", "siac.cqs.output.cta.v2.11.b.bestbidpricelong", ftypes.DOUBLE, nil, nil, nil, "Represents the Best Bid Price on a consolidated basis")
omi_siac_cqs_output_cta_v2_11_b.fields.best_bid_price_short = ProtoField.new("Best Bid Price Short", "siac.cqs.output.cta.v2.11.b.bestbidpriceshort", ftypes.DOUBLE, nil, nil, nil, "Represents the Best Bid Price on a consolidated basis. Has implied 2 decimal places")
omi_siac_cqs_output_cta_v2_11_b.fields.best_bid_quote_condition = ProtoField.new("Best Bid Quote Condition", "siac.cqs.output.cta.v2.11.b.bestbidquotecondition", ftypes.STRING, nil, nil, nil, "Identifies the Quote Condition associated with the Best Bid Price on a consolidated basis")
omi_siac_cqs_output_cta_v2_11_b.fields.best_bid_size_long = ProtoField.new("Best Bid Size Long", "siac.cqs.output.cta.v2.11.b.bestbidsizelong", ftypes.UINT32, nil, nil, nil, "Represents the Best Bid Size associated with the Best Bid Price on a consolidated basis")
omi_siac_cqs_output_cta_v2_11_b.fields.best_bid_size_short = ProtoField.new("Best Bid Size Short", "siac.cqs.output.cta.v2.11.b.bestbidsizeshort", ftypes.UINT16, nil, nil, nil, "Represents the Best Bid Size associated with the Best Bid Price on a consolidated basis")
omi_siac_cqs_output_cta_v2_11_b.fields.best_odd_lot_bid_appendage = ProtoField.new("Best Odd Lot Bid Appendage", "siac.cqs.output.cta.v2.11.b.bestoddlotbidappendage", ftypes.STRING)
omi_siac_cqs_output_cta_v2_11_b.fields.best_odd_lot_offer_appendage = ProtoField.new("Best Odd Lot Offer Appendage", "siac.cqs.output.cta.v2.11.b.bestoddlotofferappendage", ftypes.STRING)
omi_siac_cqs_output_cta_v2_11_b.fields.best_offer_participant_id = ProtoField.new("Best Offer Participant Id", "siac.cqs.output.cta.v2.11.b.bestofferparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant that submitted the Best Offer on a consolidated basis")
omi_siac_cqs_output_cta_v2_11_b.fields.best_offer_price_long = ProtoField.new("Best Offer Price Long", "siac.cqs.output.cta.v2.11.b.bestofferpricelong", ftypes.DOUBLE, nil, nil, nil, "Represents the Best Offer Price on a consolidated basis")
omi_siac_cqs_output_cta_v2_11_b.fields.best_offer_price_short = ProtoField.new("Best Offer Price Short", "siac.cqs.output.cta.v2.11.b.bestofferpriceshort", ftypes.DOUBLE, nil, nil, nil, "Represents the Best Offer Price on a consolidated basis. Has implied 2 decimal places")
omi_siac_cqs_output_cta_v2_11_b.fields.best_offer_quote_condition = ProtoField.new("Best Offer Quote Condition", "siac.cqs.output.cta.v2.11.b.bestofferquotecondition", ftypes.STRING, nil, nil, nil, "Identifies the Quote Condition associated with the Best Offer Price on a consolidated basis")
omi_siac_cqs_output_cta_v2_11_b.fields.best_offer_size_long = ProtoField.new("Best Offer Size Long", "siac.cqs.output.cta.v2.11.b.bestoffersizelong", ftypes.UINT32, nil, nil, nil, "Represents the Best Offer Size associated with the Best Offer Price on a consolidated basis")
omi_siac_cqs_output_cta_v2_11_b.fields.best_offer_size_short = ProtoField.new("Best Offer Size Short", "siac.cqs.output.cta.v2.11.b.bestoffersizeshort", ftypes.UINT16, nil, nil, nil, "Represents the Best Offer Size associated with the Best Offer Price on a consolidated basis")
omi_siac_cqs_output_cta_v2_11_b.fields.bid_price_long = ProtoField.new("Bid Price Long", "siac.cqs.output.cta.v2.11.b.bidpricelong", ftypes.DOUBLE, nil, nil, nil, "Represents the highest price a prospective buyer is prepared to pay at a particular time for a security. Has implied 6 decimal places")
omi_siac_cqs_output_cta_v2_11_b.fields.bid_price_lower_limit_price_band = ProtoField.new("Bid Price Lower Limit Price Band", "siac.cqs.output.cta.v2.11.b.bidpricelowerlimitpriceband", ftypes.DOUBLE, nil, nil, nil, "Bid Price represents the highest price a prospective buyer is prepared to pay; Lower Limit Price Band represents the lower price band value when Security Status Indicator is Limit Up-Limit Down Price Band")
omi_siac_cqs_output_cta_v2_11_b.fields.bid_price_short = ProtoField.new("Bid Price Short", "siac.cqs.output.cta.v2.11.b.bidpriceshort", ftypes.DOUBLE, nil, nil, nil, "Represents the highest price a prospective buyer is prepared to pay at a particular time for a security. Has implied 2 decimal places")
omi_siac_cqs_output_cta_v2_11_b.fields.bid_size_long = ProtoField.new("Bid Size Long", "siac.cqs.output.cta.v2.11.b.bidsizelong", ftypes.UINT32, nil, nil, nil, "Identifies the number of shares for a symbol rounded down to the nearest multiple of its Round Lot Size")
omi_siac_cqs_output_cta_v2_11_b.fields.bid_size_short = ProtoField.new("Bid Size Short", "siac.cqs.output.cta.v2.11.b.bidsizeshort", ftypes.UINT16, nil, nil, nil, "Identifies the number of shares for a symbol rounded down to the nearest multiple of its Round Lot Size")
omi_siac_cqs_output_cta_v2_11_b.fields.block_checksum = ProtoField.new("Block Checksum", "siac.cqs.output.cta.v2.11.b.blockchecksum", ftypes.UINT16, nil, nil, nil, "Lower 16 Bits Of The 32 Bit Sum Of All Bytes In The Block Excluding The Block Checksum Field")
omi_siac_cqs_output_cta_v2_11_b.fields.block_pad_byte = ProtoField.new("Block Pad Byte", "siac.cqs.output.cta.v2.11.b.blockpadbyte", ftypes.UINT8)
omi_siac_cqs_output_cta_v2_11_b.fields.block_sequence_number = ProtoField.new("Block Sequence Number", "siac.cqs.output.cta.v2.11.b.blocksequencenumber", ftypes.UINT32, nil, nil, nil, "Packet Sequence Number")
omi_siac_cqs_output_cta_v2_11_b.fields.block_size = ProtoField.new("Block Size", "siac.cqs.output.cta.v2.11.b.blocksize", ftypes.UINT16, nil, nil, nil, "Size In Bytes Of Entire Transmission Block")
omi_siac_cqs_output_cta_v2_11_b.fields.bolo_indicator = ProtoField.new("Bolo Indicator", "siac.cqs.output.cta.v2.11.b.boloindicator", ftypes.STRING, nil, nil, nil, "Indicates the effect the new quote has on the Best Odd Lot (OL) Bid and/or Best Odd Lot (OL) Offer, and whether BOLO appendages follow")
omi_siac_cqs_output_cta_v2_11_b.fields.clear_prior_odd_lot_quotes = ProtoField.new("Clear Prior Odd Lot Quotes", "siac.cqs.output.cta.v2.11.b.clearprioroddlotquotes", ftypes.STRING, nil, nil, nil, "Identifies whether to clear all previously reported odd lot bids and/or offers for the Participant identified by the Participant ID field on the message header")
omi_siac_cqs_output_cta_v2_11_b.fields.consolidated_closing_price = ProtoField.new("Consolidated Closing Price", "siac.cqs.output.cta.v2.11.b.consolidatedclosingprice", ftypes.DOUBLE, nil, nil, nil, "Consolidated Closing Price. Has implied 6 decimal places")
omi_siac_cqs_output_cta_v2_11_b.fields.control_message = ProtoField.new("Control Message", "siac.cqs.output.cta.v2.11.b.controlmessage", ftypes.STRING, nil, nil, nil, "Control Category")
omi_siac_cqs_output_cta_v2_11_b.fields.control_message_type = ProtoField.new("Control Message Type", "siac.cqs.output.cta.v2.11.b.controlmessagetype", ftypes.STRING, nil, nil, nil, "Identifies the type of Control message")
omi_siac_cqs_output_cta_v2_11_b.fields.count_of_odd_lot_bid_appendages = ProtoField.new("Count Of Odd Lot Bid Appendages", "siac.cqs.output.cta.v2.11.b.countofoddlotbidappendages", ftypes.UINT8, nil, nil, nil, "Identifies the number of odd lot bid appendages on a quote message (0 - 255)")
omi_siac_cqs_output_cta_v2_11_b.fields.count_of_odd_lot_offer_appendages = ProtoField.new("Count Of Odd Lot Offer Appendages", "siac.cqs.output.cta.v2.11.b.countofoddlotofferappendages", ftypes.UINT8, nil, nil, nil, "Identifies the number of odd lot offer appendages on a quote message (0 - 255)")
omi_siac_cqs_output_cta_v2_11_b.fields.data_feed_indicator = ProtoField.new("Data Feed Indicator", "siac.cqs.output.cta.v2.11.b.datafeedindicator", ftypes.STRING)
omi_siac_cqs_output_cta_v2_11_b.fields.financial_status_indicator = ProtoField.new("Financial Status Indicator", "siac.cqs.output.cta.v2.11.b.financialstatusindicator", ftypes.STRING, nil, nil, nil, "Identifies the financial status of the security")
omi_siac_cqs_output_cta_v2_11_b.fields.finra_bbo_indicator = ProtoField.new("Finra Bbo Indicator", "siac.cqs.output.cta.v2.11.b.finrabboindicator", ftypes.STRING, nil, nil, nil, "For FINRA ADF, represents the FINRA BBO state of the FINRA ADF quote")
omi_siac_cqs_output_cta_v2_11_b.fields.finra_bbo_luld_indicator = ProtoField.new("Finra Bbo Luld Indicator", "siac.cqs.output.cta.v2.11.b.finrabboluldindicator", ftypes.STRING, nil, nil, nil, "Indicates the effect that the Limit Up-Limit Down Price Bands have on the FINRA Best Bid and FINRA Best Offer")
omi_siac_cqs_output_cta_v2_11_b.fields.finra_best_bid_market_maker_id = ProtoField.new("Finra Best Bid Market Maker Id", "siac.cqs.output.cta.v2.11.b.finrabestbidmarketmakerid", ftypes.STRING, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Bid Market Maker identifier of the Market Maker that had the FINRA Best Bid")
omi_siac_cqs_output_cta_v2_11_b.fields.finra_best_bid_price = ProtoField.new("Finra Best Bid Price", "siac.cqs.output.cta.v2.11.b.finrabestbidprice", ftypes.DOUBLE, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Bid Price that is the FINRA Best Bid")
omi_siac_cqs_output_cta_v2_11_b.fields.finra_best_bid_quote_condition = ProtoField.new("Finra Best Bid Quote Condition", "siac.cqs.output.cta.v2.11.b.finrabestbidquotecondition", ftypes.STRING, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Bid Quote Condition associated with the FINRA Best Bid Price that had the FINRA Best Bid")
omi_siac_cqs_output_cta_v2_11_b.fields.finra_best_bid_size = ProtoField.new("Finra Best Bid Size", "siac.cqs.output.cta.v2.11.b.finrabestbidsize", ftypes.UINT32, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Bid Size associated with the FINRA Best Bid Price that had the FINRA Best Bid")
omi_siac_cqs_output_cta_v2_11_b.fields.finra_best_offer_market_maker_id = ProtoField.new("Finra Best Offer Market Maker Id", "siac.cqs.output.cta.v2.11.b.finrabestoffermarketmakerid", ftypes.STRING, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Offer Market Maker identifier of the Market Maker that had the FINRA Best Offer")
omi_siac_cqs_output_cta_v2_11_b.fields.finra_best_offer_price = ProtoField.new("Finra Best Offer Price", "siac.cqs.output.cta.v2.11.b.finrabestofferprice", ftypes.DOUBLE, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Offer Price that is the FINRA Best Offer")
omi_siac_cqs_output_cta_v2_11_b.fields.finra_best_offer_quote_condition = ProtoField.new("Finra Best Offer Quote Condition", "siac.cqs.output.cta.v2.11.b.finrabestofferquotecondition", ftypes.STRING, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Offer Quote Condition associated with the FINRA Best Offer Price that had the FINRA Best Offer")
omi_siac_cqs_output_cta_v2_11_b.fields.finra_best_offer_size = ProtoField.new("Finra Best Offer Size", "siac.cqs.output.cta.v2.11.b.finrabestoffersize", ftypes.UINT32, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Offer Size associated with the FINRA Best Offer Price that had the FINRA Best Offer")
omi_siac_cqs_output_cta_v2_11_b.fields.finra_market_maker_id = ProtoField.new("Finra Market Maker Id", "siac.cqs.output.cta.v2.11.b.finramarketmakerid", ftypes.STRING, nil, nil, nil, "Contains the FINRA Market Maker ID of the quoting participant on FINRA's Alternative Display Facility or the FINRA ADF Identifier 'FNRA'")
omi_siac_cqs_output_cta_v2_11_b.fields.halt_reason = ProtoField.new("Halt Reason", "siac.cqs.output.cta.v2.11.b.haltreason", ftypes.STRING, nil, nil, nil, "Denotes the reason for the Trading Halt")
omi_siac_cqs_output_cta_v2_11_b.fields.instrument_type = ProtoField.new("Instrument Type", "siac.cqs.output.cta.v2.11.b.instrumenttype", ftypes.STRING, nil, nil, nil, "Identifies the instrument type relevant to the quote")
omi_siac_cqs_output_cta_v2_11_b.fields.ipo = ProtoField.new("Ipo", "siac.cqs.output.cta.v2.11.b.ipo", ftypes.STRING, nil, nil, nil, "Identifies whether the security symbol is an IPO")
omi_siac_cqs_output_cta_v2_11_b.fields.limit_up_limit_down_luld_indicator = ProtoField.new("Limit Up Limit Down Luld Indicator", "siac.cqs.output.cta.v2.11.b.limituplimitdownluldindicator", ftypes.STRING, nil, nil, nil, "Indicates the effect the Quote has on the Limit Up-Limit Down Price Band range")
omi_siac_cqs_output_cta_v2_11_b.fields.luld_leverage_ratio = ProtoField.new("Luld Leverage Ratio", "siac.cqs.output.cta.v2.11.b.luldleverageratio", ftypes.DOUBLE, nil, nil, nil, "Represents the Leverage ratio associated with the LULD Tier of the security symbol. Has implied 6 decimal places")
omi_siac_cqs_output_cta_v2_11_b.fields.luld_tier = ProtoField.new("Luld Tier", "siac.cqs.output.cta.v2.11.b.luldtier", ftypes.STRING, nil, nil, nil, "Identifies the Limit Up Limit Down tier of the security symbol")
omi_siac_cqs_output_cta_v2_11_b.fields.market_condition = ProtoField.new("Market Condition", "siac.cqs.output.cta.v2.11.b.marketcondition", ftypes.STRING, nil, nil, nil, "Identifies the market condition of a quote for a security")
omi_siac_cqs_output_cta_v2_11_b.fields.market_status_message = ProtoField.new("Market Status Message", "siac.cqs.output.cta.v2.11.b.marketstatusmessage", ftypes.STRING, nil, nil, nil, "Market Status Category")
omi_siac_cqs_output_cta_v2_11_b.fields.market_status_message_type = ProtoField.new("Market Status Message Type", "siac.cqs.output.cta.v2.11.b.marketstatusmessagetype", ftypes.STRING, nil, nil, nil, "Identifies the type of Market Status message")
omi_siac_cqs_output_cta_v2_11_b.fields.market_wide_circuit_breaker_level_indicator = ProtoField.new("Market Wide Circuit Breaker Level Indicator", "siac.cqs.output.cta.v2.11.b.marketwidecircuitbreakerlevelindicator", ftypes.STRING, nil, nil, nil, "Identifies the threshold level that was breached")
omi_siac_cqs_output_cta_v2_11_b.fields.message_category = ProtoField.new("Message Category", "siac.cqs.output.cta.v2.11.b.messagecategory", ftypes.STRING, nil, nil, nil, "The Message Category represents the message classification")
omi_siac_cqs_output_cta_v2_11_b.fields.message_id = ProtoField.new("Message Id", "siac.cqs.output.cta.v2.11.b.messageid", ftypes.UINT8, nil, nil, nil, "The Message ID identifies the individual message within the block beginning with number one")
omi_siac_cqs_output_cta_v2_11_b.fields.message_length = ProtoField.new("Message Length", "siac.cqs.output.cta.v2.11.b.messagelength", ftypes.UINT16, nil, nil, nil, "The total length of the message in bytes")
omi_siac_cqs_output_cta_v2_11_b.fields.messages_in_block = ProtoField.new("Messages In Block", "siac.cqs.output.cta.v2.11.b.messagesinblock", ftypes.UINT8, nil, nil, nil, "The Number Of Messages Contained In The Block Data Of The Transmission Block")
omi_siac_cqs_output_cta_v2_11_b.fields.minimum_price_increment_indicator = ProtoField.new("Minimum Price Increment Indicator", "siac.cqs.output.cta.v2.11.b.minimumpriceincrementindicator", ftypes.STRING, nil, nil, nil, "Identifies the applicable tick size for a symbol")
omi_siac_cqs_output_cta_v2_11_b.fields.mwcb_level_1 = ProtoField.new("Mwcb Level 1", "siac.cqs.output.cta.v2.11.b.mwcblevel1", ftypes.DOUBLE, nil, nil, nil, "Identifies the daily established drop level value associated with Level 1 = 7% of Previous Close S&P 500 Value. Has implied 6 decimal places")
omi_siac_cqs_output_cta_v2_11_b.fields.mwcb_level_2 = ProtoField.new("Mwcb Level 2", "siac.cqs.output.cta.v2.11.b.mwcblevel2", ftypes.DOUBLE, nil, nil, nil, "Identifies the daily established drop level value associated with Level 2 = 13% of Previous Close S&P 500 Value. Has implied 6 decimal places")
omi_siac_cqs_output_cta_v2_11_b.fields.mwcb_level_3 = ProtoField.new("Mwcb Level 3", "siac.cqs.output.cta.v2.11.b.mwcblevel3", ftypes.DOUBLE, nil, nil, nil, "Identifies the daily established drop level value associated with Level 3 = 20% of Previous Close S&P 500 Value. Has implied 6 decimal places")
omi_siac_cqs_output_cta_v2_11_b.fields.nanoseconds = ProtoField.new("Nanoseconds", "siac.cqs.output.cta.v2.11.b.nanoseconds", ftypes.UINT32, nil, nil, nil, "The Nanosecond Portion Of The Time Currently Rounded To The Nearest Microsecond")
omi_siac_cqs_output_cta_v2_11_b.fields.national_bbo_indicator = ProtoField.new("National Bbo Indicator", "siac.cqs.output.cta.v2.11.b.nationalbboindicator", ftypes.STRING, nil, nil, nil, "Indicates the effect the new quote has on the National BBO")
omi_siac_cqs_output_cta_v2_11_b.fields.national_bbo_luld_indicator = ProtoField.new("National Bbo Luld Indicator", "siac.cqs.output.cta.v2.11.b.nationalbboluldindicator", ftypes.STRING, nil, nil, nil, "Indicates the effect that the Limit Up-Limit Down Price Band changes have on the National Best Bid and National Best Offer")
omi_siac_cqs_output_cta_v2_11_b.fields.national_best_bid_and_offer_long_appendage = ProtoField.new("National Best Bid And Offer Long Appendage", "siac.cqs.output.cta.v2.11.b.nationalbestbidandofferlongappendage", ftypes.STRING)
omi_siac_cqs_output_cta_v2_11_b.fields.national_best_bid_and_offer_short_appendage = ProtoField.new("National Best Bid And Offer Short Appendage", "siac.cqs.output.cta.v2.11.b.nationalbestbidandoffershortappendage", ftypes.STRING)
omi_siac_cqs_output_cta_v2_11_b.fields.national_best_bid_long_appendage = ProtoField.new("National Best Bid Long Appendage", "siac.cqs.output.cta.v2.11.b.nationalbestbidlongappendage", ftypes.STRING)
omi_siac_cqs_output_cta_v2_11_b.fields.national_best_bid_short_appendage = ProtoField.new("National Best Bid Short Appendage", "siac.cqs.output.cta.v2.11.b.nationalbestbidshortappendage", ftypes.STRING)
omi_siac_cqs_output_cta_v2_11_b.fields.national_best_offer_long_appendage = ProtoField.new("National Best Offer Long Appendage", "siac.cqs.output.cta.v2.11.b.nationalbestofferlongappendage", ftypes.STRING)
omi_siac_cqs_output_cta_v2_11_b.fields.national_best_offer_short_appendage = ProtoField.new("National Best Offer Short Appendage", "siac.cqs.output.cta.v2.11.b.nationalbestoffershortappendage", ftypes.STRING)
omi_siac_cqs_output_cta_v2_11_b.fields.number_of_extensions = ProtoField.new("Number Of Extensions", "siac.cqs.output.cta.v2.11.b.numberofextensions", ftypes.UINT8, nil, nil, nil, "Identifies the number of manual or automatic extensions the applicable auction has received")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_best_bid_participant_id = ProtoField.new("Odd Lot Best Bid Participant Id", "siac.cqs.output.cta.v2.11.b.oddlotbestbidparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant that submitted the Best Odd Lot Bid on a consolidated basis")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_best_bid_quote_price = ProtoField.new("Odd Lot Best Bid Quote Price", "siac.cqs.output.cta.v2.11.b.oddlotbestbidquoteprice", ftypes.DOUBLE, nil, nil, nil, "Long, implied 6 decimal places. Represents the Best Odd Lot Bid Price on a consolidated basis")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_best_bid_quote_size = ProtoField.new("Odd Lot Best Bid Quote Size", "siac.cqs.output.cta.v2.11.b.oddlotbestbidquotesize", ftypes.UINT8, nil, nil, nil, "Represents the Best Odd Lot Bid Size associated with the Best Bid Price on a consolidated basis")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_best_offer_participant_id = ProtoField.new("Odd Lot Best Offer Participant Id", "siac.cqs.output.cta.v2.11.b.oddlotbestofferparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant that submitted the Best Odd Lot Offer on a consolidated basis")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_best_offer_quote_price = ProtoField.new("Odd Lot Best Offer Quote Price", "siac.cqs.output.cta.v2.11.b.oddlotbestofferquoteprice", ftypes.DOUBLE, nil, nil, nil, "Long, implied 6 decimal places. Represents the Best Odd Lot Offer Price on a consolidated basis")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_best_offer_quote_size = ProtoField.new("Odd Lot Best Offer Quote Size", "siac.cqs.output.cta.v2.11.b.oddlotbestofferquotesize", ftypes.UINT8, nil, nil, nil, "Represents the Best Odd Lot Offer Size associated with the Best Offer Price on a consolidated basis")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_bid_extended_quote_appendage = ProtoField.new("Odd Lot Bid Extended Quote Appendage", "siac.cqs.output.cta.v2.11.b.oddlotbidextendedquoteappendage", ftypes.STRING, nil, nil, nil, "Repeating Odd Lot Extended Quote Appendage for the bid side")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_bid_long_quote_appendage = ProtoField.new("Odd Lot Bid Long Quote Appendage", "siac.cqs.output.cta.v2.11.b.oddlotbidlongquoteappendage", ftypes.STRING, nil, nil, nil, "Repeating Odd Lot Long Quote Appendage for the bid side")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_bid_short_quote_appendage = ProtoField.new("Odd Lot Bid Short Quote Appendage", "siac.cqs.output.cta.v2.11.b.oddlotbidshortquoteappendage", ftypes.STRING, nil, nil, nil, "Repeating Odd Lot Short Quote Appendage for the bid side")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_finra_best_bid_market_maker_id = ProtoField.new("Odd Lot Finra Best Bid Market Maker Id", "siac.cqs.output.cta.v2.11.b.oddlotfinrabestbidmarketmakerid", ftypes.STRING, nil, nil, nil, "Identifier of the FINRA ADF Market Maker that had the FINRA Best Odd Lot Bid")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_finra_best_offer_market_maker_id = ProtoField.new("Odd Lot Finra Best Offer Market Maker Id", "siac.cqs.output.cta.v2.11.b.oddlotfinrabestoffermarketmakerid", ftypes.STRING, nil, nil, nil, "Identifier of the FINRA ADF Market Maker that had the FINRA Best Odd Lot Offer")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_finra_market_maker_id = ProtoField.new("Odd Lot Finra Market Maker Id", "siac.cqs.output.cta.v2.11.b.oddlotfinramarketmakerid", ftypes.STRING, nil, nil, nil, "Identifier of the FINRA ADF Market Maker associated with the respective FINRA Odd Lot Bid or Offer")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_offer_extended_quote_appendage = ProtoField.new("Odd Lot Offer Extended Quote Appendage", "siac.cqs.output.cta.v2.11.b.oddlotofferextendedquoteappendage", ftypes.STRING, nil, nil, nil, "Repeating Odd Lot Extended Quote Appendage for the offer side")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_offer_long_quote_appendage = ProtoField.new("Odd Lot Offer Long Quote Appendage", "siac.cqs.output.cta.v2.11.b.oddlotofferlongquoteappendage", ftypes.STRING, nil, nil, nil, "Repeating Odd Lot Long Quote Appendage for the offer side")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_offer_short_quote_appendage = ProtoField.new("Odd Lot Offer Short Quote Appendage", "siac.cqs.output.cta.v2.11.b.oddlotoffershortquoteappendage", ftypes.STRING, nil, nil, nil, "Repeating Odd Lot Short Quote Appendage for the offer side")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_quote_participant_id = ProtoField.new("Odd Lot Quote Participant Id", "siac.cqs.output.cta.v2.11.b.oddlotquoteparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant that generated the odd lot quote")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_quote_price_long = ProtoField.new("Odd Lot Quote Price Long", "siac.cqs.output.cta.v2.11.b.oddlotquotepricelong", ftypes.DOUBLE, nil, nil, nil, "Odd Lot Quote Price, Long: implied 6 decimal places. Represents the price associated with an odd lot bid or offer")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_quote_price_short = ProtoField.new("Odd Lot Quote Price Short", "siac.cqs.output.cta.v2.11.b.oddlotquotepriceshort", ftypes.DOUBLE, nil, nil, nil, "Odd Lot Quote Price, Short: implied 2 decimal places. Represents the price associated with an odd lot bid or offer")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_quote_size = ProtoField.new("Odd Lot Quote Size", "siac.cqs.output.cta.v2.11.b.oddlotquotesize", ftypes.UINT8, nil, nil, nil, "Represents the size associated with an odd lot bid or offer, in shares; zero removes a previously reported odd lot bid or offer at that price")
omi_siac_cqs_output_cta_v2_11_b.fields.offer_price_long = ProtoField.new("Offer Price Long", "siac.cqs.output.cta.v2.11.b.offerpricelong", ftypes.DOUBLE, nil, nil, nil, "Represents the lowest price acceptable to a prospective seller at a particular time for a security. Has implied 6 decimal places")
omi_siac_cqs_output_cta_v2_11_b.fields.offer_price_short = ProtoField.new("Offer Price Short", "siac.cqs.output.cta.v2.11.b.offerpriceshort", ftypes.DOUBLE, nil, nil, nil, "Represents the lowest price acceptable to a prospective seller at a particular time for a security. Has implied 2 decimal places")
omi_siac_cqs_output_cta_v2_11_b.fields.offer_price_upper_limit_price_band = ProtoField.new("Offer Price Upper Limit Price Band", "siac.cqs.output.cta.v2.11.b.offerpriceupperlimitpriceband", ftypes.DOUBLE, nil, nil, nil, "Offer Price represents the lowest price acceptable to a prospective seller at a particular time for a security; Upper Limit Price Band represents the upper price band value when Security Status Indicator is Limit Up-Limit Down Price Band")
omi_siac_cqs_output_cta_v2_11_b.fields.offer_size_long = ProtoField.new("Offer Size Long", "siac.cqs.output.cta.v2.11.b.offersizelong", ftypes.UINT32, nil, nil, nil, "Identifies the number of shares for a symbol rounded down to the nearest multiple of its Round Lot Size")
omi_siac_cqs_output_cta_v2_11_b.fields.offer_size_short = ProtoField.new("Offer Size Short", "siac.cqs.output.cta.v2.11.b.offersizeshort", ftypes.UINT16, nil, nil, nil, "Identifies the number of shares for a symbol rounded down to the nearest multiple of its Round Lot Size")
omi_siac_cqs_output_cta_v2_11_b.fields.participant_id = ProtoField.new("Participant Id", "siac.cqs.output.cta.v2.11.b.participantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant or Processor that generated the message")
omi_siac_cqs_output_cta_v2_11_b.fields.participant_reference_number = ProtoField.new("Participant Reference Number", "siac.cqs.output.cta.v2.11.b.participantreferencenumber", ftypes.INT64, nil, nil, nil, "Participant Reference Number is a pass-thru of the inbound Participant Reference number assigned to a transaction")
omi_siac_cqs_output_cta_v2_11_b.fields.primary_listing_market_participant_id = ProtoField.new("Primary Listing Market Participant Id", "siac.cqs.output.cta.v2.11.b.primarylistingmarketparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Primary Listing Market for a security")
omi_siac_cqs_output_cta_v2_11_b.fields.primary_listing_market_previous_closing_price = ProtoField.new("Primary Listing Market Previous Closing Price", "siac.cqs.output.cta.v2.11.b.primarylistingmarketpreviousclosingprice", ftypes.DOUBLE, nil, nil, nil, "Primary Listing Market Previous Closing Price. Has implied 6 decimal places")
omi_siac_cqs_output_cta_v2_11_b.fields.prior_security_symbol = ProtoField.new("Prior Security Symbol", "siac.cqs.output.cta.v2.11.b.priorsecuritysymbol", ftypes.STRING, nil, nil, nil, "Contains the prior security symbol, left justified, space filled")
omi_siac_cqs_output_cta_v2_11_b.fields.quote_condition = ProtoField.new("Quote Condition", "siac.cqs.output.cta.v2.11.b.quotecondition", ftypes.STRING, nil, nil, nil, "Denotes a particular condition applicable to the quote used to determine whether a quote qualifies for the Best Bid and Best Offer calculation")
omi_siac_cqs_output_cta_v2_11_b.fields.quote_message = ProtoField.new("Quote Message", "siac.cqs.output.cta.v2.11.b.quotemessage", ftypes.STRING, nil, nil, nil, "Quote Category")
omi_siac_cqs_output_cta_v2_11_b.fields.quote_message_type = ProtoField.new("Quote Message Type", "siac.cqs.output.cta.v2.11.b.quotemessagetype", ftypes.STRING, nil, nil, nil, "Identifies the type of Quote message")
omi_siac_cqs_output_cta_v2_11_b.fields.reserved = ProtoField.new("Reserved", "siac.cqs.output.cta.v2.11.b.reserved", ftypes.BYTES, nil, nil, nil, "Space-filled. Field is reserved for future use")
omi_siac_cqs_output_cta_v2_11_b.fields.reserved_128 = ProtoField.new("Reserved 128", "siac.cqs.output.cta.v2.11.b.reserved128", ftypes.BYTES, nil, nil, nil, "Space-filled. Field is reserved for future use")
omi_siac_cqs_output_cta_v2_11_b.fields.reserved_62 = ProtoField.new("Reserved 62", "siac.cqs.output.cta.v2.11.b.reserved62", ftypes.BYTES, nil, nil, nil, "Space-filled. Field is reserved for future use")
omi_siac_cqs_output_cta_v2_11_b.fields.retail_interest_indicator = ProtoField.new("Retail Interest Indicator", "siac.cqs.output.cta.v2.11.b.retailinterestindicator", ftypes.STRING, nil, nil, nil, "Identifies Retail Price Improvement interest priced better than the Protected Best Bid or Offer by a minimum of $0.001")
omi_siac_cqs_output_cta_v2_11_b.fields.retransmission_indicator = ProtoField.new("Retransmission Indicator", "siac.cqs.output.cta.v2.11.b.retransmissionindicator", ftypes.STRING)
omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_bid_price_long = ProtoField.new("Round Lot Bid Price Long", "siac.cqs.output.cta.v2.11.b.roundlotbidpricelong", ftypes.DOUBLE, nil, nil, nil, "Round Lot Bid Price, Long: implied 6 decimal places. Represents the highest protected bid price for a Participant at a particular time for a security")
omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_bid_price_lower_limit_price_band = ProtoField.new("Round Lot Bid Price Lower Limit Price Band", "siac.cqs.output.cta.v2.11.b.roundlotbidpricelowerlimitpriceband", ftypes.DOUBLE, nil, nil, nil, "Implied 6 decimal places. Round Lot Bid Price, or the Lower Limit Price Band when the Security Status Indicator is Limit Up-Limit Down Price Band")
omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_bid_price_short = ProtoField.new("Round Lot Bid Price Short", "siac.cqs.output.cta.v2.11.b.roundlotbidpriceshort", ftypes.DOUBLE, nil, nil, nil, "Round Lot Bid Price, Short: implied 2 decimal places. Represents the highest protected bid price for a Participant at a particular time for a security")
omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_bid_size_long = ProtoField.new("Round Lot Bid Size Long", "siac.cqs.output.cta.v2.11.b.roundlotbidsizelong", ftypes.UINT32, nil, nil, nil, "Round Lot Bid Size, Integer. Number of shares rounded down to the nearest multiple of the symbol's Round Lot Size")
omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_bid_size_short = ProtoField.new("Round Lot Bid Size Short", "siac.cqs.output.cta.v2.11.b.roundlotbidsizeshort", ftypes.UINT16, nil, nil, nil, "Round Lot Bid Size, Short. Number of shares rounded down to the nearest multiple of the symbol's Round Lot Size")
omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_offer_price_long = ProtoField.new("Round Lot Offer Price Long", "siac.cqs.output.cta.v2.11.b.roundlotofferpricelong", ftypes.DOUBLE, nil, nil, nil, "Round Lot Offer Price, Long: implied 6 decimal places. Represents the lowest protected offer price for a Participant at a particular time for a security")
omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_offer_price_short = ProtoField.new("Round Lot Offer Price Short", "siac.cqs.output.cta.v2.11.b.roundlotofferpriceshort", ftypes.DOUBLE, nil, nil, nil, "Round Lot Offer Price, Short: implied 2 decimal places. Represents the lowest protected offer price for a Participant at a particular time for a security")
omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_offer_price_upper_limit_price_band = ProtoField.new("Round Lot Offer Price Upper Limit Price Band", "siac.cqs.output.cta.v2.11.b.roundlotofferpriceupperlimitpriceband", ftypes.DOUBLE, nil, nil, nil, "Implied 6 decimal places. Round Lot Offer Price, or the Upper Limit Price Band when the Security Status Indicator is Limit Up-Limit Down Price Band")
omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_offer_size_long = ProtoField.new("Round Lot Offer Size Long", "siac.cqs.output.cta.v2.11.b.roundlotoffersizelong", ftypes.UINT32, nil, nil, nil, "Round Lot Offer Size, Integer. Number of shares rounded down to the nearest multiple of the symbol's Round Lot Size")
omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_offer_size_short = ProtoField.new("Round Lot Offer Size Short", "siac.cqs.output.cta.v2.11.b.roundlotoffersizeshort", ftypes.UINT16, nil, nil, nil, "Round Lot Offer Size, Short. Number of shares rounded down to the nearest multiple of the symbol's Round Lot Size")
omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_size = ProtoField.new("Round Lot Size", "siac.cqs.output.cta.v2.11.b.roundlotsize", ftypes.UINT16, nil, nil, nil, "Round-lot size for a symbol can consist of 1, 10, 40 or 100 shares")
omi_siac_cqs_output_cta_v2_11_b.fields.second_reserved = ProtoField.new("Second Reserved", "siac.cqs.output.cta.v2.11.b.secondreserved", ftypes.BYTES, nil, nil, nil, "Space-filled. Field is reserved for future use")
omi_siac_cqs_output_cta_v2_11_b.fields.seconds_utc = ProtoField.new("Seconds", "siac.cqs.output.cta.v2.11.b.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Contains The Number Seconds From Epoch 111970000000 Utc")
omi_siac_cqs_output_cta_v2_11_b.fields.seconds = ProtoField.new("Seconds", "siac.cqs.output.cta.v2.11.b.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Contains The Number Seconds From Epoch 111970000000 Utc")
omi_siac_cqs_output_cta_v2_11_b.fields.security_status_indicator = ProtoField.new("Security Status Indicator", "siac.cqs.output.cta.v2.11.b.securitystatusindicator", ftypes.STRING, nil, nil, nil, "Reports trading suspensions, price indications, trading range indications, LULD Price Bands and Market Wide Circuit Breaker activity")
omi_siac_cqs_output_cta_v2_11_b.fields.security_symbol = ProtoField.new("Security Symbol", "siac.cqs.output.cta.v2.11.b.securitysymbol", ftypes.STRING, nil, nil, nil, "Contains the security symbol. Left justified, space-filled")
omi_siac_cqs_output_cta_v2_11_b.fields.security_symbol_5 = ProtoField.new("Security Symbol 5", "siac.cqs.output.cta.v2.11.b.securitysymbol5", ftypes.STRING, nil, nil, nil, "Contains the security symbol. Left justified, space-filled")
omi_siac_cqs_output_cta_v2_11_b.fields.settlement_condition = ProtoField.new("Settlement Condition", "siac.cqs.output.cta.v2.11.b.settlementcondition", ftypes.STRING, nil, nil, nil, "Identifies the settlement condition for a security")
omi_siac_cqs_output_cta_v2_11_b.fields.short_sale_restriction_indicator = ProtoField.new("Short Sale Restriction Indicator", "siac.cqs.output.cta.v2.11.b.shortsalerestrictionindicator", ftypes.STRING, nil, nil, nil, "Identifies whether or not a Short Sale Restriction is in effect")
omi_siac_cqs_output_cta_v2_11_b.fields.sip_block_timestamp_utc = ProtoField.new("SIP Block Timestamp", "siac.cqs.output.cta.v2.11.b.sipblocktimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Cta packet timestamp")
omi_siac_cqs_output_cta_v2_11_b.fields.sip_block_timestamp = ProtoField.new("SIP Block Timestamp", "siac.cqs.output.cta.v2.11.b.sipblocktimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Cta packet timestamp")
omi_siac_cqs_output_cta_v2_11_b.fields.sip_generated_message_identifier = ProtoField.new("Sip Generated Message Identifier", "siac.cqs.output.cta.v2.11.b.sipgeneratedmessageidentifier", ftypes.STRING, nil, nil, nil, "Identifies CQS as the originator of a message")
omi_siac_cqs_output_cta_v2_11_b.fields.test = ProtoField.new("Test", "siac.cqs.output.cta.v2.11.b.test", ftypes.STRING, nil, nil, nil, "Identifies whether the security symbol is a test symbol")
omi_siac_cqs_output_cta_v2_11_b.fields.timestamp_1_utc = ProtoField.new("Timestamp 1", "siac.cqs.output.cta.v2.11.b.timestamp1.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_siac_cqs_output_cta_v2_11_b.fields.timestamp_1 = ProtoField.new("Timestamp 1", "siac.cqs.output.cta.v2.11.b.timestamp1", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_siac_cqs_output_cta_v2_11_b.fields.timestamp_2_utc = ProtoField.new("Timestamp 2", "siac.cqs.output.cta.v2.11.b.timestamp2.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_siac_cqs_output_cta_v2_11_b.fields.timestamp_2 = ProtoField.new("Timestamp 2", "siac.cqs.output.cta.v2.11.b.timestamp2", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_siac_cqs_output_cta_v2_11_b.fields.transaction_id = ProtoField.new("Transaction Id", "siac.cqs.output.cta.v2.11.b.transactionid", ftypes.UINT32, nil, nil, nil, "The Transaction ID will be populated by CQS and is Reserved for Internal Use only")
omi_siac_cqs_output_cta_v2_11_b.fields.version = ProtoField.new("Version", "siac.cqs.output.cta.v2.11.b.version", ftypes.UINT8, nil, nil, nil, "Designates The Cta Binary Version")

-- Siac Cqs Output Cta 2.11.b Framing
omi_siac_cqs_output_cta_v2_11_b.fields.block_header = ProtoField.new("Block Header", "siac.cqs.output.cta.v2.11.b.blockheader", ftypes.STRING, nil, nil, nil, "Cta Output packet header")
omi_siac_cqs_output_cta_v2_11_b.fields.message = ProtoField.new("Message", "siac.cqs.output.cta.v2.11.b.message", ftypes.STRING, nil, nil, nil, "Repeating message block")
omi_siac_cqs_output_cta_v2_11_b.fields.packet = ProtoField.new("Packet", "siac.cqs.output.cta.v2.11.b.packet", ftypes.STRING, nil, nil, nil, "Cta Udp Packet")

-- Siac Cqs Output 2.11.b Application Messages
omi_siac_cqs_output_cta_v2_11_b.fields.auction_status_message = ProtoField.new("Auction Status Message", "siac.cqs.output.cta.v2.11.b.auctionstatusmessage", ftypes.STRING, nil, nil, nil, "Used when a Participant in a CTA eligible security, Local Issue or Bonds reports requires Auction Information")
omi_siac_cqs_output_cta_v2_11_b.fields.disaster_recovery_data_center_activation_message = ProtoField.new("Disaster Recovery Data Center Activation Message", "siac.cqs.output.cta.v2.11.b.disasterrecoverydatacenteractivationmessage", ftypes.STRING)
omi_siac_cqs_output_cta_v2_11_b.fields.end_of_day_message = ProtoField.new("End Of Day Message", "siac.cqs.output.cta.v2.11.b.endofdaymessage", ftypes.STRING)
omi_siac_cqs_output_cta_v2_11_b.fields.finra_close_message = ProtoField.new("Finra Close Message", "siac.cqs.output.cta.v2.11.b.finraclosemessage", ftypes.STRING)
omi_siac_cqs_output_cta_v2_11_b.fields.finra_open_message = ProtoField.new("Finra Open Message", "siac.cqs.output.cta.v2.11.b.finraopenmessage", ftypes.STRING)
omi_siac_cqs_output_cta_v2_11_b.fields.line_integrity_message = ProtoField.new("Line Integrity Message", "siac.cqs.output.cta.v2.11.b.lineintegritymessage", ftypes.STRING)
omi_siac_cqs_output_cta_v2_11_b.fields.long_quote_message = ProtoField.new("Long Quote Message", "siac.cqs.output.cta.v2.11.b.longquotemessage", ftypes.STRING, nil, nil, nil, "Reports quote data for a CTA eligible Equity, Local Issue or Bonds, including trading suspensions, price indications and trading range indications")
omi_siac_cqs_output_cta_v2_11_b.fields.market_wide_circuit_breaker_decline_level_status_message = ProtoField.new("Market Wide Circuit Breaker Decline Level Status Message", "siac.cqs.output.cta.v2.11.b.marketwidecircuitbreakerdeclinelevelstatusmessage", ftypes.STRING, nil, nil, nil, "Reports the calculated Level 1, Level 2 and Level 3 threshold values for the current trading day necessary to trigger a circuit breaker")
omi_siac_cqs_output_cta_v2_11_b.fields.market_wide_circuit_breaker_status_message = ProtoField.new("Market Wide Circuit Breaker Status Message", "siac.cqs.output.cta.v2.11.b.marketwidecircuitbreakerstatusmessage", ftypes.STRING, nil, nil, nil, "Reports the Market-Wide Circuit Breaker threshold Level that has been breached")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_extended_quote_message = ProtoField.new("Odd Lot Extended Quote Message", "siac.cqs.output.cta.v2.11.b.oddlotextendedquotemessage", ftypes.STRING, nil, nil, nil, "Reports odd lot bids and offers via the optional repeatable Odd Lot Extended Quote Appendages; an odd lot quote from any Participant including FINRA ADF can be published via this message")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_long_quote_message = ProtoField.new("Odd Lot Long Quote Message", "siac.cqs.output.cta.v2.11.b.oddlotlongquotemessage", ftypes.STRING, nil, nil, nil, "Reports odd lot bids and offers via the optional repeatable Odd Lot Long Quote Appendages; not used for FINRA ADF")
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_short_quote_message = ProtoField.new("Odd Lot Short Quote Message", "siac.cqs.output.cta.v2.11.b.oddlotshortquotemessage", ftypes.STRING, nil, nil, nil, "Reports odd lot bids and offers via the optional repeatable Odd Lot Short Quote Appendages if the quote meets all the criteria and message format requirements, otherwise Odd Lot Long Quote message is used; not used for FINRA ADF")
omi_siac_cqs_output_cta_v2_11_b.fields.reset_block_sequence_number_message = ProtoField.new("Reset Block Sequence Number Message", "siac.cqs.output.cta.v2.11.b.resetblocksequencenumbermessage", ftypes.STRING)
omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_finra_adf_quote_message = ProtoField.new("Round Lot Finra Adf Quote Message", "siac.cqs.output.cta.v2.11.b.roundlotfinraadfquotemessage", ftypes.STRING, nil, nil, nil, "Used only by FINRA to report the FINRA Best Bid and FINRA Best Offer for their Market Makers, inclusive of changes to any existing FINRA BBO; odd lot bids and offers for one or more Participants can be included via the optional odd lot quote appendages")
omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_long_quote_message = ProtoField.new("Round Lot Long Quote Message", "siac.cqs.output.cta.v2.11.b.roundlotlongquotemessage", ftypes.STRING, nil, nil, nil, "Reports round lot quotes for a symbol, and security status updates for halts, LULD Price Bands, price indications and trading range indications; odd lot bids and offers for one or more Participants can be included via the optional odd lot quote appendages")
omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_short_quote_message = ProtoField.new("Round Lot Short Quote Message", "siac.cqs.output.cta.v2.11.b.roundlotshortquotemessage", ftypes.STRING, nil, nil, nil, "Reports round lot quotes for a symbol if the quote meets all the criteria and message format requirements, otherwise Round Lot Long Quote message is used; odd lot bids and offers for one or more Participants can be included via the optional odd lot quote appendages")
omi_siac_cqs_output_cta_v2_11_b.fields.short_quote_message = ProtoField.new("Short Quote Message", "siac.cqs.output.cta.v2.11.b.shortquotemessage", ftypes.STRING, nil, nil, nil, "Reports Bid and Offer quote information for CTA eligible Equity only if the quote meets all criteria and message format requirements")
omi_siac_cqs_output_cta_v2_11_b.fields.special_long_quote_message = ProtoField.new("Special Long Quote Message", "siac.cqs.output.cta.v2.11.b.speciallongquotemessage", ftypes.STRING, nil, nil, nil, "Used only by FINRA to report the FINRA Best Bid and FINRA Best Offer for their Market Makers for CTA eligible Equity, Local Issue or Bond information inclusive of changes to any existing FINRA BBO")
omi_siac_cqs_output_cta_v2_11_b.fields.start_of_day_message = ProtoField.new("Start Of Day Message", "siac.cqs.output.cta.v2.11.b.startofdaymessage", ftypes.STRING)
omi_siac_cqs_output_cta_v2_11_b.fields.symbol_reference_data_message = ProtoField.new("Symbol Reference Data Message", "siac.cqs.output.cta.v2.11.b.symbolreferencedatamessage", ftypes.STRING)

-- Siac Cqs Output Cta 2.11.b Generated Fields
omi_siac_cqs_output_cta_v2_11_b.fields.message_index = ProtoField.new("Message Index", "siac.cqs.output.cta.v2.11.b.messageindex", ftypes.UINT16)
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_bid_extended_quote_appendage_index = ProtoField.new("Odd Lot Bid Extended Quote Appendage Index", "siac.cqs.output.cta.v2.11.b.oddlotbidextendedquoteappendageindex", ftypes.UINT16)
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_bid_long_quote_appendage_index = ProtoField.new("Odd Lot Bid Long Quote Appendage Index", "siac.cqs.output.cta.v2.11.b.oddlotbidlongquoteappendageindex", ftypes.UINT16)
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_bid_short_quote_appendage_index = ProtoField.new("Odd Lot Bid Short Quote Appendage Index", "siac.cqs.output.cta.v2.11.b.oddlotbidshortquoteappendageindex", ftypes.UINT16)
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_offer_extended_quote_appendage_index = ProtoField.new("Odd Lot Offer Extended Quote Appendage Index", "siac.cqs.output.cta.v2.11.b.oddlotofferextendedquoteappendageindex", ftypes.UINT16)
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_offer_long_quote_appendage_index = ProtoField.new("Odd Lot Offer Long Quote Appendage Index", "siac.cqs.output.cta.v2.11.b.oddlotofferlongquoteappendageindex", ftypes.UINT16)
omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_offer_short_quote_appendage_index = ProtoField.new("Odd Lot Offer Short Quote Appendage Index", "siac.cqs.output.cta.v2.11.b.oddlotoffershortquoteappendageindex", ftypes.UINT16)
omi_siac_cqs_output_cta_v2_11_b.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "siac.cqs.output.cta.v2.11.b.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_siac_cqs_output_cta_v2_11_b.experts.undecoded = ProtoExpert.new("siac.cqs.output.cta.v2.11.b.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_siac_cqs_output_cta_v2_11_b.experts.trailing_bytes = ProtoExpert.new("siac.cqs.output.cta.v2.11.b.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_siac_cqs_output_cta_v2_11_b.experts.block_checksum_incorrect = ProtoExpert.new("siac.cqs.output.cta.v2.11.b.blockchecksumincorrect", "Block Checksum incorrect: not the checksum of the bytes it covers", expert.group.CHECKSUM, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Siac Cqs Output Cta 2.11.b Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
siac_cqs_output_cta_v2_11_b.timestamp_format = 3

-- Checksums are verified only where the reader asks
siac_cqs_output_cta_v2_11_b.verify_checksums = false


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Siac Cqs Output Cta 2.11.b Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.repeating_groups = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Siac Cqs Output Cta 2.11.b Show Options
omi_siac_cqs_output_cta_v2_11_b.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_siac_cqs_output_cta_v2_11_b.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_siac_cqs_output_cta_v2_11_b.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_siac_cqs_output_cta_v2_11_b.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_siac_cqs_output_cta_v2_11_b.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_siac_cqs_output_cta_v2_11_b.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_siac_cqs_output_cta_v2_11_b.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_siac_cqs_output_cta_v2_11_b.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

omi_siac_cqs_output_cta_v2_11_b.prefs.verify_checksums = Pref.bool("Verify Checksums", false, "Compute each checksum the protocol carries and compare it with the one sent. Off by default: a capture taken on the sending host often holds checksums filled in after it was captured")

-- Handle changed preferences
function omi_siac_cqs_output_cta_v2_11_b.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_siac_cqs_output_cta_v2_11_b.prefs.show_application_messages then
    show.application_messages = omi_siac_cqs_output_cta_v2_11_b.prefs.show_application_messages
  end
  if show.headers ~= omi_siac_cqs_output_cta_v2_11_b.prefs.show_headers then
    show.headers = omi_siac_cqs_output_cta_v2_11_b.prefs.show_headers
  end
  if show.padding ~= omi_siac_cqs_output_cta_v2_11_b.prefs.show_padding then
    show.padding = omi_siac_cqs_output_cta_v2_11_b.prefs.show_padding
  end
  if show.repeating_groups ~= omi_siac_cqs_output_cta_v2_11_b.prefs.show_repeating_groups then
    show.repeating_groups = omi_siac_cqs_output_cta_v2_11_b.prefs.show_repeating_groups
  end
  if show.structs ~= omi_siac_cqs_output_cta_v2_11_b.prefs.show_structs then
    show.structs = omi_siac_cqs_output_cta_v2_11_b.prefs.show_structs
  end
  if show.indexes ~= omi_siac_cqs_output_cta_v2_11_b.prefs.show_indexes then
    show.indexes = omi_siac_cqs_output_cta_v2_11_b.prefs.show_indexes
  end
  if show.sequences ~= omi_siac_cqs_output_cta_v2_11_b.prefs.show_sequences then
    show.sequences = omi_siac_cqs_output_cta_v2_11_b.prefs.show_sequences
  end
  if siac_cqs_output_cta_v2_11_b.timestamp_format ~= omi_siac_cqs_output_cta_v2_11_b.prefs.timestamp_format then
    siac_cqs_output_cta_v2_11_b.timestamp_format = omi_siac_cqs_output_cta_v2_11_b.prefs.timestamp_format
  end
  if siac_cqs_output_cta_v2_11_b.verify_checksums ~= omi_siac_cqs_output_cta_v2_11_b.prefs.verify_checksums then
    siac_cqs_output_cta_v2_11_b.verify_checksums = omi_siac_cqs_output_cta_v2_11_b.prefs.verify_checksums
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
-- Siac Cqs Output Cta 2.11.b Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Administrative Message Type: Identifies the type of Administrative message

siac_cqs_output_cta_v2_11_b.administrative_message_type = {}

-- Size: Administrative Message Type
siac_cqs_output_cta_v2_11_b.administrative_message_type.size = 1

-- Parse: Administrative Message Type
siac_cqs_output_cta_v2_11_b.administrative_message_type.parse = TvbRange.string

-- Display: Administrative Message Type
siac_cqs_output_cta_v2_11_b.administrative_message_type.labels = {
  ["S"] = "Administrative Message Type: Symbol Reference Data (S)",
}

siac_cqs_output_cta_v2_11_b.administrative_message_type.display = function(value)
  return siac_cqs_output_cta_v2_11_b.administrative_message_type.labels[value] or "Administrative Message Type: Unknown("..value..")"
end

-- Dissect: Administrative Message Type
siac_cqs_output_cta_v2_11_b.administrative_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.administrative_message_type.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.administrative_message_type.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.administrative_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.administrative_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Lower Threshold Price: Represents the latest lower threshold price of the Auction
-- Collar

siac_cqs_output_cta_v2_11_b.auction_collar_lower_threshold_price = {}

-- Size: Auction Collar Lower Threshold Price
siac_cqs_output_cta_v2_11_b.auction_collar_lower_threshold_price.size = 8

-- Parse: Auction Collar Lower Threshold Price
siac_cqs_output_cta_v2_11_b.auction_collar_lower_threshold_price.parse = TvbRange.uint64

-- Display: Auction Collar Lower Threshold Price
siac_cqs_output_cta_v2_11_b.auction_collar_lower_threshold_price.display = function(value)
  return "Auction Collar Lower Threshold Price: "..value
end

-- Translate: Auction Collar Lower Threshold Price
siac_cqs_output_cta_v2_11_b.auction_collar_lower_threshold_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Lower Threshold Price
siac_cqs_output_cta_v2_11_b.auction_collar_lower_threshold_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.auction_collar_lower_threshold_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.auction_collar_lower_threshold_price.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.auction_collar_lower_threshold_price.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.auction_collar_lower_threshold_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.auction_collar_lower_threshold_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Reference Price: Represents the price used by the exchange to establish the
-- Auction Collar

siac_cqs_output_cta_v2_11_b.auction_collar_reference_price = {}

-- Size: Auction Collar Reference Price
siac_cqs_output_cta_v2_11_b.auction_collar_reference_price.size = 8

-- Parse: Auction Collar Reference Price
siac_cqs_output_cta_v2_11_b.auction_collar_reference_price.parse = TvbRange.uint64

-- Display: Auction Collar Reference Price
siac_cqs_output_cta_v2_11_b.auction_collar_reference_price.display = function(value)
  return "Auction Collar Reference Price: "..value
end

-- Translate: Auction Collar Reference Price
siac_cqs_output_cta_v2_11_b.auction_collar_reference_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Reference Price
siac_cqs_output_cta_v2_11_b.auction_collar_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.auction_collar_reference_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.auction_collar_reference_price.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.auction_collar_reference_price.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.auction_collar_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.auction_collar_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Upper Threshold Price: Represents the latest upper threshold price of the Auction
-- Collar

siac_cqs_output_cta_v2_11_b.auction_collar_upper_threshold_price = {}

-- Size: Auction Collar Upper Threshold Price
siac_cqs_output_cta_v2_11_b.auction_collar_upper_threshold_price.size = 8

-- Parse: Auction Collar Upper Threshold Price
siac_cqs_output_cta_v2_11_b.auction_collar_upper_threshold_price.parse = TvbRange.uint64

-- Display: Auction Collar Upper Threshold Price
siac_cqs_output_cta_v2_11_b.auction_collar_upper_threshold_price.display = function(value)
  return "Auction Collar Upper Threshold Price: "..value
end

-- Translate: Auction Collar Upper Threshold Price
siac_cqs_output_cta_v2_11_b.auction_collar_upper_threshold_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Upper Threshold Price
siac_cqs_output_cta_v2_11_b.auction_collar_upper_threshold_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.auction_collar_upper_threshold_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.auction_collar_upper_threshold_price.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.auction_collar_upper_threshold_price.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.auction_collar_upper_threshold_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.auction_collar_upper_threshold_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Participant Id: Identifies the Participant that submitted the Best Bid on a consolidated
-- basis

siac_cqs_output_cta_v2_11_b.best_bid_participant_id = {}

-- Size: Best Bid Participant Id
siac_cqs_output_cta_v2_11_b.best_bid_participant_id.size = 1

-- Parse: Best Bid Participant Id
siac_cqs_output_cta_v2_11_b.best_bid_participant_id.parse = TvbRange.string

-- Display: Best Bid Participant Id
siac_cqs_output_cta_v2_11_b.best_bid_participant_id.display = function(value)
  return "Best Bid Participant Id: "..value
end

-- Dissect: Best Bid Participant Id
siac_cqs_output_cta_v2_11_b.best_bid_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.best_bid_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.best_bid_participant_id.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.best_bid_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.best_bid_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Price Long: Represents the Best Bid Price on a consolidated basis

siac_cqs_output_cta_v2_11_b.best_bid_price_long = {}

-- Size: Best Bid Price Long
siac_cqs_output_cta_v2_11_b.best_bid_price_long.size = 8

-- Parse: Best Bid Price Long
siac_cqs_output_cta_v2_11_b.best_bid_price_long.parse = TvbRange.uint64

-- Display: Best Bid Price Long
siac_cqs_output_cta_v2_11_b.best_bid_price_long.display = function(value)
  return "Best Bid Price Long: "..value
end

-- Translate: Best Bid Price Long
siac_cqs_output_cta_v2_11_b.best_bid_price_long.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Best Bid Price Long
siac_cqs_output_cta_v2_11_b.best_bid_price_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.best_bid_price_long.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.best_bid_price_long.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.best_bid_price_long.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.best_bid_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.best_bid_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Price Short: Represents the Best Bid Price on a consolidated basis. Has implied 2
-- decimal places

siac_cqs_output_cta_v2_11_b.best_bid_price_short = {}

-- Size: Best Bid Price Short
siac_cqs_output_cta_v2_11_b.best_bid_price_short.size = 2

-- Parse: Best Bid Price Short
siac_cqs_output_cta_v2_11_b.best_bid_price_short.parse = TvbRange.uint

-- Display: Best Bid Price Short
siac_cqs_output_cta_v2_11_b.best_bid_price_short.display = function(value)
  return "Best Bid Price Short: "..value
end

-- Translate: Best Bid Price Short
siac_cqs_output_cta_v2_11_b.best_bid_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Best Bid Price Short
siac_cqs_output_cta_v2_11_b.best_bid_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.best_bid_price_short.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.best_bid_price_short.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.best_bid_price_short.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.best_bid_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.best_bid_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Quote Condition: Identifies the Quote Condition associated with the Best Bid Price on a
-- consolidated basis

siac_cqs_output_cta_v2_11_b.best_bid_quote_condition = {}

-- Size: Best Bid Quote Condition
siac_cqs_output_cta_v2_11_b.best_bid_quote_condition.size = 1

-- Parse: Best Bid Quote Condition
siac_cqs_output_cta_v2_11_b.best_bid_quote_condition.parse = TvbRange.string

-- Display: Best Bid Quote Condition
siac_cqs_output_cta_v2_11_b.best_bid_quote_condition.display = function(value)
  return "Best Bid Quote Condition: "..value
end

-- Dissect: Best Bid Quote Condition
siac_cqs_output_cta_v2_11_b.best_bid_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.best_bid_quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.best_bid_quote_condition.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.best_bid_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.best_bid_quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Size Long: Represents the Best Bid Size associated with the Best Bid Price on a
-- consolidated basis

siac_cqs_output_cta_v2_11_b.best_bid_size_long = {}

-- Size: Best Bid Size Long
siac_cqs_output_cta_v2_11_b.best_bid_size_long.size = 4

-- Parse: Best Bid Size Long
siac_cqs_output_cta_v2_11_b.best_bid_size_long.parse = TvbRange.uint

-- Display: Best Bid Size Long
siac_cqs_output_cta_v2_11_b.best_bid_size_long.display = function(value)
  return "Best Bid Size Long: "..value
end

-- Dissect: Best Bid Size Long
siac_cqs_output_cta_v2_11_b.best_bid_size_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.best_bid_size_long.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.best_bid_size_long.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.best_bid_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.best_bid_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Bid Size Short: Represents the Best Bid Size associated with the Best Bid Price on a
-- consolidated basis

siac_cqs_output_cta_v2_11_b.best_bid_size_short = {}

-- Size: Best Bid Size Short
siac_cqs_output_cta_v2_11_b.best_bid_size_short.size = 2

-- Parse: Best Bid Size Short
siac_cqs_output_cta_v2_11_b.best_bid_size_short.parse = TvbRange.uint

-- Display: Best Bid Size Short
siac_cqs_output_cta_v2_11_b.best_bid_size_short.display = function(value)
  return "Best Bid Size Short: "..value
end

-- Dissect: Best Bid Size Short
siac_cqs_output_cta_v2_11_b.best_bid_size_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.best_bid_size_short.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.best_bid_size_short.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.best_bid_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.best_bid_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Participant Id: Identifies the Participant that submitted the Best Offer on a
-- consolidated basis

siac_cqs_output_cta_v2_11_b.best_offer_participant_id = {}

-- Size: Best Offer Participant Id
siac_cqs_output_cta_v2_11_b.best_offer_participant_id.size = 1

-- Parse: Best Offer Participant Id
siac_cqs_output_cta_v2_11_b.best_offer_participant_id.parse = TvbRange.string

-- Display: Best Offer Participant Id
siac_cqs_output_cta_v2_11_b.best_offer_participant_id.display = function(value)
  return "Best Offer Participant Id: "..value
end

-- Dissect: Best Offer Participant Id
siac_cqs_output_cta_v2_11_b.best_offer_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.best_offer_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.best_offer_participant_id.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.best_offer_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.best_offer_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Price Long: Represents the Best Offer Price on a consolidated basis

siac_cqs_output_cta_v2_11_b.best_offer_price_long = {}

-- Size: Best Offer Price Long
siac_cqs_output_cta_v2_11_b.best_offer_price_long.size = 8

-- Parse: Best Offer Price Long
siac_cqs_output_cta_v2_11_b.best_offer_price_long.parse = TvbRange.uint64

-- Display: Best Offer Price Long
siac_cqs_output_cta_v2_11_b.best_offer_price_long.display = function(value)
  return "Best Offer Price Long: "..value
end

-- Translate: Best Offer Price Long
siac_cqs_output_cta_v2_11_b.best_offer_price_long.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Best Offer Price Long
siac_cqs_output_cta_v2_11_b.best_offer_price_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.best_offer_price_long.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.best_offer_price_long.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.best_offer_price_long.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.best_offer_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.best_offer_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Price Short: Represents the Best Offer Price on a consolidated basis. Has implied 2
-- decimal places

siac_cqs_output_cta_v2_11_b.best_offer_price_short = {}

-- Size: Best Offer Price Short
siac_cqs_output_cta_v2_11_b.best_offer_price_short.size = 2

-- Parse: Best Offer Price Short
siac_cqs_output_cta_v2_11_b.best_offer_price_short.parse = TvbRange.uint

-- Display: Best Offer Price Short
siac_cqs_output_cta_v2_11_b.best_offer_price_short.display = function(value)
  return "Best Offer Price Short: "..value
end

-- Translate: Best Offer Price Short
siac_cqs_output_cta_v2_11_b.best_offer_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Best Offer Price Short
siac_cqs_output_cta_v2_11_b.best_offer_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.best_offer_price_short.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.best_offer_price_short.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.best_offer_price_short.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.best_offer_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.best_offer_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Quote Condition: Identifies the Quote Condition associated with the Best Offer Price
-- on a consolidated basis

siac_cqs_output_cta_v2_11_b.best_offer_quote_condition = {}

-- Size: Best Offer Quote Condition
siac_cqs_output_cta_v2_11_b.best_offer_quote_condition.size = 1

-- Parse: Best Offer Quote Condition
siac_cqs_output_cta_v2_11_b.best_offer_quote_condition.parse = TvbRange.string

-- Display: Best Offer Quote Condition
siac_cqs_output_cta_v2_11_b.best_offer_quote_condition.display = function(value)
  return "Best Offer Quote Condition: "..value
end

-- Dissect: Best Offer Quote Condition
siac_cqs_output_cta_v2_11_b.best_offer_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.best_offer_quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.best_offer_quote_condition.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.best_offer_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.best_offer_quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Size Long: Represents the Best Offer Size associated with the Best Offer Price on a
-- consolidated basis

siac_cqs_output_cta_v2_11_b.best_offer_size_long = {}

-- Size: Best Offer Size Long
siac_cqs_output_cta_v2_11_b.best_offer_size_long.size = 4

-- Parse: Best Offer Size Long
siac_cqs_output_cta_v2_11_b.best_offer_size_long.parse = TvbRange.uint

-- Display: Best Offer Size Long
siac_cqs_output_cta_v2_11_b.best_offer_size_long.display = function(value)
  return "Best Offer Size Long: "..value
end

-- Dissect: Best Offer Size Long
siac_cqs_output_cta_v2_11_b.best_offer_size_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.best_offer_size_long.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.best_offer_size_long.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.best_offer_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.best_offer_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Offer Size Short: Represents the Best Offer Size associated with the Best Offer Price on a
-- consolidated basis

siac_cqs_output_cta_v2_11_b.best_offer_size_short = {}

-- Size: Best Offer Size Short
siac_cqs_output_cta_v2_11_b.best_offer_size_short.size = 2

-- Parse: Best Offer Size Short
siac_cqs_output_cta_v2_11_b.best_offer_size_short.parse = TvbRange.uint

-- Display: Best Offer Size Short
siac_cqs_output_cta_v2_11_b.best_offer_size_short.display = function(value)
  return "Best Offer Size Short: "..value
end

-- Dissect: Best Offer Size Short
siac_cqs_output_cta_v2_11_b.best_offer_size_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.best_offer_size_short.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.best_offer_size_short.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.best_offer_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.best_offer_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Long: Represents the highest price a prospective buyer is prepared to pay at a
-- particular time for a security. Has implied 6 decimal places

siac_cqs_output_cta_v2_11_b.bid_price_long = {}

-- Size: Bid Price Long
siac_cqs_output_cta_v2_11_b.bid_price_long.size = 8

-- Parse: Bid Price Long
siac_cqs_output_cta_v2_11_b.bid_price_long.parse = TvbRange.uint64

-- Display: Bid Price Long
siac_cqs_output_cta_v2_11_b.bid_price_long.display = function(value)
  return "Bid Price Long: "..value
end

-- Translate: Bid Price Long
siac_cqs_output_cta_v2_11_b.bid_price_long.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Bid Price Long
siac_cqs_output_cta_v2_11_b.bid_price_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.bid_price_long.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.bid_price_long.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.bid_price_long.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.bid_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.bid_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Lower Limit Price Band: Bid Price represents the highest price a prospective buyer is
-- prepared to pay; Lower Limit Price Band represents the lower price band value when Security
-- Status Indicator is Limit Up-Limit Down Price Band

siac_cqs_output_cta_v2_11_b.bid_price_lower_limit_price_band = {}

-- Size: Bid Price Lower Limit Price Band
siac_cqs_output_cta_v2_11_b.bid_price_lower_limit_price_band.size = 8

-- Parse: Bid Price Lower Limit Price Band
siac_cqs_output_cta_v2_11_b.bid_price_lower_limit_price_band.parse = TvbRange.uint64

-- Display: Bid Price Lower Limit Price Band
siac_cqs_output_cta_v2_11_b.bid_price_lower_limit_price_band.display = function(value)
  return "Bid Price Lower Limit Price Band: "..value
end

-- Translate: Bid Price Lower Limit Price Band
siac_cqs_output_cta_v2_11_b.bid_price_lower_limit_price_band.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Bid Price Lower Limit Price Band
siac_cqs_output_cta_v2_11_b.bid_price_lower_limit_price_band.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.bid_price_lower_limit_price_band.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.bid_price_lower_limit_price_band.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.bid_price_lower_limit_price_band.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.bid_price_lower_limit_price_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.bid_price_lower_limit_price_band, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Short: Represents the highest price a prospective buyer is prepared to pay at a
-- particular time for a security. Has implied 2 decimal places

siac_cqs_output_cta_v2_11_b.bid_price_short = {}

-- Size: Bid Price Short
siac_cqs_output_cta_v2_11_b.bid_price_short.size = 2

-- Parse: Bid Price Short
siac_cqs_output_cta_v2_11_b.bid_price_short.parse = TvbRange.uint

-- Display: Bid Price Short
siac_cqs_output_cta_v2_11_b.bid_price_short.display = function(value)
  return "Bid Price Short: "..value
end

-- Translate: Bid Price Short
siac_cqs_output_cta_v2_11_b.bid_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Price Short
siac_cqs_output_cta_v2_11_b.bid_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.bid_price_short.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.bid_price_short.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.bid_price_short.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.bid_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.bid_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Long: Identifies the number of shares for a symbol rounded down to the nearest multiple
-- of its Round Lot Size

siac_cqs_output_cta_v2_11_b.bid_size_long = {}

-- Size: Bid Size Long
siac_cqs_output_cta_v2_11_b.bid_size_long.size = 4

-- Parse: Bid Size Long
siac_cqs_output_cta_v2_11_b.bid_size_long.parse = TvbRange.uint

-- Display: Bid Size Long
siac_cqs_output_cta_v2_11_b.bid_size_long.display = function(value)
  return "Bid Size Long: "..value
end

-- Dissect: Bid Size Long
siac_cqs_output_cta_v2_11_b.bid_size_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.bid_size_long.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.bid_size_long.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.bid_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.bid_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Short: Identifies the number of shares for a symbol rounded down to the nearest multiple
-- of its Round Lot Size

siac_cqs_output_cta_v2_11_b.bid_size_short = {}

-- Size: Bid Size Short
siac_cqs_output_cta_v2_11_b.bid_size_short.size = 2

-- Parse: Bid Size Short
siac_cqs_output_cta_v2_11_b.bid_size_short.parse = TvbRange.uint

-- Display: Bid Size Short
siac_cqs_output_cta_v2_11_b.bid_size_short.display = function(value)
  return "Bid Size Short: "..value
end

-- Dissect: Bid Size Short
siac_cqs_output_cta_v2_11_b.bid_size_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.bid_size_short.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.bid_size_short.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.bid_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.bid_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Checksum: Lower 16 Bits Of The 32 Bit Sum Of All Bytes In The Block Excluding The Block
-- Checksum Field

siac_cqs_output_cta_v2_11_b.block_checksum = {}

-- Size: Block Checksum
siac_cqs_output_cta_v2_11_b.block_checksum.size = 2

-- Parse: Block Checksum
siac_cqs_output_cta_v2_11_b.block_checksum.parse = TvbRange.uint

-- Display: Block Checksum
siac_cqs_output_cta_v2_11_b.block_checksum.display = function(value)
  return "Block Checksum: "..value
end

-- Dissect: Block Checksum
siac_cqs_output_cta_v2_11_b.block_checksum.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.block_checksum.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.block_checksum.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.block_checksum.display(value, buffer, offset, packet, parent)

  local item = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.block_checksum, range, value, display)

  -- Verified only where the reader asks: the sum of the bytes covered, its own left out
  if siac_cqs_output_cta_v2_11_b.verify_checksums then
    local start = offset - 18
    local computed = checksum_sum(buffer(start, buffer:len() - start), offset - start, length, 65536)

    if computed == nil then
      tree.append_text(item, " [unverified]")
    elseif computed == value then
      tree.append_text(item, " [correct]")
    else
      tree.append_text(item, " [incorrect, should be "..computed.."]")
      item:add_proto_expert_info(omi_siac_cqs_output_cta_v2_11_b.experts.block_checksum_incorrect, "Block Checksum incorrect: "..value..", should be "..computed)
    end
  else
    tree.append_text(item, " [unverified]")
  end

  return offset + length, value
end

-- ***********************************************************************
-- Block Pad Byte

siac_cqs_output_cta_v2_11_b.block_pad_byte = {}

-- Size: Block Pad Byte
siac_cqs_output_cta_v2_11_b.block_pad_byte.size = 1

-- Parse: Block Pad Byte
siac_cqs_output_cta_v2_11_b.block_pad_byte.parse = TvbRange.uint

-- Display: Block Pad Byte
siac_cqs_output_cta_v2_11_b.block_pad_byte.display = function(value)
  return "Block Pad Byte: "..value
end

-- Dissect: Block Pad Byte
siac_cqs_output_cta_v2_11_b.block_pad_byte.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.block_pad_byte.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.block_pad_byte.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.block_pad_byte.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.block_pad_byte, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Sequence Number: Packet Sequence Number

siac_cqs_output_cta_v2_11_b.block_sequence_number = {}

-- Size: Block Sequence Number
siac_cqs_output_cta_v2_11_b.block_sequence_number.size = 4

-- Parse: Block Sequence Number
siac_cqs_output_cta_v2_11_b.block_sequence_number.parse = TvbRange.uint

-- Display: Block Sequence Number
siac_cqs_output_cta_v2_11_b.block_sequence_number.display = function(value)
  return "Block Sequence Number: "..value
end

-- Dissect: Block Sequence Number
siac_cqs_output_cta_v2_11_b.block_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.block_sequence_number.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.block_sequence_number.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.block_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.block_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Size: Size In Bytes Of Entire Transmission Block

siac_cqs_output_cta_v2_11_b.block_size = {}

-- Size: Block Size
siac_cqs_output_cta_v2_11_b.block_size.size = 2

-- Parse: Block Size
siac_cqs_output_cta_v2_11_b.block_size.parse = TvbRange.uint

-- Display: Block Size
siac_cqs_output_cta_v2_11_b.block_size.display = function(value)
  return "Block Size: "..value
end

-- Dissect: Block Size
siac_cqs_output_cta_v2_11_b.block_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.block_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.block_size.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.block_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.block_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bolo Indicator: Indicates the effect the new quote has on the Best Odd Lot (OL) Bid and/or Best
-- Odd Lot (OL) Offer, and whether BOLO appendages follow

siac_cqs_output_cta_v2_11_b.bolo_indicator = {}

-- Size: Bolo Indicator
siac_cqs_output_cta_v2_11_b.bolo_indicator.size = 1

-- Parse: Bolo Indicator
siac_cqs_output_cta_v2_11_b.bolo_indicator.parse = TvbRange.string

-- Display: Bolo Indicator
siac_cqs_output_cta_v2_11_b.bolo_indicator.labels = {
  ["A"] = "Bolo Indicator: No Ol Best Bid Change No Ol Best Offer Change (A)",
  ["B"] = "Bolo Indicator: No Ol Best Bid Change Quote Contains Ol Best Offer (B)",
  ["C"] = "Bolo Indicator: No Ol Best Bid Change Ol Best Offer Appendage (C)",
  ["D"] = "Bolo Indicator: No Ol Best Bid Change No Ol Best Offer (D)",
  ["E"] = "Bolo Indicator: Quote Contains Ol Best Bid No Ol Best Offer Change (E)",
  ["F"] = "Bolo Indicator: Quote Contains Ol Best Bid Quote Contains Ol Best Offer (F)",
  ["G"] = "Bolo Indicator: Quote Contains Ol Best Bid Ol Best Offer Appendage (G)",
  ["H"] = "Bolo Indicator: Quote Contains Ol Best Bid No Ol Best Offer (H)",
  ["I"] = "Bolo Indicator: No Ol Best Bid No Ol Best Offer Change (I)",
  ["J"] = "Bolo Indicator: No Ol Best Bid Quote Contains Ol Best Offer (J)",
  ["K"] = "Bolo Indicator: No Ol Best Bid Ol Best Offer Appendage (K)",
  ["L"] = "Bolo Indicator: No Ol Best Bid No Ol Best Offer (L)",
  ["M"] = "Bolo Indicator: Ol Best Bid Appendage No Ol Best Offer Change (M)",
  ["N"] = "Bolo Indicator: Ol Best Bid Appendage Quote Contains Ol Best Offer (N)",
  ["O"] = "Bolo Indicator: Ol Best Bid Appendage Ol Best Offer Appendage (O)",
  ["P"] = "Bolo Indicator: Ol Best Bid Appendage No Ol Best Offer (P)",
}

siac_cqs_output_cta_v2_11_b.bolo_indicator.display = function(value)
  return siac_cqs_output_cta_v2_11_b.bolo_indicator.labels[value] or "Bolo Indicator: Unknown("..value..")"
end

-- Dissect: Bolo Indicator
siac_cqs_output_cta_v2_11_b.bolo_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.bolo_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.bolo_indicator.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.bolo_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.bolo_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clear Prior Odd Lot Quotes: Identifies whether to clear all previously reported odd lot bids
-- and/or offers for the Participant identified by the Participant ID field on the message header

siac_cqs_output_cta_v2_11_b.clear_prior_odd_lot_quotes = {}

-- Size: Clear Prior Odd Lot Quotes
siac_cqs_output_cta_v2_11_b.clear_prior_odd_lot_quotes.size = 1

-- Parse: Clear Prior Odd Lot Quotes
siac_cqs_output_cta_v2_11_b.clear_prior_odd_lot_quotes.parse = TvbRange.string

-- Display: Clear Prior Odd Lot Quotes
siac_cqs_output_cta_v2_11_b.clear_prior_odd_lot_quotes.display = function(value)
  if value == " " then
    return "Clear Prior Odd Lot Quotes: Not Applicable (<whitespace>)"
  end
  if value == "B" then
    return "Clear Prior Odd Lot Quotes: Clear All Previous Odd Lot Bids (B)"
  end
  if value == "S" then
    return "Clear Prior Odd Lot Quotes: Clear All Previous Odd Lot Offers (S)"
  end
  if value == "X" then
    return "Clear Prior Odd Lot Quotes: Clear All Previous Odd Lot Bids And Offers (X)"
  end

  return "Clear Prior Odd Lot Quotes: Unknown("..value..")"
end

-- Dissect: Clear Prior Odd Lot Quotes
siac_cqs_output_cta_v2_11_b.clear_prior_odd_lot_quotes.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.clear_prior_odd_lot_quotes.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.clear_prior_odd_lot_quotes.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.clear_prior_odd_lot_quotes.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.clear_prior_odd_lot_quotes, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated Closing Price: Consolidated Closing Price. Has implied 6 decimal places

siac_cqs_output_cta_v2_11_b.consolidated_closing_price = {}

-- Size: Consolidated Closing Price
siac_cqs_output_cta_v2_11_b.consolidated_closing_price.size = 8

-- Parse: Consolidated Closing Price
siac_cqs_output_cta_v2_11_b.consolidated_closing_price.parse = TvbRange.uint64

-- Display: Consolidated Closing Price
siac_cqs_output_cta_v2_11_b.consolidated_closing_price.display = function(value)
  return "Consolidated Closing Price: "..value
end

-- Translate: Consolidated Closing Price
siac_cqs_output_cta_v2_11_b.consolidated_closing_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Consolidated Closing Price
siac_cqs_output_cta_v2_11_b.consolidated_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.consolidated_closing_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.consolidated_closing_price.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.consolidated_closing_price.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.consolidated_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.consolidated_closing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Control Message Type: Identifies the type of Control message

siac_cqs_output_cta_v2_11_b.control_message_type = {}

-- Size: Control Message Type
siac_cqs_output_cta_v2_11_b.control_message_type.size = 1

-- Parse: Control Message Type
siac_cqs_output_cta_v2_11_b.control_message_type.parse = TvbRange.string

-- Display: Control Message Type
siac_cqs_output_cta_v2_11_b.control_message_type.labels = {
  ["A"] = "Control Message Type: Start Of Day (A)",
  ["C"] = "Control Message Type: Finra Close (C)",
  ["L"] = "Control Message Type: Reset Block Sequence Number (L)",
  ["O"] = "Control Message Type: Finra Open (O)",
  ["P"] = "Control Message Type: Disaster Recovery Data Center Activation (P)",
  ["T"] = "Control Message Type: Line Integrity (T)",
  ["Z"] = "Control Message Type: End Of Day (Z)",
}

siac_cqs_output_cta_v2_11_b.control_message_type.display = function(value)
  return siac_cqs_output_cta_v2_11_b.control_message_type.labels[value] or "Control Message Type: Unknown("..value..")"
end

-- Dissect: Control Message Type
siac_cqs_output_cta_v2_11_b.control_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.control_message_type.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.control_message_type.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.control_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.control_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Count Of Odd Lot Bid Appendages: Identifies the number of odd lot bid appendages on a quote
-- message (0 - 255)

siac_cqs_output_cta_v2_11_b.count_of_odd_lot_bid_appendages = {}

-- Size: Count Of Odd Lot Bid Appendages
siac_cqs_output_cta_v2_11_b.count_of_odd_lot_bid_appendages.size = 1

-- Parse: Count Of Odd Lot Bid Appendages
siac_cqs_output_cta_v2_11_b.count_of_odd_lot_bid_appendages.parse = TvbRange.uint

-- Display: Count Of Odd Lot Bid Appendages
siac_cqs_output_cta_v2_11_b.count_of_odd_lot_bid_appendages.display = function(value)
  return "Count Of Odd Lot Bid Appendages: "..value
end

-- Dissect: Count Of Odd Lot Bid Appendages
siac_cqs_output_cta_v2_11_b.count_of_odd_lot_bid_appendages.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.count_of_odd_lot_bid_appendages.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.count_of_odd_lot_bid_appendages.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.count_of_odd_lot_bid_appendages.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.count_of_odd_lot_bid_appendages, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Count Of Odd Lot Offer Appendages: Identifies the number of odd lot offer appendages on a quote
-- message (0 - 255)

siac_cqs_output_cta_v2_11_b.count_of_odd_lot_offer_appendages = {}

-- Size: Count Of Odd Lot Offer Appendages
siac_cqs_output_cta_v2_11_b.count_of_odd_lot_offer_appendages.size = 1

-- Parse: Count Of Odd Lot Offer Appendages
siac_cqs_output_cta_v2_11_b.count_of_odd_lot_offer_appendages.parse = TvbRange.uint

-- Display: Count Of Odd Lot Offer Appendages
siac_cqs_output_cta_v2_11_b.count_of_odd_lot_offer_appendages.display = function(value)
  return "Count Of Odd Lot Offer Appendages: "..value
end

-- Dissect: Count Of Odd Lot Offer Appendages
siac_cqs_output_cta_v2_11_b.count_of_odd_lot_offer_appendages.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.count_of_odd_lot_offer_appendages.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.count_of_odd_lot_offer_appendages.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.count_of_odd_lot_offer_appendages.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.count_of_odd_lot_offer_appendages, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Data Feed Indicator

siac_cqs_output_cta_v2_11_b.data_feed_indicator = {}

-- Size: Data Feed Indicator
siac_cqs_output_cta_v2_11_b.data_feed_indicator.size = 1

-- Parse: Data Feed Indicator
siac_cqs_output_cta_v2_11_b.data_feed_indicator.parse = TvbRange.string

-- Display: Data Feed Indicator
siac_cqs_output_cta_v2_11_b.data_feed_indicator.display = function(value)
  return "Data Feed Indicator: "..value
end

-- Dissect: Data Feed Indicator
siac_cqs_output_cta_v2_11_b.data_feed_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.data_feed_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.data_feed_indicator.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.data_feed_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.data_feed_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Status Indicator: Identifies the financial status of the security

siac_cqs_output_cta_v2_11_b.financial_status_indicator = {}

-- Size: Financial Status Indicator
siac_cqs_output_cta_v2_11_b.financial_status_indicator.size = 1

-- Parse: Financial Status Indicator
siac_cqs_output_cta_v2_11_b.financial_status_indicator.parse = TvbRange.string

-- Display: Financial Status Indicator
siac_cqs_output_cta_v2_11_b.financial_status_indicator.labels = {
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

siac_cqs_output_cta_v2_11_b.financial_status_indicator.display = function(value)
  return siac_cqs_output_cta_v2_11_b.financial_status_indicator.labels[value] or "Financial Status Indicator: Unknown("..value..")"
end

-- Dissect: Financial Status Indicator
siac_cqs_output_cta_v2_11_b.financial_status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.financial_status_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.financial_status_indicator.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.financial_status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.financial_status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Bbo Indicator: For FINRA ADF, represents the FINRA BBO state of the FINRA ADF quote

siac_cqs_output_cta_v2_11_b.finra_bbo_indicator = {}

-- Size: Finra Bbo Indicator
siac_cqs_output_cta_v2_11_b.finra_bbo_indicator.size = 1

-- Parse: Finra Bbo Indicator
siac_cqs_output_cta_v2_11_b.finra_bbo_indicator.parse = TvbRange.string

-- Display: Finra Bbo Indicator
siac_cqs_output_cta_v2_11_b.finra_bbo_indicator.display = function(value)
  if value == " " then
    return "Finra Bbo Indicator: Finra Bbo Indicator Not Applicable (<whitespace>)"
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
siac_cqs_output_cta_v2_11_b.finra_bbo_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.finra_bbo_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.finra_bbo_indicator.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.finra_bbo_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.finra_bbo_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Bbo Luld Indicator: Indicates the effect that the Limit Up-Limit Down Price Bands have on
-- the FINRA Best Bid and FINRA Best Offer

siac_cqs_output_cta_v2_11_b.finra_bbo_luld_indicator = {}

-- Size: Finra Bbo Luld Indicator
siac_cqs_output_cta_v2_11_b.finra_bbo_luld_indicator.size = 1

-- Parse: Finra Bbo Luld Indicator
siac_cqs_output_cta_v2_11_b.finra_bbo_luld_indicator.parse = TvbRange.string

-- Display: Finra Bbo Luld Indicator
siac_cqs_output_cta_v2_11_b.finra_bbo_luld_indicator.display = function(value)
  if value == " " then
    return "Finra Bbo Luld Indicator: Limit Up Limit Down Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Finra Bbo Luld Indicator: Finra Best Bid And Finra Best Offer Are Executable (A)"
  end
  if value == "B" then
    return "Finra Bbo Luld Indicator: Finra Best Bid Outside Price Band (B)"
  end
  if value == "C" then
    return "Finra Bbo Luld Indicator: Finra Best Offer Outside Price Band (C)"
  end
  if value == "D" then
    return "Finra Bbo Luld Indicator: Finra Best Bid And Finra Best Offer Outside Price Band (D)"
  end

  return "Finra Bbo Luld Indicator: Unknown("..value..")"
end

-- Dissect: Finra Bbo Luld Indicator
siac_cqs_output_cta_v2_11_b.finra_bbo_luld_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.finra_bbo_luld_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.finra_bbo_luld_indicator.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.finra_bbo_luld_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.finra_bbo_luld_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Bid Market Maker Id: Contains the FINRA ADF provided FINRA Best Bid Market Maker
-- identifier of the Market Maker that had the FINRA Best Bid

siac_cqs_output_cta_v2_11_b.finra_best_bid_market_maker_id = {}

-- Size: Finra Best Bid Market Maker Id
siac_cqs_output_cta_v2_11_b.finra_best_bid_market_maker_id.size = 4

-- Display: Finra Best Bid Market Maker Id
siac_cqs_output_cta_v2_11_b.finra_best_bid_market_maker_id.display = function(value)
  return "Finra Best Bid Market Maker Id: "..value
end

-- Dissect: Finra Best Bid Market Maker Id
siac_cqs_output_cta_v2_11_b.finra_best_bid_market_maker_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.finra_best_bid_market_maker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_output_cta_v2_11_b.finra_best_bid_market_maker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.finra_best_bid_market_maker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Bid Price: Contains the FINRA ADF provided FINRA Best Bid Price that is the FINRA Best
-- Bid

siac_cqs_output_cta_v2_11_b.finra_best_bid_price = {}

-- Size: Finra Best Bid Price
siac_cqs_output_cta_v2_11_b.finra_best_bid_price.size = 8

-- Parse: Finra Best Bid Price
siac_cqs_output_cta_v2_11_b.finra_best_bid_price.parse = TvbRange.uint64

-- Display: Finra Best Bid Price
siac_cqs_output_cta_v2_11_b.finra_best_bid_price.display = function(value)
  return "Finra Best Bid Price: "..value
end

-- Translate: Finra Best Bid Price
siac_cqs_output_cta_v2_11_b.finra_best_bid_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Finra Best Bid Price
siac_cqs_output_cta_v2_11_b.finra_best_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.finra_best_bid_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.finra_best_bid_price.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.finra_best_bid_price.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.finra_best_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.finra_best_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Bid Quote Condition: Contains the FINRA ADF provided FINRA Best Bid Quote Condition
-- associated with the FINRA Best Bid Price that had the FINRA Best Bid

siac_cqs_output_cta_v2_11_b.finra_best_bid_quote_condition = {}

-- Size: Finra Best Bid Quote Condition
siac_cqs_output_cta_v2_11_b.finra_best_bid_quote_condition.size = 1

-- Parse: Finra Best Bid Quote Condition
siac_cqs_output_cta_v2_11_b.finra_best_bid_quote_condition.parse = TvbRange.string

-- Display: Finra Best Bid Quote Condition
siac_cqs_output_cta_v2_11_b.finra_best_bid_quote_condition.display = function(value)
  return "Finra Best Bid Quote Condition: "..value
end

-- Dissect: Finra Best Bid Quote Condition
siac_cqs_output_cta_v2_11_b.finra_best_bid_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.finra_best_bid_quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.finra_best_bid_quote_condition.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.finra_best_bid_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.finra_best_bid_quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Bid Size: Contains the FINRA ADF provided FINRA Best Bid Size associated with the
-- FINRA Best Bid Price that had the FINRA Best Bid

siac_cqs_output_cta_v2_11_b.finra_best_bid_size = {}

-- Size: Finra Best Bid Size
siac_cqs_output_cta_v2_11_b.finra_best_bid_size.size = 4

-- Parse: Finra Best Bid Size
siac_cqs_output_cta_v2_11_b.finra_best_bid_size.parse = TvbRange.uint

-- Display: Finra Best Bid Size
siac_cqs_output_cta_v2_11_b.finra_best_bid_size.display = function(value)
  return "Finra Best Bid Size: "..value
end

-- Dissect: Finra Best Bid Size
siac_cqs_output_cta_v2_11_b.finra_best_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.finra_best_bid_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.finra_best_bid_size.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.finra_best_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.finra_best_bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Offer Market Maker Id: Contains the FINRA ADF provided FINRA Best Offer Market Maker
-- identifier of the Market Maker that had the FINRA Best Offer

siac_cqs_output_cta_v2_11_b.finra_best_offer_market_maker_id = {}

-- Size: Finra Best Offer Market Maker Id
siac_cqs_output_cta_v2_11_b.finra_best_offer_market_maker_id.size = 4

-- Display: Finra Best Offer Market Maker Id
siac_cqs_output_cta_v2_11_b.finra_best_offer_market_maker_id.display = function(value)
  return "Finra Best Offer Market Maker Id: "..value
end

-- Dissect: Finra Best Offer Market Maker Id
siac_cqs_output_cta_v2_11_b.finra_best_offer_market_maker_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.finra_best_offer_market_maker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_output_cta_v2_11_b.finra_best_offer_market_maker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.finra_best_offer_market_maker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Offer Price: Contains the FINRA ADF provided FINRA Best Offer Price that is the FINRA
-- Best Offer

siac_cqs_output_cta_v2_11_b.finra_best_offer_price = {}

-- Size: Finra Best Offer Price
siac_cqs_output_cta_v2_11_b.finra_best_offer_price.size = 8

-- Parse: Finra Best Offer Price
siac_cqs_output_cta_v2_11_b.finra_best_offer_price.parse = TvbRange.uint64

-- Display: Finra Best Offer Price
siac_cqs_output_cta_v2_11_b.finra_best_offer_price.display = function(value)
  return "Finra Best Offer Price: "..value
end

-- Translate: Finra Best Offer Price
siac_cqs_output_cta_v2_11_b.finra_best_offer_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Finra Best Offer Price
siac_cqs_output_cta_v2_11_b.finra_best_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.finra_best_offer_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.finra_best_offer_price.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.finra_best_offer_price.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.finra_best_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.finra_best_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Offer Quote Condition: Contains the FINRA ADF provided FINRA Best Offer Quote
-- Condition associated with the FINRA Best Offer Price that had the FINRA Best Offer

siac_cqs_output_cta_v2_11_b.finra_best_offer_quote_condition = {}

-- Size: Finra Best Offer Quote Condition
siac_cqs_output_cta_v2_11_b.finra_best_offer_quote_condition.size = 1

-- Parse: Finra Best Offer Quote Condition
siac_cqs_output_cta_v2_11_b.finra_best_offer_quote_condition.parse = TvbRange.string

-- Display: Finra Best Offer Quote Condition
siac_cqs_output_cta_v2_11_b.finra_best_offer_quote_condition.display = function(value)
  return "Finra Best Offer Quote Condition: "..value
end

-- Dissect: Finra Best Offer Quote Condition
siac_cqs_output_cta_v2_11_b.finra_best_offer_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.finra_best_offer_quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.finra_best_offer_quote_condition.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.finra_best_offer_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.finra_best_offer_quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Offer Size: Contains the FINRA ADF provided FINRA Best Offer Size associated with the
-- FINRA Best Offer Price that had the FINRA Best Offer

siac_cqs_output_cta_v2_11_b.finra_best_offer_size = {}

-- Size: Finra Best Offer Size
siac_cqs_output_cta_v2_11_b.finra_best_offer_size.size = 4

-- Parse: Finra Best Offer Size
siac_cqs_output_cta_v2_11_b.finra_best_offer_size.parse = TvbRange.uint

-- Display: Finra Best Offer Size
siac_cqs_output_cta_v2_11_b.finra_best_offer_size.display = function(value)
  return "Finra Best Offer Size: "..value
end

-- Dissect: Finra Best Offer Size
siac_cqs_output_cta_v2_11_b.finra_best_offer_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.finra_best_offer_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.finra_best_offer_size.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.finra_best_offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.finra_best_offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Market Maker Id: Contains the FINRA Market Maker ID of the quoting participant on FINRA's
-- Alternative Display Facility or the FINRA ADF Identifier 'FNRA'

siac_cqs_output_cta_v2_11_b.finra_market_maker_id = {}

-- Size: Finra Market Maker Id
siac_cqs_output_cta_v2_11_b.finra_market_maker_id.size = 4

-- Display: Finra Market Maker Id
siac_cqs_output_cta_v2_11_b.finra_market_maker_id.display = function(value)
  return "Finra Market Maker Id: "..value
end

-- Dissect: Finra Market Maker Id
siac_cqs_output_cta_v2_11_b.finra_market_maker_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.finra_market_maker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_output_cta_v2_11_b.finra_market_maker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.finra_market_maker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Halt Reason: Denotes the reason for the Trading Halt

siac_cqs_output_cta_v2_11_b.halt_reason = {}

-- Size: Halt Reason
siac_cqs_output_cta_v2_11_b.halt_reason.size = 1

-- Parse: Halt Reason
siac_cqs_output_cta_v2_11_b.halt_reason.parse = TvbRange.string

-- Display: Halt Reason
siac_cqs_output_cta_v2_11_b.halt_reason.display = function(value)
  return "Halt Reason: "..value
end

-- Dissect: Halt Reason
siac_cqs_output_cta_v2_11_b.halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.halt_reason.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.halt_reason.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.halt_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Type: Identifies the instrument type relevant to the quote

siac_cqs_output_cta_v2_11_b.instrument_type = {}

-- Size: Instrument Type
siac_cqs_output_cta_v2_11_b.instrument_type.size = 1

-- Parse: Instrument Type
siac_cqs_output_cta_v2_11_b.instrument_type.parse = TvbRange.string

-- Display: Instrument Type
siac_cqs_output_cta_v2_11_b.instrument_type.labels = {
  ["0"] = "Instrument Type: Cta Eligible Equity (0)",
  ["1"] = "Instrument Type: Local Issue (1)",
  ["2"] = "Instrument Type: Corporate Bond (2)",
  ["3"] = "Instrument Type: Government Bond (3)",
}

siac_cqs_output_cta_v2_11_b.instrument_type.display = function(value)
  return siac_cqs_output_cta_v2_11_b.instrument_type.labels[value] or "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
siac_cqs_output_cta_v2_11_b.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.instrument_type.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.instrument_type.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.instrument_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo: Identifies whether the security symbol is an IPO

siac_cqs_output_cta_v2_11_b.ipo = {}

-- Size: Ipo
siac_cqs_output_cta_v2_11_b.ipo.size = 1

-- Parse: Ipo
siac_cqs_output_cta_v2_11_b.ipo.parse = TvbRange.string

-- Display: Ipo
siac_cqs_output_cta_v2_11_b.ipo.labels = {
  ["0"] = "Ipo: Not An Ipo Symbol (0)",
  ["1"] = "Ipo: Ipo Symbol (1)",
}

siac_cqs_output_cta_v2_11_b.ipo.display = function(value)
  return siac_cqs_output_cta_v2_11_b.ipo.labels[value] or "Ipo: Unknown("..value..")"
end

-- Dissect: Ipo
siac_cqs_output_cta_v2_11_b.ipo.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.ipo.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.ipo.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.ipo.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.ipo, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Limit Up Limit Down Luld Indicator: Indicates the effect the Quote has on the Limit Up-Limit Down
-- Price Band range

siac_cqs_output_cta_v2_11_b.limit_up_limit_down_luld_indicator = {}

-- Size: Limit Up Limit Down Luld Indicator
siac_cqs_output_cta_v2_11_b.limit_up_limit_down_luld_indicator.size = 1

-- Parse: Limit Up Limit Down Luld Indicator
siac_cqs_output_cta_v2_11_b.limit_up_limit_down_luld_indicator.parse = TvbRange.string

-- Display: Limit Up Limit Down Luld Indicator
siac_cqs_output_cta_v2_11_b.limit_up_limit_down_luld_indicator.display = function(value)
  if value == " " then
    return "Limit Up Limit Down Luld Indicator: Limit Up Limit Down Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Limit Up Limit Down Luld Indicator: Bid Price Above Upper Limit Price Band (A)"
  end
  if value == "B" then
    return "Limit Up Limit Down Luld Indicator: Offer Price Below Lower Limit Price Band (B)"
  end

  return "Limit Up Limit Down Luld Indicator: Unknown("..value..")"
end

-- Dissect: Limit Up Limit Down Luld Indicator
siac_cqs_output_cta_v2_11_b.limit_up_limit_down_luld_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.limit_up_limit_down_luld_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.limit_up_limit_down_luld_indicator.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.limit_up_limit_down_luld_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.limit_up_limit_down_luld_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luld Leverage Ratio: Represents the Leverage ratio associated with the LULD Tier of the security
-- symbol. Has implied 6 decimal places

siac_cqs_output_cta_v2_11_b.luld_leverage_ratio = {}

-- Size: Luld Leverage Ratio
siac_cqs_output_cta_v2_11_b.luld_leverage_ratio.size = 4

-- Parse: Luld Leverage Ratio
siac_cqs_output_cta_v2_11_b.luld_leverage_ratio.parse = TvbRange.uint

-- Display: Luld Leverage Ratio
siac_cqs_output_cta_v2_11_b.luld_leverage_ratio.display = function(value)
  return "Luld Leverage Ratio: "..value
end

-- Translate: Luld Leverage Ratio
siac_cqs_output_cta_v2_11_b.luld_leverage_ratio.translate = function(raw)
  return raw/1000000
end

-- Dissect: Luld Leverage Ratio
siac_cqs_output_cta_v2_11_b.luld_leverage_ratio.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.luld_leverage_ratio.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.luld_leverage_ratio.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.luld_leverage_ratio.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.luld_leverage_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.luld_leverage_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luld Tier: Identifies the Limit Up Limit Down tier of the security symbol

siac_cqs_output_cta_v2_11_b.luld_tier = {}

-- Size: Luld Tier
siac_cqs_output_cta_v2_11_b.luld_tier.size = 1

-- Parse: Luld Tier
siac_cqs_output_cta_v2_11_b.luld_tier.parse = TvbRange.string

-- Display: Luld Tier
siac_cqs_output_cta_v2_11_b.luld_tier.labels = {
  ["0"] = "Luld Tier: Luld Not Applicable (0)",
  ["1"] = "Luld Tier: Luld Tier 1 Security (1)",
  ["2"] = "Luld Tier: Luld Tier 2 Security (2)",
}

siac_cqs_output_cta_v2_11_b.luld_tier.display = function(value)
  return siac_cqs_output_cta_v2_11_b.luld_tier.labels[value] or "Luld Tier: Unknown("..value..")"
end

-- Dissect: Luld Tier
siac_cqs_output_cta_v2_11_b.luld_tier.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.luld_tier.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.luld_tier.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.luld_tier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.luld_tier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Condition: Identifies the market condition of a quote for a security

siac_cqs_output_cta_v2_11_b.market_condition = {}

-- Size: Market Condition
siac_cqs_output_cta_v2_11_b.market_condition.size = 1

-- Parse: Market Condition
siac_cqs_output_cta_v2_11_b.market_condition.parse = TvbRange.string

-- Display: Market Condition
siac_cqs_output_cta_v2_11_b.market_condition.display = function(value)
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
siac_cqs_output_cta_v2_11_b.market_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.market_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.market_condition.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.market_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.market_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Status Message Type: Identifies the type of Market Status message

siac_cqs_output_cta_v2_11_b.market_status_message_type = {}

-- Size: Market Status Message Type
siac_cqs_output_cta_v2_11_b.market_status_message_type.size = 1

-- Parse: Market Status Message Type
siac_cqs_output_cta_v2_11_b.market_status_message_type.parse = TvbRange.string

-- Display: Market Status Message Type
siac_cqs_output_cta_v2_11_b.market_status_message_type.labels = {
  ["K"] = "Market Status Message Type: Market Wide Circuit Breaker Decline Level Status (K)",
  ["L"] = "Market Status Message Type: Market Wide Circuit Breaker Status (L)",
}

siac_cqs_output_cta_v2_11_b.market_status_message_type.display = function(value)
  return siac_cqs_output_cta_v2_11_b.market_status_message_type.labels[value] or "Market Status Message Type: Unknown("..value..")"
end

-- Dissect: Market Status Message Type
siac_cqs_output_cta_v2_11_b.market_status_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.market_status_message_type.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.market_status_message_type.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.market_status_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.market_status_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Wide Circuit Breaker Level Indicator: Identifies the threshold level that was breached

siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_level_indicator = {}

-- Size: Market Wide Circuit Breaker Level Indicator
siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_level_indicator.size = 1

-- Parse: Market Wide Circuit Breaker Level Indicator
siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_level_indicator.parse = TvbRange.string

-- Display: Market Wide Circuit Breaker Level Indicator
siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_level_indicator.display = function(value)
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
siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_level_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_level_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_level_indicator.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_level_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.market_wide_circuit_breaker_level_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Category: The Message Category represents the message classification

siac_cqs_output_cta_v2_11_b.message_category = {}

-- Size: Message Category
siac_cqs_output_cta_v2_11_b.message_category.size = 1

-- Parse: Message Category
siac_cqs_output_cta_v2_11_b.message_category.parse = TvbRange.string

-- Display: Message Category
siac_cqs_output_cta_v2_11_b.message_category.labels = {
  ["A"] = "Message Category: Administrative (A)",
  ["C"] = "Message Category: Control (C)",
  ["M"] = "Message Category: Market Status (M)",
  ["Q"] = "Message Category: Quote (Q)",
}

siac_cqs_output_cta_v2_11_b.message_category.display = function(value)
  return siac_cqs_output_cta_v2_11_b.message_category.labels[value] or "Message Category: Unknown("..value..")"
end

-- Dissect: Message Category
siac_cqs_output_cta_v2_11_b.message_category.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.message_category.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.message_category.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.message_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.message_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Id: The Message ID identifies the individual message within the block beginning with
-- number one

siac_cqs_output_cta_v2_11_b.message_id = {}

-- Size: Message Id
siac_cqs_output_cta_v2_11_b.message_id.size = 1

-- Parse: Message Id
siac_cqs_output_cta_v2_11_b.message_id.parse = TvbRange.uint

-- Display: Message Id
siac_cqs_output_cta_v2_11_b.message_id.display = function(value)
  return "Message Id: "..value
end

-- Dissect: Message Id
siac_cqs_output_cta_v2_11_b.message_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.message_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.message_id.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.message_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.message_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: The total length of the message in bytes

siac_cqs_output_cta_v2_11_b.message_length = {}

-- Size: Message Length
siac_cqs_output_cta_v2_11_b.message_length.size = 2

-- Parse: Message Length
siac_cqs_output_cta_v2_11_b.message_length.parse = TvbRange.uint

-- Display: Message Length
siac_cqs_output_cta_v2_11_b.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
siac_cqs_output_cta_v2_11_b.message_length.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.message_length.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.message_length.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Messages In Block: The Number Of Messages Contained In The Block Data Of The Transmission Block

siac_cqs_output_cta_v2_11_b.messages_in_block = {}

-- Size: Messages In Block
siac_cqs_output_cta_v2_11_b.messages_in_block.size = 1

-- Parse: Messages In Block
siac_cqs_output_cta_v2_11_b.messages_in_block.parse = TvbRange.uint

-- Display: Messages In Block
siac_cqs_output_cta_v2_11_b.messages_in_block.display = function(value)
  return "Messages In Block: "..value
end

-- Dissect: Messages In Block
siac_cqs_output_cta_v2_11_b.messages_in_block.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.messages_in_block.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.messages_in_block.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.messages_in_block.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.messages_in_block, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Price Increment Indicator: Identifies the applicable tick size for a symbol

siac_cqs_output_cta_v2_11_b.minimum_price_increment_indicator = {}

-- Size: Minimum Price Increment Indicator
siac_cqs_output_cta_v2_11_b.minimum_price_increment_indicator.size = 1

-- Parse: Minimum Price Increment Indicator
siac_cqs_output_cta_v2_11_b.minimum_price_increment_indicator.parse = TvbRange.string

-- Display: Minimum Price Increment Indicator
siac_cqs_output_cta_v2_11_b.minimum_price_increment_indicator.labels = {
  ["1"] = "Minimum Price Increment Indicator: Penny Mpi 0.01 (1)",
  ["2"] = "Minimum Price Increment Indicator: Half Penny Mpi 0.005 (2)",
}

siac_cqs_output_cta_v2_11_b.minimum_price_increment_indicator.display = function(value)
  return siac_cqs_output_cta_v2_11_b.minimum_price_increment_indicator.labels[value] or "Minimum Price Increment Indicator: Unknown("..value..")"
end

-- Dissect: Minimum Price Increment Indicator
siac_cqs_output_cta_v2_11_b.minimum_price_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.minimum_price_increment_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.minimum_price_increment_indicator.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.minimum_price_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.minimum_price_increment_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 1: Identifies the daily established drop level value associated with Level 1 = 7% of
-- Previous Close S&P 500 Value. Has implied 6 decimal places

siac_cqs_output_cta_v2_11_b.mwcb_level_1 = {}

-- Size: Mwcb Level 1
siac_cqs_output_cta_v2_11_b.mwcb_level_1.size = 8

-- Parse: Mwcb Level 1
siac_cqs_output_cta_v2_11_b.mwcb_level_1.parse = TvbRange.int64

-- Display: Mwcb Level 1
siac_cqs_output_cta_v2_11_b.mwcb_level_1.display = function(value)
  return "Mwcb Level 1: "..value
end

-- Translate: Mwcb Level 1
siac_cqs_output_cta_v2_11_b.mwcb_level_1.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mwcb Level 1
siac_cqs_output_cta_v2_11_b.mwcb_level_1.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.mwcb_level_1.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.mwcb_level_1.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.mwcb_level_1.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.mwcb_level_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.mwcb_level_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 2: Identifies the daily established drop level value associated with Level 2 = 13% of
-- Previous Close S&P 500 Value. Has implied 6 decimal places

siac_cqs_output_cta_v2_11_b.mwcb_level_2 = {}

-- Size: Mwcb Level 2
siac_cqs_output_cta_v2_11_b.mwcb_level_2.size = 8

-- Parse: Mwcb Level 2
siac_cqs_output_cta_v2_11_b.mwcb_level_2.parse = TvbRange.int64

-- Display: Mwcb Level 2
siac_cqs_output_cta_v2_11_b.mwcb_level_2.display = function(value)
  return "Mwcb Level 2: "..value
end

-- Translate: Mwcb Level 2
siac_cqs_output_cta_v2_11_b.mwcb_level_2.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mwcb Level 2
siac_cqs_output_cta_v2_11_b.mwcb_level_2.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.mwcb_level_2.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.mwcb_level_2.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.mwcb_level_2.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.mwcb_level_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.mwcb_level_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 3: Identifies the daily established drop level value associated with Level 3 = 20% of
-- Previous Close S&P 500 Value. Has implied 6 decimal places

siac_cqs_output_cta_v2_11_b.mwcb_level_3 = {}

-- Size: Mwcb Level 3
siac_cqs_output_cta_v2_11_b.mwcb_level_3.size = 8

-- Parse: Mwcb Level 3
siac_cqs_output_cta_v2_11_b.mwcb_level_3.parse = TvbRange.int64

-- Display: Mwcb Level 3
siac_cqs_output_cta_v2_11_b.mwcb_level_3.display = function(value)
  return "Mwcb Level 3: "..value
end

-- Translate: Mwcb Level 3
siac_cqs_output_cta_v2_11_b.mwcb_level_3.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mwcb Level 3
siac_cqs_output_cta_v2_11_b.mwcb_level_3.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.mwcb_level_3.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.mwcb_level_3.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.mwcb_level_3.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.mwcb_level_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.mwcb_level_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: The Nanosecond Portion Of The Time Currently Rounded To The Nearest Microsecond

siac_cqs_output_cta_v2_11_b.nanoseconds = {}

-- Size: Nanoseconds
siac_cqs_output_cta_v2_11_b.nanoseconds.size = 4

-- Parse: Nanoseconds
siac_cqs_output_cta_v2_11_b.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
siac_cqs_output_cta_v2_11_b.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
siac_cqs_output_cta_v2_11_b.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.nanoseconds.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.nanoseconds.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Bbo Indicator: Indicates the effect the new quote has on the National BBO

siac_cqs_output_cta_v2_11_b.national_bbo_indicator = {}

-- Size: National Bbo Indicator
siac_cqs_output_cta_v2_11_b.national_bbo_indicator.size = 1

-- Parse: National Bbo Indicator
siac_cqs_output_cta_v2_11_b.national_bbo_indicator.parse = TvbRange.string

-- Display: National Bbo Indicator
siac_cqs_output_cta_v2_11_b.national_bbo_indicator.display = function(value)
  if value == " " then
    return "National Bbo Indicator: Quote Not Included In Bbo (<whitespace>)"
  end
  if value == "A" then
    return "National Bbo Indicator: No Best Bid Change No Best Offer Change (A)"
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
siac_cqs_output_cta_v2_11_b.national_bbo_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.national_bbo_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.national_bbo_indicator.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.national_bbo_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.national_bbo_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Bbo Luld Indicator: Indicates the effect that the Limit Up-Limit Down Price Band changes
-- have on the National Best Bid and National Best Offer

siac_cqs_output_cta_v2_11_b.national_bbo_luld_indicator = {}

-- Size: National Bbo Luld Indicator
siac_cqs_output_cta_v2_11_b.national_bbo_luld_indicator.size = 1

-- Parse: National Bbo Luld Indicator
siac_cqs_output_cta_v2_11_b.national_bbo_luld_indicator.parse = TvbRange.string

-- Display: National Bbo Luld Indicator
siac_cqs_output_cta_v2_11_b.national_bbo_luld_indicator.display = function(value)
  if value == " " then
    return "National Bbo Luld Indicator: Limit Up Limit Down Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "National Bbo Luld Indicator: National Best Bid Andor National Best Offer Are Executable (A)"
  end
  if value == "B" then
    return "National Bbo Luld Indicator: National Best Bid Below Lower Limit Price Band (B)"
  end
  if value == "C" then
    return "National Bbo Luld Indicator: National Best Offer Above Upper Limit Price Band (C)"
  end
  if value == "D" then
    return "National Bbo Luld Indicator: National Best Bid Below Lower And National Best Offer Above Upper Limit Price Band (D)"
  end
  if value == "E" then
    return "National Bbo Luld Indicator: National Best Bid Equals Upper Limit Price Band (E)"
  end
  if value == "F" then
    return "National Bbo Luld Indicator: National Best Offer Equals Lower Limit Price Band (F)"
  end
  if value == "G" then
    return "National Bbo Luld Indicator: National Best Bid In Limit State And National Best Offer Non Executable (G)"
  end
  if value == "H" then
    return "National Bbo Luld Indicator: National Best Bid Non Executable And National Best Offer In Limit State (H)"
  end
  if value == "I" then
    return "National Bbo Luld Indicator: National Best Bid Equals Upper And National Best Offer Equals Lower Limit Price Band (I)"
  end

  return "National Bbo Luld Indicator: Unknown("..value..")"
end

-- Dissect: National Bbo Luld Indicator
siac_cqs_output_cta_v2_11_b.national_bbo_luld_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.national_bbo_luld_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.national_bbo_luld_indicator.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.national_bbo_luld_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.national_bbo_luld_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Extensions: Identifies the number of manual or automatic extensions the applicable
-- auction has received

siac_cqs_output_cta_v2_11_b.number_of_extensions = {}

-- Size: Number Of Extensions
siac_cqs_output_cta_v2_11_b.number_of_extensions.size = 1

-- Parse: Number Of Extensions
siac_cqs_output_cta_v2_11_b.number_of_extensions.parse = TvbRange.uint

-- Display: Number Of Extensions
siac_cqs_output_cta_v2_11_b.number_of_extensions.display = function(value)
  return "Number Of Extensions: "..value
end

-- Dissect: Number Of Extensions
siac_cqs_output_cta_v2_11_b.number_of_extensions.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.number_of_extensions.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.number_of_extensions.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.number_of_extensions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.number_of_extensions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Best Bid Participant Id: Identifies the Participant that submitted the Best Odd Lot Bid
-- on a consolidated basis

siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_participant_id = {}

-- Size: Odd Lot Best Bid Participant Id
siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_participant_id.size = 1

-- Parse: Odd Lot Best Bid Participant Id
siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_participant_id.parse = TvbRange.string

-- Display: Odd Lot Best Bid Participant Id
siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_participant_id.display = function(value)
  return "Odd Lot Best Bid Participant Id: "..value
end

-- Dissect: Odd Lot Best Bid Participant Id
siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_participant_id.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_best_bid_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Best Bid Quote Price: Long, implied 6 decimal places. Represents the Best Odd Lot Bid
-- Price on a consolidated basis

siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_price = {}

-- Size: Odd Lot Best Bid Quote Price
siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_price.size = 8

-- Parse: Odd Lot Best Bid Quote Price
siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_price.parse = TvbRange.uint64

-- Display: Odd Lot Best Bid Quote Price
siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_price.display = function(value)
  return "Odd Lot Best Bid Quote Price: "..value
end

-- Translate: Odd Lot Best Bid Quote Price
siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Odd Lot Best Bid Quote Price
siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_price.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_price.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_best_bid_quote_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Best Bid Quote Size: Represents the Best Odd Lot Bid Size associated with the Best Bid
-- Price on a consolidated basis

siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_size = {}

-- Size: Odd Lot Best Bid Quote Size
siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_size.size = 1

-- Parse: Odd Lot Best Bid Quote Size
siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_size.parse = TvbRange.uint

-- Display: Odd Lot Best Bid Quote Size
siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_size.display = function(value)
  return "Odd Lot Best Bid Quote Size: "..value
end

-- Dissect: Odd Lot Best Bid Quote Size
siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_size.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_best_bid_quote_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Best Offer Participant Id: Identifies the Participant that submitted the Best Odd Lot
-- Offer on a consolidated basis

siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_participant_id = {}

-- Size: Odd Lot Best Offer Participant Id
siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_participant_id.size = 1

-- Parse: Odd Lot Best Offer Participant Id
siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_participant_id.parse = TvbRange.string

-- Display: Odd Lot Best Offer Participant Id
siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_participant_id.display = function(value)
  return "Odd Lot Best Offer Participant Id: "..value
end

-- Dissect: Odd Lot Best Offer Participant Id
siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_participant_id.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_best_offer_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Best Offer Quote Price: Long, implied 6 decimal places. Represents the Best Odd Lot Offer
-- Price on a consolidated basis

siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_price = {}

-- Size: Odd Lot Best Offer Quote Price
siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_price.size = 8

-- Parse: Odd Lot Best Offer Quote Price
siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_price.parse = TvbRange.uint64

-- Display: Odd Lot Best Offer Quote Price
siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_price.display = function(value)
  return "Odd Lot Best Offer Quote Price: "..value
end

-- Translate: Odd Lot Best Offer Quote Price
siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Odd Lot Best Offer Quote Price
siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_price.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_price.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_best_offer_quote_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Best Offer Quote Size: Represents the Best Odd Lot Offer Size associated with the Best
-- Offer Price on a consolidated basis

siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_size = {}

-- Size: Odd Lot Best Offer Quote Size
siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_size.size = 1

-- Parse: Odd Lot Best Offer Quote Size
siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_size.parse = TvbRange.uint

-- Display: Odd Lot Best Offer Quote Size
siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_size.display = function(value)
  return "Odd Lot Best Offer Quote Size: "..value
end

-- Dissect: Odd Lot Best Offer Quote Size
siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_size.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_best_offer_quote_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Finra Best Bid Market Maker Id: Identifier of the FINRA ADF Market Maker that had the
-- FINRA Best Odd Lot Bid

siac_cqs_output_cta_v2_11_b.odd_lot_finra_best_bid_market_maker_id = {}

-- Size: Odd Lot Finra Best Bid Market Maker Id
siac_cqs_output_cta_v2_11_b.odd_lot_finra_best_bid_market_maker_id.size = 4

-- Display: Odd Lot Finra Best Bid Market Maker Id
siac_cqs_output_cta_v2_11_b.odd_lot_finra_best_bid_market_maker_id.display = function(value)
  return "Odd Lot Finra Best Bid Market Maker Id: "..value
end

-- Dissect: Odd Lot Finra Best Bid Market Maker Id
siac_cqs_output_cta_v2_11_b.odd_lot_finra_best_bid_market_maker_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.odd_lot_finra_best_bid_market_maker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_output_cta_v2_11_b.odd_lot_finra_best_bid_market_maker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_finra_best_bid_market_maker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Finra Best Offer Market Maker Id: Identifier of the FINRA ADF Market Maker that had the
-- FINRA Best Odd Lot Offer

siac_cqs_output_cta_v2_11_b.odd_lot_finra_best_offer_market_maker_id = {}

-- Size: Odd Lot Finra Best Offer Market Maker Id
siac_cqs_output_cta_v2_11_b.odd_lot_finra_best_offer_market_maker_id.size = 4

-- Display: Odd Lot Finra Best Offer Market Maker Id
siac_cqs_output_cta_v2_11_b.odd_lot_finra_best_offer_market_maker_id.display = function(value)
  return "Odd Lot Finra Best Offer Market Maker Id: "..value
end

-- Dissect: Odd Lot Finra Best Offer Market Maker Id
siac_cqs_output_cta_v2_11_b.odd_lot_finra_best_offer_market_maker_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.odd_lot_finra_best_offer_market_maker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_output_cta_v2_11_b.odd_lot_finra_best_offer_market_maker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_finra_best_offer_market_maker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Finra Market Maker Id: Identifier of the FINRA ADF Market Maker associated with the
-- respective FINRA Odd Lot Bid or Offer

siac_cqs_output_cta_v2_11_b.odd_lot_finra_market_maker_id = {}

-- Size: Odd Lot Finra Market Maker Id
siac_cqs_output_cta_v2_11_b.odd_lot_finra_market_maker_id.size = 4

-- Display: Odd Lot Finra Market Maker Id
siac_cqs_output_cta_v2_11_b.odd_lot_finra_market_maker_id.display = function(value)
  return "Odd Lot Finra Market Maker Id: "..value
end

-- Dissect: Odd Lot Finra Market Maker Id
siac_cqs_output_cta_v2_11_b.odd_lot_finra_market_maker_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.odd_lot_finra_market_maker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_output_cta_v2_11_b.odd_lot_finra_market_maker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_finra_market_maker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Quote Participant Id: Identifies the Participant that generated the odd lot quote

siac_cqs_output_cta_v2_11_b.odd_lot_quote_participant_id = {}

-- Size: Odd Lot Quote Participant Id
siac_cqs_output_cta_v2_11_b.odd_lot_quote_participant_id.size = 1

-- Parse: Odd Lot Quote Participant Id
siac_cqs_output_cta_v2_11_b.odd_lot_quote_participant_id.parse = TvbRange.string

-- Display: Odd Lot Quote Participant Id
siac_cqs_output_cta_v2_11_b.odd_lot_quote_participant_id.display = function(value)
  return "Odd Lot Quote Participant Id: "..value
end

-- Dissect: Odd Lot Quote Participant Id
siac_cqs_output_cta_v2_11_b.odd_lot_quote_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.odd_lot_quote_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.odd_lot_quote_participant_id.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.odd_lot_quote_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_quote_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Quote Price Long: Odd Lot Quote Price, Long: implied 6 decimal places. Represents the
-- price associated with an odd lot bid or offer

siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_long = {}

-- Size: Odd Lot Quote Price Long
siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_long.size = 8

-- Parse: Odd Lot Quote Price Long
siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_long.parse = TvbRange.uint64

-- Display: Odd Lot Quote Price Long
siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_long.display = function(value)
  return "Odd Lot Quote Price Long: "..value
end

-- Translate: Odd Lot Quote Price Long
siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_long.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Odd Lot Quote Price Long
siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_long.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_long.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_long.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_quote_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Quote Price Short: Odd Lot Quote Price, Short: implied 2 decimal places. Represents the
-- price associated with an odd lot bid or offer

siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_short = {}

-- Size: Odd Lot Quote Price Short
siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_short.size = 2

-- Parse: Odd Lot Quote Price Short
siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_short.parse = TvbRange.uint

-- Display: Odd Lot Quote Price Short
siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_short.display = function(value)
  return "Odd Lot Quote Price Short: "..value
end

-- Translate: Odd Lot Quote Price Short
siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Odd Lot Quote Price Short
siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_short.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_short.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_short.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_quote_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Quote Size: Represents the size associated with an odd lot bid or offer, in shares; zero
-- removes a previously reported odd lot bid or offer at that price

siac_cqs_output_cta_v2_11_b.odd_lot_quote_size = {}

-- Size: Odd Lot Quote Size
siac_cqs_output_cta_v2_11_b.odd_lot_quote_size.size = 1

-- Parse: Odd Lot Quote Size
siac_cqs_output_cta_v2_11_b.odd_lot_quote_size.parse = TvbRange.uint

-- Display: Odd Lot Quote Size
siac_cqs_output_cta_v2_11_b.odd_lot_quote_size.display = function(value)
  return "Odd Lot Quote Size: "..value
end

-- Dissect: Odd Lot Quote Size
siac_cqs_output_cta_v2_11_b.odd_lot_quote_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.odd_lot_quote_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.odd_lot_quote_size.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.odd_lot_quote_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_quote_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price Long: Represents the lowest price acceptable to a prospective seller at a particular
-- time for a security. Has implied 6 decimal places

siac_cqs_output_cta_v2_11_b.offer_price_long = {}

-- Size: Offer Price Long
siac_cqs_output_cta_v2_11_b.offer_price_long.size = 8

-- Parse: Offer Price Long
siac_cqs_output_cta_v2_11_b.offer_price_long.parse = TvbRange.uint64

-- Display: Offer Price Long
siac_cqs_output_cta_v2_11_b.offer_price_long.display = function(value)
  return "Offer Price Long: "..value
end

-- Translate: Offer Price Long
siac_cqs_output_cta_v2_11_b.offer_price_long.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Offer Price Long
siac_cqs_output_cta_v2_11_b.offer_price_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.offer_price_long.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.offer_price_long.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.offer_price_long.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.offer_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.offer_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price Short: Represents the lowest price acceptable to a prospective seller at a particular
-- time for a security. Has implied 2 decimal places

siac_cqs_output_cta_v2_11_b.offer_price_short = {}

-- Size: Offer Price Short
siac_cqs_output_cta_v2_11_b.offer_price_short.size = 2

-- Parse: Offer Price Short
siac_cqs_output_cta_v2_11_b.offer_price_short.parse = TvbRange.uint

-- Display: Offer Price Short
siac_cqs_output_cta_v2_11_b.offer_price_short.display = function(value)
  return "Offer Price Short: "..value
end

-- Translate: Offer Price Short
siac_cqs_output_cta_v2_11_b.offer_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Offer Price Short
siac_cqs_output_cta_v2_11_b.offer_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.offer_price_short.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.offer_price_short.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.offer_price_short.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.offer_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.offer_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price Upper Limit Price Band: Offer Price represents the lowest price acceptable to a
-- prospective seller at a particular time for a security; Upper Limit Price Band represents the
-- upper price band value when Security Status Indicator is Limit Up-Limit Down Price Band

siac_cqs_output_cta_v2_11_b.offer_price_upper_limit_price_band = {}

-- Size: Offer Price Upper Limit Price Band
siac_cqs_output_cta_v2_11_b.offer_price_upper_limit_price_band.size = 8

-- Parse: Offer Price Upper Limit Price Band
siac_cqs_output_cta_v2_11_b.offer_price_upper_limit_price_band.parse = TvbRange.uint64

-- Display: Offer Price Upper Limit Price Band
siac_cqs_output_cta_v2_11_b.offer_price_upper_limit_price_band.display = function(value)
  return "Offer Price Upper Limit Price Band: "..value
end

-- Translate: Offer Price Upper Limit Price Band
siac_cqs_output_cta_v2_11_b.offer_price_upper_limit_price_band.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Offer Price Upper Limit Price Band
siac_cqs_output_cta_v2_11_b.offer_price_upper_limit_price_band.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.offer_price_upper_limit_price_band.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.offer_price_upper_limit_price_band.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.offer_price_upper_limit_price_band.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.offer_price_upper_limit_price_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.offer_price_upper_limit_price_band, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size Long: Identifies the number of shares for a symbol rounded down to the nearest
-- multiple of its Round Lot Size

siac_cqs_output_cta_v2_11_b.offer_size_long = {}

-- Size: Offer Size Long
siac_cqs_output_cta_v2_11_b.offer_size_long.size = 4

-- Parse: Offer Size Long
siac_cqs_output_cta_v2_11_b.offer_size_long.parse = TvbRange.uint

-- Display: Offer Size Long
siac_cqs_output_cta_v2_11_b.offer_size_long.display = function(value)
  return "Offer Size Long: "..value
end

-- Dissect: Offer Size Long
siac_cqs_output_cta_v2_11_b.offer_size_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.offer_size_long.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.offer_size_long.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.offer_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.offer_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size Short: Identifies the number of shares for a symbol rounded down to the nearest
-- multiple of its Round Lot Size

siac_cqs_output_cta_v2_11_b.offer_size_short = {}

-- Size: Offer Size Short
siac_cqs_output_cta_v2_11_b.offer_size_short.size = 2

-- Parse: Offer Size Short
siac_cqs_output_cta_v2_11_b.offer_size_short.parse = TvbRange.uint

-- Display: Offer Size Short
siac_cqs_output_cta_v2_11_b.offer_size_short.display = function(value)
  return "Offer Size Short: "..value
end

-- Dissect: Offer Size Short
siac_cqs_output_cta_v2_11_b.offer_size_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.offer_size_short.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.offer_size_short.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.offer_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.offer_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Identifies the Participant or Processor that generated the message

siac_cqs_output_cta_v2_11_b.participant_id = {}

-- Size: Participant Id
siac_cqs_output_cta_v2_11_b.participant_id.size = 1

-- Parse: Participant Id
siac_cqs_output_cta_v2_11_b.participant_id.parse = TvbRange.string

-- Display: Participant Id
siac_cqs_output_cta_v2_11_b.participant_id.labels = {
  ["A"] = "Participant Id: Nyse American (A)",
  ["B"] = "Participant Id: Nasdaq Omx Bx (B)",
  ["C"] = "Participant Id: Nyse National (C)",
  ["D"] = "Participant Id: Finra Adf (D)",
  ["F"] = "Participant Id: Texas Stock Exchange (F)",
  ["G"] = "Participant Id: 24X (G)",
  ["H"] = "Participant Id: Miax (H)",
  ["I"] = "Participant Id: Ise (I)",
  ["J"] = "Participant Id: Cboe Edga (J)",
  ["K"] = "Participant Id: Cboe Edgx (K)",
  ["L"] = "Participant Id: Ltse (L)",
  ["M"] = "Participant Id: Nyse Texas (M)",
  ["N"] = "Participant Id: Nyse (N)",
  ["P"] = "Participant Id: Nyse Arca (P)",
  ["S"] = "Participant Id: Cqs (S)",
  ["T"] = "Participant Id: Nasdaq (T)",
  ["U"] = "Participant Id: Memx (U)",
  ["V"] = "Participant Id: Iex (V)",
  ["W"] = "Participant Id: Cbsx (W)",
  ["X"] = "Participant Id: Nasdaq Omx Psx (X)",
  ["Y"] = "Participant Id: Cboe Byx (Y)",
  ["Z"] = "Participant Id: Cboe Bzx (Z)",
}

siac_cqs_output_cta_v2_11_b.participant_id.display = function(value)
  return siac_cqs_output_cta_v2_11_b.participant_id.labels[value] or "Participant Id: Unknown("..value..")"
end

-- Dissect: Participant Id
siac_cqs_output_cta_v2_11_b.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.participant_id.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Reference Number: Participant Reference Number is a pass-thru of the inbound
-- Participant Reference number assigned to a transaction

siac_cqs_output_cta_v2_11_b.participant_reference_number = {}

-- Size: Participant Reference Number
siac_cqs_output_cta_v2_11_b.participant_reference_number.size = 8

-- Parse: Participant Reference Number
siac_cqs_output_cta_v2_11_b.participant_reference_number.parse = TvbRange.int64

-- Display: Participant Reference Number
siac_cqs_output_cta_v2_11_b.participant_reference_number.display = function(value)
  return "Participant Reference Number: "..value
end

-- Dissect: Participant Reference Number
siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.participant_reference_number.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.participant_reference_number.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.participant_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.participant_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Listing Market Participant Id: Identifies the Primary Listing Market for a security

siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id = {}

-- Size: Primary Listing Market Participant Id
siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.size = 1

-- Parse: Primary Listing Market Participant Id
siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.parse = TvbRange.string

-- Display: Primary Listing Market Participant Id
siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.display = function(value)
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
siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.primary_listing_market_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Listing Market Previous Closing Price: Primary Listing Market Previous Closing Price. Has
-- implied 6 decimal places

siac_cqs_output_cta_v2_11_b.primary_listing_market_previous_closing_price = {}

-- Size: Primary Listing Market Previous Closing Price
siac_cqs_output_cta_v2_11_b.primary_listing_market_previous_closing_price.size = 8

-- Parse: Primary Listing Market Previous Closing Price
siac_cqs_output_cta_v2_11_b.primary_listing_market_previous_closing_price.parse = TvbRange.uint64

-- Display: Primary Listing Market Previous Closing Price
siac_cqs_output_cta_v2_11_b.primary_listing_market_previous_closing_price.display = function(value)
  return "Primary Listing Market Previous Closing Price: "..value
end

-- Translate: Primary Listing Market Previous Closing Price
siac_cqs_output_cta_v2_11_b.primary_listing_market_previous_closing_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Primary Listing Market Previous Closing Price
siac_cqs_output_cta_v2_11_b.primary_listing_market_previous_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.primary_listing_market_previous_closing_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.primary_listing_market_previous_closing_price.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.primary_listing_market_previous_closing_price.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.primary_listing_market_previous_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.primary_listing_market_previous_closing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prior Security Symbol: Contains the prior security symbol, left justified, space filled

siac_cqs_output_cta_v2_11_b.prior_security_symbol = {}

-- Size: Prior Security Symbol
siac_cqs_output_cta_v2_11_b.prior_security_symbol.size = 11

-- Display: Prior Security Symbol
siac_cqs_output_cta_v2_11_b.prior_security_symbol.display = function(value)
  return "Prior Security Symbol: "..value
end

-- Dissect: Prior Security Symbol
siac_cqs_output_cta_v2_11_b.prior_security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.prior_security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_output_cta_v2_11_b.prior_security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.prior_security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Condition: Denotes a particular condition applicable to the quote used to determine whether
-- a quote qualifies for the Best Bid and Best Offer calculation

siac_cqs_output_cta_v2_11_b.quote_condition = {}

-- Size: Quote Condition
siac_cqs_output_cta_v2_11_b.quote_condition.size = 1

-- Parse: Quote Condition
siac_cqs_output_cta_v2_11_b.quote_condition.parse = TvbRange.string

-- Display: Quote Condition
siac_cqs_output_cta_v2_11_b.quote_condition.display = function(value)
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
    return "Quote Condition: Regular (R)"
  end
  if value == "U" then
    return "Quote Condition: Slow Quote Due To Lrp Or Gap Quote On Both Sides (U)"
  end
  if value == "W" then
    return "Quote Condition: Slow Quote Due To Set Slow List On Both Sides (W)"
  end
  if value == "4" then
    return "Quote Condition: On Demand Intra Day Auction (4)"
  end

  return "Quote Condition: Unknown("..value..")"
end

-- Dissect: Quote Condition
siac_cqs_output_cta_v2_11_b.quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.quote_condition.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Message Type: Identifies the type of Quote message

siac_cqs_output_cta_v2_11_b.quote_message_type = {}

-- Size: Quote Message Type
siac_cqs_output_cta_v2_11_b.quote_message_type.size = 1

-- Parse: Quote Message Type
siac_cqs_output_cta_v2_11_b.quote_message_type.parse = TvbRange.string

-- Display: Quote Message Type
siac_cqs_output_cta_v2_11_b.quote_message_type.labels = {
  ["A"] = "Quote Message Type: Auction Status (A)",
  ["K"] = "Quote Message Type: Round Lot Long Quote (K)",
  ["M"] = "Quote Message Type: Odd Lot Long Quote (M)",
  ["P"] = "Quote Message Type: Round Lot Short Quote (P)",
  ["R"] = "Quote Message Type: Odd Lot Short Quote (R)",
  ["T"] = "Quote Message Type: Odd Lot Extended Quote (T)",
  ["U"] = "Quote Message Type: Round Lot Finra Adf Quote (U)",
  ["L"] = "Quote Message Type: Long Quote (L)",
  ["Q"] = "Quote Message Type: Short Quote (Q)",
  ["S"] = "Quote Message Type: Special Long Quote (S)",
}

siac_cqs_output_cta_v2_11_b.quote_message_type.display = function(value)
  return siac_cqs_output_cta_v2_11_b.quote_message_type.labels[value] or "Quote Message Type: Unknown("..value..")"
end

-- Dissect: Quote Message Type
siac_cqs_output_cta_v2_11_b.quote_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.quote_message_type.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.quote_message_type.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.quote_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.quote_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved: Space-filled. Field is reserved for future use

siac_cqs_output_cta_v2_11_b.reserved = {}

-- Size: Reserved
siac_cqs_output_cta_v2_11_b.reserved.size = 1

-- Parse: Reserved
siac_cqs_output_cta_v2_11_b.reserved.parse = TvbRange.bytes

-- Display: Reserved
siac_cqs_output_cta_v2_11_b.reserved.display = function(value)
  return "Reserved: "..value
end

-- Dissect: Reserved
siac_cqs_output_cta_v2_11_b.reserved.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.reserved.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.reserved.parse(range):tohex(false, " ")
  local display = siac_cqs_output_cta_v2_11_b.reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.reserved, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 128: Space-filled. Field is reserved for future use

siac_cqs_output_cta_v2_11_b.reserved_128 = {}

-- Size: Reserved 128
siac_cqs_output_cta_v2_11_b.reserved_128.size = 128

-- Parse: Reserved 128
siac_cqs_output_cta_v2_11_b.reserved_128.parse = TvbRange.bytes

-- Display: Reserved 128
siac_cqs_output_cta_v2_11_b.reserved_128.display = function(value)
  return "Reserved 128: "..value
end

-- Dissect: Reserved 128
siac_cqs_output_cta_v2_11_b.reserved_128.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.reserved_128.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.reserved_128.parse(range):tohex(false, " ")
  local display = siac_cqs_output_cta_v2_11_b.reserved_128.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.reserved_128, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 62: Space-filled. Field is reserved for future use

siac_cqs_output_cta_v2_11_b.reserved_62 = {}

-- Size: Reserved 62
siac_cqs_output_cta_v2_11_b.reserved_62.size = 62

-- Parse: Reserved 62
siac_cqs_output_cta_v2_11_b.reserved_62.parse = TvbRange.bytes

-- Display: Reserved 62
siac_cqs_output_cta_v2_11_b.reserved_62.display = function(value)
  return "Reserved 62: "..value
end

-- Dissect: Reserved 62
siac_cqs_output_cta_v2_11_b.reserved_62.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.reserved_62.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.reserved_62.parse(range):tohex(false, " ")
  local display = siac_cqs_output_cta_v2_11_b.reserved_62.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.reserved_62, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Retail Interest Indicator: Identifies Retail Price Improvement interest priced better than the
-- Protected Best Bid or Offer by a minimum of $0.001

siac_cqs_output_cta_v2_11_b.retail_interest_indicator = {}

-- Size: Retail Interest Indicator
siac_cqs_output_cta_v2_11_b.retail_interest_indicator.size = 1

-- Parse: Retail Interest Indicator
siac_cqs_output_cta_v2_11_b.retail_interest_indicator.parse = TvbRange.string

-- Display: Retail Interest Indicator
siac_cqs_output_cta_v2_11_b.retail_interest_indicator.display = function(value)
  if value == " " then
    return "Retail Interest Indicator: Retail Interest Indicator Not Applicable (<whitespace>)"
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
siac_cqs_output_cta_v2_11_b.retail_interest_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.retail_interest_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.retail_interest_indicator.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.retail_interest_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.retail_interest_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Retransmission Indicator

siac_cqs_output_cta_v2_11_b.retransmission_indicator = {}

-- Size: Retransmission Indicator
siac_cqs_output_cta_v2_11_b.retransmission_indicator.size = 1

-- Parse: Retransmission Indicator
siac_cqs_output_cta_v2_11_b.retransmission_indicator.parse = TvbRange.string

-- Display: Retransmission Indicator
siac_cqs_output_cta_v2_11_b.retransmission_indicator.display = function(value)
  return "Retransmission Indicator: "..value
end

-- Dissect: Retransmission Indicator
siac_cqs_output_cta_v2_11_b.retransmission_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.retransmission_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.retransmission_indicator.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.retransmission_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.retransmission_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Bid Price Long: Round Lot Bid Price, Long: implied 6 decimal places. Represents the
-- highest protected bid price for a Participant at a particular time for a security

siac_cqs_output_cta_v2_11_b.round_lot_bid_price_long = {}

-- Size: Round Lot Bid Price Long
siac_cqs_output_cta_v2_11_b.round_lot_bid_price_long.size = 8

-- Parse: Round Lot Bid Price Long
siac_cqs_output_cta_v2_11_b.round_lot_bid_price_long.parse = TvbRange.uint64

-- Display: Round Lot Bid Price Long
siac_cqs_output_cta_v2_11_b.round_lot_bid_price_long.display = function(value)
  return "Round Lot Bid Price Long: "..value
end

-- Translate: Round Lot Bid Price Long
siac_cqs_output_cta_v2_11_b.round_lot_bid_price_long.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Round Lot Bid Price Long
siac_cqs_output_cta_v2_11_b.round_lot_bid_price_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.round_lot_bid_price_long.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.round_lot_bid_price_long.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.round_lot_bid_price_long.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.round_lot_bid_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_bid_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Bid Price Lower Limit Price Band: Implied 6 decimal places. Round Lot Bid Price, or the
-- Lower Limit Price Band when the Security Status Indicator is Limit Up-Limit Down Price Band

siac_cqs_output_cta_v2_11_b.round_lot_bid_price_lower_limit_price_band = {}

-- Size: Round Lot Bid Price Lower Limit Price Band
siac_cqs_output_cta_v2_11_b.round_lot_bid_price_lower_limit_price_band.size = 8

-- Parse: Round Lot Bid Price Lower Limit Price Band
siac_cqs_output_cta_v2_11_b.round_lot_bid_price_lower_limit_price_band.parse = TvbRange.uint64

-- Display: Round Lot Bid Price Lower Limit Price Band
siac_cqs_output_cta_v2_11_b.round_lot_bid_price_lower_limit_price_band.display = function(value)
  return "Round Lot Bid Price Lower Limit Price Band: "..value
end

-- Translate: Round Lot Bid Price Lower Limit Price Band
siac_cqs_output_cta_v2_11_b.round_lot_bid_price_lower_limit_price_band.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Round Lot Bid Price Lower Limit Price Band
siac_cqs_output_cta_v2_11_b.round_lot_bid_price_lower_limit_price_band.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.round_lot_bid_price_lower_limit_price_band.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.round_lot_bid_price_lower_limit_price_band.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.round_lot_bid_price_lower_limit_price_band.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.round_lot_bid_price_lower_limit_price_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_bid_price_lower_limit_price_band, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Bid Price Short: Round Lot Bid Price, Short: implied 2 decimal places. Represents the
-- highest protected bid price for a Participant at a particular time for a security

siac_cqs_output_cta_v2_11_b.round_lot_bid_price_short = {}

-- Size: Round Lot Bid Price Short
siac_cqs_output_cta_v2_11_b.round_lot_bid_price_short.size = 2

-- Parse: Round Lot Bid Price Short
siac_cqs_output_cta_v2_11_b.round_lot_bid_price_short.parse = TvbRange.uint

-- Display: Round Lot Bid Price Short
siac_cqs_output_cta_v2_11_b.round_lot_bid_price_short.display = function(value)
  return "Round Lot Bid Price Short: "..value
end

-- Translate: Round Lot Bid Price Short
siac_cqs_output_cta_v2_11_b.round_lot_bid_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Round Lot Bid Price Short
siac_cqs_output_cta_v2_11_b.round_lot_bid_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.round_lot_bid_price_short.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.round_lot_bid_price_short.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.round_lot_bid_price_short.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.round_lot_bid_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_bid_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Bid Size Long: Round Lot Bid Size, Integer. Number of shares rounded down to the
-- nearest multiple of the symbol's Round Lot Size

siac_cqs_output_cta_v2_11_b.round_lot_bid_size_long = {}

-- Size: Round Lot Bid Size Long
siac_cqs_output_cta_v2_11_b.round_lot_bid_size_long.size = 4

-- Parse: Round Lot Bid Size Long
siac_cqs_output_cta_v2_11_b.round_lot_bid_size_long.parse = TvbRange.uint

-- Display: Round Lot Bid Size Long
siac_cqs_output_cta_v2_11_b.round_lot_bid_size_long.display = function(value)
  return "Round Lot Bid Size Long: "..value
end

-- Dissect: Round Lot Bid Size Long
siac_cqs_output_cta_v2_11_b.round_lot_bid_size_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.round_lot_bid_size_long.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.round_lot_bid_size_long.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.round_lot_bid_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_bid_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Bid Size Short: Round Lot Bid Size, Short. Number of shares rounded down to the nearest
-- multiple of the symbol's Round Lot Size

siac_cqs_output_cta_v2_11_b.round_lot_bid_size_short = {}

-- Size: Round Lot Bid Size Short
siac_cqs_output_cta_v2_11_b.round_lot_bid_size_short.size = 2

-- Parse: Round Lot Bid Size Short
siac_cqs_output_cta_v2_11_b.round_lot_bid_size_short.parse = TvbRange.uint

-- Display: Round Lot Bid Size Short
siac_cqs_output_cta_v2_11_b.round_lot_bid_size_short.display = function(value)
  return "Round Lot Bid Size Short: "..value
end

-- Dissect: Round Lot Bid Size Short
siac_cqs_output_cta_v2_11_b.round_lot_bid_size_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.round_lot_bid_size_short.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.round_lot_bid_size_short.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.round_lot_bid_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_bid_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Offer Price Long: Round Lot Offer Price, Long: implied 6 decimal places. Represents the
-- lowest protected offer price for a Participant at a particular time for a security

siac_cqs_output_cta_v2_11_b.round_lot_offer_price_long = {}

-- Size: Round Lot Offer Price Long
siac_cqs_output_cta_v2_11_b.round_lot_offer_price_long.size = 8

-- Parse: Round Lot Offer Price Long
siac_cqs_output_cta_v2_11_b.round_lot_offer_price_long.parse = TvbRange.uint64

-- Display: Round Lot Offer Price Long
siac_cqs_output_cta_v2_11_b.round_lot_offer_price_long.display = function(value)
  return "Round Lot Offer Price Long: "..value
end

-- Translate: Round Lot Offer Price Long
siac_cqs_output_cta_v2_11_b.round_lot_offer_price_long.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Round Lot Offer Price Long
siac_cqs_output_cta_v2_11_b.round_lot_offer_price_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.round_lot_offer_price_long.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.round_lot_offer_price_long.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.round_lot_offer_price_long.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.round_lot_offer_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_offer_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Offer Price Short: Round Lot Offer Price, Short: implied 2 decimal places. Represents
-- the lowest protected offer price for a Participant at a particular time for a security

siac_cqs_output_cta_v2_11_b.round_lot_offer_price_short = {}

-- Size: Round Lot Offer Price Short
siac_cqs_output_cta_v2_11_b.round_lot_offer_price_short.size = 2

-- Parse: Round Lot Offer Price Short
siac_cqs_output_cta_v2_11_b.round_lot_offer_price_short.parse = TvbRange.uint

-- Display: Round Lot Offer Price Short
siac_cqs_output_cta_v2_11_b.round_lot_offer_price_short.display = function(value)
  return "Round Lot Offer Price Short: "..value
end

-- Translate: Round Lot Offer Price Short
siac_cqs_output_cta_v2_11_b.round_lot_offer_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Round Lot Offer Price Short
siac_cqs_output_cta_v2_11_b.round_lot_offer_price_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.round_lot_offer_price_short.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.round_lot_offer_price_short.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.round_lot_offer_price_short.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.round_lot_offer_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_offer_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Offer Price Upper Limit Price Band: Implied 6 decimal places. Round Lot Offer Price, or
-- the Upper Limit Price Band when the Security Status Indicator is Limit Up-Limit Down Price Band

siac_cqs_output_cta_v2_11_b.round_lot_offer_price_upper_limit_price_band = {}

-- Size: Round Lot Offer Price Upper Limit Price Band
siac_cqs_output_cta_v2_11_b.round_lot_offer_price_upper_limit_price_band.size = 8

-- Parse: Round Lot Offer Price Upper Limit Price Band
siac_cqs_output_cta_v2_11_b.round_lot_offer_price_upper_limit_price_band.parse = TvbRange.uint64

-- Display: Round Lot Offer Price Upper Limit Price Band
siac_cqs_output_cta_v2_11_b.round_lot_offer_price_upper_limit_price_band.display = function(value)
  return "Round Lot Offer Price Upper Limit Price Band: "..value
end

-- Translate: Round Lot Offer Price Upper Limit Price Band
siac_cqs_output_cta_v2_11_b.round_lot_offer_price_upper_limit_price_band.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Round Lot Offer Price Upper Limit Price Band
siac_cqs_output_cta_v2_11_b.round_lot_offer_price_upper_limit_price_band.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.round_lot_offer_price_upper_limit_price_band.size
  local range = buffer(offset, length)
  local raw = siac_cqs_output_cta_v2_11_b.round_lot_offer_price_upper_limit_price_band.parse(range)
  local value = siac_cqs_output_cta_v2_11_b.round_lot_offer_price_upper_limit_price_band.translate(raw)
  local display = siac_cqs_output_cta_v2_11_b.round_lot_offer_price_upper_limit_price_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_offer_price_upper_limit_price_band, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Offer Size Long: Round Lot Offer Size, Integer. Number of shares rounded down to the
-- nearest multiple of the symbol's Round Lot Size

siac_cqs_output_cta_v2_11_b.round_lot_offer_size_long = {}

-- Size: Round Lot Offer Size Long
siac_cqs_output_cta_v2_11_b.round_lot_offer_size_long.size = 4

-- Parse: Round Lot Offer Size Long
siac_cqs_output_cta_v2_11_b.round_lot_offer_size_long.parse = TvbRange.uint

-- Display: Round Lot Offer Size Long
siac_cqs_output_cta_v2_11_b.round_lot_offer_size_long.display = function(value)
  return "Round Lot Offer Size Long: "..value
end

-- Dissect: Round Lot Offer Size Long
siac_cqs_output_cta_v2_11_b.round_lot_offer_size_long.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.round_lot_offer_size_long.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.round_lot_offer_size_long.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.round_lot_offer_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_offer_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Offer Size Short: Round Lot Offer Size, Short. Number of shares rounded down to the
-- nearest multiple of the symbol's Round Lot Size

siac_cqs_output_cta_v2_11_b.round_lot_offer_size_short = {}

-- Size: Round Lot Offer Size Short
siac_cqs_output_cta_v2_11_b.round_lot_offer_size_short.size = 2

-- Parse: Round Lot Offer Size Short
siac_cqs_output_cta_v2_11_b.round_lot_offer_size_short.parse = TvbRange.uint

-- Display: Round Lot Offer Size Short
siac_cqs_output_cta_v2_11_b.round_lot_offer_size_short.display = function(value)
  return "Round Lot Offer Size Short: "..value
end

-- Dissect: Round Lot Offer Size Short
siac_cqs_output_cta_v2_11_b.round_lot_offer_size_short.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.round_lot_offer_size_short.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.round_lot_offer_size_short.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.round_lot_offer_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_offer_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Round-lot size for a symbol can consist of 1, 10, 40 or 100 shares

siac_cqs_output_cta_v2_11_b.round_lot_size = {}

-- Size: Round Lot Size
siac_cqs_output_cta_v2_11_b.round_lot_size.size = 2

-- Parse: Round Lot Size
siac_cqs_output_cta_v2_11_b.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
siac_cqs_output_cta_v2_11_b.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
siac_cqs_output_cta_v2_11_b.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.round_lot_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.round_lot_size.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved: Space-filled. Field is reserved for future use

siac_cqs_output_cta_v2_11_b.second_reserved = {}

-- Size: Second Reserved
siac_cqs_output_cta_v2_11_b.second_reserved.size = 1

-- Parse: Second Reserved
siac_cqs_output_cta_v2_11_b.second_reserved.parse = TvbRange.bytes

-- Display: Second Reserved
siac_cqs_output_cta_v2_11_b.second_reserved.display = function(value)
  return "Second Reserved: "..value
end

-- Dissect: Second Reserved
siac_cqs_output_cta_v2_11_b.second_reserved.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.second_reserved.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.second_reserved.parse(range):tohex(false, " ")
  local display = siac_cqs_output_cta_v2_11_b.second_reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.second_reserved, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Contains The Number Seconds From Epoch 111970000000 Utc

siac_cqs_output_cta_v2_11_b.seconds = {}

-- Size: Seconds
siac_cqs_output_cta_v2_11_b.seconds.size = 4

-- Parse: Seconds
siac_cqs_output_cta_v2_11_b.seconds.parse = TvbRange.uint

-- Dissect: Seconds
siac_cqs_output_cta_v2_11_b.seconds.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.seconds.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_siac_cqs_output_cta_v2_11_b.fields.seconds
  if siac_cqs_output_cta_v2_11_b.timestamp_format == 3 then field = omi_siac_cqs_output_cta_v2_11_b.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Security Status Indicator: Reports trading suspensions, price indications, trading range
-- indications, LULD Price Bands and Market Wide Circuit Breaker activity

siac_cqs_output_cta_v2_11_b.security_status_indicator = {}

-- Size: Security Status Indicator
siac_cqs_output_cta_v2_11_b.security_status_indicator.size = 1

-- Parse: Security Status Indicator
siac_cqs_output_cta_v2_11_b.security_status_indicator.parse = TvbRange.string

-- Display: Security Status Indicator
siac_cqs_output_cta_v2_11_b.security_status_indicator.display = function(value)
  if value == " " then
    return "Security Status Indicator: Security Status Indicator Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Security Status Indicator: Additional Information Requested (A)"
  end
  if value == "C" then
    return "Security Status Indicator: Regulatory Concern (C)"
  end
  if value == "D" then
    return "Security Status Indicator: News Released (D)"
  end
  if value == "E" then
    return "Security Status Indicator: Merger Effective (E)"
  end
  if value == "F" then
    return "Security Status Indicator: Etf Component Prices Not Available (F)"
  end
  if value == "G" then
    return "Security Status Indicator: Trading Range Indication (G)"
  end
  if value == "I" then
    return "Security Status Indicator: Order Imbalance (I)"
  end
  if value == "M" then
    return "Security Status Indicator: Limit Up Limit Down Trading Pause (M)"
  end
  if value == "N" then
    return "Security Status Indicator: Corporate Action (N)"
  end
  if value == "O" then
    return "Security Status Indicator: New Security Offering (O)"
  end
  if value == "P" then
    return "Security Status Indicator: News Pending (P)"
  end
  if value == "V" then
    return "Security Status Indicator: Intraday Indicative Value Not Available (V)"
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
    return "Security Status Indicator: Reserved (Z)"
  end
  if value == "0" then
    return "Security Status Indicator: Limit Up Limit Down Price Band (0)"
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
    return "Security Status Indicator: Republished Limit Up Limit Down Price Band (9)"
  end

  return "Security Status Indicator: Unknown("..value..")"
end

-- Dissect: Security Status Indicator
siac_cqs_output_cta_v2_11_b.security_status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.security_status_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.security_status_indicator.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.security_status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.security_status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Contains the security symbol. Left justified, space-filled

siac_cqs_output_cta_v2_11_b.security_symbol = {}

-- Size: Security Symbol
siac_cqs_output_cta_v2_11_b.security_symbol.size = 11

-- Display: Security Symbol
siac_cqs_output_cta_v2_11_b.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
siac_cqs_output_cta_v2_11_b.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_output_cta_v2_11_b.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol 5: Contains the security symbol. Left justified, space-filled

siac_cqs_output_cta_v2_11_b.security_symbol_5 = {}

-- Size: Security Symbol 5
siac_cqs_output_cta_v2_11_b.security_symbol_5.size = 5

-- Display: Security Symbol 5
siac_cqs_output_cta_v2_11_b.security_symbol_5.display = function(value)
  return "Security Symbol 5: "..value
end

-- Dissect: Security Symbol 5
siac_cqs_output_cta_v2_11_b.security_symbol_5.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.security_symbol_5.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_output_cta_v2_11_b.security_symbol_5.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.security_symbol_5, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Condition: Identifies the settlement condition for a security

siac_cqs_output_cta_v2_11_b.settlement_condition = {}

-- Size: Settlement Condition
siac_cqs_output_cta_v2_11_b.settlement_condition.size = 1

-- Parse: Settlement Condition
siac_cqs_output_cta_v2_11_b.settlement_condition.parse = TvbRange.string

-- Display: Settlement Condition
siac_cqs_output_cta_v2_11_b.settlement_condition.display = function(value)
  if value == " " then
    return "Settlement Condition: Regular Way Settlement (<whitespace>)"
  end
  if value == "A" then
    return "Settlement Condition: Cash Settlement (A)"
  end
  if value == "B" then
    return "Settlement Condition: Next Day Settlement (B)"
  end

  return "Settlement Condition: Unknown("..value..")"
end

-- Dissect: Settlement Condition
siac_cqs_output_cta_v2_11_b.settlement_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.settlement_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.settlement_condition.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.settlement_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.settlement_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Restriction Indicator: Identifies whether or not a Short Sale Restriction is in effect

siac_cqs_output_cta_v2_11_b.short_sale_restriction_indicator = {}

-- Size: Short Sale Restriction Indicator
siac_cqs_output_cta_v2_11_b.short_sale_restriction_indicator.size = 1

-- Parse: Short Sale Restriction Indicator
siac_cqs_output_cta_v2_11_b.short_sale_restriction_indicator.parse = TvbRange.string

-- Display: Short Sale Restriction Indicator
siac_cqs_output_cta_v2_11_b.short_sale_restriction_indicator.display = function(value)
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
siac_cqs_output_cta_v2_11_b.short_sale_restriction_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.short_sale_restriction_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.short_sale_restriction_indicator.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.short_sale_restriction_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.short_sale_restriction_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sip Generated Message Identifier: Identifies CQS as the originator of a message

siac_cqs_output_cta_v2_11_b.sip_generated_message_identifier = {}

-- Size: Sip Generated Message Identifier
siac_cqs_output_cta_v2_11_b.sip_generated_message_identifier.size = 1

-- Parse: Sip Generated Message Identifier
siac_cqs_output_cta_v2_11_b.sip_generated_message_identifier.parse = TvbRange.string

-- Display: Sip Generated Message Identifier
siac_cqs_output_cta_v2_11_b.sip_generated_message_identifier.display = function(value)
  if value == " " then
    return "Sip Generated Message Identifier: Sip Generated Message Not Applicable (<whitespace>)"
  end
  if value == "S" then
    return "Sip Generated Message Identifier: Consolidated Quotation System (S)"
  end

  return "Sip Generated Message Identifier: Unknown("..value..")"
end

-- Dissect: Sip Generated Message Identifier
siac_cqs_output_cta_v2_11_b.sip_generated_message_identifier.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.sip_generated_message_identifier.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.sip_generated_message_identifier.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.sip_generated_message_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.sip_generated_message_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Test: Identifies whether the security symbol is a test symbol

siac_cqs_output_cta_v2_11_b.test = {}

-- Size: Test
siac_cqs_output_cta_v2_11_b.test.size = 1

-- Parse: Test
siac_cqs_output_cta_v2_11_b.test.parse = TvbRange.string

-- Display: Test
siac_cqs_output_cta_v2_11_b.test.labels = {
  ["0"] = "Test: Not A Test Symbol (0)",
  ["1"] = "Test: Test Symbol (1)",
}

siac_cqs_output_cta_v2_11_b.test.display = function(value)
  return siac_cqs_output_cta_v2_11_b.test.labels[value] or "Test: Unknown("..value..")"
end

-- Dissect: Test
siac_cqs_output_cta_v2_11_b.test.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.test.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.test.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.test.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.test, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Id: The Transaction ID will be populated by CQS and is Reserved for Internal Use only

siac_cqs_output_cta_v2_11_b.transaction_id = {}

-- Size: Transaction Id
siac_cqs_output_cta_v2_11_b.transaction_id.size = 4

-- Parse: Transaction Id
siac_cqs_output_cta_v2_11_b.transaction_id.parse = TvbRange.uint

-- Display: Transaction Id
siac_cqs_output_cta_v2_11_b.transaction_id.display = function(value)
  return "Transaction Id: "..value
end

-- Dissect: Transaction Id
siac_cqs_output_cta_v2_11_b.transaction_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.transaction_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.transaction_id.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.transaction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.transaction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Designates The Cta Binary Version

siac_cqs_output_cta_v2_11_b.version = {}

-- Size: Version
siac_cqs_output_cta_v2_11_b.version.size = 1

-- Parse: Version
siac_cqs_output_cta_v2_11_b.version.parse = TvbRange.uint

-- Display: Version
siac_cqs_output_cta_v2_11_b.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
siac_cqs_output_cta_v2_11_b.version.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_output_cta_v2_11_b.version.size
  local range = buffer(offset, length)
  local value = siac_cqs_output_cta_v2_11_b.version.parse(range)
  local display = siac_cqs_output_cta_v2_11_b.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Siac Cqs Output Cta 2.11.b
-----------------------------------------------------------------------

-- ***********************************************************************
-- Best Odd Lot Offer Appendage

siac_cqs_output_cta_v2_11_b.best_odd_lot_offer_appendage = {}

-- Size: Best Odd Lot Offer Appendage
siac_cqs_output_cta_v2_11_b.best_odd_lot_offer_appendage.size =
  siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_participant_id.size + 
  siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_price.size + 
  siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_size.size + 
  siac_cqs_output_cta_v2_11_b.odd_lot_finra_best_offer_market_maker_id.size

-- Display: Best Odd Lot Offer Appendage
siac_cqs_output_cta_v2_11_b.best_odd_lot_offer_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Odd Lot Offer Appendage
siac_cqs_output_cta_v2_11_b.best_odd_lot_offer_appendage.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Odd Lot Best Offer Participant Id: Char
  index, odd_lot_best_offer_participant_id = siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_participant_id.dissect(buffer, index, packet, parent)

  -- Odd Lot Best Offer Quote Price: Long
  index, odd_lot_best_offer_quote_price = siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_price.dissect(buffer, index, packet, parent)

  -- Odd Lot Best Offer Quote Size: Byte
  index, odd_lot_best_offer_quote_size = siac_cqs_output_cta_v2_11_b.odd_lot_best_offer_quote_size.dissect(buffer, index, packet, parent)

  -- Odd Lot Finra Best Offer Market Maker Id: Char[]
  index, odd_lot_finra_best_offer_market_maker_id = siac_cqs_output_cta_v2_11_b.odd_lot_finra_best_offer_market_maker_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Odd Lot Offer Appendage
siac_cqs_output_cta_v2_11_b.best_odd_lot_offer_appendage.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.best_odd_lot_offer_appendage, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.best_odd_lot_offer_appendage.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.best_odd_lot_offer_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.best_odd_lot_offer_appendage.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Odd Lot Bid Appendage

siac_cqs_output_cta_v2_11_b.best_odd_lot_bid_appendage = {}

-- Size: Best Odd Lot Bid Appendage
siac_cqs_output_cta_v2_11_b.best_odd_lot_bid_appendage.size =
  siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_participant_id.size + 
  siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_price.size + 
  siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_size.size + 
  siac_cqs_output_cta_v2_11_b.odd_lot_finra_best_bid_market_maker_id.size

-- Display: Best Odd Lot Bid Appendage
siac_cqs_output_cta_v2_11_b.best_odd_lot_bid_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Odd Lot Bid Appendage
siac_cqs_output_cta_v2_11_b.best_odd_lot_bid_appendage.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Odd Lot Best Bid Participant Id: Char
  index, odd_lot_best_bid_participant_id = siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_participant_id.dissect(buffer, index, packet, parent)

  -- Odd Lot Best Bid Quote Price: Long
  index, odd_lot_best_bid_quote_price = siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_price.dissect(buffer, index, packet, parent)

  -- Odd Lot Best Bid Quote Size: Byte
  index, odd_lot_best_bid_quote_size = siac_cqs_output_cta_v2_11_b.odd_lot_best_bid_quote_size.dissect(buffer, index, packet, parent)

  -- Odd Lot Finra Best Bid Market Maker Id: Char[]
  index, odd_lot_finra_best_bid_market_maker_id = siac_cqs_output_cta_v2_11_b.odd_lot_finra_best_bid_market_maker_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Odd Lot Bid Appendage
siac_cqs_output_cta_v2_11_b.best_odd_lot_bid_appendage.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.best_odd_lot_bid_appendage, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.best_odd_lot_bid_appendage.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.best_odd_lot_bid_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.best_odd_lot_bid_appendage.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Odd Lot Offer Extended Quote Appendage: Repeating Odd Lot Extended Quote Appendage for the offer
-- side

siac_cqs_output_cta_v2_11_b.odd_lot_offer_extended_quote_appendage = {}

-- Size: Odd Lot Offer Extended Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_offer_extended_quote_appendage.size =
  siac_cqs_output_cta_v2_11_b.odd_lot_quote_participant_id.size + 
  siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_long.size + 
  siac_cqs_output_cta_v2_11_b.odd_lot_quote_size.size + 
  siac_cqs_output_cta_v2_11_b.odd_lot_finra_market_maker_id.size

-- Display: Odd Lot Offer Extended Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_offer_extended_quote_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Offer Extended Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_offer_extended_quote_appendage.fields = function(buffer, offset, packet, parent, odd_lot_offer_extended_quote_appendage_index)
  local index = offset

  -- Implicit Odd Lot Offer Extended Quote Appendage Index
  if odd_lot_offer_extended_quote_appendage_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_offer_extended_quote_appendage_index, odd_lot_offer_extended_quote_appendage_index)
    tree.set_generated(iteration)
  end

  -- Odd Lot Quote Participant Id: Char
  index, odd_lot_quote_participant_id = siac_cqs_output_cta_v2_11_b.odd_lot_quote_participant_id.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Price Long: Long
  index, odd_lot_quote_price_long = siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_long.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Size: Byte
  index, odd_lot_quote_size = siac_cqs_output_cta_v2_11_b.odd_lot_quote_size.dissect(buffer, index, packet, parent)

  -- Odd Lot Finra Market Maker Id: Char[]
  index, odd_lot_finra_market_maker_id = siac_cqs_output_cta_v2_11_b.odd_lot_finra_market_maker_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Odd Lot Offer Extended Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_offer_extended_quote_appendage.dissect = function(buffer, offset, packet, parent, odd_lot_offer_extended_quote_appendage_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_offer_extended_quote_appendage, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.odd_lot_offer_extended_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_offer_extended_quote_appendage_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.odd_lot_offer_extended_quote_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.odd_lot_offer_extended_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_offer_extended_quote_appendage_index)
  end
end

-- ***********************************************************************
-- Odd Lot Bid Extended Quote Appendage: Repeating Odd Lot Extended Quote Appendage for the bid side

siac_cqs_output_cta_v2_11_b.odd_lot_bid_extended_quote_appendage = {}

-- Size: Odd Lot Bid Extended Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_bid_extended_quote_appendage.size =
  siac_cqs_output_cta_v2_11_b.odd_lot_quote_participant_id.size + 
  siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_long.size + 
  siac_cqs_output_cta_v2_11_b.odd_lot_quote_size.size + 
  siac_cqs_output_cta_v2_11_b.odd_lot_finra_market_maker_id.size

-- Display: Odd Lot Bid Extended Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_bid_extended_quote_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Bid Extended Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_bid_extended_quote_appendage.fields = function(buffer, offset, packet, parent, odd_lot_bid_extended_quote_appendage_index)
  local index = offset

  -- Implicit Odd Lot Bid Extended Quote Appendage Index
  if odd_lot_bid_extended_quote_appendage_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_bid_extended_quote_appendage_index, odd_lot_bid_extended_quote_appendage_index)
    tree.set_generated(iteration)
  end

  -- Odd Lot Quote Participant Id: Char
  index, odd_lot_quote_participant_id = siac_cqs_output_cta_v2_11_b.odd_lot_quote_participant_id.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Price Long: Long
  index, odd_lot_quote_price_long = siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_long.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Size: Byte
  index, odd_lot_quote_size = siac_cqs_output_cta_v2_11_b.odd_lot_quote_size.dissect(buffer, index, packet, parent)

  -- Odd Lot Finra Market Maker Id: Char[]
  index, odd_lot_finra_market_maker_id = siac_cqs_output_cta_v2_11_b.odd_lot_finra_market_maker_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Odd Lot Bid Extended Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_bid_extended_quote_appendage.dissect = function(buffer, offset, packet, parent, odd_lot_bid_extended_quote_appendage_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_bid_extended_quote_appendage, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.odd_lot_bid_extended_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_bid_extended_quote_appendage_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.odd_lot_bid_extended_quote_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.odd_lot_bid_extended_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_bid_extended_quote_appendage_index)
  end
end

-- ***********************************************************************
-- Timestamp 1

siac_cqs_output_cta_v2_11_b.timestamp_1 = {}

-- Size: Timestamp 1
siac_cqs_output_cta_v2_11_b.timestamp_1.size =
  siac_cqs_output_cta_v2_11_b.seconds.size + 
  siac_cqs_output_cta_v2_11_b.nanoseconds.size

-- Display: Timestamp 1
siac_cqs_output_cta_v2_11_b.timestamp_1.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cqs_output_cta_v2_11_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Timestamp 1
siac_cqs_output_cta_v2_11_b.timestamp_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: unsigned integer
  index, seconds = siac_cqs_output_cta_v2_11_b.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: unsigned integer
  index, nanoseconds = siac_cqs_output_cta_v2_11_b.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local timestamp_1 = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, timestamp_1
end

-- Dissect: Timestamp 1
siac_cqs_output_cta_v2_11_b.timestamp_1.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cqs_output_cta_v2_11_b.timestamp_1.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cqs_output_cta_v2_11_b.fields.timestamp_1_utc
    if siac_cqs_output_cta_v2_11_b.timestamp_format == 2 then field = omi_siac_cqs_output_cta_v2_11_b.fields.timestamp_1 end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = siac_cqs_output_cta_v2_11_b.timestamp_1.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.timestamp_1.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Odd Lot Extended Quote Message: Reports odd lot bids and offers via the optional repeatable Odd
-- Lot Extended Quote Appendages; an odd lot quote from any Participant including FINRA ADF can be
-- published via this message

siac_cqs_output_cta_v2_11_b.odd_lot_extended_quote_message = {}

-- Calculate size of: Odd Lot Extended Quote Message
siac_cqs_output_cta_v2_11_b.odd_lot_extended_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_output_cta_v2_11_b.participant_id.size

  index = index + siac_cqs_output_cta_v2_11_b.timestamp_1.size

  index = index + siac_cqs_output_cta_v2_11_b.message_id.size

  index = index + siac_cqs_output_cta_v2_11_b.transaction_id.size

  index = index + siac_cqs_output_cta_v2_11_b.participant_reference_number.size

  index = index + siac_cqs_output_cta_v2_11_b.security_symbol.size

  index = index + siac_cqs_output_cta_v2_11_b.bolo_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.clear_prior_odd_lot_quotes.size

  index = index + siac_cqs_output_cta_v2_11_b.count_of_odd_lot_bid_appendages.size

  index = index + siac_cqs_output_cta_v2_11_b.count_of_odd_lot_offer_appendages.size

  -- Calculate field size from count
  local odd_lot_bid_extended_quote_appendage_count = buffer(offset + index - 2, 1):uint()
  index = index + odd_lot_bid_extended_quote_appendage_count * 14

  -- Calculate field size from count
  local odd_lot_offer_extended_quote_appendage_count = buffer(offset + 36, 1):uint()
  index = index + odd_lot_offer_extended_quote_appendage_count * 14

  local bolo_indicator = buffer(offset + 33, 1):string()

  if bolo_indicator == "M" or bolo_indicator == "N" or bolo_indicator == "O" or bolo_indicator == "P" then
    index = index + siac_cqs_output_cta_v2_11_b.best_odd_lot_bid_appendage.size

  end

  local bolo_indicator = buffer(offset + 33, 1):string()

  if bolo_indicator == "C" or bolo_indicator == "G" or bolo_indicator == "K" or bolo_indicator == "O" then
    index = index + siac_cqs_output_cta_v2_11_b.best_odd_lot_offer_appendage.size

  end

  return index
end

-- Display: Odd Lot Extended Quote Message
siac_cqs_output_cta_v2_11_b.odd_lot_extended_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Extended Quote Message
siac_cqs_output_cta_v2_11_b.odd_lot_extended_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Bolo Indicator: Char
  index, bolo_indicator = siac_cqs_output_cta_v2_11_b.bolo_indicator.dissect(buffer, index, packet, parent)

  -- Clear Prior Odd Lot Quotes: Char
  index, clear_prior_odd_lot_quotes = siac_cqs_output_cta_v2_11_b.clear_prior_odd_lot_quotes.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Bid Appendages: Byte
  index, count_of_odd_lot_bid_appendages = siac_cqs_output_cta_v2_11_b.count_of_odd_lot_bid_appendages.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Offer Appendages: Byte
  index, count_of_odd_lot_offer_appendages = siac_cqs_output_cta_v2_11_b.count_of_odd_lot_offer_appendages.dissect(buffer, index, packet, parent)

  -- Repeating: Odd Lot Bid Extended Quote Appendage
  for odd_lot_bid_extended_quote_appendage_index = 1, count_of_odd_lot_bid_appendages do
    index, odd_lot_bid_extended_quote_appendage = siac_cqs_output_cta_v2_11_b.odd_lot_bid_extended_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_bid_extended_quote_appendage_index)
  end

  -- Repeating: Odd Lot Offer Extended Quote Appendage
  for odd_lot_offer_extended_quote_appendage_index = 1, count_of_odd_lot_offer_appendages do
    index, odd_lot_offer_extended_quote_appendage = siac_cqs_output_cta_v2_11_b.odd_lot_offer_extended_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_offer_extended_quote_appendage_index)
  end

  -- Runtime optional field: Best Odd Lot Bid Appendage
  local best_odd_lot_bid_appendage = nil

  local best_odd_lot_bid_appendage_exists = bolo_indicator == "M" or bolo_indicator == "N" or bolo_indicator == "O" or bolo_indicator == "P"

  if best_odd_lot_bid_appendage_exists then
    index, best_odd_lot_bid_appendage = siac_cqs_output_cta_v2_11_b.best_odd_lot_bid_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Best Odd Lot Offer Appendage
  local best_odd_lot_offer_appendage = nil

  local best_odd_lot_offer_appendage_exists = bolo_indicator == "C" or bolo_indicator == "G" or bolo_indicator == "K" or bolo_indicator == "O"

  if best_odd_lot_offer_appendage_exists then
    index, best_odd_lot_offer_appendage = siac_cqs_output_cta_v2_11_b.best_odd_lot_offer_appendage.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Odd Lot Extended Quote Message
siac_cqs_output_cta_v2_11_b.odd_lot_extended_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_extended_quote_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.odd_lot_extended_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.odd_lot_extended_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.odd_lot_extended_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Odd Lot Offer Long Quote Appendage: Repeating Odd Lot Long Quote Appendage for the offer side

siac_cqs_output_cta_v2_11_b.odd_lot_offer_long_quote_appendage = {}

-- Size: Odd Lot Offer Long Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_offer_long_quote_appendage.size =
  siac_cqs_output_cta_v2_11_b.odd_lot_quote_participant_id.size + 
  siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_long.size + 
  siac_cqs_output_cta_v2_11_b.odd_lot_quote_size.size

-- Display: Odd Lot Offer Long Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_offer_long_quote_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Offer Long Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_offer_long_quote_appendage.fields = function(buffer, offset, packet, parent, odd_lot_offer_long_quote_appendage_index)
  local index = offset

  -- Implicit Odd Lot Offer Long Quote Appendage Index
  if odd_lot_offer_long_quote_appendage_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_offer_long_quote_appendage_index, odd_lot_offer_long_quote_appendage_index)
    tree.set_generated(iteration)
  end

  -- Odd Lot Quote Participant Id: Char
  index, odd_lot_quote_participant_id = siac_cqs_output_cta_v2_11_b.odd_lot_quote_participant_id.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Price Long: Long
  index, odd_lot_quote_price_long = siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_long.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Size: Byte
  index, odd_lot_quote_size = siac_cqs_output_cta_v2_11_b.odd_lot_quote_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Odd Lot Offer Long Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_offer_long_quote_appendage.dissect = function(buffer, offset, packet, parent, odd_lot_offer_long_quote_appendage_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_offer_long_quote_appendage, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.odd_lot_offer_long_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_offer_long_quote_appendage_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.odd_lot_offer_long_quote_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.odd_lot_offer_long_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_offer_long_quote_appendage_index)
  end
end

-- ***********************************************************************
-- Odd Lot Bid Long Quote Appendage: Repeating Odd Lot Long Quote Appendage for the bid side

siac_cqs_output_cta_v2_11_b.odd_lot_bid_long_quote_appendage = {}

-- Size: Odd Lot Bid Long Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_bid_long_quote_appendage.size =
  siac_cqs_output_cta_v2_11_b.odd_lot_quote_participant_id.size + 
  siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_long.size + 
  siac_cqs_output_cta_v2_11_b.odd_lot_quote_size.size

-- Display: Odd Lot Bid Long Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_bid_long_quote_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Bid Long Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_bid_long_quote_appendage.fields = function(buffer, offset, packet, parent, odd_lot_bid_long_quote_appendage_index)
  local index = offset

  -- Implicit Odd Lot Bid Long Quote Appendage Index
  if odd_lot_bid_long_quote_appendage_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_bid_long_quote_appendage_index, odd_lot_bid_long_quote_appendage_index)
    tree.set_generated(iteration)
  end

  -- Odd Lot Quote Participant Id: Char
  index, odd_lot_quote_participant_id = siac_cqs_output_cta_v2_11_b.odd_lot_quote_participant_id.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Price Long: Long
  index, odd_lot_quote_price_long = siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_long.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Size: Byte
  index, odd_lot_quote_size = siac_cqs_output_cta_v2_11_b.odd_lot_quote_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Odd Lot Bid Long Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_bid_long_quote_appendage.dissect = function(buffer, offset, packet, parent, odd_lot_bid_long_quote_appendage_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_bid_long_quote_appendage, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.odd_lot_bid_long_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_bid_long_quote_appendage_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.odd_lot_bid_long_quote_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.odd_lot_bid_long_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_bid_long_quote_appendage_index)
  end
end

-- ***********************************************************************
-- Odd Lot Long Quote Message: Reports odd lot bids and offers via the optional repeatable Odd Lot
-- Long Quote Appendages; not used for FINRA ADF

siac_cqs_output_cta_v2_11_b.odd_lot_long_quote_message = {}

-- Calculate size of: Odd Lot Long Quote Message
siac_cqs_output_cta_v2_11_b.odd_lot_long_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_output_cta_v2_11_b.participant_id.size

  index = index + siac_cqs_output_cta_v2_11_b.timestamp_1.size

  index = index + siac_cqs_output_cta_v2_11_b.message_id.size

  index = index + siac_cqs_output_cta_v2_11_b.transaction_id.size

  index = index + siac_cqs_output_cta_v2_11_b.participant_reference_number.size

  index = index + siac_cqs_output_cta_v2_11_b.security_symbol.size

  index = index + siac_cqs_output_cta_v2_11_b.bolo_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.clear_prior_odd_lot_quotes.size

  index = index + siac_cqs_output_cta_v2_11_b.count_of_odd_lot_bid_appendages.size

  index = index + siac_cqs_output_cta_v2_11_b.count_of_odd_lot_offer_appendages.size

  -- Calculate field size from count
  local odd_lot_bid_long_quote_appendage_count = buffer(offset + index - 2, 1):uint()
  index = index + odd_lot_bid_long_quote_appendage_count * 10

  -- Calculate field size from count
  local odd_lot_offer_long_quote_appendage_count = buffer(offset + 36, 1):uint()
  index = index + odd_lot_offer_long_quote_appendage_count * 10

  local bolo_indicator = buffer(offset + 33, 1):string()

  if bolo_indicator == "M" or bolo_indicator == "N" or bolo_indicator == "O" or bolo_indicator == "P" then
    index = index + siac_cqs_output_cta_v2_11_b.best_odd_lot_bid_appendage.size

  end

  local bolo_indicator = buffer(offset + 33, 1):string()

  if bolo_indicator == "C" or bolo_indicator == "G" or bolo_indicator == "K" or bolo_indicator == "O" then
    index = index + siac_cqs_output_cta_v2_11_b.best_odd_lot_offer_appendage.size

  end

  return index
end

-- Display: Odd Lot Long Quote Message
siac_cqs_output_cta_v2_11_b.odd_lot_long_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Long Quote Message
siac_cqs_output_cta_v2_11_b.odd_lot_long_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Bolo Indicator: Char
  index, bolo_indicator = siac_cqs_output_cta_v2_11_b.bolo_indicator.dissect(buffer, index, packet, parent)

  -- Clear Prior Odd Lot Quotes: Char
  index, clear_prior_odd_lot_quotes = siac_cqs_output_cta_v2_11_b.clear_prior_odd_lot_quotes.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Bid Appendages: Byte
  index, count_of_odd_lot_bid_appendages = siac_cqs_output_cta_v2_11_b.count_of_odd_lot_bid_appendages.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Offer Appendages: Byte
  index, count_of_odd_lot_offer_appendages = siac_cqs_output_cta_v2_11_b.count_of_odd_lot_offer_appendages.dissect(buffer, index, packet, parent)

  -- Repeating: Odd Lot Bid Long Quote Appendage
  for odd_lot_bid_long_quote_appendage_index = 1, count_of_odd_lot_bid_appendages do
    index, odd_lot_bid_long_quote_appendage = siac_cqs_output_cta_v2_11_b.odd_lot_bid_long_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_bid_long_quote_appendage_index)
  end

  -- Repeating: Odd Lot Offer Long Quote Appendage
  for odd_lot_offer_long_quote_appendage_index = 1, count_of_odd_lot_offer_appendages do
    index, odd_lot_offer_long_quote_appendage = siac_cqs_output_cta_v2_11_b.odd_lot_offer_long_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_offer_long_quote_appendage_index)
  end

  -- Runtime optional field: Best Odd Lot Bid Appendage
  local best_odd_lot_bid_appendage = nil

  local best_odd_lot_bid_appendage_exists = bolo_indicator == "M" or bolo_indicator == "N" or bolo_indicator == "O" or bolo_indicator == "P"

  if best_odd_lot_bid_appendage_exists then
    index, best_odd_lot_bid_appendage = siac_cqs_output_cta_v2_11_b.best_odd_lot_bid_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Best Odd Lot Offer Appendage
  local best_odd_lot_offer_appendage = nil

  local best_odd_lot_offer_appendage_exists = bolo_indicator == "C" or bolo_indicator == "G" or bolo_indicator == "K" or bolo_indicator == "O"

  if best_odd_lot_offer_appendage_exists then
    index, best_odd_lot_offer_appendage = siac_cqs_output_cta_v2_11_b.best_odd_lot_offer_appendage.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Odd Lot Long Quote Message
siac_cqs_output_cta_v2_11_b.odd_lot_long_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_long_quote_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.odd_lot_long_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.odd_lot_long_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.odd_lot_long_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Odd Lot Offer Short Quote Appendage: Repeating Odd Lot Short Quote Appendage for the offer side

siac_cqs_output_cta_v2_11_b.odd_lot_offer_short_quote_appendage = {}

-- Size: Odd Lot Offer Short Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_offer_short_quote_appendage.size =
  siac_cqs_output_cta_v2_11_b.odd_lot_quote_participant_id.size + 
  siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_short.size + 
  siac_cqs_output_cta_v2_11_b.odd_lot_quote_size.size

-- Display: Odd Lot Offer Short Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_offer_short_quote_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Offer Short Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_offer_short_quote_appendage.fields = function(buffer, offset, packet, parent, odd_lot_offer_short_quote_appendage_index)
  local index = offset

  -- Implicit Odd Lot Offer Short Quote Appendage Index
  if odd_lot_offer_short_quote_appendage_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_offer_short_quote_appendage_index, odd_lot_offer_short_quote_appendage_index)
    tree.set_generated(iteration)
  end

  -- Odd Lot Quote Participant Id: Char
  index, odd_lot_quote_participant_id = siac_cqs_output_cta_v2_11_b.odd_lot_quote_participant_id.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Price Short: Short
  index, odd_lot_quote_price_short = siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_short.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Size: Byte
  index, odd_lot_quote_size = siac_cqs_output_cta_v2_11_b.odd_lot_quote_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Odd Lot Offer Short Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_offer_short_quote_appendage.dissect = function(buffer, offset, packet, parent, odd_lot_offer_short_quote_appendage_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_offer_short_quote_appendage, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.odd_lot_offer_short_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_offer_short_quote_appendage_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.odd_lot_offer_short_quote_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.odd_lot_offer_short_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_offer_short_quote_appendage_index)
  end
end

-- ***********************************************************************
-- Odd Lot Bid Short Quote Appendage: Repeating Odd Lot Short Quote Appendage for the bid side

siac_cqs_output_cta_v2_11_b.odd_lot_bid_short_quote_appendage = {}

-- Size: Odd Lot Bid Short Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_bid_short_quote_appendage.size =
  siac_cqs_output_cta_v2_11_b.odd_lot_quote_participant_id.size + 
  siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_short.size + 
  siac_cqs_output_cta_v2_11_b.odd_lot_quote_size.size

-- Display: Odd Lot Bid Short Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_bid_short_quote_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Bid Short Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_bid_short_quote_appendage.fields = function(buffer, offset, packet, parent, odd_lot_bid_short_quote_appendage_index)
  local index = offset

  -- Implicit Odd Lot Bid Short Quote Appendage Index
  if odd_lot_bid_short_quote_appendage_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_bid_short_quote_appendage_index, odd_lot_bid_short_quote_appendage_index)
    tree.set_generated(iteration)
  end

  -- Odd Lot Quote Participant Id: Char
  index, odd_lot_quote_participant_id = siac_cqs_output_cta_v2_11_b.odd_lot_quote_participant_id.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Price Short: Short
  index, odd_lot_quote_price_short = siac_cqs_output_cta_v2_11_b.odd_lot_quote_price_short.dissect(buffer, index, packet, parent)

  -- Odd Lot Quote Size: Byte
  index, odd_lot_quote_size = siac_cqs_output_cta_v2_11_b.odd_lot_quote_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Odd Lot Bid Short Quote Appendage
siac_cqs_output_cta_v2_11_b.odd_lot_bid_short_quote_appendage.dissect = function(buffer, offset, packet, parent, odd_lot_bid_short_quote_appendage_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_bid_short_quote_appendage, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.odd_lot_bid_short_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_bid_short_quote_appendage_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.odd_lot_bid_short_quote_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.odd_lot_bid_short_quote_appendage.fields(buffer, offset, packet, parent, odd_lot_bid_short_quote_appendage_index)
  end
end

-- ***********************************************************************
-- Odd Lot Short Quote Message: Reports odd lot bids and offers via the optional repeatable Odd Lot
-- Short Quote Appendages if the quote meets all the criteria and message format requirements,
-- otherwise Odd Lot Long Quote message is used; not used for FINRA ADF

siac_cqs_output_cta_v2_11_b.odd_lot_short_quote_message = {}

-- Calculate size of: Odd Lot Short Quote Message
siac_cqs_output_cta_v2_11_b.odd_lot_short_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_output_cta_v2_11_b.participant_id.size

  index = index + siac_cqs_output_cta_v2_11_b.timestamp_1.size

  index = index + siac_cqs_output_cta_v2_11_b.message_id.size

  index = index + siac_cqs_output_cta_v2_11_b.transaction_id.size

  index = index + siac_cqs_output_cta_v2_11_b.participant_reference_number.size

  index = index + siac_cqs_output_cta_v2_11_b.security_symbol_5.size

  index = index + siac_cqs_output_cta_v2_11_b.bolo_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.clear_prior_odd_lot_quotes.size

  index = index + siac_cqs_output_cta_v2_11_b.count_of_odd_lot_bid_appendages.size

  index = index + siac_cqs_output_cta_v2_11_b.count_of_odd_lot_offer_appendages.size

  -- Calculate field size from count
  local odd_lot_bid_short_quote_appendage_count = buffer(offset + index - 2, 1):uint()
  index = index + odd_lot_bid_short_quote_appendage_count * 4

  -- Calculate field size from count
  local odd_lot_offer_short_quote_appendage_count = buffer(offset + 30, 1):uint()
  index = index + odd_lot_offer_short_quote_appendage_count * 4

  local bolo_indicator = buffer(offset + 27, 1):string()

  if bolo_indicator == "M" or bolo_indicator == "N" or bolo_indicator == "O" or bolo_indicator == "P" then
    index = index + siac_cqs_output_cta_v2_11_b.best_odd_lot_bid_appendage.size

  end

  local bolo_indicator = buffer(offset + 27, 1):string()

  if bolo_indicator == "C" or bolo_indicator == "G" or bolo_indicator == "K" or bolo_indicator == "O" then
    index = index + siac_cqs_output_cta_v2_11_b.best_odd_lot_offer_appendage.size

  end

  return index
end

-- Display: Odd Lot Short Quote Message
siac_cqs_output_cta_v2_11_b.odd_lot_short_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Short Quote Message
siac_cqs_output_cta_v2_11_b.odd_lot_short_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol 5: Char[]
  index, security_symbol_5 = siac_cqs_output_cta_v2_11_b.security_symbol_5.dissect(buffer, index, packet, parent)

  -- Bolo Indicator: Char
  index, bolo_indicator = siac_cqs_output_cta_v2_11_b.bolo_indicator.dissect(buffer, index, packet, parent)

  -- Clear Prior Odd Lot Quotes: Char
  index, clear_prior_odd_lot_quotes = siac_cqs_output_cta_v2_11_b.clear_prior_odd_lot_quotes.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Bid Appendages: Byte
  index, count_of_odd_lot_bid_appendages = siac_cqs_output_cta_v2_11_b.count_of_odd_lot_bid_appendages.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Offer Appendages: Byte
  index, count_of_odd_lot_offer_appendages = siac_cqs_output_cta_v2_11_b.count_of_odd_lot_offer_appendages.dissect(buffer, index, packet, parent)

  -- Repeating: Odd Lot Bid Short Quote Appendage
  for odd_lot_bid_short_quote_appendage_index = 1, count_of_odd_lot_bid_appendages do
    index, odd_lot_bid_short_quote_appendage = siac_cqs_output_cta_v2_11_b.odd_lot_bid_short_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_bid_short_quote_appendage_index)
  end

  -- Repeating: Odd Lot Offer Short Quote Appendage
  for odd_lot_offer_short_quote_appendage_index = 1, count_of_odd_lot_offer_appendages do
    index, odd_lot_offer_short_quote_appendage = siac_cqs_output_cta_v2_11_b.odd_lot_offer_short_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_offer_short_quote_appendage_index)
  end

  -- Runtime optional field: Best Odd Lot Bid Appendage
  local best_odd_lot_bid_appendage = nil

  local best_odd_lot_bid_appendage_exists = bolo_indicator == "M" or bolo_indicator == "N" or bolo_indicator == "O" or bolo_indicator == "P"

  if best_odd_lot_bid_appendage_exists then
    index, best_odd_lot_bid_appendage = siac_cqs_output_cta_v2_11_b.best_odd_lot_bid_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Best Odd Lot Offer Appendage
  local best_odd_lot_offer_appendage = nil

  local best_odd_lot_offer_appendage_exists = bolo_indicator == "C" or bolo_indicator == "G" or bolo_indicator == "K" or bolo_indicator == "O"

  if best_odd_lot_offer_appendage_exists then
    index, best_odd_lot_offer_appendage = siac_cqs_output_cta_v2_11_b.best_odd_lot_offer_appendage.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Odd Lot Short Quote Message
siac_cqs_output_cta_v2_11_b.odd_lot_short_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.odd_lot_short_quote_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.odd_lot_short_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.odd_lot_short_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.odd_lot_short_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- National Best Bid And Offer Short Appendage

siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_short_appendage = {}

-- Size: National Best Bid And Offer Short Appendage
siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_short_appendage.size =
  siac_cqs_output_cta_v2_11_b.best_bid_participant_id.size + 
  siac_cqs_output_cta_v2_11_b.best_bid_price_short.size + 
  siac_cqs_output_cta_v2_11_b.best_bid_size_short.size + 
  siac_cqs_output_cta_v2_11_b.best_offer_participant_id.size + 
  siac_cqs_output_cta_v2_11_b.best_offer_price_short.size + 
  siac_cqs_output_cta_v2_11_b.best_offer_size_short.size

-- Display: National Best Bid And Offer Short Appendage
siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_short_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: National Best Bid And Offer Short Appendage
siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_short_appendage.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Best Bid Participant Id: Char
  index, best_bid_participant_id = siac_cqs_output_cta_v2_11_b.best_bid_participant_id.dissect(buffer, index, packet, parent)

  -- Best Bid Price Short: Short
  index, best_bid_price_short = siac_cqs_output_cta_v2_11_b.best_bid_price_short.dissect(buffer, index, packet, parent)

  -- Best Bid Size Short: Short
  index, best_bid_size_short = siac_cqs_output_cta_v2_11_b.best_bid_size_short.dissect(buffer, index, packet, parent)

  -- Best Offer Participant Id: Char
  index, best_offer_participant_id = siac_cqs_output_cta_v2_11_b.best_offer_participant_id.dissect(buffer, index, packet, parent)

  -- Best Offer Price Short: Short
  index, best_offer_price_short = siac_cqs_output_cta_v2_11_b.best_offer_price_short.dissect(buffer, index, packet, parent)

  -- Best Offer Size Short: Short
  index, best_offer_size_short = siac_cqs_output_cta_v2_11_b.best_offer_size_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: National Best Bid And Offer Short Appendage
siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_short_appendage.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.national_best_bid_and_offer_short_appendage, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_short_appendage.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_short_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_short_appendage.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- National Best Offer Short Appendage

siac_cqs_output_cta_v2_11_b.national_best_offer_short_appendage = {}

-- Size: National Best Offer Short Appendage
siac_cqs_output_cta_v2_11_b.national_best_offer_short_appendage.size =
  siac_cqs_output_cta_v2_11_b.best_offer_participant_id.size + 
  siac_cqs_output_cta_v2_11_b.best_offer_price_short.size + 
  siac_cqs_output_cta_v2_11_b.best_offer_size_short.size

-- Display: National Best Offer Short Appendage
siac_cqs_output_cta_v2_11_b.national_best_offer_short_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: National Best Offer Short Appendage
siac_cqs_output_cta_v2_11_b.national_best_offer_short_appendage.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Best Offer Participant Id: Char
  index, best_offer_participant_id = siac_cqs_output_cta_v2_11_b.best_offer_participant_id.dissect(buffer, index, packet, parent)

  -- Best Offer Price Short: Short
  index, best_offer_price_short = siac_cqs_output_cta_v2_11_b.best_offer_price_short.dissect(buffer, index, packet, parent)

  -- Best Offer Size Short: Short
  index, best_offer_size_short = siac_cqs_output_cta_v2_11_b.best_offer_size_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: National Best Offer Short Appendage
siac_cqs_output_cta_v2_11_b.national_best_offer_short_appendage.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.national_best_offer_short_appendage, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.national_best_offer_short_appendage.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.national_best_offer_short_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.national_best_offer_short_appendage.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- National Best Bid Short Appendage

siac_cqs_output_cta_v2_11_b.national_best_bid_short_appendage = {}

-- Size: National Best Bid Short Appendage
siac_cqs_output_cta_v2_11_b.national_best_bid_short_appendage.size =
  siac_cqs_output_cta_v2_11_b.best_bid_participant_id.size + 
  siac_cqs_output_cta_v2_11_b.best_bid_price_short.size + 
  siac_cqs_output_cta_v2_11_b.best_bid_size_short.size

-- Display: National Best Bid Short Appendage
siac_cqs_output_cta_v2_11_b.national_best_bid_short_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: National Best Bid Short Appendage
siac_cqs_output_cta_v2_11_b.national_best_bid_short_appendage.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Best Bid Participant Id: Char
  index, best_bid_participant_id = siac_cqs_output_cta_v2_11_b.best_bid_participant_id.dissect(buffer, index, packet, parent)

  -- Best Bid Price Short: Short
  index, best_bid_price_short = siac_cqs_output_cta_v2_11_b.best_bid_price_short.dissect(buffer, index, packet, parent)

  -- Best Bid Size Short: Short
  index, best_bid_size_short = siac_cqs_output_cta_v2_11_b.best_bid_size_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: National Best Bid Short Appendage
siac_cqs_output_cta_v2_11_b.national_best_bid_short_appendage.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.national_best_bid_short_appendage, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.national_best_bid_short_appendage.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.national_best_bid_short_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.national_best_bid_short_appendage.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- National Best Bid And Offer Long Appendage

siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_long_appendage = {}

-- Size: National Best Bid And Offer Long Appendage
siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_long_appendage.size =
  siac_cqs_output_cta_v2_11_b.best_bid_participant_id.size + 
  siac_cqs_output_cta_v2_11_b.best_bid_quote_condition.size + 
  siac_cqs_output_cta_v2_11_b.best_bid_price_long.size + 
  siac_cqs_output_cta_v2_11_b.best_bid_size_long.size + 
  siac_cqs_output_cta_v2_11_b.finra_best_bid_market_maker_id.size + 
  siac_cqs_output_cta_v2_11_b.best_offer_participant_id.size + 
  siac_cqs_output_cta_v2_11_b.best_offer_quote_condition.size + 
  siac_cqs_output_cta_v2_11_b.best_offer_price_long.size + 
  siac_cqs_output_cta_v2_11_b.best_offer_size_long.size + 
  siac_cqs_output_cta_v2_11_b.finra_best_offer_market_maker_id.size

-- Display: National Best Bid And Offer Long Appendage
siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_long_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: National Best Bid And Offer Long Appendage
siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_long_appendage.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Best Bid Participant Id: Char
  index, best_bid_participant_id = siac_cqs_output_cta_v2_11_b.best_bid_participant_id.dissect(buffer, index, packet, parent)

  -- Best Bid Quote Condition: Char
  index, best_bid_quote_condition = siac_cqs_output_cta_v2_11_b.best_bid_quote_condition.dissect(buffer, index, packet, parent)

  -- Best Bid Price Long: Long
  index, best_bid_price_long = siac_cqs_output_cta_v2_11_b.best_bid_price_long.dissect(buffer, index, packet, parent)

  -- Best Bid Size Long: Integer
  index, best_bid_size_long = siac_cqs_output_cta_v2_11_b.best_bid_size_long.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Market Maker Id: Char[]
  index, finra_best_bid_market_maker_id = siac_cqs_output_cta_v2_11_b.finra_best_bid_market_maker_id.dissect(buffer, index, packet, parent)

  -- Best Offer Participant Id: Char
  index, best_offer_participant_id = siac_cqs_output_cta_v2_11_b.best_offer_participant_id.dissect(buffer, index, packet, parent)

  -- Best Offer Quote Condition: Char
  index, best_offer_quote_condition = siac_cqs_output_cta_v2_11_b.best_offer_quote_condition.dissect(buffer, index, packet, parent)

  -- Best Offer Price Long: Long
  index, best_offer_price_long = siac_cqs_output_cta_v2_11_b.best_offer_price_long.dissect(buffer, index, packet, parent)

  -- Best Offer Size Long: Integer
  index, best_offer_size_long = siac_cqs_output_cta_v2_11_b.best_offer_size_long.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Market Maker Id: Char[]
  index, finra_best_offer_market_maker_id = siac_cqs_output_cta_v2_11_b.finra_best_offer_market_maker_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: National Best Bid And Offer Long Appendage
siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_long_appendage.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.national_best_bid_and_offer_long_appendage, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_long_appendage.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_long_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_long_appendage.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- National Best Offer Long Appendage

siac_cqs_output_cta_v2_11_b.national_best_offer_long_appendage = {}

-- Size: National Best Offer Long Appendage
siac_cqs_output_cta_v2_11_b.national_best_offer_long_appendage.size =
  siac_cqs_output_cta_v2_11_b.best_offer_participant_id.size + 
  siac_cqs_output_cta_v2_11_b.best_offer_quote_condition.size + 
  siac_cqs_output_cta_v2_11_b.best_offer_price_long.size + 
  siac_cqs_output_cta_v2_11_b.best_offer_size_long.size + 
  siac_cqs_output_cta_v2_11_b.finra_best_offer_market_maker_id.size

-- Display: National Best Offer Long Appendage
siac_cqs_output_cta_v2_11_b.national_best_offer_long_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: National Best Offer Long Appendage
siac_cqs_output_cta_v2_11_b.national_best_offer_long_appendage.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Best Offer Participant Id: Char
  index, best_offer_participant_id = siac_cqs_output_cta_v2_11_b.best_offer_participant_id.dissect(buffer, index, packet, parent)

  -- Best Offer Quote Condition: Char
  index, best_offer_quote_condition = siac_cqs_output_cta_v2_11_b.best_offer_quote_condition.dissect(buffer, index, packet, parent)

  -- Best Offer Price Long: Long
  index, best_offer_price_long = siac_cqs_output_cta_v2_11_b.best_offer_price_long.dissect(buffer, index, packet, parent)

  -- Best Offer Size Long: Integer
  index, best_offer_size_long = siac_cqs_output_cta_v2_11_b.best_offer_size_long.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Market Maker Id: Char[]
  index, finra_best_offer_market_maker_id = siac_cqs_output_cta_v2_11_b.finra_best_offer_market_maker_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: National Best Offer Long Appendage
siac_cqs_output_cta_v2_11_b.national_best_offer_long_appendage.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.national_best_offer_long_appendage, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.national_best_offer_long_appendage.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.national_best_offer_long_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.national_best_offer_long_appendage.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- National Best Bid Long Appendage

siac_cqs_output_cta_v2_11_b.national_best_bid_long_appendage = {}

-- Size: National Best Bid Long Appendage
siac_cqs_output_cta_v2_11_b.national_best_bid_long_appendage.size =
  siac_cqs_output_cta_v2_11_b.best_bid_participant_id.size + 
  siac_cqs_output_cta_v2_11_b.best_bid_quote_condition.size + 
  siac_cqs_output_cta_v2_11_b.best_bid_price_long.size + 
  siac_cqs_output_cta_v2_11_b.best_bid_size_long.size + 
  siac_cqs_output_cta_v2_11_b.finra_best_bid_market_maker_id.size

-- Display: National Best Bid Long Appendage
siac_cqs_output_cta_v2_11_b.national_best_bid_long_appendage.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: National Best Bid Long Appendage
siac_cqs_output_cta_v2_11_b.national_best_bid_long_appendage.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Best Bid Participant Id: Char
  index, best_bid_participant_id = siac_cqs_output_cta_v2_11_b.best_bid_participant_id.dissect(buffer, index, packet, parent)

  -- Best Bid Quote Condition: Char
  index, best_bid_quote_condition = siac_cqs_output_cta_v2_11_b.best_bid_quote_condition.dissect(buffer, index, packet, parent)

  -- Best Bid Price Long: Long
  index, best_bid_price_long = siac_cqs_output_cta_v2_11_b.best_bid_price_long.dissect(buffer, index, packet, parent)

  -- Best Bid Size Long: Integer
  index, best_bid_size_long = siac_cqs_output_cta_v2_11_b.best_bid_size_long.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Market Maker Id: Char[]
  index, finra_best_bid_market_maker_id = siac_cqs_output_cta_v2_11_b.finra_best_bid_market_maker_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: National Best Bid Long Appendage
siac_cqs_output_cta_v2_11_b.national_best_bid_long_appendage.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.national_best_bid_long_appendage, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.national_best_bid_long_appendage.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.national_best_bid_long_appendage.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.national_best_bid_long_appendage.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Timestamp 2

siac_cqs_output_cta_v2_11_b.timestamp_2 = {}

-- Size: Timestamp 2
siac_cqs_output_cta_v2_11_b.timestamp_2.size =
  siac_cqs_output_cta_v2_11_b.seconds.size + 
  siac_cqs_output_cta_v2_11_b.nanoseconds.size

-- Display: Timestamp 2
siac_cqs_output_cta_v2_11_b.timestamp_2.display = function(packet, parent, value)
  -- Check null value
  if value == nil or value == UInt64(0) then
    return "Not Applicable"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cqs_output_cta_v2_11_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Timestamp 2
siac_cqs_output_cta_v2_11_b.timestamp_2.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: unsigned integer
  index, seconds = siac_cqs_output_cta_v2_11_b.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: unsigned integer
  index, nanoseconds = siac_cqs_output_cta_v2_11_b.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local timestamp_2 = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, timestamp_2
end

-- Dissect: Timestamp 2
siac_cqs_output_cta_v2_11_b.timestamp_2.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cqs_output_cta_v2_11_b.timestamp_2.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cqs_output_cta_v2_11_b.fields.timestamp_2_utc
    if siac_cqs_output_cta_v2_11_b.timestamp_format == 2 then field = omi_siac_cqs_output_cta_v2_11_b.fields.timestamp_2 end
    if seconds == 0 and nanoseconds == 0 then
      -- Null: keeps the field's type, reads as its name
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(0, 0))
      parent:set_text("Timestamp 2: Not Applicable")
    else
      parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    end
    local index = siac_cqs_output_cta_v2_11_b.timestamp_2.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.timestamp_2.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Round Lot Finra Adf Quote Message: Used only by FINRA to report the FINRA Best Bid and FINRA Best
-- Offer for their Market Makers, inclusive of changes to any existing FINRA BBO; odd lot bids and
-- offers for one or more Participants can be included via the optional odd lot quote appendages

siac_cqs_output_cta_v2_11_b.round_lot_finra_adf_quote_message = {}

-- Calculate size of: Round Lot Finra Adf Quote Message
siac_cqs_output_cta_v2_11_b.round_lot_finra_adf_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_output_cta_v2_11_b.participant_id.size

  index = index + siac_cqs_output_cta_v2_11_b.timestamp_1.size

  index = index + siac_cqs_output_cta_v2_11_b.message_id.size

  index = index + siac_cqs_output_cta_v2_11_b.transaction_id.size

  index = index + siac_cqs_output_cta_v2_11_b.participant_reference_number.size

  index = index + siac_cqs_output_cta_v2_11_b.security_symbol.size

  index = index + siac_cqs_output_cta_v2_11_b.quote_condition.size

  index = index + siac_cqs_output_cta_v2_11_b.round_lot_bid_price_long.size

  index = index + siac_cqs_output_cta_v2_11_b.round_lot_bid_size_long.size

  index = index + siac_cqs_output_cta_v2_11_b.round_lot_offer_price_long.size

  index = index + siac_cqs_output_cta_v2_11_b.round_lot_offer_size_long.size

  index = index + siac_cqs_output_cta_v2_11_b.retail_interest_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.settlement_condition.size

  index = index + siac_cqs_output_cta_v2_11_b.market_condition.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_market_maker_id.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_best_bid_quote_condition.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_best_bid_price.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_best_bid_size.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_best_bid_market_maker_id.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_best_offer_quote_condition.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_best_offer_price.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_best_offer_size.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_best_offer_market_maker_id.size

  index = index + siac_cqs_output_cta_v2_11_b.timestamp_2.size

  index = index + siac_cqs_output_cta_v2_11_b.sip_generated_message_identifier.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_bbo_luld_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.national_bbo_luld_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.national_bbo_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.bolo_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.clear_prior_odd_lot_quotes.size

  index = index + siac_cqs_output_cta_v2_11_b.count_of_odd_lot_bid_appendages.size

  index = index + siac_cqs_output_cta_v2_11_b.count_of_odd_lot_offer_appendages.size

  local national_bbo_indicator = buffer(offset + 110, 1):string()

  if national_bbo_indicator == "Q" or national_bbo_indicator == "S" or national_bbo_indicator == "W" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 110, 1):string()

  if national_bbo_indicator == "D" or national_bbo_indicator == "I" or national_bbo_indicator == "N" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_offer_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 110, 1):string()

  if national_bbo_indicator == "U" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 110, 1):string()

  if national_bbo_indicator == "P" or national_bbo_indicator == "R" or national_bbo_indicator == "V" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_short_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 110, 1):string()

  if national_bbo_indicator == "C" or national_bbo_indicator == "H" or national_bbo_indicator == "M" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_offer_short_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 110, 1):string()

  if national_bbo_indicator == "T" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_short_appendage.size

  end

  -- Calculate field size from count
  local odd_lot_bid_extended_quote_appendage_count = buffer(offset + 113, 1):uint()
  index = index + odd_lot_bid_extended_quote_appendage_count * 14

  -- Calculate field size from count
  local odd_lot_offer_extended_quote_appendage_count = buffer(offset + 114, 1):uint()
  index = index + odd_lot_offer_extended_quote_appendage_count * 14

  local bolo_indicator = buffer(offset + 111, 1):string()

  if bolo_indicator == "M" or bolo_indicator == "N" or bolo_indicator == "O" or bolo_indicator == "P" then
    index = index + siac_cqs_output_cta_v2_11_b.best_odd_lot_bid_appendage.size

  end

  local bolo_indicator = buffer(offset + 111, 1):string()

  if bolo_indicator == "C" or bolo_indicator == "G" or bolo_indicator == "K" or bolo_indicator == "O" then
    index = index + siac_cqs_output_cta_v2_11_b.best_odd_lot_offer_appendage.size

  end

  return index
end

-- Display: Round Lot Finra Adf Quote Message
siac_cqs_output_cta_v2_11_b.round_lot_finra_adf_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Round Lot Finra Adf Quote Message
siac_cqs_output_cta_v2_11_b.round_lot_finra_adf_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Quote Condition: Char
  index, quote_condition = siac_cqs_output_cta_v2_11_b.quote_condition.dissect(buffer, index, packet, parent)

  -- Round Lot Bid Price Long: Long
  index, round_lot_bid_price_long = siac_cqs_output_cta_v2_11_b.round_lot_bid_price_long.dissect(buffer, index, packet, parent)

  -- Round Lot Bid Size Long: Integer
  index, round_lot_bid_size_long = siac_cqs_output_cta_v2_11_b.round_lot_bid_size_long.dissect(buffer, index, packet, parent)

  -- Round Lot Offer Price Long: Long
  index, round_lot_offer_price_long = siac_cqs_output_cta_v2_11_b.round_lot_offer_price_long.dissect(buffer, index, packet, parent)

  -- Round Lot Offer Size Long: Integer
  index, round_lot_offer_size_long = siac_cqs_output_cta_v2_11_b.round_lot_offer_size_long.dissect(buffer, index, packet, parent)

  -- Retail Interest Indicator: Char
  index, retail_interest_indicator = siac_cqs_output_cta_v2_11_b.retail_interest_indicator.dissect(buffer, index, packet, parent)

  -- Settlement Condition: Char
  index, settlement_condition = siac_cqs_output_cta_v2_11_b.settlement_condition.dissect(buffer, index, packet, parent)

  -- Market Condition: Char
  index, market_condition = siac_cqs_output_cta_v2_11_b.market_condition.dissect(buffer, index, packet, parent)

  -- Finra Market Maker Id: Char[]
  index, finra_market_maker_id = siac_cqs_output_cta_v2_11_b.finra_market_maker_id.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Quote Condition: Char
  index, finra_best_bid_quote_condition = siac_cqs_output_cta_v2_11_b.finra_best_bid_quote_condition.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Price: Long
  index, finra_best_bid_price = siac_cqs_output_cta_v2_11_b.finra_best_bid_price.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Size: Integer
  index, finra_best_bid_size = siac_cqs_output_cta_v2_11_b.finra_best_bid_size.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Market Maker Id: Char[]
  index, finra_best_bid_market_maker_id = siac_cqs_output_cta_v2_11_b.finra_best_bid_market_maker_id.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Quote Condition: Char
  index, finra_best_offer_quote_condition = siac_cqs_output_cta_v2_11_b.finra_best_offer_quote_condition.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Price: Long
  index, finra_best_offer_price = siac_cqs_output_cta_v2_11_b.finra_best_offer_price.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Size: Integer
  index, finra_best_offer_size = siac_cqs_output_cta_v2_11_b.finra_best_offer_size.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Market Maker Id: Char[]
  index, finra_best_offer_market_maker_id = siac_cqs_output_cta_v2_11_b.finra_best_offer_market_maker_id.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cqs_output_cta_v2_11_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Sip Generated Message Identifier: Char
  index, sip_generated_message_identifier = siac_cqs_output_cta_v2_11_b.sip_generated_message_identifier.dissect(buffer, index, packet, parent)

  -- Finra Bbo Luld Indicator: Char
  index, finra_bbo_luld_indicator = siac_cqs_output_cta_v2_11_b.finra_bbo_luld_indicator.dissect(buffer, index, packet, parent)

  -- National Bbo Luld Indicator: Char
  index, national_bbo_luld_indicator = siac_cqs_output_cta_v2_11_b.national_bbo_luld_indicator.dissect(buffer, index, packet, parent)

  -- National Bbo Indicator: Char
  index, national_bbo_indicator = siac_cqs_output_cta_v2_11_b.national_bbo_indicator.dissect(buffer, index, packet, parent)

  -- Bolo Indicator: Char
  index, bolo_indicator = siac_cqs_output_cta_v2_11_b.bolo_indicator.dissect(buffer, index, packet, parent)

  -- Clear Prior Odd Lot Quotes: Char
  index, clear_prior_odd_lot_quotes = siac_cqs_output_cta_v2_11_b.clear_prior_odd_lot_quotes.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Bid Appendages: Byte
  index, count_of_odd_lot_bid_appendages = siac_cqs_output_cta_v2_11_b.count_of_odd_lot_bid_appendages.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Offer Appendages: Byte
  index, count_of_odd_lot_offer_appendages = siac_cqs_output_cta_v2_11_b.count_of_odd_lot_offer_appendages.dissect(buffer, index, packet, parent)

  -- Runtime optional field: National Best Bid Long Appendage
  local national_best_bid_long_appendage = nil

  local national_best_bid_long_appendage_exists = national_bbo_indicator == "Q" or national_bbo_indicator == "S" or national_bbo_indicator == "W"

  if national_best_bid_long_appendage_exists then
    index, national_best_bid_long_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Offer Long Appendage
  local national_best_offer_long_appendage = nil

  local national_best_offer_long_appendage_exists = national_bbo_indicator == "D" or national_bbo_indicator == "I" or national_bbo_indicator == "N"

  if national_best_offer_long_appendage_exists then
    index, national_best_offer_long_appendage = siac_cqs_output_cta_v2_11_b.national_best_offer_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid And Offer Long Appendage
  local national_best_bid_and_offer_long_appendage = nil

  local national_best_bid_and_offer_long_appendage_exists = national_bbo_indicator == "U"

  if national_best_bid_and_offer_long_appendage_exists then
    index, national_best_bid_and_offer_long_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid Short Appendage
  local national_best_bid_short_appendage = nil

  local national_best_bid_short_appendage_exists = national_bbo_indicator == "P" or national_bbo_indicator == "R" or national_bbo_indicator == "V"

  if national_best_bid_short_appendage_exists then
    index, national_best_bid_short_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_short_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Offer Short Appendage
  local national_best_offer_short_appendage = nil

  local national_best_offer_short_appendage_exists = national_bbo_indicator == "C" or national_bbo_indicator == "H" or national_bbo_indicator == "M"

  if national_best_offer_short_appendage_exists then
    index, national_best_offer_short_appendage = siac_cqs_output_cta_v2_11_b.national_best_offer_short_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid And Offer Short Appendage
  local national_best_bid_and_offer_short_appendage = nil

  local national_best_bid_and_offer_short_appendage_exists = national_bbo_indicator == "T"

  if national_best_bid_and_offer_short_appendage_exists then
    index, national_best_bid_and_offer_short_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_short_appendage.dissect(buffer, index, packet, parent)
  end

  -- Repeating: Odd Lot Bid Extended Quote Appendage
  for odd_lot_bid_extended_quote_appendage_index = 1, count_of_odd_lot_bid_appendages do
    index, odd_lot_bid_extended_quote_appendage = siac_cqs_output_cta_v2_11_b.odd_lot_bid_extended_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_bid_extended_quote_appendage_index)
  end

  -- Repeating: Odd Lot Offer Extended Quote Appendage
  for odd_lot_offer_extended_quote_appendage_index = 1, count_of_odd_lot_offer_appendages do
    index, odd_lot_offer_extended_quote_appendage = siac_cqs_output_cta_v2_11_b.odd_lot_offer_extended_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_offer_extended_quote_appendage_index)
  end

  -- Runtime optional field: Best Odd Lot Bid Appendage
  local best_odd_lot_bid_appendage = nil

  local best_odd_lot_bid_appendage_exists = bolo_indicator == "M" or bolo_indicator == "N" or bolo_indicator == "O" or bolo_indicator == "P"

  if best_odd_lot_bid_appendage_exists then
    index, best_odd_lot_bid_appendage = siac_cqs_output_cta_v2_11_b.best_odd_lot_bid_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Best Odd Lot Offer Appendage
  local best_odd_lot_offer_appendage = nil

  local best_odd_lot_offer_appendage_exists = bolo_indicator == "C" or bolo_indicator == "G" or bolo_indicator == "K" or bolo_indicator == "O"

  if best_odd_lot_offer_appendage_exists then
    index, best_odd_lot_offer_appendage = siac_cqs_output_cta_v2_11_b.best_odd_lot_offer_appendage.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Round Lot Finra Adf Quote Message
siac_cqs_output_cta_v2_11_b.round_lot_finra_adf_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_finra_adf_quote_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.round_lot_finra_adf_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.round_lot_finra_adf_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.round_lot_finra_adf_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Round Lot Long Quote Message: Reports round lot quotes for a symbol, and security status updates
-- for halts, LULD Price Bands, price indications and trading range indications; odd lot bids and
-- offers for one or more Participants can be included via the optional odd lot quote appendages

siac_cqs_output_cta_v2_11_b.round_lot_long_quote_message = {}

-- Calculate size of: Round Lot Long Quote Message
siac_cqs_output_cta_v2_11_b.round_lot_long_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_output_cta_v2_11_b.participant_id.size

  index = index + siac_cqs_output_cta_v2_11_b.timestamp_1.size

  index = index + siac_cqs_output_cta_v2_11_b.message_id.size

  index = index + siac_cqs_output_cta_v2_11_b.transaction_id.size

  index = index + siac_cqs_output_cta_v2_11_b.participant_reference_number.size

  index = index + siac_cqs_output_cta_v2_11_b.security_symbol.size

  index = index + siac_cqs_output_cta_v2_11_b.quote_condition.size

  index = index + siac_cqs_output_cta_v2_11_b.security_status_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.round_lot_bid_price_lower_limit_price_band.size

  index = index + siac_cqs_output_cta_v2_11_b.round_lot_bid_size_long.size

  index = index + siac_cqs_output_cta_v2_11_b.round_lot_offer_price_upper_limit_price_band.size

  index = index + siac_cqs_output_cta_v2_11_b.round_lot_offer_size_long.size

  index = index + siac_cqs_output_cta_v2_11_b.retail_interest_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.settlement_condition.size

  index = index + siac_cqs_output_cta_v2_11_b.market_condition.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_market_maker_id.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_bbo_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.timestamp_2.size

  index = index + siac_cqs_output_cta_v2_11_b.short_sale_restriction_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.size

  index = index + siac_cqs_output_cta_v2_11_b.sip_generated_message_identifier.size

  index = index + siac_cqs_output_cta_v2_11_b.limit_up_limit_down_luld_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.national_bbo_luld_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.national_bbo_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.bolo_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.clear_prior_odd_lot_quotes.size

  index = index + siac_cqs_output_cta_v2_11_b.count_of_odd_lot_bid_appendages.size

  index = index + siac_cqs_output_cta_v2_11_b.count_of_odd_lot_offer_appendages.size

  local national_bbo_indicator = buffer(offset + 80, 1):string()

  if national_bbo_indicator == "Q" or national_bbo_indicator == "S" or national_bbo_indicator == "W" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 80, 1):string()

  if national_bbo_indicator == "D" or national_bbo_indicator == "I" or national_bbo_indicator == "N" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_offer_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 80, 1):string()

  if national_bbo_indicator == "U" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 80, 1):string()

  if national_bbo_indicator == "P" or national_bbo_indicator == "R" or national_bbo_indicator == "V" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_short_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 80, 1):string()

  if national_bbo_indicator == "C" or national_bbo_indicator == "H" or national_bbo_indicator == "M" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_offer_short_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 80, 1):string()

  if national_bbo_indicator == "T" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_short_appendage.size

  end

  -- Calculate field size from count
  local odd_lot_bid_extended_quote_appendage_count = buffer(offset + 83, 1):uint()
  index = index + odd_lot_bid_extended_quote_appendage_count * 14

  -- Calculate field size from count
  local odd_lot_offer_extended_quote_appendage_count = buffer(offset + 84, 1):uint()
  index = index + odd_lot_offer_extended_quote_appendage_count * 14

  local bolo_indicator = buffer(offset + 81, 1):string()

  if bolo_indicator == "M" or bolo_indicator == "N" or bolo_indicator == "O" or bolo_indicator == "P" then
    index = index + siac_cqs_output_cta_v2_11_b.best_odd_lot_bid_appendage.size

  end

  local bolo_indicator = buffer(offset + 81, 1):string()

  if bolo_indicator == "C" or bolo_indicator == "G" or bolo_indicator == "K" or bolo_indicator == "O" then
    index = index + siac_cqs_output_cta_v2_11_b.best_odd_lot_offer_appendage.size

  end

  return index
end

-- Display: Round Lot Long Quote Message
siac_cqs_output_cta_v2_11_b.round_lot_long_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Round Lot Long Quote Message
siac_cqs_output_cta_v2_11_b.round_lot_long_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Quote Condition: Char
  index, quote_condition = siac_cqs_output_cta_v2_11_b.quote_condition.dissect(buffer, index, packet, parent)

  -- Security Status Indicator: Char
  index, security_status_indicator = siac_cqs_output_cta_v2_11_b.security_status_indicator.dissect(buffer, index, packet, parent)

  -- Round Lot Bid Price Lower Limit Price Band: Long
  index, round_lot_bid_price_lower_limit_price_band = siac_cqs_output_cta_v2_11_b.round_lot_bid_price_lower_limit_price_band.dissect(buffer, index, packet, parent)

  -- Round Lot Bid Size Long: Integer
  index, round_lot_bid_size_long = siac_cqs_output_cta_v2_11_b.round_lot_bid_size_long.dissect(buffer, index, packet, parent)

  -- Round Lot Offer Price Upper Limit Price Band: Long
  index, round_lot_offer_price_upper_limit_price_band = siac_cqs_output_cta_v2_11_b.round_lot_offer_price_upper_limit_price_band.dissect(buffer, index, packet, parent)

  -- Round Lot Offer Size Long: Integer
  index, round_lot_offer_size_long = siac_cqs_output_cta_v2_11_b.round_lot_offer_size_long.dissect(buffer, index, packet, parent)

  -- Retail Interest Indicator: Char
  index, retail_interest_indicator = siac_cqs_output_cta_v2_11_b.retail_interest_indicator.dissect(buffer, index, packet, parent)

  -- Settlement Condition: Char
  index, settlement_condition = siac_cqs_output_cta_v2_11_b.settlement_condition.dissect(buffer, index, packet, parent)

  -- Market Condition: Char
  index, market_condition = siac_cqs_output_cta_v2_11_b.market_condition.dissect(buffer, index, packet, parent)

  -- Finra Market Maker Id: Char[]
  index, finra_market_maker_id = siac_cqs_output_cta_v2_11_b.finra_market_maker_id.dissect(buffer, index, packet, parent)

  -- Finra Bbo Indicator: Char
  index, finra_bbo_indicator = siac_cqs_output_cta_v2_11_b.finra_bbo_indicator.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cqs_output_cta_v2_11_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cqs_output_cta_v2_11_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Sip Generated Message Identifier: Char
  index, sip_generated_message_identifier = siac_cqs_output_cta_v2_11_b.sip_generated_message_identifier.dissect(buffer, index, packet, parent)

  -- Limit Up Limit Down Luld Indicator: Char
  index, limit_up_limit_down_luld_indicator = siac_cqs_output_cta_v2_11_b.limit_up_limit_down_luld_indicator.dissect(buffer, index, packet, parent)

  -- National Bbo Luld Indicator: Char
  index, national_bbo_luld_indicator = siac_cqs_output_cta_v2_11_b.national_bbo_luld_indicator.dissect(buffer, index, packet, parent)

  -- National Bbo Indicator: Char
  index, national_bbo_indicator = siac_cqs_output_cta_v2_11_b.national_bbo_indicator.dissect(buffer, index, packet, parent)

  -- Bolo Indicator: Char
  index, bolo_indicator = siac_cqs_output_cta_v2_11_b.bolo_indicator.dissect(buffer, index, packet, parent)

  -- Clear Prior Odd Lot Quotes: Char
  index, clear_prior_odd_lot_quotes = siac_cqs_output_cta_v2_11_b.clear_prior_odd_lot_quotes.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Bid Appendages: Byte
  index, count_of_odd_lot_bid_appendages = siac_cqs_output_cta_v2_11_b.count_of_odd_lot_bid_appendages.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Offer Appendages: Byte
  index, count_of_odd_lot_offer_appendages = siac_cqs_output_cta_v2_11_b.count_of_odd_lot_offer_appendages.dissect(buffer, index, packet, parent)

  -- Runtime optional field: National Best Bid Long Appendage
  local national_best_bid_long_appendage = nil

  local national_best_bid_long_appendage_exists = national_bbo_indicator == "Q" or national_bbo_indicator == "S" or national_bbo_indicator == "W"

  if national_best_bid_long_appendage_exists then
    index, national_best_bid_long_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Offer Long Appendage
  local national_best_offer_long_appendage = nil

  local national_best_offer_long_appendage_exists = national_bbo_indicator == "D" or national_bbo_indicator == "I" or national_bbo_indicator == "N"

  if national_best_offer_long_appendage_exists then
    index, national_best_offer_long_appendage = siac_cqs_output_cta_v2_11_b.national_best_offer_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid And Offer Long Appendage
  local national_best_bid_and_offer_long_appendage = nil

  local national_best_bid_and_offer_long_appendage_exists = national_bbo_indicator == "U"

  if national_best_bid_and_offer_long_appendage_exists then
    index, national_best_bid_and_offer_long_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid Short Appendage
  local national_best_bid_short_appendage = nil

  local national_best_bid_short_appendage_exists = national_bbo_indicator == "P" or national_bbo_indicator == "R" or national_bbo_indicator == "V"

  if national_best_bid_short_appendage_exists then
    index, national_best_bid_short_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_short_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Offer Short Appendage
  local national_best_offer_short_appendage = nil

  local national_best_offer_short_appendage_exists = national_bbo_indicator == "C" or national_bbo_indicator == "H" or national_bbo_indicator == "M"

  if national_best_offer_short_appendage_exists then
    index, national_best_offer_short_appendage = siac_cqs_output_cta_v2_11_b.national_best_offer_short_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid And Offer Short Appendage
  local national_best_bid_and_offer_short_appendage = nil

  local national_best_bid_and_offer_short_appendage_exists = national_bbo_indicator == "T"

  if national_best_bid_and_offer_short_appendage_exists then
    index, national_best_bid_and_offer_short_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_short_appendage.dissect(buffer, index, packet, parent)
  end

  -- Repeating: Odd Lot Bid Extended Quote Appendage
  for odd_lot_bid_extended_quote_appendage_index = 1, count_of_odd_lot_bid_appendages do
    index, odd_lot_bid_extended_quote_appendage = siac_cqs_output_cta_v2_11_b.odd_lot_bid_extended_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_bid_extended_quote_appendage_index)
  end

  -- Repeating: Odd Lot Offer Extended Quote Appendage
  for odd_lot_offer_extended_quote_appendage_index = 1, count_of_odd_lot_offer_appendages do
    index, odd_lot_offer_extended_quote_appendage = siac_cqs_output_cta_v2_11_b.odd_lot_offer_extended_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_offer_extended_quote_appendage_index)
  end

  -- Runtime optional field: Best Odd Lot Bid Appendage
  local best_odd_lot_bid_appendage = nil

  local best_odd_lot_bid_appendage_exists = bolo_indicator == "M" or bolo_indicator == "N" or bolo_indicator == "O" or bolo_indicator == "P"

  if best_odd_lot_bid_appendage_exists then
    index, best_odd_lot_bid_appendage = siac_cqs_output_cta_v2_11_b.best_odd_lot_bid_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Best Odd Lot Offer Appendage
  local best_odd_lot_offer_appendage = nil

  local best_odd_lot_offer_appendage_exists = bolo_indicator == "C" or bolo_indicator == "G" or bolo_indicator == "K" or bolo_indicator == "O"

  if best_odd_lot_offer_appendage_exists then
    index, best_odd_lot_offer_appendage = siac_cqs_output_cta_v2_11_b.best_odd_lot_offer_appendage.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Round Lot Long Quote Message
siac_cqs_output_cta_v2_11_b.round_lot_long_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_long_quote_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.round_lot_long_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.round_lot_long_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.round_lot_long_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Round Lot Short Quote Message: Reports round lot quotes for a symbol if the quote meets all the
-- criteria and message format requirements, otherwise Round Lot Long Quote message is used; odd lot
-- bids and offers for one or more Participants can be included via the optional odd lot quote
-- appendages

siac_cqs_output_cta_v2_11_b.round_lot_short_quote_message = {}

-- Calculate size of: Round Lot Short Quote Message
siac_cqs_output_cta_v2_11_b.round_lot_short_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_output_cta_v2_11_b.participant_id.size

  index = index + siac_cqs_output_cta_v2_11_b.timestamp_1.size

  index = index + siac_cqs_output_cta_v2_11_b.message_id.size

  index = index + siac_cqs_output_cta_v2_11_b.transaction_id.size

  index = index + siac_cqs_output_cta_v2_11_b.participant_reference_number.size

  index = index + siac_cqs_output_cta_v2_11_b.security_symbol_5.size

  index = index + siac_cqs_output_cta_v2_11_b.round_lot_bid_price_short.size

  index = index + siac_cqs_output_cta_v2_11_b.round_lot_bid_size_short.size

  index = index + siac_cqs_output_cta_v2_11_b.round_lot_offer_price_short.size

  index = index + siac_cqs_output_cta_v2_11_b.round_lot_offer_size_short.size

  index = index + siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.size

  index = index + siac_cqs_output_cta_v2_11_b.national_bbo_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.bolo_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.clear_prior_odd_lot_quotes.size

  index = index + siac_cqs_output_cta_v2_11_b.count_of_odd_lot_bid_appendages.size

  index = index + siac_cqs_output_cta_v2_11_b.count_of_odd_lot_offer_appendages.size

  local national_bbo_indicator = buffer(offset + 36, 1):string()

  if national_bbo_indicator == "Q" or national_bbo_indicator == "S" or national_bbo_indicator == "W" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 36, 1):string()

  if national_bbo_indicator == "D" or national_bbo_indicator == "I" or national_bbo_indicator == "N" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_offer_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 36, 1):string()

  if national_bbo_indicator == "U" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 36, 1):string()

  if national_bbo_indicator == "P" or national_bbo_indicator == "R" or national_bbo_indicator == "V" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_short_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 36, 1):string()

  if national_bbo_indicator == "C" or national_bbo_indicator == "H" or national_bbo_indicator == "M" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_offer_short_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 36, 1):string()

  if national_bbo_indicator == "T" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_short_appendage.size

  end

  -- Calculate field size from count
  local odd_lot_bid_extended_quote_appendage_count = buffer(offset + 39, 1):uint()
  index = index + odd_lot_bid_extended_quote_appendage_count * 14

  -- Calculate field size from count
  local odd_lot_offer_extended_quote_appendage_count = buffer(offset + 40, 1):uint()
  index = index + odd_lot_offer_extended_quote_appendage_count * 14

  local bolo_indicator = buffer(offset + 37, 1):string()

  if bolo_indicator == "M" or bolo_indicator == "N" or bolo_indicator == "O" or bolo_indicator == "P" then
    index = index + siac_cqs_output_cta_v2_11_b.best_odd_lot_bid_appendage.size

  end

  local bolo_indicator = buffer(offset + 37, 1):string()

  if bolo_indicator == "C" or bolo_indicator == "G" or bolo_indicator == "K" or bolo_indicator == "O" then
    index = index + siac_cqs_output_cta_v2_11_b.best_odd_lot_offer_appendage.size

  end

  return index
end

-- Display: Round Lot Short Quote Message
siac_cqs_output_cta_v2_11_b.round_lot_short_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Round Lot Short Quote Message
siac_cqs_output_cta_v2_11_b.round_lot_short_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol 5: Char[]
  index, security_symbol_5 = siac_cqs_output_cta_v2_11_b.security_symbol_5.dissect(buffer, index, packet, parent)

  -- Round Lot Bid Price Short: Short
  index, round_lot_bid_price_short = siac_cqs_output_cta_v2_11_b.round_lot_bid_price_short.dissect(buffer, index, packet, parent)

  -- Round Lot Bid Size Short: Short
  index, round_lot_bid_size_short = siac_cqs_output_cta_v2_11_b.round_lot_bid_size_short.dissect(buffer, index, packet, parent)

  -- Round Lot Offer Price Short: Short
  index, round_lot_offer_price_short = siac_cqs_output_cta_v2_11_b.round_lot_offer_price_short.dissect(buffer, index, packet, parent)

  -- Round Lot Offer Size Short: Short
  index, round_lot_offer_size_short = siac_cqs_output_cta_v2_11_b.round_lot_offer_size_short.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- National Bbo Indicator: Char
  index, national_bbo_indicator = siac_cqs_output_cta_v2_11_b.national_bbo_indicator.dissect(buffer, index, packet, parent)

  -- Bolo Indicator: Char
  index, bolo_indicator = siac_cqs_output_cta_v2_11_b.bolo_indicator.dissect(buffer, index, packet, parent)

  -- Clear Prior Odd Lot Quotes: Char
  index, clear_prior_odd_lot_quotes = siac_cqs_output_cta_v2_11_b.clear_prior_odd_lot_quotes.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Bid Appendages: Byte
  index, count_of_odd_lot_bid_appendages = siac_cqs_output_cta_v2_11_b.count_of_odd_lot_bid_appendages.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Offer Appendages: Byte
  index, count_of_odd_lot_offer_appendages = siac_cqs_output_cta_v2_11_b.count_of_odd_lot_offer_appendages.dissect(buffer, index, packet, parent)

  -- Runtime optional field: National Best Bid Long Appendage
  local national_best_bid_long_appendage = nil

  local national_best_bid_long_appendage_exists = national_bbo_indicator == "Q" or national_bbo_indicator == "S" or national_bbo_indicator == "W"

  if national_best_bid_long_appendage_exists then
    index, national_best_bid_long_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Offer Long Appendage
  local national_best_offer_long_appendage = nil

  local national_best_offer_long_appendage_exists = national_bbo_indicator == "D" or national_bbo_indicator == "I" or national_bbo_indicator == "N"

  if national_best_offer_long_appendage_exists then
    index, national_best_offer_long_appendage = siac_cqs_output_cta_v2_11_b.national_best_offer_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid And Offer Long Appendage
  local national_best_bid_and_offer_long_appendage = nil

  local national_best_bid_and_offer_long_appendage_exists = national_bbo_indicator == "U"

  if national_best_bid_and_offer_long_appendage_exists then
    index, national_best_bid_and_offer_long_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid Short Appendage
  local national_best_bid_short_appendage = nil

  local national_best_bid_short_appendage_exists = national_bbo_indicator == "P" or national_bbo_indicator == "R" or national_bbo_indicator == "V"

  if national_best_bid_short_appendage_exists then
    index, national_best_bid_short_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_short_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Offer Short Appendage
  local national_best_offer_short_appendage = nil

  local national_best_offer_short_appendage_exists = national_bbo_indicator == "C" or national_bbo_indicator == "H" or national_bbo_indicator == "M"

  if national_best_offer_short_appendage_exists then
    index, national_best_offer_short_appendage = siac_cqs_output_cta_v2_11_b.national_best_offer_short_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid And Offer Short Appendage
  local national_best_bid_and_offer_short_appendage = nil

  local national_best_bid_and_offer_short_appendage_exists = national_bbo_indicator == "T"

  if national_best_bid_and_offer_short_appendage_exists then
    index, national_best_bid_and_offer_short_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_short_appendage.dissect(buffer, index, packet, parent)
  end

  -- Repeating: Odd Lot Bid Extended Quote Appendage
  for odd_lot_bid_extended_quote_appendage_index = 1, count_of_odd_lot_bid_appendages do
    index, odd_lot_bid_extended_quote_appendage = siac_cqs_output_cta_v2_11_b.odd_lot_bid_extended_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_bid_extended_quote_appendage_index)
  end

  -- Repeating: Odd Lot Offer Extended Quote Appendage
  for odd_lot_offer_extended_quote_appendage_index = 1, count_of_odd_lot_offer_appendages do
    index, odd_lot_offer_extended_quote_appendage = siac_cqs_output_cta_v2_11_b.odd_lot_offer_extended_quote_appendage.dissect(buffer, index, packet, parent, odd_lot_offer_extended_quote_appendage_index)
  end

  -- Runtime optional field: Best Odd Lot Bid Appendage
  local best_odd_lot_bid_appendage = nil

  local best_odd_lot_bid_appendage_exists = bolo_indicator == "M" or bolo_indicator == "N" or bolo_indicator == "O" or bolo_indicator == "P"

  if best_odd_lot_bid_appendage_exists then
    index, best_odd_lot_bid_appendage = siac_cqs_output_cta_v2_11_b.best_odd_lot_bid_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Best Odd Lot Offer Appendage
  local best_odd_lot_offer_appendage = nil

  local best_odd_lot_offer_appendage_exists = bolo_indicator == "C" or bolo_indicator == "G" or bolo_indicator == "K" or bolo_indicator == "O"

  if best_odd_lot_offer_appendage_exists then
    index, best_odd_lot_offer_appendage = siac_cqs_output_cta_v2_11_b.best_odd_lot_offer_appendage.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Round Lot Short Quote Message
siac_cqs_output_cta_v2_11_b.round_lot_short_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.round_lot_short_quote_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.round_lot_short_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.round_lot_short_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.round_lot_short_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Special Long Quote Message: Used only by FINRA to report the FINRA Best Bid and FINRA Best Offer
-- for their Market Makers for CTA eligible Equity, Local Issue or Bond information inclusive of
-- changes to any existing FINRA BBO

siac_cqs_output_cta_v2_11_b.special_long_quote_message = {}

-- Calculate size of: Special Long Quote Message
siac_cqs_output_cta_v2_11_b.special_long_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_output_cta_v2_11_b.participant_id.size

  index = index + siac_cqs_output_cta_v2_11_b.timestamp_1.size

  index = index + siac_cqs_output_cta_v2_11_b.message_id.size

  index = index + siac_cqs_output_cta_v2_11_b.transaction_id.size

  index = index + siac_cqs_output_cta_v2_11_b.participant_reference_number.size

  index = index + siac_cqs_output_cta_v2_11_b.security_symbol.size

  index = index + siac_cqs_output_cta_v2_11_b.instrument_type.size

  index = index + siac_cqs_output_cta_v2_11_b.quote_condition.size

  index = index + siac_cqs_output_cta_v2_11_b.security_status_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.bid_price_long.size

  index = index + siac_cqs_output_cta_v2_11_b.bid_size_long.size

  index = index + siac_cqs_output_cta_v2_11_b.offer_price_long.size

  index = index + siac_cqs_output_cta_v2_11_b.offer_size_long.size

  index = index + siac_cqs_output_cta_v2_11_b.retail_interest_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.settlement_condition.size

  index = index + siac_cqs_output_cta_v2_11_b.market_condition.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_market_maker_id.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_best_bid_quote_condition.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_best_bid_price.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_best_bid_size.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_best_bid_market_maker_id.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_best_offer_quote_condition.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_best_offer_price.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_best_offer_size.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_best_offer_market_maker_id.size

  index = index + siac_cqs_output_cta_v2_11_b.timestamp_2.size

  index = index + siac_cqs_output_cta_v2_11_b.short_sale_restriction_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.size

  index = index + siac_cqs_output_cta_v2_11_b.financial_status_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.sip_generated_message_identifier.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_bbo_luld_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.national_bbo_luld_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.national_bbo_indicator.size

  local national_bbo_indicator = buffer(offset + 115, 1):string()

  if national_bbo_indicator == "Q" or national_bbo_indicator == "S" or national_bbo_indicator == "W" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 115, 1):string()

  if national_bbo_indicator == "D" or national_bbo_indicator == "I" or national_bbo_indicator == "N" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_offer_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 115, 1):string()

  if national_bbo_indicator == "U" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 115, 1):string()

  if national_bbo_indicator == "P" or national_bbo_indicator == "R" or national_bbo_indicator == "V" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_short_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 115, 1):string()

  if national_bbo_indicator == "C" or national_bbo_indicator == "H" or national_bbo_indicator == "M" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_offer_short_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 115, 1):string()

  if national_bbo_indicator == "T" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_short_appendage.size

  end

  return index
end

-- Display: Special Long Quote Message
siac_cqs_output_cta_v2_11_b.special_long_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Special Long Quote Message
siac_cqs_output_cta_v2_11_b.special_long_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cqs_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Quote Condition: Char
  index, quote_condition = siac_cqs_output_cta_v2_11_b.quote_condition.dissect(buffer, index, packet, parent)

  -- Security Status Indicator: Char
  index, security_status_indicator = siac_cqs_output_cta_v2_11_b.security_status_indicator.dissect(buffer, index, packet, parent)

  -- Bid Price Long: Long
  index, bid_price_long = siac_cqs_output_cta_v2_11_b.bid_price_long.dissect(buffer, index, packet, parent)

  -- Bid Size Long: Integer
  index, bid_size_long = siac_cqs_output_cta_v2_11_b.bid_size_long.dissect(buffer, index, packet, parent)

  -- Offer Price Long: Long
  index, offer_price_long = siac_cqs_output_cta_v2_11_b.offer_price_long.dissect(buffer, index, packet, parent)

  -- Offer Size Long: Integer
  index, offer_size_long = siac_cqs_output_cta_v2_11_b.offer_size_long.dissect(buffer, index, packet, parent)

  -- Retail Interest Indicator: Char
  index, retail_interest_indicator = siac_cqs_output_cta_v2_11_b.retail_interest_indicator.dissect(buffer, index, packet, parent)

  -- Settlement Condition: Char
  index, settlement_condition = siac_cqs_output_cta_v2_11_b.settlement_condition.dissect(buffer, index, packet, parent)

  -- Market Condition: Char
  index, market_condition = siac_cqs_output_cta_v2_11_b.market_condition.dissect(buffer, index, packet, parent)

  -- Finra Market Maker Id: Char[]
  index, finra_market_maker_id = siac_cqs_output_cta_v2_11_b.finra_market_maker_id.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Quote Condition: Char
  index, finra_best_bid_quote_condition = siac_cqs_output_cta_v2_11_b.finra_best_bid_quote_condition.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Price: Long
  index, finra_best_bid_price = siac_cqs_output_cta_v2_11_b.finra_best_bid_price.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Size: Integer
  index, finra_best_bid_size = siac_cqs_output_cta_v2_11_b.finra_best_bid_size.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Market Maker Id: Char[]
  index, finra_best_bid_market_maker_id = siac_cqs_output_cta_v2_11_b.finra_best_bid_market_maker_id.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Quote Condition: Char
  index, finra_best_offer_quote_condition = siac_cqs_output_cta_v2_11_b.finra_best_offer_quote_condition.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Price: Long
  index, finra_best_offer_price = siac_cqs_output_cta_v2_11_b.finra_best_offer_price.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Size: Integer
  index, finra_best_offer_size = siac_cqs_output_cta_v2_11_b.finra_best_offer_size.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Market Maker Id: Char[]
  index, finra_best_offer_market_maker_id = siac_cqs_output_cta_v2_11_b.finra_best_offer_market_maker_id.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cqs_output_cta_v2_11_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cqs_output_cta_v2_11_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cqs_output_cta_v2_11_b.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Sip Generated Message Identifier: Char
  index, sip_generated_message_identifier = siac_cqs_output_cta_v2_11_b.sip_generated_message_identifier.dissect(buffer, index, packet, parent)

  -- Finra Bbo Luld Indicator: Char
  index, finra_bbo_luld_indicator = siac_cqs_output_cta_v2_11_b.finra_bbo_luld_indicator.dissect(buffer, index, packet, parent)

  -- National Bbo Luld Indicator: Char
  index, national_bbo_luld_indicator = siac_cqs_output_cta_v2_11_b.national_bbo_luld_indicator.dissect(buffer, index, packet, parent)

  -- National Bbo Indicator: Char
  index, national_bbo_indicator = siac_cqs_output_cta_v2_11_b.national_bbo_indicator.dissect(buffer, index, packet, parent)

  -- Runtime optional field: National Best Bid Long Appendage
  local national_best_bid_long_appendage = nil

  local national_best_bid_long_appendage_exists = national_bbo_indicator == "Q" or national_bbo_indicator == "S" or national_bbo_indicator == "W"

  if national_best_bid_long_appendage_exists then
    index, national_best_bid_long_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Offer Long Appendage
  local national_best_offer_long_appendage = nil

  local national_best_offer_long_appendage_exists = national_bbo_indicator == "D" or national_bbo_indicator == "I" or national_bbo_indicator == "N"

  if national_best_offer_long_appendage_exists then
    index, national_best_offer_long_appendage = siac_cqs_output_cta_v2_11_b.national_best_offer_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid And Offer Long Appendage
  local national_best_bid_and_offer_long_appendage = nil

  local national_best_bid_and_offer_long_appendage_exists = national_bbo_indicator == "U"

  if national_best_bid_and_offer_long_appendage_exists then
    index, national_best_bid_and_offer_long_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid Short Appendage
  local national_best_bid_short_appendage = nil

  local national_best_bid_short_appendage_exists = national_bbo_indicator == "P" or national_bbo_indicator == "R" or national_bbo_indicator == "V"

  if national_best_bid_short_appendage_exists then
    index, national_best_bid_short_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_short_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Offer Short Appendage
  local national_best_offer_short_appendage = nil

  local national_best_offer_short_appendage_exists = national_bbo_indicator == "C" or national_bbo_indicator == "H" or national_bbo_indicator == "M"

  if national_best_offer_short_appendage_exists then
    index, national_best_offer_short_appendage = siac_cqs_output_cta_v2_11_b.national_best_offer_short_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid And Offer Short Appendage
  local national_best_bid_and_offer_short_appendage = nil

  local national_best_bid_and_offer_short_appendage_exists = national_bbo_indicator == "T"

  if national_best_bid_and_offer_short_appendage_exists then
    index, national_best_bid_and_offer_short_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_short_appendage.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Special Long Quote Message
siac_cqs_output_cta_v2_11_b.special_long_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.special_long_quote_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.special_long_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.special_long_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.special_long_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Long Quote Message: Reports quote data for a CTA eligible Equity, Local Issue or Bonds, including
-- trading suspensions, price indications and trading range indications

siac_cqs_output_cta_v2_11_b.long_quote_message = {}

-- Calculate size of: Long Quote Message
siac_cqs_output_cta_v2_11_b.long_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_output_cta_v2_11_b.participant_id.size

  index = index + siac_cqs_output_cta_v2_11_b.timestamp_1.size

  index = index + siac_cqs_output_cta_v2_11_b.message_id.size

  index = index + siac_cqs_output_cta_v2_11_b.transaction_id.size

  index = index + siac_cqs_output_cta_v2_11_b.participant_reference_number.size

  index = index + siac_cqs_output_cta_v2_11_b.security_symbol.size

  index = index + siac_cqs_output_cta_v2_11_b.instrument_type.size

  index = index + siac_cqs_output_cta_v2_11_b.quote_condition.size

  index = index + siac_cqs_output_cta_v2_11_b.security_status_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.bid_price_lower_limit_price_band.size

  index = index + siac_cqs_output_cta_v2_11_b.bid_size_long.size

  index = index + siac_cqs_output_cta_v2_11_b.offer_price_upper_limit_price_band.size

  index = index + siac_cqs_output_cta_v2_11_b.offer_size_long.size

  index = index + siac_cqs_output_cta_v2_11_b.retail_interest_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.settlement_condition.size

  index = index + siac_cqs_output_cta_v2_11_b.market_condition.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_market_maker_id.size

  index = index + siac_cqs_output_cta_v2_11_b.finra_bbo_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.timestamp_2.size

  index = index + siac_cqs_output_cta_v2_11_b.short_sale_restriction_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.size

  index = index + siac_cqs_output_cta_v2_11_b.financial_status_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.sip_generated_message_identifier.size

  index = index + siac_cqs_output_cta_v2_11_b.limit_up_limit_down_luld_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.national_bbo_luld_indicator.size

  index = index + siac_cqs_output_cta_v2_11_b.national_bbo_indicator.size

  local national_bbo_indicator = buffer(offset + 82, 1):string()

  if national_bbo_indicator == "Q" or national_bbo_indicator == "S" or national_bbo_indicator == "W" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 82, 1):string()

  if national_bbo_indicator == "D" or national_bbo_indicator == "I" or national_bbo_indicator == "N" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_offer_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 82, 1):string()

  if national_bbo_indicator == "U" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 82, 1):string()

  if national_bbo_indicator == "P" or national_bbo_indicator == "R" or national_bbo_indicator == "V" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_short_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 82, 1):string()

  if national_bbo_indicator == "C" or national_bbo_indicator == "H" or national_bbo_indicator == "M" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_offer_short_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 82, 1):string()

  if national_bbo_indicator == "T" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_short_appendage.size

  end

  return index
end

-- Display: Long Quote Message
siac_cqs_output_cta_v2_11_b.long_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Quote Message
siac_cqs_output_cta_v2_11_b.long_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cqs_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Quote Condition: Char
  index, quote_condition = siac_cqs_output_cta_v2_11_b.quote_condition.dissect(buffer, index, packet, parent)

  -- Security Status Indicator: Char
  index, security_status_indicator = siac_cqs_output_cta_v2_11_b.security_status_indicator.dissect(buffer, index, packet, parent)

  -- Bid Price Lower Limit Price Band: Long
  index, bid_price_lower_limit_price_band = siac_cqs_output_cta_v2_11_b.bid_price_lower_limit_price_band.dissect(buffer, index, packet, parent)

  -- Bid Size Long: Integer
  index, bid_size_long = siac_cqs_output_cta_v2_11_b.bid_size_long.dissect(buffer, index, packet, parent)

  -- Offer Price Upper Limit Price Band: Long
  index, offer_price_upper_limit_price_band = siac_cqs_output_cta_v2_11_b.offer_price_upper_limit_price_band.dissect(buffer, index, packet, parent)

  -- Offer Size Long: Integer
  index, offer_size_long = siac_cqs_output_cta_v2_11_b.offer_size_long.dissect(buffer, index, packet, parent)

  -- Retail Interest Indicator: Char
  index, retail_interest_indicator = siac_cqs_output_cta_v2_11_b.retail_interest_indicator.dissect(buffer, index, packet, parent)

  -- Settlement Condition: Char
  index, settlement_condition = siac_cqs_output_cta_v2_11_b.settlement_condition.dissect(buffer, index, packet, parent)

  -- Market Condition: Char
  index, market_condition = siac_cqs_output_cta_v2_11_b.market_condition.dissect(buffer, index, packet, parent)

  -- Finra Market Maker Id: Char[]
  index, finra_market_maker_id = siac_cqs_output_cta_v2_11_b.finra_market_maker_id.dissect(buffer, index, packet, parent)

  -- Finra Bbo Indicator: Char
  index, finra_bbo_indicator = siac_cqs_output_cta_v2_11_b.finra_bbo_indicator.dissect(buffer, index, packet, parent)

  -- Timestamp 2: Struct of 2 fields
  index, timestamp_2 = siac_cqs_output_cta_v2_11_b.timestamp_2.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cqs_output_cta_v2_11_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cqs_output_cta_v2_11_b.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Sip Generated Message Identifier: Char
  index, sip_generated_message_identifier = siac_cqs_output_cta_v2_11_b.sip_generated_message_identifier.dissect(buffer, index, packet, parent)

  -- Limit Up Limit Down Luld Indicator: Char
  index, limit_up_limit_down_luld_indicator = siac_cqs_output_cta_v2_11_b.limit_up_limit_down_luld_indicator.dissect(buffer, index, packet, parent)

  -- National Bbo Luld Indicator: Char
  index, national_bbo_luld_indicator = siac_cqs_output_cta_v2_11_b.national_bbo_luld_indicator.dissect(buffer, index, packet, parent)

  -- National Bbo Indicator: Char
  index, national_bbo_indicator = siac_cqs_output_cta_v2_11_b.national_bbo_indicator.dissect(buffer, index, packet, parent)

  -- Runtime optional field: National Best Bid Long Appendage
  local national_best_bid_long_appendage = nil

  local national_best_bid_long_appendage_exists = national_bbo_indicator == "Q" or national_bbo_indicator == "S" or national_bbo_indicator == "W"

  if national_best_bid_long_appendage_exists then
    index, national_best_bid_long_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Offer Long Appendage
  local national_best_offer_long_appendage = nil

  local national_best_offer_long_appendage_exists = national_bbo_indicator == "D" or national_bbo_indicator == "I" or national_bbo_indicator == "N"

  if national_best_offer_long_appendage_exists then
    index, national_best_offer_long_appendage = siac_cqs_output_cta_v2_11_b.national_best_offer_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid And Offer Long Appendage
  local national_best_bid_and_offer_long_appendage = nil

  local national_best_bid_and_offer_long_appendage_exists = national_bbo_indicator == "U"

  if national_best_bid_and_offer_long_appendage_exists then
    index, national_best_bid_and_offer_long_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid Short Appendage
  local national_best_bid_short_appendage = nil

  local national_best_bid_short_appendage_exists = national_bbo_indicator == "P" or national_bbo_indicator == "R" or national_bbo_indicator == "V"

  if national_best_bid_short_appendage_exists then
    index, national_best_bid_short_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_short_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Offer Short Appendage
  local national_best_offer_short_appendage = nil

  local national_best_offer_short_appendage_exists = national_bbo_indicator == "C" or national_bbo_indicator == "H" or national_bbo_indicator == "M"

  if national_best_offer_short_appendage_exists then
    index, national_best_offer_short_appendage = siac_cqs_output_cta_v2_11_b.national_best_offer_short_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid And Offer Short Appendage
  local national_best_bid_and_offer_short_appendage = nil

  local national_best_bid_and_offer_short_appendage_exists = national_bbo_indicator == "T"

  if national_best_bid_and_offer_short_appendage_exists then
    index, national_best_bid_and_offer_short_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_short_appendage.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Long Quote Message
siac_cqs_output_cta_v2_11_b.long_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.long_quote_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.long_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.long_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.long_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Short Quote Message: Reports Bid and Offer quote information for CTA eligible Equity only if the
-- quote meets all criteria and message format requirements

siac_cqs_output_cta_v2_11_b.short_quote_message = {}

-- Calculate size of: Short Quote Message
siac_cqs_output_cta_v2_11_b.short_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_output_cta_v2_11_b.participant_id.size

  index = index + siac_cqs_output_cta_v2_11_b.timestamp_1.size

  index = index + siac_cqs_output_cta_v2_11_b.message_id.size

  index = index + siac_cqs_output_cta_v2_11_b.transaction_id.size

  index = index + siac_cqs_output_cta_v2_11_b.participant_reference_number.size

  index = index + siac_cqs_output_cta_v2_11_b.security_symbol_5.size

  index = index + siac_cqs_output_cta_v2_11_b.bid_price_short.size

  index = index + siac_cqs_output_cta_v2_11_b.bid_size_short.size

  index = index + siac_cqs_output_cta_v2_11_b.offer_price_short.size

  index = index + siac_cqs_output_cta_v2_11_b.offer_size_short.size

  index = index + siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.size

  index = index + siac_cqs_output_cta_v2_11_b.national_bbo_indicator.size

  local national_bbo_indicator = buffer(offset + 36, 1):string()

  if national_bbo_indicator == "Q" or national_bbo_indicator == "S" or national_bbo_indicator == "W" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 36, 1):string()

  if national_bbo_indicator == "D" or national_bbo_indicator == "I" or national_bbo_indicator == "N" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_offer_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 36, 1):string()

  if national_bbo_indicator == "U" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_long_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 36, 1):string()

  if national_bbo_indicator == "P" or national_bbo_indicator == "R" or national_bbo_indicator == "V" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_short_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 36, 1):string()

  if national_bbo_indicator == "C" or national_bbo_indicator == "H" or national_bbo_indicator == "M" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_offer_short_appendage.size

  end

  local national_bbo_indicator = buffer(offset + 36, 1):string()

  if national_bbo_indicator == "T" then
    index = index + siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_short_appendage.size

  end

  return index
end

-- Display: Short Quote Message
siac_cqs_output_cta_v2_11_b.short_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Short Quote Message
siac_cqs_output_cta_v2_11_b.short_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol 5: Char[]
  index, security_symbol_5 = siac_cqs_output_cta_v2_11_b.security_symbol_5.dissect(buffer, index, packet, parent)

  -- Bid Price Short: Short
  index, bid_price_short = siac_cqs_output_cta_v2_11_b.bid_price_short.dissect(buffer, index, packet, parent)

  -- Bid Size Short: Short
  index, bid_size_short = siac_cqs_output_cta_v2_11_b.bid_size_short.dissect(buffer, index, packet, parent)

  -- Offer Price Short: Short
  index, offer_price_short = siac_cqs_output_cta_v2_11_b.offer_price_short.dissect(buffer, index, packet, parent)

  -- Offer Size Short: Short
  index, offer_size_short = siac_cqs_output_cta_v2_11_b.offer_size_short.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- National Bbo Indicator: Char
  index, national_bbo_indicator = siac_cqs_output_cta_v2_11_b.national_bbo_indicator.dissect(buffer, index, packet, parent)

  -- Runtime optional field: National Best Bid Long Appendage
  local national_best_bid_long_appendage = nil

  local national_best_bid_long_appendage_exists = national_bbo_indicator == "Q" or national_bbo_indicator == "S" or national_bbo_indicator == "W"

  if national_best_bid_long_appendage_exists then
    index, national_best_bid_long_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Offer Long Appendage
  local national_best_offer_long_appendage = nil

  local national_best_offer_long_appendage_exists = national_bbo_indicator == "D" or national_bbo_indicator == "I" or national_bbo_indicator == "N"

  if national_best_offer_long_appendage_exists then
    index, national_best_offer_long_appendage = siac_cqs_output_cta_v2_11_b.national_best_offer_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid And Offer Long Appendage
  local national_best_bid_and_offer_long_appendage = nil

  local national_best_bid_and_offer_long_appendage_exists = national_bbo_indicator == "U"

  if national_best_bid_and_offer_long_appendage_exists then
    index, national_best_bid_and_offer_long_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_long_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid Short Appendage
  local national_best_bid_short_appendage = nil

  local national_best_bid_short_appendage_exists = national_bbo_indicator == "P" or national_bbo_indicator == "R" or national_bbo_indicator == "V"

  if national_best_bid_short_appendage_exists then
    index, national_best_bid_short_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_short_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Offer Short Appendage
  local national_best_offer_short_appendage = nil

  local national_best_offer_short_appendage_exists = national_bbo_indicator == "C" or national_bbo_indicator == "H" or national_bbo_indicator == "M"

  if national_best_offer_short_appendage_exists then
    index, national_best_offer_short_appendage = siac_cqs_output_cta_v2_11_b.national_best_offer_short_appendage.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: National Best Bid And Offer Short Appendage
  local national_best_bid_and_offer_short_appendage = nil

  local national_best_bid_and_offer_short_appendage_exists = national_bbo_indicator == "T"

  if national_best_bid_and_offer_short_appendage_exists then
    index, national_best_bid_and_offer_short_appendage = siac_cqs_output_cta_v2_11_b.national_best_bid_and_offer_short_appendage.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Short Quote Message
siac_cqs_output_cta_v2_11_b.short_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.short_quote_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.short_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.short_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.short_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Status Message: Used when a Participant in a CTA eligible security, Local Issue or Bonds
-- reports requires Auction Information

siac_cqs_output_cta_v2_11_b.auction_status_message = {}

-- Size: Auction Status Message
siac_cqs_output_cta_v2_11_b.auction_status_message.size =
  siac_cqs_output_cta_v2_11_b.participant_id.size + 
  siac_cqs_output_cta_v2_11_b.timestamp_1.size + 
  siac_cqs_output_cta_v2_11_b.message_id.size + 
  siac_cqs_output_cta_v2_11_b.transaction_id.size + 
  siac_cqs_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cqs_output_cta_v2_11_b.security_symbol.size + 
  siac_cqs_output_cta_v2_11_b.instrument_type.size + 
  siac_cqs_output_cta_v2_11_b.auction_collar_reference_price.size + 
  siac_cqs_output_cta_v2_11_b.auction_collar_upper_threshold_price.size + 
  siac_cqs_output_cta_v2_11_b.auction_collar_lower_threshold_price.size + 
  siac_cqs_output_cta_v2_11_b.number_of_extensions.size + 
  siac_cqs_output_cta_v2_11_b.short_sale_restriction_indicator.size + 
  siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.size + 
  siac_cqs_output_cta_v2_11_b.financial_status_indicator.size + 
  siac_cqs_output_cta_v2_11_b.reserved_62.size

-- Display: Auction Status Message
siac_cqs_output_cta_v2_11_b.auction_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Status Message
siac_cqs_output_cta_v2_11_b.auction_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cqs_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Auction Collar Reference Price: Long
  index, auction_collar_reference_price = siac_cqs_output_cta_v2_11_b.auction_collar_reference_price.dissect(buffer, index, packet, parent)

  -- Auction Collar Upper Threshold Price: Long
  index, auction_collar_upper_threshold_price = siac_cqs_output_cta_v2_11_b.auction_collar_upper_threshold_price.dissect(buffer, index, packet, parent)

  -- Auction Collar Lower Threshold Price: Long
  index, auction_collar_lower_threshold_price = siac_cqs_output_cta_v2_11_b.auction_collar_lower_threshold_price.dissect(buffer, index, packet, parent)

  -- Number Of Extensions: Byte
  index, number_of_extensions = siac_cqs_output_cta_v2_11_b.number_of_extensions.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cqs_output_cta_v2_11_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cqs_output_cta_v2_11_b.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Reserved 62: Char[]
  if show.padding then
    index, reserved_62 = siac_cqs_output_cta_v2_11_b.reserved_62.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cqs_output_cta_v2_11_b.reserved_62.size
  end

  return index
end

-- Dissect: Auction Status Message
siac_cqs_output_cta_v2_11_b.auction_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.auction_status_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.auction_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.auction_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.auction_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Message Payload: Branch

siac_cqs_output_cta_v2_11_b.quote_message_payload = {}

-- Dispatch: Quote Message Payload
siac_cqs_output_cta_v2_11_b.quote_message_payload.dispatch = {
  ["A"] = siac_cqs_output_cta_v2_11_b.auction_status_message.dissect,
  ["Q"] = siac_cqs_output_cta_v2_11_b.short_quote_message.dissect,
  ["L"] = siac_cqs_output_cta_v2_11_b.long_quote_message.dissect,
  ["S"] = siac_cqs_output_cta_v2_11_b.special_long_quote_message.dissect,
  ["P"] = siac_cqs_output_cta_v2_11_b.round_lot_short_quote_message.dissect,
  ["K"] = siac_cqs_output_cta_v2_11_b.round_lot_long_quote_message.dissect,
  ["U"] = siac_cqs_output_cta_v2_11_b.round_lot_finra_adf_quote_message.dissect,
  ["R"] = siac_cqs_output_cta_v2_11_b.odd_lot_short_quote_message.dissect,
  ["M"] = siac_cqs_output_cta_v2_11_b.odd_lot_long_quote_message.dissect,
  ["T"] = siac_cqs_output_cta_v2_11_b.odd_lot_extended_quote_message.dissect,
}

-- Dissect: Quote Message Payload
siac_cqs_output_cta_v2_11_b.quote_message_payload.dissect = function(buffer, offset, packet, parent, quote_message_type)
  local dissect = siac_cqs_output_cta_v2_11_b.quote_message_payload.dispatch[quote_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Quote Message: Quote Category

siac_cqs_output_cta_v2_11_b.quote_message = {}

-- Calculate size of: Quote Message
siac_cqs_output_cta_v2_11_b.quote_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_output_cta_v2_11_b.quote_message_type.size

  -- Calculate runtime size of Quote Message Payload field
  local quote_message_payload_offset = offset + index
  local quote_message_payload_type = buffer(quote_message_payload_offset - 1, 1):string()
  index = index + siac_cqs_output_cta_v2_11_b.quote_message_payload.size(buffer, quote_message_payload_offset, quote_message_payload_type)

  return index
end

-- Display: Quote Message
siac_cqs_output_cta_v2_11_b.quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Message
siac_cqs_output_cta_v2_11_b.quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Quote Message Type: Char
  index, quote_message_type = siac_cqs_output_cta_v2_11_b.quote_message_type.dissect(buffer, index, packet, parent)

  -- Quote Message Payload: Runtime Type with 10 branches
  index = siac_cqs_output_cta_v2_11_b.quote_message_payload.dissect(buffer, index, packet, parent, quote_message_type)

  return index
end

-- Dissect: Quote Message
siac_cqs_output_cta_v2_11_b.quote_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.quote_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Wide Circuit Breaker Status Message: Reports the Market-Wide Circuit Breaker threshold
-- Level that has been breached

siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_status_message = {}

-- Size: Market Wide Circuit Breaker Status Message
siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_status_message.size =
  siac_cqs_output_cta_v2_11_b.participant_id.size + 
  siac_cqs_output_cta_v2_11_b.timestamp_1.size + 
  siac_cqs_output_cta_v2_11_b.message_id.size + 
  siac_cqs_output_cta_v2_11_b.transaction_id.size + 
  siac_cqs_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_level_indicator.size + 
  siac_cqs_output_cta_v2_11_b.reserved.size

-- Display: Market Wide Circuit Breaker Status Message
siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Wide Circuit Breaker Status Message
siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Market Wide Circuit Breaker Level Indicator: Char
  index, market_wide_circuit_breaker_level_indicator = siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_level_indicator.dissect(buffer, index, packet, parent)

  -- Reserved: Char
  if show.padding then
    index, reserved = siac_cqs_output_cta_v2_11_b.reserved.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cqs_output_cta_v2_11_b.reserved.size
  end

  return index
end

-- Dissect: Market Wide Circuit Breaker Status Message
siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.market_wide_circuit_breaker_status_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Wide Circuit Breaker Decline Level Status Message: Reports the calculated Level 1, Level 2
-- and Level 3 threshold values for the current trading day necessary to trigger a circuit breaker

siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_decline_level_status_message = {}

-- Size: Market Wide Circuit Breaker Decline Level Status Message
siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_decline_level_status_message.size =
  siac_cqs_output_cta_v2_11_b.participant_id.size + 
  siac_cqs_output_cta_v2_11_b.timestamp_1.size + 
  siac_cqs_output_cta_v2_11_b.message_id.size + 
  siac_cqs_output_cta_v2_11_b.transaction_id.size + 
  siac_cqs_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cqs_output_cta_v2_11_b.mwcb_level_1.size + 
  siac_cqs_output_cta_v2_11_b.mwcb_level_2.size + 
  siac_cqs_output_cta_v2_11_b.mwcb_level_3.size + 
  siac_cqs_output_cta_v2_11_b.reserved.size

-- Display: Market Wide Circuit Breaker Decline Level Status Message
siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_decline_level_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Wide Circuit Breaker Decline Level Status Message
siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_decline_level_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Mwcb Level 1: Signed Long
  index, mwcb_level_1 = siac_cqs_output_cta_v2_11_b.mwcb_level_1.dissect(buffer, index, packet, parent)

  -- Mwcb Level 2: Signed Long
  index, mwcb_level_2 = siac_cqs_output_cta_v2_11_b.mwcb_level_2.dissect(buffer, index, packet, parent)

  -- Mwcb Level 3: Signed Long
  index, mwcb_level_3 = siac_cqs_output_cta_v2_11_b.mwcb_level_3.dissect(buffer, index, packet, parent)

  -- Reserved: Char
  if show.padding then
    index, reserved = siac_cqs_output_cta_v2_11_b.reserved.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cqs_output_cta_v2_11_b.reserved.size
  end

  return index
end

-- Dissect: Market Wide Circuit Breaker Decline Level Status Message
siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_decline_level_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.market_wide_circuit_breaker_decline_level_status_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_decline_level_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_decline_level_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_decline_level_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Status Message Payload: Branch

siac_cqs_output_cta_v2_11_b.market_status_message_payload = {}

-- Dispatch: Market Status Message Payload
siac_cqs_output_cta_v2_11_b.market_status_message_payload.dispatch = {
  ["K"] = siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_decline_level_status_message.dissect,
  ["L"] = siac_cqs_output_cta_v2_11_b.market_wide_circuit_breaker_status_message.dissect,
}

-- Dissect: Market Status Message Payload
siac_cqs_output_cta_v2_11_b.market_status_message_payload.dissect = function(buffer, offset, packet, parent, market_status_message_type)
  local dissect = siac_cqs_output_cta_v2_11_b.market_status_message_payload.dispatch[market_status_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Market Status Message: Market Status Category

siac_cqs_output_cta_v2_11_b.market_status_message = {}

-- Calculate size of: Market Status Message
siac_cqs_output_cta_v2_11_b.market_status_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_output_cta_v2_11_b.market_status_message_type.size

  -- Calculate runtime size of Market Status Message Payload field
  local market_status_message_payload_offset = offset + index
  local market_status_message_payload_type = buffer(market_status_message_payload_offset - 1, 1):string()
  index = index + siac_cqs_output_cta_v2_11_b.market_status_message_payload.size(buffer, market_status_message_payload_offset, market_status_message_payload_type)

  return index
end

-- Display: Market Status Message
siac_cqs_output_cta_v2_11_b.market_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Status Message
siac_cqs_output_cta_v2_11_b.market_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Status Message Type: Char
  index, market_status_message_type = siac_cqs_output_cta_v2_11_b.market_status_message_type.dissect(buffer, index, packet, parent)

  -- Market Status Message Payload: Runtime Type with 2 branches
  index = siac_cqs_output_cta_v2_11_b.market_status_message_payload.dissect(buffer, index, packet, parent, market_status_message_type)

  return index
end

-- Dissect: Market Status Message
siac_cqs_output_cta_v2_11_b.market_status_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.market_status_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.market_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.market_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.market_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Day Message

siac_cqs_output_cta_v2_11_b.end_of_day_message = {}

-- Size: End Of Day Message
siac_cqs_output_cta_v2_11_b.end_of_day_message.size =
  siac_cqs_output_cta_v2_11_b.participant_id.size + 
  siac_cqs_output_cta_v2_11_b.timestamp_1.size + 
  siac_cqs_output_cta_v2_11_b.message_id.size + 
  siac_cqs_output_cta_v2_11_b.transaction_id.size + 
  siac_cqs_output_cta_v2_11_b.participant_reference_number.size

-- Display: End Of Day Message
siac_cqs_output_cta_v2_11_b.end_of_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Day Message
siac_cqs_output_cta_v2_11_b.end_of_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Day Message
siac_cqs_output_cta_v2_11_b.end_of_day_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.end_of_day_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.end_of_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.end_of_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.end_of_day_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Line Integrity Message

siac_cqs_output_cta_v2_11_b.line_integrity_message = {}

-- Size: Line Integrity Message
siac_cqs_output_cta_v2_11_b.line_integrity_message.size =
  siac_cqs_output_cta_v2_11_b.participant_id.size + 
  siac_cqs_output_cta_v2_11_b.timestamp_1.size + 
  siac_cqs_output_cta_v2_11_b.message_id.size + 
  siac_cqs_output_cta_v2_11_b.transaction_id.size + 
  siac_cqs_output_cta_v2_11_b.participant_reference_number.size

-- Display: Line Integrity Message
siac_cqs_output_cta_v2_11_b.line_integrity_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Line Integrity Message
siac_cqs_output_cta_v2_11_b.line_integrity_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Line Integrity Message
siac_cqs_output_cta_v2_11_b.line_integrity_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.line_integrity_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.line_integrity_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.line_integrity_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.line_integrity_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Disaster Recovery Data Center Activation Message

siac_cqs_output_cta_v2_11_b.disaster_recovery_data_center_activation_message = {}

-- Size: Disaster Recovery Data Center Activation Message
siac_cqs_output_cta_v2_11_b.disaster_recovery_data_center_activation_message.size =
  siac_cqs_output_cta_v2_11_b.participant_id.size + 
  siac_cqs_output_cta_v2_11_b.timestamp_1.size + 
  siac_cqs_output_cta_v2_11_b.message_id.size + 
  siac_cqs_output_cta_v2_11_b.transaction_id.size + 
  siac_cqs_output_cta_v2_11_b.participant_reference_number.size

-- Display: Disaster Recovery Data Center Activation Message
siac_cqs_output_cta_v2_11_b.disaster_recovery_data_center_activation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Disaster Recovery Data Center Activation Message
siac_cqs_output_cta_v2_11_b.disaster_recovery_data_center_activation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Disaster Recovery Data Center Activation Message
siac_cqs_output_cta_v2_11_b.disaster_recovery_data_center_activation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.disaster_recovery_data_center_activation_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.disaster_recovery_data_center_activation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.disaster_recovery_data_center_activation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.disaster_recovery_data_center_activation_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Finra Open Message

siac_cqs_output_cta_v2_11_b.finra_open_message = {}

-- Size: Finra Open Message
siac_cqs_output_cta_v2_11_b.finra_open_message.size =
  siac_cqs_output_cta_v2_11_b.participant_id.size + 
  siac_cqs_output_cta_v2_11_b.timestamp_1.size + 
  siac_cqs_output_cta_v2_11_b.message_id.size + 
  siac_cqs_output_cta_v2_11_b.transaction_id.size + 
  siac_cqs_output_cta_v2_11_b.participant_reference_number.size

-- Display: Finra Open Message
siac_cqs_output_cta_v2_11_b.finra_open_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Finra Open Message
siac_cqs_output_cta_v2_11_b.finra_open_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Finra Open Message
siac_cqs_output_cta_v2_11_b.finra_open_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.finra_open_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.finra_open_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.finra_open_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.finra_open_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reset Block Sequence Number Message

siac_cqs_output_cta_v2_11_b.reset_block_sequence_number_message = {}

-- Size: Reset Block Sequence Number Message
siac_cqs_output_cta_v2_11_b.reset_block_sequence_number_message.size =
  siac_cqs_output_cta_v2_11_b.participant_id.size + 
  siac_cqs_output_cta_v2_11_b.timestamp_1.size + 
  siac_cqs_output_cta_v2_11_b.message_id.size + 
  siac_cqs_output_cta_v2_11_b.transaction_id.size + 
  siac_cqs_output_cta_v2_11_b.participant_reference_number.size

-- Display: Reset Block Sequence Number Message
siac_cqs_output_cta_v2_11_b.reset_block_sequence_number_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reset Block Sequence Number Message
siac_cqs_output_cta_v2_11_b.reset_block_sequence_number_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reset Block Sequence Number Message
siac_cqs_output_cta_v2_11_b.reset_block_sequence_number_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.reset_block_sequence_number_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.reset_block_sequence_number_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.reset_block_sequence_number_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.reset_block_sequence_number_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Finra Close Message

siac_cqs_output_cta_v2_11_b.finra_close_message = {}

-- Size: Finra Close Message
siac_cqs_output_cta_v2_11_b.finra_close_message.size =
  siac_cqs_output_cta_v2_11_b.participant_id.size + 
  siac_cqs_output_cta_v2_11_b.timestamp_1.size + 
  siac_cqs_output_cta_v2_11_b.message_id.size + 
  siac_cqs_output_cta_v2_11_b.transaction_id.size + 
  siac_cqs_output_cta_v2_11_b.participant_reference_number.size

-- Display: Finra Close Message
siac_cqs_output_cta_v2_11_b.finra_close_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Finra Close Message
siac_cqs_output_cta_v2_11_b.finra_close_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Finra Close Message
siac_cqs_output_cta_v2_11_b.finra_close_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.finra_close_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.finra_close_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.finra_close_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.finra_close_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Start Of Day Message

siac_cqs_output_cta_v2_11_b.start_of_day_message = {}

-- Size: Start Of Day Message
siac_cqs_output_cta_v2_11_b.start_of_day_message.size =
  siac_cqs_output_cta_v2_11_b.participant_id.size + 
  siac_cqs_output_cta_v2_11_b.timestamp_1.size + 
  siac_cqs_output_cta_v2_11_b.message_id.size + 
  siac_cqs_output_cta_v2_11_b.transaction_id.size + 
  siac_cqs_output_cta_v2_11_b.participant_reference_number.size

-- Display: Start Of Day Message
siac_cqs_output_cta_v2_11_b.start_of_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Day Message
siac_cqs_output_cta_v2_11_b.start_of_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Day Message
siac_cqs_output_cta_v2_11_b.start_of_day_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.start_of_day_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.start_of_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.start_of_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.start_of_day_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Control Message Payload: Branch

siac_cqs_output_cta_v2_11_b.control_message_payload = {}

-- Dispatch: Control Message Payload
siac_cqs_output_cta_v2_11_b.control_message_payload.dispatch = {
  ["A"] = siac_cqs_output_cta_v2_11_b.start_of_day_message.dissect,
  ["C"] = siac_cqs_output_cta_v2_11_b.finra_close_message.dissect,
  ["L"] = siac_cqs_output_cta_v2_11_b.reset_block_sequence_number_message.dissect,
  ["O"] = siac_cqs_output_cta_v2_11_b.finra_open_message.dissect,
  ["P"] = siac_cqs_output_cta_v2_11_b.disaster_recovery_data_center_activation_message.dissect,
  ["T"] = siac_cqs_output_cta_v2_11_b.line_integrity_message.dissect,
  ["Z"] = siac_cqs_output_cta_v2_11_b.end_of_day_message.dissect,
}

-- Dissect: Control Message Payload
siac_cqs_output_cta_v2_11_b.control_message_payload.dissect = function(buffer, offset, packet, parent, control_message_type)
  local dissect = siac_cqs_output_cta_v2_11_b.control_message_payload.dispatch[control_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Control Message: Control Category

siac_cqs_output_cta_v2_11_b.control_message = {}

-- Calculate size of: Control Message
siac_cqs_output_cta_v2_11_b.control_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_output_cta_v2_11_b.control_message_type.size

  -- Calculate runtime size of Control Message Payload field
  local control_message_payload_offset = offset + index
  local control_message_payload_type = buffer(control_message_payload_offset - 1, 1):string()
  index = index + siac_cqs_output_cta_v2_11_b.control_message_payload.size(buffer, control_message_payload_offset, control_message_payload_type)

  return index
end

-- Display: Control Message
siac_cqs_output_cta_v2_11_b.control_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Control Message
siac_cqs_output_cta_v2_11_b.control_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Control Message Type: Char
  index, control_message_type = siac_cqs_output_cta_v2_11_b.control_message_type.dissect(buffer, index, packet, parent)

  -- Control Message Payload: Runtime Type with 7 branches
  index = siac_cqs_output_cta_v2_11_b.control_message_payload.dissect(buffer, index, packet, parent, control_message_type)

  return index
end

-- Dissect: Control Message
siac_cqs_output_cta_v2_11_b.control_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.control_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.control_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.control_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.control_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Reference Data Message

siac_cqs_output_cta_v2_11_b.symbol_reference_data_message = {}

-- Size: Symbol Reference Data Message
siac_cqs_output_cta_v2_11_b.symbol_reference_data_message.size =
  siac_cqs_output_cta_v2_11_b.participant_id.size + 
  siac_cqs_output_cta_v2_11_b.timestamp_1.size + 
  siac_cqs_output_cta_v2_11_b.message_id.size + 
  siac_cqs_output_cta_v2_11_b.transaction_id.size + 
  siac_cqs_output_cta_v2_11_b.participant_reference_number.size + 
  siac_cqs_output_cta_v2_11_b.security_symbol.size + 
  siac_cqs_output_cta_v2_11_b.prior_security_symbol.size + 
  siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.size + 
  siac_cqs_output_cta_v2_11_b.primary_listing_market_previous_closing_price.size + 
  siac_cqs_output_cta_v2_11_b.consolidated_closing_price.size + 
  siac_cqs_output_cta_v2_11_b.round_lot_size.size + 
  siac_cqs_output_cta_v2_11_b.minimum_price_increment_indicator.size + 
  siac_cqs_output_cta_v2_11_b.luld_tier.size + 
  siac_cqs_output_cta_v2_11_b.luld_leverage_ratio.size + 
  siac_cqs_output_cta_v2_11_b.test.size + 
  siac_cqs_output_cta_v2_11_b.ipo.size + 
  siac_cqs_output_cta_v2_11_b.financial_status_indicator.size + 
  siac_cqs_output_cta_v2_11_b.short_sale_restriction_indicator.size + 
  siac_cqs_output_cta_v2_11_b.halt_reason.size + 
  siac_cqs_output_cta_v2_11_b.instrument_type.size + 
  siac_cqs_output_cta_v2_11_b.reserved.size + 
  siac_cqs_output_cta_v2_11_b.second_reserved.size + 
  siac_cqs_output_cta_v2_11_b.reserved_128.size

-- Display: Symbol Reference Data Message
siac_cqs_output_cta_v2_11_b.symbol_reference_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Reference Data Message
siac_cqs_output_cta_v2_11_b.symbol_reference_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_output_cta_v2_11_b.participant_id.dissect(buffer, index, packet, parent)

  -- Timestamp 1: Struct of 2 fields
  index, timestamp_1 = siac_cqs_output_cta_v2_11_b.timestamp_1.dissect(buffer, index, packet, parent)

  -- Message Id: Byte
  index, message_id = siac_cqs_output_cta_v2_11_b.message_id.dissect(buffer, index, packet, parent)

  -- Transaction Id: Integer
  index, transaction_id = siac_cqs_output_cta_v2_11_b.transaction_id.dissect(buffer, index, packet, parent)

  -- Participant Reference Number: Signed Long
  index, participant_reference_number = siac_cqs_output_cta_v2_11_b.participant_reference_number.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_output_cta_v2_11_b.security_symbol.dissect(buffer, index, packet, parent)

  -- Prior Security Symbol: Char[]
  index, prior_security_symbol = siac_cqs_output_cta_v2_11_b.prior_security_symbol.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cqs_output_cta_v2_11_b.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Previous Closing Price: Long
  index, primary_listing_market_previous_closing_price = siac_cqs_output_cta_v2_11_b.primary_listing_market_previous_closing_price.dissect(buffer, index, packet, parent)

  -- Consolidated Closing Price: Long
  index, consolidated_closing_price = siac_cqs_output_cta_v2_11_b.consolidated_closing_price.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Short
  index, round_lot_size = siac_cqs_output_cta_v2_11_b.round_lot_size.dissect(buffer, index, packet, parent)

  -- Minimum Price Increment Indicator: Char
  index, minimum_price_increment_indicator = siac_cqs_output_cta_v2_11_b.minimum_price_increment_indicator.dissect(buffer, index, packet, parent)

  -- Luld Tier: Char
  index, luld_tier = siac_cqs_output_cta_v2_11_b.luld_tier.dissect(buffer, index, packet, parent)

  -- Luld Leverage Ratio: Integer
  index, luld_leverage_ratio = siac_cqs_output_cta_v2_11_b.luld_leverage_ratio.dissect(buffer, index, packet, parent)

  -- Test: Char
  index, test = siac_cqs_output_cta_v2_11_b.test.dissect(buffer, index, packet, parent)

  -- Ipo: Char
  index, ipo = siac_cqs_output_cta_v2_11_b.ipo.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cqs_output_cta_v2_11_b.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cqs_output_cta_v2_11_b.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Halt Reason: Char
  index, halt_reason = siac_cqs_output_cta_v2_11_b.halt_reason.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cqs_output_cta_v2_11_b.instrument_type.dissect(buffer, index, packet, parent)

  -- Reserved: Char
  if show.padding then
    index, reserved = siac_cqs_output_cta_v2_11_b.reserved.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cqs_output_cta_v2_11_b.reserved.size
  end

  -- Second Reserved: Char
  if show.padding then
    index, second_reserved = siac_cqs_output_cta_v2_11_b.second_reserved.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cqs_output_cta_v2_11_b.second_reserved.size
  end

  -- Reserved 128: Char[]
  if show.padding then
    index, reserved_128 = siac_cqs_output_cta_v2_11_b.reserved_128.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cqs_output_cta_v2_11_b.reserved_128.size
  end

  return index
end

-- Dissect: Symbol Reference Data Message
siac_cqs_output_cta_v2_11_b.symbol_reference_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.symbol_reference_data_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.symbol_reference_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.symbol_reference_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.symbol_reference_data_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Administrative Message Payload: Branch

siac_cqs_output_cta_v2_11_b.administrative_message_payload = {}

-- Dispatch: Administrative Message Payload
siac_cqs_output_cta_v2_11_b.administrative_message_payload.dispatch = {
  ["S"] = siac_cqs_output_cta_v2_11_b.symbol_reference_data_message.dissect,
}

-- Dissect: Administrative Message Payload
siac_cqs_output_cta_v2_11_b.administrative_message_payload.dissect = function(buffer, offset, packet, parent, administrative_message_type)
  local dissect = siac_cqs_output_cta_v2_11_b.administrative_message_payload.dispatch[administrative_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Administrative Message: Administrative Category

siac_cqs_output_cta_v2_11_b.administrative_message = {}

-- Calculate size of: Administrative Message
siac_cqs_output_cta_v2_11_b.administrative_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_output_cta_v2_11_b.administrative_message_type.size

  -- Calculate runtime size of Administrative Message Payload field
  local administrative_message_payload_offset = offset + index
  local administrative_message_payload_type = buffer(administrative_message_payload_offset - 1, 1):string()
  index = index + siac_cqs_output_cta_v2_11_b.administrative_message_payload.size(buffer, administrative_message_payload_offset, administrative_message_payload_type)

  return index
end

-- Display: Administrative Message
siac_cqs_output_cta_v2_11_b.administrative_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Administrative Message
siac_cqs_output_cta_v2_11_b.administrative_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Administrative Message Type: Char
  index, administrative_message_type = siac_cqs_output_cta_v2_11_b.administrative_message_type.dissect(buffer, index, packet, parent)

  -- Administrative Message Payload: Runtime Type with 1 branches
  index = siac_cqs_output_cta_v2_11_b.administrative_message_payload.dissect(buffer, index, packet, parent, administrative_message_type)

  return index
end

-- Dissect: Administrative Message
siac_cqs_output_cta_v2_11_b.administrative_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.administrative_message, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.administrative_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.administrative_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.administrative_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Category Payload: Branch

siac_cqs_output_cta_v2_11_b.category_payload = {}

-- Dispatch: Category Payload
siac_cqs_output_cta_v2_11_b.category_payload.dispatch = {
  ["A"] = siac_cqs_output_cta_v2_11_b.administrative_message.dissect,
  ["C"] = siac_cqs_output_cta_v2_11_b.control_message.dissect,
  ["M"] = siac_cqs_output_cta_v2_11_b.market_status_message.dissect,
  ["Q"] = siac_cqs_output_cta_v2_11_b.quote_message.dissect,
}

-- Dissect: Category Payload
siac_cqs_output_cta_v2_11_b.category_payload.dissect = function(buffer, offset, packet, parent, message_category)
  local dissect = siac_cqs_output_cta_v2_11_b.category_payload.dispatch[message_category]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message: Repeating message block

siac_cqs_output_cta_v2_11_b.message = {}

-- Display: Message
siac_cqs_output_cta_v2_11_b.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
siac_cqs_output_cta_v2_11_b.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and siac_cqs_output_cta_v2_11_b.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.message_sequence_number, UInt64.new(siac_cqs_output_cta_v2_11_b.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Length: Short
  index, message_length = siac_cqs_output_cta_v2_11_b.message_length.dissect(buffer, index, packet, parent)

  -- Message Category: Char
  index, message_category = siac_cqs_output_cta_v2_11_b.message_category.dissect(buffer, index, packet, parent)

  -- Category Payload: Runtime Type with 4 branches
  index = siac_cqs_output_cta_v2_11_b.category_payload.dissect(buffer, index, packet, parent, message_category)

  return index
end

-- Dissect: Message
siac_cqs_output_cta_v2_11_b.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.headers then
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(siac_cqs_output_cta_v2_11_b.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_siac_cqs_output_cta_v2_11_b.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_siac_cqs_output_cta_v2_11_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = siac_cqs_output_cta_v2_11_b.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(siac_cqs_output_cta_v2_11_b.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_siac_cqs_output_cta_v2_11_b.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_siac_cqs_output_cta_v2_11_b.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- SIP Block Timestamp: Cta packet timestamp

siac_cqs_output_cta_v2_11_b.sip_block_timestamp = {}

-- Size: SIP Block Timestamp
siac_cqs_output_cta_v2_11_b.sip_block_timestamp.size =
  siac_cqs_output_cta_v2_11_b.seconds.size + 
  siac_cqs_output_cta_v2_11_b.nanoseconds.size

-- Display: SIP Block Timestamp
siac_cqs_output_cta_v2_11_b.sip_block_timestamp.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cqs_output_cta_v2_11_b.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: SIP Block Timestamp
siac_cqs_output_cta_v2_11_b.sip_block_timestamp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: unsigned integer
  index, seconds = siac_cqs_output_cta_v2_11_b.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: unsigned integer
  index, nanoseconds = siac_cqs_output_cta_v2_11_b.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local sip_block_timestamp = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, sip_block_timestamp
end

-- Dissect: SIP Block Timestamp
siac_cqs_output_cta_v2_11_b.sip_block_timestamp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cqs_output_cta_v2_11_b.sip_block_timestamp.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cqs_output_cta_v2_11_b.fields.sip_block_timestamp_utc
    if siac_cqs_output_cta_v2_11_b.timestamp_format == 2 then field = omi_siac_cqs_output_cta_v2_11_b.fields.sip_block_timestamp end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = siac_cqs_output_cta_v2_11_b.sip_block_timestamp.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.sip_block_timestamp.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Block Header: Cta Output packet header

siac_cqs_output_cta_v2_11_b.block_header = {}

-- Size: Block Header
siac_cqs_output_cta_v2_11_b.block_header.size =
  siac_cqs_output_cta_v2_11_b.version.size + 
  siac_cqs_output_cta_v2_11_b.block_size.size + 
  siac_cqs_output_cta_v2_11_b.data_feed_indicator.size + 
  siac_cqs_output_cta_v2_11_b.retransmission_indicator.size + 
  siac_cqs_output_cta_v2_11_b.block_sequence_number.size + 
  siac_cqs_output_cta_v2_11_b.messages_in_block.size + 
  siac_cqs_output_cta_v2_11_b.sip_block_timestamp.size + 
  siac_cqs_output_cta_v2_11_b.block_checksum.size

-- Display: Block Header
siac_cqs_output_cta_v2_11_b.block_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Block Header
siac_cqs_output_cta_v2_11_b.block_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Version: unsigned integer
  index, version = siac_cqs_output_cta_v2_11_b.version.dissect(buffer, index, packet, parent)

  -- Block Size: unsigned integer
  index, block_size = siac_cqs_output_cta_v2_11_b.block_size.dissect(buffer, index, packet, parent)

  -- Data Feed Indicator: char
  index, data_feed_indicator = siac_cqs_output_cta_v2_11_b.data_feed_indicator.dissect(buffer, index, packet, parent)

  -- Retransmission Indicator: char
  index, retransmission_indicator = siac_cqs_output_cta_v2_11_b.retransmission_indicator.dissect(buffer, index, packet, parent)

  -- Block Sequence Number: unsigned integer
  index, block_sequence_number = siac_cqs_output_cta_v2_11_b.block_sequence_number.dissect(buffer, index, packet, parent)

  -- Messages In Block: unsigned integer
  index, messages_in_block = siac_cqs_output_cta_v2_11_b.messages_in_block.dissect(buffer, index, packet, parent)

  -- SIP Block Timestamp: Struct of 2 fields
  index, sip_block_timestamp = siac_cqs_output_cta_v2_11_b.sip_block_timestamp.dissect(buffer, index, packet, parent)

  -- Block Checksum: unsigned integer
  index, block_checksum = siac_cqs_output_cta_v2_11_b.block_checksum.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  siac_cqs_output_cta_v2_11_b.packet_sequence = block_sequence_number

  return index
end

-- Dissect: Block Header
siac_cqs_output_cta_v2_11_b.block_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b.fields.block_header, buffer(offset, 0))
    local index = siac_cqs_output_cta_v2_11_b.block_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_output_cta_v2_11_b.block_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_output_cta_v2_11_b.block_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Cta Udp Packet

siac_cqs_output_cta_v2_11_b.packet = {}

-- Verify required size of Udp packet
siac_cqs_output_cta_v2_11_b.packet.requiredsize = function(buffer)
  return buffer:len() >= siac_cqs_output_cta_v2_11_b.block_header.size
end

-- Dissect Packet
siac_cqs_output_cta_v2_11_b.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Block Header: Struct of 8 fields
  index, block_header = siac_cqs_output_cta_v2_11_b.block_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Messages In Block
  local messages_in_block = buffer(index - 11, 1):uint()

  -- Repeating: Message
  for message_index = 1, messages_in_block do

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):uint()

    -- Runtime Size Of: Message
    index, message = siac_cqs_output_cta_v2_11_b.message.dissect(buffer, index, packet, parent, message_length, message_index)
  end

  -- Runtime optional field: Block Pad Byte
  local block_pad_byte = nil

  local block_pad_byte_exists = (index % 2 ~= 0)

  if block_pad_byte_exists then
    index, block_pad_byte = siac_cqs_output_cta_v2_11_b.block_pad_byte.dissect(buffer, index, packet, parent)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_siac_cqs_output_cta_v2_11_b.init()
end

-- Dissector for Siac Cqs Output Cta 2.11.b
function omi_siac_cqs_output_cta_v2_11_b.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_siac_cqs_output_cta_v2_11_b.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_siac_cqs_output_cta_v2_11_b, buffer(), omi_siac_cqs_output_cta_v2_11_b.description, "("..buffer:len().." Bytes)")
  return siac_cqs_output_cta_v2_11_b.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Siac Cqs Output Cta 2.11.b (Udp)
local function omi_siac_cqs_output_cta_v2_11_b_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not siac_cqs_output_cta_v2_11_b.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_siac_cqs_output_cta_v2_11_b
  omi_siac_cqs_output_cta_v2_11_b.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Siac Cqs Output Cta 2.11.b
omi_siac_cqs_output_cta_v2_11_b:register_heuristic("udp", omi_siac_cqs_output_cta_v2_11_b_udp_heuristic)

-- Register Siac Cqs Output Cta 2.11.b for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_siac_cqs_output_cta_v2_11_b)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: The Securities Industry Automation Corporation
--   Version: 2.11.b
--   Date: Thursday, January 29, 2026
--   Specification: CQS_Pillar_Output_Specification.pdf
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
