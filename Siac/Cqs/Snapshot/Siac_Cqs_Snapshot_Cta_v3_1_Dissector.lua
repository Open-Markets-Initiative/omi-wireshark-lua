-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Siac Cqs Snapshot Cta 3.1 Protocol
local omi_siac_cqs_snapshot_cta_v3_1 = Proto("Omi.Siac.Cqs.Snapshot.Cta.v3.1", "Siac Cqs Snapshot Cta 3.1")

-- Protocol table
local siac_cqs_snapshot_cta_v3_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Siac Cqs Snapshot Cta 3.1 Fields
omi_siac_cqs_snapshot_cta_v3_1.fields.auction_collar_lower_threshold_price = ProtoField.new("Auction Collar Lower Threshold Price", "siac.cqs.snapshot.cta.v3.1.auctioncollarlowerthresholdprice", ftypes.DOUBLE, nil, nil, nil, "Represents the latest lower threshold price of the Auction Collar")
omi_siac_cqs_snapshot_cta_v3_1.fields.auction_collar_reference_price = ProtoField.new("Auction Collar Reference Price", "siac.cqs.snapshot.cta.v3.1.auctioncollarreferenceprice", ftypes.DOUBLE, nil, nil, nil, "The Auction Collar Reference Price represents the price used by the exchange to establish the Auction Collar")
omi_siac_cqs_snapshot_cta_v3_1.fields.auction_collar_upper_threshold_price = ProtoField.new("Auction Collar Upper Threshold Price", "siac.cqs.snapshot.cta.v3.1.auctioncollarupperthresholdprice", ftypes.DOUBLE, nil, nil, nil, "Represents the latest upper threshold price of the Auction Collar")
omi_siac_cqs_snapshot_cta_v3_1.fields.block_checksum = ProtoField.new("Block Checksum", "siac.cqs.snapshot.cta.v3.1.blockchecksum", ftypes.UINT16, nil, nil, nil, "Lower 16 Bits Of The 32 Bit Sum Of All Bytes In The Block Excluding The Block Checksum Field")
omi_siac_cqs_snapshot_cta_v3_1.fields.block_pad_byte = ProtoField.new("Block Pad Byte", "siac.cqs.snapshot.cta.v3.1.blockpadbyte", ftypes.UINT8)
omi_siac_cqs_snapshot_cta_v3_1.fields.block_sequence_number = ProtoField.new("Block Sequence Number", "siac.cqs.snapshot.cta.v3.1.blocksequencenumber", ftypes.UINT32, nil, nil, nil, "Packet Sequence Number")
omi_siac_cqs_snapshot_cta_v3_1.fields.block_size = ProtoField.new("Block Size", "siac.cqs.snapshot.cta.v3.1.blocksize", ftypes.UINT16, nil, nil, nil, "Size In Bytes Of Entire Transmission Block")
omi_siac_cqs_snapshot_cta_v3_1.fields.consolidated_closing_price = ProtoField.new("Consolidated Closing Price", "siac.cqs.snapshot.cta.v3.1.consolidatedclosingprice", ftypes.DOUBLE)
omi_siac_cqs_snapshot_cta_v3_1.fields.count_of_odd_lot_bid_appendages = ProtoField.new("Count Of Odd Lot Bid Appendages", "siac.cqs.snapshot.cta.v3.1.countofoddlotbidappendages", ftypes.UINT8, nil, nil, nil, "Identifies the number of odd lot bid appendages, populated before any odd lot offer appendage")
omi_siac_cqs_snapshot_cta_v3_1.fields.count_of_odd_lot_offer_appendages = ProtoField.new("Count Of Odd Lot Offer Appendages", "siac.cqs.snapshot.cta.v3.1.countofoddlotofferappendages", ftypes.UINT8, nil, nil, nil, "Identifies the number of odd lot offer appendages, populated after any odd lot bid appendages")
omi_siac_cqs_snapshot_cta_v3_1.fields.deliveryflag = ProtoField.new("Deliveryflag", "siac.cqs.snapshot.cta.v3.1.deliveryflag", ftypes.UINT8, nil, nil, nil, "Used to identify all messages associated with a specific Snapshot request")
omi_siac_cqs_snapshot_cta_v3_1.fields.financial_status_indicator = ProtoField.new("Financial Status Indicator", "siac.cqs.snapshot.cta.v3.1.financialstatusindicator", ftypes.STRING, nil, nil, nil, "Identifies the financial status of the security")
omi_siac_cqs_snapshot_cta_v3_1.fields.finra_bbo_luld_indicator = ProtoField.new("Finra Bbo Luld Indicator", "siac.cqs.snapshot.cta.v3.1.finrabboluldindicator", ftypes.STRING, nil, nil, nil, "Indicates the effect that the Limit Up-Limit Down Price Bands have on the FINRA Best Bid and FINRA Best Offer (FBBO)")
omi_siac_cqs_snapshot_cta_v3_1.fields.finra_best_bid_market_maker_id = ProtoField.new("Finra Best Bid Market Maker Id", "siac.cqs.snapshot.cta.v3.1.finrabestbidmarketmakerid", ftypes.STRING, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Bid Market Maker identifier of the Market Maker that had the FINRA Best Bid (FBBO)")
omi_siac_cqs_snapshot_cta_v3_1.fields.finra_best_bid_price = ProtoField.new("Finra Best Bid Price", "siac.cqs.snapshot.cta.v3.1.finrabestbidprice", ftypes.DOUBLE, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Bid Price that is the FINRA Best Bid (FBBO)")
omi_siac_cqs_snapshot_cta_v3_1.fields.finra_best_bid_quote_condition = ProtoField.new("Finra Best Bid Quote Condition", "siac.cqs.snapshot.cta.v3.1.finrabestbidquotecondition", ftypes.STRING, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Bid Quote Condition associated with the FINRA Best Bid Price that had the FINRA Best Bid (FBBO)")
omi_siac_cqs_snapshot_cta_v3_1.fields.finra_best_bid_size = ProtoField.new("Finra Best Bid Size", "siac.cqs.snapshot.cta.v3.1.finrabestbidsize", ftypes.UINT32, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Bid Size associated with the FINRA Best Bid Price that had the FINRA Best Bid (FBBO)")
omi_siac_cqs_snapshot_cta_v3_1.fields.finra_best_offer_market_maker_id = ProtoField.new("Finra Best Offer Market Maker Id", "siac.cqs.snapshot.cta.v3.1.finrabestoffermarketmakerid", ftypes.STRING, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Offer Market Maker identifier of the Market Maker that had the FINRA Best Offer (FBBO)")
omi_siac_cqs_snapshot_cta_v3_1.fields.finra_best_offer_price = ProtoField.new("Finra Best Offer Price", "siac.cqs.snapshot.cta.v3.1.finrabestofferprice", ftypes.DOUBLE, nil, nil, nil, "Contains the FINRA ADF provided Best FINRA Offer Price that is the FINRA Best Offer (FBBO)")
omi_siac_cqs_snapshot_cta_v3_1.fields.finra_best_offer_quote_condition = ProtoField.new("Finra Best Offer Quote Condition", "siac.cqs.snapshot.cta.v3.1.finrabestofferquotecondition", ftypes.STRING, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Offer Quote Condition associated with the Best FINRA Offer Price that had the FINRA Best Offer (FBBO)")
omi_siac_cqs_snapshot_cta_v3_1.fields.finra_best_offer_size = ProtoField.new("Finra Best Offer Size", "siac.cqs.snapshot.cta.v3.1.finrabestoffersize", ftypes.UINT32, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Offer Size associated with the FINRA Best Offer Price that had the FINRA Best Offer (FBBO)")
omi_siac_cqs_snapshot_cta_v3_1.fields.halt_reason = ProtoField.new("Halt Reason", "siac.cqs.snapshot.cta.v3.1.haltreason", ftypes.STRING, nil, nil, nil, "Denotes the reason for the Trading Halt")
omi_siac_cqs_snapshot_cta_v3_1.fields.high_indication_price = ProtoField.new("High Indication Price", "siac.cqs.snapshot.cta.v3.1.highindicationprice", ftypes.DOUBLE, nil, nil, nil, "Represents an approximation of what the high end Offer price of a security's trading range may be, used for Trading Range Indication or Price Indication following a Trading Halt")
omi_siac_cqs_snapshot_cta_v3_1.fields.instrument_type = ProtoField.new("Instrument Type", "siac.cqs.snapshot.cta.v3.1.instrumenttype", ftypes.STRING, nil, nil, nil, "Identifies the instrument type relevant to the quote")
omi_siac_cqs_snapshot_cta_v3_1.fields.ipo = ProtoField.new("Ipo", "siac.cqs.snapshot.cta.v3.1.ipo", ftypes.STRING, nil, nil, nil, "Identifies whether the security symbol is an IPO")
omi_siac_cqs_snapshot_cta_v3_1.fields.lastseqnum = ProtoField.new("Lastseqnum", "siac.cqs.snapshot.cta.v3.1.lastseqnum", ftypes.UINT32, nil, nil, nil, "It indicates the as-of Message Sequence Number for the Symbol published on the Production Output line")
omi_siac_cqs_snapshot_cta_v3_1.fields.limit_up_limit_down_luld_indicator = ProtoField.new("Limit Up Limit Down Luld Indicator", "siac.cqs.snapshot.cta.v3.1.limituplimitdownluldindicator", ftypes.STRING, nil, nil, nil, "Indicates the effect the Quote has on the Limit Up-Limit Down Price Band range")
omi_siac_cqs_snapshot_cta_v3_1.fields.low_indication_price = ProtoField.new("Low Indication Price", "siac.cqs.snapshot.cta.v3.1.lowindicationprice", ftypes.DOUBLE, nil, nil, nil, "Represents an approximation of what the low end Bid price of a security's trading range may be, used for Trading Range Indication or Price Indication following a Trading Halt")
omi_siac_cqs_snapshot_cta_v3_1.fields.lower_limit_price_band = ProtoField.new("Lower Limit Price Band", "siac.cqs.snapshot.cta.v3.1.lowerlimitpriceband", ftypes.DOUBLE, nil, nil, nil, "Represents the lower price band value for a security, set to zero when Price Bands are not in effect")
omi_siac_cqs_snapshot_cta_v3_1.fields.luld_leverage_ratio = ProtoField.new("Luld Leverage Ratio", "siac.cqs.snapshot.cta.v3.1.luldleverageratio", ftypes.DOUBLE, nil, nil, nil, "Represents the Leverage ratio associated with the LULD Tier of the security symbol")
omi_siac_cqs_snapshot_cta_v3_1.fields.luld_tier = ProtoField.new("Luld Tier", "siac.cqs.snapshot.cta.v3.1.luldtier", ftypes.STRING, nil, nil, nil, "Identifies the Limit Up Limit Down tier of the security symbol")
omi_siac_cqs_snapshot_cta_v3_1.fields.market_condition = ProtoField.new("Market Condition", "siac.cqs.snapshot.cta.v3.1.marketcondition", ftypes.STRING, nil, nil, nil, "Identifies the market condition of a quote for a security")
omi_siac_cqs_snapshot_cta_v3_1.fields.message_category = ProtoField.new("Message Category", "siac.cqs.snapshot.cta.v3.1.messagecategory", ftypes.STRING, nil, nil, nil, "Identifies the type of category and message")
omi_siac_cqs_snapshot_cta_v3_1.fields.message_length = ProtoField.new("Message Length", "siac.cqs.snapshot.cta.v3.1.messagelength", ftypes.UINT16, nil, nil, nil, "The total length of the message in bytes")
omi_siac_cqs_snapshot_cta_v3_1.fields.messages_in_block = ProtoField.new("Messages In Block", "siac.cqs.snapshot.cta.v3.1.messagesinblock", ftypes.UINT8, nil, nil, nil, "The Number Of Messages Contained In The Block Data Of The Transmission Block")
omi_siac_cqs_snapshot_cta_v3_1.fields.minimum_price_increment_indicator = ProtoField.new("Minimum Price Increment Indicator", "siac.cqs.snapshot.cta.v3.1.minimumpriceincrementindicator", ftypes.STRING, nil, nil, nil, "Identifies the applicable tick size for a symbol")
omi_siac_cqs_snapshot_cta_v3_1.fields.mwcb_level_1 = ProtoField.new("Mwcb Level 1", "siac.cqs.snapshot.cta.v3.1.mwcblevel1", ftypes.DOUBLE, nil, nil, nil, "Identifies the daily established drop level value, Level 1 = 7% of Previous Close S&P 500 Value")
omi_siac_cqs_snapshot_cta_v3_1.fields.mwcb_level_2 = ProtoField.new("Mwcb Level 2", "siac.cqs.snapshot.cta.v3.1.mwcblevel2", ftypes.DOUBLE, nil, nil, nil, "Identifies the daily established drop level value, Level 2 = 13% of Previous Close S&P 500 Value")
omi_siac_cqs_snapshot_cta_v3_1.fields.mwcb_level_3 = ProtoField.new("Mwcb Level 3", "siac.cqs.snapshot.cta.v3.1.mwcblevel3", ftypes.DOUBLE, nil, nil, nil, "Identifies the daily established drop level value, Level 3 = 20% of Previous Close S&P 500 Value")
omi_siac_cqs_snapshot_cta_v3_1.fields.nanoseconds = ProtoField.new("Nanoseconds", "siac.cqs.snapshot.cta.v3.1.nanoseconds", ftypes.UINT32, nil, nil, nil, "The Nanosecond Portion Of The Time Currently Rounded To The Nearest Microsecond")
omi_siac_cqs_snapshot_cta_v3_1.fields.national_bbo_luld_indicator = ProtoField.new("National Bbo Luld Indicator", "siac.cqs.snapshot.cta.v3.1.nationalbboluldindicator", ftypes.STRING, nil, nil, nil, "Indicates the effect that the Limit Up-Limit Down Price Band changes have on the National Best Bid and National Best Offer")
omi_siac_cqs_snapshot_cta_v3_1.fields.national_best_bid_participant_id = ProtoField.new("National Best Bid Participant Id", "siac.cqs.snapshot.cta.v3.1.nationalbestbidparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant that submitted the Best Round Lot Bid on a consolidated basis")
omi_siac_cqs_snapshot_cta_v3_1.fields.national_best_bid_price = ProtoField.new("National Best Bid Price", "siac.cqs.snapshot.cta.v3.1.nationalbestbidprice", ftypes.DOUBLE, nil, nil, nil, "Represents the Best Bid Price on a consolidated basis")
omi_siac_cqs_snapshot_cta_v3_1.fields.national_best_bid_quote_condition = ProtoField.new("National Best Bid Quote Condition", "siac.cqs.snapshot.cta.v3.1.nationalbestbidquotecondition", ftypes.STRING, nil, nil, nil, "Identifies the Quote Condition associated with the Best Bid Price on a consolidated basis")
omi_siac_cqs_snapshot_cta_v3_1.fields.national_best_bid_size = ProtoField.new("National Best Bid Size", "siac.cqs.snapshot.cta.v3.1.nationalbestbidsize", ftypes.UINT32, nil, nil, nil, "Represents the Best Bid Size associated with the Best Bid Price on a consolidated basis")
omi_siac_cqs_snapshot_cta_v3_1.fields.national_best_offer_participant_id = ProtoField.new("National Best Offer Participant Id", "siac.cqs.snapshot.cta.v3.1.nationalbestofferparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant that submitted the Best Round Lot Offer on a consolidated basis")
omi_siac_cqs_snapshot_cta_v3_1.fields.national_best_offer_price = ProtoField.new("National Best Offer Price", "siac.cqs.snapshot.cta.v3.1.nationalbestofferprice", ftypes.DOUBLE, nil, nil, nil, "Represents the Best Offer Price on a consolidated basis")
omi_siac_cqs_snapshot_cta_v3_1.fields.national_best_offer_quote_condition = ProtoField.new("National Best Offer Quote Condition", "siac.cqs.snapshot.cta.v3.1.nationalbestofferquotecondition", ftypes.STRING, nil, nil, nil, "Identifies the Quote Condition associated with the Best Offer Price on a consolidated basis")
omi_siac_cqs_snapshot_cta_v3_1.fields.national_best_offer_size = ProtoField.new("National Best Offer Size", "siac.cqs.snapshot.cta.v3.1.nationalbestoffersize", ftypes.UINT32, nil, nil, nil, "Represents the Best Offer Size associated with the Best Offer Price on a consolidated basis")
omi_siac_cqs_snapshot_cta_v3_1.fields.number_of_extensions = ProtoField.new("Number Of Extensions", "siac.cqs.snapshot.cta.v3.1.numberofextensions", ftypes.UINT8, nil, nil, nil, "Identifies the number of manual or automatic extensions the applicable auction has received")
omi_siac_cqs_snapshot_cta_v3_1.fields.odd_lot_best_bid_participant_id = ProtoField.new("Odd Lot Best Bid Participant Id", "siac.cqs.snapshot.cta.v3.1.oddlotbestbidparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant that submitted the Best Odd Lot Bid on a consolidated basis")
omi_siac_cqs_snapshot_cta_v3_1.fields.odd_lot_best_bid_quote_price = ProtoField.new("Odd Lot Best Bid Quote Price", "siac.cqs.snapshot.cta.v3.1.oddlotbestbidquoteprice", ftypes.DOUBLE, nil, nil, nil, "Represents the Best Odd Lot Bid Price on a consolidated basis")
omi_siac_cqs_snapshot_cta_v3_1.fields.odd_lot_best_bid_quote_size = ProtoField.new("Odd Lot Best Bid Quote Size", "siac.cqs.snapshot.cta.v3.1.oddlotbestbidquotesize", ftypes.UINT8, nil, nil, nil, "Represents the Best Odd Lot Bid Size associated with the Best Bid Price on a consolidated basis")
omi_siac_cqs_snapshot_cta_v3_1.fields.odd_lot_best_offer_participant_id = ProtoField.new("Odd Lot Best Offer Participant Id", "siac.cqs.snapshot.cta.v3.1.oddlotbestofferparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant that submitted the Best Odd Lot Offer on a consolidated basis")
omi_siac_cqs_snapshot_cta_v3_1.fields.odd_lot_best_offer_quote_price = ProtoField.new("Odd Lot Best Offer Quote Price", "siac.cqs.snapshot.cta.v3.1.oddlotbestofferquoteprice", ftypes.DOUBLE, nil, nil, nil, "Represents the Best Odd Lot Offer Price on a consolidated basis")
omi_siac_cqs_snapshot_cta_v3_1.fields.odd_lot_best_offer_quote_size = ProtoField.new("Odd Lot Best Offer Quote Size", "siac.cqs.snapshot.cta.v3.1.oddlotbestofferquotesize", ftypes.UINT8, nil, nil, nil, "Represents the Best Odd Lot Offer Size associated with the Best Offer Price on a consolidated basis")
omi_siac_cqs_snapshot_cta_v3_1.fields.odd_lot_finra_best_bid_market_maker_id = ProtoField.new("Odd Lot Finra Best Bid Market Maker Id", "siac.cqs.snapshot.cta.v3.1.oddlotfinrabestbidmarketmakerid", ftypes.STRING, nil, nil, nil, "Contains the identifier of the FINRA ADF Market Maker that had the FINRA Best Odd Lot Bid")
omi_siac_cqs_snapshot_cta_v3_1.fields.odd_lot_finra_best_offer_market_maker_id = ProtoField.new("Odd Lot Finra Best Offer Market Maker Id", "siac.cqs.snapshot.cta.v3.1.oddlotfinrabestoffermarketmakerid", ftypes.STRING, nil, nil, nil, "Contains the identifier of the FINRA ADF Market Maker that had the FINRA Best Odd Lot Offer")
omi_siac_cqs_snapshot_cta_v3_1.fields.participant_id = ProtoField.new("Participant Id", "siac.cqs.snapshot.cta.v3.1.participantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant or Processor that generated the message")
omi_siac_cqs_snapshot_cta_v3_1.fields.primary_listing_market_participant_id = ProtoField.new("Primary Listing Market Participant Id", "siac.cqs.snapshot.cta.v3.1.primarylistingmarketparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Primary Listing Market for a security")
omi_siac_cqs_snapshot_cta_v3_1.fields.primary_listing_market_previous_closing_price = ProtoField.new("Primary Listing Market Previous Closing Price", "siac.cqs.snapshot.cta.v3.1.primarylistingmarketpreviousclosingprice", ftypes.DOUBLE)
omi_siac_cqs_snapshot_cta_v3_1.fields.prior_security_symbol = ProtoField.new("Prior Security Symbol", "siac.cqs.snapshot.cta.v3.1.priorsecuritysymbol", ftypes.STRING, nil, nil, nil, "Contains the prior security symbol, left justified, space filled")
omi_siac_cqs_snapshot_cta_v3_1.fields.quote_condition = ProtoField.new("Quote Condition", "siac.cqs.snapshot.cta.v3.1.quotecondition", ftypes.STRING, nil, nil, nil, "Denotes a particular condition applicable to the quote, used to determine whether a quote qualifies for the Best Bid and Best Offer calculation")
omi_siac_cqs_snapshot_cta_v3_1.fields.reserved = ProtoField.new("Reserved", "siac.cqs.snapshot.cta.v3.1.reserved", ftypes.BYTES, nil, nil, nil, "Space-filled, reserved for future use")
omi_siac_cqs_snapshot_cta_v3_1.fields.reserved_128 = ProtoField.new("Reserved 128", "siac.cqs.snapshot.cta.v3.1.reserved128", ftypes.BYTES, nil, nil, nil, "Space-filled, reserved for future use")
omi_siac_cqs_snapshot_cta_v3_1.fields.reserved_3 = ProtoField.new("Reserved 3", "siac.cqs.snapshot.cta.v3.1.reserved3", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_siac_cqs_snapshot_cta_v3_1.fields.retail_interest_indicator = ProtoField.new("Retail Interest Indicator", "siac.cqs.snapshot.cta.v3.1.retailinterestindicator", ftypes.STRING, nil, nil, nil, "Indicates Retail Price Improvement (RPI) interest priced better than the Protected Best Bid or Offer (PBBO) by a minimum of $0.001")
omi_siac_cqs_snapshot_cta_v3_1.fields.round_lot_bid_price = ProtoField.new("Round Lot Bid Price", "siac.cqs.snapshot.cta.v3.1.roundlotbidprice", ftypes.DOUBLE, nil, nil, nil, "Represents the highest protected bid price for a Participant at a particular time for a security")
omi_siac_cqs_snapshot_cta_v3_1.fields.round_lot_bid_size = ProtoField.new("Round Lot Bid Size", "siac.cqs.snapshot.cta.v3.1.roundlotbidsize", ftypes.UINT32, nil, nil, nil, "Integer has a maximum size of 4,294,967,295")
omi_siac_cqs_snapshot_cta_v3_1.fields.round_lot_offer_price = ProtoField.new("Round Lot Offer Price", "siac.cqs.snapshot.cta.v3.1.roundlotofferprice", ftypes.DOUBLE, nil, nil, nil, "Represents the lowest protected offer price for a Participant at a particular time for a security")
omi_siac_cqs_snapshot_cta_v3_1.fields.round_lot_offer_size = ProtoField.new("Round Lot Offer Size", "siac.cqs.snapshot.cta.v3.1.roundlotoffersize", ftypes.UINT32, nil, nil, nil, "Identifies the number of shares for a symbol rounded down to the nearest multiple of its Round Lot Size")
omi_siac_cqs_snapshot_cta_v3_1.fields.round_lot_size = ProtoField.new("Round Lot Size", "siac.cqs.snapshot.cta.v3.1.roundlotsize", ftypes.UINT16, nil, nil, nil, "Round-lot size for a symbol can consist of 1, 10, 40 or 100 shares")
omi_siac_cqs_snapshot_cta_v3_1.fields.second_reserved = ProtoField.new("Second Reserved", "siac.cqs.snapshot.cta.v3.1.secondreserved", ftypes.BYTES, nil, nil, nil, "Space-filled, reserved for future use")
omi_siac_cqs_snapshot_cta_v3_1.fields.seconds_utc = ProtoField.new("Seconds", "siac.cqs.snapshot.cta.v3.1.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Contains The Number Seconds From Epoch 111970000000 Utc")
omi_siac_cqs_snapshot_cta_v3_1.fields.seconds = ProtoField.new("Seconds", "siac.cqs.snapshot.cta.v3.1.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Contains The Number Seconds From Epoch 111970000000 Utc")
omi_siac_cqs_snapshot_cta_v3_1.fields.security_symbol = ProtoField.new("Security Symbol", "siac.cqs.snapshot.cta.v3.1.securitysymbol", ftypes.STRING, nil, nil, nil, "Contains the security symbol, left justified, space filled")
omi_siac_cqs_snapshot_cta_v3_1.fields.settlement_condition = ProtoField.new("Settlement Condition", "siac.cqs.snapshot.cta.v3.1.settlementcondition", ftypes.STRING, nil, nil, nil, "Identifies the settlement condition for a security")
omi_siac_cqs_snapshot_cta_v3_1.fields.short_sale_restriction_indicator = ProtoField.new("Short Sale Restriction Indicator", "siac.cqs.snapshot.cta.v3.1.shortsalerestrictionindicator", ftypes.STRING, nil, nil, nil, "Identifies whether a Short Sale Restriction is in effect")
omi_siac_cqs_snapshot_cta_v3_1.fields.sip_block_timestamp_utc = ProtoField.new("Sip Block Timestamp", "siac.cqs.snapshot.cta.v3.1.sipblocktimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Cqs packet timestamp")
omi_siac_cqs_snapshot_cta_v3_1.fields.sip_block_timestamp = ProtoField.new("Sip Block Timestamp", "siac.cqs.snapshot.cta.v3.1.sipblocktimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Cqs packet timestamp")
omi_siac_cqs_snapshot_cta_v3_1.fields.snapshot_message = ProtoField.new("Snapshot Message", "siac.cqs.snapshot.cta.v3.1.snapshotmessage", ftypes.STRING, nil, nil, nil, "Snapshot Messages")
omi_siac_cqs_snapshot_cta_v3_1.fields.snapshot_message_type = ProtoField.new("Snapshot Message Type", "siac.cqs.snapshot.cta.v3.1.snapshotmessagetype", ftypes.STRING)
omi_siac_cqs_snapshot_cta_v3_1.fields.test = ProtoField.new("Test", "siac.cqs.snapshot.cta.v3.1.test", ftypes.STRING, nil, nil, nil, "Identifies whether the security symbol is a test symbol")
omi_siac_cqs_snapshot_cta_v3_1.fields.totpubseqrollover = ProtoField.new("Totpubseqrollover", "siac.cqs.snapshot.cta.v3.1.totpubseqrollover", ftypes.UINT8, nil, nil, nil, "Indicates the number of times the sequence number has previously rolled over for the Real-Time Output line on which the symbol resides")
omi_siac_cqs_snapshot_cta_v3_1.fields.upper_limit_price_band = ProtoField.new("Upper Limit Price Band", "siac.cqs.snapshot.cta.v3.1.upperlimitpriceband", ftypes.DOUBLE, nil, nil, nil, "Represents the upper price band value for a security, set to zero when Price Bands are not in effect")
omi_siac_cqs_snapshot_cta_v3_1.fields.version = ProtoField.new("Version", "siac.cqs.snapshot.cta.v3.1.version", ftypes.UINT8, nil, nil, nil, "Designates The Cqs Binary Version")

-- Siac Cqs Snapshot Cta 3.1 Framing
omi_siac_cqs_snapshot_cta_v3_1.fields.block_header = ProtoField.new("Block Header", "siac.cqs.snapshot.cta.v3.1.blockheader", ftypes.STRING, nil, nil, nil, "Cqs Snapshot packet header")
omi_siac_cqs_snapshot_cta_v3_1.fields.message = ProtoField.new("Message", "siac.cqs.snapshot.cta.v3.1.message", ftypes.STRING, nil, nil, nil, "Repeating message block")
omi_siac_cqs_snapshot_cta_v3_1.fields.packet = ProtoField.new("Packet", "siac.cqs.snapshot.cta.v3.1.packet", ftypes.STRING, nil, nil, nil, "Cqs Udp Packet")

-- Siac Cqs Snapshot 3.1 Application Messages
omi_siac_cqs_snapshot_cta_v3_1.fields.consolidated_snapshot_message_a = ProtoField.new("Consolidated Snapshot Message A", "siac.cqs.snapshot.cta.v3.1.consolidatedsnapshotmessagea", ftypes.STRING, nil, nil, nil, "SIP generated message reporting latest LULD price bands, auction information, NBBO, BOLO and other per-symbol data at the time Snapshot is generated")
omi_siac_cqs_snapshot_cta_v3_1.fields.consolidated_snapshot_message_c = ProtoField.new("Consolidated Snapshot Message C", "siac.cqs.snapshot.cta.v3.1.consolidatedsnapshotmessagec", ftypes.STRING, nil, nil, nil, "SIP generated message reporting latest LULD price bands, auction information, NBBO, and other per-symbol data at the time Snapshot is generated")
omi_siac_cqs_snapshot_cta_v3_1.fields.finra_snapshot_message = ProtoField.new("Finra Snapshot Message", "siac.cqs.snapshot.cta.v3.1.finrasnapshotmessage", ftypes.STRING, nil, nil, nil, "SIP generated message reporting FINRA Best Bid and Offer (FBBO)")
omi_siac_cqs_snapshot_cta_v3_1.fields.line_integrity_message = ProtoField.new("Line Integrity Message", "siac.cqs.snapshot.cta.v3.1.lineintegritymessage", ftypes.STRING, nil, nil, nil, "Sent to verify continued integrity of multicast transmission")
omi_siac_cqs_snapshot_cta_v3_1.fields.market_wide_circuit_breaker_decline_level_status_snapshot_message = ProtoField.new("Market Wide Circuit Breaker Decline Level Status Snapshot Message", "siac.cqs.snapshot.cta.v3.1.marketwidecircuitbreakerdeclinelevelstatussnapshotmessage", ftypes.STRING, nil, nil, nil, "Reports the calculated Level 1, Level 2 and Level 3 threshold values for the current trading day necessary to trigger a circuit breaker")
omi_siac_cqs_snapshot_cta_v3_1.fields.odd_lot_quote_snapshot_message = ProtoField.new("Odd Lot Quote Snapshot Message", "siac.cqs.snapshot.cta.v3.1.oddlotquotesnapshotmessage", ftypes.STRING, nil, nil, nil, "Reports Odd Lot quotes for each Participant via repeating Odd Lot Quote Appendages, all bids first followed by all offers")
omi_siac_cqs_snapshot_cta_v3_1.fields.participant_snapshot_message = ProtoField.new("Participant Snapshot Message", "siac.cqs.snapshot.cta.v3.1.participantsnapshotmessage", ftypes.STRING, nil, nil, nil, "SIP generated message reporting latest participant quote, LULD indicator, price and trading range indications, and halt reason per symbol")
omi_siac_cqs_snapshot_cta_v3_1.fields.symbol_reference_data_message = ProtoField.new("Symbol Reference Data Message", "siac.cqs.snapshot.cta.v3.1.symbolreferencedatamessage", ftypes.STRING, nil, nil, nil, "Contains the latest symbol configuration details at the time Snapshot is generated")

-- Siac Cqs Snapshot Cta 3.1 Generated Fields
omi_siac_cqs_snapshot_cta_v3_1.fields.message_index = ProtoField.new("Message Index", "siac.cqs.snapshot.cta.v3.1.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_siac_cqs_snapshot_cta_v3_1.experts.undecoded = ProtoExpert.new("siac.cqs.snapshot.cta.v3.1.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_siac_cqs_snapshot_cta_v3_1.experts.trailing_bytes = ProtoExpert.new("siac.cqs.snapshot.cta.v3.1.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_siac_cqs_snapshot_cta_v3_1.experts.block_checksum_incorrect = ProtoExpert.new("siac.cqs.snapshot.cta.v3.1.blockchecksumincorrect", "Block Checksum incorrect: not the checksum of the bytes it covers", expert.group.CHECKSUM, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Siac Cqs Snapshot Cta 3.1 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
siac_cqs_snapshot_cta_v3_1.timestamp_format = 3

-- Checksums are verified only where the reader asks
siac_cqs_snapshot_cta_v3_1.verify_checksums = false


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Siac Cqs Snapshot Cta 3.1 Element Dissection Options
show.headers = true
show.application_messages = true
show.structs = true
show.padding = false
show.indexes = true

-- Register Siac Cqs Snapshot Cta 3.1 Show Options
omi_siac_cqs_snapshot_cta_v3_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_siac_cqs_snapshot_cta_v3_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_siac_cqs_snapshot_cta_v3_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_siac_cqs_snapshot_cta_v3_1.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_siac_cqs_snapshot_cta_v3_1.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_siac_cqs_snapshot_cta_v3_1.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

omi_siac_cqs_snapshot_cta_v3_1.prefs.verify_checksums = Pref.bool("Verify Checksums", false, "Compute each checksum the protocol carries and compare it with the one sent. Off by default: a capture taken on the sending host often holds checksums filled in after it was captured")

-- Handle changed preferences
function omi_siac_cqs_snapshot_cta_v3_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_siac_cqs_snapshot_cta_v3_1.prefs.show_application_messages then
    show.application_messages = omi_siac_cqs_snapshot_cta_v3_1.prefs.show_application_messages
  end
  if show.headers ~= omi_siac_cqs_snapshot_cta_v3_1.prefs.show_headers then
    show.headers = omi_siac_cqs_snapshot_cta_v3_1.prefs.show_headers
  end
  if show.padding ~= omi_siac_cqs_snapshot_cta_v3_1.prefs.show_padding then
    show.padding = omi_siac_cqs_snapshot_cta_v3_1.prefs.show_padding
  end
  if show.structs ~= omi_siac_cqs_snapshot_cta_v3_1.prefs.show_structs then
    show.structs = omi_siac_cqs_snapshot_cta_v3_1.prefs.show_structs
  end
  if show.indexes ~= omi_siac_cqs_snapshot_cta_v3_1.prefs.show_indexes then
    show.indexes = omi_siac_cqs_snapshot_cta_v3_1.prefs.show_indexes
  end
  if siac_cqs_snapshot_cta_v3_1.timestamp_format ~= omi_siac_cqs_snapshot_cta_v3_1.prefs.timestamp_format then
    siac_cqs_snapshot_cta_v3_1.timestamp_format = omi_siac_cqs_snapshot_cta_v3_1.prefs.timestamp_format
  end
  if siac_cqs_snapshot_cta_v3_1.verify_checksums ~= omi_siac_cqs_snapshot_cta_v3_1.prefs.verify_checksums then
    siac_cqs_snapshot_cta_v3_1.verify_checksums = omi_siac_cqs_snapshot_cta_v3_1.prefs.verify_checksums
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
-- Siac Cqs Snapshot Cta 3.1 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction Collar Lower Threshold Price: Represents the latest lower threshold price of the Auction
-- Collar

siac_cqs_snapshot_cta_v3_1.auction_collar_lower_threshold_price = {}

-- Size: Auction Collar Lower Threshold Price
siac_cqs_snapshot_cta_v3_1.auction_collar_lower_threshold_price.size = 8

-- Parse: Auction Collar Lower Threshold Price
siac_cqs_snapshot_cta_v3_1.auction_collar_lower_threshold_price.parse = TvbRange.uint64

-- Display: Auction Collar Lower Threshold Price
siac_cqs_snapshot_cta_v3_1.auction_collar_lower_threshold_price.display = function(value)
  return "Auction Collar Lower Threshold Price: "..value
end

-- Translate: Auction Collar Lower Threshold Price
siac_cqs_snapshot_cta_v3_1.auction_collar_lower_threshold_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Lower Threshold Price
siac_cqs_snapshot_cta_v3_1.auction_collar_lower_threshold_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.auction_collar_lower_threshold_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.auction_collar_lower_threshold_price.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.auction_collar_lower_threshold_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.auction_collar_lower_threshold_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.auction_collar_lower_threshold_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Reference Price: The Auction Collar Reference Price represents the price used by
-- the exchange to establish the Auction Collar

siac_cqs_snapshot_cta_v3_1.auction_collar_reference_price = {}

-- Size: Auction Collar Reference Price
siac_cqs_snapshot_cta_v3_1.auction_collar_reference_price.size = 8

-- Parse: Auction Collar Reference Price
siac_cqs_snapshot_cta_v3_1.auction_collar_reference_price.parse = TvbRange.uint64

-- Display: Auction Collar Reference Price
siac_cqs_snapshot_cta_v3_1.auction_collar_reference_price.display = function(value)
  return "Auction Collar Reference Price: "..value
end

-- Translate: Auction Collar Reference Price
siac_cqs_snapshot_cta_v3_1.auction_collar_reference_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Reference Price
siac_cqs_snapshot_cta_v3_1.auction_collar_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.auction_collar_reference_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.auction_collar_reference_price.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.auction_collar_reference_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.auction_collar_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.auction_collar_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Upper Threshold Price: Represents the latest upper threshold price of the Auction
-- Collar

siac_cqs_snapshot_cta_v3_1.auction_collar_upper_threshold_price = {}

-- Size: Auction Collar Upper Threshold Price
siac_cqs_snapshot_cta_v3_1.auction_collar_upper_threshold_price.size = 8

-- Parse: Auction Collar Upper Threshold Price
siac_cqs_snapshot_cta_v3_1.auction_collar_upper_threshold_price.parse = TvbRange.uint64

-- Display: Auction Collar Upper Threshold Price
siac_cqs_snapshot_cta_v3_1.auction_collar_upper_threshold_price.display = function(value)
  return "Auction Collar Upper Threshold Price: "..value
end

-- Translate: Auction Collar Upper Threshold Price
siac_cqs_snapshot_cta_v3_1.auction_collar_upper_threshold_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Upper Threshold Price
siac_cqs_snapshot_cta_v3_1.auction_collar_upper_threshold_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.auction_collar_upper_threshold_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.auction_collar_upper_threshold_price.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.auction_collar_upper_threshold_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.auction_collar_upper_threshold_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.auction_collar_upper_threshold_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Checksum: Lower 16 Bits Of The 32 Bit Sum Of All Bytes In The Block Excluding The Block
-- Checksum Field

siac_cqs_snapshot_cta_v3_1.block_checksum = {}

-- Size: Block Checksum
siac_cqs_snapshot_cta_v3_1.block_checksum.size = 2

-- Parse: Block Checksum
siac_cqs_snapshot_cta_v3_1.block_checksum.parse = TvbRange.uint

-- Display: Block Checksum
siac_cqs_snapshot_cta_v3_1.block_checksum.display = function(value)
  return "Block Checksum: "..value
end

-- Dissect: Block Checksum
siac_cqs_snapshot_cta_v3_1.block_checksum.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.block_checksum.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.block_checksum.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.block_checksum.display(value, buffer, offset, packet, parent)

  local item = tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.block_checksum, range, value, display)

  -- Verified only where the reader asks: the sum of the bytes covered, its own left out
  if siac_cqs_snapshot_cta_v3_1.verify_checksums then
    local start = offset - 22
    local computed = checksum_sum(buffer(start, buffer:len() - start), offset - start, length, 65536)

    if computed == nil then
      tree.append_text(item, " [unverified]")
    elseif computed == value then
      tree.append_text(item, " [correct]")
    else
      tree.append_text(item, " [incorrect, should be "..computed.."]")
      item:add_proto_expert_info(omi_siac_cqs_snapshot_cta_v3_1.experts.block_checksum_incorrect, "Block Checksum incorrect: "..value..", should be "..computed)
    end
  else
    tree.append_text(item, " [unverified]")
  end

  return offset + length, value
end

-- ***********************************************************************
-- Block Pad Byte

siac_cqs_snapshot_cta_v3_1.block_pad_byte = {}

-- Size: Block Pad Byte
siac_cqs_snapshot_cta_v3_1.block_pad_byte.size = 1

-- Parse: Block Pad Byte
siac_cqs_snapshot_cta_v3_1.block_pad_byte.parse = TvbRange.uint

-- Display: Block Pad Byte
siac_cqs_snapshot_cta_v3_1.block_pad_byte.display = function(value)
  return "Block Pad Byte: "..value
end

-- Dissect: Block Pad Byte
siac_cqs_snapshot_cta_v3_1.block_pad_byte.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.block_pad_byte.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.block_pad_byte.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.block_pad_byte.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.block_pad_byte, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Sequence Number: Packet Sequence Number

siac_cqs_snapshot_cta_v3_1.block_sequence_number = {}

-- Size: Block Sequence Number
siac_cqs_snapshot_cta_v3_1.block_sequence_number.size = 4

-- Parse: Block Sequence Number
siac_cqs_snapshot_cta_v3_1.block_sequence_number.parse = TvbRange.uint

-- Display: Block Sequence Number
siac_cqs_snapshot_cta_v3_1.block_sequence_number.display = function(value)
  return "Block Sequence Number: "..value
end

-- Dissect: Block Sequence Number
siac_cqs_snapshot_cta_v3_1.block_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.block_sequence_number.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.block_sequence_number.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.block_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.block_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Size: Size In Bytes Of Entire Transmission Block

siac_cqs_snapshot_cta_v3_1.block_size = {}

-- Size: Block Size
siac_cqs_snapshot_cta_v3_1.block_size.size = 2

-- Parse: Block Size
siac_cqs_snapshot_cta_v3_1.block_size.parse = TvbRange.uint

-- Display: Block Size
siac_cqs_snapshot_cta_v3_1.block_size.display = function(value)
  return "Block Size: "..value
end

-- Dissect: Block Size
siac_cqs_snapshot_cta_v3_1.block_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.block_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.block_size.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.block_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.block_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Consolidated Closing Price

siac_cqs_snapshot_cta_v3_1.consolidated_closing_price = {}

-- Size: Consolidated Closing Price
siac_cqs_snapshot_cta_v3_1.consolidated_closing_price.size = 8

-- Parse: Consolidated Closing Price
siac_cqs_snapshot_cta_v3_1.consolidated_closing_price.parse = TvbRange.uint64

-- Display: Consolidated Closing Price
siac_cqs_snapshot_cta_v3_1.consolidated_closing_price.display = function(value)
  return "Consolidated Closing Price: "..value
end

-- Translate: Consolidated Closing Price
siac_cqs_snapshot_cta_v3_1.consolidated_closing_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Consolidated Closing Price
siac_cqs_snapshot_cta_v3_1.consolidated_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.consolidated_closing_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.consolidated_closing_price.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.consolidated_closing_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.consolidated_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.consolidated_closing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Count Of Odd Lot Bid Appendages: Identifies the number of odd lot bid appendages, populated
-- before any odd lot offer appendage

siac_cqs_snapshot_cta_v3_1.count_of_odd_lot_bid_appendages = {}

-- Size: Count Of Odd Lot Bid Appendages
siac_cqs_snapshot_cta_v3_1.count_of_odd_lot_bid_appendages.size = 1

-- Parse: Count Of Odd Lot Bid Appendages
siac_cqs_snapshot_cta_v3_1.count_of_odd_lot_bid_appendages.parse = TvbRange.uint

-- Display: Count Of Odd Lot Bid Appendages
siac_cqs_snapshot_cta_v3_1.count_of_odd_lot_bid_appendages.display = function(value)
  return "Count Of Odd Lot Bid Appendages: "..value
end

-- Dissect: Count Of Odd Lot Bid Appendages
siac_cqs_snapshot_cta_v3_1.count_of_odd_lot_bid_appendages.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.count_of_odd_lot_bid_appendages.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.count_of_odd_lot_bid_appendages.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.count_of_odd_lot_bid_appendages.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.count_of_odd_lot_bid_appendages, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Count Of Odd Lot Offer Appendages: Identifies the number of odd lot offer appendages, populated
-- after any odd lot bid appendages

siac_cqs_snapshot_cta_v3_1.count_of_odd_lot_offer_appendages = {}

-- Size: Count Of Odd Lot Offer Appendages
siac_cqs_snapshot_cta_v3_1.count_of_odd_lot_offer_appendages.size = 1

-- Parse: Count Of Odd Lot Offer Appendages
siac_cqs_snapshot_cta_v3_1.count_of_odd_lot_offer_appendages.parse = TvbRange.uint

-- Display: Count Of Odd Lot Offer Appendages
siac_cqs_snapshot_cta_v3_1.count_of_odd_lot_offer_appendages.display = function(value)
  return "Count Of Odd Lot Offer Appendages: "..value
end

-- Dissect: Count Of Odd Lot Offer Appendages
siac_cqs_snapshot_cta_v3_1.count_of_odd_lot_offer_appendages.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.count_of_odd_lot_offer_appendages.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.count_of_odd_lot_offer_appendages.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.count_of_odd_lot_offer_appendages.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.count_of_odd_lot_offer_appendages, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Deliveryflag: Used to identify all messages associated with a specific Snapshot request

siac_cqs_snapshot_cta_v3_1.deliveryflag = {}

-- Size: Deliveryflag
siac_cqs_snapshot_cta_v3_1.deliveryflag.size = 1

-- Parse: Deliveryflag
siac_cqs_snapshot_cta_v3_1.deliveryflag.parse = TvbRange.uint

-- Display: Deliveryflag
siac_cqs_snapshot_cta_v3_1.deliveryflag.labels = {
  [1] = "Deliveryflag: First Block (1)",
  [2] = "Deliveryflag: Intermediate Block (2)",
  [3] = "Deliveryflag: Last Block (3)",
  [4] = "Deliveryflag: Only One Block (4)",
}

siac_cqs_snapshot_cta_v3_1.deliveryflag.display = function(value)
  return siac_cqs_snapshot_cta_v3_1.deliveryflag.labels[value] or "Deliveryflag: Unknown("..value..")"
end

-- Dissect: Deliveryflag
siac_cqs_snapshot_cta_v3_1.deliveryflag.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.deliveryflag.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.deliveryflag.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.deliveryflag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.deliveryflag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Status Indicator: Identifies the financial status of the security

siac_cqs_snapshot_cta_v3_1.financial_status_indicator = {}

-- Size: Financial Status Indicator
siac_cqs_snapshot_cta_v3_1.financial_status_indicator.size = 1

-- Parse: Financial Status Indicator
siac_cqs_snapshot_cta_v3_1.financial_status_indicator.parse = TvbRange.string

-- Display: Financial Status Indicator
siac_cqs_snapshot_cta_v3_1.financial_status_indicator.labels = {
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

siac_cqs_snapshot_cta_v3_1.financial_status_indicator.display = function(value)
  return siac_cqs_snapshot_cta_v3_1.financial_status_indicator.labels[value] or "Financial Status Indicator: Unknown("..value..")"
end

-- Dissect: Financial Status Indicator
siac_cqs_snapshot_cta_v3_1.financial_status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.financial_status_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.financial_status_indicator.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.financial_status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.financial_status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Bbo Luld Indicator: Indicates the effect that the Limit Up-Limit Down Price Bands have on
-- the FINRA Best Bid and FINRA Best Offer (FBBO)

siac_cqs_snapshot_cta_v3_1.finra_bbo_luld_indicator = {}

-- Size: Finra Bbo Luld Indicator
siac_cqs_snapshot_cta_v3_1.finra_bbo_luld_indicator.size = 1

-- Parse: Finra Bbo Luld Indicator
siac_cqs_snapshot_cta_v3_1.finra_bbo_luld_indicator.parse = TvbRange.string

-- Display: Finra Bbo Luld Indicator
siac_cqs_snapshot_cta_v3_1.finra_bbo_luld_indicator.display = function(value)
  if value == " " then
    return "Finra Bbo Luld Indicator: Limit Up Limit Down Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Finra Bbo Luld Indicator: Finra Best Bid Andor Finra Best Offer Are Executable (A)"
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
siac_cqs_snapshot_cta_v3_1.finra_bbo_luld_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.finra_bbo_luld_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.finra_bbo_luld_indicator.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.finra_bbo_luld_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.finra_bbo_luld_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Bid Market Maker Id: Contains the FINRA ADF provided FINRA Best Bid Market Maker
-- identifier of the Market Maker that had the FINRA Best Bid (FBBO)

siac_cqs_snapshot_cta_v3_1.finra_best_bid_market_maker_id = {}

-- Size: Finra Best Bid Market Maker Id
siac_cqs_snapshot_cta_v3_1.finra_best_bid_market_maker_id.size = 4

-- Display: Finra Best Bid Market Maker Id
siac_cqs_snapshot_cta_v3_1.finra_best_bid_market_maker_id.display = function(value)
  return "Finra Best Bid Market Maker Id: "..value
end

-- Dissect: Finra Best Bid Market Maker Id
siac_cqs_snapshot_cta_v3_1.finra_best_bid_market_maker_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.finra_best_bid_market_maker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_snapshot_cta_v3_1.finra_best_bid_market_maker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.finra_best_bid_market_maker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Bid Price: Contains the FINRA ADF provided FINRA Best Bid Price that is the FINRA Best
-- Bid (FBBO)

siac_cqs_snapshot_cta_v3_1.finra_best_bid_price = {}

-- Size: Finra Best Bid Price
siac_cqs_snapshot_cta_v3_1.finra_best_bid_price.size = 8

-- Parse: Finra Best Bid Price
siac_cqs_snapshot_cta_v3_1.finra_best_bid_price.parse = TvbRange.uint64

-- Display: Finra Best Bid Price
siac_cqs_snapshot_cta_v3_1.finra_best_bid_price.display = function(value)
  return "Finra Best Bid Price: "..value
end

-- Translate: Finra Best Bid Price
siac_cqs_snapshot_cta_v3_1.finra_best_bid_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Finra Best Bid Price
siac_cqs_snapshot_cta_v3_1.finra_best_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.finra_best_bid_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.finra_best_bid_price.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.finra_best_bid_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.finra_best_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.finra_best_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Bid Quote Condition: Contains the FINRA ADF provided FINRA Best Bid Quote Condition
-- associated with the FINRA Best Bid Price that had the FINRA Best Bid (FBBO)

siac_cqs_snapshot_cta_v3_1.finra_best_bid_quote_condition = {}

-- Size: Finra Best Bid Quote Condition
siac_cqs_snapshot_cta_v3_1.finra_best_bid_quote_condition.size = 1

-- Parse: Finra Best Bid Quote Condition
siac_cqs_snapshot_cta_v3_1.finra_best_bid_quote_condition.parse = TvbRange.string

-- Display: Finra Best Bid Quote Condition
siac_cqs_snapshot_cta_v3_1.finra_best_bid_quote_condition.display = function(value)
  return "Finra Best Bid Quote Condition: "..value
end

-- Dissect: Finra Best Bid Quote Condition
siac_cqs_snapshot_cta_v3_1.finra_best_bid_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.finra_best_bid_quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.finra_best_bid_quote_condition.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.finra_best_bid_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.finra_best_bid_quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Bid Size: Contains the FINRA ADF provided FINRA Best Bid Size associated with the
-- FINRA Best Bid Price that had the FINRA Best Bid (FBBO)

siac_cqs_snapshot_cta_v3_1.finra_best_bid_size = {}

-- Size: Finra Best Bid Size
siac_cqs_snapshot_cta_v3_1.finra_best_bid_size.size = 4

-- Parse: Finra Best Bid Size
siac_cqs_snapshot_cta_v3_1.finra_best_bid_size.parse = TvbRange.uint

-- Display: Finra Best Bid Size
siac_cqs_snapshot_cta_v3_1.finra_best_bid_size.display = function(value)
  return "Finra Best Bid Size: "..value
end

-- Dissect: Finra Best Bid Size
siac_cqs_snapshot_cta_v3_1.finra_best_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.finra_best_bid_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.finra_best_bid_size.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.finra_best_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.finra_best_bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Offer Market Maker Id: Contains the FINRA ADF provided FINRA Best Offer Market Maker
-- identifier of the Market Maker that had the FINRA Best Offer (FBBO)

siac_cqs_snapshot_cta_v3_1.finra_best_offer_market_maker_id = {}

-- Size: Finra Best Offer Market Maker Id
siac_cqs_snapshot_cta_v3_1.finra_best_offer_market_maker_id.size = 4

-- Display: Finra Best Offer Market Maker Id
siac_cqs_snapshot_cta_v3_1.finra_best_offer_market_maker_id.display = function(value)
  return "Finra Best Offer Market Maker Id: "..value
end

-- Dissect: Finra Best Offer Market Maker Id
siac_cqs_snapshot_cta_v3_1.finra_best_offer_market_maker_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.finra_best_offer_market_maker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_snapshot_cta_v3_1.finra_best_offer_market_maker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.finra_best_offer_market_maker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Offer Price: Contains the FINRA ADF provided Best FINRA Offer Price that is the FINRA
-- Best Offer (FBBO)

siac_cqs_snapshot_cta_v3_1.finra_best_offer_price = {}

-- Size: Finra Best Offer Price
siac_cqs_snapshot_cta_v3_1.finra_best_offer_price.size = 8

-- Parse: Finra Best Offer Price
siac_cqs_snapshot_cta_v3_1.finra_best_offer_price.parse = TvbRange.uint64

-- Display: Finra Best Offer Price
siac_cqs_snapshot_cta_v3_1.finra_best_offer_price.display = function(value)
  return "Finra Best Offer Price: "..value
end

-- Translate: Finra Best Offer Price
siac_cqs_snapshot_cta_v3_1.finra_best_offer_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Finra Best Offer Price
siac_cqs_snapshot_cta_v3_1.finra_best_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.finra_best_offer_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.finra_best_offer_price.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.finra_best_offer_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.finra_best_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.finra_best_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Offer Quote Condition: Contains the FINRA ADF provided FINRA Best Offer Quote
-- Condition associated with the Best FINRA Offer Price that had the FINRA Best Offer (FBBO)

siac_cqs_snapshot_cta_v3_1.finra_best_offer_quote_condition = {}

-- Size: Finra Best Offer Quote Condition
siac_cqs_snapshot_cta_v3_1.finra_best_offer_quote_condition.size = 1

-- Parse: Finra Best Offer Quote Condition
siac_cqs_snapshot_cta_v3_1.finra_best_offer_quote_condition.parse = TvbRange.string

-- Display: Finra Best Offer Quote Condition
siac_cqs_snapshot_cta_v3_1.finra_best_offer_quote_condition.display = function(value)
  return "Finra Best Offer Quote Condition: "..value
end

-- Dissect: Finra Best Offer Quote Condition
siac_cqs_snapshot_cta_v3_1.finra_best_offer_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.finra_best_offer_quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.finra_best_offer_quote_condition.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.finra_best_offer_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.finra_best_offer_quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Offer Size: Contains the FINRA ADF provided FINRA Best Offer Size associated with the
-- FINRA Best Offer Price that had the FINRA Best Offer (FBBO)

siac_cqs_snapshot_cta_v3_1.finra_best_offer_size = {}

-- Size: Finra Best Offer Size
siac_cqs_snapshot_cta_v3_1.finra_best_offer_size.size = 4

-- Parse: Finra Best Offer Size
siac_cqs_snapshot_cta_v3_1.finra_best_offer_size.parse = TvbRange.uint

-- Display: Finra Best Offer Size
siac_cqs_snapshot_cta_v3_1.finra_best_offer_size.display = function(value)
  return "Finra Best Offer Size: "..value
end

-- Dissect: Finra Best Offer Size
siac_cqs_snapshot_cta_v3_1.finra_best_offer_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.finra_best_offer_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.finra_best_offer_size.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.finra_best_offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.finra_best_offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Halt Reason: Denotes the reason for the Trading Halt

siac_cqs_snapshot_cta_v3_1.halt_reason = {}

-- Size: Halt Reason
siac_cqs_snapshot_cta_v3_1.halt_reason.size = 1

-- Parse: Halt Reason
siac_cqs_snapshot_cta_v3_1.halt_reason.parse = TvbRange.string

-- Display: Halt Reason
siac_cqs_snapshot_cta_v3_1.halt_reason.display = function(value)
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
siac_cqs_snapshot_cta_v3_1.halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.halt_reason.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.halt_reason.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.halt_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Indication Price: Represents an approximation of what the high end Offer price of a
-- security's trading range may be, used for Trading Range Indication or Price Indication following
-- a Trading Halt

siac_cqs_snapshot_cta_v3_1.high_indication_price = {}

-- Size: High Indication Price
siac_cqs_snapshot_cta_v3_1.high_indication_price.size = 8

-- Parse: High Indication Price
siac_cqs_snapshot_cta_v3_1.high_indication_price.parse = TvbRange.uint64

-- Display: High Indication Price
siac_cqs_snapshot_cta_v3_1.high_indication_price.display = function(value)
  return "High Indication Price: "..value
end

-- Translate: High Indication Price
siac_cqs_snapshot_cta_v3_1.high_indication_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: High Indication Price
siac_cqs_snapshot_cta_v3_1.high_indication_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.high_indication_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.high_indication_price.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.high_indication_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.high_indication_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.high_indication_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Type: Identifies the instrument type relevant to the quote

siac_cqs_snapshot_cta_v3_1.instrument_type = {}

-- Size: Instrument Type
siac_cqs_snapshot_cta_v3_1.instrument_type.size = 1

-- Parse: Instrument Type
siac_cqs_snapshot_cta_v3_1.instrument_type.parse = TvbRange.string

-- Display: Instrument Type
siac_cqs_snapshot_cta_v3_1.instrument_type.labels = {
  ["0"] = "Instrument Type: Cta Eligible Equity (0)",
  ["1"] = "Instrument Type: Local Issue (1)",
  ["2"] = "Instrument Type: Corporate Bond (2)",
  ["3"] = "Instrument Type: Government Bond (3)",
}

siac_cqs_snapshot_cta_v3_1.instrument_type.display = function(value)
  return siac_cqs_snapshot_cta_v3_1.instrument_type.labels[value] or "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
siac_cqs_snapshot_cta_v3_1.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.instrument_type.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.instrument_type.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.instrument_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ipo: Identifies whether the security symbol is an IPO

siac_cqs_snapshot_cta_v3_1.ipo = {}

-- Size: Ipo
siac_cqs_snapshot_cta_v3_1.ipo.size = 1

-- Parse: Ipo
siac_cqs_snapshot_cta_v3_1.ipo.parse = TvbRange.string

-- Display: Ipo
siac_cqs_snapshot_cta_v3_1.ipo.labels = {
  ["0"] = "Ipo: Not An Ipo Symbol (0)",
  ["1"] = "Ipo: Ipo Symbol (1)",
}

siac_cqs_snapshot_cta_v3_1.ipo.display = function(value)
  return siac_cqs_snapshot_cta_v3_1.ipo.labels[value] or "Ipo: Unknown("..value..")"
end

-- Dissect: Ipo
siac_cqs_snapshot_cta_v3_1.ipo.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.ipo.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.ipo.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.ipo.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.ipo, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lastseqnum: It indicates the as-of Message Sequence Number for the Symbol published on the
-- Production Output line

siac_cqs_snapshot_cta_v3_1.lastseqnum = {}

-- Size: Lastseqnum
siac_cqs_snapshot_cta_v3_1.lastseqnum.size = 4

-- Parse: Lastseqnum
siac_cqs_snapshot_cta_v3_1.lastseqnum.parse = TvbRange.uint

-- Display: Lastseqnum
siac_cqs_snapshot_cta_v3_1.lastseqnum.display = function(value)
  return "Lastseqnum: "..value
end

-- Dissect: Lastseqnum
siac_cqs_snapshot_cta_v3_1.lastseqnum.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.lastseqnum.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.lastseqnum.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.lastseqnum.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.lastseqnum, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Limit Up Limit Down Luld Indicator: Indicates the effect the Quote has on the Limit Up-Limit Down
-- Price Band range

siac_cqs_snapshot_cta_v3_1.limit_up_limit_down_luld_indicator = {}

-- Size: Limit Up Limit Down Luld Indicator
siac_cqs_snapshot_cta_v3_1.limit_up_limit_down_luld_indicator.size = 1

-- Parse: Limit Up Limit Down Luld Indicator
siac_cqs_snapshot_cta_v3_1.limit_up_limit_down_luld_indicator.parse = TvbRange.string

-- Display: Limit Up Limit Down Luld Indicator
siac_cqs_snapshot_cta_v3_1.limit_up_limit_down_luld_indicator.display = function(value)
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
siac_cqs_snapshot_cta_v3_1.limit_up_limit_down_luld_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.limit_up_limit_down_luld_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.limit_up_limit_down_luld_indicator.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.limit_up_limit_down_luld_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.limit_up_limit_down_luld_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Indication Price: Represents an approximation of what the low end Bid price of a security's
-- trading range may be, used for Trading Range Indication or Price Indication following a Trading
-- Halt

siac_cqs_snapshot_cta_v3_1.low_indication_price = {}

-- Size: Low Indication Price
siac_cqs_snapshot_cta_v3_1.low_indication_price.size = 8

-- Parse: Low Indication Price
siac_cqs_snapshot_cta_v3_1.low_indication_price.parse = TvbRange.uint64

-- Display: Low Indication Price
siac_cqs_snapshot_cta_v3_1.low_indication_price.display = function(value)
  return "Low Indication Price: "..value
end

-- Translate: Low Indication Price
siac_cqs_snapshot_cta_v3_1.low_indication_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Low Indication Price
siac_cqs_snapshot_cta_v3_1.low_indication_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.low_indication_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.low_indication_price.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.low_indication_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.low_indication_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.low_indication_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Limit Price Band: Represents the lower price band value for a security, set to zero when
-- Price Bands are not in effect

siac_cqs_snapshot_cta_v3_1.lower_limit_price_band = {}

-- Size: Lower Limit Price Band
siac_cqs_snapshot_cta_v3_1.lower_limit_price_band.size = 8

-- Parse: Lower Limit Price Band
siac_cqs_snapshot_cta_v3_1.lower_limit_price_band.parse = TvbRange.uint64

-- Display: Lower Limit Price Band
siac_cqs_snapshot_cta_v3_1.lower_limit_price_band.display = function(value)
  return "Lower Limit Price Band: "..value
end

-- Translate: Lower Limit Price Band
siac_cqs_snapshot_cta_v3_1.lower_limit_price_band.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Lower Limit Price Band
siac_cqs_snapshot_cta_v3_1.lower_limit_price_band.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.lower_limit_price_band.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.lower_limit_price_band.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.lower_limit_price_band.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.lower_limit_price_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.lower_limit_price_band, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luld Leverage Ratio: Represents the Leverage ratio associated with the LULD Tier of the security
-- symbol

siac_cqs_snapshot_cta_v3_1.luld_leverage_ratio = {}

-- Size: Luld Leverage Ratio
siac_cqs_snapshot_cta_v3_1.luld_leverage_ratio.size = 4

-- Parse: Luld Leverage Ratio
siac_cqs_snapshot_cta_v3_1.luld_leverage_ratio.parse = TvbRange.uint

-- Display: Luld Leverage Ratio
siac_cqs_snapshot_cta_v3_1.luld_leverage_ratio.display = function(value)
  return "Luld Leverage Ratio: "..value
end

-- Translate: Luld Leverage Ratio
siac_cqs_snapshot_cta_v3_1.luld_leverage_ratio.translate = function(raw)
  return raw/1000000
end

-- Dissect: Luld Leverage Ratio
siac_cqs_snapshot_cta_v3_1.luld_leverage_ratio.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.luld_leverage_ratio.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.luld_leverage_ratio.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.luld_leverage_ratio.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.luld_leverage_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.luld_leverage_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luld Tier: Identifies the Limit Up Limit Down tier of the security symbol

siac_cqs_snapshot_cta_v3_1.luld_tier = {}

-- Size: Luld Tier
siac_cqs_snapshot_cta_v3_1.luld_tier.size = 1

-- Parse: Luld Tier
siac_cqs_snapshot_cta_v3_1.luld_tier.parse = TvbRange.string

-- Display: Luld Tier
siac_cqs_snapshot_cta_v3_1.luld_tier.labels = {
  ["0"] = "Luld Tier: Luld Not Applicable (0)",
  ["1"] = "Luld Tier: Luld Tier 1 Security (1)",
  ["2"] = "Luld Tier: Luld Tier 2 Security (2)",
}

siac_cqs_snapshot_cta_v3_1.luld_tier.display = function(value)
  return siac_cqs_snapshot_cta_v3_1.luld_tier.labels[value] or "Luld Tier: Unknown("..value..")"
end

-- Dissect: Luld Tier
siac_cqs_snapshot_cta_v3_1.luld_tier.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.luld_tier.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.luld_tier.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.luld_tier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.luld_tier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Condition: Identifies the market condition of a quote for a security

siac_cqs_snapshot_cta_v3_1.market_condition = {}

-- Size: Market Condition
siac_cqs_snapshot_cta_v3_1.market_condition.size = 1

-- Parse: Market Condition
siac_cqs_snapshot_cta_v3_1.market_condition.parse = TvbRange.string

-- Display: Market Condition
siac_cqs_snapshot_cta_v3_1.market_condition.display = function(value)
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
siac_cqs_snapshot_cta_v3_1.market_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.market_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.market_condition.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.market_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.market_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Category: Identifies the type of category and message

siac_cqs_snapshot_cta_v3_1.message_category = {}

-- Size: Message Category
siac_cqs_snapshot_cta_v3_1.message_category.size = 1

-- Parse: Message Category
siac_cqs_snapshot_cta_v3_1.message_category.parse = TvbRange.string

-- Display: Message Category
siac_cqs_snapshot_cta_v3_1.message_category.labels = {
  ["R"] = "Message Category: Snapshot (R)",
}

siac_cqs_snapshot_cta_v3_1.message_category.display = function(value)
  return siac_cqs_snapshot_cta_v3_1.message_category.labels[value] or "Message Category: Unknown("..value..")"
end

-- Dissect: Message Category
siac_cqs_snapshot_cta_v3_1.message_category.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.message_category.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.message_category.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.message_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.message_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: The total length of the message in bytes

siac_cqs_snapshot_cta_v3_1.message_length = {}

-- Size: Message Length
siac_cqs_snapshot_cta_v3_1.message_length.size = 2

-- Parse: Message Length
siac_cqs_snapshot_cta_v3_1.message_length.parse = TvbRange.uint

-- Display: Message Length
siac_cqs_snapshot_cta_v3_1.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
siac_cqs_snapshot_cta_v3_1.message_length.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.message_length.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.message_length.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Messages In Block: The Number Of Messages Contained In The Block Data Of The Transmission Block

siac_cqs_snapshot_cta_v3_1.messages_in_block = {}

-- Size: Messages In Block
siac_cqs_snapshot_cta_v3_1.messages_in_block.size = 1

-- Parse: Messages In Block
siac_cqs_snapshot_cta_v3_1.messages_in_block.parse = TvbRange.uint

-- Display: Messages In Block
siac_cqs_snapshot_cta_v3_1.messages_in_block.display = function(value)
  return "Messages In Block: "..value
end

-- Dissect: Messages In Block
siac_cqs_snapshot_cta_v3_1.messages_in_block.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.messages_in_block.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.messages_in_block.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.messages_in_block.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.messages_in_block, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Price Increment Indicator: Identifies the applicable tick size for a symbol

siac_cqs_snapshot_cta_v3_1.minimum_price_increment_indicator = {}

-- Size: Minimum Price Increment Indicator
siac_cqs_snapshot_cta_v3_1.minimum_price_increment_indicator.size = 1

-- Parse: Minimum Price Increment Indicator
siac_cqs_snapshot_cta_v3_1.minimum_price_increment_indicator.parse = TvbRange.string

-- Display: Minimum Price Increment Indicator
siac_cqs_snapshot_cta_v3_1.minimum_price_increment_indicator.labels = {
  ["1"] = "Minimum Price Increment Indicator: Penny Mpi 0.01 (1)",
  ["2"] = "Minimum Price Increment Indicator: Half Penny Mpi 0.005 (2)",
}

siac_cqs_snapshot_cta_v3_1.minimum_price_increment_indicator.display = function(value)
  return siac_cqs_snapshot_cta_v3_1.minimum_price_increment_indicator.labels[value] or "Minimum Price Increment Indicator: Unknown("..value..")"
end

-- Dissect: Minimum Price Increment Indicator
siac_cqs_snapshot_cta_v3_1.minimum_price_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.minimum_price_increment_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.minimum_price_increment_indicator.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.minimum_price_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.minimum_price_increment_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 1: Identifies the daily established drop level value, Level 1 = 7% of Previous Close
-- S&P 500 Value

siac_cqs_snapshot_cta_v3_1.mwcb_level_1 = {}

-- Size: Mwcb Level 1
siac_cqs_snapshot_cta_v3_1.mwcb_level_1.size = 8

-- Parse: Mwcb Level 1
siac_cqs_snapshot_cta_v3_1.mwcb_level_1.parse = TvbRange.int64

-- Display: Mwcb Level 1
siac_cqs_snapshot_cta_v3_1.mwcb_level_1.display = function(value)
  return "Mwcb Level 1: "..value
end

-- Translate: Mwcb Level 1
siac_cqs_snapshot_cta_v3_1.mwcb_level_1.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mwcb Level 1
siac_cqs_snapshot_cta_v3_1.mwcb_level_1.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.mwcb_level_1.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.mwcb_level_1.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.mwcb_level_1.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.mwcb_level_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.mwcb_level_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 2: Identifies the daily established drop level value, Level 2 = 13% of Previous Close
-- S&P 500 Value

siac_cqs_snapshot_cta_v3_1.mwcb_level_2 = {}

-- Size: Mwcb Level 2
siac_cqs_snapshot_cta_v3_1.mwcb_level_2.size = 8

-- Parse: Mwcb Level 2
siac_cqs_snapshot_cta_v3_1.mwcb_level_2.parse = TvbRange.int64

-- Display: Mwcb Level 2
siac_cqs_snapshot_cta_v3_1.mwcb_level_2.display = function(value)
  return "Mwcb Level 2: "..value
end

-- Translate: Mwcb Level 2
siac_cqs_snapshot_cta_v3_1.mwcb_level_2.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mwcb Level 2
siac_cqs_snapshot_cta_v3_1.mwcb_level_2.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.mwcb_level_2.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.mwcb_level_2.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.mwcb_level_2.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.mwcb_level_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.mwcb_level_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 3: Identifies the daily established drop level value, Level 3 = 20% of Previous Close
-- S&P 500 Value

siac_cqs_snapshot_cta_v3_1.mwcb_level_3 = {}

-- Size: Mwcb Level 3
siac_cqs_snapshot_cta_v3_1.mwcb_level_3.size = 8

-- Parse: Mwcb Level 3
siac_cqs_snapshot_cta_v3_1.mwcb_level_3.parse = TvbRange.int64

-- Display: Mwcb Level 3
siac_cqs_snapshot_cta_v3_1.mwcb_level_3.display = function(value)
  return "Mwcb Level 3: "..value
end

-- Translate: Mwcb Level 3
siac_cqs_snapshot_cta_v3_1.mwcb_level_3.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mwcb Level 3
siac_cqs_snapshot_cta_v3_1.mwcb_level_3.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.mwcb_level_3.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.mwcb_level_3.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.mwcb_level_3.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.mwcb_level_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.mwcb_level_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: The Nanosecond Portion Of The Time Currently Rounded To The Nearest Microsecond

siac_cqs_snapshot_cta_v3_1.nanoseconds = {}

-- Size: Nanoseconds
siac_cqs_snapshot_cta_v3_1.nanoseconds.size = 4

-- Parse: Nanoseconds
siac_cqs_snapshot_cta_v3_1.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
siac_cqs_snapshot_cta_v3_1.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
siac_cqs_snapshot_cta_v3_1.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.nanoseconds.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.nanoseconds.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Bbo Luld Indicator: Indicates the effect that the Limit Up-Limit Down Price Band changes
-- have on the National Best Bid and National Best Offer

siac_cqs_snapshot_cta_v3_1.national_bbo_luld_indicator = {}

-- Size: National Bbo Luld Indicator
siac_cqs_snapshot_cta_v3_1.national_bbo_luld_indicator.size = 1

-- Parse: National Bbo Luld Indicator
siac_cqs_snapshot_cta_v3_1.national_bbo_luld_indicator.parse = TvbRange.string

-- Display: National Bbo Luld Indicator
siac_cqs_snapshot_cta_v3_1.national_bbo_luld_indicator.display = function(value)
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
    return "National Bbo Luld Indicator: National Best Bid Below Lower Limit Price Band And National Best Offer Above Upper Limit Price Band (D)"
  end
  if value == "E" then
    return "National Bbo Luld Indicator: National Best Bid Equals Upper Limit Price Band (E)"
  end
  if value == "F" then
    return "National Bbo Luld Indicator: National Best Offer Equals Lower Limit Price Band (F)"
  end
  if value == "G" then
    return "National Bbo Luld Indicator: National Best Bid Equals Upper Limit Price Band And National Best Offer Above Upper Limit Price Band (G)"
  end
  if value == "H" then
    return "National Bbo Luld Indicator: National Best Bid Below Lower Limit Price Band And National Best Offer Equals Lower Limit Price Band (H)"
  end
  if value == "I" then
    return "National Bbo Luld Indicator: National Best Bid Equals Upper Limit Price Band And National Best Offer Equals Lower Limit Price Band (I)"
  end

  return "National Bbo Luld Indicator: Unknown("..value..")"
end

-- Dissect: National Bbo Luld Indicator
siac_cqs_snapshot_cta_v3_1.national_bbo_luld_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.national_bbo_luld_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.national_bbo_luld_indicator.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.national_bbo_luld_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.national_bbo_luld_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Best Bid Participant Id: Identifies the Participant that submitted the Best Round Lot
-- Bid on a consolidated basis

siac_cqs_snapshot_cta_v3_1.national_best_bid_participant_id = {}

-- Size: National Best Bid Participant Id
siac_cqs_snapshot_cta_v3_1.national_best_bid_participant_id.size = 1

-- Parse: National Best Bid Participant Id
siac_cqs_snapshot_cta_v3_1.national_best_bid_participant_id.parse = TvbRange.string

-- Display: National Best Bid Participant Id
siac_cqs_snapshot_cta_v3_1.national_best_bid_participant_id.display = function(value)
  return "National Best Bid Participant Id: "..value
end

-- Dissect: National Best Bid Participant Id
siac_cqs_snapshot_cta_v3_1.national_best_bid_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.national_best_bid_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.national_best_bid_participant_id.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.national_best_bid_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.national_best_bid_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Best Bid Price: Represents the Best Bid Price on a consolidated basis

siac_cqs_snapshot_cta_v3_1.national_best_bid_price = {}

-- Size: National Best Bid Price
siac_cqs_snapshot_cta_v3_1.national_best_bid_price.size = 8

-- Parse: National Best Bid Price
siac_cqs_snapshot_cta_v3_1.national_best_bid_price.parse = TvbRange.uint64

-- Display: National Best Bid Price
siac_cqs_snapshot_cta_v3_1.national_best_bid_price.display = function(value)
  return "National Best Bid Price: "..value
end

-- Translate: National Best Bid Price
siac_cqs_snapshot_cta_v3_1.national_best_bid_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: National Best Bid Price
siac_cqs_snapshot_cta_v3_1.national_best_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.national_best_bid_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.national_best_bid_price.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.national_best_bid_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.national_best_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.national_best_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Best Bid Quote Condition: Identifies the Quote Condition associated with the Best Bid
-- Price on a consolidated basis

siac_cqs_snapshot_cta_v3_1.national_best_bid_quote_condition = {}

-- Size: National Best Bid Quote Condition
siac_cqs_snapshot_cta_v3_1.national_best_bid_quote_condition.size = 1

-- Parse: National Best Bid Quote Condition
siac_cqs_snapshot_cta_v3_1.national_best_bid_quote_condition.parse = TvbRange.string

-- Display: National Best Bid Quote Condition
siac_cqs_snapshot_cta_v3_1.national_best_bid_quote_condition.display = function(value)
  return "National Best Bid Quote Condition: "..value
end

-- Dissect: National Best Bid Quote Condition
siac_cqs_snapshot_cta_v3_1.national_best_bid_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.national_best_bid_quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.national_best_bid_quote_condition.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.national_best_bid_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.national_best_bid_quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Best Bid Size: Represents the Best Bid Size associated with the Best Bid Price on a
-- consolidated basis

siac_cqs_snapshot_cta_v3_1.national_best_bid_size = {}

-- Size: National Best Bid Size
siac_cqs_snapshot_cta_v3_1.national_best_bid_size.size = 4

-- Parse: National Best Bid Size
siac_cqs_snapshot_cta_v3_1.national_best_bid_size.parse = TvbRange.uint

-- Display: National Best Bid Size
siac_cqs_snapshot_cta_v3_1.national_best_bid_size.display = function(value)
  return "National Best Bid Size: "..value
end

-- Dissect: National Best Bid Size
siac_cqs_snapshot_cta_v3_1.national_best_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.national_best_bid_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.national_best_bid_size.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.national_best_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.national_best_bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Best Offer Participant Id: Identifies the Participant that submitted the Best Round Lot
-- Offer on a consolidated basis

siac_cqs_snapshot_cta_v3_1.national_best_offer_participant_id = {}

-- Size: National Best Offer Participant Id
siac_cqs_snapshot_cta_v3_1.national_best_offer_participant_id.size = 1

-- Parse: National Best Offer Participant Id
siac_cqs_snapshot_cta_v3_1.national_best_offer_participant_id.parse = TvbRange.string

-- Display: National Best Offer Participant Id
siac_cqs_snapshot_cta_v3_1.national_best_offer_participant_id.display = function(value)
  return "National Best Offer Participant Id: "..value
end

-- Dissect: National Best Offer Participant Id
siac_cqs_snapshot_cta_v3_1.national_best_offer_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.national_best_offer_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.national_best_offer_participant_id.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.national_best_offer_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.national_best_offer_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Best Offer Price: Represents the Best Offer Price on a consolidated basis

siac_cqs_snapshot_cta_v3_1.national_best_offer_price = {}

-- Size: National Best Offer Price
siac_cqs_snapshot_cta_v3_1.national_best_offer_price.size = 8

-- Parse: National Best Offer Price
siac_cqs_snapshot_cta_v3_1.national_best_offer_price.parse = TvbRange.uint64

-- Display: National Best Offer Price
siac_cqs_snapshot_cta_v3_1.national_best_offer_price.display = function(value)
  return "National Best Offer Price: "..value
end

-- Translate: National Best Offer Price
siac_cqs_snapshot_cta_v3_1.national_best_offer_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: National Best Offer Price
siac_cqs_snapshot_cta_v3_1.national_best_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.national_best_offer_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.national_best_offer_price.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.national_best_offer_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.national_best_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.national_best_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Best Offer Quote Condition: Identifies the Quote Condition associated with the Best
-- Offer Price on a consolidated basis

siac_cqs_snapshot_cta_v3_1.national_best_offer_quote_condition = {}

-- Size: National Best Offer Quote Condition
siac_cqs_snapshot_cta_v3_1.national_best_offer_quote_condition.size = 1

-- Parse: National Best Offer Quote Condition
siac_cqs_snapshot_cta_v3_1.national_best_offer_quote_condition.parse = TvbRange.string

-- Display: National Best Offer Quote Condition
siac_cqs_snapshot_cta_v3_1.national_best_offer_quote_condition.display = function(value)
  return "National Best Offer Quote Condition: "..value
end

-- Dissect: National Best Offer Quote Condition
siac_cqs_snapshot_cta_v3_1.national_best_offer_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.national_best_offer_quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.national_best_offer_quote_condition.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.national_best_offer_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.national_best_offer_quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Best Offer Size: Represents the Best Offer Size associated with the Best Offer Price on
-- a consolidated basis

siac_cqs_snapshot_cta_v3_1.national_best_offer_size = {}

-- Size: National Best Offer Size
siac_cqs_snapshot_cta_v3_1.national_best_offer_size.size = 4

-- Parse: National Best Offer Size
siac_cqs_snapshot_cta_v3_1.national_best_offer_size.parse = TvbRange.uint

-- Display: National Best Offer Size
siac_cqs_snapshot_cta_v3_1.national_best_offer_size.display = function(value)
  return "National Best Offer Size: "..value
end

-- Dissect: National Best Offer Size
siac_cqs_snapshot_cta_v3_1.national_best_offer_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.national_best_offer_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.national_best_offer_size.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.national_best_offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.national_best_offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Extensions: Identifies the number of manual or automatic extensions the applicable
-- auction has received

siac_cqs_snapshot_cta_v3_1.number_of_extensions = {}

-- Size: Number Of Extensions
siac_cqs_snapshot_cta_v3_1.number_of_extensions.size = 1

-- Parse: Number Of Extensions
siac_cqs_snapshot_cta_v3_1.number_of_extensions.parse = TvbRange.uint

-- Display: Number Of Extensions
siac_cqs_snapshot_cta_v3_1.number_of_extensions.display = function(value)
  return "Number Of Extensions: "..value
end

-- Dissect: Number Of Extensions
siac_cqs_snapshot_cta_v3_1.number_of_extensions.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.number_of_extensions.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.number_of_extensions.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.number_of_extensions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.number_of_extensions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Best Bid Participant Id: Identifies the Participant that submitted the Best Odd Lot Bid
-- on a consolidated basis

siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_participant_id = {}

-- Size: Odd Lot Best Bid Participant Id
siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_participant_id.size = 1

-- Parse: Odd Lot Best Bid Participant Id
siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_participant_id.parse = TvbRange.string

-- Display: Odd Lot Best Bid Participant Id
siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_participant_id.display = function(value)
  return "Odd Lot Best Bid Participant Id: "..value
end

-- Dissect: Odd Lot Best Bid Participant Id
siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_participant_id.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.odd_lot_best_bid_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Best Bid Quote Price: Represents the Best Odd Lot Bid Price on a consolidated basis

siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_price = {}

-- Size: Odd Lot Best Bid Quote Price
siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_price.size = 8

-- Parse: Odd Lot Best Bid Quote Price
siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_price.parse = TvbRange.uint64

-- Display: Odd Lot Best Bid Quote Price
siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_price.display = function(value)
  return "Odd Lot Best Bid Quote Price: "..value
end

-- Translate: Odd Lot Best Bid Quote Price
siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Odd Lot Best Bid Quote Price
siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_price.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.odd_lot_best_bid_quote_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Best Bid Quote Size: Represents the Best Odd Lot Bid Size associated with the Best Bid
-- Price on a consolidated basis

siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_size = {}

-- Size: Odd Lot Best Bid Quote Size
siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_size.size = 1

-- Parse: Odd Lot Best Bid Quote Size
siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_size.parse = TvbRange.uint

-- Display: Odd Lot Best Bid Quote Size
siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_size.display = function(value)
  return "Odd Lot Best Bid Quote Size: "..value
end

-- Dissect: Odd Lot Best Bid Quote Size
siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_size.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.odd_lot_best_bid_quote_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Best Offer Participant Id: Identifies the Participant that submitted the Best Odd Lot
-- Offer on a consolidated basis

siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_participant_id = {}

-- Size: Odd Lot Best Offer Participant Id
siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_participant_id.size = 1

-- Parse: Odd Lot Best Offer Participant Id
siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_participant_id.parse = TvbRange.string

-- Display: Odd Lot Best Offer Participant Id
siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_participant_id.display = function(value)
  return "Odd Lot Best Offer Participant Id: "..value
end

-- Dissect: Odd Lot Best Offer Participant Id
siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_participant_id.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.odd_lot_best_offer_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Best Offer Quote Price: Represents the Best Odd Lot Offer Price on a consolidated basis

siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_price = {}

-- Size: Odd Lot Best Offer Quote Price
siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_price.size = 8

-- Parse: Odd Lot Best Offer Quote Price
siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_price.parse = TvbRange.uint64

-- Display: Odd Lot Best Offer Quote Price
siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_price.display = function(value)
  return "Odd Lot Best Offer Quote Price: "..value
end

-- Translate: Odd Lot Best Offer Quote Price
siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Odd Lot Best Offer Quote Price
siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_price.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.odd_lot_best_offer_quote_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Best Offer Quote Size: Represents the Best Odd Lot Offer Size associated with the Best
-- Offer Price on a consolidated basis

siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_size = {}

-- Size: Odd Lot Best Offer Quote Size
siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_size.size = 1

-- Parse: Odd Lot Best Offer Quote Size
siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_size.parse = TvbRange.uint

-- Display: Odd Lot Best Offer Quote Size
siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_size.display = function(value)
  return "Odd Lot Best Offer Quote Size: "..value
end

-- Dissect: Odd Lot Best Offer Quote Size
siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_size.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.odd_lot_best_offer_quote_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Finra Best Bid Market Maker Id: Contains the identifier of the FINRA ADF Market Maker
-- that had the FINRA Best Odd Lot Bid

siac_cqs_snapshot_cta_v3_1.odd_lot_finra_best_bid_market_maker_id = {}

-- Size: Odd Lot Finra Best Bid Market Maker Id
siac_cqs_snapshot_cta_v3_1.odd_lot_finra_best_bid_market_maker_id.size = 4

-- Display: Odd Lot Finra Best Bid Market Maker Id
siac_cqs_snapshot_cta_v3_1.odd_lot_finra_best_bid_market_maker_id.display = function(value)
  return "Odd Lot Finra Best Bid Market Maker Id: "..value
end

-- Dissect: Odd Lot Finra Best Bid Market Maker Id
siac_cqs_snapshot_cta_v3_1.odd_lot_finra_best_bid_market_maker_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.odd_lot_finra_best_bid_market_maker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_snapshot_cta_v3_1.odd_lot_finra_best_bid_market_maker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.odd_lot_finra_best_bid_market_maker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Finra Best Offer Market Maker Id: Contains the identifier of the FINRA ADF Market Maker
-- that had the FINRA Best Odd Lot Offer

siac_cqs_snapshot_cta_v3_1.odd_lot_finra_best_offer_market_maker_id = {}

-- Size: Odd Lot Finra Best Offer Market Maker Id
siac_cqs_snapshot_cta_v3_1.odd_lot_finra_best_offer_market_maker_id.size = 4

-- Display: Odd Lot Finra Best Offer Market Maker Id
siac_cqs_snapshot_cta_v3_1.odd_lot_finra_best_offer_market_maker_id.display = function(value)
  return "Odd Lot Finra Best Offer Market Maker Id: "..value
end

-- Dissect: Odd Lot Finra Best Offer Market Maker Id
siac_cqs_snapshot_cta_v3_1.odd_lot_finra_best_offer_market_maker_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.odd_lot_finra_best_offer_market_maker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_snapshot_cta_v3_1.odd_lot_finra_best_offer_market_maker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.odd_lot_finra_best_offer_market_maker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Identifies the Participant or Processor that generated the message

siac_cqs_snapshot_cta_v3_1.participant_id = {}

-- Size: Participant Id
siac_cqs_snapshot_cta_v3_1.participant_id.size = 1

-- Parse: Participant Id
siac_cqs_snapshot_cta_v3_1.participant_id.parse = TvbRange.string

-- Display: Participant Id
siac_cqs_snapshot_cta_v3_1.participant_id.labels = {
  ["A"] = "Participant Id: Nyse American (A)",
  ["B"] = "Participant Id: Nasdaq Omx Bx (B)",
  ["C"] = "Participant Id: Nyse National (C)",
  ["D"] = "Participant Id: Finra Adf (D)",
  ["F"] = "Participant Id: Txse (F)",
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

siac_cqs_snapshot_cta_v3_1.participant_id.display = function(value)
  return siac_cqs_snapshot_cta_v3_1.participant_id.labels[value] or "Participant Id: Unknown("..value..")"
end

-- Dissect: Participant Id
siac_cqs_snapshot_cta_v3_1.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.participant_id.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Listing Market Participant Id: Identifies the Primary Listing Market for a security

siac_cqs_snapshot_cta_v3_1.primary_listing_market_participant_id = {}

-- Size: Primary Listing Market Participant Id
siac_cqs_snapshot_cta_v3_1.primary_listing_market_participant_id.size = 1

-- Parse: Primary Listing Market Participant Id
siac_cqs_snapshot_cta_v3_1.primary_listing_market_participant_id.parse = TvbRange.string

-- Display: Primary Listing Market Participant Id
siac_cqs_snapshot_cta_v3_1.primary_listing_market_participant_id.display = function(value)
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
siac_cqs_snapshot_cta_v3_1.primary_listing_market_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.primary_listing_market_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.primary_listing_market_participant_id.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.primary_listing_market_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.primary_listing_market_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Listing Market Previous Closing Price

siac_cqs_snapshot_cta_v3_1.primary_listing_market_previous_closing_price = {}

-- Size: Primary Listing Market Previous Closing Price
siac_cqs_snapshot_cta_v3_1.primary_listing_market_previous_closing_price.size = 8

-- Parse: Primary Listing Market Previous Closing Price
siac_cqs_snapshot_cta_v3_1.primary_listing_market_previous_closing_price.parse = TvbRange.uint64

-- Display: Primary Listing Market Previous Closing Price
siac_cqs_snapshot_cta_v3_1.primary_listing_market_previous_closing_price.display = function(value)
  return "Primary Listing Market Previous Closing Price: "..value
end

-- Translate: Primary Listing Market Previous Closing Price
siac_cqs_snapshot_cta_v3_1.primary_listing_market_previous_closing_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Primary Listing Market Previous Closing Price
siac_cqs_snapshot_cta_v3_1.primary_listing_market_previous_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.primary_listing_market_previous_closing_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.primary_listing_market_previous_closing_price.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.primary_listing_market_previous_closing_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.primary_listing_market_previous_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.primary_listing_market_previous_closing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prior Security Symbol: Contains the prior security symbol, left justified, space filled

siac_cqs_snapshot_cta_v3_1.prior_security_symbol = {}

-- Size: Prior Security Symbol
siac_cqs_snapshot_cta_v3_1.prior_security_symbol.size = 11

-- Display: Prior Security Symbol
siac_cqs_snapshot_cta_v3_1.prior_security_symbol.display = function(value)
  return "Prior Security Symbol: "..value
end

-- Dissect: Prior Security Symbol
siac_cqs_snapshot_cta_v3_1.prior_security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.prior_security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_snapshot_cta_v3_1.prior_security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.prior_security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Condition: Denotes a particular condition applicable to the quote, used to determine
-- whether a quote qualifies for the Best Bid and Best Offer calculation

siac_cqs_snapshot_cta_v3_1.quote_condition = {}

-- Size: Quote Condition
siac_cqs_snapshot_cta_v3_1.quote_condition.size = 1

-- Parse: Quote Condition
siac_cqs_snapshot_cta_v3_1.quote_condition.parse = TvbRange.string

-- Display: Quote Condition
siac_cqs_snapshot_cta_v3_1.quote_condition.display = function(value)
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
    return "Quote Condition: Closed Market Maker Finra (L)"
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
    return "Quote Condition: Slow Quote Due To Lrp Or Gap Quote On Both The Bid And Offer Sides (U)"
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
siac_cqs_snapshot_cta_v3_1.quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.quote_condition.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved: Space-filled, reserved for future use

siac_cqs_snapshot_cta_v3_1.reserved = {}

-- Size: Reserved
siac_cqs_snapshot_cta_v3_1.reserved.size = 1

-- Parse: Reserved
siac_cqs_snapshot_cta_v3_1.reserved.parse = TvbRange.bytes

-- Display: Reserved
siac_cqs_snapshot_cta_v3_1.reserved.display = function(value)
  return "Reserved: "..value
end

-- Dissect: Reserved
siac_cqs_snapshot_cta_v3_1.reserved.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.reserved.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.reserved.parse(range):tohex(false, " ")
  local display = siac_cqs_snapshot_cta_v3_1.reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.reserved, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 128: Space-filled, reserved for future use

siac_cqs_snapshot_cta_v3_1.reserved_128 = {}

-- Size: Reserved 128
siac_cqs_snapshot_cta_v3_1.reserved_128.size = 128

-- Parse: Reserved 128
siac_cqs_snapshot_cta_v3_1.reserved_128.parse = TvbRange.bytes

-- Display: Reserved 128
siac_cqs_snapshot_cta_v3_1.reserved_128.display = function(value)
  return "Reserved 128: "..value
end

-- Dissect: Reserved 128
siac_cqs_snapshot_cta_v3_1.reserved_128.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.reserved_128.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.reserved_128.parse(range):tohex(false, " ")
  local display = siac_cqs_snapshot_cta_v3_1.reserved_128.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.reserved_128, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 3: Reserved for future use

siac_cqs_snapshot_cta_v3_1.reserved_3 = {}

-- Size: Reserved 3
siac_cqs_snapshot_cta_v3_1.reserved_3.size = 3

-- Parse: Reserved 3
siac_cqs_snapshot_cta_v3_1.reserved_3.parse = TvbRange.bytes

-- Display: Reserved 3
siac_cqs_snapshot_cta_v3_1.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
siac_cqs_snapshot_cta_v3_1.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.reserved_3.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.reserved_3.parse(range):tohex(false, " ")
  local display = siac_cqs_snapshot_cta_v3_1.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.reserved_3, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Retail Interest Indicator: Indicates Retail Price Improvement (RPI) interest priced better than
-- the Protected Best Bid or Offer (PBBO) by a minimum of $0.001

siac_cqs_snapshot_cta_v3_1.retail_interest_indicator = {}

-- Size: Retail Interest Indicator
siac_cqs_snapshot_cta_v3_1.retail_interest_indicator.size = 1

-- Parse: Retail Interest Indicator
siac_cqs_snapshot_cta_v3_1.retail_interest_indicator.parse = TvbRange.string

-- Display: Retail Interest Indicator
siac_cqs_snapshot_cta_v3_1.retail_interest_indicator.display = function(value)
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
siac_cqs_snapshot_cta_v3_1.retail_interest_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.retail_interest_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.retail_interest_indicator.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.retail_interest_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.retail_interest_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Bid Price: Represents the highest protected bid price for a Participant at a particular
-- time for a security

siac_cqs_snapshot_cta_v3_1.round_lot_bid_price = {}

-- Size: Round Lot Bid Price
siac_cqs_snapshot_cta_v3_1.round_lot_bid_price.size = 8

-- Parse: Round Lot Bid Price
siac_cqs_snapshot_cta_v3_1.round_lot_bid_price.parse = TvbRange.uint64

-- Display: Round Lot Bid Price
siac_cqs_snapshot_cta_v3_1.round_lot_bid_price.display = function(value)
  return "Round Lot Bid Price: "..value
end

-- Translate: Round Lot Bid Price
siac_cqs_snapshot_cta_v3_1.round_lot_bid_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Round Lot Bid Price
siac_cqs_snapshot_cta_v3_1.round_lot_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.round_lot_bid_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.round_lot_bid_price.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.round_lot_bid_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.round_lot_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.round_lot_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Bid Size: Integer has a maximum size of 4,294,967,295

siac_cqs_snapshot_cta_v3_1.round_lot_bid_size = {}

-- Size: Round Lot Bid Size
siac_cqs_snapshot_cta_v3_1.round_lot_bid_size.size = 4

-- Parse: Round Lot Bid Size
siac_cqs_snapshot_cta_v3_1.round_lot_bid_size.parse = TvbRange.uint

-- Display: Round Lot Bid Size
siac_cqs_snapshot_cta_v3_1.round_lot_bid_size.display = function(value)
  return "Round Lot Bid Size: "..value
end

-- Dissect: Round Lot Bid Size
siac_cqs_snapshot_cta_v3_1.round_lot_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.round_lot_bid_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.round_lot_bid_size.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.round_lot_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.round_lot_bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Offer Price: Represents the lowest protected offer price for a Participant at a
-- particular time for a security

siac_cqs_snapshot_cta_v3_1.round_lot_offer_price = {}

-- Size: Round Lot Offer Price
siac_cqs_snapshot_cta_v3_1.round_lot_offer_price.size = 8

-- Parse: Round Lot Offer Price
siac_cqs_snapshot_cta_v3_1.round_lot_offer_price.parse = TvbRange.uint64

-- Display: Round Lot Offer Price
siac_cqs_snapshot_cta_v3_1.round_lot_offer_price.display = function(value)
  return "Round Lot Offer Price: "..value
end

-- Translate: Round Lot Offer Price
siac_cqs_snapshot_cta_v3_1.round_lot_offer_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Round Lot Offer Price
siac_cqs_snapshot_cta_v3_1.round_lot_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.round_lot_offer_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.round_lot_offer_price.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.round_lot_offer_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.round_lot_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.round_lot_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Offer Size: Identifies the number of shares for a symbol rounded down to the nearest
-- multiple of its Round Lot Size

siac_cqs_snapshot_cta_v3_1.round_lot_offer_size = {}

-- Size: Round Lot Offer Size
siac_cqs_snapshot_cta_v3_1.round_lot_offer_size.size = 4

-- Parse: Round Lot Offer Size
siac_cqs_snapshot_cta_v3_1.round_lot_offer_size.parse = TvbRange.uint

-- Display: Round Lot Offer Size
siac_cqs_snapshot_cta_v3_1.round_lot_offer_size.display = function(value)
  return "Round Lot Offer Size: "..value
end

-- Dissect: Round Lot Offer Size
siac_cqs_snapshot_cta_v3_1.round_lot_offer_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.round_lot_offer_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.round_lot_offer_size.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.round_lot_offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.round_lot_offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Round-lot size for a symbol can consist of 1, 10, 40 or 100 shares

siac_cqs_snapshot_cta_v3_1.round_lot_size = {}

-- Size: Round Lot Size
siac_cqs_snapshot_cta_v3_1.round_lot_size.size = 2

-- Parse: Round Lot Size
siac_cqs_snapshot_cta_v3_1.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
siac_cqs_snapshot_cta_v3_1.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
siac_cqs_snapshot_cta_v3_1.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.round_lot_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.round_lot_size.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved: Space-filled, reserved for future use

siac_cqs_snapshot_cta_v3_1.second_reserved = {}

-- Size: Second Reserved
siac_cqs_snapshot_cta_v3_1.second_reserved.size = 1

-- Parse: Second Reserved
siac_cqs_snapshot_cta_v3_1.second_reserved.parse = TvbRange.bytes

-- Display: Second Reserved
siac_cqs_snapshot_cta_v3_1.second_reserved.display = function(value)
  return "Second Reserved: "..value
end

-- Dissect: Second Reserved
siac_cqs_snapshot_cta_v3_1.second_reserved.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.second_reserved.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.second_reserved.parse(range):tohex(false, " ")
  local display = siac_cqs_snapshot_cta_v3_1.second_reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.second_reserved, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Contains The Number Seconds From Epoch 111970000000 Utc

siac_cqs_snapshot_cta_v3_1.seconds = {}

-- Size: Seconds
siac_cqs_snapshot_cta_v3_1.seconds.size = 4

-- Parse: Seconds
siac_cqs_snapshot_cta_v3_1.seconds.parse = TvbRange.uint

-- Dissect: Seconds
siac_cqs_snapshot_cta_v3_1.seconds.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.seconds.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_siac_cqs_snapshot_cta_v3_1.fields.seconds
  if siac_cqs_snapshot_cta_v3_1.timestamp_format == 3 then field = omi_siac_cqs_snapshot_cta_v3_1.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Contains the security symbol, left justified, space filled

siac_cqs_snapshot_cta_v3_1.security_symbol = {}

-- Size: Security Symbol
siac_cqs_snapshot_cta_v3_1.security_symbol.size = 11

-- Display: Security Symbol
siac_cqs_snapshot_cta_v3_1.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
siac_cqs_snapshot_cta_v3_1.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_snapshot_cta_v3_1.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Condition: Identifies the settlement condition for a security

siac_cqs_snapshot_cta_v3_1.settlement_condition = {}

-- Size: Settlement Condition
siac_cqs_snapshot_cta_v3_1.settlement_condition.size = 1

-- Parse: Settlement Condition
siac_cqs_snapshot_cta_v3_1.settlement_condition.parse = TvbRange.string

-- Display: Settlement Condition
siac_cqs_snapshot_cta_v3_1.settlement_condition.display = function(value)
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
siac_cqs_snapshot_cta_v3_1.settlement_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.settlement_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.settlement_condition.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.settlement_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.settlement_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Restriction Indicator: Identifies whether a Short Sale Restriction is in effect

siac_cqs_snapshot_cta_v3_1.short_sale_restriction_indicator = {}

-- Size: Short Sale Restriction Indicator
siac_cqs_snapshot_cta_v3_1.short_sale_restriction_indicator.size = 1

-- Parse: Short Sale Restriction Indicator
siac_cqs_snapshot_cta_v3_1.short_sale_restriction_indicator.parse = TvbRange.string

-- Display: Short Sale Restriction Indicator
siac_cqs_snapshot_cta_v3_1.short_sale_restriction_indicator.display = function(value)
  if value == " " then
    return "Short Sale Restriction Indicator: Short Sale Restriction Not In Effect (<whitespace>)"
  end
  if value == "A" then
    return "Short Sale Restriction Indicator: Short Sale Restriction Activated (A)"
  end
  if value == "C" then
    return "Short Sale Restriction Indicator: Short Sale Restriction Continued (C)"
  end

  return "Short Sale Restriction Indicator: Unknown("..value..")"
end

-- Dissect: Short Sale Restriction Indicator
siac_cqs_snapshot_cta_v3_1.short_sale_restriction_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.short_sale_restriction_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.short_sale_restriction_indicator.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.short_sale_restriction_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.short_sale_restriction_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Snapshot Message Type

siac_cqs_snapshot_cta_v3_1.snapshot_message_type = {}

-- Size: Snapshot Message Type
siac_cqs_snapshot_cta_v3_1.snapshot_message_type.size = 1

-- Parse: Snapshot Message Type
siac_cqs_snapshot_cta_v3_1.snapshot_message_type.parse = TvbRange.string

-- Display: Snapshot Message Type
siac_cqs_snapshot_cta_v3_1.snapshot_message_type.display = function(value)
  return "Snapshot Message Type: "..value
end

-- Dissect: Snapshot Message Type
siac_cqs_snapshot_cta_v3_1.snapshot_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.snapshot_message_type.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.snapshot_message_type.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.snapshot_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.snapshot_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Test: Identifies whether the security symbol is a test symbol

siac_cqs_snapshot_cta_v3_1.test = {}

-- Size: Test
siac_cqs_snapshot_cta_v3_1.test.size = 1

-- Parse: Test
siac_cqs_snapshot_cta_v3_1.test.parse = TvbRange.string

-- Display: Test
siac_cqs_snapshot_cta_v3_1.test.labels = {
  ["0"] = "Test: Not A Test Symbol (0)",
  ["1"] = "Test: Test Symbol (1)",
}

siac_cqs_snapshot_cta_v3_1.test.display = function(value)
  return siac_cqs_snapshot_cta_v3_1.test.labels[value] or "Test: Unknown("..value..")"
end

-- Dissect: Test
siac_cqs_snapshot_cta_v3_1.test.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.test.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.test.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.test.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.test, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Totpubseqrollover: Indicates the number of times the sequence number has previously rolled over
-- for the Real-Time Output line on which the symbol resides

siac_cqs_snapshot_cta_v3_1.totpubseqrollover = {}

-- Size: Totpubseqrollover
siac_cqs_snapshot_cta_v3_1.totpubseqrollover.size = 1

-- Parse: Totpubseqrollover
siac_cqs_snapshot_cta_v3_1.totpubseqrollover.parse = TvbRange.uint

-- Display: Totpubseqrollover
siac_cqs_snapshot_cta_v3_1.totpubseqrollover.display = function(value)
  return "Totpubseqrollover: "..value
end

-- Dissect: Totpubseqrollover
siac_cqs_snapshot_cta_v3_1.totpubseqrollover.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.totpubseqrollover.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.totpubseqrollover.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.totpubseqrollover.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.totpubseqrollover, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper Limit Price Band: Represents the upper price band value for a security, set to zero when
-- Price Bands are not in effect

siac_cqs_snapshot_cta_v3_1.upper_limit_price_band = {}

-- Size: Upper Limit Price Band
siac_cqs_snapshot_cta_v3_1.upper_limit_price_band.size = 8

-- Parse: Upper Limit Price Band
siac_cqs_snapshot_cta_v3_1.upper_limit_price_band.parse = TvbRange.uint64

-- Display: Upper Limit Price Band
siac_cqs_snapshot_cta_v3_1.upper_limit_price_band.display = function(value)
  return "Upper Limit Price Band: "..value
end

-- Translate: Upper Limit Price Band
siac_cqs_snapshot_cta_v3_1.upper_limit_price_band.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Upper Limit Price Band
siac_cqs_snapshot_cta_v3_1.upper_limit_price_band.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.upper_limit_price_band.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v3_1.upper_limit_price_band.parse(range)
  local value = siac_cqs_snapshot_cta_v3_1.upper_limit_price_band.translate(raw)
  local display = siac_cqs_snapshot_cta_v3_1.upper_limit_price_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.upper_limit_price_band, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Designates The Cqs Binary Version

siac_cqs_snapshot_cta_v3_1.version = {}

-- Size: Version
siac_cqs_snapshot_cta_v3_1.version.size = 1

-- Parse: Version
siac_cqs_snapshot_cta_v3_1.version.parse = TvbRange.uint

-- Display: Version
siac_cqs_snapshot_cta_v3_1.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
siac_cqs_snapshot_cta_v3_1.version.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v3_1.version.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v3_1.version.parse(range)
  local display = siac_cqs_snapshot_cta_v3_1.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Siac Cqs Snapshot Cta 3.1
-----------------------------------------------------------------------

-- ***********************************************************************
-- Odd Lot Quote Snapshot Message: Reports Odd Lot quotes for each Participant via repeating Odd Lot
-- Quote Appendages, all bids first followed by all offers

siac_cqs_snapshot_cta_v3_1.odd_lot_quote_snapshot_message = {}

-- Size: Odd Lot Quote Snapshot Message
siac_cqs_snapshot_cta_v3_1.odd_lot_quote_snapshot_message.size =
  siac_cqs_snapshot_cta_v3_1.participant_id.size + 
  siac_cqs_snapshot_cta_v3_1.security_symbol.size + 
  siac_cqs_snapshot_cta_v3_1.count_of_odd_lot_bid_appendages.size + 
  siac_cqs_snapshot_cta_v3_1.count_of_odd_lot_offer_appendages.size

-- Display: Odd Lot Quote Snapshot Message
siac_cqs_snapshot_cta_v3_1.odd_lot_quote_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Odd Lot Quote Snapshot Message
siac_cqs_snapshot_cta_v3_1.odd_lot_quote_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_snapshot_cta_v3_1.participant_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_snapshot_cta_v3_1.security_symbol.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Bid Appendages: Byte
  index, count_of_odd_lot_bid_appendages = siac_cqs_snapshot_cta_v3_1.count_of_odd_lot_bid_appendages.dissect(buffer, index, packet, parent)

  -- Count Of Odd Lot Offer Appendages: Byte
  index, count_of_odd_lot_offer_appendages = siac_cqs_snapshot_cta_v3_1.count_of_odd_lot_offer_appendages.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Odd Lot Quote Snapshot Message
siac_cqs_snapshot_cta_v3_1.odd_lot_quote_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.odd_lot_quote_snapshot_message, buffer(offset, 0))
    local index = siac_cqs_snapshot_cta_v3_1.odd_lot_quote_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_snapshot_cta_v3_1.odd_lot_quote_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_snapshot_cta_v3_1.odd_lot_quote_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Finra Snapshot Message: SIP generated message reporting FINRA Best Bid and Offer (FBBO)

siac_cqs_snapshot_cta_v3_1.finra_snapshot_message = {}

-- Size: Finra Snapshot Message
siac_cqs_snapshot_cta_v3_1.finra_snapshot_message.size =
  siac_cqs_snapshot_cta_v3_1.participant_id.size + 
  siac_cqs_snapshot_cta_v3_1.security_symbol.size + 
  siac_cqs_snapshot_cta_v3_1.finra_best_bid_quote_condition.size + 
  siac_cqs_snapshot_cta_v3_1.finra_best_bid_price.size + 
  siac_cqs_snapshot_cta_v3_1.finra_best_bid_size.size + 
  siac_cqs_snapshot_cta_v3_1.finra_best_bid_market_maker_id.size + 
  siac_cqs_snapshot_cta_v3_1.finra_best_offer_quote_condition.size + 
  siac_cqs_snapshot_cta_v3_1.finra_best_offer_price.size + 
  siac_cqs_snapshot_cta_v3_1.finra_best_offer_size.size + 
  siac_cqs_snapshot_cta_v3_1.finra_best_offer_market_maker_id.size + 
  siac_cqs_snapshot_cta_v3_1.finra_bbo_luld_indicator.size + 
  siac_cqs_snapshot_cta_v3_1.high_indication_price.size + 
  siac_cqs_snapshot_cta_v3_1.low_indication_price.size + 
  siac_cqs_snapshot_cta_v3_1.halt_reason.size

-- Display: Finra Snapshot Message
siac_cqs_snapshot_cta_v3_1.finra_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Finra Snapshot Message
siac_cqs_snapshot_cta_v3_1.finra_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_snapshot_cta_v3_1.participant_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_snapshot_cta_v3_1.security_symbol.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Quote Condition: Char
  index, finra_best_bid_quote_condition = siac_cqs_snapshot_cta_v3_1.finra_best_bid_quote_condition.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Price: Long
  index, finra_best_bid_price = siac_cqs_snapshot_cta_v3_1.finra_best_bid_price.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Size: Integer
  index, finra_best_bid_size = siac_cqs_snapshot_cta_v3_1.finra_best_bid_size.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Market Maker Id: Char[]
  index, finra_best_bid_market_maker_id = siac_cqs_snapshot_cta_v3_1.finra_best_bid_market_maker_id.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Quote Condition: Char
  index, finra_best_offer_quote_condition = siac_cqs_snapshot_cta_v3_1.finra_best_offer_quote_condition.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Price: Long
  index, finra_best_offer_price = siac_cqs_snapshot_cta_v3_1.finra_best_offer_price.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Size: Integer
  index, finra_best_offer_size = siac_cqs_snapshot_cta_v3_1.finra_best_offer_size.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Market Maker Id: Char[]
  index, finra_best_offer_market_maker_id = siac_cqs_snapshot_cta_v3_1.finra_best_offer_market_maker_id.dissect(buffer, index, packet, parent)

  -- Finra Bbo Luld Indicator: Char
  index, finra_bbo_luld_indicator = siac_cqs_snapshot_cta_v3_1.finra_bbo_luld_indicator.dissect(buffer, index, packet, parent)

  -- High Indication Price: Long
  index, high_indication_price = siac_cqs_snapshot_cta_v3_1.high_indication_price.dissect(buffer, index, packet, parent)

  -- Low Indication Price: Long
  index, low_indication_price = siac_cqs_snapshot_cta_v3_1.low_indication_price.dissect(buffer, index, packet, parent)

  -- Halt Reason: Char
  index, halt_reason = siac_cqs_snapshot_cta_v3_1.halt_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Finra Snapshot Message
siac_cqs_snapshot_cta_v3_1.finra_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.finra_snapshot_message, buffer(offset, 0))
    local index = siac_cqs_snapshot_cta_v3_1.finra_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_snapshot_cta_v3_1.finra_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_snapshot_cta_v3_1.finra_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Participant Snapshot Message: SIP generated message reporting latest participant quote, LULD
-- indicator, price and trading range indications, and halt reason per symbol

siac_cqs_snapshot_cta_v3_1.participant_snapshot_message = {}

-- Size: Participant Snapshot Message
siac_cqs_snapshot_cta_v3_1.participant_snapshot_message.size =
  siac_cqs_snapshot_cta_v3_1.participant_id.size + 
  siac_cqs_snapshot_cta_v3_1.security_symbol.size + 
  siac_cqs_snapshot_cta_v3_1.quote_condition.size + 
  siac_cqs_snapshot_cta_v3_1.round_lot_bid_price.size + 
  siac_cqs_snapshot_cta_v3_1.round_lot_bid_size.size + 
  siac_cqs_snapshot_cta_v3_1.round_lot_offer_price.size + 
  siac_cqs_snapshot_cta_v3_1.round_lot_offer_size.size + 
  siac_cqs_snapshot_cta_v3_1.retail_interest_indicator.size + 
  siac_cqs_snapshot_cta_v3_1.settlement_condition.size + 
  siac_cqs_snapshot_cta_v3_1.market_condition.size + 
  siac_cqs_snapshot_cta_v3_1.limit_up_limit_down_luld_indicator.size + 
  siac_cqs_snapshot_cta_v3_1.high_indication_price.size + 
  siac_cqs_snapshot_cta_v3_1.low_indication_price.size + 
  siac_cqs_snapshot_cta_v3_1.halt_reason.size

-- Display: Participant Snapshot Message
siac_cqs_snapshot_cta_v3_1.participant_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Participant Snapshot Message
siac_cqs_snapshot_cta_v3_1.participant_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_snapshot_cta_v3_1.participant_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_snapshot_cta_v3_1.security_symbol.dissect(buffer, index, packet, parent)

  -- Quote Condition: Char
  index, quote_condition = siac_cqs_snapshot_cta_v3_1.quote_condition.dissect(buffer, index, packet, parent)

  -- Round Lot Bid Price: Long
  index, round_lot_bid_price = siac_cqs_snapshot_cta_v3_1.round_lot_bid_price.dissect(buffer, index, packet, parent)

  -- Round Lot Bid Size: Integer
  index, round_lot_bid_size = siac_cqs_snapshot_cta_v3_1.round_lot_bid_size.dissect(buffer, index, packet, parent)

  -- Round Lot Offer Price: Long
  index, round_lot_offer_price = siac_cqs_snapshot_cta_v3_1.round_lot_offer_price.dissect(buffer, index, packet, parent)

  -- Round Lot Offer Size: Integer
  index, round_lot_offer_size = siac_cqs_snapshot_cta_v3_1.round_lot_offer_size.dissect(buffer, index, packet, parent)

  -- Retail Interest Indicator: Char
  index, retail_interest_indicator = siac_cqs_snapshot_cta_v3_1.retail_interest_indicator.dissect(buffer, index, packet, parent)

  -- Settlement Condition: Char
  index, settlement_condition = siac_cqs_snapshot_cta_v3_1.settlement_condition.dissect(buffer, index, packet, parent)

  -- Market Condition: Char
  index, market_condition = siac_cqs_snapshot_cta_v3_1.market_condition.dissect(buffer, index, packet, parent)

  -- Limit Up Limit Down Luld Indicator: Char
  index, limit_up_limit_down_luld_indicator = siac_cqs_snapshot_cta_v3_1.limit_up_limit_down_luld_indicator.dissect(buffer, index, packet, parent)

  -- High Indication Price: Long
  index, high_indication_price = siac_cqs_snapshot_cta_v3_1.high_indication_price.dissect(buffer, index, packet, parent)

  -- Low Indication Price: Long
  index, low_indication_price = siac_cqs_snapshot_cta_v3_1.low_indication_price.dissect(buffer, index, packet, parent)

  -- Halt Reason: Char
  index, halt_reason = siac_cqs_snapshot_cta_v3_1.halt_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Participant Snapshot Message
siac_cqs_snapshot_cta_v3_1.participant_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.participant_snapshot_message, buffer(offset, 0))
    local index = siac_cqs_snapshot_cta_v3_1.participant_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_snapshot_cta_v3_1.participant_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_snapshot_cta_v3_1.participant_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Consolidated Snapshot Message A: SIP generated message reporting latest LULD price bands, auction
-- information, NBBO, BOLO and other per-symbol data at the time Snapshot is generated

siac_cqs_snapshot_cta_v3_1.consolidated_snapshot_message_a = {}

-- Size: Consolidated Snapshot Message A
siac_cqs_snapshot_cta_v3_1.consolidated_snapshot_message_a.size =
  siac_cqs_snapshot_cta_v3_1.participant_id.size + 
  siac_cqs_snapshot_cta_v3_1.security_symbol.size + 
  siac_cqs_snapshot_cta_v3_1.instrument_type.size + 
  siac_cqs_snapshot_cta_v3_1.lower_limit_price_band.size + 
  siac_cqs_snapshot_cta_v3_1.upper_limit_price_band.size + 
  siac_cqs_snapshot_cta_v3_1.auction_collar_reference_price.size + 
  siac_cqs_snapshot_cta_v3_1.auction_collar_upper_threshold_price.size + 
  siac_cqs_snapshot_cta_v3_1.auction_collar_lower_threshold_price.size + 
  siac_cqs_snapshot_cta_v3_1.number_of_extensions.size + 
  siac_cqs_snapshot_cta_v3_1.national_best_bid_participant_id.size + 
  siac_cqs_snapshot_cta_v3_1.national_best_bid_quote_condition.size + 
  siac_cqs_snapshot_cta_v3_1.national_best_bid_price.size + 
  siac_cqs_snapshot_cta_v3_1.national_best_bid_size.size + 
  siac_cqs_snapshot_cta_v3_1.finra_best_bid_market_maker_id.size + 
  siac_cqs_snapshot_cta_v3_1.national_best_offer_participant_id.size + 
  siac_cqs_snapshot_cta_v3_1.national_best_offer_quote_condition.size + 
  siac_cqs_snapshot_cta_v3_1.national_best_offer_price.size + 
  siac_cqs_snapshot_cta_v3_1.national_best_offer_size.size + 
  siac_cqs_snapshot_cta_v3_1.finra_best_offer_market_maker_id.size + 
  siac_cqs_snapshot_cta_v3_1.national_bbo_luld_indicator.size + 
  siac_cqs_snapshot_cta_v3_1.primary_listing_market_participant_id.size + 
  siac_cqs_snapshot_cta_v3_1.financial_status_indicator.size + 
  siac_cqs_snapshot_cta_v3_1.short_sale_restriction_indicator.size + 
  siac_cqs_snapshot_cta_v3_1.halt_reason.size + 
  siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_participant_id.size + 
  siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_price.size + 
  siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_size.size + 
  siac_cqs_snapshot_cta_v3_1.odd_lot_finra_best_bid_market_maker_id.size + 
  siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_participant_id.size + 
  siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_price.size + 
  siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_size.size + 
  siac_cqs_snapshot_cta_v3_1.odd_lot_finra_best_offer_market_maker_id.size

-- Display: Consolidated Snapshot Message A
siac_cqs_snapshot_cta_v3_1.consolidated_snapshot_message_a.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Snapshot Message A
siac_cqs_snapshot_cta_v3_1.consolidated_snapshot_message_a.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_snapshot_cta_v3_1.participant_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_snapshot_cta_v3_1.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cqs_snapshot_cta_v3_1.instrument_type.dissect(buffer, index, packet, parent)

  -- Lower Limit Price Band: Long
  index, lower_limit_price_band = siac_cqs_snapshot_cta_v3_1.lower_limit_price_band.dissect(buffer, index, packet, parent)

  -- Upper Limit Price Band: Long
  index, upper_limit_price_band = siac_cqs_snapshot_cta_v3_1.upper_limit_price_band.dissect(buffer, index, packet, parent)

  -- Auction Collar Reference Price: Long
  index, auction_collar_reference_price = siac_cqs_snapshot_cta_v3_1.auction_collar_reference_price.dissect(buffer, index, packet, parent)

  -- Auction Collar Upper Threshold Price: Long
  index, auction_collar_upper_threshold_price = siac_cqs_snapshot_cta_v3_1.auction_collar_upper_threshold_price.dissect(buffer, index, packet, parent)

  -- Auction Collar Lower Threshold Price: Long
  index, auction_collar_lower_threshold_price = siac_cqs_snapshot_cta_v3_1.auction_collar_lower_threshold_price.dissect(buffer, index, packet, parent)

  -- Number Of Extensions: Byte
  index, number_of_extensions = siac_cqs_snapshot_cta_v3_1.number_of_extensions.dissect(buffer, index, packet, parent)

  -- National Best Bid Participant Id: Char
  index, national_best_bid_participant_id = siac_cqs_snapshot_cta_v3_1.national_best_bid_participant_id.dissect(buffer, index, packet, parent)

  -- National Best Bid Quote Condition: Char
  index, national_best_bid_quote_condition = siac_cqs_snapshot_cta_v3_1.national_best_bid_quote_condition.dissect(buffer, index, packet, parent)

  -- National Best Bid Price: Long
  index, national_best_bid_price = siac_cqs_snapshot_cta_v3_1.national_best_bid_price.dissect(buffer, index, packet, parent)

  -- National Best Bid Size: Integer
  index, national_best_bid_size = siac_cqs_snapshot_cta_v3_1.national_best_bid_size.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Market Maker Id: Char[]
  index, finra_best_bid_market_maker_id = siac_cqs_snapshot_cta_v3_1.finra_best_bid_market_maker_id.dissect(buffer, index, packet, parent)

  -- National Best Offer Participant Id: Char
  index, national_best_offer_participant_id = siac_cqs_snapshot_cta_v3_1.national_best_offer_participant_id.dissect(buffer, index, packet, parent)

  -- National Best Offer Quote Condition: Char
  index, national_best_offer_quote_condition = siac_cqs_snapshot_cta_v3_1.national_best_offer_quote_condition.dissect(buffer, index, packet, parent)

  -- National Best Offer Price: Long
  index, national_best_offer_price = siac_cqs_snapshot_cta_v3_1.national_best_offer_price.dissect(buffer, index, packet, parent)

  -- National Best Offer Size: Integer
  index, national_best_offer_size = siac_cqs_snapshot_cta_v3_1.national_best_offer_size.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Market Maker Id: Char[]
  index, finra_best_offer_market_maker_id = siac_cqs_snapshot_cta_v3_1.finra_best_offer_market_maker_id.dissect(buffer, index, packet, parent)

  -- National Bbo Luld Indicator: Char
  index, national_bbo_luld_indicator = siac_cqs_snapshot_cta_v3_1.national_bbo_luld_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cqs_snapshot_cta_v3_1.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cqs_snapshot_cta_v3_1.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cqs_snapshot_cta_v3_1.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Halt Reason: Char
  index, halt_reason = siac_cqs_snapshot_cta_v3_1.halt_reason.dissect(buffer, index, packet, parent)

  -- Odd Lot Best Bid Participant Id: Char
  index, odd_lot_best_bid_participant_id = siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_participant_id.dissect(buffer, index, packet, parent)

  -- Odd Lot Best Bid Quote Price: Long
  index, odd_lot_best_bid_quote_price = siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_price.dissect(buffer, index, packet, parent)

  -- Odd Lot Best Bid Quote Size: Byte
  index, odd_lot_best_bid_quote_size = siac_cqs_snapshot_cta_v3_1.odd_lot_best_bid_quote_size.dissect(buffer, index, packet, parent)

  -- Odd Lot Finra Best Bid Market Maker Id: Char[]
  index, odd_lot_finra_best_bid_market_maker_id = siac_cqs_snapshot_cta_v3_1.odd_lot_finra_best_bid_market_maker_id.dissect(buffer, index, packet, parent)

  -- Odd Lot Best Offer Participant Id: Char
  index, odd_lot_best_offer_participant_id = siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_participant_id.dissect(buffer, index, packet, parent)

  -- Odd Lot Best Offer Quote Price: Long
  index, odd_lot_best_offer_quote_price = siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_price.dissect(buffer, index, packet, parent)

  -- Odd Lot Best Offer Quote Size: Byte
  index, odd_lot_best_offer_quote_size = siac_cqs_snapshot_cta_v3_1.odd_lot_best_offer_quote_size.dissect(buffer, index, packet, parent)

  -- Odd Lot Finra Best Offer Market Maker Id: Char[]
  index, odd_lot_finra_best_offer_market_maker_id = siac_cqs_snapshot_cta_v3_1.odd_lot_finra_best_offer_market_maker_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated Snapshot Message A
siac_cqs_snapshot_cta_v3_1.consolidated_snapshot_message_a.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.consolidated_snapshot_message_a, buffer(offset, 0))
    local index = siac_cqs_snapshot_cta_v3_1.consolidated_snapshot_message_a.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_snapshot_cta_v3_1.consolidated_snapshot_message_a.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_snapshot_cta_v3_1.consolidated_snapshot_message_a.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Consolidated Snapshot Message C: SIP generated message reporting latest LULD price bands, auction
-- information, NBBO, and other per-symbol data at the time Snapshot is generated

siac_cqs_snapshot_cta_v3_1.consolidated_snapshot_message_c = {}

-- Size: Consolidated Snapshot Message C
siac_cqs_snapshot_cta_v3_1.consolidated_snapshot_message_c.size =
  siac_cqs_snapshot_cta_v3_1.participant_id.size + 
  siac_cqs_snapshot_cta_v3_1.security_symbol.size + 
  siac_cqs_snapshot_cta_v3_1.instrument_type.size + 
  siac_cqs_snapshot_cta_v3_1.lower_limit_price_band.size + 
  siac_cqs_snapshot_cta_v3_1.upper_limit_price_band.size + 
  siac_cqs_snapshot_cta_v3_1.auction_collar_reference_price.size + 
  siac_cqs_snapshot_cta_v3_1.auction_collar_upper_threshold_price.size + 
  siac_cqs_snapshot_cta_v3_1.auction_collar_lower_threshold_price.size + 
  siac_cqs_snapshot_cta_v3_1.number_of_extensions.size + 
  siac_cqs_snapshot_cta_v3_1.national_best_bid_participant_id.size + 
  siac_cqs_snapshot_cta_v3_1.national_best_bid_quote_condition.size + 
  siac_cqs_snapshot_cta_v3_1.national_best_bid_price.size + 
  siac_cqs_snapshot_cta_v3_1.national_best_bid_size.size + 
  siac_cqs_snapshot_cta_v3_1.finra_best_bid_market_maker_id.size + 
  siac_cqs_snapshot_cta_v3_1.national_best_offer_participant_id.size + 
  siac_cqs_snapshot_cta_v3_1.national_best_offer_quote_condition.size + 
  siac_cqs_snapshot_cta_v3_1.national_best_offer_price.size + 
  siac_cqs_snapshot_cta_v3_1.national_best_offer_size.size + 
  siac_cqs_snapshot_cta_v3_1.finra_best_offer_market_maker_id.size + 
  siac_cqs_snapshot_cta_v3_1.national_bbo_luld_indicator.size + 
  siac_cqs_snapshot_cta_v3_1.primary_listing_market_participant_id.size + 
  siac_cqs_snapshot_cta_v3_1.financial_status_indicator.size + 
  siac_cqs_snapshot_cta_v3_1.short_sale_restriction_indicator.size + 
  siac_cqs_snapshot_cta_v3_1.halt_reason.size + 
  siac_cqs_snapshot_cta_v3_1.reserved_3.size

-- Display: Consolidated Snapshot Message C
siac_cqs_snapshot_cta_v3_1.consolidated_snapshot_message_c.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Snapshot Message C
siac_cqs_snapshot_cta_v3_1.consolidated_snapshot_message_c.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_snapshot_cta_v3_1.participant_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_snapshot_cta_v3_1.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cqs_snapshot_cta_v3_1.instrument_type.dissect(buffer, index, packet, parent)

  -- Lower Limit Price Band: Long
  index, lower_limit_price_band = siac_cqs_snapshot_cta_v3_1.lower_limit_price_band.dissect(buffer, index, packet, parent)

  -- Upper Limit Price Band: Long
  index, upper_limit_price_band = siac_cqs_snapshot_cta_v3_1.upper_limit_price_band.dissect(buffer, index, packet, parent)

  -- Auction Collar Reference Price: Long
  index, auction_collar_reference_price = siac_cqs_snapshot_cta_v3_1.auction_collar_reference_price.dissect(buffer, index, packet, parent)

  -- Auction Collar Upper Threshold Price: Long
  index, auction_collar_upper_threshold_price = siac_cqs_snapshot_cta_v3_1.auction_collar_upper_threshold_price.dissect(buffer, index, packet, parent)

  -- Auction Collar Lower Threshold Price: Long
  index, auction_collar_lower_threshold_price = siac_cqs_snapshot_cta_v3_1.auction_collar_lower_threshold_price.dissect(buffer, index, packet, parent)

  -- Number Of Extensions: Byte
  index, number_of_extensions = siac_cqs_snapshot_cta_v3_1.number_of_extensions.dissect(buffer, index, packet, parent)

  -- National Best Bid Participant Id: Char
  index, national_best_bid_participant_id = siac_cqs_snapshot_cta_v3_1.national_best_bid_participant_id.dissect(buffer, index, packet, parent)

  -- National Best Bid Quote Condition: Char
  index, national_best_bid_quote_condition = siac_cqs_snapshot_cta_v3_1.national_best_bid_quote_condition.dissect(buffer, index, packet, parent)

  -- National Best Bid Price: Long
  index, national_best_bid_price = siac_cqs_snapshot_cta_v3_1.national_best_bid_price.dissect(buffer, index, packet, parent)

  -- National Best Bid Size: Integer
  index, national_best_bid_size = siac_cqs_snapshot_cta_v3_1.national_best_bid_size.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Market Maker Id: Char[]
  index, finra_best_bid_market_maker_id = siac_cqs_snapshot_cta_v3_1.finra_best_bid_market_maker_id.dissect(buffer, index, packet, parent)

  -- National Best Offer Participant Id: Char
  index, national_best_offer_participant_id = siac_cqs_snapshot_cta_v3_1.national_best_offer_participant_id.dissect(buffer, index, packet, parent)

  -- National Best Offer Quote Condition: Char
  index, national_best_offer_quote_condition = siac_cqs_snapshot_cta_v3_1.national_best_offer_quote_condition.dissect(buffer, index, packet, parent)

  -- National Best Offer Price: Long
  index, national_best_offer_price = siac_cqs_snapshot_cta_v3_1.national_best_offer_price.dissect(buffer, index, packet, parent)

  -- National Best Offer Size: Integer
  index, national_best_offer_size = siac_cqs_snapshot_cta_v3_1.national_best_offer_size.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Market Maker Id: Char[]
  index, finra_best_offer_market_maker_id = siac_cqs_snapshot_cta_v3_1.finra_best_offer_market_maker_id.dissect(buffer, index, packet, parent)

  -- National Bbo Luld Indicator: Char
  index, national_bbo_luld_indicator = siac_cqs_snapshot_cta_v3_1.national_bbo_luld_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cqs_snapshot_cta_v3_1.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cqs_snapshot_cta_v3_1.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cqs_snapshot_cta_v3_1.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Halt Reason: Char
  index, halt_reason = siac_cqs_snapshot_cta_v3_1.halt_reason.dissect(buffer, index, packet, parent)

  -- Reserved 3: Char[]
  if show.padding then
    index, reserved_3 = siac_cqs_snapshot_cta_v3_1.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cqs_snapshot_cta_v3_1.reserved_3.size
  end

  return index
end

-- Dissect: Consolidated Snapshot Message C
siac_cqs_snapshot_cta_v3_1.consolidated_snapshot_message_c.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.consolidated_snapshot_message_c, buffer(offset, 0))
    local index = siac_cqs_snapshot_cta_v3_1.consolidated_snapshot_message_c.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_snapshot_cta_v3_1.consolidated_snapshot_message_c.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_snapshot_cta_v3_1.consolidated_snapshot_message_c.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Wide Circuit Breaker Decline Level Status Snapshot Message: Reports the calculated Level
-- 1, Level 2 and Level 3 threshold values for the current trading day necessary to trigger a
-- circuit breaker

siac_cqs_snapshot_cta_v3_1.market_wide_circuit_breaker_decline_level_status_snapshot_message = {}

-- Size: Market Wide Circuit Breaker Decline Level Status Snapshot Message
siac_cqs_snapshot_cta_v3_1.market_wide_circuit_breaker_decline_level_status_snapshot_message.size =
  siac_cqs_snapshot_cta_v3_1.participant_id.size + 
  siac_cqs_snapshot_cta_v3_1.mwcb_level_1.size + 
  siac_cqs_snapshot_cta_v3_1.mwcb_level_2.size + 
  siac_cqs_snapshot_cta_v3_1.mwcb_level_3.size + 
  siac_cqs_snapshot_cta_v3_1.reserved.size

-- Display: Market Wide Circuit Breaker Decline Level Status Snapshot Message
siac_cqs_snapshot_cta_v3_1.market_wide_circuit_breaker_decline_level_status_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Wide Circuit Breaker Decline Level Status Snapshot Message
siac_cqs_snapshot_cta_v3_1.market_wide_circuit_breaker_decline_level_status_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_snapshot_cta_v3_1.participant_id.dissect(buffer, index, packet, parent)

  -- Mwcb Level 1: Signed Long
  index, mwcb_level_1 = siac_cqs_snapshot_cta_v3_1.mwcb_level_1.dissect(buffer, index, packet, parent)

  -- Mwcb Level 2: Signed Long
  index, mwcb_level_2 = siac_cqs_snapshot_cta_v3_1.mwcb_level_2.dissect(buffer, index, packet, parent)

  -- Mwcb Level 3: Signed Long
  index, mwcb_level_3 = siac_cqs_snapshot_cta_v3_1.mwcb_level_3.dissect(buffer, index, packet, parent)

  -- Reserved: Char
  if show.padding then
    index, reserved = siac_cqs_snapshot_cta_v3_1.reserved.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cqs_snapshot_cta_v3_1.reserved.size
  end

  return index
end

-- Dissect: Market Wide Circuit Breaker Decline Level Status Snapshot Message
siac_cqs_snapshot_cta_v3_1.market_wide_circuit_breaker_decline_level_status_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.market_wide_circuit_breaker_decline_level_status_snapshot_message, buffer(offset, 0))
    local index = siac_cqs_snapshot_cta_v3_1.market_wide_circuit_breaker_decline_level_status_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_snapshot_cta_v3_1.market_wide_circuit_breaker_decline_level_status_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_snapshot_cta_v3_1.market_wide_circuit_breaker_decline_level_status_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Reference Data Message: Contains the latest symbol configuration details at the time
-- Snapshot is generated

siac_cqs_snapshot_cta_v3_1.symbol_reference_data_message = {}

-- Size: Symbol Reference Data Message
siac_cqs_snapshot_cta_v3_1.symbol_reference_data_message.size =
  siac_cqs_snapshot_cta_v3_1.participant_id.size + 
  siac_cqs_snapshot_cta_v3_1.security_symbol.size + 
  siac_cqs_snapshot_cta_v3_1.prior_security_symbol.size + 
  siac_cqs_snapshot_cta_v3_1.primary_listing_market_participant_id.size + 
  siac_cqs_snapshot_cta_v3_1.primary_listing_market_previous_closing_price.size + 
  siac_cqs_snapshot_cta_v3_1.consolidated_closing_price.size + 
  siac_cqs_snapshot_cta_v3_1.round_lot_size.size + 
  siac_cqs_snapshot_cta_v3_1.minimum_price_increment_indicator.size + 
  siac_cqs_snapshot_cta_v3_1.luld_tier.size + 
  siac_cqs_snapshot_cta_v3_1.luld_leverage_ratio.size + 
  siac_cqs_snapshot_cta_v3_1.test.size + 
  siac_cqs_snapshot_cta_v3_1.ipo.size + 
  siac_cqs_snapshot_cta_v3_1.financial_status_indicator.size + 
  siac_cqs_snapshot_cta_v3_1.short_sale_restriction_indicator.size + 
  siac_cqs_snapshot_cta_v3_1.halt_reason.size + 
  siac_cqs_snapshot_cta_v3_1.instrument_type.size + 
  siac_cqs_snapshot_cta_v3_1.reserved.size + 
  siac_cqs_snapshot_cta_v3_1.second_reserved.size + 
  siac_cqs_snapshot_cta_v3_1.reserved_128.size

-- Display: Symbol Reference Data Message
siac_cqs_snapshot_cta_v3_1.symbol_reference_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Reference Data Message
siac_cqs_snapshot_cta_v3_1.symbol_reference_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_snapshot_cta_v3_1.participant_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_snapshot_cta_v3_1.security_symbol.dissect(buffer, index, packet, parent)

  -- Prior Security Symbol: Char[]
  index, prior_security_symbol = siac_cqs_snapshot_cta_v3_1.prior_security_symbol.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cqs_snapshot_cta_v3_1.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Previous Closing Price: Long
  index, primary_listing_market_previous_closing_price = siac_cqs_snapshot_cta_v3_1.primary_listing_market_previous_closing_price.dissect(buffer, index, packet, parent)

  -- Consolidated Closing Price: Long
  index, consolidated_closing_price = siac_cqs_snapshot_cta_v3_1.consolidated_closing_price.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Short
  index, round_lot_size = siac_cqs_snapshot_cta_v3_1.round_lot_size.dissect(buffer, index, packet, parent)

  -- Minimum Price Increment Indicator: Char
  index, minimum_price_increment_indicator = siac_cqs_snapshot_cta_v3_1.minimum_price_increment_indicator.dissect(buffer, index, packet, parent)

  -- Luld Tier: Char
  index, luld_tier = siac_cqs_snapshot_cta_v3_1.luld_tier.dissect(buffer, index, packet, parent)

  -- Luld Leverage Ratio: Integer
  index, luld_leverage_ratio = siac_cqs_snapshot_cta_v3_1.luld_leverage_ratio.dissect(buffer, index, packet, parent)

  -- Test: Char
  index, test = siac_cqs_snapshot_cta_v3_1.test.dissect(buffer, index, packet, parent)

  -- Ipo: Char
  index, ipo = siac_cqs_snapshot_cta_v3_1.ipo.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cqs_snapshot_cta_v3_1.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cqs_snapshot_cta_v3_1.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Halt Reason: Char
  index, halt_reason = siac_cqs_snapshot_cta_v3_1.halt_reason.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cqs_snapshot_cta_v3_1.instrument_type.dissect(buffer, index, packet, parent)

  -- Reserved: Char
  if show.padding then
    index, reserved = siac_cqs_snapshot_cta_v3_1.reserved.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cqs_snapshot_cta_v3_1.reserved.size
  end

  -- Second Reserved: Char
  if show.padding then
    index, second_reserved = siac_cqs_snapshot_cta_v3_1.second_reserved.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cqs_snapshot_cta_v3_1.second_reserved.size
  end

  -- Reserved 128: Char[]
  if show.padding then
    index, reserved_128 = siac_cqs_snapshot_cta_v3_1.reserved_128.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cqs_snapshot_cta_v3_1.reserved_128.size
  end

  return index
end

-- Dissect: Symbol Reference Data Message
siac_cqs_snapshot_cta_v3_1.symbol_reference_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.symbol_reference_data_message, buffer(offset, 0))
    local index = siac_cqs_snapshot_cta_v3_1.symbol_reference_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_snapshot_cta_v3_1.symbol_reference_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_snapshot_cta_v3_1.symbol_reference_data_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Line Integrity Message: Sent to verify continued integrity of multicast transmission

siac_cqs_snapshot_cta_v3_1.line_integrity_message = {}

-- Size: Line Integrity Message
siac_cqs_snapshot_cta_v3_1.line_integrity_message.size =
  siac_cqs_snapshot_cta_v3_1.participant_id.size

-- Display: Line Integrity Message
siac_cqs_snapshot_cta_v3_1.line_integrity_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Line Integrity Message
siac_cqs_snapshot_cta_v3_1.line_integrity_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_snapshot_cta_v3_1.participant_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Line Integrity Message
siac_cqs_snapshot_cta_v3_1.line_integrity_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.line_integrity_message, buffer(offset, 0))
    local index = siac_cqs_snapshot_cta_v3_1.line_integrity_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_snapshot_cta_v3_1.line_integrity_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_snapshot_cta_v3_1.line_integrity_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Message Payload: Branch

siac_cqs_snapshot_cta_v3_1.snapshot_message_payload = {}

-- Dispatch: Snapshot Message Payload
siac_cqs_snapshot_cta_v3_1.snapshot_message_payload.dispatch = {
  ["T"] = siac_cqs_snapshot_cta_v3_1.line_integrity_message.dissect,
  ["S"] = siac_cqs_snapshot_cta_v3_1.symbol_reference_data_message.dissect,
  ["K"] = siac_cqs_snapshot_cta_v3_1.market_wide_circuit_breaker_decline_level_status_snapshot_message.dissect,
  ["C"] = siac_cqs_snapshot_cta_v3_1.consolidated_snapshot_message_c.dissect,
  ["A"] = siac_cqs_snapshot_cta_v3_1.consolidated_snapshot_message_a.dissect,
  ["P"] = siac_cqs_snapshot_cta_v3_1.participant_snapshot_message.dissect,
  ["F"] = siac_cqs_snapshot_cta_v3_1.finra_snapshot_message.dissect,
  ["O"] = siac_cqs_snapshot_cta_v3_1.odd_lot_quote_snapshot_message.dissect,
}

-- Dissect: Snapshot Message Payload
siac_cqs_snapshot_cta_v3_1.snapshot_message_payload.dissect = function(buffer, offset, packet, parent, snapshot_message_type)
  local dissect = siac_cqs_snapshot_cta_v3_1.snapshot_message_payload.dispatch[snapshot_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Snapshot Message: Snapshot Messages

siac_cqs_snapshot_cta_v3_1.snapshot_message = {}

-- Calculate size of: Snapshot Message
siac_cqs_snapshot_cta_v3_1.snapshot_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_snapshot_cta_v3_1.snapshot_message_type.size

  -- Calculate runtime size of Snapshot Message Payload field
  local snapshot_message_payload_offset = offset + index
  local snapshot_message_payload_type = buffer(snapshot_message_payload_offset - 1, 1):string()
  index = index + siac_cqs_snapshot_cta_v3_1.snapshot_message_payload.size(buffer, snapshot_message_payload_offset, snapshot_message_payload_type)

  return index
end

-- Display: Snapshot Message
siac_cqs_snapshot_cta_v3_1.snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Message
siac_cqs_snapshot_cta_v3_1.snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Snapshot Message Type: 1 Byte Ascii String
  index, snapshot_message_type = siac_cqs_snapshot_cta_v3_1.snapshot_message_type.dissect(buffer, index, packet, parent)

  -- Snapshot Message Payload: Runtime Type with 8 branches
  index = siac_cqs_snapshot_cta_v3_1.snapshot_message_payload.dissect(buffer, index, packet, parent, snapshot_message_type)

  return index
end

-- Dissect: Snapshot Message
siac_cqs_snapshot_cta_v3_1.snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.snapshot_message, buffer(offset, 0))
    local index = siac_cqs_snapshot_cta_v3_1.snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_snapshot_cta_v3_1.snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_snapshot_cta_v3_1.snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Category Payload: Branch

siac_cqs_snapshot_cta_v3_1.category_payload = {}

-- Dispatch: Category Payload
siac_cqs_snapshot_cta_v3_1.category_payload.dispatch = {
  ["R"] = siac_cqs_snapshot_cta_v3_1.snapshot_message.dissect,
}

-- Dissect: Category Payload
siac_cqs_snapshot_cta_v3_1.category_payload.dissect = function(buffer, offset, packet, parent, message_category)
  local dissect = siac_cqs_snapshot_cta_v3_1.category_payload.dispatch[message_category]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message: Repeating message block

siac_cqs_snapshot_cta_v3_1.message = {}

-- Display: Message
siac_cqs_snapshot_cta_v3_1.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
siac_cqs_snapshot_cta_v3_1.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Length: Short
  index, message_length = siac_cqs_snapshot_cta_v3_1.message_length.dissect(buffer, index, packet, parent)

  -- Message Category: 1 Byte Ascii String Enum with 1 values
  index, message_category = siac_cqs_snapshot_cta_v3_1.message_category.dissect(buffer, index, packet, parent)

  -- Category Payload: Runtime Type with 1 branches
  index = siac_cqs_snapshot_cta_v3_1.category_payload.dissect(buffer, index, packet, parent, message_category)

  return index
end

-- Dissect: Message
siac_cqs_snapshot_cta_v3_1.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.headers then
    parent = tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(siac_cqs_snapshot_cta_v3_1.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_siac_cqs_snapshot_cta_v3_1.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_siac_cqs_snapshot_cta_v3_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = siac_cqs_snapshot_cta_v3_1.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(siac_cqs_snapshot_cta_v3_1.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_siac_cqs_snapshot_cta_v3_1.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_siac_cqs_snapshot_cta_v3_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Sip Block Timestamp: Cqs packet timestamp

siac_cqs_snapshot_cta_v3_1.sip_block_timestamp = {}

-- Size: Sip Block Timestamp
siac_cqs_snapshot_cta_v3_1.sip_block_timestamp.size =
  siac_cqs_snapshot_cta_v3_1.seconds.size + 
  siac_cqs_snapshot_cta_v3_1.nanoseconds.size

-- Display: Sip Block Timestamp
siac_cqs_snapshot_cta_v3_1.sip_block_timestamp.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cqs_snapshot_cta_v3_1.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Sip Block Timestamp
siac_cqs_snapshot_cta_v3_1.sip_block_timestamp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: unsigned integer
  index, seconds = siac_cqs_snapshot_cta_v3_1.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: unsigned integer
  index, nanoseconds = siac_cqs_snapshot_cta_v3_1.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local sip_block_timestamp = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, sip_block_timestamp
end

-- Dissect: Sip Block Timestamp
siac_cqs_snapshot_cta_v3_1.sip_block_timestamp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cqs_snapshot_cta_v3_1.sip_block_timestamp.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cqs_snapshot_cta_v3_1.fields.sip_block_timestamp_utc
    if siac_cqs_snapshot_cta_v3_1.timestamp_format == 2 then field = omi_siac_cqs_snapshot_cta_v3_1.fields.sip_block_timestamp end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = siac_cqs_snapshot_cta_v3_1.sip_block_timestamp.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_snapshot_cta_v3_1.sip_block_timestamp.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Block Header: Cqs Snapshot packet header

siac_cqs_snapshot_cta_v3_1.block_header = {}

-- Size: Block Header
siac_cqs_snapshot_cta_v3_1.block_header.size =
  siac_cqs_snapshot_cta_v3_1.version.size + 
  siac_cqs_snapshot_cta_v3_1.block_size.size + 
  siac_cqs_snapshot_cta_v3_1.block_sequence_number.size + 
  siac_cqs_snapshot_cta_v3_1.messages_in_block.size + 
  siac_cqs_snapshot_cta_v3_1.deliveryflag.size + 
  siac_cqs_snapshot_cta_v3_1.lastseqnum.size + 
  siac_cqs_snapshot_cta_v3_1.totpubseqrollover.size + 
  siac_cqs_snapshot_cta_v3_1.sip_block_timestamp.size + 
  siac_cqs_snapshot_cta_v3_1.block_checksum.size

-- Display: Block Header
siac_cqs_snapshot_cta_v3_1.block_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Block Header
siac_cqs_snapshot_cta_v3_1.block_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Version: unsigned integer
  index, version = siac_cqs_snapshot_cta_v3_1.version.dissect(buffer, index, packet, parent)

  -- Block Size: unsigned integer
  index, block_size = siac_cqs_snapshot_cta_v3_1.block_size.dissect(buffer, index, packet, parent)

  -- Block Sequence Number: unsigned integer
  index, block_sequence_number = siac_cqs_snapshot_cta_v3_1.block_sequence_number.dissect(buffer, index, packet, parent)

  -- Messages In Block: unsigned integer
  index, messages_in_block = siac_cqs_snapshot_cta_v3_1.messages_in_block.dissect(buffer, index, packet, parent)

  -- Deliveryflag: unsigned integer
  index, deliveryflag = siac_cqs_snapshot_cta_v3_1.deliveryflag.dissect(buffer, index, packet, parent)

  -- Lastseqnum: unsigned integer
  index, lastseqnum = siac_cqs_snapshot_cta_v3_1.lastseqnum.dissect(buffer, index, packet, parent)

  -- Totpubseqrollover: unsigned integer
  index, totpubseqrollover = siac_cqs_snapshot_cta_v3_1.totpubseqrollover.dissect(buffer, index, packet, parent)

  -- Sip Block Timestamp: Struct of 2 fields
  index, sip_block_timestamp = siac_cqs_snapshot_cta_v3_1.sip_block_timestamp.dissect(buffer, index, packet, parent)

  -- Block Checksum: unsigned integer
  index, block_checksum = siac_cqs_snapshot_cta_v3_1.block_checksum.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Block Header
siac_cqs_snapshot_cta_v3_1.block_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1.fields.block_header, buffer(offset, 0))
    local index = siac_cqs_snapshot_cta_v3_1.block_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_snapshot_cta_v3_1.block_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_snapshot_cta_v3_1.block_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Cqs Udp Packet

siac_cqs_snapshot_cta_v3_1.packet = {}

-- Verify required size of Udp packet
siac_cqs_snapshot_cta_v3_1.packet.requiredsize = function(buffer)
  return buffer:len() >= siac_cqs_snapshot_cta_v3_1.block_header.size
end

-- Dissect Packet
siac_cqs_snapshot_cta_v3_1.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Block Header: Struct of 9 fields
  index, block_header = siac_cqs_snapshot_cta_v3_1.block_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Messages In Block
  local messages_in_block = buffer(index - 17, 1):uint()

  -- Repeating: Message
  for message_index = 1, messages_in_block do

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):uint()

    -- Runtime Size Of: Message
    index, message = siac_cqs_snapshot_cta_v3_1.message.dissect(buffer, index, packet, parent, message_length, message_index)
  end

  -- Runtime optional field: Block Pad Byte
  local block_pad_byte = nil

  local block_pad_byte_exists = (index % 2 ~= 0)

  if block_pad_byte_exists then
    index, block_pad_byte = siac_cqs_snapshot_cta_v3_1.block_pad_byte.dissect(buffer, index, packet, parent)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_siac_cqs_snapshot_cta_v3_1.init()
end

-- Dissector for Siac Cqs Snapshot Cta 3.1
function omi_siac_cqs_snapshot_cta_v3_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_siac_cqs_snapshot_cta_v3_1.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_siac_cqs_snapshot_cta_v3_1, buffer(), omi_siac_cqs_snapshot_cta_v3_1.description, "("..buffer:len().." Bytes)")
  return siac_cqs_snapshot_cta_v3_1.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Siac Cqs Snapshot Cta 3.1 (Udp)
local function omi_siac_cqs_snapshot_cta_v3_1_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not siac_cqs_snapshot_cta_v3_1.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_siac_cqs_snapshot_cta_v3_1
  omi_siac_cqs_snapshot_cta_v3_1.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Siac Cqs Snapshot Cta 3.1
omi_siac_cqs_snapshot_cta_v3_1:register_heuristic("udp", omi_siac_cqs_snapshot_cta_v3_1_udp_heuristic)

-- Register Siac Cqs Snapshot Cta 3.1 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_siac_cqs_snapshot_cta_v3_1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: The Securities Industry Automation Corporation
--   Version: 3.1
--   Date: Thursday, January 29, 2026
--   Specification: CQS_Pillar_Snapshot_Specification.pdf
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
