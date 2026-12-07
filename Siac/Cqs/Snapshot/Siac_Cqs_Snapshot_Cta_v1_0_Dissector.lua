-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Siac Cqs Snapshot Cta 1.0 Protocol
local omi_siac_cqs_snapshot_cta_v1_0 = Proto("Omi.Siac.Cqs.Snapshot.Cta.v1.0", "Siac Cqs Snapshot Cta 1.0")

-- Protocol table
local siac_cqs_snapshot_cta_v1_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Siac Cqs Snapshot Cta 1.0 Fields
omi_siac_cqs_snapshot_cta_v1_0.fields.auction_collar_lower_threshold_price = ProtoField.new("Auction Collar Lower Threshold Price", "siac.cqs.snapshot.cta.v1.0.auctioncollarlowerthresholdprice", ftypes.DOUBLE, nil, nil, nil, "Represents the latest lower threshold price of the Auction Collar")
omi_siac_cqs_snapshot_cta_v1_0.fields.auction_collar_reference_price = ProtoField.new("Auction Collar Reference Price", "siac.cqs.snapshot.cta.v1.0.auctioncollarreferenceprice", ftypes.DOUBLE, nil, nil, nil, "The Auction Collar Reference Price represents the price used by the exchange to establish the Auction Collar.")
omi_siac_cqs_snapshot_cta_v1_0.fields.auction_collar_upper_threshold_price = ProtoField.new("Auction Collar Upper Threshold Price", "siac.cqs.snapshot.cta.v1.0.auctioncollarupperthresholdprice", ftypes.DOUBLE, nil, nil, nil, "Represents the latest upper threshold price of the Auction Collar")
omi_siac_cqs_snapshot_cta_v1_0.fields.bid_price = ProtoField.new("Bid Price", "siac.cqs.snapshot.cta.v1.0.bidprice", ftypes.DOUBLE, nil, nil, nil, "Represents the highest price a prospective buyer is prepared to pay at a particular time for a security")
omi_siac_cqs_snapshot_cta_v1_0.fields.bid_size = ProtoField.new("Bid Size", "siac.cqs.snapshot.cta.v1.0.bidsize", ftypes.UINT32, nil, nil, nil, "The Bid Size identifies the number of round-lots, for a security")
omi_siac_cqs_snapshot_cta_v1_0.fields.block_checksum = ProtoField.new("Block Checksum", "siac.cqs.snapshot.cta.v1.0.blockchecksum", ftypes.UINT16, nil, nil, nil, "Lower 16 Bits Of The 32 Bit Sum Of All Bytes In The Block Excluding The Block Checksum Field")
omi_siac_cqs_snapshot_cta_v1_0.fields.block_pad_byte = ProtoField.new("Block Pad Byte", "siac.cqs.snapshot.cta.v1.0.blockpadbyte", ftypes.UINT8)
omi_siac_cqs_snapshot_cta_v1_0.fields.block_sequence_number = ProtoField.new("Block Sequence Number", "siac.cqs.snapshot.cta.v1.0.blocksequencenumber", ftypes.UINT32, nil, nil, nil, "Packet Sequence Number")
omi_siac_cqs_snapshot_cta_v1_0.fields.block_size = ProtoField.new("Block Size", "siac.cqs.snapshot.cta.v1.0.blocksize", ftypes.UINT16, nil, nil, nil, "Size In Bytes Of Entire Transmission Block")
omi_siac_cqs_snapshot_cta_v1_0.fields.deliveryflag = ProtoField.new("Deliveryflag", "siac.cqs.snapshot.cta.v1.0.deliveryflag", ftypes.UINT8, nil, nil, nil, "Used to identify all messages associated with a specific Snapshot request")
omi_siac_cqs_snapshot_cta_v1_0.fields.financial_status_indicator = ProtoField.new("Financial Status Indicator", "siac.cqs.snapshot.cta.v1.0.financialstatusindicator", ftypes.STRING, nil, nil, nil, "Identifies the financial status of the security.")
omi_siac_cqs_snapshot_cta_v1_0.fields.finra_bbo_luld_indicator = ProtoField.new("Finra Bbo Luld Indicator", "siac.cqs.snapshot.cta.v1.0.finrabboluldindicator", ftypes.STRING, nil, nil, nil, "Indicates the affect that the Limit Up-Limit Down Price Bands have on the FINRA Best Bid and FINRA Best Offer")
omi_siac_cqs_snapshot_cta_v1_0.fields.finra_best_bid_market_maker_id = ProtoField.new("Finra Best Bid Market Maker Id", "siac.cqs.snapshot.cta.v1.0.finrabestbidmarketmakerid", ftypes.STRING, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Bid Market Maker identifier of the Market Maker that had the FINRA Best Bid (FBBO).")
omi_siac_cqs_snapshot_cta_v1_0.fields.finra_best_bid_price = ProtoField.new("Finra Best Bid Price", "siac.cqs.snapshot.cta.v1.0.finrabestbidprice", ftypes.DOUBLE, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Bid Price that is the FINRA Best Bid (FBBO")
omi_siac_cqs_snapshot_cta_v1_0.fields.finra_best_bid_quote_condition = ProtoField.new("Finra Best Bid Quote Condition", "siac.cqs.snapshot.cta.v1.0.finrabestbidquotecondition", ftypes.STRING, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Bid Price that is the FINRA Best Bid (FBBO")
omi_siac_cqs_snapshot_cta_v1_0.fields.finra_best_bid_size = ProtoField.new("Finra Best Bid Size", "siac.cqs.snapshot.cta.v1.0.finrabestbidsize", ftypes.UINT32, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Bid Size associated with the FINRA Best Bid Price that had the FINRA Best Bid")
omi_siac_cqs_snapshot_cta_v1_0.fields.finra_best_offer_market_maker_id = ProtoField.new("Finra Best Offer Market Maker Id", "siac.cqs.snapshot.cta.v1.0.finrabestoffermarketmakerid", ftypes.STRING, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Offer Market Maker identifier of the Market Maker that had the FINRA Best Offer")
omi_siac_cqs_snapshot_cta_v1_0.fields.finra_best_offer_price = ProtoField.new("Finra Best Offer Price", "siac.cqs.snapshot.cta.v1.0.finrabestofferprice", ftypes.DOUBLE, nil, nil, nil, "Contains the FINRAADF provided Best FINRA Offer Price that is the FINRA Best Offer")
omi_siac_cqs_snapshot_cta_v1_0.fields.finra_best_offer_quote_condition = ProtoField.new("Finra Best Offer Quote Condition", "siac.cqs.snapshot.cta.v1.0.finrabestofferquotecondition", ftypes.STRING, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Offer Quote Condition associated with the Best FINRA Offer Price that had the FINRA Best Offer")
omi_siac_cqs_snapshot_cta_v1_0.fields.finra_best_offer_size = ProtoField.new("Finra Best Offer Size", "siac.cqs.snapshot.cta.v1.0.finrabestoffersize", ftypes.UINT32, nil, nil, nil, "Contains the FINRA ADF provided FINRA Best Offer Size associated with the FINRA Best Offer Price that had the FINRA Best Offer")
omi_siac_cqs_snapshot_cta_v1_0.fields.future = ProtoField.new("Future", "siac.cqs.snapshot.cta.v1.0.future", ftypes.STRING, nil, nil, nil, "Field is reserved for future use.")
omi_siac_cqs_snapshot_cta_v1_0.fields.halt_reason = ProtoField.new("Halt Reason", "siac.cqs.snapshot.cta.v1.0.haltreason", ftypes.STRING, nil, nil, nil, "Denotes the reason for the Trading Halt")
omi_siac_cqs_snapshot_cta_v1_0.fields.high_indication_price = ProtoField.new("High Indication Price", "siac.cqs.snapshot.cta.v1.0.highindicationprice", ftypes.DOUBLE, nil, nil, nil, "The High Indication Price represents an approximation of what the high end ‘Offer’ price of a security's trading range may be.")
omi_siac_cqs_snapshot_cta_v1_0.fields.instrument_type = ProtoField.new("Instrument Type", "siac.cqs.snapshot.cta.v1.0.instrumenttype", ftypes.STRING, nil, nil, nil, "Identifies the instrument type relevant to the quote")
omi_siac_cqs_snapshot_cta_v1_0.fields.lastseqnum = ProtoField.new("Lastseqnum", "siac.cqs.snapshot.cta.v1.0.lastseqnum", ftypes.UINT32, nil, nil, nil, "It indicates the as-of Message Sequence Number for the Symbol published on the Production Output line")
omi_siac_cqs_snapshot_cta_v1_0.fields.low_indication_price = ProtoField.new("Low Indication Price", "siac.cqs.snapshot.cta.v1.0.lowindicationprice", ftypes.DOUBLE, nil, nil, nil, "The Low Indication Price represents an approximation of what the low end \"Bid\" price of a security's trading range may be")
omi_siac_cqs_snapshot_cta_v1_0.fields.lower_limit_price_band = ProtoField.new("Lower Limit Price Band", "siac.cqs.snapshot.cta.v1.0.lowerlimitpriceband", ftypes.DOUBLE, nil, nil, nil, "It represents the lower price band value for a security.")
omi_siac_cqs_snapshot_cta_v1_0.fields.luld_indicator = ProtoField.new("Luld Indicator", "siac.cqs.snapshot.cta.v1.0.luldindicator", ftypes.STRING, nil, nil, nil, "Indicates the affect the Quote has on the Limit Up-Limit Down Price Band range.")
omi_siac_cqs_snapshot_cta_v1_0.fields.market_condition = ProtoField.new("Market Condition", "siac.cqs.snapshot.cta.v1.0.marketcondition", ftypes.STRING, nil, nil, nil, "Identifies the market condition of a quote for a security.")
omi_siac_cqs_snapshot_cta_v1_0.fields.message_category = ProtoField.new("Message Category", "siac.cqs.snapshot.cta.v1.0.messagecategory", ftypes.STRING, nil, nil, nil, "The Message Category represents the message classification")
omi_siac_cqs_snapshot_cta_v1_0.fields.message_length = ProtoField.new("Message Length", "siac.cqs.snapshot.cta.v1.0.messagelength", ftypes.UINT16, nil, nil, nil, "The Message Length identifies the total message length inclusive of the Message Header and Message Body")
omi_siac_cqs_snapshot_cta_v1_0.fields.messages_in_block = ProtoField.new("Messages In Block", "siac.cqs.snapshot.cta.v1.0.messagesinblock", ftypes.UINT8, nil, nil, nil, "The Number Of Messages Contained In The Block Data Of The Transmission Block")
omi_siac_cqs_snapshot_cta_v1_0.fields.mwcb_level_1 = ProtoField.new("Mwcb Level 1", "siac.cqs.snapshot.cta.v1.0.mwcblevel1", ftypes.DOUBLE, nil, nil, nil, "Identifies the daily established drop level value (trigger value) associated with each Decline Level 7%")
omi_siac_cqs_snapshot_cta_v1_0.fields.mwcb_level_2 = ProtoField.new("Mwcb Level 2", "siac.cqs.snapshot.cta.v1.0.mwcblevel2", ftypes.DOUBLE, nil, nil, nil, "Identifies the daily established drop level value (trigger value) associated with each Decline Level 13%")
omi_siac_cqs_snapshot_cta_v1_0.fields.mwcb_level_3 = ProtoField.new("Mwcb Level 3", "siac.cqs.snapshot.cta.v1.0.mwcblevel3", ftypes.DOUBLE, nil, nil, nil, "Identifies the daily established drop level value (trigger value) associated with each Decline Level 20%")
omi_siac_cqs_snapshot_cta_v1_0.fields.nanoseconds = ProtoField.new("Nanoseconds", "siac.cqs.snapshot.cta.v1.0.nanoseconds", ftypes.UINT32, nil, nil, nil, "Nanosecond portion of the time")
omi_siac_cqs_snapshot_cta_v1_0.fields.national_bbo_luld_indicator = ProtoField.new("National Bbo Luld Indicator", "siac.cqs.snapshot.cta.v1.0.nationalbboluldindicator", ftypes.STRING, nil, nil, nil, "Indicates the affect that the Limit Up-Limit Down Price Band changes have on the National Best Bid and National Best Offer")
omi_siac_cqs_snapshot_cta_v1_0.fields.national_best_bid_participant_id = ProtoField.new("National Best Bid Participant Id", "siac.cqs.snapshot.cta.v1.0.nationalbestbidparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant that submitted the Best Bid on a consolidated basis")
omi_siac_cqs_snapshot_cta_v1_0.fields.national_best_bid_price = ProtoField.new("National Best Bid Price", "siac.cqs.snapshot.cta.v1.0.nationalbestbidprice", ftypes.DOUBLE, nil, nil, nil, "Represents the Best Bid Price on a consolidated basis")
omi_siac_cqs_snapshot_cta_v1_0.fields.national_best_bid_quote_condition = ProtoField.new("National Best Bid Quote Condition", "siac.cqs.snapshot.cta.v1.0.nationalbestbidquotecondition", ftypes.STRING, nil, nil, nil, "Identifies the Quote Condition associated with the Best Bid Price on a consolidated basis")
omi_siac_cqs_snapshot_cta_v1_0.fields.national_best_bid_size = ProtoField.new("National Best Bid Size", "siac.cqs.snapshot.cta.v1.0.nationalbestbidsize", ftypes.UINT32, nil, nil, nil, "Represents the Best Bid Size associated with the Best Bid Price on a consolidated basis")
omi_siac_cqs_snapshot_cta_v1_0.fields.national_best_offer_participant_id = ProtoField.new("National Best Offer Participant Id", "siac.cqs.snapshot.cta.v1.0.nationalbestofferparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Participant that submitted the Best Offer on a consolidated basis")
omi_siac_cqs_snapshot_cta_v1_0.fields.national_best_offer_price = ProtoField.new("National Best Offer Price", "siac.cqs.snapshot.cta.v1.0.nationalbestofferprice", ftypes.DOUBLE, nil, nil, nil, "Represents the Best Bid Price on a consolidated basis")
omi_siac_cqs_snapshot_cta_v1_0.fields.national_best_offer_quote_condition = ProtoField.new("National Best Offer Quote Condition", "siac.cqs.snapshot.cta.v1.0.nationalbestofferquotecondition", ftypes.STRING, nil, nil, nil, "Identifies the Quote Condition associated with the Best Offer Price on a consolidated basis")
omi_siac_cqs_snapshot_cta_v1_0.fields.national_best_offer_size = ProtoField.new("National Best Offer Size", "siac.cqs.snapshot.cta.v1.0.nationalbestoffersize", ftypes.UINT32, nil, nil, nil, "Represents the Best Offer Size associated with the Best Bid Price on a consolidated basis")
omi_siac_cqs_snapshot_cta_v1_0.fields.number_of_extensions = ProtoField.new("Number Of Extensions", "siac.cqs.snapshot.cta.v1.0.numberofextensions", ftypes.UINT8, nil, nil, nil, "Identifies the number of manual or automatic extensions the applicable auction has received")
omi_siac_cqs_snapshot_cta_v1_0.fields.offer_price = ProtoField.new("Offer Price", "siac.cqs.snapshot.cta.v1.0.offerprice", ftypes.DOUBLE, nil, nil, nil, "Represents the lowest price acceptable to a prospective seller at a particular time for a security")
omi_siac_cqs_snapshot_cta_v1_0.fields.offer_size = ProtoField.new("Offer Size", "siac.cqs.snapshot.cta.v1.0.offersize", ftypes.UINT32, nil, nil, nil, "The Offer Size identifies the number of round-lots, for a security")
omi_siac_cqs_snapshot_cta_v1_0.fields.participant_id = ProtoField.new("Participant Id", "siac.cqs.snapshot.cta.v1.0.participantid", ftypes.STRING, nil, nil, nil, "Participant or Processor that generated the message")
omi_siac_cqs_snapshot_cta_v1_0.fields.primary_listing_market_participant_id = ProtoField.new("Primary Listing Market Participant Id", "siac.cqs.snapshot.cta.v1.0.primarylistingmarketparticipantid", ftypes.STRING, nil, nil, nil, "Identifies the Primary Listing Market for a security")
omi_siac_cqs_snapshot_cta_v1_0.fields.quote_condition = ProtoField.new("Quote Condition", "siac.cqs.snapshot.cta.v1.0.quotecondition", ftypes.STRING, nil, nil, nil, "Denotes a particular condition applicable to the quote.")
omi_siac_cqs_snapshot_cta_v1_0.fields.reserved = ProtoField.new("Reserved", "siac.cqs.snapshot.cta.v1.0.reserved", ftypes.BYTES, nil, nil, nil, "Field is reserved for future use.")
omi_siac_cqs_snapshot_cta_v1_0.fields.retail_interest_indicator = ProtoField.new("Retail Interest Indicator", "siac.cqs.snapshot.cta.v1.0.retailinterestindicator", ftypes.STRING, nil, nil, nil, "When Retail Price Improvement (RPI) interest is priced better than the Protected Best Bid or Offer (PBBO) by a minimum of $0.001, an indication of interest on the Bid, Offer, or both the Bid and Offer will identify that interest will be eligible to interact with incoming Retail Order interest.")
omi_siac_cqs_snapshot_cta_v1_0.fields.seconds_utc = ProtoField.new("Seconds", "siac.cqs.snapshot.cta.v1.0.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "contains the number of seconds from Epoch 1/1/1970, 00:00:00 UTC")
omi_siac_cqs_snapshot_cta_v1_0.fields.seconds = ProtoField.new("Seconds", "siac.cqs.snapshot.cta.v1.0.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "contains the number of seconds from Epoch 1/1/1970, 00:00:00 UTC")
omi_siac_cqs_snapshot_cta_v1_0.fields.security_symbol = ProtoField.new("Security Symbol", "siac.cqs.snapshot.cta.v1.0.securitysymbol", ftypes.STRING, nil, nil, nil, "Contains the security symbol")
omi_siac_cqs_snapshot_cta_v1_0.fields.settlement_condition = ProtoField.new("Settlement Condition", "siac.cqs.snapshot.cta.v1.0.settlementcondition", ftypes.STRING, nil, nil, nil, "Identifies the settlement condition for a security")
omi_siac_cqs_snapshot_cta_v1_0.fields.short_sale_restriction_indicator = ProtoField.new("Short Sale Restriction Indicator", "siac.cqs.snapshot.cta.v1.0.shortsalerestrictionindicator", ftypes.STRING, nil, nil, nil, "Identifies whether or not a Short Sale Restriction is in effect")
omi_siac_cqs_snapshot_cta_v1_0.fields.sip_block_timestamp_utc = ProtoField.new("Sip Block Timestamp", "siac.cqs.snapshot.cta.v1.0.sipblocktimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_siac_cqs_snapshot_cta_v1_0.fields.sip_block_timestamp = ProtoField.new("Sip Block Timestamp", "siac.cqs.snapshot.cta.v1.0.sipblocktimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_siac_cqs_snapshot_cta_v1_0.fields.snapshot_message = ProtoField.new("Snapshot Message", "siac.cqs.snapshot.cta.v1.0.snapshotmessage", ftypes.STRING, nil, nil, nil, "Snapshot Message Header")
omi_siac_cqs_snapshot_cta_v1_0.fields.snapshot_message_type = ProtoField.new("Snapshot Message Type", "siac.cqs.snapshot.cta.v1.0.snapshotmessagetype", ftypes.STRING)
omi_siac_cqs_snapshot_cta_v1_0.fields.totpubseqrollover = ProtoField.new("Totpubseqrollover", "siac.cqs.snapshot.cta.v1.0.totpubseqrollover", ftypes.UINT8, nil, nil, nil, "Indicates the number of times the sequence number has previously rolled over for the Real-Time Output line on which the symbol resides")
omi_siac_cqs_snapshot_cta_v1_0.fields.upper_limit_price_band = ProtoField.new("Upper Limit Price Band", "siac.cqs.snapshot.cta.v1.0.upperlimitpriceband", ftypes.DOUBLE, nil, nil, nil, "It represents the upper price band value for a security")
omi_siac_cqs_snapshot_cta_v1_0.fields.version = ProtoField.new("Version", "siac.cqs.snapshot.cta.v1.0.version", ftypes.UINT8, nil, nil, nil, "Designates The Cqs Binary Version")

-- Siac Cqs Snapshot Cta 1.0 Framing
omi_siac_cqs_snapshot_cta_v1_0.fields.block_header = ProtoField.new("Block Header", "siac.cqs.snapshot.cta.v1.0.blockheader", ftypes.STRING, nil, nil, nil, "Cqs Snapshot packet header")
omi_siac_cqs_snapshot_cta_v1_0.fields.message = ProtoField.new("Message", "siac.cqs.snapshot.cta.v1.0.message", ftypes.STRING, nil, nil, nil, "Repeating message block")
omi_siac_cqs_snapshot_cta_v1_0.fields.packet = ProtoField.new("Packet", "siac.cqs.snapshot.cta.v1.0.packet", ftypes.STRING, nil, nil, nil, "Cqs Udp Packet")

-- Siac Cqs Snapshot 1.0 Application Messages
omi_siac_cqs_snapshot_cta_v1_0.fields.consolidated_snapshot_message = ProtoField.new("Consolidated Snapshot Message", "siac.cqs.snapshot.cta.v1.0.consolidatedsnapshotmessage", ftypes.STRING, nil, nil, nil, "a SIP Generated Message used to report information for each Security Symbol")
omi_siac_cqs_snapshot_cta_v1_0.fields.finra_snapshot_message = ProtoField.new("Finra Snapshot Message", "siac.cqs.snapshot.cta.v1.0.finrasnapshotmessage", ftypes.STRING, nil, nil, nil, "The FINRA Snapshot message is a SIP Generated Message used to report FINRA Best Bid and Offer")
omi_siac_cqs_snapshot_cta_v1_0.fields.line_integrity_message = ProtoField.new("Line Integrity Message", "siac.cqs.snapshot.cta.v1.0.lineintegritymessage", ftypes.STRING, nil, nil, nil, "transmitted over the multicast lines at intervals of ten (10) seconds to verify continued integrity of multicast transmission")
omi_siac_cqs_snapshot_cta_v1_0.fields.market_wide_circuit_breaker_decline_level_status_snapshot_message = ProtoField.new("Market Wide Circuit Breaker Decline Level Status Snapshot Message", "siac.cqs.snapshot.cta.v1.0.marketwidecircuitbreakerdeclinelevelstatussnapshotmessage", ftypes.STRING, nil, nil, nil, "The Market-Wide Circuit Breaker Decline Level Status Snapshot Message is used to report the calculated Level 1, Level 2 and Level 3 threshold values for the current trading day necessary to trigger a circuit breaker")
omi_siac_cqs_snapshot_cta_v1_0.fields.participant_snapshot_message = ProtoField.new("Participant Snapshot Message", "siac.cqs.snapshot.cta.v1.0.participantsnapshotmessage", ftypes.STRING, nil, nil, nil, "a SIP Generated Message used to report information for each Security Symbol")

-- Siac Cqs Snapshot Cta 1.0 Generated Fields
omi_siac_cqs_snapshot_cta_v1_0.fields.message_index = ProtoField.new("Message Index", "siac.cqs.snapshot.cta.v1.0.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_siac_cqs_snapshot_cta_v1_0.experts.undecoded = ProtoExpert.new("siac.cqs.snapshot.cta.v1.0.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_siac_cqs_snapshot_cta_v1_0.experts.trailing_bytes = ProtoExpert.new("siac.cqs.snapshot.cta.v1.0.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_siac_cqs_snapshot_cta_v1_0.experts.block_checksum_incorrect = ProtoExpert.new("siac.cqs.snapshot.cta.v1.0.blockchecksumincorrect", "Block Checksum incorrect: not the checksum of the bytes it covers", expert.group.CHECKSUM, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Siac Cqs Snapshot Cta 1.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
siac_cqs_snapshot_cta_v1_0.timestamp_format = 3

-- Checksums are verified only where the reader asks
siac_cqs_snapshot_cta_v1_0.verify_checksums = false


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Siac Cqs Snapshot Cta 1.0 Element Dissection Options
show.headers = true
show.application_messages = true
show.structs = true
show.padding = false
show.indexes = true

-- Register Siac Cqs Snapshot Cta 1.0 Show Options
omi_siac_cqs_snapshot_cta_v1_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_siac_cqs_snapshot_cta_v1_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_siac_cqs_snapshot_cta_v1_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_siac_cqs_snapshot_cta_v1_0.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_siac_cqs_snapshot_cta_v1_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_siac_cqs_snapshot_cta_v1_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

omi_siac_cqs_snapshot_cta_v1_0.prefs.verify_checksums = Pref.bool("Verify Checksums", false, "Compute each checksum the protocol carries and compare it with the one sent. Off by default: a capture taken on the sending host often holds checksums filled in after it was captured")

-- Handle changed preferences
function omi_siac_cqs_snapshot_cta_v1_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_siac_cqs_snapshot_cta_v1_0.prefs.show_application_messages then
    show.application_messages = omi_siac_cqs_snapshot_cta_v1_0.prefs.show_application_messages
  end
  if show.headers ~= omi_siac_cqs_snapshot_cta_v1_0.prefs.show_headers then
    show.headers = omi_siac_cqs_snapshot_cta_v1_0.prefs.show_headers
  end
  if show.padding ~= omi_siac_cqs_snapshot_cta_v1_0.prefs.show_padding then
    show.padding = omi_siac_cqs_snapshot_cta_v1_0.prefs.show_padding
  end
  if show.structs ~= omi_siac_cqs_snapshot_cta_v1_0.prefs.show_structs then
    show.structs = omi_siac_cqs_snapshot_cta_v1_0.prefs.show_structs
  end
  if show.indexes ~= omi_siac_cqs_snapshot_cta_v1_0.prefs.show_indexes then
    show.indexes = omi_siac_cqs_snapshot_cta_v1_0.prefs.show_indexes
  end
  if siac_cqs_snapshot_cta_v1_0.timestamp_format ~= omi_siac_cqs_snapshot_cta_v1_0.prefs.timestamp_format then
    siac_cqs_snapshot_cta_v1_0.timestamp_format = omi_siac_cqs_snapshot_cta_v1_0.prefs.timestamp_format
  end
  if siac_cqs_snapshot_cta_v1_0.verify_checksums ~= omi_siac_cqs_snapshot_cta_v1_0.prefs.verify_checksums then
    siac_cqs_snapshot_cta_v1_0.verify_checksums = omi_siac_cqs_snapshot_cta_v1_0.prefs.verify_checksums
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
-- Siac Cqs Snapshot Cta 1.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction Collar Lower Threshold Price: Represents the latest lower threshold price of the Auction
-- Collar

siac_cqs_snapshot_cta_v1_0.auction_collar_lower_threshold_price = {}

-- Size: Auction Collar Lower Threshold Price
siac_cqs_snapshot_cta_v1_0.auction_collar_lower_threshold_price.size = 8

-- Parse: Auction Collar Lower Threshold Price
siac_cqs_snapshot_cta_v1_0.auction_collar_lower_threshold_price.parse = TvbRange.uint64

-- Display: Auction Collar Lower Threshold Price
siac_cqs_snapshot_cta_v1_0.auction_collar_lower_threshold_price.display = function(value)
  return "Auction Collar Lower Threshold Price: "..value
end

-- Translate: Auction Collar Lower Threshold Price
siac_cqs_snapshot_cta_v1_0.auction_collar_lower_threshold_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Lower Threshold Price
siac_cqs_snapshot_cta_v1_0.auction_collar_lower_threshold_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.auction_collar_lower_threshold_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v1_0.auction_collar_lower_threshold_price.parse(range)
  local value = siac_cqs_snapshot_cta_v1_0.auction_collar_lower_threshold_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v1_0.auction_collar_lower_threshold_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.auction_collar_lower_threshold_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Reference Price: The Auction Collar Reference Price represents the price used by
-- the exchange to establish the Auction Collar.

siac_cqs_snapshot_cta_v1_0.auction_collar_reference_price = {}

-- Size: Auction Collar Reference Price
siac_cqs_snapshot_cta_v1_0.auction_collar_reference_price.size = 8

-- Parse: Auction Collar Reference Price
siac_cqs_snapshot_cta_v1_0.auction_collar_reference_price.parse = TvbRange.uint64

-- Display: Auction Collar Reference Price
siac_cqs_snapshot_cta_v1_0.auction_collar_reference_price.display = function(value)
  return "Auction Collar Reference Price: "..value
end

-- Translate: Auction Collar Reference Price
siac_cqs_snapshot_cta_v1_0.auction_collar_reference_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Reference Price
siac_cqs_snapshot_cta_v1_0.auction_collar_reference_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.auction_collar_reference_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v1_0.auction_collar_reference_price.parse(range)
  local value = siac_cqs_snapshot_cta_v1_0.auction_collar_reference_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v1_0.auction_collar_reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.auction_collar_reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Collar Upper Threshold Price: Represents the latest upper threshold price of the Auction
-- Collar

siac_cqs_snapshot_cta_v1_0.auction_collar_upper_threshold_price = {}

-- Size: Auction Collar Upper Threshold Price
siac_cqs_snapshot_cta_v1_0.auction_collar_upper_threshold_price.size = 8

-- Parse: Auction Collar Upper Threshold Price
siac_cqs_snapshot_cta_v1_0.auction_collar_upper_threshold_price.parse = TvbRange.uint64

-- Display: Auction Collar Upper Threshold Price
siac_cqs_snapshot_cta_v1_0.auction_collar_upper_threshold_price.display = function(value)
  return "Auction Collar Upper Threshold Price: "..value
end

-- Translate: Auction Collar Upper Threshold Price
siac_cqs_snapshot_cta_v1_0.auction_collar_upper_threshold_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Auction Collar Upper Threshold Price
siac_cqs_snapshot_cta_v1_0.auction_collar_upper_threshold_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.auction_collar_upper_threshold_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v1_0.auction_collar_upper_threshold_price.parse(range)
  local value = siac_cqs_snapshot_cta_v1_0.auction_collar_upper_threshold_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v1_0.auction_collar_upper_threshold_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.auction_collar_upper_threshold_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price: Represents the highest price a prospective buyer is prepared to pay at a particular
-- time for a security

siac_cqs_snapshot_cta_v1_0.bid_price = {}

-- Size: Bid Price
siac_cqs_snapshot_cta_v1_0.bid_price.size = 8

-- Parse: Bid Price
siac_cqs_snapshot_cta_v1_0.bid_price.parse = TvbRange.uint64

-- Display: Bid Price
siac_cqs_snapshot_cta_v1_0.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Translate: Bid Price
siac_cqs_snapshot_cta_v1_0.bid_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Bid Price
siac_cqs_snapshot_cta_v1_0.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.bid_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v1_0.bid_price.parse(range)
  local value = siac_cqs_snapshot_cta_v1_0.bid_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v1_0.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size: The Bid Size identifies the number of round-lots, for a security

siac_cqs_snapshot_cta_v1_0.bid_size = {}

-- Size: Bid Size
siac_cqs_snapshot_cta_v1_0.bid_size.size = 4

-- Parse: Bid Size
siac_cqs_snapshot_cta_v1_0.bid_size.parse = TvbRange.uint

-- Display: Bid Size
siac_cqs_snapshot_cta_v1_0.bid_size.display = function(value)
  return "Bid Size: "..value
end

-- Dissect: Bid Size
siac_cqs_snapshot_cta_v1_0.bid_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.bid_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.bid_size.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Checksum: Lower 16 Bits Of The 32 Bit Sum Of All Bytes In The Block Excluding The Block
-- Checksum Field

siac_cqs_snapshot_cta_v1_0.block_checksum = {}

-- Size: Block Checksum
siac_cqs_snapshot_cta_v1_0.block_checksum.size = 2

-- Parse: Block Checksum
siac_cqs_snapshot_cta_v1_0.block_checksum.parse = TvbRange.uint

-- Display: Block Checksum
siac_cqs_snapshot_cta_v1_0.block_checksum.display = function(value)
  return "Block Checksum: "..value
end

-- Dissect: Block Checksum
siac_cqs_snapshot_cta_v1_0.block_checksum.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.block_checksum.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.block_checksum.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.block_checksum.display(value, buffer, offset, packet, parent)

  local item = tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.block_checksum, range, value, display)

  -- Verified only where the reader asks: the sum of the bytes covered, its own left out
  if siac_cqs_snapshot_cta_v1_0.verify_checksums then
    local start = offset - 22
    local computed = checksum_sum(buffer(start, buffer:len() - start), offset - start, length, 65536)

    if computed == nil then
      tree.append_text(item, " [unverified]")
    elseif computed == value then
      tree.append_text(item, " [correct]")
    else
      tree.append_text(item, " [incorrect, should be "..computed.."]")
      item:add_proto_expert_info(omi_siac_cqs_snapshot_cta_v1_0.experts.block_checksum_incorrect, "Block Checksum incorrect: "..value..", should be "..computed)
    end
  else
    tree.append_text(item, " [unverified]")
  end

  return offset + length, value
end

-- ***********************************************************************
-- Block Pad Byte

siac_cqs_snapshot_cta_v1_0.block_pad_byte = {}

-- Size: Block Pad Byte
siac_cqs_snapshot_cta_v1_0.block_pad_byte.size = 1

-- Parse: Block Pad Byte
siac_cqs_snapshot_cta_v1_0.block_pad_byte.parse = TvbRange.uint

-- Display: Block Pad Byte
siac_cqs_snapshot_cta_v1_0.block_pad_byte.display = function(value)
  return "Block Pad Byte: "..value
end

-- Dissect: Block Pad Byte
siac_cqs_snapshot_cta_v1_0.block_pad_byte.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.block_pad_byte.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.block_pad_byte.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.block_pad_byte.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.block_pad_byte, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Sequence Number: Packet Sequence Number

siac_cqs_snapshot_cta_v1_0.block_sequence_number = {}

-- Size: Block Sequence Number
siac_cqs_snapshot_cta_v1_0.block_sequence_number.size = 4

-- Parse: Block Sequence Number
siac_cqs_snapshot_cta_v1_0.block_sequence_number.parse = TvbRange.uint

-- Display: Block Sequence Number
siac_cqs_snapshot_cta_v1_0.block_sequence_number.display = function(value)
  return "Block Sequence Number: "..value
end

-- Dissect: Block Sequence Number
siac_cqs_snapshot_cta_v1_0.block_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.block_sequence_number.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.block_sequence_number.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.block_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.block_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Size: Size In Bytes Of Entire Transmission Block

siac_cqs_snapshot_cta_v1_0.block_size = {}

-- Size: Block Size
siac_cqs_snapshot_cta_v1_0.block_size.size = 2

-- Parse: Block Size
siac_cqs_snapshot_cta_v1_0.block_size.parse = TvbRange.uint

-- Display: Block Size
siac_cqs_snapshot_cta_v1_0.block_size.display = function(value)
  return "Block Size: "..value
end

-- Dissect: Block Size
siac_cqs_snapshot_cta_v1_0.block_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.block_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.block_size.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.block_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.block_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Deliveryflag: Used to identify all messages associated with a specific Snapshot request

siac_cqs_snapshot_cta_v1_0.deliveryflag = {}

-- Size: Deliveryflag
siac_cqs_snapshot_cta_v1_0.deliveryflag.size = 1

-- Parse: Deliveryflag
siac_cqs_snapshot_cta_v1_0.deliveryflag.parse = TvbRange.uint

-- Display: Deliveryflag
siac_cqs_snapshot_cta_v1_0.deliveryflag.labels = {
  [1] = "Deliveryflag: First Block (1)",
  [2] = "Deliveryflag: Intermediate Block (2)",
  [3] = "Deliveryflag: Last Block (3)",
  [4] = "Deliveryflag: Only One Block (4)",
}

siac_cqs_snapshot_cta_v1_0.deliveryflag.display = function(value)
  return siac_cqs_snapshot_cta_v1_0.deliveryflag.labels[value] or "Deliveryflag: Unknown("..value..")"
end

-- Dissect: Deliveryflag
siac_cqs_snapshot_cta_v1_0.deliveryflag.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.deliveryflag.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.deliveryflag.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.deliveryflag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.deliveryflag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Status Indicator: Identifies the financial status of the security.

siac_cqs_snapshot_cta_v1_0.financial_status_indicator = {}

-- Size: Financial Status Indicator
siac_cqs_snapshot_cta_v1_0.financial_status_indicator.size = 1

-- Parse: Financial Status Indicator
siac_cqs_snapshot_cta_v1_0.financial_status_indicator.parse = TvbRange.string

-- Display: Financial Status Indicator
siac_cqs_snapshot_cta_v1_0.financial_status_indicator.labels = {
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

siac_cqs_snapshot_cta_v1_0.financial_status_indicator.display = function(value)
  return siac_cqs_snapshot_cta_v1_0.financial_status_indicator.labels[value] or "Financial Status Indicator: Unknown("..value..")"
end

-- Dissect: Financial Status Indicator
siac_cqs_snapshot_cta_v1_0.financial_status_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.financial_status_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.financial_status_indicator.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.financial_status_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.financial_status_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Bbo Luld Indicator: Indicates the affect that the Limit Up-Limit Down Price Bands have on
-- the FINRA Best Bid and FINRA Best Offer

siac_cqs_snapshot_cta_v1_0.finra_bbo_luld_indicator = {}

-- Size: Finra Bbo Luld Indicator
siac_cqs_snapshot_cta_v1_0.finra_bbo_luld_indicator.size = 1

-- Parse: Finra Bbo Luld Indicator
siac_cqs_snapshot_cta_v1_0.finra_bbo_luld_indicator.parse = TvbRange.string

-- Display: Finra Bbo Luld Indicator
siac_cqs_snapshot_cta_v1_0.finra_bbo_luld_indicator.display = function(value)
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
siac_cqs_snapshot_cta_v1_0.finra_bbo_luld_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.finra_bbo_luld_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.finra_bbo_luld_indicator.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.finra_bbo_luld_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.finra_bbo_luld_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Bid Market Maker Id: Contains the FINRA ADF provided FINRA Best Bid Market Maker
-- identifier of the Market Maker that had the FINRA Best Bid (FBBO).

siac_cqs_snapshot_cta_v1_0.finra_best_bid_market_maker_id = {}

-- Size: Finra Best Bid Market Maker Id
siac_cqs_snapshot_cta_v1_0.finra_best_bid_market_maker_id.size = 4

-- Display: Finra Best Bid Market Maker Id
siac_cqs_snapshot_cta_v1_0.finra_best_bid_market_maker_id.display = function(value)
  return "Finra Best Bid Market Maker Id: "..value
end

-- Dissect: Finra Best Bid Market Maker Id
siac_cqs_snapshot_cta_v1_0.finra_best_bid_market_maker_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.finra_best_bid_market_maker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_snapshot_cta_v1_0.finra_best_bid_market_maker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.finra_best_bid_market_maker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Bid Price: Contains the FINRA ADF provided FINRA Best Bid Price that is the FINRA Best
-- Bid (FBBO

siac_cqs_snapshot_cta_v1_0.finra_best_bid_price = {}

-- Size: Finra Best Bid Price
siac_cqs_snapshot_cta_v1_0.finra_best_bid_price.size = 8

-- Parse: Finra Best Bid Price
siac_cqs_snapshot_cta_v1_0.finra_best_bid_price.parse = TvbRange.uint64

-- Display: Finra Best Bid Price
siac_cqs_snapshot_cta_v1_0.finra_best_bid_price.display = function(value)
  return "Finra Best Bid Price: "..value
end

-- Translate: Finra Best Bid Price
siac_cqs_snapshot_cta_v1_0.finra_best_bid_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Finra Best Bid Price
siac_cqs_snapshot_cta_v1_0.finra_best_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.finra_best_bid_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v1_0.finra_best_bid_price.parse(range)
  local value = siac_cqs_snapshot_cta_v1_0.finra_best_bid_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v1_0.finra_best_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.finra_best_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Bid Quote Condition: Contains the FINRA ADF provided FINRA Best Bid Price that is the
-- FINRA Best Bid (FBBO

siac_cqs_snapshot_cta_v1_0.finra_best_bid_quote_condition = {}

-- Size: Finra Best Bid Quote Condition
siac_cqs_snapshot_cta_v1_0.finra_best_bid_quote_condition.size = 1

-- Parse: Finra Best Bid Quote Condition
siac_cqs_snapshot_cta_v1_0.finra_best_bid_quote_condition.parse = TvbRange.string

-- Display: Finra Best Bid Quote Condition
siac_cqs_snapshot_cta_v1_0.finra_best_bid_quote_condition.display = function(value)
  if value == " " then
    return "Finra Best Bid Quote Condition: Quote Condition Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Finra Best Bid Quote Condition: Slow Quote On Offer Side (A)"
  end
  if value == "B" then
    return "Finra Best Bid Quote Condition: Slow Quote On Bid Side (B)"
  end
  if value == "C" then
    return "Finra Best Bid Quote Condition: Closing (C)"
  end
  if value == "E" then
    return "Finra Best Bid Quote Condition: Slow Quote Due To Lrp Or Gap Quote On The Bid Side (E)"
  end
  if value == "F" then
    return "Finra Best Bid Quote Condition: Slow Quote Due To Lrp Or Gap Quote On The Offer Side (F)"
  end
  if value == "H" then
    return "Finra Best Bid Quote Condition: Slow Quote On The Bid And Offer Sides (H)"
  end
  if value == "L" then
    return "Finra Best Bid Quote Condition: Closed Market Maker (L)"
  end
  if value == "N" then
    return "Finra Best Bid Quote Condition: Non Firm Quote (N)"
  end
  if value == "O" then
    return "Finra Best Bid Quote Condition: Opening Quote (O)"
  end
  if value == "R" then
    return "Finra Best Bid Quote Condition: Regular Finra Open (R)"
  end
  if value == "U" then
    return "Finra Best Bid Quote Condition: Slow Quote Due To Liquidity Replenishment Point Or Gap Quote On Both The Bid And Offer Sides (U)"
  end
  if value == "W" then
    return "Finra Best Bid Quote Condition: Slow Quote Due To Set Slow List On Both The Bid And Offer Sides (W)"
  end
  if value == "4" then
    return "Finra Best Bid Quote Condition: On Demand Intra Day Auction (4)"
  end

  return "Finra Best Bid Quote Condition: Unknown("..value..")"
end

-- Dissect: Finra Best Bid Quote Condition
siac_cqs_snapshot_cta_v1_0.finra_best_bid_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.finra_best_bid_quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.finra_best_bid_quote_condition.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.finra_best_bid_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.finra_best_bid_quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Bid Size: Contains the FINRA ADF provided FINRA Best Bid Size associated with the
-- FINRA Best Bid Price that had the FINRA Best Bid

siac_cqs_snapshot_cta_v1_0.finra_best_bid_size = {}

-- Size: Finra Best Bid Size
siac_cqs_snapshot_cta_v1_0.finra_best_bid_size.size = 4

-- Parse: Finra Best Bid Size
siac_cqs_snapshot_cta_v1_0.finra_best_bid_size.parse = TvbRange.uint

-- Display: Finra Best Bid Size
siac_cqs_snapshot_cta_v1_0.finra_best_bid_size.display = function(value)
  return "Finra Best Bid Size: "..value
end

-- Dissect: Finra Best Bid Size
siac_cqs_snapshot_cta_v1_0.finra_best_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.finra_best_bid_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.finra_best_bid_size.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.finra_best_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.finra_best_bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Offer Market Maker Id: Contains the FINRA ADF provided FINRA Best Offer Market Maker
-- identifier of the Market Maker that had the FINRA Best Offer

siac_cqs_snapshot_cta_v1_0.finra_best_offer_market_maker_id = {}

-- Size: Finra Best Offer Market Maker Id
siac_cqs_snapshot_cta_v1_0.finra_best_offer_market_maker_id.size = 4

-- Display: Finra Best Offer Market Maker Id
siac_cqs_snapshot_cta_v1_0.finra_best_offer_market_maker_id.display = function(value)
  return "Finra Best Offer Market Maker Id: "..value
end

-- Dissect: Finra Best Offer Market Maker Id
siac_cqs_snapshot_cta_v1_0.finra_best_offer_market_maker_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.finra_best_offer_market_maker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_snapshot_cta_v1_0.finra_best_offer_market_maker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.finra_best_offer_market_maker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Offer Price: Contains the FINRAADF provided Best FINRA Offer Price that is the FINRA
-- Best Offer

siac_cqs_snapshot_cta_v1_0.finra_best_offer_price = {}

-- Size: Finra Best Offer Price
siac_cqs_snapshot_cta_v1_0.finra_best_offer_price.size = 8

-- Parse: Finra Best Offer Price
siac_cqs_snapshot_cta_v1_0.finra_best_offer_price.parse = TvbRange.uint64

-- Display: Finra Best Offer Price
siac_cqs_snapshot_cta_v1_0.finra_best_offer_price.display = function(value)
  return "Finra Best Offer Price: "..value
end

-- Translate: Finra Best Offer Price
siac_cqs_snapshot_cta_v1_0.finra_best_offer_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Finra Best Offer Price
siac_cqs_snapshot_cta_v1_0.finra_best_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.finra_best_offer_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v1_0.finra_best_offer_price.parse(range)
  local value = siac_cqs_snapshot_cta_v1_0.finra_best_offer_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v1_0.finra_best_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.finra_best_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Offer Quote Condition: Contains the FINRA ADF provided FINRA Best Offer Quote
-- Condition associated with the Best FINRA Offer Price that had the FINRA Best Offer

siac_cqs_snapshot_cta_v1_0.finra_best_offer_quote_condition = {}

-- Size: Finra Best Offer Quote Condition
siac_cqs_snapshot_cta_v1_0.finra_best_offer_quote_condition.size = 1

-- Parse: Finra Best Offer Quote Condition
siac_cqs_snapshot_cta_v1_0.finra_best_offer_quote_condition.parse = TvbRange.string

-- Display: Finra Best Offer Quote Condition
siac_cqs_snapshot_cta_v1_0.finra_best_offer_quote_condition.display = function(value)
  if value == " " then
    return "Finra Best Offer Quote Condition: Quote Condition Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "Finra Best Offer Quote Condition: Slow Quote On Offer Side (A)"
  end
  if value == "B" then
    return "Finra Best Offer Quote Condition: Slow Quote On Bid Side (B)"
  end
  if value == "C" then
    return "Finra Best Offer Quote Condition: Closing (C)"
  end
  if value == "E" then
    return "Finra Best Offer Quote Condition: Slow Quote Due To Lrp Or Gap Quote On The Bid Side (E)"
  end
  if value == "F" then
    return "Finra Best Offer Quote Condition: Slow Quote Due To Lrp Or Gap Quote On The Offer Side (F)"
  end
  if value == "H" then
    return "Finra Best Offer Quote Condition: Slow Quote On The Bid And Offer Sides (H)"
  end
  if value == "L" then
    return "Finra Best Offer Quote Condition: Closed Market Maker (L)"
  end
  if value == "N" then
    return "Finra Best Offer Quote Condition: Non Firm Quote (N)"
  end
  if value == "O" then
    return "Finra Best Offer Quote Condition: Opening Quote (O)"
  end
  if value == "R" then
    return "Finra Best Offer Quote Condition: Regular Finra Open (R)"
  end
  if value == "U" then
    return "Finra Best Offer Quote Condition: Slow Quote Due To Liquidity Replenishment Point Or Gap Quote On Both The Bid And Offer Sides (U)"
  end
  if value == "W" then
    return "Finra Best Offer Quote Condition: Slow Quote Due To Set Slow List On Both The Bid And Offer Sides (W)"
  end
  if value == "4" then
    return "Finra Best Offer Quote Condition: On Demand Intra Day Auction (4)"
  end

  return "Finra Best Offer Quote Condition: Unknown("..value..")"
end

-- Dissect: Finra Best Offer Quote Condition
siac_cqs_snapshot_cta_v1_0.finra_best_offer_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.finra_best_offer_quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.finra_best_offer_quote_condition.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.finra_best_offer_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.finra_best_offer_quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Finra Best Offer Size: Contains the FINRA ADF provided FINRA Best Offer Size associated with the
-- FINRA Best Offer Price that had the FINRA Best Offer

siac_cqs_snapshot_cta_v1_0.finra_best_offer_size = {}

-- Size: Finra Best Offer Size
siac_cqs_snapshot_cta_v1_0.finra_best_offer_size.size = 4

-- Parse: Finra Best Offer Size
siac_cqs_snapshot_cta_v1_0.finra_best_offer_size.parse = TvbRange.uint

-- Display: Finra Best Offer Size
siac_cqs_snapshot_cta_v1_0.finra_best_offer_size.display = function(value)
  return "Finra Best Offer Size: "..value
end

-- Dissect: Finra Best Offer Size
siac_cqs_snapshot_cta_v1_0.finra_best_offer_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.finra_best_offer_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.finra_best_offer_size.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.finra_best_offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.finra_best_offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Future: Field is reserved for future use.

siac_cqs_snapshot_cta_v1_0.future = {}

-- Size: Future
siac_cqs_snapshot_cta_v1_0.future.size = 1

-- Parse: Future
siac_cqs_snapshot_cta_v1_0.future.parse = TvbRange.string

-- Display: Future
siac_cqs_snapshot_cta_v1_0.future.display = function(value)
  return "Future: "..value
end

-- Dissect: Future
siac_cqs_snapshot_cta_v1_0.future.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.future.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.future.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.future.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.future, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Halt Reason: Denotes the reason for the Trading Halt

siac_cqs_snapshot_cta_v1_0.halt_reason = {}

-- Size: Halt Reason
siac_cqs_snapshot_cta_v1_0.halt_reason.size = 1

-- Parse: Halt Reason
siac_cqs_snapshot_cta_v1_0.halt_reason.parse = TvbRange.string

-- Display: Halt Reason
siac_cqs_snapshot_cta_v1_0.halt_reason.display = function(value)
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
siac_cqs_snapshot_cta_v1_0.halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.halt_reason.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.halt_reason.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.halt_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Indication Price: The High Indication Price represents an approximation of what the high end
-- ‘Offer’ price of a security's trading range may be.

siac_cqs_snapshot_cta_v1_0.high_indication_price = {}

-- Size: High Indication Price
siac_cqs_snapshot_cta_v1_0.high_indication_price.size = 8

-- Parse: High Indication Price
siac_cqs_snapshot_cta_v1_0.high_indication_price.parse = TvbRange.uint64

-- Display: High Indication Price
siac_cqs_snapshot_cta_v1_0.high_indication_price.display = function(value)
  return "High Indication Price: "..value
end

-- Translate: High Indication Price
siac_cqs_snapshot_cta_v1_0.high_indication_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: High Indication Price
siac_cqs_snapshot_cta_v1_0.high_indication_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.high_indication_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v1_0.high_indication_price.parse(range)
  local value = siac_cqs_snapshot_cta_v1_0.high_indication_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v1_0.high_indication_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.high_indication_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Type: Identifies the instrument type relevant to the quote

siac_cqs_snapshot_cta_v1_0.instrument_type = {}

-- Size: Instrument Type
siac_cqs_snapshot_cta_v1_0.instrument_type.size = 1

-- Parse: Instrument Type
siac_cqs_snapshot_cta_v1_0.instrument_type.parse = TvbRange.string

-- Display: Instrument Type
siac_cqs_snapshot_cta_v1_0.instrument_type.labels = {
  ["0"] = "Instrument Type: Cta Eligible Equity (0)",
  ["1"] = "Instrument Type: Local Issue (1)",
  ["2"] = "Instrument Type: Corporate Bond (2)",
  ["3"] = "Instrument Type: Government Bond (3)",
}

siac_cqs_snapshot_cta_v1_0.instrument_type.display = function(value)
  return siac_cqs_snapshot_cta_v1_0.instrument_type.labels[value] or "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
siac_cqs_snapshot_cta_v1_0.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.instrument_type.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.instrument_type.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.instrument_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lastseqnum: It indicates the as-of Message Sequence Number for the Symbol published on the
-- Production Output line

siac_cqs_snapshot_cta_v1_0.lastseqnum = {}

-- Size: Lastseqnum
siac_cqs_snapshot_cta_v1_0.lastseqnum.size = 4

-- Parse: Lastseqnum
siac_cqs_snapshot_cta_v1_0.lastseqnum.parse = TvbRange.uint

-- Display: Lastseqnum
siac_cqs_snapshot_cta_v1_0.lastseqnum.display = function(value)
  return "Lastseqnum: "..value
end

-- Dissect: Lastseqnum
siac_cqs_snapshot_cta_v1_0.lastseqnum.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.lastseqnum.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.lastseqnum.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.lastseqnum.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.lastseqnum, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Indication Price: The Low Indication Price represents an approximation of what the low end
-- "Bid" price of a security's trading range may be

siac_cqs_snapshot_cta_v1_0.low_indication_price = {}

-- Size: Low Indication Price
siac_cqs_snapshot_cta_v1_0.low_indication_price.size = 8

-- Parse: Low Indication Price
siac_cqs_snapshot_cta_v1_0.low_indication_price.parse = TvbRange.uint64

-- Display: Low Indication Price
siac_cqs_snapshot_cta_v1_0.low_indication_price.display = function(value)
  return "Low Indication Price: "..value
end

-- Translate: Low Indication Price
siac_cqs_snapshot_cta_v1_0.low_indication_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Low Indication Price
siac_cqs_snapshot_cta_v1_0.low_indication_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.low_indication_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v1_0.low_indication_price.parse(range)
  local value = siac_cqs_snapshot_cta_v1_0.low_indication_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v1_0.low_indication_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.low_indication_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Limit Price Band: It represents the lower price band value for a security.

siac_cqs_snapshot_cta_v1_0.lower_limit_price_band = {}

-- Size: Lower Limit Price Band
siac_cqs_snapshot_cta_v1_0.lower_limit_price_band.size = 8

-- Parse: Lower Limit Price Band
siac_cqs_snapshot_cta_v1_0.lower_limit_price_band.parse = TvbRange.uint64

-- Display: Lower Limit Price Band
siac_cqs_snapshot_cta_v1_0.lower_limit_price_band.display = function(value)
  return "Lower Limit Price Band: "..value
end

-- Translate: Lower Limit Price Band
siac_cqs_snapshot_cta_v1_0.lower_limit_price_band.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Lower Limit Price Band
siac_cqs_snapshot_cta_v1_0.lower_limit_price_band.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.lower_limit_price_band.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v1_0.lower_limit_price_band.parse(range)
  local value = siac_cqs_snapshot_cta_v1_0.lower_limit_price_band.translate(raw)
  local display = siac_cqs_snapshot_cta_v1_0.lower_limit_price_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.lower_limit_price_band, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Luld Indicator: Indicates the affect the Quote has on the Limit Up-Limit Down Price Band range.

siac_cqs_snapshot_cta_v1_0.luld_indicator = {}

-- Size: Luld Indicator
siac_cqs_snapshot_cta_v1_0.luld_indicator.size = 1

-- Parse: Luld Indicator
siac_cqs_snapshot_cta_v1_0.luld_indicator.parse = TvbRange.string

-- Display: Luld Indicator
siac_cqs_snapshot_cta_v1_0.luld_indicator.display = function(value)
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
siac_cqs_snapshot_cta_v1_0.luld_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.luld_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.luld_indicator.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.luld_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.luld_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Condition: Identifies the market condition of a quote for a security.

siac_cqs_snapshot_cta_v1_0.market_condition = {}

-- Size: Market Condition
siac_cqs_snapshot_cta_v1_0.market_condition.size = 1

-- Parse: Market Condition
siac_cqs_snapshot_cta_v1_0.market_condition.parse = TvbRange.string

-- Display: Market Condition
siac_cqs_snapshot_cta_v1_0.market_condition.display = function(value)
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
siac_cqs_snapshot_cta_v1_0.market_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.market_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.market_condition.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.market_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.market_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Category: The Message Category represents the message classification

siac_cqs_snapshot_cta_v1_0.message_category = {}

-- Size: Message Category
siac_cqs_snapshot_cta_v1_0.message_category.size = 1

-- Parse: Message Category
siac_cqs_snapshot_cta_v1_0.message_category.parse = TvbRange.string

-- Display: Message Category
siac_cqs_snapshot_cta_v1_0.message_category.labels = {
  ["R"] = "Message Category: Snapshot (R)",
}

siac_cqs_snapshot_cta_v1_0.message_category.display = function(value)
  return siac_cqs_snapshot_cta_v1_0.message_category.labels[value] or "Message Category: Unknown("..value..")"
end

-- Dissect: Message Category
siac_cqs_snapshot_cta_v1_0.message_category.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.message_category.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.message_category.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.message_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.message_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: The Message Length identifies the total message length inclusive of the Message
-- Header and Message Body

siac_cqs_snapshot_cta_v1_0.message_length = {}

-- Size: Message Length
siac_cqs_snapshot_cta_v1_0.message_length.size = 2

-- Parse: Message Length
siac_cqs_snapshot_cta_v1_0.message_length.parse = TvbRange.uint

-- Display: Message Length
siac_cqs_snapshot_cta_v1_0.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
siac_cqs_snapshot_cta_v1_0.message_length.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.message_length.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.message_length.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Messages In Block: The Number Of Messages Contained In The Block Data Of The Transmission Block

siac_cqs_snapshot_cta_v1_0.messages_in_block = {}

-- Size: Messages In Block
siac_cqs_snapshot_cta_v1_0.messages_in_block.size = 1

-- Parse: Messages In Block
siac_cqs_snapshot_cta_v1_0.messages_in_block.parse = TvbRange.uint

-- Display: Messages In Block
siac_cqs_snapshot_cta_v1_0.messages_in_block.display = function(value)
  return "Messages In Block: "..value
end

-- Dissect: Messages In Block
siac_cqs_snapshot_cta_v1_0.messages_in_block.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.messages_in_block.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.messages_in_block.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.messages_in_block.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.messages_in_block, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 1: Identifies the daily established drop level value (trigger value) associated with
-- each Decline Level 7%

siac_cqs_snapshot_cta_v1_0.mwcb_level_1 = {}

-- Size: Mwcb Level 1
siac_cqs_snapshot_cta_v1_0.mwcb_level_1.size = 8

-- Parse: Mwcb Level 1
siac_cqs_snapshot_cta_v1_0.mwcb_level_1.parse = TvbRange.int64

-- Display: Mwcb Level 1
siac_cqs_snapshot_cta_v1_0.mwcb_level_1.display = function(value)
  return "Mwcb Level 1: "..value
end

-- Translate: Mwcb Level 1
siac_cqs_snapshot_cta_v1_0.mwcb_level_1.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mwcb Level 1
siac_cqs_snapshot_cta_v1_0.mwcb_level_1.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.mwcb_level_1.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v1_0.mwcb_level_1.parse(range)
  local value = siac_cqs_snapshot_cta_v1_0.mwcb_level_1.translate(raw)
  local display = siac_cqs_snapshot_cta_v1_0.mwcb_level_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.mwcb_level_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 2: Identifies the daily established drop level value (trigger value) associated with
-- each Decline Level 13%

siac_cqs_snapshot_cta_v1_0.mwcb_level_2 = {}

-- Size: Mwcb Level 2
siac_cqs_snapshot_cta_v1_0.mwcb_level_2.size = 8

-- Parse: Mwcb Level 2
siac_cqs_snapshot_cta_v1_0.mwcb_level_2.parse = TvbRange.int64

-- Display: Mwcb Level 2
siac_cqs_snapshot_cta_v1_0.mwcb_level_2.display = function(value)
  return "Mwcb Level 2: "..value
end

-- Translate: Mwcb Level 2
siac_cqs_snapshot_cta_v1_0.mwcb_level_2.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mwcb Level 2
siac_cqs_snapshot_cta_v1_0.mwcb_level_2.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.mwcb_level_2.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v1_0.mwcb_level_2.parse(range)
  local value = siac_cqs_snapshot_cta_v1_0.mwcb_level_2.translate(raw)
  local display = siac_cqs_snapshot_cta_v1_0.mwcb_level_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.mwcb_level_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mwcb Level 3: Identifies the daily established drop level value (trigger value) associated with
-- each Decline Level 20%

siac_cqs_snapshot_cta_v1_0.mwcb_level_3 = {}

-- Size: Mwcb Level 3
siac_cqs_snapshot_cta_v1_0.mwcb_level_3.size = 8

-- Parse: Mwcb Level 3
siac_cqs_snapshot_cta_v1_0.mwcb_level_3.parse = TvbRange.int64

-- Display: Mwcb Level 3
siac_cqs_snapshot_cta_v1_0.mwcb_level_3.display = function(value)
  return "Mwcb Level 3: "..value
end

-- Translate: Mwcb Level 3
siac_cqs_snapshot_cta_v1_0.mwcb_level_3.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Mwcb Level 3
siac_cqs_snapshot_cta_v1_0.mwcb_level_3.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.mwcb_level_3.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v1_0.mwcb_level_3.parse(range)
  local value = siac_cqs_snapshot_cta_v1_0.mwcb_level_3.translate(raw)
  local display = siac_cqs_snapshot_cta_v1_0.mwcb_level_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.mwcb_level_3, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Nanosecond portion of the time

siac_cqs_snapshot_cta_v1_0.nanoseconds = {}

-- Size: Nanoseconds
siac_cqs_snapshot_cta_v1_0.nanoseconds.size = 4

-- Parse: Nanoseconds
siac_cqs_snapshot_cta_v1_0.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
siac_cqs_snapshot_cta_v1_0.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
siac_cqs_snapshot_cta_v1_0.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.nanoseconds.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.nanoseconds.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Bbo Luld Indicator: Indicates the affect that the Limit Up-Limit Down Price Band changes
-- have on the National Best Bid and National Best Offer

siac_cqs_snapshot_cta_v1_0.national_bbo_luld_indicator = {}

-- Size: National Bbo Luld Indicator
siac_cqs_snapshot_cta_v1_0.national_bbo_luld_indicator.size = 1

-- Parse: National Bbo Luld Indicator
siac_cqs_snapshot_cta_v1_0.national_bbo_luld_indicator.parse = TvbRange.string

-- Display: National Bbo Luld Indicator
siac_cqs_snapshot_cta_v1_0.national_bbo_luld_indicator.display = function(value)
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
siac_cqs_snapshot_cta_v1_0.national_bbo_luld_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.national_bbo_luld_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.national_bbo_luld_indicator.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.national_bbo_luld_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.national_bbo_luld_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Best Bid Participant Id: Identifies the Participant that submitted the Best Bid on a
-- consolidated basis

siac_cqs_snapshot_cta_v1_0.national_best_bid_participant_id = {}

-- Size: National Best Bid Participant Id
siac_cqs_snapshot_cta_v1_0.national_best_bid_participant_id.size = 1

-- Parse: National Best Bid Participant Id
siac_cqs_snapshot_cta_v1_0.national_best_bid_participant_id.parse = TvbRange.string

-- Display: National Best Bid Participant Id
siac_cqs_snapshot_cta_v1_0.national_best_bid_participant_id.labels = {
  ["A"] = "National Best Bid Participant Id: Nyse American (A)",
  ["B"] = "National Best Bid Participant Id: Nasdaq Bx (B)",
  ["C"] = "National Best Bid Participant Id: Nyse National (C)",
  ["D"] = "National Best Bid Participant Id: Adf (D)",
  ["H"] = "National Best Bid Participant Id: Miax (H)",
  ["I"] = "National Best Bid Participant Id: Ise (I)",
  ["J"] = "National Best Bid Participant Id: Cboe Edga (J)",
  ["K"] = "National Best Bid Participant Id: Cboe Edgx (K)",
  ["L"] = "National Best Bid Participant Id: Ltse (L)",
  ["M"] = "National Best Bid Participant Id: Nyse Chicago (M)",
  ["N"] = "National Best Bid Participant Id: Nyse (N)",
  ["P"] = "National Best Bid Participant Id: Nyse Arca (P)",
  ["S"] = "National Best Bid Participant Id: Cqs (S)",
  ["T"] = "National Best Bid Participant Id: Nasdaq (T)",
  ["U"] = "National Best Bid Participant Id: Memx (U)",
  ["V"] = "National Best Bid Participant Id: Iex (V)",
  ["W"] = "National Best Bid Participant Id: Cbsx (W)",
  ["X"] = "National Best Bid Participant Id: Nasdaq Psx (X)",
  ["Y"] = "National Best Bid Participant Id: Cboe Byx (Y)",
  ["Z"] = "National Best Bid Participant Id: Cboe Bzx (Z)",
}

siac_cqs_snapshot_cta_v1_0.national_best_bid_participant_id.display = function(value)
  return siac_cqs_snapshot_cta_v1_0.national_best_bid_participant_id.labels[value] or "National Best Bid Participant Id: Unknown("..value..")"
end

-- Dissect: National Best Bid Participant Id
siac_cqs_snapshot_cta_v1_0.national_best_bid_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.national_best_bid_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.national_best_bid_participant_id.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.national_best_bid_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.national_best_bid_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Best Bid Price: Represents the Best Bid Price on a consolidated basis

siac_cqs_snapshot_cta_v1_0.national_best_bid_price = {}

-- Size: National Best Bid Price
siac_cqs_snapshot_cta_v1_0.national_best_bid_price.size = 8

-- Parse: National Best Bid Price
siac_cqs_snapshot_cta_v1_0.national_best_bid_price.parse = TvbRange.uint64

-- Display: National Best Bid Price
siac_cqs_snapshot_cta_v1_0.national_best_bid_price.display = function(value)
  return "National Best Bid Price: "..value
end

-- Translate: National Best Bid Price
siac_cqs_snapshot_cta_v1_0.national_best_bid_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: National Best Bid Price
siac_cqs_snapshot_cta_v1_0.national_best_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.national_best_bid_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v1_0.national_best_bid_price.parse(range)
  local value = siac_cqs_snapshot_cta_v1_0.national_best_bid_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v1_0.national_best_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.national_best_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Best Bid Quote Condition: Identifies the Quote Condition associated with the Best Bid
-- Price on a consolidated basis

siac_cqs_snapshot_cta_v1_0.national_best_bid_quote_condition = {}

-- Size: National Best Bid Quote Condition
siac_cqs_snapshot_cta_v1_0.national_best_bid_quote_condition.size = 1

-- Parse: National Best Bid Quote Condition
siac_cqs_snapshot_cta_v1_0.national_best_bid_quote_condition.parse = TvbRange.string

-- Display: National Best Bid Quote Condition
siac_cqs_snapshot_cta_v1_0.national_best_bid_quote_condition.display = function(value)
  if value == " " then
    return "National Best Bid Quote Condition: Quote Condition Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "National Best Bid Quote Condition: Slow Quote On Offer Side (A)"
  end
  if value == "B" then
    return "National Best Bid Quote Condition: Slow Quote On Bid Side (B)"
  end
  if value == "C" then
    return "National Best Bid Quote Condition: Closing (C)"
  end
  if value == "E" then
    return "National Best Bid Quote Condition: Slow Quote Due To Lrp Or Gap Quote On The Bid Side (E)"
  end
  if value == "F" then
    return "National Best Bid Quote Condition: Slow Quote Due To Lrp Or Gap Quote On The Offer Side (F)"
  end
  if value == "H" then
    return "National Best Bid Quote Condition: Slow Quote On The Bid And Offer Sides (H)"
  end
  if value == "L" then
    return "National Best Bid Quote Condition: Closed Market Maker (L)"
  end
  if value == "N" then
    return "National Best Bid Quote Condition: Non Firm Quote (N)"
  end
  if value == "O" then
    return "National Best Bid Quote Condition: Opening Quote (O)"
  end
  if value == "R" then
    return "National Best Bid Quote Condition: Regular Finra Open (R)"
  end
  if value == "U" then
    return "National Best Bid Quote Condition: Slow Quote Due To Liquidity Replenishment Point Or Gap Quote On Both The Bid And Offer Sides (U)"
  end
  if value == "W" then
    return "National Best Bid Quote Condition: Slow Quote Due To Set Slow List On Both The Bid And Offer Sides (W)"
  end
  if value == "4" then
    return "National Best Bid Quote Condition: On Demand Intra Day Auction (4)"
  end

  return "National Best Bid Quote Condition: Unknown("..value..")"
end

-- Dissect: National Best Bid Quote Condition
siac_cqs_snapshot_cta_v1_0.national_best_bid_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.national_best_bid_quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.national_best_bid_quote_condition.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.national_best_bid_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.national_best_bid_quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Best Bid Size: Represents the Best Bid Size associated with the Best Bid Price on a
-- consolidated basis

siac_cqs_snapshot_cta_v1_0.national_best_bid_size = {}

-- Size: National Best Bid Size
siac_cqs_snapshot_cta_v1_0.national_best_bid_size.size = 4

-- Parse: National Best Bid Size
siac_cqs_snapshot_cta_v1_0.national_best_bid_size.parse = TvbRange.uint

-- Display: National Best Bid Size
siac_cqs_snapshot_cta_v1_0.national_best_bid_size.display = function(value)
  return "National Best Bid Size: "..value
end

-- Dissect: National Best Bid Size
siac_cqs_snapshot_cta_v1_0.national_best_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.national_best_bid_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.national_best_bid_size.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.national_best_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.national_best_bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Best Offer Participant Id: Identifies the Participant that submitted the Best Offer on a
-- consolidated basis

siac_cqs_snapshot_cta_v1_0.national_best_offer_participant_id = {}

-- Size: National Best Offer Participant Id
siac_cqs_snapshot_cta_v1_0.national_best_offer_participant_id.size = 1

-- Parse: National Best Offer Participant Id
siac_cqs_snapshot_cta_v1_0.national_best_offer_participant_id.parse = TvbRange.string

-- Display: National Best Offer Participant Id
siac_cqs_snapshot_cta_v1_0.national_best_offer_participant_id.labels = {
  ["A"] = "National Best Offer Participant Id: Nyse American (A)",
  ["B"] = "National Best Offer Participant Id: Nasdaq Bx (B)",
  ["C"] = "National Best Offer Participant Id: Nyse National (C)",
  ["D"] = "National Best Offer Participant Id: Adf (D)",
  ["H"] = "National Best Offer Participant Id: Miax (H)",
  ["I"] = "National Best Offer Participant Id: Ise (I)",
  ["J"] = "National Best Offer Participant Id: Cboe Edga (J)",
  ["K"] = "National Best Offer Participant Id: Cboe Edgx (K)",
  ["L"] = "National Best Offer Participant Id: Ltse (L)",
  ["M"] = "National Best Offer Participant Id: Nyse Chicago (M)",
  ["N"] = "National Best Offer Participant Id: Nyse (N)",
  ["P"] = "National Best Offer Participant Id: Nyse Arca (P)",
  ["S"] = "National Best Offer Participant Id: Cqs (S)",
  ["T"] = "National Best Offer Participant Id: Nasdaq (T)",
  ["U"] = "National Best Offer Participant Id: Memx (U)",
  ["V"] = "National Best Offer Participant Id: Iex (V)",
  ["W"] = "National Best Offer Participant Id: Cbsx (W)",
  ["X"] = "National Best Offer Participant Id: Nasdaq Psx (X)",
  ["Y"] = "National Best Offer Participant Id: Cboe Byx (Y)",
  ["Z"] = "National Best Offer Participant Id: Cboe Bzx (Z)",
}

siac_cqs_snapshot_cta_v1_0.national_best_offer_participant_id.display = function(value)
  return siac_cqs_snapshot_cta_v1_0.national_best_offer_participant_id.labels[value] or "National Best Offer Participant Id: Unknown("..value..")"
end

-- Dissect: National Best Offer Participant Id
siac_cqs_snapshot_cta_v1_0.national_best_offer_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.national_best_offer_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.national_best_offer_participant_id.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.national_best_offer_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.national_best_offer_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Best Offer Price: Represents the Best Bid Price on a consolidated basis

siac_cqs_snapshot_cta_v1_0.national_best_offer_price = {}

-- Size: National Best Offer Price
siac_cqs_snapshot_cta_v1_0.national_best_offer_price.size = 8

-- Parse: National Best Offer Price
siac_cqs_snapshot_cta_v1_0.national_best_offer_price.parse = TvbRange.uint64

-- Display: National Best Offer Price
siac_cqs_snapshot_cta_v1_0.national_best_offer_price.display = function(value)
  return "National Best Offer Price: "..value
end

-- Translate: National Best Offer Price
siac_cqs_snapshot_cta_v1_0.national_best_offer_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: National Best Offer Price
siac_cqs_snapshot_cta_v1_0.national_best_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.national_best_offer_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v1_0.national_best_offer_price.parse(range)
  local value = siac_cqs_snapshot_cta_v1_0.national_best_offer_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v1_0.national_best_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.national_best_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Best Offer Quote Condition: Identifies the Quote Condition associated with the Best
-- Offer Price on a consolidated basis

siac_cqs_snapshot_cta_v1_0.national_best_offer_quote_condition = {}

-- Size: National Best Offer Quote Condition
siac_cqs_snapshot_cta_v1_0.national_best_offer_quote_condition.size = 1

-- Parse: National Best Offer Quote Condition
siac_cqs_snapshot_cta_v1_0.national_best_offer_quote_condition.parse = TvbRange.string

-- Display: National Best Offer Quote Condition
siac_cqs_snapshot_cta_v1_0.national_best_offer_quote_condition.display = function(value)
  if value == " " then
    return "National Best Offer Quote Condition: Quote Condition Not Applicable (<whitespace>)"
  end
  if value == "A" then
    return "National Best Offer Quote Condition: Slow Quote On Offer Side (A)"
  end
  if value == "B" then
    return "National Best Offer Quote Condition: Slow Quote On Bid Side (B)"
  end
  if value == "C" then
    return "National Best Offer Quote Condition: Closing (C)"
  end
  if value == "E" then
    return "National Best Offer Quote Condition: Slow Quote Due To Lrp Or Gap Quote On The Bid Side (E)"
  end
  if value == "F" then
    return "National Best Offer Quote Condition: Slow Quote Due To Lrp Or Gap Quote On The Offer Side (F)"
  end
  if value == "H" then
    return "National Best Offer Quote Condition: Slow Quote On The Bid And Offer Sides (H)"
  end
  if value == "L" then
    return "National Best Offer Quote Condition: Closed Market Maker (L)"
  end
  if value == "N" then
    return "National Best Offer Quote Condition: Non Firm Quote (N)"
  end
  if value == "O" then
    return "National Best Offer Quote Condition: Opening Quote (O)"
  end
  if value == "R" then
    return "National Best Offer Quote Condition: Regular Finra Open (R)"
  end
  if value == "U" then
    return "National Best Offer Quote Condition: Slow Quote Due To Liquidity Replenishment Point Or Gap Quote On Both The Bid And Offer Sides (U)"
  end
  if value == "W" then
    return "National Best Offer Quote Condition: Slow Quote Due To Set Slow List On Both The Bid And Offer Sides (W)"
  end
  if value == "4" then
    return "National Best Offer Quote Condition: On Demand Intra Day Auction (4)"
  end

  return "National Best Offer Quote Condition: Unknown("..value..")"
end

-- Dissect: National Best Offer Quote Condition
siac_cqs_snapshot_cta_v1_0.national_best_offer_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.national_best_offer_quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.national_best_offer_quote_condition.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.national_best_offer_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.national_best_offer_quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- National Best Offer Size: Represents the Best Offer Size associated with the Best Bid Price on a
-- consolidated basis

siac_cqs_snapshot_cta_v1_0.national_best_offer_size = {}

-- Size: National Best Offer Size
siac_cqs_snapshot_cta_v1_0.national_best_offer_size.size = 4

-- Parse: National Best Offer Size
siac_cqs_snapshot_cta_v1_0.national_best_offer_size.parse = TvbRange.uint

-- Display: National Best Offer Size
siac_cqs_snapshot_cta_v1_0.national_best_offer_size.display = function(value)
  return "National Best Offer Size: "..value
end

-- Dissect: National Best Offer Size
siac_cqs_snapshot_cta_v1_0.national_best_offer_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.national_best_offer_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.national_best_offer_size.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.national_best_offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.national_best_offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Extensions: Identifies the number of manual or automatic extensions the applicable
-- auction has received

siac_cqs_snapshot_cta_v1_0.number_of_extensions = {}

-- Size: Number Of Extensions
siac_cqs_snapshot_cta_v1_0.number_of_extensions.size = 1

-- Parse: Number Of Extensions
siac_cqs_snapshot_cta_v1_0.number_of_extensions.parse = TvbRange.uint

-- Display: Number Of Extensions
siac_cqs_snapshot_cta_v1_0.number_of_extensions.display = function(value)
  return "Number Of Extensions: "..value
end

-- Dissect: Number Of Extensions
siac_cqs_snapshot_cta_v1_0.number_of_extensions.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.number_of_extensions.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.number_of_extensions.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.number_of_extensions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.number_of_extensions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Price: Represents the lowest price acceptable to a prospective seller at a particular time
-- for a security

siac_cqs_snapshot_cta_v1_0.offer_price = {}

-- Size: Offer Price
siac_cqs_snapshot_cta_v1_0.offer_price.size = 8

-- Parse: Offer Price
siac_cqs_snapshot_cta_v1_0.offer_price.parse = TvbRange.uint64

-- Display: Offer Price
siac_cqs_snapshot_cta_v1_0.offer_price.display = function(value)
  return "Offer Price: "..value
end

-- Translate: Offer Price
siac_cqs_snapshot_cta_v1_0.offer_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Offer Price
siac_cqs_snapshot_cta_v1_0.offer_price.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.offer_price.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v1_0.offer_price.parse(range)
  local value = siac_cqs_snapshot_cta_v1_0.offer_price.translate(raw)
  local display = siac_cqs_snapshot_cta_v1_0.offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size: The Offer Size identifies the number of round-lots, for a security

siac_cqs_snapshot_cta_v1_0.offer_size = {}

-- Size: Offer Size
siac_cqs_snapshot_cta_v1_0.offer_size.size = 4

-- Parse: Offer Size
siac_cqs_snapshot_cta_v1_0.offer_size.parse = TvbRange.uint

-- Display: Offer Size
siac_cqs_snapshot_cta_v1_0.offer_size.display = function(value)
  return "Offer Size: "..value
end

-- Dissect: Offer Size
siac_cqs_snapshot_cta_v1_0.offer_size.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.offer_size.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.offer_size.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Participant or Processor that generated the message

siac_cqs_snapshot_cta_v1_0.participant_id = {}

-- Size: Participant Id
siac_cqs_snapshot_cta_v1_0.participant_id.size = 1

-- Parse: Participant Id
siac_cqs_snapshot_cta_v1_0.participant_id.parse = TvbRange.string

-- Display: Participant Id
siac_cqs_snapshot_cta_v1_0.participant_id.labels = {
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
  ["S"] = "Participant Id: Cqs (S)",
  ["T"] = "Participant Id: Nasdaq (T)",
  ["U"] = "Participant Id: Memx (U)",
  ["V"] = "Participant Id: Iex (V)",
  ["W"] = "Participant Id: Cbsx (W)",
  ["X"] = "Participant Id: Nasdaq Psx (X)",
  ["Y"] = "Participant Id: Cboe Byx (Y)",
  ["Z"] = "Participant Id: Cboe Bzx (Z)",
}

siac_cqs_snapshot_cta_v1_0.participant_id.display = function(value)
  return siac_cqs_snapshot_cta_v1_0.participant_id.labels[value] or "Participant Id: Unknown("..value..")"
end

-- Dissect: Participant Id
siac_cqs_snapshot_cta_v1_0.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.participant_id.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Listing Market Participant Id: Identifies the Primary Listing Market for a security

siac_cqs_snapshot_cta_v1_0.primary_listing_market_participant_id = {}

-- Size: Primary Listing Market Participant Id
siac_cqs_snapshot_cta_v1_0.primary_listing_market_participant_id.size = 1

-- Parse: Primary Listing Market Participant Id
siac_cqs_snapshot_cta_v1_0.primary_listing_market_participant_id.parse = TvbRange.string

-- Display: Primary Listing Market Participant Id
siac_cqs_snapshot_cta_v1_0.primary_listing_market_participant_id.display = function(value)
  if value == " " then
    return "Primary Listing Market Participant Id: Not Applicable (<whitespace>)"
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
    return "Primary Listing Market Participant Id: Adf (D)"
  end
  if value == "H" then
    return "Primary Listing Market Participant Id: Miax (H)"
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
  if value == "U" then
    return "Primary Listing Market Participant Id: Memx (U)"
  end
  if value == "V" then
    return "Primary Listing Market Participant Id: Iex (V)"
  end
  if value == "W" then
    return "Primary Listing Market Participant Id: Cbsx (W)"
  end
  if value == "X" then
    return "Primary Listing Market Participant Id: Nasdaq Psx (X)"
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
siac_cqs_snapshot_cta_v1_0.primary_listing_market_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.primary_listing_market_participant_id.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.primary_listing_market_participant_id.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.primary_listing_market_participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.primary_listing_market_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Condition: Denotes a particular condition applicable to the quote.

siac_cqs_snapshot_cta_v1_0.quote_condition = {}

-- Size: Quote Condition
siac_cqs_snapshot_cta_v1_0.quote_condition.size = 1

-- Parse: Quote Condition
siac_cqs_snapshot_cta_v1_0.quote_condition.parse = TvbRange.string

-- Display: Quote Condition
siac_cqs_snapshot_cta_v1_0.quote_condition.display = function(value)
  if value == " " then
    return "Quote Condition: Not Applicable (<whitespace>)"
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
siac_cqs_snapshot_cta_v1_0.quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.quote_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.quote_condition.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved: Field is reserved for future use.

siac_cqs_snapshot_cta_v1_0.reserved = {}

-- Size: Reserved
siac_cqs_snapshot_cta_v1_0.reserved.size = 1

-- Parse: Reserved
siac_cqs_snapshot_cta_v1_0.reserved.parse = TvbRange.bytes

-- Display: Reserved
siac_cqs_snapshot_cta_v1_0.reserved.display = function(value)
  return "Reserved: "..value
end

-- Dissect: Reserved
siac_cqs_snapshot_cta_v1_0.reserved.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.reserved.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.reserved.parse(range):tohex(false, " ")
  local display = siac_cqs_snapshot_cta_v1_0.reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.reserved, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Retail Interest Indicator: When Retail Price Improvement (RPI) interest is priced better than the
-- Protected Best Bid or Offer (PBBO) by a minimum of $0.001, an indication of interest on the Bid,
-- Offer, or both the Bid and Offer will identify that interest will be eligible to interact with
-- incoming Retail Order interest.

siac_cqs_snapshot_cta_v1_0.retail_interest_indicator = {}

-- Size: Retail Interest Indicator
siac_cqs_snapshot_cta_v1_0.retail_interest_indicator.size = 1

-- Parse: Retail Interest Indicator
siac_cqs_snapshot_cta_v1_0.retail_interest_indicator.parse = TvbRange.string

-- Display: Retail Interest Indicator
siac_cqs_snapshot_cta_v1_0.retail_interest_indicator.display = function(value)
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
siac_cqs_snapshot_cta_v1_0.retail_interest_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.retail_interest_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.retail_interest_indicator.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.retail_interest_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.retail_interest_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: contains the number of seconds from Epoch 1/1/1970, 00:00:00 UTC

siac_cqs_snapshot_cta_v1_0.seconds = {}

-- Size: Seconds
siac_cqs_snapshot_cta_v1_0.seconds.size = 4

-- Parse: Seconds
siac_cqs_snapshot_cta_v1_0.seconds.parse = TvbRange.uint

-- Dissect: Seconds
siac_cqs_snapshot_cta_v1_0.seconds.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.seconds.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_siac_cqs_snapshot_cta_v1_0.fields.seconds
  if siac_cqs_snapshot_cta_v1_0.timestamp_format == 3 then field = omi_siac_cqs_snapshot_cta_v1_0.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Contains the security symbol

siac_cqs_snapshot_cta_v1_0.security_symbol = {}

-- Size: Security Symbol
siac_cqs_snapshot_cta_v1_0.security_symbol.size = 11

-- Display: Security Symbol
siac_cqs_snapshot_cta_v1_0.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
siac_cqs_snapshot_cta_v1_0.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = siac_cqs_snapshot_cta_v1_0.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Condition: Identifies the settlement condition for a security

siac_cqs_snapshot_cta_v1_0.settlement_condition = {}

-- Size: Settlement Condition
siac_cqs_snapshot_cta_v1_0.settlement_condition.size = 1

-- Parse: Settlement Condition
siac_cqs_snapshot_cta_v1_0.settlement_condition.parse = TvbRange.string

-- Display: Settlement Condition
siac_cqs_snapshot_cta_v1_0.settlement_condition.display = function(value)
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
siac_cqs_snapshot_cta_v1_0.settlement_condition.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.settlement_condition.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.settlement_condition.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.settlement_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.settlement_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Restriction Indicator: Identifies whether or not a Short Sale Restriction is in effect

siac_cqs_snapshot_cta_v1_0.short_sale_restriction_indicator = {}

-- Size: Short Sale Restriction Indicator
siac_cqs_snapshot_cta_v1_0.short_sale_restriction_indicator.size = 1

-- Parse: Short Sale Restriction Indicator
siac_cqs_snapshot_cta_v1_0.short_sale_restriction_indicator.parse = TvbRange.string

-- Display: Short Sale Restriction Indicator
siac_cqs_snapshot_cta_v1_0.short_sale_restriction_indicator.display = function(value)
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
siac_cqs_snapshot_cta_v1_0.short_sale_restriction_indicator.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.short_sale_restriction_indicator.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.short_sale_restriction_indicator.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.short_sale_restriction_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.short_sale_restriction_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Snapshot Message Type

siac_cqs_snapshot_cta_v1_0.snapshot_message_type = {}

-- Size: Snapshot Message Type
siac_cqs_snapshot_cta_v1_0.snapshot_message_type.size = 1

-- Parse: Snapshot Message Type
siac_cqs_snapshot_cta_v1_0.snapshot_message_type.parse = TvbRange.string

-- Display: Snapshot Message Type
siac_cqs_snapshot_cta_v1_0.snapshot_message_type.labels = {
  ["T"] = "Snapshot Message Type: Line Integrity Message (T)",
  ["K"] = "Snapshot Message Type: Market Wide Circuit Breaker Decline Level Status Snapshot Message (K)",
  ["C"] = "Snapshot Message Type: Consolidated Snapshot Message (C)",
  ["P"] = "Snapshot Message Type: Participant Snapshot Message (P)",
  ["F"] = "Snapshot Message Type: Finra Snapshot Message (F)",
}

siac_cqs_snapshot_cta_v1_0.snapshot_message_type.display = function(value)
  return siac_cqs_snapshot_cta_v1_0.snapshot_message_type.labels[value] or "Snapshot Message Type: Unknown("..value..")"
end

-- Dissect: Snapshot Message Type
siac_cqs_snapshot_cta_v1_0.snapshot_message_type.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.snapshot_message_type.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.snapshot_message_type.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.snapshot_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.snapshot_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Totpubseqrollover: Indicates the number of times the sequence number has previously rolled over
-- for the Real-Time Output line on which the symbol resides

siac_cqs_snapshot_cta_v1_0.totpubseqrollover = {}

-- Size: Totpubseqrollover
siac_cqs_snapshot_cta_v1_0.totpubseqrollover.size = 1

-- Parse: Totpubseqrollover
siac_cqs_snapshot_cta_v1_0.totpubseqrollover.parse = TvbRange.uint

-- Display: Totpubseqrollover
siac_cqs_snapshot_cta_v1_0.totpubseqrollover.display = function(value)
  return "Totpubseqrollover: "..value
end

-- Dissect: Totpubseqrollover
siac_cqs_snapshot_cta_v1_0.totpubseqrollover.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.totpubseqrollover.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.totpubseqrollover.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.totpubseqrollover.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.totpubseqrollover, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper Limit Price Band: It represents the upper price band value for a security

siac_cqs_snapshot_cta_v1_0.upper_limit_price_band = {}

-- Size: Upper Limit Price Band
siac_cqs_snapshot_cta_v1_0.upper_limit_price_band.size = 8

-- Parse: Upper Limit Price Band
siac_cqs_snapshot_cta_v1_0.upper_limit_price_band.parse = TvbRange.uint64

-- Display: Upper Limit Price Band
siac_cqs_snapshot_cta_v1_0.upper_limit_price_band.display = function(value)
  return "Upper Limit Price Band: "..value
end

-- Translate: Upper Limit Price Band
siac_cqs_snapshot_cta_v1_0.upper_limit_price_band.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Upper Limit Price Band
siac_cqs_snapshot_cta_v1_0.upper_limit_price_band.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.upper_limit_price_band.size
  local range = buffer(offset, length)
  local raw = siac_cqs_snapshot_cta_v1_0.upper_limit_price_band.parse(range)
  local value = siac_cqs_snapshot_cta_v1_0.upper_limit_price_band.translate(raw)
  local display = siac_cqs_snapshot_cta_v1_0.upper_limit_price_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.upper_limit_price_band, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Designates The Cqs Binary Version

siac_cqs_snapshot_cta_v1_0.version = {}

-- Size: Version
siac_cqs_snapshot_cta_v1_0.version.size = 1

-- Parse: Version
siac_cqs_snapshot_cta_v1_0.version.parse = TvbRange.uint

-- Display: Version
siac_cqs_snapshot_cta_v1_0.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
siac_cqs_snapshot_cta_v1_0.version.dissect = function(buffer, offset, packet, parent)
  local length = siac_cqs_snapshot_cta_v1_0.version.size
  local range = buffer(offset, length)
  local value = siac_cqs_snapshot_cta_v1_0.version.parse(range)
  local display = siac_cqs_snapshot_cta_v1_0.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Siac Cqs Snapshot Cta 1.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- Finra Snapshot Message: The FINRA Snapshot message is a SIP Generated Message used to report
-- FINRA Best Bid and Offer

siac_cqs_snapshot_cta_v1_0.finra_snapshot_message = {}

-- Size: Finra Snapshot Message
siac_cqs_snapshot_cta_v1_0.finra_snapshot_message.size =
  siac_cqs_snapshot_cta_v1_0.participant_id.size + 
  siac_cqs_snapshot_cta_v1_0.security_symbol.size + 
  siac_cqs_snapshot_cta_v1_0.finra_best_bid_quote_condition.size + 
  siac_cqs_snapshot_cta_v1_0.finra_best_bid_price.size + 
  siac_cqs_snapshot_cta_v1_0.finra_best_bid_size.size + 
  siac_cqs_snapshot_cta_v1_0.finra_best_bid_market_maker_id.size + 
  siac_cqs_snapshot_cta_v1_0.finra_best_offer_quote_condition.size + 
  siac_cqs_snapshot_cta_v1_0.finra_best_offer_price.size + 
  siac_cqs_snapshot_cta_v1_0.finra_best_offer_size.size + 
  siac_cqs_snapshot_cta_v1_0.finra_best_offer_market_maker_id.size + 
  siac_cqs_snapshot_cta_v1_0.finra_bbo_luld_indicator.size + 
  siac_cqs_snapshot_cta_v1_0.high_indication_price.size + 
  siac_cqs_snapshot_cta_v1_0.low_indication_price.size + 
  siac_cqs_snapshot_cta_v1_0.halt_reason.size

-- Display: Finra Snapshot Message
siac_cqs_snapshot_cta_v1_0.finra_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Finra Snapshot Message
siac_cqs_snapshot_cta_v1_0.finra_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_snapshot_cta_v1_0.participant_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_snapshot_cta_v1_0.security_symbol.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Quote Condition: Char
  index, finra_best_bid_quote_condition = siac_cqs_snapshot_cta_v1_0.finra_best_bid_quote_condition.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Price: Long
  index, finra_best_bid_price = siac_cqs_snapshot_cta_v1_0.finra_best_bid_price.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Size: Integer
  index, finra_best_bid_size = siac_cqs_snapshot_cta_v1_0.finra_best_bid_size.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Market Maker Id: Char[]
  index, finra_best_bid_market_maker_id = siac_cqs_snapshot_cta_v1_0.finra_best_bid_market_maker_id.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Quote Condition: Char
  index, finra_best_offer_quote_condition = siac_cqs_snapshot_cta_v1_0.finra_best_offer_quote_condition.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Price: Long
  index, finra_best_offer_price = siac_cqs_snapshot_cta_v1_0.finra_best_offer_price.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Size: Integer
  index, finra_best_offer_size = siac_cqs_snapshot_cta_v1_0.finra_best_offer_size.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Market Maker Id: Char[]
  index, finra_best_offer_market_maker_id = siac_cqs_snapshot_cta_v1_0.finra_best_offer_market_maker_id.dissect(buffer, index, packet, parent)

  -- Finra Bbo Luld Indicator: Char
  index, finra_bbo_luld_indicator = siac_cqs_snapshot_cta_v1_0.finra_bbo_luld_indicator.dissect(buffer, index, packet, parent)

  -- High Indication Price: Long
  index, high_indication_price = siac_cqs_snapshot_cta_v1_0.high_indication_price.dissect(buffer, index, packet, parent)

  -- Low Indication Price: Long
  index, low_indication_price = siac_cqs_snapshot_cta_v1_0.low_indication_price.dissect(buffer, index, packet, parent)

  -- Halt Reason: Char
  index, halt_reason = siac_cqs_snapshot_cta_v1_0.halt_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Finra Snapshot Message
siac_cqs_snapshot_cta_v1_0.finra_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.finra_snapshot_message, buffer(offset, 0))
    local index = siac_cqs_snapshot_cta_v1_0.finra_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_snapshot_cta_v1_0.finra_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_snapshot_cta_v1_0.finra_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Participant Snapshot Message: a SIP Generated Message used to report information for each
-- Security Symbol

siac_cqs_snapshot_cta_v1_0.participant_snapshot_message = {}

-- Size: Participant Snapshot Message
siac_cqs_snapshot_cta_v1_0.participant_snapshot_message.size =
  siac_cqs_snapshot_cta_v1_0.participant_id.size + 
  siac_cqs_snapshot_cta_v1_0.security_symbol.size + 
  siac_cqs_snapshot_cta_v1_0.quote_condition.size + 
  siac_cqs_snapshot_cta_v1_0.bid_price.size + 
  siac_cqs_snapshot_cta_v1_0.bid_size.size + 
  siac_cqs_snapshot_cta_v1_0.offer_price.size + 
  siac_cqs_snapshot_cta_v1_0.offer_size.size + 
  siac_cqs_snapshot_cta_v1_0.retail_interest_indicator.size + 
  siac_cqs_snapshot_cta_v1_0.settlement_condition.size + 
  siac_cqs_snapshot_cta_v1_0.market_condition.size + 
  siac_cqs_snapshot_cta_v1_0.luld_indicator.size + 
  siac_cqs_snapshot_cta_v1_0.high_indication_price.size + 
  siac_cqs_snapshot_cta_v1_0.low_indication_price.size + 
  siac_cqs_snapshot_cta_v1_0.halt_reason.size

-- Display: Participant Snapshot Message
siac_cqs_snapshot_cta_v1_0.participant_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Participant Snapshot Message
siac_cqs_snapshot_cta_v1_0.participant_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_snapshot_cta_v1_0.participant_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_snapshot_cta_v1_0.security_symbol.dissect(buffer, index, packet, parent)

  -- Quote Condition: Char
  index, quote_condition = siac_cqs_snapshot_cta_v1_0.quote_condition.dissect(buffer, index, packet, parent)

  -- Bid Price: Long
  index, bid_price = siac_cqs_snapshot_cta_v1_0.bid_price.dissect(buffer, index, packet, parent)

  -- Bid Size: Integer
  index, bid_size = siac_cqs_snapshot_cta_v1_0.bid_size.dissect(buffer, index, packet, parent)

  -- Offer Price: Long
  index, offer_price = siac_cqs_snapshot_cta_v1_0.offer_price.dissect(buffer, index, packet, parent)

  -- Offer Size: Integer
  index, offer_size = siac_cqs_snapshot_cta_v1_0.offer_size.dissect(buffer, index, packet, parent)

  -- Retail Interest Indicator: Char
  index, retail_interest_indicator = siac_cqs_snapshot_cta_v1_0.retail_interest_indicator.dissect(buffer, index, packet, parent)

  -- Settlement Condition: Char
  index, settlement_condition = siac_cqs_snapshot_cta_v1_0.settlement_condition.dissect(buffer, index, packet, parent)

  -- Market Condition: Char
  index, market_condition = siac_cqs_snapshot_cta_v1_0.market_condition.dissect(buffer, index, packet, parent)

  -- Luld Indicator: Char
  index, luld_indicator = siac_cqs_snapshot_cta_v1_0.luld_indicator.dissect(buffer, index, packet, parent)

  -- High Indication Price: Long
  index, high_indication_price = siac_cqs_snapshot_cta_v1_0.high_indication_price.dissect(buffer, index, packet, parent)

  -- Low Indication Price: Long
  index, low_indication_price = siac_cqs_snapshot_cta_v1_0.low_indication_price.dissect(buffer, index, packet, parent)

  -- Halt Reason: Char
  index, halt_reason = siac_cqs_snapshot_cta_v1_0.halt_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Participant Snapshot Message
siac_cqs_snapshot_cta_v1_0.participant_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.participant_snapshot_message, buffer(offset, 0))
    local index = siac_cqs_snapshot_cta_v1_0.participant_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_snapshot_cta_v1_0.participant_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_snapshot_cta_v1_0.participant_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Consolidated Snapshot Message: a SIP Generated Message used to report information for each
-- Security Symbol

siac_cqs_snapshot_cta_v1_0.consolidated_snapshot_message = {}

-- Size: Consolidated Snapshot Message
siac_cqs_snapshot_cta_v1_0.consolidated_snapshot_message.size =
  siac_cqs_snapshot_cta_v1_0.participant_id.size + 
  siac_cqs_snapshot_cta_v1_0.security_symbol.size + 
  siac_cqs_snapshot_cta_v1_0.instrument_type.size + 
  siac_cqs_snapshot_cta_v1_0.lower_limit_price_band.size + 
  siac_cqs_snapshot_cta_v1_0.upper_limit_price_band.size + 
  siac_cqs_snapshot_cta_v1_0.auction_collar_reference_price.size + 
  siac_cqs_snapshot_cta_v1_0.auction_collar_upper_threshold_price.size + 
  siac_cqs_snapshot_cta_v1_0.auction_collar_lower_threshold_price.size + 
  siac_cqs_snapshot_cta_v1_0.number_of_extensions.size + 
  siac_cqs_snapshot_cta_v1_0.national_best_bid_participant_id.size + 
  siac_cqs_snapshot_cta_v1_0.national_best_bid_quote_condition.size + 
  siac_cqs_snapshot_cta_v1_0.national_best_bid_price.size + 
  siac_cqs_snapshot_cta_v1_0.national_best_bid_size.size + 
  siac_cqs_snapshot_cta_v1_0.finra_best_bid_market_maker_id.size + 
  siac_cqs_snapshot_cta_v1_0.national_best_offer_participant_id.size + 
  siac_cqs_snapshot_cta_v1_0.national_best_offer_quote_condition.size + 
  siac_cqs_snapshot_cta_v1_0.national_best_offer_price.size + 
  siac_cqs_snapshot_cta_v1_0.national_best_offer_size.size + 
  siac_cqs_snapshot_cta_v1_0.finra_best_offer_market_maker_id.size + 
  siac_cqs_snapshot_cta_v1_0.national_bbo_luld_indicator.size + 
  siac_cqs_snapshot_cta_v1_0.primary_listing_market_participant_id.size + 
  siac_cqs_snapshot_cta_v1_0.financial_status_indicator.size + 
  siac_cqs_snapshot_cta_v1_0.short_sale_restriction_indicator.size + 
  siac_cqs_snapshot_cta_v1_0.halt_reason.size + 
  siac_cqs_snapshot_cta_v1_0.future.size

-- Display: Consolidated Snapshot Message
siac_cqs_snapshot_cta_v1_0.consolidated_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Snapshot Message
siac_cqs_snapshot_cta_v1_0.consolidated_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_snapshot_cta_v1_0.participant_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Char[]
  index, security_symbol = siac_cqs_snapshot_cta_v1_0.security_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Type: Char
  index, instrument_type = siac_cqs_snapshot_cta_v1_0.instrument_type.dissect(buffer, index, packet, parent)

  -- Lower Limit Price Band: Long
  index, lower_limit_price_band = siac_cqs_snapshot_cta_v1_0.lower_limit_price_band.dissect(buffer, index, packet, parent)

  -- Upper Limit Price Band: Long
  index, upper_limit_price_band = siac_cqs_snapshot_cta_v1_0.upper_limit_price_band.dissect(buffer, index, packet, parent)

  -- Auction Collar Reference Price: Long
  index, auction_collar_reference_price = siac_cqs_snapshot_cta_v1_0.auction_collar_reference_price.dissect(buffer, index, packet, parent)

  -- Auction Collar Upper Threshold Price: Long
  index, auction_collar_upper_threshold_price = siac_cqs_snapshot_cta_v1_0.auction_collar_upper_threshold_price.dissect(buffer, index, packet, parent)

  -- Auction Collar Lower Threshold Price: Long
  index, auction_collar_lower_threshold_price = siac_cqs_snapshot_cta_v1_0.auction_collar_lower_threshold_price.dissect(buffer, index, packet, parent)

  -- Number Of Extensions: Byte
  index, number_of_extensions = siac_cqs_snapshot_cta_v1_0.number_of_extensions.dissect(buffer, index, packet, parent)

  -- National Best Bid Participant Id: Char
  index, national_best_bid_participant_id = siac_cqs_snapshot_cta_v1_0.national_best_bid_participant_id.dissect(buffer, index, packet, parent)

  -- National Best Bid Quote Condition: Char
  index, national_best_bid_quote_condition = siac_cqs_snapshot_cta_v1_0.national_best_bid_quote_condition.dissect(buffer, index, packet, parent)

  -- National Best Bid Price: Long
  index, national_best_bid_price = siac_cqs_snapshot_cta_v1_0.national_best_bid_price.dissect(buffer, index, packet, parent)

  -- National Best Bid Size: Integer
  index, national_best_bid_size = siac_cqs_snapshot_cta_v1_0.national_best_bid_size.dissect(buffer, index, packet, parent)

  -- Finra Best Bid Market Maker Id: Char[]
  index, finra_best_bid_market_maker_id = siac_cqs_snapshot_cta_v1_0.finra_best_bid_market_maker_id.dissect(buffer, index, packet, parent)

  -- National Best Offer Participant Id: Char
  index, national_best_offer_participant_id = siac_cqs_snapshot_cta_v1_0.national_best_offer_participant_id.dissect(buffer, index, packet, parent)

  -- National Best Offer Quote Condition: Char
  index, national_best_offer_quote_condition = siac_cqs_snapshot_cta_v1_0.national_best_offer_quote_condition.dissect(buffer, index, packet, parent)

  -- National Best Offer Price: Long
  index, national_best_offer_price = siac_cqs_snapshot_cta_v1_0.national_best_offer_price.dissect(buffer, index, packet, parent)

  -- National Best Offer Size: Integer
  index, national_best_offer_size = siac_cqs_snapshot_cta_v1_0.national_best_offer_size.dissect(buffer, index, packet, parent)

  -- Finra Best Offer Market Maker Id: Char[]
  index, finra_best_offer_market_maker_id = siac_cqs_snapshot_cta_v1_0.finra_best_offer_market_maker_id.dissect(buffer, index, packet, parent)

  -- National Bbo Luld Indicator: Char
  index, national_bbo_luld_indicator = siac_cqs_snapshot_cta_v1_0.national_bbo_luld_indicator.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Participant Id: Char
  index, primary_listing_market_participant_id = siac_cqs_snapshot_cta_v1_0.primary_listing_market_participant_id.dissect(buffer, index, packet, parent)

  -- Financial Status Indicator: Char
  index, financial_status_indicator = siac_cqs_snapshot_cta_v1_0.financial_status_indicator.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction Indicator: Char
  index, short_sale_restriction_indicator = siac_cqs_snapshot_cta_v1_0.short_sale_restriction_indicator.dissect(buffer, index, packet, parent)

  -- Halt Reason: Char
  index, halt_reason = siac_cqs_snapshot_cta_v1_0.halt_reason.dissect(buffer, index, packet, parent)

  -- Future: Char[]
  index, future = siac_cqs_snapshot_cta_v1_0.future.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated Snapshot Message
siac_cqs_snapshot_cta_v1_0.consolidated_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.consolidated_snapshot_message, buffer(offset, 0))
    local index = siac_cqs_snapshot_cta_v1_0.consolidated_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_snapshot_cta_v1_0.consolidated_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_snapshot_cta_v1_0.consolidated_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Wide Circuit Breaker Decline Level Status Snapshot Message: The Market-Wide Circuit
-- Breaker Decline Level Status Snapshot Message is used to report the calculated Level 1, Level 2
-- and Level 3 threshold values for the current trading day necessary to trigger a circuit breaker

siac_cqs_snapshot_cta_v1_0.market_wide_circuit_breaker_decline_level_status_snapshot_message = {}

-- Size: Market Wide Circuit Breaker Decline Level Status Snapshot Message
siac_cqs_snapshot_cta_v1_0.market_wide_circuit_breaker_decline_level_status_snapshot_message.size =
  siac_cqs_snapshot_cta_v1_0.participant_id.size + 
  siac_cqs_snapshot_cta_v1_0.mwcb_level_1.size + 
  siac_cqs_snapshot_cta_v1_0.mwcb_level_2.size + 
  siac_cqs_snapshot_cta_v1_0.mwcb_level_3.size + 
  siac_cqs_snapshot_cta_v1_0.reserved.size

-- Display: Market Wide Circuit Breaker Decline Level Status Snapshot Message
siac_cqs_snapshot_cta_v1_0.market_wide_circuit_breaker_decline_level_status_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Wide Circuit Breaker Decline Level Status Snapshot Message
siac_cqs_snapshot_cta_v1_0.market_wide_circuit_breaker_decline_level_status_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_snapshot_cta_v1_0.participant_id.dissect(buffer, index, packet, parent)

  -- Mwcb Level 1: Signed Long
  index, mwcb_level_1 = siac_cqs_snapshot_cta_v1_0.mwcb_level_1.dissect(buffer, index, packet, parent)

  -- Mwcb Level 2: Signed Long
  index, mwcb_level_2 = siac_cqs_snapshot_cta_v1_0.mwcb_level_2.dissect(buffer, index, packet, parent)

  -- Mwcb Level 3: Signed Long
  index, mwcb_level_3 = siac_cqs_snapshot_cta_v1_0.mwcb_level_3.dissect(buffer, index, packet, parent)

  -- Reserved: Byte
  if show.padding then
    index, reserved = siac_cqs_snapshot_cta_v1_0.reserved.dissect(buffer, index, packet, parent)
  else
    index = index + siac_cqs_snapshot_cta_v1_0.reserved.size
  end

  return index
end

-- Dissect: Market Wide Circuit Breaker Decline Level Status Snapshot Message
siac_cqs_snapshot_cta_v1_0.market_wide_circuit_breaker_decline_level_status_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.market_wide_circuit_breaker_decline_level_status_snapshot_message, buffer(offset, 0))
    local index = siac_cqs_snapshot_cta_v1_0.market_wide_circuit_breaker_decline_level_status_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_snapshot_cta_v1_0.market_wide_circuit_breaker_decline_level_status_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_snapshot_cta_v1_0.market_wide_circuit_breaker_decline_level_status_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Line Integrity Message: transmitted over the multicast lines at intervals of ten (10) seconds to
-- verify continued integrity of multicast transmission

siac_cqs_snapshot_cta_v1_0.line_integrity_message = {}

-- Size: Line Integrity Message
siac_cqs_snapshot_cta_v1_0.line_integrity_message.size =
  siac_cqs_snapshot_cta_v1_0.participant_id.size

-- Display: Line Integrity Message
siac_cqs_snapshot_cta_v1_0.line_integrity_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Line Integrity Message
siac_cqs_snapshot_cta_v1_0.line_integrity_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: Char
  index, participant_id = siac_cqs_snapshot_cta_v1_0.participant_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Line Integrity Message
siac_cqs_snapshot_cta_v1_0.line_integrity_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.line_integrity_message, buffer(offset, 0))
    local index = siac_cqs_snapshot_cta_v1_0.line_integrity_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_snapshot_cta_v1_0.line_integrity_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_snapshot_cta_v1_0.line_integrity_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Message Payload: Branch

siac_cqs_snapshot_cta_v1_0.snapshot_message_payload = {}

-- Dispatch: Snapshot Message Payload
siac_cqs_snapshot_cta_v1_0.snapshot_message_payload.dispatch = {
  ["T"] = siac_cqs_snapshot_cta_v1_0.line_integrity_message.dissect,
  ["K"] = siac_cqs_snapshot_cta_v1_0.market_wide_circuit_breaker_decline_level_status_snapshot_message.dissect,
  ["C"] = siac_cqs_snapshot_cta_v1_0.consolidated_snapshot_message.dissect,
  ["P"] = siac_cqs_snapshot_cta_v1_0.participant_snapshot_message.dissect,
  ["F"] = siac_cqs_snapshot_cta_v1_0.finra_snapshot_message.dissect,
}

-- Dissect: Snapshot Message Payload
siac_cqs_snapshot_cta_v1_0.snapshot_message_payload.dissect = function(buffer, offset, packet, parent, snapshot_message_type)
  local dissect = siac_cqs_snapshot_cta_v1_0.snapshot_message_payload.dispatch[snapshot_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Snapshot Message: Snapshot Message Header

siac_cqs_snapshot_cta_v1_0.snapshot_message = {}

-- Calculate size of: Snapshot Message
siac_cqs_snapshot_cta_v1_0.snapshot_message.size = function(buffer, offset)
  local index = 0

  index = index + siac_cqs_snapshot_cta_v1_0.snapshot_message_type.size

  -- Calculate runtime size of Snapshot Message Payload field
  local snapshot_message_payload_offset = offset + index
  local snapshot_message_payload_type = buffer(snapshot_message_payload_offset - 1, 1):string()
  index = index + siac_cqs_snapshot_cta_v1_0.snapshot_message_payload.size(buffer, snapshot_message_payload_offset, snapshot_message_payload_type)

  return index
end

-- Display: Snapshot Message
siac_cqs_snapshot_cta_v1_0.snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Message
siac_cqs_snapshot_cta_v1_0.snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Snapshot Message Type: 1 Byte Ascii String Enum with 5 values
  index, snapshot_message_type = siac_cqs_snapshot_cta_v1_0.snapshot_message_type.dissect(buffer, index, packet, parent)

  -- Snapshot Message Payload: Runtime Type with 5 branches
  index = siac_cqs_snapshot_cta_v1_0.snapshot_message_payload.dissect(buffer, index, packet, parent, snapshot_message_type)

  return index
end

-- Dissect: Snapshot Message
siac_cqs_snapshot_cta_v1_0.snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.snapshot_message, buffer(offset, 0))
    local index = siac_cqs_snapshot_cta_v1_0.snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_snapshot_cta_v1_0.snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_snapshot_cta_v1_0.snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Category Payload: Branch

siac_cqs_snapshot_cta_v1_0.category_payload = {}

-- Dispatch: Category Payload
siac_cqs_snapshot_cta_v1_0.category_payload.dispatch = {
  ["R"] = siac_cqs_snapshot_cta_v1_0.snapshot_message.dissect,
}

-- Dissect: Category Payload
siac_cqs_snapshot_cta_v1_0.category_payload.dissect = function(buffer, offset, packet, parent, message_category)
  local dissect = siac_cqs_snapshot_cta_v1_0.category_payload.dispatch[message_category]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message: Repeating message block

siac_cqs_snapshot_cta_v1_0.message = {}

-- Display: Message
siac_cqs_snapshot_cta_v1_0.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
siac_cqs_snapshot_cta_v1_0.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Length: Short
  index, message_length = siac_cqs_snapshot_cta_v1_0.message_length.dissect(buffer, index, packet, parent)

  -- Message Category: Char
  index, message_category = siac_cqs_snapshot_cta_v1_0.message_category.dissect(buffer, index, packet, parent)

  -- Category Payload: Runtime Type with 1 branches
  index = siac_cqs_snapshot_cta_v1_0.category_payload.dissect(buffer, index, packet, parent, message_category)

  return index
end

-- Dissect: Message
siac_cqs_snapshot_cta_v1_0.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.headers then
    parent = tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(siac_cqs_snapshot_cta_v1_0.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_siac_cqs_snapshot_cta_v1_0.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_siac_cqs_snapshot_cta_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = siac_cqs_snapshot_cta_v1_0.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(siac_cqs_snapshot_cta_v1_0.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_siac_cqs_snapshot_cta_v1_0.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_siac_cqs_snapshot_cta_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Sip Block Timestamp

siac_cqs_snapshot_cta_v1_0.sip_block_timestamp = {}

-- Size: Sip Block Timestamp
siac_cqs_snapshot_cta_v1_0.sip_block_timestamp.size =
  siac_cqs_snapshot_cta_v1_0.seconds.size + 
  siac_cqs_snapshot_cta_v1_0.nanoseconds.size

-- Display: Sip Block Timestamp
siac_cqs_snapshot_cta_v1_0.sip_block_timestamp.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = siac_cqs_snapshot_cta_v1_0.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Sip Block Timestamp
siac_cqs_snapshot_cta_v1_0.sip_block_timestamp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = siac_cqs_snapshot_cta_v1_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = siac_cqs_snapshot_cta_v1_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local sip_block_timestamp = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, sip_block_timestamp
end

-- Dissect: Sip Block Timestamp
siac_cqs_snapshot_cta_v1_0.sip_block_timestamp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):uint()
    local nanoseconds = buffer(offset + 4, 4):uint()
    local length = siac_cqs_snapshot_cta_v1_0.sip_block_timestamp.size
    -- The preference picks the field declared in its time base
    local field = omi_siac_cqs_snapshot_cta_v1_0.fields.sip_block_timestamp_utc
    if siac_cqs_snapshot_cta_v1_0.timestamp_format == 2 then field = omi_siac_cqs_snapshot_cta_v1_0.fields.sip_block_timestamp end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = siac_cqs_snapshot_cta_v1_0.sip_block_timestamp.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_snapshot_cta_v1_0.sip_block_timestamp.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Block Header: Cqs Snapshot packet header

siac_cqs_snapshot_cta_v1_0.block_header = {}

-- Size: Block Header
siac_cqs_snapshot_cta_v1_0.block_header.size =
  siac_cqs_snapshot_cta_v1_0.version.size + 
  siac_cqs_snapshot_cta_v1_0.block_size.size + 
  siac_cqs_snapshot_cta_v1_0.block_sequence_number.size + 
  siac_cqs_snapshot_cta_v1_0.messages_in_block.size + 
  siac_cqs_snapshot_cta_v1_0.deliveryflag.size + 
  siac_cqs_snapshot_cta_v1_0.lastseqnum.size + 
  siac_cqs_snapshot_cta_v1_0.totpubseqrollover.size + 
  siac_cqs_snapshot_cta_v1_0.sip_block_timestamp.size + 
  siac_cqs_snapshot_cta_v1_0.block_checksum.size

-- Display: Block Header
siac_cqs_snapshot_cta_v1_0.block_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Block Header
siac_cqs_snapshot_cta_v1_0.block_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Version: unsigned integer
  index, version = siac_cqs_snapshot_cta_v1_0.version.dissect(buffer, index, packet, parent)

  -- Block Size: unsigned integer
  index, block_size = siac_cqs_snapshot_cta_v1_0.block_size.dissect(buffer, index, packet, parent)

  -- Block Sequence Number: unsigned integer
  index, block_sequence_number = siac_cqs_snapshot_cta_v1_0.block_sequence_number.dissect(buffer, index, packet, parent)

  -- Messages In Block: unsigned integer
  index, messages_in_block = siac_cqs_snapshot_cta_v1_0.messages_in_block.dissect(buffer, index, packet, parent)

  -- Deliveryflag: unsigned integer
  index, deliveryflag = siac_cqs_snapshot_cta_v1_0.deliveryflag.dissect(buffer, index, packet, parent)

  -- Lastseqnum: unsigned integer
  index, lastseqnum = siac_cqs_snapshot_cta_v1_0.lastseqnum.dissect(buffer, index, packet, parent)

  -- Totpubseqrollover: unsigned integer
  index, totpubseqrollover = siac_cqs_snapshot_cta_v1_0.totpubseqrollover.dissect(buffer, index, packet, parent)

  -- Sip Block Timestamp: Struct of 2 fields
  index, sip_block_timestamp = siac_cqs_snapshot_cta_v1_0.sip_block_timestamp.dissect(buffer, index, packet, parent)

  -- Block Checksum: unsigned integer
  index, block_checksum = siac_cqs_snapshot_cta_v1_0.block_checksum.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Block Header
siac_cqs_snapshot_cta_v1_0.block_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0.fields.block_header, buffer(offset, 0))
    local index = siac_cqs_snapshot_cta_v1_0.block_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = siac_cqs_snapshot_cta_v1_0.block_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return siac_cqs_snapshot_cta_v1_0.block_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Cqs Udp Packet

siac_cqs_snapshot_cta_v1_0.packet = {}

-- Verify required size of Udp packet
siac_cqs_snapshot_cta_v1_0.packet.requiredsize = function(buffer)
  return buffer:len() >= siac_cqs_snapshot_cta_v1_0.block_header.size
end

-- Dissect Packet
siac_cqs_snapshot_cta_v1_0.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Block Header: Struct of 9 fields
  index, block_header = siac_cqs_snapshot_cta_v1_0.block_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Messages In Block
  local messages_in_block = buffer(index - 17, 1):uint()

  -- Repeating: Message
  for message_index = 1, messages_in_block do

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):uint()

    -- Runtime Size Of: Message
    index, message = siac_cqs_snapshot_cta_v1_0.message.dissect(buffer, index, packet, parent, message_length, message_index)
  end

  -- Runtime optional field: Block Pad Byte
  local block_pad_byte = nil

  local block_pad_byte_exists = (index % 2 ~= 0)

  if block_pad_byte_exists then
    index, block_pad_byte = siac_cqs_snapshot_cta_v1_0.block_pad_byte.dissect(buffer, index, packet, parent)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_siac_cqs_snapshot_cta_v1_0.init()
end

-- Dissector for Siac Cqs Snapshot Cta 1.0
function omi_siac_cqs_snapshot_cta_v1_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_siac_cqs_snapshot_cta_v1_0.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_siac_cqs_snapshot_cta_v1_0, buffer(), omi_siac_cqs_snapshot_cta_v1_0.description, "("..buffer:len().." Bytes)")
  return siac_cqs_snapshot_cta_v1_0.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Siac Cqs Snapshot Cta 1.0 (Udp)
local function omi_siac_cqs_snapshot_cta_v1_0_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not siac_cqs_snapshot_cta_v1_0.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_siac_cqs_snapshot_cta_v1_0
  omi_siac_cqs_snapshot_cta_v1_0.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Siac Cqs Snapshot Cta 1.0
omi_siac_cqs_snapshot_cta_v1_0:register_heuristic("udp", omi_siac_cqs_snapshot_cta_v1_0_udp_heuristic)

-- Register Siac Cqs Snapshot Cta 1.0 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_siac_cqs_snapshot_cta_v1_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: The Securities Industry Automation Corporation
--   Version: 1.0
--   Date: Monday, January 24, 2022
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
