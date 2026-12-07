-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Box BoxOptions BinaryRetransmission BoxBinary 1.0 Protocol
local omi_box_boxoptions_binaryretransmission_boxbinary_v1_0 = Proto("Omi.Box.BoxOptions.BinaryRetransmission.BoxBinary.v1.0", "Box BoxOptions BinaryRetransmission BoxBinary 1.0")

-- Protocol table
local box_boxoptions_binaryretransmission_boxbinary_v1_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Box BoxOptions BinaryRetransmission BoxBinary 1.0 Fields
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.administrative_messages = ProtoField.new("Administrative Messages", "box.boxoptions.binaryretransmission.boxbinary.v1.0.administrativemessages", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000004, "Business (Application) messages (0) or Administrative messages (1)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.ask_price_changed = ProtoField.new("Ask Price Changed", "box.boxoptions.binaryretransmission.boxbinary.v1.0.askpricechanged", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "1: Ask Price has changed")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.ask_price_long = ProtoField.new("Ask Price Long", "box.boxoptions.binaryretransmission.boxbinary.v1.0.askpricelong", ftypes.DOUBLE, nil, nil, nil, "Ask price for option (or complex order instrument) – represents the Top of Book Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.ask_price_short = ProtoField.new("Ask Price Short", "box.boxoptions.binaryretransmission.boxbinary.v1.0.askpriceshort", ftypes.DOUBLE, nil, nil, nil, "Best Ask price for the option instrument (including Legging Price)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.ask_public_customer_size_long = ProtoField.new("Ask Public Customer Size Long", "box.boxoptions.binaryretransmission.boxbinary.v1.0.askpubliccustomersizelong", ftypes.UINT32, nil, nil, nil, "Aggregate size of Public Customer contracts at this Ask Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.ask_public_customer_size_short = ProtoField.new("Ask Public Customer Size Short", "box.boxoptions.binaryretransmission.boxbinary.v1.0.askpubliccustomersizeshort", ftypes.UINT16, nil, nil, nil, "Aggregate size of Public Customer contracts at this Ask Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.ask_size_changed = ProtoField.new("Ask Size Changed", "box.boxoptions.binaryretransmission.boxbinary.v1.0.asksizechanged", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "1: Ask Size has changed")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.ask_size_long = ProtoField.new("Ask Size Long", "box.boxoptions.binaryretransmission.boxbinary.v1.0.asksizelong", ftypes.UINT32, nil, nil, nil, "Total Ask Size eligible to trade at the Opening Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.ask_size_short = ProtoField.new("Ask Size Short", "box.boxoptions.binaryretransmission.boxbinary.v1.0.asksizeshort", ftypes.UINT16, nil, nil, nil, "Aggregate size of contracts available at this Ask Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.auction_id = ProtoField.new("Auction Id", "box.boxoptions.binaryretransmission.boxbinary.v1.0.auctionid", ftypes.UINT32, nil, nil, nil, "Used with ProductId to uniquely identify trades which results from an Auction (PIP, Solicitation, Facilitation)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.auction_id_or_order_id = ProtoField.new("Auction Id Or Order Id", "box.boxoptions.binaryretransmission.boxbinary.v1.0.auctionidororderid", ftypes.UINT32, nil, nil, nil, "Auction ID: Auction unique sequential number unique per ProductID and per trading day. Order ID: Exposed order unique sequential number unique per ProductID and per trading day.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.auction_present = ProtoField.new("Auction Present", "box.boxoptions.binaryretransmission.boxbinary.v1.0.auctionpresent", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000400)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.auction_status = ProtoField.new("Auction Status", "box.boxoptions.binaryretransmission.boxbinary.v1.0.auctionstatus", ftypes.UINT8, nil, nil, nil, "Defines the Trading state of the Instrument (refer to Section 5.4 for status definitions)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.bid_price_changed = ProtoField.new("Bid Price Changed", "box.boxoptions.binaryretransmission.boxbinary.v1.0.bidpricechanged", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "1: Bid Price has changed")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.bid_price_long = ProtoField.new("Bid Price Long", "box.boxoptions.binaryretransmission.boxbinary.v1.0.bidpricelong", ftypes.DOUBLE, nil, nil, nil, "Bid price for option (or complex order instrument) – represents the Top of Book Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.bid_price_short = ProtoField.new("Bid Price Short", "box.boxoptions.binaryretransmission.boxbinary.v1.0.bidpriceshort", ftypes.DOUBLE, nil, nil, nil, "Best Bid price for the option instrument (including Legging Price)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.bid_public_customer_size_long = ProtoField.new("Bid Public Customer Size Long", "box.boxoptions.binaryretransmission.boxbinary.v1.0.bidpubliccustomersizelong", ftypes.UINT32, nil, nil, nil, "Aggregate size of Public Customer contracts at this Bid Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.bid_public_customer_size_short = ProtoField.new("Bid Public Customer Size Short", "box.boxoptions.binaryretransmission.boxbinary.v1.0.bidpubliccustomersizeshort", ftypes.UINT16, nil, nil, nil, "Aggregate size of Public Customer contracts at this Bid Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.bid_size_changed = ProtoField.new("Bid Size Changed", "box.boxoptions.binaryretransmission.boxbinary.v1.0.bidsizechanged", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "1: Bid Size has changed")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.bid_size_long = ProtoField.new("Bid Size Long", "box.boxoptions.binaryretransmission.boxbinary.v1.0.bidsizelong", ftypes.UINT32, nil, nil, nil, "Total Bid Size eligible to trade at the Opening Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.bid_size_short = ProtoField.new("Bid Size Short", "box.boxoptions.binaryretransmission.boxbinary.v1.0.bidsizeshort", ftypes.UINT16, nil, nil, nil, "Aggregate size of contracts available at this Bid Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.block_content_bit_field = ProtoField.new("Block Content Bit Field", "box.boxoptions.binaryretransmission.boxbinary.v1.0.blockcontentbitfield", ftypes.STRING, nil, nil, nil, "Bit field which indicates the type of business messages contained within this transmission Block (2.4.2), Bit 0 first")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.block_header_filler = ProtoField.new("Block Header Filler", "box.boxoptions.binaryretransmission.boxbinary.v1.0.blockheaderfiller", ftypes.BYTES, nil, nil, nil, "Zero-filled (0x00)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.block_size = ProtoField.new("Block Size", "box.boxoptions.binaryretransmission.boxbinary.v1.0.blocksize", ftypes.UINT16, nil, nil, nil, "Size in bytes of entire transmission block including the Block Header")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.call_put_code = ProtoField.new("Call Put Code", "box.boxoptions.binaryretransmission.boxbinary.v1.0.callputcode", ftypes.UINT8)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_instrument_present = ProtoField.new("Complex Instrument Present", "box.boxoptions.binaryretransmission.boxbinary.v1.0.complexinstrumentpresent", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000010)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_instrument_symbol = ProtoField.new("Complex Instrument Symbol", "box.boxoptions.binaryretransmission.boxbinary.v1.0.complexinstrumentsymbol", ftypes.STRING, nil, nil, nil, "Exchange defined Complex Instrument Symbology")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.current_trading_session = ProtoField.new("Current Trading Session", "box.boxoptions.binaryretransmission.boxbinary.v1.0.currenttradingsession", ftypes.UINT8, nil, nil, nil, "Identifies the current trading session.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.customer_indicator = ProtoField.new("Customer Indicator", "box.boxoptions.binaryretransmission.boxbinary.v1.0.customerindicator", ftypes.UINT8, nil, nil, nil, "Identifies if Trade is a Public Customer")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.customer_size_long = ProtoField.new("Customer Size Long", "box.boxoptions.binaryretransmission.boxbinary.v1.0.customersizelong", ftypes.UINT32, nil, nil, nil, "Number of option contracts (or complex order instrument) represented by Public Customer orders on this side and at that Price.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.customer_size_short = ProtoField.new("Customer Size Short", "box.boxoptions.binaryretransmission.boxbinary.v1.0.customersizeshort", ftypes.UINT16, nil, nil, nil, "Number of option contracts represented by Public Customer orders on this side and at that Price.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.different_sequence = ProtoField.new("Different Sequence", "box.boxoptions.binaryretransmission.boxbinary.v1.0.differentsequence", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000002, "Sequenced Transmission with same sequence as original Multicast Line (0) or different sequence (1)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.end_message_sequence_number = ProtoField.new("End Message Sequence Number", "box.boxoptions.binaryretransmission.boxbinary.v1.0.endmessagesequencenumber", ftypes.UINT64, nil, nil, nil, "Ending Message Sequence number")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.end_time_utc = ProtoField.new("End Time", "box.boxoptions.binaryretransmission.boxbinary.v1.0.endtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Auction or Exposition End time in nanoseconds. Contains the number of nanoseconds from Epoch 1/1/1970, 00:00:00 UTC")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.end_time = ProtoField.new("End Time", "box.boxoptions.binaryretransmission.boxbinary.v1.0.endtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Auction or Exposition End time in nanoseconds. Contains the number of nanoseconds from Epoch 1/1/1970, 00:00:00 UTC")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.error_code = ProtoField.new("Error Code", "box.boxoptions.binaryretransmission.boxbinary.v1.0.errorcode", ftypes.UINT8)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.error_text = ProtoField.new("Error Text", "box.boxoptions.binaryretransmission.boxbinary.v1.0.errortext", ftypes.STRING)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.expiration_day = ProtoField.new("Expiration Day", "box.boxoptions.binaryretransmission.boxbinary.v1.0.expirationday", ftypes.UINT8, nil, nil, nil, "Day of instrument expiration from 01 to 31.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.expiration_month = ProtoField.new("Expiration Month", "box.boxoptions.binaryretransmission.boxbinary.v1.0.expirationmonth", ftypes.UINT8, nil, nil, nil, "Month of instrument expiration from 01 to 12.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.expiration_year = ProtoField.new("Expiration Year", "box.boxoptions.binaryretransmission.boxbinary.v1.0.expirationyear", ftypes.UINT16, nil, nil, nil, "Year of instrument expiration")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.exposition_present = ProtoField.new("Exposition Present", "box.boxoptions.binaryretransmission.boxbinary.v1.0.expositionpresent", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000800)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.filler_1 = ProtoField.new("Filler 1", "box.boxoptions.binaryretransmission.boxbinary.v1.0.filler1", ftypes.BYTES, nil, nil, nil, "Zero-filled 0x00")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.filler_11 = ProtoField.new("Filler 11", "box.boxoptions.binaryretransmission.boxbinary.v1.0.filler11", ftypes.BYTES, nil, nil, nil, "Zero filled (0x00)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.filler_12 = ProtoField.new("Filler 12", "box.boxoptions.binaryretransmission.boxbinary.v1.0.filler12", ftypes.BYTES, nil, nil, nil, "Zero-filled (0x00)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.filler_2 = ProtoField.new("Filler 2", "box.boxoptions.binaryretransmission.boxbinary.v1.0.filler2", ftypes.BYTES, nil, nil, nil, "Zero filled (0x00)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.filler_4 = ProtoField.new("Filler 4", "box.boxoptions.binaryretransmission.boxbinary.v1.0.filler4", ftypes.BYTES, nil, nil, nil, "Zero-filled (0x00)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.filler_5 = ProtoField.new("Filler 5", "box.boxoptions.binaryretransmission.boxbinary.v1.0.filler5", ftypes.BYTES, nil, nil, nil, "Zero-filled 0x00")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.filler_6 = ProtoField.new("Filler 6", "box.boxoptions.binaryretransmission.boxbinary.v1.0.filler6", ftypes.BYTES, nil, nil, nil, "Zero filled 0x00")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.filler_7 = ProtoField.new("Filler 7", "box.boxoptions.binaryretransmission.boxbinary.v1.0.filler7", ftypes.BYTES, nil, nil, nil, "Zero filled 0x00")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.filler_9 = ProtoField.new("Filler 9", "box.boxoptions.binaryretransmission.boxbinary.v1.0.filler9", ftypes.BYTES, nil, nil, nil, "Zero-filled 0x00")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.firm_id = ProtoField.new("Firm Id", "box.boxoptions.binaryretransmission.boxbinary.v1.0.firmid", ftypes.UINT16, nil, nil, nil, "May optionally contains the Identification of the Firm whose order is being exposed; zero-filled for Messages (100 and 105)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.group = ProtoField.new("Group", "box.boxoptions.binaryretransmission.boxbinary.v1.0.group", ftypes.STRING, nil, nil, nil, "Group identification within the Trading Slice")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.group_trading_eligibility = ProtoField.new("Group Trading Eligibility", "box.boxoptions.binaryretransmission.boxbinary.v1.0.grouptradingeligibility", ftypes.STRING, nil, nil, nil, "Group Trading Eligibility, Bit 0 first")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.implied_ask_on_top_of_book = ProtoField.new("Implied Ask On Top Of Book", "box.boxoptions.binaryretransmission.boxbinary.v1.0.impliedaskontopofbook", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "1: Implied Ask present on Top of Book")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.implied_bid_on_top_of_book = ProtoField.new("Implied Bid On Top Of Book", "box.boxoptions.binaryretransmission.boxbinary.v1.0.impliedbidontopofbook", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "1: Implied Bid present on Top of Book")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.implied_on_ask_side = ProtoField.new("Implied On Ask Side", "box.boxoptions.binaryretransmission.boxbinary.v1.0.impliedonaskside", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "1: Implied present on Ask Side")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.implied_on_bid_side = ProtoField.new("Implied On Bid Side", "box.boxoptions.binaryretransmission.boxbinary.v1.0.impliedonbidside", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "1: Implied present on Bid Side")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.instrument_id = ProtoField.new("Instrument Id", "box.boxoptions.binaryretransmission.boxbinary.v1.0.instrumentid", ftypes.STRING, nil, nil, nil, "Exchange code Identifying the instrument")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.last_message_sequence_number = ProtoField.new("Last Message Sequence Number", "box.boxoptions.binaryretransmission.boxbinary.v1.0.lastmessagesequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence Number of the last Message transmitted so far for the above Line")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.leg = ProtoField.new("Leg", "box.boxoptions.binaryretransmission.boxbinary.v1.0.leg", ftypes.STRING)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.leg_product_id = ProtoField.new("Leg Product Id", "box.boxoptions.binaryretransmission.boxbinary.v1.0.legproductid", ftypes.UINT32, nil, nil, nil, "Unique Identifier for the Leg: Non-FLEX Option [Message Type 20] or FLEX Option [Message Type 21]")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.leg_ratio = ProtoField.new("Leg Ratio", "box.boxoptions.binaryretransmission.boxbinary.v1.0.legratio", ftypes.INT32, nil, nil, nil, "Leg Ratio of the Complex Instrument")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.line = ProtoField.new("Line", "box.boxoptions.binaryretransmission.boxbinary.v1.0.line", ftypes.STRING)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.line_name = ProtoField.new("Line Name", "box.boxoptions.binaryretransmission.boxbinary.v1.0.linename", ftypes.STRING, nil, nil, nil, "Specific line name for which market data retransmission is being requested")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.market_depth_long_level = ProtoField.new("Market Depth Long Level", "box.boxoptions.binaryretransmission.boxbinary.v1.0.marketdepthlonglevel", ftypes.STRING)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.market_depth_present = ProtoField.new("Market Depth Present", "box.boxoptions.binaryretransmission.boxbinary.v1.0.marketdepthpresent", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000040)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.market_depth_short_level = ProtoField.new("Market Depth Short Level", "box.boxoptions.binaryretransmission.boxbinary.v1.0.marketdepthshortlevel", ftypes.STRING)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.market_depth_with_customer = ProtoField.new("Market Depth With Customer", "box.boxoptions.binaryretransmission.boxbinary.v1.0.marketdepthwithcustomer", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000080, "Market Depth without Customer (0) or with Customer (1)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.market_level = ProtoField.new("Market Level", "box.boxoptions.binaryretransmission.boxbinary.v1.0.marketlevel", ftypes.UINT8, nil, nil, nil, "Market Depth Levels")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.market_level_bitfield = ProtoField.new("Market Level Bitfield", "box.boxoptions.binaryretransmission.boxbinary.v1.0.marketlevelbitfield", ftypes.STRING, nil, nil, nil, "Market Level Bitfield, Bit 0 first")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.market_on_opening_ask_size = ProtoField.new("Market On Opening Ask Size", "box.boxoptions.binaryretransmission.boxbinary.v1.0.marketonopeningasksize", ftypes.UINT32, nil, nil, nil, "Total MOO (Market on Opening) Ask Size eligible to trade at the Opening Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.market_on_opening_bid_size = ProtoField.new("Market On Opening Bid Size", "box.boxoptions.binaryretransmission.boxbinary.v1.0.marketonopeningbidsize", ftypes.UINT32, nil, nil, nil, "Total MOO (Market on Opening) Bid Size eligible to trade at the Opening Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.match_number = ProtoField.new("Match Number", "box.boxoptions.binaryretransmission.boxbinary.v1.0.matchnumber", ftypes.STRING, nil, nil, nil, "Unique Identifier to link all trades resulting from a Complex Order match")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.maximum_price_limit = ProtoField.new("Maximum Price Limit", "box.boxoptions.binaryretransmission.boxbinary.v1.0.maximumpricelimit", ftypes.DOUBLE, nil, nil, nil, "Maximum price authorized for the complex order instrument")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.message_header_filler = ProtoField.new("Message Header Filler", "box.boxoptions.binaryretransmission.boxbinary.v1.0.messageheaderfiller", ftypes.BYTES, nil, nil, nil, "Zero-filled (0x00)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.message_length = ProtoField.new("Message Length", "box.boxoptions.binaryretransmission.boxbinary.v1.0.messagelength", ftypes.UINT16, nil, nil, nil, "Size in bytes of the entire message including the Header")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "box.boxoptions.binaryretransmission.boxbinary.v1.0.messagesequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number of the first message within the Block; sequencing is per Multicast Line and Trading Slice")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.message_type = ProtoField.new("Message Type", "box.boxoptions.binaryretransmission.boxbinary.v1.0.messagetype", ftypes.UINT8, nil, nil, nil, "Message Type (Refer to Section 3.1)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.message_type_in_error = ProtoField.new("Message Type In Error", "box.boxoptions.binaryretransmission.boxbinary.v1.0.messagetypeinerror", ftypes.UINT8, nil, nil, nil, "Message Type which caused the Error")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.minimum_price_limit = ProtoField.new("Minimum Price Limit", "box.boxoptions.binaryretransmission.boxbinary.v1.0.minimumpricelimit", ftypes.DOUBLE, nil, nil, nil, "Minimum price authorized for the complex order instrument")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.moo_orders_on_ask_side = ProtoField.new("Moo Orders On Ask Side", "box.boxoptions.binaryretransmission.boxbinary.v1.0.mooordersonaskside", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "1: MOO orders on Ask Side")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.moo_orders_on_bid_side = ProtoField.new("Moo Orders On Bid Side", "box.boxoptions.binaryretransmission.boxbinary.v1.0.mooordersonbidside", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "1: MOO orders on Bid Side")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.number_of_ask_orders_long = ProtoField.new("Number Of Ask Orders Long", "box.boxoptions.binaryretransmission.boxbinary.v1.0.numberofaskorderslong", ftypes.UINT32, nil, nil, nil, "Number of Ask orders at this Ask Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.number_of_ask_orders_short = ProtoField.new("Number Of Ask Orders Short", "box.boxoptions.binaryretransmission.boxbinary.v1.0.numberofaskordersshort", ftypes.UINT16, nil, nil, nil, "Number of Ask orders at this Ask Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.number_of_bid_orders_long = ProtoField.new("Number Of Bid Orders Long", "box.boxoptions.binaryretransmission.boxbinary.v1.0.numberofbidorderslong", ftypes.UINT32, nil, nil, nil, "Number of Bid orders at this Bid Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.number_of_bid_orders_short = ProtoField.new("Number Of Bid Orders Short", "box.boxoptions.binaryretransmission.boxbinary.v1.0.numberofbidordersshort", ftypes.UINT16, nil, nil, nil, "Number of Bid orders at this Bid Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.number_of_legs = ProtoField.new("Number Of Legs", "box.boxoptions.binaryretransmission.boxbinary.v1.0.numberoflegs", ftypes.UINT8, nil, nil, nil, "Number of legs of complex order instrument. Range from 2 to 16")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.number_of_levels = ProtoField.new("Number Of Levels", "box.boxoptions.binaryretransmission.boxbinary.v1.0.numberoflevels", ftypes.UINT8, nil, nil, nil, "Up to 7 levels. This is a repeating Block of 40 bytes for each Level.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.number_of_lines = ProtoField.new("Number Of Lines", "box.boxoptions.binaryretransmission.boxbinary.v1.0.numberoflines", ftypes.UINT8, nil, nil, nil, "Number of lines (1 to 9)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.number_of_messages_in_block = ProtoField.new("Number Of Messages In Block", "box.boxoptions.binaryretransmission.boxbinary.v1.0.numberofmessagesinblock", ftypes.UINT16, nil, nil, nil, "Number of messages contained in this transmission block")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.number_of_orders_long = ProtoField.new("Number Of Orders Long", "box.boxoptions.binaryretransmission.boxbinary.v1.0.numberoforderslong", ftypes.UINT32, nil, nil, nil, "Number of orders present at that Price for the above Side.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.number_of_orders_short = ProtoField.new("Number Of Orders Short", "box.boxoptions.binaryretransmission.boxbinary.v1.0.numberofordersshort", ftypes.UINT16, nil, nil, nil, "Number of orders present at that Price for the above Side.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.opening_price = ProtoField.new("Opening Price", "box.boxoptions.binaryretransmission.boxbinary.v1.0.openingprice", ftypes.DOUBLE, nil, nil, nil, "Opening Price for the above Option Instrument")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.opening_price_bit_field = ProtoField.new("Opening Price Bit Field", "box.boxoptions.binaryretransmission.boxbinary.v1.0.openingpricebitfield", ftypes.STRING, nil, nil, nil, "Opening Price Bit field (58), Bit 0 first")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.opening_price_present = ProtoField.new("Opening Price Present", "box.boxoptions.binaryretransmission.boxbinary.v1.0.openingpricepresent", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000020)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.opening_type = ProtoField.new("Opening Type", "box.boxoptions.binaryretransmission.boxbinary.v1.0.openingtype", ftypes.UINT8)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_instrument_present = ProtoField.new("Option Instrument Present", "box.boxoptions.binaryretransmission.boxbinary.v1.0.optioninstrumentpresent", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000008)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_type = ProtoField.new("Option Type", "box.boxoptions.binaryretransmission.boxbinary.v1.0.optiontype", ftypes.UINT8)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.password = ProtoField.new("Password", "box.boxoptions.binaryretransmission.boxbinary.v1.0.password", ftypes.STRING, nil, nil, nil, "As provided by BOX (for future use)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.pc_presence_at_ask_price = ProtoField.new("Pc Presence At Ask Price", "box.boxoptions.binaryretransmission.boxbinary.v1.0.pcpresenceataskprice", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "1: PC Presence at Ask Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.pc_presence_at_bid_price = ProtoField.new("Pc Presence At Bid Price", "box.boxoptions.binaryretransmission.boxbinary.v1.0.pcpresenceatbidprice", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "1: PC Presence at Bid Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.pc_presence_on_ask = ProtoField.new("Pc Presence On Ask", "box.boxoptions.binaryretransmission.boxbinary.v1.0.pcpresenceonask", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "1: PC Presence on Ask (Level 1)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.pc_presence_on_bid = ProtoField.new("Pc Presence On Bid", "box.boxoptions.binaryretransmission.boxbinary.v1.0.pcpresenceonbid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "1: PC Presence on Bid (Level 1)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.posting_action = ProtoField.new("Posting Action", "box.boxoptions.binaryretransmission.boxbinary.v1.0.postingaction", ftypes.UINT8)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.price_long = ProtoField.new("Price Long", "box.boxoptions.binaryretransmission.boxbinary.v1.0.pricelong", ftypes.DOUBLE, nil, nil, nil, "Best Price of the option or complex order instrument – including Implied or Legging.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.price_short = ProtoField.new("Price Short", "box.boxoptions.binaryretransmission.boxbinary.v1.0.priceshort", ftypes.DOUBLE, nil, nil, nil, "Best Price of the option (including Legging Price if any).")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.product_id = ProtoField.new("Product Id", "box.boxoptions.binaryretransmission.boxbinary.v1.0.productid", ftypes.UINT32, nil, nil, nil, "System-wide unique identifier for the instrument")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.public_customer_ask_size = ProtoField.new("Public Customer Ask Size", "box.boxoptions.binaryretransmission.boxbinary.v1.0.publiccustomerasksize", ftypes.UINT32, nil, nil, nil, "Total Public Customer Ask Size eligible to trade at the Opening Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.public_customer_bid_size = ProtoField.new("Public Customer Bid Size", "box.boxoptions.binaryretransmission.boxbinary.v1.0.publiccustomerbidsize", ftypes.UINT32, nil, nil, nil, "Total Public Customer Bid Size eligible to trade at the Opening Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.public_customer_on_ask_side = ProtoField.new("Public Customer On Ask Side", "box.boxoptions.binaryretransmission.boxbinary.v1.0.publiccustomeronaskside", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "1: Public Customer on Ask Side")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.public_customer_on_bid_side = ProtoField.new("Public Customer On Bid Side", "box.boxoptions.binaryretransmission.boxbinary.v1.0.publiccustomeronbidside", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "1: Public Customer on Bid Side")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.quote_indicator_bitfield = ProtoField.new("Quote Indicator Bitfield", "box.boxoptions.binaryretransmission.boxbinary.v1.0.quoteindicatorbitfield", ftypes.STRING, nil, nil, nil, "Quote Indicator Bitfield, Bit 0 first")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.quoting_width = ProtoField.new("Quoting Width", "box.boxoptions.binaryretransmission.boxbinary.v1.0.quotingwidth", ftypes.DOUBLE, nil, nil, nil, "Maximum Quote Width (in $) allowed for this Group.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.quoting_width_type = ProtoField.new("Quoting Width Type", "box.boxoptions.binaryretransmission.boxbinary.v1.0.quotingwidthtype", ftypes.UINT8)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.reference_timestamp_utc = ProtoField.new("Reference Timestamp", "box.boxoptions.binaryretransmission.boxbinary.v1.0.referencetimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The number of nano seconds from epoch 1/1/1970, 00:00:00 UTC, the Reference Timestamp for all messages within that Binary Block")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.reference_timestamp = ProtoField.new("Reference Timestamp", "box.boxoptions.binaryretransmission.boxbinary.v1.0.referencetimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The number of nano seconds from epoch 1/1/1970, 00:00:00 UTC, the Reference Timestamp for all messages within that Binary Block")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.reserved_4 = ProtoField.new("Reserved 4", "box.boxoptions.binaryretransmission.boxbinary.v1.0.reserved4", ftypes.UINT8, nil, base.DEC, 0xF0, "Bit 4-7 Reserved for future use")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.reserved_7 = ProtoField.new("Reserved 7", "box.boxoptions.binaryretransmission.boxbinary.v1.0.reserved7", ftypes.UINT8, nil, base.DEC, 0xFE, "Future Use")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.reserved_bits = ProtoField.new("Reserved Bits", "box.boxoptions.binaryretransmission.boxbinary.v1.0.reservedbits", ftypes.UINT32, nil, base.DEC, 0xFFFF8000, "Bit 15 to 31 are reserved for future use")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.retransmission_delimiter_present = ProtoField.new("Retransmission Delimiter Present", "box.boxoptions.binaryretransmission.boxbinary.v1.0.retransmissiondelimiterpresent", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00004000)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.retransmission_request = ProtoField.new("Retransmission Request", "box.boxoptions.binaryretransmission.boxbinary.v1.0.retransmissionrequest", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000001, "Real-Time Multicast Line Transmission (0) or Retransmission Request (1)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.root_symbol = ProtoField.new("Root Symbol", "box.boxoptions.binaryretransmission.boxbinary.v1.0.rootsymbol", ftypes.STRING, nil, nil, nil, "Root symbol of the Standard or Adjusted series Option / FLEX Option")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.rth = ProtoField.new("Rth", "box.boxoptions.binaryretransmission.boxbinary.v1.0.rth", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "1: Eligible for Regular Trading Hours (RTH)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.scheduled_opening_time_utc = ProtoField.new("Scheduled Opening Time", "box.boxoptions.binaryretransmission.boxbinary.v1.0.scheduledopeningtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Opening Time in Nanoseconds (if Opening Type is 1:Scheduled) otherwise will be zero-filled. Time is number of nano seconds from epoch 1/1/1970, 00:00:00 UTC.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.scheduled_opening_time = ProtoField.new("Scheduled Opening Time", "box.boxoptions.binaryretransmission.boxbinary.v1.0.scheduledopeningtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Opening Time in Nanoseconds (if Opening Type is 1:Scheduled) otherwise will be zero-filled. Time is number of nano seconds from epoch 1/1/1970, 00:00:00 UTC.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.second_filler_4 = ProtoField.new("Second Filler 4", "box.boxoptions.binaryretransmission.boxbinary.v1.0.secondfiller4", ftypes.BYTES, nil, nil, nil, "Zero-filled (0x00)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.side = ProtoField.new("Side", "box.boxoptions.binaryretransmission.boxbinary.v1.0.side", ftypes.UINT8)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.size_long = ProtoField.new("Size Long", "box.boxoptions.binaryretransmission.boxbinary.v1.0.sizelong", ftypes.UINT32, nil, nil, nil, "Number of option (or complex order instrument) contracts represented at that Price.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.size_short = ProtoField.new("Size Short", "box.boxoptions.binaryretransmission.boxbinary.v1.0.sizeshort", ftypes.UINT16, nil, nil, nil, "Number of option contracts represented at that Price.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.start_message_sequence_number = ProtoField.new("Start Message Sequence Number", "box.boxoptions.binaryretransmission.boxbinary.v1.0.startmessagesequencenumber", ftypes.UINT64, nil, nil, nil, "Starting Message Sequence number")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.status = ProtoField.new("Status", "box.boxoptions.binaryretransmission.boxbinary.v1.0.status", ftypes.UINT8, nil, nil, nil, "Defines the Trading state of the Instrument (refer to Section 5.4 for status definitions)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.strike_price = ProtoField.new("Strike Price", "box.boxoptions.binaryretransmission.boxbinary.v1.0.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Strike Price of the Option")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.tick_increment_indicator = ProtoField.new("Tick Increment Indicator", "box.boxoptions.binaryretransmission.boxbinary.v1.0.tickincrementindicator", ftypes.STRING, nil, nil, nil, "Defined in Tick Table (refer to Section 5.1)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.time_utc = ProtoField.new("Time", "box.boxoptions.binaryretransmission.boxbinary.v1.0.time.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time in nanoseconds of the Heartbeat. Time is number of nano seconds from epoch 1/1/1970, 00:00:00 UTC")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.time = ProtoField.new("Time", "box.boxoptions.binaryretransmission.boxbinary.v1.0.time", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time in nanoseconds of the Heartbeat. Time is number of nano seconds from epoch 1/1/1970, 00:00:00 UTC")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.time_offset_from_reference_time = ProtoField.new("Time Offset From Reference Time", "box.boxoptions.binaryretransmission.boxbinary.v1.0.timeoffsetfromreferencetime", ftypes.UINT32, nil, nil, nil, "The number of nanoseconds from the Reference Timestamp of the Block Header")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.top_of_book_present = ProtoField.new("Top Of Book Present", "box.boxoptions.binaryretransmission.boxbinary.v1.0.topofbookpresent", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000100)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.top_of_book_with_customer = ProtoField.new("Top Of Book With Customer", "box.boxoptions.binaryretransmission.boxbinary.v1.0.topofbookwithcustomer", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000200, "Top of Book without Customer (0) or with Customer (1)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.total_number_of_ask_orders = ProtoField.new("Total Number Of Ask Orders", "box.boxoptions.binaryretransmission.boxbinary.v1.0.totalnumberofaskorders", ftypes.UINT32, nil, nil, nil, "Total Number of orders on the Ask side eligible to trade at the Opening Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.total_number_of_bid_orders = ProtoField.new("Total Number Of Bid Orders", "box.boxoptions.binaryretransmission.boxbinary.v1.0.totalnumberofbidorders", ftypes.UINT32, nil, nil, nil, "Total Number of orders on the Bid side eligible to trade at the Opening Price")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.trade_indicator_opra_code = ProtoField.new("Trade Indicator Opra Code", "box.boxoptions.binaryretransmission.boxbinary.v1.0.tradeindicatoropracode", ftypes.STRING, nil, nil, nil, "Trade indicators use the OPRA Code. Refer to Section 5.2 for description of Trade Indicator")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.trade_number = ProtoField.new("Trade Number", "box.boxoptions.binaryretransmission.boxbinary.v1.0.tradenumber", ftypes.UINT32, nil, nil, nil, "Unique Trade Identifier for this Product ID")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.trade_present = ProtoField.new("Trade Present", "box.boxoptions.binaryretransmission.boxbinary.v1.0.tradepresent", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00001000, "Trade and/or Trade Cancel present")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.trade_price = ProtoField.new("Trade Price", "box.boxoptions.binaryretransmission.boxbinary.v1.0.tradeprice", ftypes.DOUBLE, nil, nil, nil, "Price at which the trade took place (or trade cancel)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.trade_volume = ProtoField.new("Trade Volume", "box.boxoptions.binaryretransmission.boxbinary.v1.0.tradevolume", ftypes.UINT32, nil, nil, nil, "Number of contracts of the trade (or trade cancel)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.trading_status_present = ProtoField.new("Trading Status Present", "box.boxoptions.binaryretransmission.boxbinary.v1.0.tradingstatuspresent", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00002000)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.type = ProtoField.new("Type", "box.boxoptions.binaryretransmission.boxbinary.v1.0.type", ftypes.UINT8, nil, nil, nil, "Defined the type of auction or exposition.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "box.boxoptions.binaryretransmission.boxbinary.v1.0.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Underlying symbol represented by the Root Symbol of the option")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.unique_group_id = ProtoField.new("Unique Group Id", "box.boxoptions.binaryretransmission.boxbinary.v1.0.uniquegroupid", ftypes.UINT16, nil, nil, nil, "System-wide unique identifier of an Option Group related to an Underlying")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.user = ProtoField.new("User", "box.boxoptions.binaryretransmission.boxbinary.v1.0.user", ftypes.STRING, nil, nil, nil, "As provided by BOX (for future use)")

-- Box BoxOptions BinaryRetransmission BoxBinary 1.0 Framing
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.binary_block_header = ProtoField.new("Binary Block Header", "box.boxoptions.binaryretransmission.boxbinary.v1.0.binaryblockheader", ftypes.STRING, nil, nil, nil, "Binary Messages Block Header: 32 bytes (2.4.1)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.block = ProtoField.new("Block", "box.boxoptions.binaryretransmission.boxbinary.v1.0.block", ftypes.STRING, nil, nil, nil, "A Binary Block Header followed by its messages")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.message = ProtoField.new("Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.message", ftypes.STRING, nil, nil, nil, "A binary message: its 8 byte header and a payload the message type selects")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.message_header = ProtoField.new("Message Header", "box.boxoptions.binaryretransmission.boxbinary.v1.0.messageheader", ftypes.STRING, nil, nil, nil, "Message Header of every Technical and Business message (3.1.3)")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.packet = ProtoField.new("Packet", "box.boxoptions.binaryretransmission.boxbinary.v1.0.packet", ftypes.STRING, nil, nil, nil, "Box Binary Market Data Tcp Packet")

-- Box BoxOptions BinaryRetransmission 1.0 Application Messages
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_1_sided_quote_long_message = ProtoField.new("Complex 1 Sided Quote Long Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.complex1sidedquotelongmessage", ftypes.STRING, nil, nil, nil, "Complex 1-Sided Quote Long")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_2_sided_quote_long_message = ProtoField.new("Complex 2 Sided Quote Long Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.complex2sidedquotelongmessage", ftypes.STRING, nil, nil, nil, "Complex 2-Sided Quote - Long")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_flex_instrument_message = ProtoField.new("Complex Flex Instrument Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.complexflexinstrumentmessage", ftypes.STRING, nil, nil, nil, "Complex Instrument with FLEX Legs")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_market_depth_long_message = ProtoField.new("Complex Market Depth Long Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.complexmarketdepthlongmessage", ftypes.STRING, nil, nil, nil, "Complex Market Depth Long")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_non_flex_instrument_message = ProtoField.new("Complex Non Flex Instrument Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.complexnonflexinstrumentmessage", ftypes.STRING, nil, nil, nil, "Complex Instrument with Non-FLEX Legs")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_order_auction_message = ProtoField.new("Complex Order Auction Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.complexorderauctionmessage", ftypes.STRING, nil, nil, nil, "Complex Order Auction")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_order_exposition_message = ProtoField.new("Complex Order Exposition Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.complexorderexpositionmessage", ftypes.STRING, nil, nil, nil, "Complex Order Exposition")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_order_trade_cancel_message = ProtoField.new("Complex Order Trade Cancel Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.complexordertradecancelmessage", ftypes.STRING, nil, nil, nil, "Complex Order Trade Cancel")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_order_trade_message = ProtoField.new("Complex Order Trade Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.complexordertrademessage", ftypes.STRING, nil, nil, nil, "Complex Order Trade")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.end_of_transmission_message = ProtoField.new("End Of Transmission Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.endoftransmissionmessage", ftypes.BYTES, nil, nil, nil, "This message will be sent to indicate that the day's transmission is complete.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.error_message = ProtoField.new("Error Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.errormessage", ftypes.STRING, nil, nil, nil, "This message will be sent to indicate an error.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.flex_option_instrument_message = ProtoField.new("Flex Option Instrument Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.flexoptioninstrumentmessage", ftypes.STRING, nil, nil, nil, "FLEX Option Instrument")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.heartbeatmessage", ftypes.STRING, nil, nil, nil, "The Heartbeat message is sent out if no messages are sent by BOX for more than one second after the broadcast has started.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.login_acknowledgement_message = ProtoField.new("Login Acknowledgement Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.loginacknowledgementmessage", ftypes.BYTES, nil, nil, nil, "On successful login, BOX returns an acknowledgement to the Data Recipient.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.login_message = ProtoField.new("Login Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.loginmessage", ftypes.STRING, nil, nil, nil, "This message is used by Data Recipients to login to the TCP Retransmission Service.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.logout_acknowledgement_message = ProtoField.new("Logout Acknowledgement Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.logoutacknowledgementmessage", ftypes.BYTES, nil, nil, nil, "This message acknowledges the successful logout of Data Recipient from the TCP Retransmission Service.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.logout_message = ProtoField.new("Logout Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.logoutmessage", ftypes.BYTES, nil, nil, nil, "This message is used by Data Recipients to logout from the TCP Retransmission Service.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.non_flex_option_instrument_message = ProtoField.new("Non Flex Option Instrument Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.nonflexoptioninstrumentmessage", ftypes.STRING, nil, nil, nil, "Non-FLEX Option Instrument")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_1_sided_quote_long_message = ProtoField.new("Option 1 Sided Quote Long Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.option1sidedquotelongmessage", ftypes.STRING, nil, nil, nil, "Option 1-Sided Quote Long")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_1_sided_quote_short_message = ProtoField.new("Option 1 Sided Quote Short Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.option1sidedquoteshortmessage", ftypes.STRING, nil, nil, nil, "Option 1-Sided Quote Short")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_2_sided_quote_long_message = ProtoField.new("Option 2 Sided Quote Long Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.option2sidedquotelongmessage", ftypes.STRING, nil, nil, nil, "Option 2-Sided Quote - Long")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_2_sided_quote_short_message = ProtoField.new("Option 2 Sided Quote Short Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.option2sidedquoteshortmessage", ftypes.STRING, nil, nil, nil, "Option 2-Sided Quote - Short")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_auction_message = ProtoField.new("Option Auction Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.optionauctionmessage", ftypes.STRING, nil, nil, nil, "Option Auction")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_exposition_message = ProtoField.new("Option Exposition Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.optionexpositionmessage", ftypes.STRING, nil, nil, nil, "Option Exposition")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_market_depth_long_message = ProtoField.new("Option Market Depth Long Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.optionmarketdepthlongmessage", ftypes.STRING, nil, nil, nil, "Option Market Depth Long")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_market_depth_short_message = ProtoField.new("Option Market Depth Short Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.optionmarketdepthshortmessage", ftypes.STRING, nil, nil, nil, "Market Depth (MD) Short message is applicable to Options only")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_opening_price_message = ProtoField.new("Option Opening Price Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.optionopeningpricemessage", ftypes.STRING, nil, nil, nil, "This message is used to disseminate the Opening Price on an Option instrument.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_request_for_quote_message = ProtoField.new("Option Request For Quote Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.optionrequestforquotemessage", ftypes.STRING, nil, nil, nil, "This message is sent out to Data Recipients to request a quote on a given Product ID.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_trade_cancel_message = ProtoField.new("Option Trade Cancel Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.optiontradecancelmessage", ftypes.STRING, nil, nil, nil, "Option Trade Cancel")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_trade_message = ProtoField.new("Option Trade Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.optiontrademessage", ftypes.STRING, nil, nil, nil, "Option Trade")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.retransmission_begin_message = ProtoField.new("Retransmission Begin Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.retransmissionbeginmessage", ftypes.BYTES, nil, nil, nil, "This message is to inform Data Recipients about the beginning of a Retransmission.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.retransmission_end_message = ProtoField.new("Retransmission End Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.retransmissionendmessage", ftypes.BYTES, nil, nil, nil, "This message is to inform Data Recipients about the End of a Retransmission.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.retransmission_line_status_message = ProtoField.new("Retransmission Line Status Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.retransmissionlinestatusmessage", ftypes.STRING, nil, nil, nil, "Indicates the last message number sent for each line of that trading slice.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.retransmission_request_message = ProtoField.new("Retransmission Request Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.retransmissionrequestmessage", ftypes.STRING, nil, nil, nil, "This message is used by Data Recipient to request retransmission of messages by Retransmission Request Types.")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.trading_status_message = ProtoField.new("Trading Status Message", "box.boxoptions.binaryretransmission.boxbinary.v1.0.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "The trading status of Options on a given Underlying.")

-- Box BoxOptions BinaryRetransmission BoxBinary 1.0 Generated Fields
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.leg_index = ProtoField.new("Leg Index", "box.boxoptions.binaryretransmission.boxbinary.v1.0.legindex", ftypes.UINT16)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.line_index = ProtoField.new("Line Index", "box.boxoptions.binaryretransmission.boxbinary.v1.0.lineindex", ftypes.UINT16)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.market_depth_long_level_index = ProtoField.new("Market Depth Long Level Index", "box.boxoptions.binaryretransmission.boxbinary.v1.0.marketdepthlonglevelindex", ftypes.UINT16)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.market_depth_short_level_index = ProtoField.new("Market Depth Short Level Index", "box.boxoptions.binaryretransmission.boxbinary.v1.0.marketdepthshortlevelindex", ftypes.UINT16)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.message_time = ProtoField.new("Message Time", "box.boxoptions.binaryretransmission.boxbinary.v1.0.messagetime", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.experts.undecoded = ProtoExpert.new("box.boxoptions.binaryretransmission.boxbinary.v1.0.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.experts.trailing_bytes = ProtoExpert.new("box.boxoptions.binaryretransmission.boxbinary.v1.0.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.experts.block_size_too_small = ProtoExpert.new("box.boxoptions.binaryretransmission.boxbinary.v1.0.blocksizetoosmall", "Block Size too small to reach the end of its Binary Block Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.experts.message_length_too_small = ProtoExpert.new("box.boxoptions.binaryretransmission.boxbinary.v1.0.messagelengthtoosmall", "Message Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Box BoxOptions BinaryRetransmission BoxBinary 1.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
box_boxoptions_binaryretransmission_boxbinary_v1_0.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Box BoxOptions BinaryRetransmission BoxBinary 1.0 Element Dissection Options
show.headers = true
show.structs = true
show.application_messages = true
show.padding = false
show.indexes = true

-- Register Box BoxOptions BinaryRetransmission BoxBinary 1.0 Show Options
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.prefs.show_application_messages then
    show.application_messages = omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.prefs.show_application_messages
  end
  if show.headers ~= omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.prefs.show_headers then
    show.headers = omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.prefs.show_headers
  end
  if show.padding ~= omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.prefs.show_padding then
    show.padding = omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.prefs.show_padding
  end
  if show.structs ~= omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.prefs.show_structs then
    show.structs = omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.prefs.show_structs
  end
  if show.indexes ~= omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.prefs.show_indexes then
    show.indexes = omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.prefs.show_indexes
  end
  if box_boxoptions_binaryretransmission_boxbinary_v1_0.timestamp_format ~= omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.prefs.timestamp_format then
    box_boxoptions_binaryretransmission_boxbinary_v1_0.timestamp_format = omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.prefs.timestamp_format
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
-- Protocol Conversation State
-----------------------------------------------------------------------

-- State, keyed by src/dst tuple
box_boxoptions_binaryretransmission_boxbinary_v1_0.conversation = {}
box_boxoptions_binaryretransmission_boxbinary_v1_0.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
box_boxoptions_binaryretransmission_boxbinary_v1_0.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
box_boxoptions_binaryretransmission_boxbinary_v1_0.conversation.data = function(packet)
  local key = box_boxoptions_binaryretransmission_boxbinary_v1_0.conversation.key(packet)
  local data = box_boxoptions_binaryretransmission_boxbinary_v1_0.conversation.flows[key]
  if data == nil then
    data = { reference_timestamp = { last = nil, frames = {} } }
    box_boxoptions_binaryretransmission_boxbinary_v1_0.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
box_boxoptions_binaryretransmission_boxbinary_v1_0.conversation.current = nil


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
-- Box BoxOptions BinaryRetransmission BoxBinary 1.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Ask Price Long: Ask price for option (or complex order instrument) – represents the Top of Book
-- Price

box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_long = {}

-- Size: Ask Price Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_long.size = 8

-- Parse: Ask Price Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_long.parse = TvbRange.le_int64

-- Display: Ask Price Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_long.display = function(value)
  return "Ask Price Long: "..value
end

-- Translate: Ask Price Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Ask Price Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_long.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_long.size
  local range = buffer(offset, length)
  local raw = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_long.parse(range)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_long.translate(raw)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.ask_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Price Short: Best Ask price for the option instrument (including Legging Price)

box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_short = {}

-- Size: Ask Price Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_short.size = 2

-- Parse: Ask Price Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_short.parse = TvbRange.le_uint

-- Display: Ask Price Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_short.display = function(value)
  return "Ask Price Short: "..value
end

-- Translate: Ask Price Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Ask Price Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_short.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_short.size
  local range = buffer(offset, length)
  local raw = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_short.parse(range)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_short.translate(raw)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.ask_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Public Customer Size Long: Aggregate size of Public Customer contracts at this Ask Price

box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_long = {}

-- Size: Ask Public Customer Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_long.size = 4

-- Parse: Ask Public Customer Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_long.parse = TvbRange.le_uint

-- Display: Ask Public Customer Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_long.display = function(value)
  return "Ask Public Customer Size Long: "..value
end

-- Dissect: Ask Public Customer Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_long.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_long.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_long.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.ask_public_customer_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Public Customer Size Short: Aggregate size of Public Customer contracts at this Ask Price

box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_short = {}

-- Size: Ask Public Customer Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_short.size = 2

-- Parse: Ask Public Customer Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_short.parse = TvbRange.le_uint

-- Display: Ask Public Customer Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_short.display = function(value)
  return "Ask Public Customer Size Short: "..value
end

-- Dissect: Ask Public Customer Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_short.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_short.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_short.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.ask_public_customer_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size Long: Total Ask Size eligible to trade at the Opening Price

box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_long = {}

-- Size: Ask Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_long.size = 4

-- Parse: Ask Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_long.parse = TvbRange.le_uint

-- Display: Ask Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_long.display = function(value)
  return "Ask Size Long: "..value
end

-- Dissect: Ask Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_long.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_long.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_long.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.ask_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size Short: Aggregate size of contracts available at this Ask Price

box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_short = {}

-- Size: Ask Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_short.size = 2

-- Parse: Ask Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_short.parse = TvbRange.le_uint

-- Display: Ask Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_short.display = function(value)
  return "Ask Size Short: "..value
end

-- Dissect: Ask Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_short.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_short.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_short.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.ask_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Id: Used with ProductId to uniquely identify trades which results from an Auction (PIP,
-- Solicitation, Facilitation)

box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id = {}

-- Size: Auction Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id.size = 4

-- Parse: Auction Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id.parse = TvbRange.le_uint

-- Display: Auction Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id.display = function(value)
  return "Auction Id: "..value
end

-- Dissect: Auction Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Id Or Order Id: Auction ID: Auction unique sequential number unique per ProductID and per
-- trading day. Order ID: Exposed order unique sequential number unique per ProductID and per
-- trading day.

box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id_or_order_id = {}

-- Size: Auction Id Or Order Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id_or_order_id.size = 4

-- Parse: Auction Id Or Order Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id_or_order_id.parse = TvbRange.le_uint

-- Display: Auction Id Or Order Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id_or_order_id.display = function(value)
  return "Auction Id Or Order Id: "..value
end

-- Dissect: Auction Id Or Order Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id_or_order_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id_or_order_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id_or_order_id.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id_or_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.auction_id_or_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Status: Defines the Trading state of the Instrument (refer to Section 5.4 for status
-- definitions)

box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_status = {}

-- Size: Auction Status
box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_status.size = 1

-- Parse: Auction Status
box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_status.parse = TvbRange.uint

-- Display: Auction Status
box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_status.labels = {
  [0] = "Auction Status: Start (0)",
  [1] = "Auction Status: End (1)",
}

box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_status.display = function(value)
  return box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_status.labels[value] or "Auction Status: Unknown("..value..")"
end

-- Dissect: Auction Status
box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_status.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_status.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_status.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.auction_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Long: Bid price for option (or complex order instrument) – represents the Top of Book
-- Price

box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_long = {}

-- Size: Bid Price Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_long.size = 8

-- Parse: Bid Price Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_long.parse = TvbRange.le_int64

-- Display: Bid Price Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_long.display = function(value)
  return "Bid Price Long: "..value
end

-- Translate: Bid Price Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Bid Price Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_long.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_long.size
  local range = buffer(offset, length)
  local raw = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_long.parse(range)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_long.translate(raw)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.bid_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Short: Best Bid price for the option instrument (including Legging Price)

box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_short = {}

-- Size: Bid Price Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_short.size = 2

-- Parse: Bid Price Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_short.parse = TvbRange.le_uint

-- Display: Bid Price Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_short.display = function(value)
  return "Bid Price Short: "..value
end

-- Translate: Bid Price Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Price Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_short.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_short.size
  local range = buffer(offset, length)
  local raw = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_short.parse(range)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_short.translate(raw)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.bid_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Public Customer Size Long: Aggregate size of Public Customer contracts at this Bid Price

box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_long = {}

-- Size: Bid Public Customer Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_long.size = 4

-- Parse: Bid Public Customer Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_long.parse = TvbRange.le_uint

-- Display: Bid Public Customer Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_long.display = function(value)
  return "Bid Public Customer Size Long: "..value
end

-- Dissect: Bid Public Customer Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_long.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_long.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_long.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.bid_public_customer_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Public Customer Size Short: Aggregate size of Public Customer contracts at this Bid Price

box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_short = {}

-- Size: Bid Public Customer Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_short.size = 2

-- Parse: Bid Public Customer Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_short.parse = TvbRange.le_uint

-- Display: Bid Public Customer Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_short.display = function(value)
  return "Bid Public Customer Size Short: "..value
end

-- Dissect: Bid Public Customer Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_short.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_short.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_short.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.bid_public_customer_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Long: Total Bid Size eligible to trade at the Opening Price

box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_long = {}

-- Size: Bid Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_long.size = 4

-- Parse: Bid Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_long.parse = TvbRange.le_uint

-- Display: Bid Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_long.display = function(value)
  return "Bid Size Long: "..value
end

-- Dissect: Bid Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_long.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_long.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_long.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.bid_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Short: Aggregate size of contracts available at this Bid Price

box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_short = {}

-- Size: Bid Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_short.size = 2

-- Parse: Bid Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_short.parse = TvbRange.le_uint

-- Display: Bid Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_short.display = function(value)
  return "Bid Size Short: "..value
end

-- Dissect: Bid Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_short.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_short.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_short.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.bid_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Header Filler: Zero-filled (0x00)

box_boxoptions_binaryretransmission_boxbinary_v1_0.block_header_filler = {}

-- Size: Block Header Filler
box_boxoptions_binaryretransmission_boxbinary_v1_0.block_header_filler.size = 7

-- Parse: Block Header Filler
box_boxoptions_binaryretransmission_boxbinary_v1_0.block_header_filler.parse = TvbRange.bytes

-- Display: Block Header Filler
box_boxoptions_binaryretransmission_boxbinary_v1_0.block_header_filler.display = function(value)
  return "Block Header Filler: "..value
end

-- Dissect: Block Header Filler
box_boxoptions_binaryretransmission_boxbinary_v1_0.block_header_filler.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.block_header_filler.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.block_header_filler.parse(range):tohex(false, " ")
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.block_header_filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.block_header_filler, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Size: Size in bytes of entire transmission block including the Block Header

box_boxoptions_binaryretransmission_boxbinary_v1_0.block_size = {}

-- Size: Block Size
box_boxoptions_binaryretransmission_boxbinary_v1_0.block_size.size = 2

-- Parse: Block Size
box_boxoptions_binaryretransmission_boxbinary_v1_0.block_size.parse = TvbRange.le_uint

-- Display: Block Size
box_boxoptions_binaryretransmission_boxbinary_v1_0.block_size.display = function(value)
  return "Block Size: "..value
end

-- Dissect: Block Size
box_boxoptions_binaryretransmission_boxbinary_v1_0.block_size.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.block_size.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.block_size.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.block_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.block_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Call Put Code

box_boxoptions_binaryretransmission_boxbinary_v1_0.call_put_code = {}

-- Size: Call Put Code
box_boxoptions_binaryretransmission_boxbinary_v1_0.call_put_code.size = 1

-- Parse: Call Put Code
box_boxoptions_binaryretransmission_boxbinary_v1_0.call_put_code.parse = TvbRange.uint

-- Display: Call Put Code
box_boxoptions_binaryretransmission_boxbinary_v1_0.call_put_code.labels = {
  [0] = "Call Put Code: Put (0)",
  [1] = "Call Put Code: Call (1)",
}

box_boxoptions_binaryretransmission_boxbinary_v1_0.call_put_code.display = function(value)
  return box_boxoptions_binaryretransmission_boxbinary_v1_0.call_put_code.labels[value] or "Call Put Code: Unknown("..value..")"
end

-- Dissect: Call Put Code
box_boxoptions_binaryretransmission_boxbinary_v1_0.call_put_code.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.call_put_code.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.call_put_code.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.call_put_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.call_put_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Complex Instrument Symbol: Exchange defined Complex Instrument Symbology

box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_instrument_symbol = {}

-- Size: Complex Instrument Symbol
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_instrument_symbol.size = 30

-- Display: Complex Instrument Symbol
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_instrument_symbol.display = function(value)
  return "Complex Instrument Symbol: "..value
end

-- Dissect: Complex Instrument Symbol
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_instrument_symbol.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_instrument_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_instrument_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_instrument_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Trading Session: Identifies the current trading session.

box_boxoptions_binaryretransmission_boxbinary_v1_0.current_trading_session = {}

-- Size: Current Trading Session
box_boxoptions_binaryretransmission_boxbinary_v1_0.current_trading_session.size = 1

-- Parse: Current Trading Session
box_boxoptions_binaryretransmission_boxbinary_v1_0.current_trading_session.parse = TvbRange.uint

-- Display: Current Trading Session
box_boxoptions_binaryretransmission_boxbinary_v1_0.current_trading_session.labels = {
  [0] = "Current Trading Session: No Trading (0)",
  [1] = "Current Trading Session: Regular Trading (1)",
}

box_boxoptions_binaryretransmission_boxbinary_v1_0.current_trading_session.display = function(value)
  return box_boxoptions_binaryretransmission_boxbinary_v1_0.current_trading_session.labels[value] or "Current Trading Session: Unknown("..value..")"
end

-- Dissect: Current Trading Session
box_boxoptions_binaryretransmission_boxbinary_v1_0.current_trading_session.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.current_trading_session.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.current_trading_session.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.current_trading_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.current_trading_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Indicator: Identifies if Trade is a Public Customer

box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator = {}

-- Size: Customer Indicator
box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.size = 1

-- Parse: Customer Indicator
box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.parse = TvbRange.uint

-- Display: Customer Indicator
box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.labels = {
  [0] = "Customer Indicator: Not A Public Customer (0)",
  [1] = "Customer Indicator: Public Customer (1)",
}

box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.display = function(value)
  return box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.labels[value] or "Customer Indicator: Unknown("..value..")"
end

-- Dissect: Customer Indicator
box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.customer_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Size Long: Number of option contracts (or complex order instrument) represented by
-- Public Customer orders on this side and at that Price.

box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_long = {}

-- Size: Customer Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_long.size = 4

-- Parse: Customer Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_long.parse = TvbRange.le_uint

-- Display: Customer Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_long.display = function(value)
  return "Customer Size Long: "..value
end

-- Dissect: Customer Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_long.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_long.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_long.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.customer_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Size Short: Number of option contracts represented by Public Customer orders on this
-- side and at that Price.

box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_short = {}

-- Size: Customer Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_short.size = 2

-- Parse: Customer Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_short.parse = TvbRange.le_uint

-- Display: Customer Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_short.display = function(value)
  return "Customer Size Short: "..value
end

-- Dissect: Customer Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_short.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_short.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_short.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.customer_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Message Sequence Number: Ending Message Sequence number

box_boxoptions_binaryretransmission_boxbinary_v1_0.end_message_sequence_number = {}

-- Size: End Message Sequence Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.end_message_sequence_number.size = 8

-- Parse: End Message Sequence Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.end_message_sequence_number.parse = TvbRange.le_uint64

-- Display: End Message Sequence Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.end_message_sequence_number.display = function(value)
  return "End Message Sequence Number: "..value
end

-- Dissect: End Message Sequence Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.end_message_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.end_message_sequence_number.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.end_message_sequence_number.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.end_message_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.end_message_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Time: Auction or Exposition End time in nanoseconds. Contains the number of nanoseconds from
-- Epoch 1/1/1970, 00:00:00 UTC

box_boxoptions_binaryretransmission_boxbinary_v1_0.end_time = {}

-- Size: End Time
box_boxoptions_binaryretransmission_boxbinary_v1_0.end_time.size = 8

-- Parse: End Time
box_boxoptions_binaryretransmission_boxbinary_v1_0.end_time.parse = TvbRange.le_uint64

-- Dissect: End Time
box_boxoptions_binaryretransmission_boxbinary_v1_0.end_time.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.end_time.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.end_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.end_time
  if box_boxoptions_binaryretransmission_boxbinary_v1_0.timestamp_format == 3 then field = omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.end_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Error Code

box_boxoptions_binaryretransmission_boxbinary_v1_0.error_code = {}

-- Size: Error Code
box_boxoptions_binaryretransmission_boxbinary_v1_0.error_code.size = 1

-- Parse: Error Code
box_boxoptions_binaryretransmission_boxbinary_v1_0.error_code.parse = TvbRange.uint

-- Display: Error Code
box_boxoptions_binaryretransmission_boxbinary_v1_0.error_code.labels = {
  [1] = "Error Code: Unknown Message Type (1)",
  [2] = "Error Code: Invalid Message Length (2)",
  [3] = "Error Code: Invalid Characters (3)",
  [4] = "Error Code: Invalid Protocol Version (4)",
  [5] = "Error Code: Invalid Line Name (5)",
  [6] = "Error Code: Maximum Number Of Concurrent Retransmission Request Reached (6)",
  [7] = "Error Code: Invalid Sequence Number Range (7)",
  [8] = "Error Code: Continuous Feed Request In Progress (8)",
}

box_boxoptions_binaryretransmission_boxbinary_v1_0.error_code.display = function(value)
  return box_boxoptions_binaryretransmission_boxbinary_v1_0.error_code.labels[value] or "Error Code: Unknown("..value..")"
end

-- Dissect: Error Code
box_boxoptions_binaryretransmission_boxbinary_v1_0.error_code.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.error_code.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.error_code.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.error_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Error Text

box_boxoptions_binaryretransmission_boxbinary_v1_0.error_text = {}

-- Size: Error Text
box_boxoptions_binaryretransmission_boxbinary_v1_0.error_text.size = 80

-- Parse: Error Text
box_boxoptions_binaryretransmission_boxbinary_v1_0.error_text.parse = TvbRange.string

-- Display: Error Text
box_boxoptions_binaryretransmission_boxbinary_v1_0.error_text.display = function(value)
  return "Error Text: "..value
end

-- Dissect: Error Text
box_boxoptions_binaryretransmission_boxbinary_v1_0.error_text.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.error_text.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.error_text.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.error_text.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.error_text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Day: Day of instrument expiration from 01 to 31.

box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_day = {}

-- Size: Expiration Day
box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_day.size = 1

-- Parse: Expiration Day
box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_day.parse = TvbRange.uint

-- Display: Expiration Day
box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_day.display = function(value)
  return "Expiration Day: "..value
end

-- Dissect: Expiration Day
box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_day.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_day.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_day.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.expiration_day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Month: Month of instrument expiration from 01 to 12.

box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_month = {}

-- Size: Expiration Month
box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_month.size = 1

-- Parse: Expiration Month
box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_month.parse = TvbRange.uint

-- Display: Expiration Month
box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_month.display = function(value)
  return "Expiration Month: "..value
end

-- Dissect: Expiration Month
box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_month.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_month.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_month.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.expiration_month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Year: Year of instrument expiration

box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_year = {}

-- Size: Expiration Year
box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_year.size = 2

-- Parse: Expiration Year
box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_year.parse = TvbRange.le_uint

-- Display: Expiration Year
box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_year.display = function(value)
  return "Expiration Year: "..value
end

-- Dissect: Expiration Year
box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_year.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_year.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_year.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.expiration_year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Filler 1: Zero-filled 0x00

box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_1 = {}

-- Size: Filler 1
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_1.size = 1

-- Parse: Filler 1
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_1.parse = TvbRange.bytes

-- Display: Filler 1
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_1.display = function(value)
  return "Filler 1: "..value
end

-- Dissect: Filler 1
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_1.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_1.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_1.parse(range):tohex(false, " ")
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.filler_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Filler 11: Zero filled (0x00)

box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_11 = {}

-- Size: Filler 11
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_11.size = 11

-- Parse: Filler 11
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_11.parse = TvbRange.bytes

-- Display: Filler 11
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_11.display = function(value)
  return "Filler 11: "..value
end

-- Dissect: Filler 11
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_11.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_11.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_11.parse(range):tohex(false, " ")
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_11.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.filler_11, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Filler 12: Zero-filled (0x00)

box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_12 = {}

-- Size: Filler 12
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_12.size = 12

-- Parse: Filler 12
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_12.parse = TvbRange.bytes

-- Display: Filler 12
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_12.display = function(value)
  return "Filler 12: "..value
end

-- Dissect: Filler 12
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_12.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_12.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_12.parse(range):tohex(false, " ")
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_12.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.filler_12, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Filler 2: Zero filled (0x00)

box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2 = {}

-- Size: Filler 2
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size = 2

-- Parse: Filler 2
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.parse = TvbRange.bytes

-- Display: Filler 2
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.display = function(value)
  return "Filler 2: "..value
end

-- Dissect: Filler 2
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.parse(range):tohex(false, " ")
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.filler_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Filler 4: Zero-filled (0x00)

box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_4 = {}

-- Size: Filler 4
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_4.size = 4

-- Parse: Filler 4
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_4.parse = TvbRange.bytes

-- Display: Filler 4
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_4.display = function(value)
  return "Filler 4: "..value
end

-- Dissect: Filler 4
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_4.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_4.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_4.parse(range):tohex(false, " ")
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.filler_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Filler 5: Zero-filled 0x00

box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5 = {}

-- Size: Filler 5
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.size = 5

-- Parse: Filler 5
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.parse = TvbRange.bytes

-- Display: Filler 5
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.display = function(value)
  return "Filler 5: "..value
end

-- Dissect: Filler 5
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.parse(range):tohex(false, " ")
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.filler_5, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Filler 6: Zero filled 0x00

box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_6 = {}

-- Size: Filler 6
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_6.size = 6

-- Parse: Filler 6
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_6.parse = TvbRange.bytes

-- Display: Filler 6
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_6.display = function(value)
  return "Filler 6: "..value
end

-- Dissect: Filler 6
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_6.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_6.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_6.parse(range):tohex(false, " ")
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_6.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.filler_6, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Filler 7: Zero filled 0x00

box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_7 = {}

-- Size: Filler 7
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_7.size = 7

-- Parse: Filler 7
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_7.parse = TvbRange.bytes

-- Display: Filler 7
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_7.display = function(value)
  return "Filler 7: "..value
end

-- Dissect: Filler 7
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_7.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_7.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_7.parse(range):tohex(false, " ")
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_7.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.filler_7, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Filler 9: Zero-filled 0x00

box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_9 = {}

-- Size: Filler 9
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_9.size = 9

-- Parse: Filler 9
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_9.parse = TvbRange.bytes

-- Display: Filler 9
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_9.display = function(value)
  return "Filler 9: "..value
end

-- Dissect: Filler 9
box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_9.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_9.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_9.parse(range):tohex(false, " ")
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_9.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.filler_9, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Firm Id: May optionally contains the Identification of the Firm whose order is being exposed;
-- zero-filled for Messages (100 and 105)

box_boxoptions_binaryretransmission_boxbinary_v1_0.firm_id = {}

-- Size: Firm Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.firm_id.size = 2

-- Parse: Firm Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.firm_id.parse = TvbRange.le_uint

-- Display: Firm Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.firm_id.display = function(value)
  return "Firm Id: "..value
end

-- Dissect: Firm Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.firm_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.firm_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.firm_id.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.firm_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.firm_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Group: Group identification within the Trading Slice

box_boxoptions_binaryretransmission_boxbinary_v1_0.group = {}

-- Size: Group
box_boxoptions_binaryretransmission_boxbinary_v1_0.group.size = 2

-- Parse: Group
box_boxoptions_binaryretransmission_boxbinary_v1_0.group.parse = TvbRange.string

-- Display: Group
box_boxoptions_binaryretransmission_boxbinary_v1_0.group.display = function(value)
  return "Group: "..value
end

-- Dissect: Group
box_boxoptions_binaryretransmission_boxbinary_v1_0.group.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.group.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.group.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id: Exchange code Identifying the instrument

box_boxoptions_binaryretransmission_boxbinary_v1_0.instrument_id = {}

-- Size: Instrument Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.instrument_id.size = 4

-- Parse: Instrument Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.instrument_id.parse = TvbRange.string

-- Display: Instrument Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.instrument_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.instrument_id.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Message Sequence Number: Sequence Number of the last Message transmitted so far for the
-- above Line

box_boxoptions_binaryretransmission_boxbinary_v1_0.last_message_sequence_number = {}

-- Size: Last Message Sequence Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.last_message_sequence_number.size = 8

-- Parse: Last Message Sequence Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.last_message_sequence_number.parse = TvbRange.le_uint64

-- Display: Last Message Sequence Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.last_message_sequence_number.display = function(value)
  return "Last Message Sequence Number: "..value
end

-- Dissect: Last Message Sequence Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.last_message_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.last_message_sequence_number.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.last_message_sequence_number.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.last_message_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.last_message_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Product Id: Unique Identifier for the Leg: Non-FLEX Option [Message Type 20] or FLEX Option
-- [Message Type 21]

box_boxoptions_binaryretransmission_boxbinary_v1_0.leg_product_id = {}

-- Size: Leg Product Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.leg_product_id.size = 4

-- Parse: Leg Product Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.leg_product_id.parse = TvbRange.le_uint

-- Display: Leg Product Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.leg_product_id.display = function(value)
  return "Leg Product Id: "..value
end

-- Dissect: Leg Product Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.leg_product_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.leg_product_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.leg_product_id.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.leg_product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.leg_product_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio: Leg Ratio of the Complex Instrument

box_boxoptions_binaryretransmission_boxbinary_v1_0.leg_ratio = {}

-- Size: Leg Ratio
box_boxoptions_binaryretransmission_boxbinary_v1_0.leg_ratio.size = 4

-- Parse: Leg Ratio
box_boxoptions_binaryretransmission_boxbinary_v1_0.leg_ratio.parse = TvbRange.le_int

-- Display: Leg Ratio
box_boxoptions_binaryretransmission_boxbinary_v1_0.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
box_boxoptions_binaryretransmission_boxbinary_v1_0.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.leg_ratio.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.leg_ratio.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Line Name: Specific line name for which market data retransmission is being requested

box_boxoptions_binaryretransmission_boxbinary_v1_0.line_name = {}

-- Size: Line Name
box_boxoptions_binaryretransmission_boxbinary_v1_0.line_name.size = 1

-- Parse: Line Name
box_boxoptions_binaryretransmission_boxbinary_v1_0.line_name.parse = TvbRange.string

-- Display: Line Name
box_boxoptions_binaryretransmission_boxbinary_v1_0.line_name.labels = {
  ["1"] = "Line Name: Top Of Book (1)",
  ["5"] = "Line Name: Market Depth (5)",
  ["C"] = "Line Name: Complex (C)",
  ["P"] = "Line Name: Auction (P)",
  ["D"] = "Line Name: Dictionary (D)",
  ["T"] = "Line Name: Snapshot Top Of Book (T)",
  ["M"] = "Line Name: Snapshot Of Market Depth (M)",
}

box_boxoptions_binaryretransmission_boxbinary_v1_0.line_name.display = function(value)
  return box_boxoptions_binaryretransmission_boxbinary_v1_0.line_name.labels[value] or "Line Name: Unknown("..value..")"
end

-- Dissect: Line Name
box_boxoptions_binaryretransmission_boxbinary_v1_0.line_name.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.line_name.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.line_name.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.line_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.line_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Level: Market Depth Levels

box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level = {}

-- Size: Market Level
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level.size = 1

-- Parse: Market Level
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level.parse = TvbRange.uint

-- Display: Market Level
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level.labels = {
  [0] = "Market Level: Public Customer Presence At Level 1 (0)",
  [1] = "Market Level: Level 1 (1)",
  [2] = "Market Level: Level 2 (2)",
  [3] = "Market Level: Level 3 (3)",
  [4] = "Market Level: Level 4 (4)",
  [5] = "Market Level: Level 5 (5)",
  [6] = "Market Level: Implied Or Legging (6)",
}

box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level.display = function(value)
  return box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level.labels[value] or "Market Level: Unknown("..value..")"
end

-- Dissect: Market Level
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.market_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market On Opening Ask Size: Total MOO (Market on Opening) Ask Size eligible to trade at the
-- Opening Price

box_boxoptions_binaryretransmission_boxbinary_v1_0.market_on_opening_ask_size = {}

-- Size: Market On Opening Ask Size
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_on_opening_ask_size.size = 4

-- Parse: Market On Opening Ask Size
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_on_opening_ask_size.parse = TvbRange.le_uint

-- Display: Market On Opening Ask Size
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_on_opening_ask_size.display = function(value)
  return "Market On Opening Ask Size: "..value
end

-- Dissect: Market On Opening Ask Size
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_on_opening_ask_size.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_on_opening_ask_size.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_on_opening_ask_size.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_on_opening_ask_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.market_on_opening_ask_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market On Opening Bid Size: Total MOO (Market on Opening) Bid Size eligible to trade at the
-- Opening Price

box_boxoptions_binaryretransmission_boxbinary_v1_0.market_on_opening_bid_size = {}

-- Size: Market On Opening Bid Size
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_on_opening_bid_size.size = 4

-- Parse: Market On Opening Bid Size
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_on_opening_bid_size.parse = TvbRange.le_uint

-- Display: Market On Opening Bid Size
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_on_opening_bid_size.display = function(value)
  return "Market On Opening Bid Size: "..value
end

-- Dissect: Market On Opening Bid Size
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_on_opening_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_on_opening_bid_size.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_on_opening_bid_size.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_on_opening_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.market_on_opening_bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: Unique Identifier to link all trades resulting from a Complex Order match

box_boxoptions_binaryretransmission_boxbinary_v1_0.match_number = {}

-- Size: Match Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.match_number.size = 8

-- Parse: Match Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.match_number.parse = TvbRange.string

-- Display: Match Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.match_number.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.match_number.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.match_number.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maximum Price Limit: Maximum price authorized for the complex order instrument

box_boxoptions_binaryretransmission_boxbinary_v1_0.maximum_price_limit = {}

-- Size: Maximum Price Limit
box_boxoptions_binaryretransmission_boxbinary_v1_0.maximum_price_limit.size = 8

-- Parse: Maximum Price Limit
box_boxoptions_binaryretransmission_boxbinary_v1_0.maximum_price_limit.parse = TvbRange.le_int64

-- Display: Maximum Price Limit
box_boxoptions_binaryretransmission_boxbinary_v1_0.maximum_price_limit.display = function(value)
  return "Maximum Price Limit: "..value
end

-- Translate: Maximum Price Limit
box_boxoptions_binaryretransmission_boxbinary_v1_0.maximum_price_limit.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Maximum Price Limit
box_boxoptions_binaryretransmission_boxbinary_v1_0.maximum_price_limit.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.maximum_price_limit.size
  local range = buffer(offset, length)
  local raw = box_boxoptions_binaryretransmission_boxbinary_v1_0.maximum_price_limit.parse(range)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.maximum_price_limit.translate(raw)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.maximum_price_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.maximum_price_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Header Filler: Zero-filled (0x00)

box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header_filler = {}

-- Size: Message Header Filler
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header_filler.size = 1

-- Parse: Message Header Filler
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header_filler.parse = TvbRange.bytes

-- Display: Message Header Filler
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header_filler.display = function(value)
  return "Message Header Filler: "..value
end

-- Dissect: Message Header Filler
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header_filler.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header_filler.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header_filler.parse(range):tohex(false, " ")
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header_filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.message_header_filler, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Size in bytes of the entire message including the Header

box_boxoptions_binaryretransmission_boxbinary_v1_0.message_length = {}

-- Size: Message Length
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_length.size = 2

-- Parse: Message Length
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_length.parse = TvbRange.le_uint

-- Display: Message Length
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_length.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_length.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_length.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Sequence Number: The sequence number of the first message within the Block; sequencing is
-- per Multicast Line and Trading Slice

box_boxoptions_binaryretransmission_boxbinary_v1_0.message_sequence_number = {}

-- Size: Message Sequence Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_sequence_number.size = 8

-- Parse: Message Sequence Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_sequence_number.parse = TvbRange.le_uint64

-- Display: Message Sequence Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_sequence_number.display = function(value)
  return "Message Sequence Number: "..value
end

-- Dissect: Message Sequence Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_sequence_number.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_sequence_number.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.message_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Message Type (Refer to Section 3.1)

box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type = {}

-- Size: Message Type
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type.size = 1

-- Parse: Message Type
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type.parse = TvbRange.uint

-- Display: Message Type
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type.labels = {
  [1] = "Message Type: Login Message (1)",
  [2] = "Message Type: Login Acknowledgement Message (2)",
  [3] = "Message Type: Logout Message (3)",
  [4] = "Message Type: Logout Acknowledgement Message (4)",
  [5] = "Message Type: Retransmission Request Message (5)",
  [6] = "Message Type: Retransmission Begin Message (6)",
  [7] = "Message Type: Retransmission End Message (7)",
  [8] = "Message Type: Retransmission Line Status Message (8)",
  [9] = "Message Type: Heartbeat Message (9)",
  [11] = "Message Type: End Of Transmission Message (11)",
  [12] = "Message Type: Error Message (12)",
  [20] = "Message Type: Non Flex Option Instrument Message (20)",
  [21] = "Message Type: Flex Option Instrument Message (21)",
  [25] = "Message Type: Complex Non Flex Instrument Message (25)",
  [26] = "Message Type: Complex Flex Instrument Message (26)",
  [58] = "Message Type: Option Opening Price Message (58)",
  [30] = "Message Type: Option Market Depth Long Message (30)",
  [40] = "Message Type: Complex Market Depth Long Message (40)",
  [32] = "Message Type: Option Market Depth Short Message (32)",
  [50] = "Message Type: Option 2 Sided Quote Long Message (50)",
  [60] = "Message Type: Complex 2 Sided Quote Long Message (60)",
  [52] = "Message Type: Option 2 Sided Quote Short Message (52)",
  [70] = "Message Type: Option 1 Sided Quote Long Message (70)",
  [80] = "Message Type: Complex 1 Sided Quote Long Message (80)",
  [72] = "Message Type: Option 1 Sided Quote Short Message (72)",
  [59] = "Message Type: Option Request For Quote Message (59)",
  [90] = "Message Type: Option Trade Message (90)",
  [91] = "Message Type: Option Trade Cancel Message (91)",
  [95] = "Message Type: Complex Order Trade Message (95)",
  [96] = "Message Type: Complex Order Trade Cancel Message (96)",
  [100] = "Message Type: Option Auction Message (100)",
  [101] = "Message Type: Option Exposition Message (101)",
  [105] = "Message Type: Complex Order Auction Message (105)",
  [106] = "Message Type: Complex Order Exposition Message (106)",
  [110] = "Message Type: Trading Status Message (110)",
}

box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type.display = function(value)
  return box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type In Error: Message Type which caused the Error

box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type_in_error = {}

-- Size: Message Type In Error
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type_in_error.size = 1

-- Parse: Message Type In Error
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type_in_error.parse = TvbRange.uint

-- Display: Message Type In Error
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type_in_error.display = function(value)
  return "Message Type In Error: "..value
end

-- Dissect: Message Type In Error
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type_in_error.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type_in_error.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type_in_error.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type_in_error.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.message_type_in_error, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Price Limit: Minimum price authorized for the complex order instrument

box_boxoptions_binaryretransmission_boxbinary_v1_0.minimum_price_limit = {}

-- Size: Minimum Price Limit
box_boxoptions_binaryretransmission_boxbinary_v1_0.minimum_price_limit.size = 8

-- Parse: Minimum Price Limit
box_boxoptions_binaryretransmission_boxbinary_v1_0.minimum_price_limit.parse = TvbRange.le_int64

-- Display: Minimum Price Limit
box_boxoptions_binaryretransmission_boxbinary_v1_0.minimum_price_limit.display = function(value)
  return "Minimum Price Limit: "..value
end

-- Translate: Minimum Price Limit
box_boxoptions_binaryretransmission_boxbinary_v1_0.minimum_price_limit.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Minimum Price Limit
box_boxoptions_binaryretransmission_boxbinary_v1_0.minimum_price_limit.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.minimum_price_limit.size
  local range = buffer(offset, length)
  local raw = box_boxoptions_binaryretransmission_boxbinary_v1_0.minimum_price_limit.parse(range)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.minimum_price_limit.translate(raw)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.minimum_price_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.minimum_price_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Ask Orders Long: Number of Ask orders at this Ask Price

box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_long = {}

-- Size: Number Of Ask Orders Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_long.size = 4

-- Parse: Number Of Ask Orders Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_long.parse = TvbRange.le_uint

-- Display: Number Of Ask Orders Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_long.display = function(value)
  return "Number Of Ask Orders Long: "..value
end

-- Dissect: Number Of Ask Orders Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_long.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_long.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_long.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.number_of_ask_orders_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Ask Orders Short: Number of Ask orders at this Ask Price

box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_short = {}

-- Size: Number Of Ask Orders Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_short.size = 2

-- Parse: Number Of Ask Orders Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_short.parse = TvbRange.le_uint

-- Display: Number Of Ask Orders Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_short.display = function(value)
  return "Number Of Ask Orders Short: "..value
end

-- Dissect: Number Of Ask Orders Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_short.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_short.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_short.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.number_of_ask_orders_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Bid Orders Long: Number of Bid orders at this Bid Price

box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_long = {}

-- Size: Number Of Bid Orders Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_long.size = 4

-- Parse: Number Of Bid Orders Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_long.parse = TvbRange.le_uint

-- Display: Number Of Bid Orders Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_long.display = function(value)
  return "Number Of Bid Orders Long: "..value
end

-- Dissect: Number Of Bid Orders Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_long.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_long.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_long.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.number_of_bid_orders_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Bid Orders Short: Number of Bid orders at this Bid Price

box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_short = {}

-- Size: Number Of Bid Orders Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_short.size = 2

-- Parse: Number Of Bid Orders Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_short.parse = TvbRange.le_uint

-- Display: Number Of Bid Orders Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_short.display = function(value)
  return "Number Of Bid Orders Short: "..value
end

-- Dissect: Number Of Bid Orders Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_short.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_short.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_short.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.number_of_bid_orders_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Legs: Number of legs of complex order instrument. Range from 2 to 16

box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_legs = {}

-- Size: Number Of Legs
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_legs.size = 1

-- Parse: Number Of Legs
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_legs.parse = TvbRange.uint

-- Display: Number Of Legs
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_legs.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_legs.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Levels: Up to 7 levels. This is a repeating Block of 40 bytes for each Level.

box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_levels = {}

-- Size: Number Of Levels
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_levels.size = 1

-- Parse: Number Of Levels
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_levels.parse = TvbRange.uint

-- Display: Number Of Levels
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_levels.display = function(value)
  return "Number Of Levels: "..value
end

-- Dissect: Number Of Levels
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_levels.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_levels.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_levels.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_levels.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.number_of_levels, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Lines: Number of lines (1 to 9)

box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_lines = {}

-- Size: Number Of Lines
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_lines.size = 1

-- Parse: Number Of Lines
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_lines.parse = TvbRange.uint

-- Display: Number Of Lines
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_lines.display = function(value)
  return "Number Of Lines: "..value
end

-- Dissect: Number Of Lines
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_lines.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_lines.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_lines.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_lines.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.number_of_lines, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Messages In Block: Number of messages contained in this transmission block

box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_messages_in_block = {}

-- Size: Number Of Messages In Block
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_messages_in_block.size = 2

-- Parse: Number Of Messages In Block
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_messages_in_block.parse = TvbRange.le_uint

-- Display: Number Of Messages In Block
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_messages_in_block.display = function(value)
  return "Number Of Messages In Block: "..value
end

-- Dissect: Number Of Messages In Block
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_messages_in_block.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_messages_in_block.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_messages_in_block.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_messages_in_block.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.number_of_messages_in_block, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Orders Long: Number of orders present at that Price for the above Side.

box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_long = {}

-- Size: Number Of Orders Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_long.size = 4

-- Parse: Number Of Orders Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_long.parse = TvbRange.le_uint

-- Display: Number Of Orders Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_long.display = function(value)
  return "Number Of Orders Long: "..value
end

-- Dissect: Number Of Orders Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_long.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_long.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_long.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.number_of_orders_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Orders Short: Number of orders present at that Price for the above Side.

box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_short = {}

-- Size: Number Of Orders Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_short.size = 2

-- Parse: Number Of Orders Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_short.parse = TvbRange.le_uint

-- Display: Number Of Orders Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_short.display = function(value)
  return "Number Of Orders Short: "..value
end

-- Dissect: Number Of Orders Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_short.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_short.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_short.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.number_of_orders_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Price: Opening Price for the above Option Instrument

box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price = {}

-- Size: Opening Price
box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price.size = 8

-- Parse: Opening Price
box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price.parse = TvbRange.le_int64

-- Display: Opening Price
box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price.display = function(value)
  return "Opening Price: "..value
end

-- Translate: Opening Price
box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Opening Price
box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price.size
  local range = buffer(offset, length)
  local raw = box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price.parse(range)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price.translate(raw)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.opening_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Type

box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_type = {}

-- Size: Opening Type
box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_type.size = 1

-- Parse: Opening Type
box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_type.parse = TvbRange.uint

-- Display: Opening Type
box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_type.labels = {
  [0] = "Opening Type: Auto (0)",
  [1] = "Opening Type: Scheduled (1)",
}

box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_type.display = function(value)
  return box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_type.labels[value] or "Opening Type: Unknown("..value..")"
end

-- Dissect: Opening Type
box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_type.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_type.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.opening_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type

box_boxoptions_binaryretransmission_boxbinary_v1_0.option_type = {}

-- Size: Option Type
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_type.size = 1

-- Parse: Option Type
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_type.parse = TvbRange.uint

-- Display: Option Type
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_type.labels = {
  [0] = "Option Type: American Standard Option (0)",
  [1] = "Option Type: American Flex Option Physical Delivery (1)",
  [2] = "Option Type: European Flex Option Physical Delivery (2)",
  [3] = "Option Type: American Flex Option Cash Delivery (3)",
  [4] = "Option Type: European Flex Option Cash Delivery (4)",
}

box_boxoptions_binaryretransmission_boxbinary_v1_0.option_type.display = function(value)
  return box_boxoptions_binaryretransmission_boxbinary_v1_0.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_type.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_type.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: As provided by BOX (for future use)

box_boxoptions_binaryretransmission_boxbinary_v1_0.password = {}

-- Size: Password
box_boxoptions_binaryretransmission_boxbinary_v1_0.password.size = 16

-- Parse: Password
box_boxoptions_binaryretransmission_boxbinary_v1_0.password.parse = TvbRange.string

-- Display: Password
box_boxoptions_binaryretransmission_boxbinary_v1_0.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
box_boxoptions_binaryretransmission_boxbinary_v1_0.password.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.password.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.password.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Posting Action

box_boxoptions_binaryretransmission_boxbinary_v1_0.posting_action = {}

-- Size: Posting Action
box_boxoptions_binaryretransmission_boxbinary_v1_0.posting_action.size = 1

-- Parse: Posting Action
box_boxoptions_binaryretransmission_boxbinary_v1_0.posting_action.parse = TvbRange.uint

-- Display: Posting Action
box_boxoptions_binaryretransmission_boxbinary_v1_0.posting_action.labels = {
  [0] = "Posting Action: No Restriction (0)",
  [1] = "Posting Action: Closing Only Orders (1)",
}

box_boxoptions_binaryretransmission_boxbinary_v1_0.posting_action.display = function(value)
  return box_boxoptions_binaryretransmission_boxbinary_v1_0.posting_action.labels[value] or "Posting Action: Unknown("..value..")"
end

-- Dissect: Posting Action
box_boxoptions_binaryretransmission_boxbinary_v1_0.posting_action.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.posting_action.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.posting_action.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.posting_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.posting_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Long: Best Price of the option or complex order instrument – including Implied or Legging.

box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long = {}

-- Size: Price Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.size = 8

-- Parse: Price Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.parse = TvbRange.le_int64

-- Display: Price Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.display = function(value)
  return "Price Long: "..value
end

-- Translate: Price Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.size
  local range = buffer(offset, length)
  local raw = box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.parse(range)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.translate(raw)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Short: Best Price of the option (including Legging Price if any).

box_boxoptions_binaryretransmission_boxbinary_v1_0.price_short = {}

-- Size: Price Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.price_short.size = 2

-- Parse: Price Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.price_short.parse = TvbRange.le_uint

-- Display: Price Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.price_short.display = function(value)
  return "Price Short: "..value
end

-- Translate: Price Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Price Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.price_short.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.price_short.size
  local range = buffer(offset, length)
  local raw = box_boxoptions_binaryretransmission_boxbinary_v1_0.price_short.parse(range)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.price_short.translate(raw)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Id: System-wide unique identifier for the instrument

box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id = {}

-- Size: Product Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size = 4

-- Parse: Product Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.parse = TvbRange.le_uint

-- Display: Product Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.product_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Public Customer Ask Size: Total Public Customer Ask Size eligible to trade at the Opening Price

box_boxoptions_binaryretransmission_boxbinary_v1_0.public_customer_ask_size = {}

-- Size: Public Customer Ask Size
box_boxoptions_binaryretransmission_boxbinary_v1_0.public_customer_ask_size.size = 4

-- Parse: Public Customer Ask Size
box_boxoptions_binaryretransmission_boxbinary_v1_0.public_customer_ask_size.parse = TvbRange.le_uint

-- Display: Public Customer Ask Size
box_boxoptions_binaryretransmission_boxbinary_v1_0.public_customer_ask_size.display = function(value)
  return "Public Customer Ask Size: "..value
end

-- Dissect: Public Customer Ask Size
box_boxoptions_binaryretransmission_boxbinary_v1_0.public_customer_ask_size.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.public_customer_ask_size.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.public_customer_ask_size.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.public_customer_ask_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.public_customer_ask_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Public Customer Bid Size: Total Public Customer Bid Size eligible to trade at the Opening Price

box_boxoptions_binaryretransmission_boxbinary_v1_0.public_customer_bid_size = {}

-- Size: Public Customer Bid Size
box_boxoptions_binaryretransmission_boxbinary_v1_0.public_customer_bid_size.size = 4

-- Parse: Public Customer Bid Size
box_boxoptions_binaryretransmission_boxbinary_v1_0.public_customer_bid_size.parse = TvbRange.le_uint

-- Display: Public Customer Bid Size
box_boxoptions_binaryretransmission_boxbinary_v1_0.public_customer_bid_size.display = function(value)
  return "Public Customer Bid Size: "..value
end

-- Dissect: Public Customer Bid Size
box_boxoptions_binaryretransmission_boxbinary_v1_0.public_customer_bid_size.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.public_customer_bid_size.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.public_customer_bid_size.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.public_customer_bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.public_customer_bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quoting Width: Maximum Quote Width (in $) allowed for this Group.

box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width = {}

-- Size: Quoting Width
box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width.size = 2

-- Parse: Quoting Width
box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width.parse = TvbRange.le_uint

-- Display: Quoting Width
box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width.display = function(value)
  return "Quoting Width: "..value
end

-- Translate: Quoting Width
box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width.translate = function(raw)
  return raw/100
end

-- Dissect: Quoting Width
box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width.size
  local range = buffer(offset, length)
  local raw = box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width.parse(range)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width.translate(raw)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.quoting_width, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quoting Width Type

box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width_type = {}

-- Size: Quoting Width Type
box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width_type.size = 1

-- Parse: Quoting Width Type
box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width_type.parse = TvbRange.uint

-- Display: Quoting Width Type
box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width_type.labels = {
  [0] = "Quoting Width Type: Standard Quoting Obligations (0)",
  [1] = "Quoting Width Type: Special Quoting Relief Applied (1)",
}

box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width_type.display = function(value)
  return box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width_type.labels[value] or "Quoting Width Type: Unknown("..value..")"
end

-- Dissect: Quoting Width Type
box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width_type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width_type.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width_type.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.quoting_width_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Timestamp: The number of nano seconds from epoch 1/1/1970, 00:00:00 UTC, the Reference
-- Timestamp for all messages within that Binary Block

box_boxoptions_binaryretransmission_boxbinary_v1_0.reference_timestamp = {}

-- Size: Reference Timestamp
box_boxoptions_binaryretransmission_boxbinary_v1_0.reference_timestamp.size = 8

-- Parse: Reference Timestamp
box_boxoptions_binaryretransmission_boxbinary_v1_0.reference_timestamp.parse = TvbRange.le_uint64

-- Store: Reference Timestamp
box_boxoptions_binaryretransmission_boxbinary_v1_0.reference_timestamp.current = nil

-- Generated: Reference Timestamp
box_boxoptions_binaryretransmission_boxbinary_v1_0.reference_timestamp.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.reference_timestamp
  if box_boxoptions_binaryretransmission_boxbinary_v1_0.timestamp_format == 3 then field = omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.reference_timestamp_utc end
  local reference_timestamp = tree.add(parent, field, range, NSTime.new((value / UInt64(1000000000)):tonumber(), (value % UInt64(1000000000)):tonumber()))
  tree.set_generated(reference_timestamp)
end

-- Dissect: Reference Timestamp
box_boxoptions_binaryretransmission_boxbinary_v1_0.reference_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.reference_timestamp.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.reference_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.reference_timestamp
  if box_boxoptions_binaryretransmission_boxbinary_v1_0.timestamp_format == 3 then field = omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.reference_timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Root Symbol: Root symbol of the Standard or Adjusted series Option / FLEX Option

box_boxoptions_binaryretransmission_boxbinary_v1_0.root_symbol = {}

-- Size: Root Symbol
box_boxoptions_binaryretransmission_boxbinary_v1_0.root_symbol.size = 6

-- Display: Root Symbol
box_boxoptions_binaryretransmission_boxbinary_v1_0.root_symbol.display = function(value)
  return "Root Symbol: "..value
end

-- Dissect: Root Symbol
box_boxoptions_binaryretransmission_boxbinary_v1_0.root_symbol.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.root_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.root_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.root_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Scheduled Opening Time: Opening Time in Nanoseconds (if Opening Type is 1:Scheduled) otherwise
-- will be zero-filled. Time is number of nano seconds from epoch 1/1/1970, 00:00:00 UTC.

box_boxoptions_binaryretransmission_boxbinary_v1_0.scheduled_opening_time = {}

-- Size: Scheduled Opening Time
box_boxoptions_binaryretransmission_boxbinary_v1_0.scheduled_opening_time.size = 8

-- Parse: Scheduled Opening Time
box_boxoptions_binaryretransmission_boxbinary_v1_0.scheduled_opening_time.parse = TvbRange.le_uint64

-- Dissect: Scheduled Opening Time
box_boxoptions_binaryretransmission_boxbinary_v1_0.scheduled_opening_time.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.scheduled_opening_time.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.scheduled_opening_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.scheduled_opening_time
  if box_boxoptions_binaryretransmission_boxbinary_v1_0.timestamp_format == 3 then field = omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.scheduled_opening_time_utc end

  if value == UInt64(0x00000000, 0x00000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Scheduled Opening Time: Not Scheduled")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Second Filler 4: Zero-filled (0x00)

box_boxoptions_binaryretransmission_boxbinary_v1_0.second_filler_4 = {}

-- Size: Second Filler 4
box_boxoptions_binaryretransmission_boxbinary_v1_0.second_filler_4.size = 4

-- Parse: Second Filler 4
box_boxoptions_binaryretransmission_boxbinary_v1_0.second_filler_4.parse = TvbRange.bytes

-- Display: Second Filler 4
box_boxoptions_binaryretransmission_boxbinary_v1_0.second_filler_4.display = function(value)
  return "Second Filler 4: "..value
end

-- Dissect: Second Filler 4
box_boxoptions_binaryretransmission_boxbinary_v1_0.second_filler_4.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.second_filler_4.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.second_filler_4.parse(range):tohex(false, " ")
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.second_filler_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.second_filler_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Side

box_boxoptions_binaryretransmission_boxbinary_v1_0.side = {}

-- Size: Side
box_boxoptions_binaryretransmission_boxbinary_v1_0.side.size = 1

-- Parse: Side
box_boxoptions_binaryretransmission_boxbinary_v1_0.side.parse = TvbRange.uint

-- Display: Side
box_boxoptions_binaryretransmission_boxbinary_v1_0.side.labels = {
  [0] = "Side: Buy (0)",
  [1] = "Side: Sell (1)",
}

box_boxoptions_binaryretransmission_boxbinary_v1_0.side.display = function(value)
  return box_boxoptions_binaryretransmission_boxbinary_v1_0.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
box_boxoptions_binaryretransmission_boxbinary_v1_0.side.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.side.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.side.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size Long: Number of option (or complex order instrument) contracts represented at that Price.

box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long = {}

-- Size: Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.size = 4

-- Parse: Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.parse = TvbRange.le_uint

-- Display: Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.display = function(value)
  return "Size Long: "..value
end

-- Dissect: Size Long
box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size Short: Number of option contracts represented at that Price.

box_boxoptions_binaryretransmission_boxbinary_v1_0.size_short = {}

-- Size: Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.size_short.size = 2

-- Parse: Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.size_short.parse = TvbRange.le_uint

-- Display: Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.size_short.display = function(value)
  return "Size Short: "..value
end

-- Dissect: Size Short
box_boxoptions_binaryretransmission_boxbinary_v1_0.size_short.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.size_short.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.size_short.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Start Message Sequence Number: Starting Message Sequence number

box_boxoptions_binaryretransmission_boxbinary_v1_0.start_message_sequence_number = {}

-- Size: Start Message Sequence Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.start_message_sequence_number.size = 8

-- Parse: Start Message Sequence Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.start_message_sequence_number.parse = TvbRange.le_uint64

-- Display: Start Message Sequence Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.start_message_sequence_number.display = function(value)
  return "Start Message Sequence Number: "..value
end

-- Dissect: Start Message Sequence Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.start_message_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.start_message_sequence_number.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.start_message_sequence_number.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.start_message_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.start_message_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status: Defines the Trading state of the Instrument (refer to Section 5.4 for status definitions)

box_boxoptions_binaryretransmission_boxbinary_v1_0.status = {}

-- Size: Status
box_boxoptions_binaryretransmission_boxbinary_v1_0.status.size = 1

-- Parse: Status
box_boxoptions_binaryretransmission_boxbinary_v1_0.status.parse = TvbRange.uint

-- Display: Status
box_boxoptions_binaryretransmission_boxbinary_v1_0.status.labels = {
  [0] = "Status: Initial (0)",
  [1] = "Status: Pre Opening (1)",
  [2] = "Status: Opening (2)",
  [3] = "Status: Normal Trading (3)",
  [4] = "Status: Forbidden (4)",
  [5] = "Status: Trading Halted (5)",
  [6] = "Status: Reserved (6)",
  [7] = "Status: Suspended (7)",
  [8] = "Status: Surveillance Intervention (8)",
  [9] = "Status: Closed (9)",
}

box_boxoptions_binaryretransmission_boxbinary_v1_0.status.display = function(value)
  return box_boxoptions_binaryretransmission_boxbinary_v1_0.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
box_boxoptions_binaryretransmission_boxbinary_v1_0.status.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.status.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.status.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Strike Price of the Option

box_boxoptions_binaryretransmission_boxbinary_v1_0.strike_price = {}

-- Size: Strike Price
box_boxoptions_binaryretransmission_boxbinary_v1_0.strike_price.size = 8

-- Parse: Strike Price
box_boxoptions_binaryretransmission_boxbinary_v1_0.strike_price.parse = TvbRange.le_int64

-- Display: Strike Price
box_boxoptions_binaryretransmission_boxbinary_v1_0.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
box_boxoptions_binaryretransmission_boxbinary_v1_0.strike_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Strike Price
box_boxoptions_binaryretransmission_boxbinary_v1_0.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.strike_price.size
  local range = buffer(offset, length)
  local raw = box_boxoptions_binaryretransmission_boxbinary_v1_0.strike_price.parse(range)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.strike_price.translate(raw)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Increment Indicator: Defined in Tick Table (refer to Section 5.1)

box_boxoptions_binaryretransmission_boxbinary_v1_0.tick_increment_indicator = {}

-- Size: Tick Increment Indicator
box_boxoptions_binaryretransmission_boxbinary_v1_0.tick_increment_indicator.size = 2

-- Parse: Tick Increment Indicator
box_boxoptions_binaryretransmission_boxbinary_v1_0.tick_increment_indicator.parse = TvbRange.string

-- Display: Tick Increment Indicator
box_boxoptions_binaryretransmission_boxbinary_v1_0.tick_increment_indicator.labels = {
  ["T1"] = "Tick Increment Indicator: Tick Table T 1 (T1)",
  ["T2"] = "Tick Increment Indicator: Tick Table T 2 (T2)",
  ["T3"] = "Tick Increment Indicator: Tick Table T 3 (T3)",
}

box_boxoptions_binaryretransmission_boxbinary_v1_0.tick_increment_indicator.display = function(value)
  return box_boxoptions_binaryretransmission_boxbinary_v1_0.tick_increment_indicator.labels[value] or "Tick Increment Indicator: Unknown("..value..")"
end

-- Dissect: Tick Increment Indicator
box_boxoptions_binaryretransmission_boxbinary_v1_0.tick_increment_indicator.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.tick_increment_indicator.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.tick_increment_indicator.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.tick_increment_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.tick_increment_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time: Time in nanoseconds of the Heartbeat. Time is number of nano seconds from epoch 1/1/1970,
-- 00:00:00 UTC

box_boxoptions_binaryretransmission_boxbinary_v1_0.time = {}

-- Size: Time
box_boxoptions_binaryretransmission_boxbinary_v1_0.time.size = 8

-- Parse: Time
box_boxoptions_binaryretransmission_boxbinary_v1_0.time.parse = TvbRange.le_uint64

-- Dissect: Time
box_boxoptions_binaryretransmission_boxbinary_v1_0.time.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.time.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.time
  if box_boxoptions_binaryretransmission_boxbinary_v1_0.timestamp_format == 3 then field = omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Time Offset From Reference Time: The number of nanoseconds from the Reference Timestamp of the
-- Block Header

box_boxoptions_binaryretransmission_boxbinary_v1_0.time_offset_from_reference_time = {}

-- Size: Time Offset From Reference Time
box_boxoptions_binaryretransmission_boxbinary_v1_0.time_offset_from_reference_time.size = 4

-- Parse: Time Offset From Reference Time
box_boxoptions_binaryretransmission_boxbinary_v1_0.time_offset_from_reference_time.parse = TvbRange.le_uint

-- Display: Time Offset From Reference Time
box_boxoptions_binaryretransmission_boxbinary_v1_0.time_offset_from_reference_time.display = function(value)
  return "Time Offset From Reference Time: "..value
end

-- Dissect: Time Offset From Reference Time
box_boxoptions_binaryretransmission_boxbinary_v1_0.time_offset_from_reference_time.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.time_offset_from_reference_time.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.time_offset_from_reference_time.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.time_offset_from_reference_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.time_offset_from_reference_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Number Of Ask Orders: Total Number of orders on the Ask side eligible to trade at the
-- Opening Price

box_boxoptions_binaryretransmission_boxbinary_v1_0.total_number_of_ask_orders = {}

-- Size: Total Number Of Ask Orders
box_boxoptions_binaryretransmission_boxbinary_v1_0.total_number_of_ask_orders.size = 4

-- Parse: Total Number Of Ask Orders
box_boxoptions_binaryretransmission_boxbinary_v1_0.total_number_of_ask_orders.parse = TvbRange.le_uint

-- Display: Total Number Of Ask Orders
box_boxoptions_binaryretransmission_boxbinary_v1_0.total_number_of_ask_orders.display = function(value)
  return "Total Number Of Ask Orders: "..value
end

-- Dissect: Total Number Of Ask Orders
box_boxoptions_binaryretransmission_boxbinary_v1_0.total_number_of_ask_orders.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.total_number_of_ask_orders.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.total_number_of_ask_orders.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.total_number_of_ask_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.total_number_of_ask_orders, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Number Of Bid Orders: Total Number of orders on the Bid side eligible to trade at the
-- Opening Price

box_boxoptions_binaryretransmission_boxbinary_v1_0.total_number_of_bid_orders = {}

-- Size: Total Number Of Bid Orders
box_boxoptions_binaryretransmission_boxbinary_v1_0.total_number_of_bid_orders.size = 4

-- Parse: Total Number Of Bid Orders
box_boxoptions_binaryretransmission_boxbinary_v1_0.total_number_of_bid_orders.parse = TvbRange.le_uint

-- Display: Total Number Of Bid Orders
box_boxoptions_binaryretransmission_boxbinary_v1_0.total_number_of_bid_orders.display = function(value)
  return "Total Number Of Bid Orders: "..value
end

-- Dissect: Total Number Of Bid Orders
box_boxoptions_binaryretransmission_boxbinary_v1_0.total_number_of_bid_orders.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.total_number_of_bid_orders.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.total_number_of_bid_orders.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.total_number_of_bid_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.total_number_of_bid_orders, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Indicator Opra Code: Trade indicators use the OPRA Code. Refer to Section 5.2 for
-- description of Trade Indicator

box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_indicator_opra_code = {}

-- Size: Trade Indicator Opra Code
box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_indicator_opra_code.size = 1

-- Parse: Trade Indicator Opra Code
box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_indicator_opra_code.parse = TvbRange.string

-- Display: Trade Indicator Opra Code
box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_indicator_opra_code.labels = {
  ["I"] = "Trade Indicator Opra Code: Auto (I)",
  ["A"] = "Trade Indicator Opra Code: Canc (A)",
  ["B"] = "Trade Indicator Opra Code: Oseq (B)",
  ["S"] = "Trade Indicator Opra Code: Isoi (S)",
  ["a"] = "Trade Indicator Opra Code: Slan (a)",
  ["c"] = "Trade Indicator Opra Code: Slcn (c)",
  ["e"] = "Trade Indicator Opra Code: Slft (e)",
  ["f"] = "Trade Indicator Opra Code: Mlet (f)",
  ["g"] = "Trade Indicator Opra Code: Mlat (g)",
  ["h"] = "Trade Indicator Opra Code: Mlct (h)",
  ["i"] = "Trade Indicator Opra Code: Mlft (i)",
  ["j"] = "Trade Indicator Opra Code: Mesl (j)",
  ["l"] = "Trade Indicator Opra Code: Masl (l)",
  ["m"] = "Trade Indicator Opra Code: Mfsl (m)",
}

box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_indicator_opra_code.display = function(value)
  return box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_indicator_opra_code.labels[value] or "Trade Indicator Opra Code: Unknown("..value..")"
end

-- Dissect: Trade Indicator Opra Code
box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_indicator_opra_code.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_indicator_opra_code.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_indicator_opra_code.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_indicator_opra_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.trade_indicator_opra_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Number: Unique Trade Identifier for this Product ID

box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_number = {}

-- Size: Trade Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_number.size = 4

-- Parse: Trade Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_number.parse = TvbRange.le_uint

-- Display: Trade Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_number.display = function(value)
  return "Trade Number: "..value
end

-- Dissect: Trade Number
box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_number.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_number.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_number.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.trade_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: Price at which the trade took place (or trade cancel)

box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_price = {}

-- Size: Trade Price
box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_price.size = 8

-- Parse: Trade Price
box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_price.parse = TvbRange.le_int64

-- Display: Trade Price
box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Trade Price
box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_price.size
  local range = buffer(offset, length)
  local raw = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_price.parse(range)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_price.translate(raw)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Volume: Number of contracts of the trade (or trade cancel)

box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_volume = {}

-- Size: Trade Volume
box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_volume.size = 4

-- Parse: Trade Volume
box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_volume.parse = TvbRange.le_uint

-- Display: Trade Volume
box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_volume.display = function(value)
  return "Trade Volume: "..value
end

-- Dissect: Trade Volume
box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_volume.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_volume.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.trade_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Type: Defined the type of auction or exposition.

box_boxoptions_binaryretransmission_boxbinary_v1_0.type = {}

-- Size: Type
box_boxoptions_binaryretransmission_boxbinary_v1_0.type.size = 1

-- Parse: Type
box_boxoptions_binaryretransmission_boxbinary_v1_0.type.parse = TvbRange.uint

-- Display: Type
box_boxoptions_binaryretransmission_boxbinary_v1_0.type.labels = {
  [0] = "Type: Price Improvement Process (0)",
  [1] = "Type: Facilitation Crossing Mechanism (1)",
  [2] = "Type: Solicitation Crossing Mechanism (2)",
  [3] = "Type: Exposition (3)",
}

box_boxoptions_binaryretransmission_boxbinary_v1_0.type.display = function(value)
  return box_boxoptions_binaryretransmission_boxbinary_v1_0.type.labels[value] or "Type: Unknown("..value..")"
end

-- Dissect: Type
box_boxoptions_binaryretransmission_boxbinary_v1_0.type.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.type.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.type.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Underlying symbol represented by the Root Symbol of the option

box_boxoptions_binaryretransmission_boxbinary_v1_0.underlying_symbol = {}

-- Size: Underlying Symbol
box_boxoptions_binaryretransmission_boxbinary_v1_0.underlying_symbol.size = 10

-- Display: Underlying Symbol
box_boxoptions_binaryretransmission_boxbinary_v1_0.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
box_boxoptions_binaryretransmission_boxbinary_v1_0.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unique Group Id: System-wide unique identifier of an Option Group related to an Underlying

box_boxoptions_binaryretransmission_boxbinary_v1_0.unique_group_id = {}

-- Size: Unique Group Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.unique_group_id.size = 2

-- Parse: Unique Group Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.unique_group_id.parse = TvbRange.le_uint

-- Display: Unique Group Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.unique_group_id.display = function(value)
  return "Unique Group Id: "..value
end

-- Dissect: Unique Group Id
box_boxoptions_binaryretransmission_boxbinary_v1_0.unique_group_id.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.unique_group_id.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.unique_group_id.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.unique_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.unique_group_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User: As provided by BOX (for future use)

box_boxoptions_binaryretransmission_boxbinary_v1_0.user = {}

-- Size: User
box_boxoptions_binaryretransmission_boxbinary_v1_0.user.size = 16

-- Parse: User
box_boxoptions_binaryretransmission_boxbinary_v1_0.user.parse = TvbRange.string

-- Display: User
box_boxoptions_binaryretransmission_boxbinary_v1_0.user.display = function(value)
  return "User: "..value
end

-- Dissect: User
box_boxoptions_binaryretransmission_boxbinary_v1_0.user.dissect = function(buffer, offset, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.user.size
  local range = buffer(offset, length)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.user.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.user.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.user, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Time

box_boxoptions_binaryretransmission_boxbinary_v1_0.message_time = {}

-- Translate: Message Time
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_time.translate = function(time_offset_from_reference_time, stored_reference_timestamp)
  return UInt64.new(stored_reference_timestamp) + time_offset_from_reference_time
end

-- Display: Message Time
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_time.display = function(time_offset_from_reference_time, stored_reference_timestamp)
  local nanoseconds = UInt64.new(stored_reference_timestamp) + time_offset_from_reference_time
  local seconds = (nanoseconds / 1000000000):tonumber()
  local fraction = (nanoseconds % 1000000000):tonumber()

  local format = box_boxoptions_binaryretransmission_boxbinary_v1_0.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Message Time: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Message Time
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_time.composite = function(buffer, offset, stored_reference_timestamp, packet, parent)
  local length = box_boxoptions_binaryretransmission_boxbinary_v1_0.time_offset_from_reference_time.size
  local range = buffer(offset, length)
  local time_offset_from_reference_time = range:le_uint()
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_time.translate(time_offset_from_reference_time, stored_reference_timestamp)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_time.display(time_offset_from_reference_time, stored_reference_timestamp, packet)
  parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.message_time, range, value, display)

  box_boxoptions_binaryretransmission_boxbinary_v1_0.reference_timestamp.generated(stored_reference_timestamp, range, packet, parent)

  display = box_boxoptions_binaryretransmission_boxbinary_v1_0.time_offset_from_reference_time.display(time_offset_from_reference_time)
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.time_offset_from_reference_time, range, time_offset_from_reference_time, display)

  return offset + length, value
end

-- Dissect: Message Time
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_time.dissect = function(buffer, offset, packet, parent)
  if box_boxoptions_binaryretransmission_boxbinary_v1_0.timestamp_format ~= 0 then
    local stored_reference_timestamp = box_boxoptions_binaryretransmission_boxbinary_v1_0.reference_timestamp.current

    if stored_reference_timestamp ~= nil then
      return box_boxoptions_binaryretransmission_boxbinary_v1_0.message_time.composite(buffer, offset, stored_reference_timestamp, packet, parent)
    end
  end

  return box_boxoptions_binaryretransmission_boxbinary_v1_0.time_offset_from_reference_time.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Box BoxOptions BinaryRetransmission BoxBinary 1.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- Group Trading Eligibility: Group Trading Eligibility, Bit 0 first

box_boxoptions_binaryretransmission_boxbinary_v1_0.group_trading_eligibility = {}

-- Size: Group Trading Eligibility
box_boxoptions_binaryretransmission_boxbinary_v1_0.group_trading_eligibility.size = 1

-- Parse: Group Trading Eligibility
box_boxoptions_binaryretransmission_boxbinary_v1_0.group_trading_eligibility.parse = TvbRange.le_uint

-- Display: Group Trading Eligibility
box_boxoptions_binaryretransmission_boxbinary_v1_0.group_trading_eligibility.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Rth flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Rth"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Group Trading Eligibility
box_boxoptions_binaryretransmission_boxbinary_v1_0.group_trading_eligibility.bits = function(range, value, packet, parent)

  -- Rth: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.rth, range, value)

  -- Reserved 7: 7 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.reserved_7, range, value)
end

-- Dissect: Group Trading Eligibility
box_boxoptions_binaryretransmission_boxbinary_v1_0.group_trading_eligibility.dissect = function(buffer, offset, packet, parent)
  local size = box_boxoptions_binaryretransmission_boxbinary_v1_0.group_trading_eligibility.size
  local range = buffer(offset, size)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.group_trading_eligibility.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.group_trading_eligibility.display(range, value, packet, parent)
  local element = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.group_trading_eligibility, range, display)

  if show.structs then
    box_boxoptions_binaryretransmission_boxbinary_v1_0.group_trading_eligibility.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Trading Status Message: The trading status of Options on a given Underlying.

box_boxoptions_binaryretransmission_boxbinary_v1_0.trading_status_message = {}

-- Size: Trading Status Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.trading_status_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.group.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.unique_group_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.underlying_symbol.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.status.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_type.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.group_trading_eligibility.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.current_trading_session.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_6.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.scheduled_opening_time.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width_type.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.size

-- Display: Trading Status Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Group: X(2)
  index, group = box_boxoptions_binaryretransmission_boxbinary_v1_0.group.dissect(buffer, index, packet, parent)

  -- Unique Group Id: B(2)
  index, unique_group_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.unique_group_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: X(10)
  index, underlying_symbol = box_boxoptions_binaryretransmission_boxbinary_v1_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Status: B(1)
  index, status = box_boxoptions_binaryretransmission_boxbinary_v1_0.status.dissect(buffer, index, packet, parent)

  -- Opening Type: B(1)
  index, opening_type = box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_type.dissect(buffer, index, packet, parent)

  -- Group Trading Eligibility: Struct of 2 fields
  index, group_trading_eligibility = box_boxoptions_binaryretransmission_boxbinary_v1_0.group_trading_eligibility.dissect(buffer, index, packet, parent)

  -- Current Trading Session: B(1)
  index, current_trading_session = box_boxoptions_binaryretransmission_boxbinary_v1_0.current_trading_session.dissect(buffer, index, packet, parent)

  -- Filler 6: F(6)
  if show.padding then
    index, filler_6 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_6.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_6.size
  end

  -- Scheduled Opening Time: B(8)
  index, scheduled_opening_time = box_boxoptions_binaryretransmission_boxbinary_v1_0.scheduled_opening_time.dissect(buffer, index, packet, parent)

  -- Quoting Width: P(2,2)
  index, quoting_width = box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width.dissect(buffer, index, packet, parent)

  -- Quoting Width Type: B(1)
  index, quoting_width_type = box_boxoptions_binaryretransmission_boxbinary_v1_0.quoting_width_type.dissect(buffer, index, packet, parent)

  -- Filler 5: F(5)
  if show.padding then
    index, filler_5 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.size
  end

  return index
end

-- Dissect: Trading Status Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.trading_status_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Order Exposition Message: Complex Order Exposition

box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_exposition_message = {}

-- Size: Complex Order Exposition Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_exposition_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id_or_order_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.type.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_status.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.side.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_9.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.firm_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.end_time.size

-- Display: Complex Order Exposition Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_exposition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Order Exposition Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_exposition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Auction Id Or Order Id: B(4)
  index, auction_id_or_order_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id_or_order_id.dissect(buffer, index, packet, parent)

  -- Type: B(1)
  index, type = box_boxoptions_binaryretransmission_boxbinary_v1_0.type.dissect(buffer, index, packet, parent)

  -- Auction Status: B(1)
  index, auction_status = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_status.dissect(buffer, index, packet, parent)

  -- Filler 5: F(5)
  if show.padding then
    index, filler_5 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.size
  end

  -- Side: B(1)
  index, side = box_boxoptions_binaryretransmission_boxbinary_v1_0.side.dissect(buffer, index, packet, parent)

  -- Price Long: SP(8,4)
  index, price_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.dissect(buffer, index, packet, parent)

  -- Size Long: B(4)
  index, size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.dissect(buffer, index, packet, parent)

  -- Customer Indicator: B(1)
  index, customer_indicator = box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.dissect(buffer, index, packet, parent)

  -- Filler 9: F(9)
  if show.padding then
    index, filler_9 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_9.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_9.size
  end

  -- Firm Id: B(2)
  index, firm_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.firm_id.dissect(buffer, index, packet, parent)

  -- End Time: B(8)
  index, end_time = box_boxoptions_binaryretransmission_boxbinary_v1_0.end_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Order Exposition Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_exposition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_order_exposition_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_exposition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_exposition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_exposition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Order Auction Message: Complex Order Auction

box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_auction_message = {}

-- Size: Complex Order Auction Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_auction_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id_or_order_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.type.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_status.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.side.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_9.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.firm_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.end_time.size

-- Display: Complex Order Auction Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_auction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Order Auction Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_auction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Auction Id Or Order Id: B(4)
  index, auction_id_or_order_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id_or_order_id.dissect(buffer, index, packet, parent)

  -- Type: B(1)
  index, type = box_boxoptions_binaryretransmission_boxbinary_v1_0.type.dissect(buffer, index, packet, parent)

  -- Auction Status: B(1)
  index, auction_status = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_status.dissect(buffer, index, packet, parent)

  -- Filler 5: F(5)
  if show.padding then
    index, filler_5 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.size
  end

  -- Side: B(1)
  index, side = box_boxoptions_binaryretransmission_boxbinary_v1_0.side.dissect(buffer, index, packet, parent)

  -- Price Long: SP(8,4)
  index, price_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.dissect(buffer, index, packet, parent)

  -- Size Long: B(4)
  index, size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.dissect(buffer, index, packet, parent)

  -- Customer Indicator: B(1)
  index, customer_indicator = box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.dissect(buffer, index, packet, parent)

  -- Filler 9: F(9)
  if show.padding then
    index, filler_9 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_9.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_9.size
  end

  -- Firm Id: B(2)
  index, firm_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.firm_id.dissect(buffer, index, packet, parent)

  -- End Time: B(8)
  index, end_time = box_boxoptions_binaryretransmission_boxbinary_v1_0.end_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Order Auction Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_auction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_order_auction_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_auction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_auction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_auction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Option Exposition Message: Option Exposition

box_boxoptions_binaryretransmission_boxbinary_v1_0.option_exposition_message = {}

-- Size: Option Exposition Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_exposition_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id_or_order_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.type.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_status.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.side.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_9.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.firm_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.end_time.size

-- Display: Option Exposition Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_exposition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option Exposition Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_exposition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Auction Id Or Order Id: B(4)
  index, auction_id_or_order_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id_or_order_id.dissect(buffer, index, packet, parent)

  -- Type: B(1)
  index, type = box_boxoptions_binaryretransmission_boxbinary_v1_0.type.dissect(buffer, index, packet, parent)

  -- Auction Status: B(1)
  index, auction_status = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_status.dissect(buffer, index, packet, parent)

  -- Filler 5: F(5)
  if show.padding then
    index, filler_5 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.size
  end

  -- Side: B(1)
  index, side = box_boxoptions_binaryretransmission_boxbinary_v1_0.side.dissect(buffer, index, packet, parent)

  -- Price Long: SP(8,4)
  index, price_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.dissect(buffer, index, packet, parent)

  -- Size Long: B(4)
  index, size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.dissect(buffer, index, packet, parent)

  -- Customer Indicator: B(1)
  index, customer_indicator = box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.dissect(buffer, index, packet, parent)

  -- Filler 9: F(9)
  if show.padding then
    index, filler_9 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_9.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_9.size
  end

  -- Firm Id: B(2)
  index, firm_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.firm_id.dissect(buffer, index, packet, parent)

  -- End Time: B(8)
  index, end_time = box_boxoptions_binaryretransmission_boxbinary_v1_0.end_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Option Exposition Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_exposition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_exposition_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_exposition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_exposition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.option_exposition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Option Auction Message: Option Auction

box_boxoptions_binaryretransmission_boxbinary_v1_0.option_auction_message = {}

-- Size: Option Auction Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_auction_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id_or_order_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.type.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_status.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.side.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_9.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.firm_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.end_time.size

-- Display: Option Auction Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_auction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option Auction Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_auction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Auction Id Or Order Id: B(4)
  index, auction_id_or_order_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id_or_order_id.dissect(buffer, index, packet, parent)

  -- Type: B(1)
  index, type = box_boxoptions_binaryretransmission_boxbinary_v1_0.type.dissect(buffer, index, packet, parent)

  -- Auction Status: B(1)
  index, auction_status = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_status.dissect(buffer, index, packet, parent)

  -- Filler 5: F(5)
  if show.padding then
    index, filler_5 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.size
  end

  -- Side: B(1)
  index, side = box_boxoptions_binaryretransmission_boxbinary_v1_0.side.dissect(buffer, index, packet, parent)

  -- Price Long: SP(8,4)
  index, price_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.dissect(buffer, index, packet, parent)

  -- Size Long: B(4)
  index, size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.dissect(buffer, index, packet, parent)

  -- Customer Indicator: B(1)
  index, customer_indicator = box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.dissect(buffer, index, packet, parent)

  -- Filler 9: F(9)
  if show.padding then
    index, filler_9 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_9.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_9.size
  end

  -- Firm Id: B(2)
  index, firm_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.firm_id.dissect(buffer, index, packet, parent)

  -- End Time: B(8)
  index, end_time = box_boxoptions_binaryretransmission_boxbinary_v1_0.end_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Option Auction Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_auction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_auction_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_auction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_auction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.option_auction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Order Trade Cancel Message: Complex Order Trade Cancel

box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_trade_cancel_message = {}

-- Size: Complex Order Trade Cancel Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_trade_cancel_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_number.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_price.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_volume.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_indicator_opra_code.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.match_number.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_12.size

-- Display: Complex Order Trade Cancel Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_trade_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Order Trade Cancel Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_trade_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Trade Number: B(4)
  index, trade_number = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_number.dissect(buffer, index, packet, parent)

  -- Trade Price: SP(8,4)
  index, trade_price = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: B(4)
  index, trade_volume = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_volume.dissect(buffer, index, packet, parent)

  -- Trade Indicator Opra Code: X(1)
  index, trade_indicator_opra_code = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_indicator_opra_code.dissect(buffer, index, packet, parent)

  -- Customer Indicator: B(1)
  index, customer_indicator = box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.dissect(buffer, index, packet, parent)

  -- Filler 2: F(2)
  if show.padding then
    index, filler_2 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size
  end

  -- Match Number: X(8)
  index, match_number = box_boxoptions_binaryretransmission_boxbinary_v1_0.match_number.dissect(buffer, index, packet, parent)

  -- Auction Id: B(4)
  index, auction_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id.dissect(buffer, index, packet, parent)

  -- Filler 12: F(12)
  if show.padding then
    index, filler_12 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_12.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_12.size
  end

  return index
end

-- Dissect: Complex Order Trade Cancel Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_trade_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_order_trade_cancel_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_trade_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_trade_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_trade_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Order Trade Message: Complex Order Trade

box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_trade_message = {}

-- Size: Complex Order Trade Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_trade_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_number.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_price.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_volume.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_indicator_opra_code.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.match_number.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_12.size

-- Display: Complex Order Trade Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Order Trade Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Trade Number: B(4)
  index, trade_number = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_number.dissect(buffer, index, packet, parent)

  -- Trade Price: SP(8,4)
  index, trade_price = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: B(4)
  index, trade_volume = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_volume.dissect(buffer, index, packet, parent)

  -- Trade Indicator Opra Code: X(1)
  index, trade_indicator_opra_code = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_indicator_opra_code.dissect(buffer, index, packet, parent)

  -- Customer Indicator: B(1)
  index, customer_indicator = box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.dissect(buffer, index, packet, parent)

  -- Filler 2: F(2)
  if show.padding then
    index, filler_2 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size
  end

  -- Match Number: X(8)
  index, match_number = box_boxoptions_binaryretransmission_boxbinary_v1_0.match_number.dissect(buffer, index, packet, parent)

  -- Auction Id: B(4)
  index, auction_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id.dissect(buffer, index, packet, parent)

  -- Filler 12: F(12)
  if show.padding then
    index, filler_12 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_12.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_12.size
  end

  return index
end

-- Dissect: Complex Order Trade Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_order_trade_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Option Trade Cancel Message: Option Trade Cancel

box_boxoptions_binaryretransmission_boxbinary_v1_0.option_trade_cancel_message = {}

-- Size: Option Trade Cancel Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_trade_cancel_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_number.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_price.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_volume.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_indicator_opra_code.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.match_number.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_12.size

-- Display: Option Trade Cancel Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_trade_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option Trade Cancel Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_trade_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Trade Number: B(4)
  index, trade_number = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_number.dissect(buffer, index, packet, parent)

  -- Trade Price: SP(8,4)
  index, trade_price = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: B(4)
  index, trade_volume = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_volume.dissect(buffer, index, packet, parent)

  -- Trade Indicator Opra Code: X(1)
  index, trade_indicator_opra_code = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_indicator_opra_code.dissect(buffer, index, packet, parent)

  -- Customer Indicator: B(1)
  index, customer_indicator = box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.dissect(buffer, index, packet, parent)

  -- Filler 2: F(2)
  if show.padding then
    index, filler_2 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size
  end

  -- Match Number: X(8)
  index, match_number = box_boxoptions_binaryretransmission_boxbinary_v1_0.match_number.dissect(buffer, index, packet, parent)

  -- Auction Id: B(4)
  index, auction_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id.dissect(buffer, index, packet, parent)

  -- Filler 12: F(12)
  if show.padding then
    index, filler_12 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_12.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_12.size
  end

  return index
end

-- Dissect: Option Trade Cancel Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_trade_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_trade_cancel_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_trade_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_trade_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.option_trade_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Option Trade Message: Option Trade

box_boxoptions_binaryretransmission_boxbinary_v1_0.option_trade_message = {}

-- Size: Option Trade Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_trade_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_number.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_price.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_volume.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_indicator_opra_code.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.match_number.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_12.size

-- Display: Option Trade Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option Trade Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Trade Number: B(4)
  index, trade_number = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_number.dissect(buffer, index, packet, parent)

  -- Trade Price: SP(8,4)
  index, trade_price = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: B(4)
  index, trade_volume = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_volume.dissect(buffer, index, packet, parent)

  -- Trade Indicator Opra Code: X(1)
  index, trade_indicator_opra_code = box_boxoptions_binaryretransmission_boxbinary_v1_0.trade_indicator_opra_code.dissect(buffer, index, packet, parent)

  -- Customer Indicator: B(1)
  index, customer_indicator = box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_indicator.dissect(buffer, index, packet, parent)

  -- Filler 2: F(2)
  if show.padding then
    index, filler_2 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size
  end

  -- Match Number: X(8)
  index, match_number = box_boxoptions_binaryretransmission_boxbinary_v1_0.match_number.dissect(buffer, index, packet, parent)

  -- Auction Id: B(4)
  index, auction_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.auction_id.dissect(buffer, index, packet, parent)

  -- Filler 12: F(12)
  if show.padding then
    index, filler_12 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_12.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_12.size
  end

  return index
end

-- Dissect: Option Trade Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_trade_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.option_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Option Request For Quote Message: This message is sent out to Data Recipients to request a quote
-- on a given Product ID.

box_boxoptions_binaryretransmission_boxbinary_v1_0.option_request_for_quote_message = {}

-- Size: Option Request For Quote Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_request_for_quote_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.size

-- Display: Option Request For Quote Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_request_for_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option Request For Quote Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_request_for_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Size Long: B(4)
  index, size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Option Request For Quote Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_request_for_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_request_for_quote_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_request_for_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_request_for_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.option_request_for_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Indicator Bitfield: Quote Indicator Bitfield, Bit 0 first

box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield = {}

-- Size: Quote Indicator Bitfield
box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.size = 1

-- Parse: Quote Indicator Bitfield
box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.parse = TvbRange.le_uint

-- Display: Quote Indicator Bitfield
box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Bid Price Changed flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Bid Price Changed"
  end
  -- Is Bid Size Changed flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Bid Size Changed"
  end
  -- Is Ask Price Changed flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Ask Price Changed"
  end
  -- Is Ask Size Changed flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Ask Size Changed"
  end
  -- Is Pc Presence At Bid Price flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Pc Presence At Bid Price"
  end
  -- Is Pc Presence At Ask Price flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Pc Presence At Ask Price"
  end
  -- Is Implied Bid On Top Of Book flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Implied Bid On Top Of Book"
  end
  -- Is Implied Ask On Top Of Book flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Implied Ask On Top Of Book"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Quote Indicator Bitfield
box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.bits = function(range, value, packet, parent)

  -- Bid Price Changed: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.bid_price_changed, range, value)

  -- Bid Size Changed: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.bid_size_changed, range, value)

  -- Ask Price Changed: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.ask_price_changed, range, value)

  -- Ask Size Changed: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.ask_size_changed, range, value)

  -- Pc Presence At Bid Price: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.pc_presence_at_bid_price, range, value)

  -- Pc Presence At Ask Price: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.pc_presence_at_ask_price, range, value)

  -- Implied Bid On Top Of Book: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.implied_bid_on_top_of_book, range, value)

  -- Implied Ask On Top Of Book: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.implied_ask_on_top_of_book, range, value)
end

-- Dissect: Quote Indicator Bitfield
box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.dissect = function(buffer, offset, packet, parent)
  local size = box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.size
  local range = buffer(offset, size)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.display(range, value, packet, parent)
  local element = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.quote_indicator_bitfield, range, display)

  if show.structs then
    box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Option 1 Sided Quote Short Message: Option 1-Sided Quote Short

box_boxoptions_binaryretransmission_boxbinary_v1_0.option_1_sided_quote_short_message = {}

-- Size: Option 1 Sided Quote Short Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_1_sided_quote_short_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.status.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_1.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.side.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.price_short.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.size_short.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_short.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_short.size

-- Display: Option 1 Sided Quote Short Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_1_sided_quote_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option 1 Sided Quote Short Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_1_sided_quote_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Status: B(1)
  index, status = box_boxoptions_binaryretransmission_boxbinary_v1_0.status.dissect(buffer, index, packet, parent)

  -- Quote Indicator Bitfield: Struct of 8 fields
  index, quote_indicator_bitfield = box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.dissect(buffer, index, packet, parent)

  -- Filler 1: F(1)
  if show.padding then
    index, filler_1 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_1.size
  end

  -- Side: B(1)
  index, side = box_boxoptions_binaryretransmission_boxbinary_v1_0.side.dissect(buffer, index, packet, parent)

  -- Price Short: P(2,2)
  index, price_short = box_boxoptions_binaryretransmission_boxbinary_v1_0.price_short.dissect(buffer, index, packet, parent)

  -- Size Short: B(2)
  index, size_short = box_boxoptions_binaryretransmission_boxbinary_v1_0.size_short.dissect(buffer, index, packet, parent)

  -- Customer Size Short: B(2)
  index, customer_size_short = box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_short.dissect(buffer, index, packet, parent)

  -- Number Of Orders Short: B(2)
  index, number_of_orders_short = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Option 1 Sided Quote Short Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_1_sided_quote_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_1_sided_quote_short_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_1_sided_quote_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_1_sided_quote_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.option_1_sided_quote_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex 1 Sided Quote Long Message: Complex 1-Sided Quote Long

box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_1_sided_quote_long_message = {}

-- Size: Complex 1 Sided Quote Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_1_sided_quote_long_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.status.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_1.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.side.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_4.size

-- Display: Complex 1 Sided Quote Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_1_sided_quote_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex 1 Sided Quote Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_1_sided_quote_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Status: B(1)
  index, status = box_boxoptions_binaryretransmission_boxbinary_v1_0.status.dissect(buffer, index, packet, parent)

  -- Quote Indicator Bitfield: Struct of 8 fields
  index, quote_indicator_bitfield = box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.dissect(buffer, index, packet, parent)

  -- Filler 1: F(1)
  if show.padding then
    index, filler_1 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_1.size
  end

  -- Side: B(1)
  index, side = box_boxoptions_binaryretransmission_boxbinary_v1_0.side.dissect(buffer, index, packet, parent)

  -- Price Long: SP(8,4)
  index, price_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.dissect(buffer, index, packet, parent)

  -- Size Long: B(4)
  index, size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.dissect(buffer, index, packet, parent)

  -- Customer Size Long: B(4)
  index, customer_size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_long.dissect(buffer, index, packet, parent)

  -- Number Of Orders Long: B(4)
  index, number_of_orders_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_long.dissect(buffer, index, packet, parent)

  -- Filler 4: F(4)
  if show.padding then
    index, filler_4 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_4.size
  end

  return index
end

-- Dissect: Complex 1 Sided Quote Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_1_sided_quote_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_1_sided_quote_long_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_1_sided_quote_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_1_sided_quote_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_1_sided_quote_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Option 1 Sided Quote Long Message: Option 1-Sided Quote Long

box_boxoptions_binaryretransmission_boxbinary_v1_0.option_1_sided_quote_long_message = {}

-- Size: Option 1 Sided Quote Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_1_sided_quote_long_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.status.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_1.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.side.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_4.size

-- Display: Option 1 Sided Quote Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_1_sided_quote_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option 1 Sided Quote Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_1_sided_quote_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Status: B(1)
  index, status = box_boxoptions_binaryretransmission_boxbinary_v1_0.status.dissect(buffer, index, packet, parent)

  -- Quote Indicator Bitfield: Struct of 8 fields
  index, quote_indicator_bitfield = box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.dissect(buffer, index, packet, parent)

  -- Filler 1: F(1)
  if show.padding then
    index, filler_1 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_1.size
  end

  -- Side: B(1)
  index, side = box_boxoptions_binaryretransmission_boxbinary_v1_0.side.dissect(buffer, index, packet, parent)

  -- Price Long: SP(8,4)
  index, price_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.price_long.dissect(buffer, index, packet, parent)

  -- Size Long: B(4)
  index, size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.size_long.dissect(buffer, index, packet, parent)

  -- Customer Size Long: B(4)
  index, customer_size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.customer_size_long.dissect(buffer, index, packet, parent)

  -- Number Of Orders Long: B(4)
  index, number_of_orders_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_orders_long.dissect(buffer, index, packet, parent)

  -- Filler 4: F(4)
  if show.padding then
    index, filler_4 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_4.size
  end

  return index
end

-- Dissect: Option 1 Sided Quote Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_1_sided_quote_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_1_sided_quote_long_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_1_sided_quote_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_1_sided_quote_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.option_1_sided_quote_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Option 2 Sided Quote Short Message: Option 2-Sided Quote - Short

box_boxoptions_binaryretransmission_boxbinary_v1_0.option_2_sided_quote_short_message = {}

-- Size: Option 2 Sided Quote Short Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_2_sided_quote_short_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.status.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_short.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_short.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_short.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_short.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_short.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_short.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_short.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_short.size

-- Display: Option 2 Sided Quote Short Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_2_sided_quote_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option 2 Sided Quote Short Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_2_sided_quote_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Status: B(1)
  index, status = box_boxoptions_binaryretransmission_boxbinary_v1_0.status.dissect(buffer, index, packet, parent)

  -- Quote Indicator Bitfield: Struct of 8 fields
  index, quote_indicator_bitfield = box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.dissect(buffer, index, packet, parent)

  -- Filler 2: F(2)
  if show.padding then
    index, filler_2 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size
  end

  -- Bid Price Short: P(2,2)
  index, bid_price_short = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_short.dissect(buffer, index, packet, parent)

  -- Bid Size Short: B(2)
  index, bid_size_short = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_short.dissect(buffer, index, packet, parent)

  -- Bid Public Customer Size Short: B(2)
  index, bid_public_customer_size_short = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_short.dissect(buffer, index, packet, parent)

  -- Number Of Bid Orders Short: B(2)
  index, number_of_bid_orders_short = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_short.dissect(buffer, index, packet, parent)

  -- Ask Price Short: P(2,2)
  index, ask_price_short = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_short.dissect(buffer, index, packet, parent)

  -- Ask Size Short: B(2)
  index, ask_size_short = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_short.dissect(buffer, index, packet, parent)

  -- Ask Public Customer Size Short: B(2)
  index, ask_public_customer_size_short = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_short.dissect(buffer, index, packet, parent)

  -- Number Of Ask Orders Short: B(2)
  index, number_of_ask_orders_short = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Option 2 Sided Quote Short Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_2_sided_quote_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_2_sided_quote_short_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_2_sided_quote_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_2_sided_quote_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.option_2_sided_quote_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex 2 Sided Quote Long Message: Complex 2-Sided Quote - Long

box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_2_sided_quote_long_message = {}

-- Size: Complex 2 Sided Quote Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_2_sided_quote_long_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.status.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_4.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.second_filler_4.size

-- Display: Complex 2 Sided Quote Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_2_sided_quote_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex 2 Sided Quote Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_2_sided_quote_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Status: B(1)
  index, status = box_boxoptions_binaryretransmission_boxbinary_v1_0.status.dissect(buffer, index, packet, parent)

  -- Quote Indicator Bitfield: Struct of 8 fields
  index, quote_indicator_bitfield = box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.dissect(buffer, index, packet, parent)

  -- Filler 2: F(2)
  if show.padding then
    index, filler_2 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size
  end

  -- Bid Price Long: SP(8,4)
  index, bid_price_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_long.dissect(buffer, index, packet, parent)

  -- Bid Size Long: B(4)
  index, bid_size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_long.dissect(buffer, index, packet, parent)

  -- Bid Public Customer Size Long: B(4)
  index, bid_public_customer_size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_long.dissect(buffer, index, packet, parent)

  -- Number Of Bid Orders Long: B(4)
  index, number_of_bid_orders_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_long.dissect(buffer, index, packet, parent)

  -- Filler 4: F(4)
  if show.padding then
    index, filler_4 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_4.size
  end

  -- Ask Price Long: SP(8,4)
  index, ask_price_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_long.dissect(buffer, index, packet, parent)

  -- Ask Size Long: B(4)
  index, ask_size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_long.dissect(buffer, index, packet, parent)

  -- Ask Public Customer Size Long: B(4)
  index, ask_public_customer_size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_long.dissect(buffer, index, packet, parent)

  -- Number Of Ask Orders Long: B(4)
  index, number_of_ask_orders_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_long.dissect(buffer, index, packet, parent)

  -- Second Filler 4: F(4)
  if show.padding then
    index, second_filler_4 = box_boxoptions_binaryretransmission_boxbinary_v1_0.second_filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.second_filler_4.size
  end

  return index
end

-- Dissect: Complex 2 Sided Quote Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_2_sided_quote_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_2_sided_quote_long_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_2_sided_quote_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_2_sided_quote_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_2_sided_quote_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Option 2 Sided Quote Long Message: Option 2-Sided Quote - Long

box_boxoptions_binaryretransmission_boxbinary_v1_0.option_2_sided_quote_long_message = {}

-- Size: Option 2 Sided Quote Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_2_sided_quote_long_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.status.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_4.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.second_filler_4.size

-- Display: Option 2 Sided Quote Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_2_sided_quote_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option 2 Sided Quote Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_2_sided_quote_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Status: B(1)
  index, status = box_boxoptions_binaryretransmission_boxbinary_v1_0.status.dissect(buffer, index, packet, parent)

  -- Quote Indicator Bitfield: Struct of 8 fields
  index, quote_indicator_bitfield = box_boxoptions_binaryretransmission_boxbinary_v1_0.quote_indicator_bitfield.dissect(buffer, index, packet, parent)

  -- Filler 2: F(2)
  if show.padding then
    index, filler_2 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size
  end

  -- Bid Price Long: SP(8,4)
  index, bid_price_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_long.dissect(buffer, index, packet, parent)

  -- Bid Size Long: B(4)
  index, bid_size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_long.dissect(buffer, index, packet, parent)

  -- Bid Public Customer Size Long: B(4)
  index, bid_public_customer_size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_public_customer_size_long.dissect(buffer, index, packet, parent)

  -- Number Of Bid Orders Long: B(4)
  index, number_of_bid_orders_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_long.dissect(buffer, index, packet, parent)

  -- Filler 4: F(4)
  if show.padding then
    index, filler_4 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_4.size
  end

  -- Ask Price Long: SP(8,4)
  index, ask_price_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_long.dissect(buffer, index, packet, parent)

  -- Ask Size Long: B(4)
  index, ask_size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_long.dissect(buffer, index, packet, parent)

  -- Ask Public Customer Size Long: B(4)
  index, ask_public_customer_size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_public_customer_size_long.dissect(buffer, index, packet, parent)

  -- Number Of Ask Orders Long: B(4)
  index, number_of_ask_orders_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_long.dissect(buffer, index, packet, parent)

  -- Second Filler 4: F(4)
  if show.padding then
    index, second_filler_4 = box_boxoptions_binaryretransmission_boxbinary_v1_0.second_filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.second_filler_4.size
  end

  return index
end

-- Dissect: Option 2 Sided Quote Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_2_sided_quote_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_2_sided_quote_long_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_2_sided_quote_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_2_sided_quote_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.option_2_sided_quote_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Level Bitfield: Market Level Bitfield, Bit 0 first

box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level_bitfield = {}

-- Size: Market Level Bitfield
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level_bitfield.size = 1

-- Parse: Market Level Bitfield
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level_bitfield.parse = TvbRange.le_uint

-- Display: Market Level Bitfield
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level_bitfield.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Bid Price Changed flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Bid Price Changed"
  end
  -- Is Bid Size Changed flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Bid Size Changed"
  end
  -- Is Ask Price Changed flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Ask Price Changed"
  end
  -- Is Ask Size Changed flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Ask Size Changed"
  end
  -- Is Pc Presence On Bid flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Pc Presence On Bid"
  end
  -- Is Pc Presence On Ask flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Pc Presence On Ask"
  end
  -- Is Implied On Bid Side flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Implied On Bid Side"
  end
  -- Is Implied On Ask Side flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Implied On Ask Side"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Market Level Bitfield
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level_bitfield.bits = function(range, value, packet, parent)

  -- Bid Price Changed: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.bid_price_changed, range, value)

  -- Bid Size Changed: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.bid_size_changed, range, value)

  -- Ask Price Changed: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.ask_price_changed, range, value)

  -- Ask Size Changed: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.ask_size_changed, range, value)

  -- Pc Presence On Bid: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.pc_presence_on_bid, range, value)

  -- Pc Presence On Ask: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.pc_presence_on_ask, range, value)

  -- Implied On Bid Side: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.implied_on_bid_side, range, value)

  -- Implied On Ask Side: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.implied_on_ask_side, range, value)
end

-- Dissect: Market Level Bitfield
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level_bitfield.dissect = function(buffer, offset, packet, parent)
  local size = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level_bitfield.size
  local range = buffer(offset, size)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level_bitfield.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level_bitfield.display(range, value, packet, parent)
  local element = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.market_level_bitfield, range, display)

  if show.structs then
    box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level_bitfield.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Market Depth Short Level

box_boxoptions_binaryretransmission_boxbinary_v1_0.market_depth_short_level = {}

-- Size: Market Depth Short Level
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_depth_short_level.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level_bitfield.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_short.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_short.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_short.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_short.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_short.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_short.size

-- Display: Market Depth Short Level
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_depth_short_level.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Depth Short Level
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_depth_short_level.fields = function(buffer, offset, packet, parent, market_depth_short_level_index)
  local index = offset

  -- Implicit Market Depth Short Level Index
  if market_depth_short_level_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.market_depth_short_level_index, market_depth_short_level_index)
    tree.set_generated(iteration)
  end

  -- Market Level: B(1)
  index, market_level = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level.dissect(buffer, index, packet, parent)

  -- Market Level Bitfield: Struct of 8 fields
  index, market_level_bitfield = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level_bitfield.dissect(buffer, index, packet, parent)

  -- Filler 2: F(2)
  if show.padding then
    index, filler_2 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size
  end

  -- Bid Price Short: P(2,2)
  index, bid_price_short = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_short.dissect(buffer, index, packet, parent)

  -- Bid Size Short: B(2)
  index, bid_size_short = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_short.dissect(buffer, index, packet, parent)

  -- Number Of Bid Orders Short: B(2)
  index, number_of_bid_orders_short = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_short.dissect(buffer, index, packet, parent)

  -- Ask Price Short: P(2,2)
  index, ask_price_short = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_short.dissect(buffer, index, packet, parent)

  -- Ask Size Short: B(2)
  index, ask_size_short = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_short.dissect(buffer, index, packet, parent)

  -- Number Of Ask Orders Short: B(2)
  index, number_of_ask_orders_short = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Depth Short Level
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_depth_short_level.dissect = function(buffer, offset, packet, parent, market_depth_short_level_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.market_depth_short_level, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_depth_short_level.fields(buffer, offset, packet, parent, market_depth_short_level_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_depth_short_level.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.market_depth_short_level.fields(buffer, offset, packet, parent, market_depth_short_level_index)
  end
end

-- ***********************************************************************
-- Option Market Depth Short Message: Market Depth (MD) Short message is applicable to Options only

box_boxoptions_binaryretransmission_boxbinary_v1_0.option_market_depth_short_message = {}

-- Calculate size of: Option Market Depth Short Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_market_depth_short_message.size = function(buffer, offset)
  local index = 0

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.status.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_levels.size

  -- Calculate field size from count
  local market_depth_short_level_count = buffer(offset + index - 1, 1):uint()
  index = index + market_depth_short_level_count * 16

  return index
end

-- Display: Option Market Depth Short Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_market_depth_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option Market Depth Short Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_market_depth_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Status: B(1)
  index, status = box_boxoptions_binaryretransmission_boxbinary_v1_0.status.dissect(buffer, index, packet, parent)

  -- Filler 2: F(2)
  if show.padding then
    index, filler_2 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size
  end

  -- Number Of Levels: B(1)
  index, number_of_levels = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_levels.dissect(buffer, index, packet, parent)

  -- Repeating: Market Depth Short Level
  for market_depth_short_level_index = 1, number_of_levels do
    index, market_depth_short_level = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_depth_short_level.dissect(buffer, index, packet, parent, market_depth_short_level_index)
  end

  return index
end

-- Dissect: Option Market Depth Short Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_market_depth_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_market_depth_short_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_market_depth_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_market_depth_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.option_market_depth_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Depth Long Level

box_boxoptions_binaryretransmission_boxbinary_v1_0.market_depth_long_level = {}

-- Size: Market Depth Long Level
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_depth_long_level.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level_bitfield.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_6.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_long.size

-- Display: Market Depth Long Level
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_depth_long_level.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Depth Long Level
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_depth_long_level.fields = function(buffer, offset, packet, parent, market_depth_long_level_index)
  local index = offset

  -- Implicit Market Depth Long Level Index
  if market_depth_long_level_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.market_depth_long_level_index, market_depth_long_level_index)
    tree.set_generated(iteration)
  end

  -- Market Level: B(1)
  index, market_level = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level.dissect(buffer, index, packet, parent)

  -- Market Level Bitfield: Struct of 8 fields
  index, market_level_bitfield = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_level_bitfield.dissect(buffer, index, packet, parent)

  -- Filler 6: F(6)
  if show.padding then
    index, filler_6 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_6.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_6.size
  end

  -- Bid Price Long: SP(8,4)
  index, bid_price_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_price_long.dissect(buffer, index, packet, parent)

  -- Bid Size Long: B(4)
  index, bid_size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_long.dissect(buffer, index, packet, parent)

  -- Number Of Bid Orders Long: B(4)
  index, number_of_bid_orders_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_bid_orders_long.dissect(buffer, index, packet, parent)

  -- Ask Price Long: SP(8,4)
  index, ask_price_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_price_long.dissect(buffer, index, packet, parent)

  -- Ask Size Long: B(4)
  index, ask_size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_long.dissect(buffer, index, packet, parent)

  -- Number Of Ask Orders Long: B(4)
  index, number_of_ask_orders_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_ask_orders_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Depth Long Level
box_boxoptions_binaryretransmission_boxbinary_v1_0.market_depth_long_level.dissect = function(buffer, offset, packet, parent, market_depth_long_level_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.market_depth_long_level, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_depth_long_level.fields(buffer, offset, packet, parent, market_depth_long_level_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_depth_long_level.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.market_depth_long_level.fields(buffer, offset, packet, parent, market_depth_long_level_index)
  end
end

-- ***********************************************************************
-- Complex Market Depth Long Message: Complex Market Depth Long

box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_market_depth_long_message = {}

-- Calculate size of: Complex Market Depth Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_market_depth_long_message.size = function(buffer, offset)
  local index = 0

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.status.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_levels.size

  -- Calculate field size from count
  local market_depth_long_level_count = buffer(offset + index - 1, 1):uint()
  index = index + market_depth_long_level_count * 40

  return index
end

-- Display: Complex Market Depth Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_market_depth_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Market Depth Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_market_depth_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Status: B(1)
  index, status = box_boxoptions_binaryretransmission_boxbinary_v1_0.status.dissect(buffer, index, packet, parent)

  -- Filler 2: F(2)
  if show.padding then
    index, filler_2 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size
  end

  -- Number Of Levels: B(1)
  index, number_of_levels = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_levels.dissect(buffer, index, packet, parent)

  -- Repeating: Market Depth Long Level
  for market_depth_long_level_index = 1, number_of_levels do
    index, market_depth_long_level = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_depth_long_level.dissect(buffer, index, packet, parent, market_depth_long_level_index)
  end

  return index
end

-- Dissect: Complex Market Depth Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_market_depth_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_market_depth_long_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_market_depth_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_market_depth_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_market_depth_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Option Market Depth Long Message: Option Market Depth Long

box_boxoptions_binaryretransmission_boxbinary_v1_0.option_market_depth_long_message = {}

-- Calculate size of: Option Market Depth Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_market_depth_long_message.size = function(buffer, offset)
  local index = 0

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.status.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_levels.size

  -- Calculate field size from count
  local market_depth_long_level_count = buffer(offset + index - 1, 1):uint()
  index = index + market_depth_long_level_count * 40

  return index
end

-- Display: Option Market Depth Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_market_depth_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option Market Depth Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_market_depth_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Status: B(1)
  index, status = box_boxoptions_binaryretransmission_boxbinary_v1_0.status.dissect(buffer, index, packet, parent)

  -- Filler 2: F(2)
  if show.padding then
    index, filler_2 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size
  end

  -- Number Of Levels: B(1)
  index, number_of_levels = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_levels.dissect(buffer, index, packet, parent)

  -- Repeating: Market Depth Long Level
  for market_depth_long_level_index = 1, number_of_levels do
    index, market_depth_long_level = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_depth_long_level.dissect(buffer, index, packet, parent, market_depth_long_level_index)
  end

  return index
end

-- Dissect: Option Market Depth Long Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_market_depth_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_market_depth_long_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_market_depth_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_market_depth_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.option_market_depth_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Opening Price Bit Field: Opening Price Bit field (58), Bit 0 first

box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price_bit_field = {}

-- Size: Opening Price Bit Field
box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price_bit_field.size = 1

-- Parse: Opening Price Bit Field
box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price_bit_field.parse = TvbRange.le_uint

-- Display: Opening Price Bit Field
box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price_bit_field.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Moo Orders On Bid Side flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Moo Orders On Bid Side"
  end
  -- Is Moo Orders On Ask Side flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Moo Orders On Ask Side"
  end
  -- Is Public Customer On Bid Side flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Public Customer On Bid Side"
  end
  -- Is Public Customer On Ask Side flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Public Customer On Ask Side"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Opening Price Bit Field
box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price_bit_field.bits = function(range, value, packet, parent)

  -- Moo Orders On Bid Side: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.moo_orders_on_bid_side, range, value)

  -- Moo Orders On Ask Side: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.moo_orders_on_ask_side, range, value)

  -- Public Customer On Bid Side: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.public_customer_on_bid_side, range, value)

  -- Public Customer On Ask Side: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.public_customer_on_ask_side, range, value)

  -- Reserved 4: 4 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.reserved_4, range, value)
end

-- Dissect: Opening Price Bit Field
box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price_bit_field.dissect = function(buffer, offset, packet, parent)
  local size = box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price_bit_field.size
  local range = buffer(offset, size)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price_bit_field.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price_bit_field.display(range, value, packet, parent)
  local element = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.opening_price_bit_field, range, display)

  if show.structs then
    box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price_bit_field.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Option Opening Price Message: This message is used to disseminate the Opening Price on an Option
-- instrument.

box_boxoptions_binaryretransmission_boxbinary_v1_0.option_opening_price_message = {}

-- Size: Option Opening Price Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_opening_price_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.status.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price_bit_field.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.public_customer_bid_size.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.market_on_opening_bid_size.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.total_number_of_bid_orders.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_long.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.public_customer_ask_size.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.market_on_opening_ask_size.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.total_number_of_ask_orders.size

-- Display: Option Opening Price Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_opening_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option Opening Price Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_opening_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Status: B(1)
  index, status = box_boxoptions_binaryretransmission_boxbinary_v1_0.status.dissect(buffer, index, packet, parent)

  -- Opening Price Bit Field: Struct of 5 fields
  index, opening_price_bit_field = box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price_bit_field.dissect(buffer, index, packet, parent)

  -- Filler 2: F(2)
  if show.padding then
    index, filler_2 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_2.size
  end

  -- Opening Price: SP(8,4)
  index, opening_price = box_boxoptions_binaryretransmission_boxbinary_v1_0.opening_price.dissect(buffer, index, packet, parent)

  -- Bid Size Long: B(4)
  index, bid_size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.bid_size_long.dissect(buffer, index, packet, parent)

  -- Public Customer Bid Size: B(4)
  index, public_customer_bid_size = box_boxoptions_binaryretransmission_boxbinary_v1_0.public_customer_bid_size.dissect(buffer, index, packet, parent)

  -- Market On Opening Bid Size: B(4)
  index, market_on_opening_bid_size = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_on_opening_bid_size.dissect(buffer, index, packet, parent)

  -- Total Number Of Bid Orders: B(4)
  index, total_number_of_bid_orders = box_boxoptions_binaryretransmission_boxbinary_v1_0.total_number_of_bid_orders.dissect(buffer, index, packet, parent)

  -- Ask Size Long: B(4)
  index, ask_size_long = box_boxoptions_binaryretransmission_boxbinary_v1_0.ask_size_long.dissect(buffer, index, packet, parent)

  -- Public Customer Ask Size: B(4)
  index, public_customer_ask_size = box_boxoptions_binaryretransmission_boxbinary_v1_0.public_customer_ask_size.dissect(buffer, index, packet, parent)

  -- Market On Opening Ask Size: B(4)
  index, market_on_opening_ask_size = box_boxoptions_binaryretransmission_boxbinary_v1_0.market_on_opening_ask_size.dissect(buffer, index, packet, parent)

  -- Total Number Of Ask Orders: B(4)
  index, total_number_of_ask_orders = box_boxoptions_binaryretransmission_boxbinary_v1_0.total_number_of_ask_orders.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Option Opening Price Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.option_opening_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_opening_price_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_opening_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_opening_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.option_opening_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg

box_boxoptions_binaryretransmission_boxbinary_v1_0.leg = {}

-- Size: Leg
box_boxoptions_binaryretransmission_boxbinary_v1_0.leg.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.leg_product_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.leg_ratio.size

-- Display: Leg
box_boxoptions_binaryretransmission_boxbinary_v1_0.leg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Leg
box_boxoptions_binaryretransmission_boxbinary_v1_0.leg.fields = function(buffer, offset, packet, parent, leg_index)
  local index = offset

  -- Implicit Leg Index
  if leg_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.leg_index, leg_index)
    tree.set_generated(iteration)
  end

  -- Leg Product Id: B(4)
  index, leg_product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.leg_product_id.dissect(buffer, index, packet, parent)

  -- Leg Ratio: SB(4)
  index, leg_ratio = box_boxoptions_binaryretransmission_boxbinary_v1_0.leg_ratio.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Leg
box_boxoptions_binaryretransmission_boxbinary_v1_0.leg.dissect = function(buffer, offset, packet, parent, leg_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.leg, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.leg.fields(buffer, offset, packet, parent, leg_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.leg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.leg.fields(buffer, offset, packet, parent, leg_index)
  end
end

-- ***********************************************************************
-- Complex Flex Instrument Message: Complex Instrument with FLEX Legs

box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_flex_instrument_message = {}

-- Calculate size of: Complex Flex Instrument Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_flex_instrument_message.size = function(buffer, offset)
  local index = 0

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.group.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.instrument_id.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_instrument_symbol.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.minimum_price_limit.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.maximum_price_limit.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.tick_increment_indicator.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_legs.size

  -- Calculate field size from count
  local leg_count = buffer(offset + index - 1, 1):uint()
  index = index + leg_count * 8

  return index
end

-- Display: Complex Flex Instrument Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_flex_instrument_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Flex Instrument Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_flex_instrument_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Group: X(2)
  index, group = box_boxoptions_binaryretransmission_boxbinary_v1_0.group.dissect(buffer, index, packet, parent)

  -- Instrument Id: X(4)
  index, instrument_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Complex Instrument Symbol: X(30)
  index, complex_instrument_symbol = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_instrument_symbol.dissect(buffer, index, packet, parent)

  -- Minimum Price Limit: SP(8,4)
  index, minimum_price_limit = box_boxoptions_binaryretransmission_boxbinary_v1_0.minimum_price_limit.dissect(buffer, index, packet, parent)

  -- Maximum Price Limit: SP(8,4)
  index, maximum_price_limit = box_boxoptions_binaryretransmission_boxbinary_v1_0.maximum_price_limit.dissect(buffer, index, packet, parent)

  -- Tick Increment Indicator: X(2)
  index, tick_increment_indicator = box_boxoptions_binaryretransmission_boxbinary_v1_0.tick_increment_indicator.dissect(buffer, index, packet, parent)

  -- Filler 5: F(5)
  if show.padding then
    index, filler_5 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.size
  end

  -- Number Of Legs: B(1)
  index, number_of_legs = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Leg
  for leg_index = 1, number_of_legs do
    index, leg = box_boxoptions_binaryretransmission_boxbinary_v1_0.leg.dissect(buffer, index, packet, parent, leg_index)
  end

  return index
end

-- Dissect: Complex Flex Instrument Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_flex_instrument_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_flex_instrument_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_flex_instrument_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_flex_instrument_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_flex_instrument_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Non Flex Instrument Message: Complex Instrument with Non-FLEX Legs

box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_non_flex_instrument_message = {}

-- Calculate size of: Complex Non Flex Instrument Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_non_flex_instrument_message.size = function(buffer, offset)
  local index = 0

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.group.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.instrument_id.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_instrument_symbol.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.minimum_price_limit.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.maximum_price_limit.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.tick_increment_indicator.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_legs.size

  -- Calculate field size from count
  local leg_count = buffer(offset + index - 1, 1):uint()
  index = index + leg_count * 8

  return index
end

-- Display: Complex Non Flex Instrument Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_non_flex_instrument_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Non Flex Instrument Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_non_flex_instrument_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Group: X(2)
  index, group = box_boxoptions_binaryretransmission_boxbinary_v1_0.group.dissect(buffer, index, packet, parent)

  -- Instrument Id: X(4)
  index, instrument_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Complex Instrument Symbol: X(30)
  index, complex_instrument_symbol = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_instrument_symbol.dissect(buffer, index, packet, parent)

  -- Minimum Price Limit: SP(8,4)
  index, minimum_price_limit = box_boxoptions_binaryretransmission_boxbinary_v1_0.minimum_price_limit.dissect(buffer, index, packet, parent)

  -- Maximum Price Limit: SP(8,4)
  index, maximum_price_limit = box_boxoptions_binaryretransmission_boxbinary_v1_0.maximum_price_limit.dissect(buffer, index, packet, parent)

  -- Tick Increment Indicator: X(2)
  index, tick_increment_indicator = box_boxoptions_binaryretransmission_boxbinary_v1_0.tick_increment_indicator.dissect(buffer, index, packet, parent)

  -- Filler 5: F(5)
  if show.padding then
    index, filler_5 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_5.size
  end

  -- Number Of Legs: B(1)
  index, number_of_legs = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Leg
  for leg_index = 1, number_of_legs do
    index, leg = box_boxoptions_binaryretransmission_boxbinary_v1_0.leg.dissect(buffer, index, packet, parent, leg_index)
  end

  return index
end

-- Dissect: Complex Non Flex Instrument Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_non_flex_instrument_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_non_flex_instrument_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_non_flex_instrument_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_non_flex_instrument_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_non_flex_instrument_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Flex Option Instrument Message: FLEX Option Instrument

box_boxoptions_binaryretransmission_boxbinary_v1_0.flex_option_instrument_message = {}

-- Size: Flex Option Instrument Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.flex_option_instrument_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.unique_group_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.group.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.instrument_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.root_symbol.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_year.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_month.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_day.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.call_put_code.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.option_type.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.strike_price.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.underlying_symbol.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.tick_increment_indicator.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.posting_action.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_11.size

-- Display: Flex Option Instrument Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.flex_option_instrument_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Flex Option Instrument Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.flex_option_instrument_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Unique Group Id: B(2)
  index, unique_group_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.unique_group_id.dissect(buffer, index, packet, parent)

  -- Group: X(2)
  index, group = box_boxoptions_binaryretransmission_boxbinary_v1_0.group.dissect(buffer, index, packet, parent)

  -- Instrument Id: X(4)
  index, instrument_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Root Symbol: X(6)
  index, root_symbol = box_boxoptions_binaryretransmission_boxbinary_v1_0.root_symbol.dissect(buffer, index, packet, parent)

  -- Expiration Year: B(2)
  index, expiration_year = box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_year.dissect(buffer, index, packet, parent)

  -- Expiration Month: B(1)
  index, expiration_month = box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_month.dissect(buffer, index, packet, parent)

  -- Expiration Day: B(1)
  index, expiration_day = box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_day.dissect(buffer, index, packet, parent)

  -- Call Put Code: B(1)
  index, call_put_code = box_boxoptions_binaryretransmission_boxbinary_v1_0.call_put_code.dissect(buffer, index, packet, parent)

  -- Option Type: B(1)
  index, option_type = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_type.dissect(buffer, index, packet, parent)

  -- Strike Price: SP(8,4)
  index, strike_price = box_boxoptions_binaryretransmission_boxbinary_v1_0.strike_price.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: X(10)
  index, underlying_symbol = box_boxoptions_binaryretransmission_boxbinary_v1_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Tick Increment Indicator: X(2)
  index, tick_increment_indicator = box_boxoptions_binaryretransmission_boxbinary_v1_0.tick_increment_indicator.dissect(buffer, index, packet, parent)

  -- Posting Action: B(1)
  index, posting_action = box_boxoptions_binaryretransmission_boxbinary_v1_0.posting_action.dissect(buffer, index, packet, parent)

  -- Filler 11: F(11)
  if show.padding then
    index, filler_11 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_11.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_11.size
  end

  return index
end

-- Dissect: Flex Option Instrument Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.flex_option_instrument_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.flex_option_instrument_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.flex_option_instrument_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.flex_option_instrument_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.flex_option_instrument_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Non Flex Option Instrument Message: Non-FLEX Option Instrument

box_boxoptions_binaryretransmission_boxbinary_v1_0.non_flex_option_instrument_message = {}

-- Size: Non Flex Option Instrument Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.non_flex_option_instrument_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.unique_group_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.group.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.instrument_id.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.root_symbol.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_year.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_month.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_day.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.call_put_code.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.option_type.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.strike_price.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.underlying_symbol.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.tick_increment_indicator.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.posting_action.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_11.size

-- Display: Non Flex Option Instrument Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.non_flex_option_instrument_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Non Flex Option Instrument Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.non_flex_option_instrument_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Id: B(4)
  index, product_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.product_id.dissect(buffer, index, packet, parent)

  -- Unique Group Id: B(2)
  index, unique_group_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.unique_group_id.dissect(buffer, index, packet, parent)

  -- Group: X(2)
  index, group = box_boxoptions_binaryretransmission_boxbinary_v1_0.group.dissect(buffer, index, packet, parent)

  -- Instrument Id: X(4)
  index, instrument_id = box_boxoptions_binaryretransmission_boxbinary_v1_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Root Symbol: X(6)
  index, root_symbol = box_boxoptions_binaryretransmission_boxbinary_v1_0.root_symbol.dissect(buffer, index, packet, parent)

  -- Expiration Year: B(2)
  index, expiration_year = box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_year.dissect(buffer, index, packet, parent)

  -- Expiration Month: B(1)
  index, expiration_month = box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_month.dissect(buffer, index, packet, parent)

  -- Expiration Day: B(1)
  index, expiration_day = box_boxoptions_binaryretransmission_boxbinary_v1_0.expiration_day.dissect(buffer, index, packet, parent)

  -- Call Put Code: B(1)
  index, call_put_code = box_boxoptions_binaryretransmission_boxbinary_v1_0.call_put_code.dissect(buffer, index, packet, parent)

  -- Option Type: B(1)
  index, option_type = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_type.dissect(buffer, index, packet, parent)

  -- Strike Price: SP(8,4)
  index, strike_price = box_boxoptions_binaryretransmission_boxbinary_v1_0.strike_price.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: X(10)
  index, underlying_symbol = box_boxoptions_binaryretransmission_boxbinary_v1_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Tick Increment Indicator: X(2)
  index, tick_increment_indicator = box_boxoptions_binaryretransmission_boxbinary_v1_0.tick_increment_indicator.dissect(buffer, index, packet, parent)

  -- Posting Action: B(1)
  index, posting_action = box_boxoptions_binaryretransmission_boxbinary_v1_0.posting_action.dissect(buffer, index, packet, parent)

  -- Filler 11: F(11)
  if show.padding then
    index, filler_11 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_11.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_11.size
  end

  return index
end

-- Dissect: Non Flex Option Instrument Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.non_flex_option_instrument_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.non_flex_option_instrument_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.non_flex_option_instrument_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.non_flex_option_instrument_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.non_flex_option_instrument_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Error Message: This message will be sent to indicate an error.

box_boxoptions_binaryretransmission_boxbinary_v1_0.error_message = {}

-- Size: Error Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.error_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type_in_error.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.error_code.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_6.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.error_text.size

-- Display: Error Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.error_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Error Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.error_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type In Error: B(1)
  index, message_type_in_error = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type_in_error.dissect(buffer, index, packet, parent)

  -- Error Code: B(1)
  index, error_code = box_boxoptions_binaryretransmission_boxbinary_v1_0.error_code.dissect(buffer, index, packet, parent)

  -- Filler 6: F(6)
  if show.padding then
    index, filler_6 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_6.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_6.size
  end

  -- Error Text: X(80)
  index, error_text = box_boxoptions_binaryretransmission_boxbinary_v1_0.error_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Error Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.error_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.error_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.error_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.error_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.error_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Transmission Message: This message will be sent to indicate that the day's transmission is
-- complete.

box_boxoptions_binaryretransmission_boxbinary_v1_0.end_of_transmission_message = {}

-- Display: End Of Transmission Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.end_of_transmission_message.display = function(packet, parent, length)
  return "End Of Transmission Message"
end


-- Dissect: End Of Transmission Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.end_of_transmission_message.dissect = function(buffer, offset, packet, parent)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.end_of_transmission_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat Message: The Heartbeat message is sent out if no messages are sent by BOX for more than
-- one second after the broadcast has started.

box_boxoptions_binaryretransmission_boxbinary_v1_0.heartbeat_message = {}

-- Size: Heartbeat Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.heartbeat_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.time.size

-- Display: Heartbeat Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.heartbeat_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.heartbeat_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: B(8)
  index, time = box_boxoptions_binaryretransmission_boxbinary_v1_0.time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.heartbeat_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.heartbeat_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.heartbeat_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.heartbeat_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Line

box_boxoptions_binaryretransmission_boxbinary_v1_0.line = {}

-- Size: Line
box_boxoptions_binaryretransmission_boxbinary_v1_0.line.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.line_name.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_7.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.last_message_sequence_number.size

-- Display: Line
box_boxoptions_binaryretransmission_boxbinary_v1_0.line.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Line
box_boxoptions_binaryretransmission_boxbinary_v1_0.line.fields = function(buffer, offset, packet, parent, line_index)
  local index = offset

  -- Implicit Line Index
  if line_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.line_index, line_index)
    tree.set_generated(iteration)
  end

  -- Line Name: X(1)
  index, line_name = box_boxoptions_binaryretransmission_boxbinary_v1_0.line_name.dissect(buffer, index, packet, parent)

  -- Filler 7: F(7)
  if show.padding then
    index, filler_7 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_7.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_7.size
  end

  -- Last Message Sequence Number: B(8)
  index, last_message_sequence_number = box_boxoptions_binaryretransmission_boxbinary_v1_0.last_message_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Line
box_boxoptions_binaryretransmission_boxbinary_v1_0.line.dissect = function(buffer, offset, packet, parent, line_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.line, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.line.fields(buffer, offset, packet, parent, line_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.line.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.line.fields(buffer, offset, packet, parent, line_index)
  end
end

-- ***********************************************************************
-- Retransmission Line Status Message: Indicates the last message number sent for each line of that
-- trading slice.

box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_line_status_message = {}

-- Calculate size of: Retransmission Line Status Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_line_status_message.size = function(buffer, offset)
  local index = 0

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_7.size

  index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_lines.size

  -- Calculate field size from count
  local line_count = buffer(offset + index - 1, 1):uint()
  index = index + line_count * 16

  return index
end

-- Display: Retransmission Line Status Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_line_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Line Status Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_line_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Filler 7: F(7)
  if show.padding then
    index, filler_7 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_7.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_7.size
  end

  -- Number Of Lines: B(1)
  index, number_of_lines = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_lines.dissect(buffer, index, packet, parent)

  -- Repeating: Line
  for line_index = 1, number_of_lines do
    index, line = box_boxoptions_binaryretransmission_boxbinary_v1_0.line.dissect(buffer, index, packet, parent, line_index)
  end

  return index
end

-- Dissect: Retransmission Line Status Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_line_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.retransmission_line_status_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_line_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_line_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_line_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Retransmission End Message: This message is to inform Data Recipients about the End of a
-- Retransmission.

box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_end_message = {}

-- Display: Retransmission End Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_end_message.display = function(packet, parent, length)
  return "Retransmission End Message"
end


-- Dissect: Retransmission End Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_end_message.dissect = function(buffer, offset, packet, parent)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_end_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Retransmission Begin Message: This message is to inform Data Recipients about the beginning of a
-- Retransmission.

box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_begin_message = {}

-- Display: Retransmission Begin Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_begin_message.display = function(packet, parent, length)
  return "Retransmission Begin Message"
end


-- Dissect: Retransmission Begin Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_begin_message.dissect = function(buffer, offset, packet, parent)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_begin_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Retransmission Request Message: This message is used by Data Recipient to request retransmission
-- of messages by Retransmission Request Types.

box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_request_message = {}

-- Size: Retransmission Request Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_request_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.line_name.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_7.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.start_message_sequence_number.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.end_message_sequence_number.size

-- Display: Retransmission Request Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Line Name: X(1)
  index, line_name = box_boxoptions_binaryretransmission_boxbinary_v1_0.line_name.dissect(buffer, index, packet, parent)

  -- Filler 7: F(7)
  if show.padding then
    index, filler_7 = box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_7.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.filler_7.size
  end

  -- Start Message Sequence Number: B(8)
  index, start_message_sequence_number = box_boxoptions_binaryretransmission_boxbinary_v1_0.start_message_sequence_number.dissect(buffer, index, packet, parent)

  -- End Message Sequence Number: B(8)
  index, end_message_sequence_number = box_boxoptions_binaryretransmission_boxbinary_v1_0.end_message_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.retransmission_request_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Logout Acknowledgement Message: This message acknowledges the successful logout of Data Recipient
-- from the TCP Retransmission Service.

box_boxoptions_binaryretransmission_boxbinary_v1_0.logout_acknowledgement_message = {}

-- Display: Logout Acknowledgement Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.logout_acknowledgement_message.display = function(packet, parent, length)
  return "Logout Acknowledgement Message"
end


-- Dissect: Logout Acknowledgement Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.logout_acknowledgement_message.dissect = function(buffer, offset, packet, parent)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.logout_acknowledgement_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Logout Message: This message is used by Data Recipients to logout from the TCP Retransmission
-- Service.

box_boxoptions_binaryretransmission_boxbinary_v1_0.logout_message = {}

-- Display: Logout Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.logout_message.display = function(packet, parent, length)
  return "Logout Message"
end


-- Dissect: Logout Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.logout_message.dissect = function(buffer, offset, packet, parent)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.logout_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Login Acknowledgement Message: On successful login, BOX returns an acknowledgement to the Data
-- Recipient.

box_boxoptions_binaryretransmission_boxbinary_v1_0.login_acknowledgement_message = {}

-- Display: Login Acknowledgement Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.login_acknowledgement_message.display = function(packet, parent, length)
  return "Login Acknowledgement Message"
end


-- Dissect: Login Acknowledgement Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.login_acknowledgement_message.dissect = function(buffer, offset, packet, parent)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.login_acknowledgement_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Login Message: This message is used by Data Recipients to login to the TCP Retransmission
-- Service.

box_boxoptions_binaryretransmission_boxbinary_v1_0.login_message = {}

-- Size: Login Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.login_message.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.user.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.password.size

-- Display: Login Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.login_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.login_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User: X(16)
  index, user = box_boxoptions_binaryretransmission_boxbinary_v1_0.user.dissect(buffer, index, packet, parent)

  -- Password: X(16)
  index, password = box_boxoptions_binaryretransmission_boxbinary_v1_0.password.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.login_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.login_message, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.login_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.login_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.login_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

box_boxoptions_binaryretransmission_boxbinary_v1_0.payload = {}

-- Dispatch: Payload
box_boxoptions_binaryretransmission_boxbinary_v1_0.payload.dispatch = {
  [1] = box_boxoptions_binaryretransmission_boxbinary_v1_0.login_message.dissect,
  [2] = box_boxoptions_binaryretransmission_boxbinary_v1_0.login_acknowledgement_message.dissect,
  [3] = box_boxoptions_binaryretransmission_boxbinary_v1_0.logout_message.dissect,
  [4] = box_boxoptions_binaryretransmission_boxbinary_v1_0.logout_acknowledgement_message.dissect,
  [5] = box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_request_message.dissect,
  [6] = box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_begin_message.dissect,
  [7] = box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_end_message.dissect,
  [8] = box_boxoptions_binaryretransmission_boxbinary_v1_0.retransmission_line_status_message.dissect,
  [9] = box_boxoptions_binaryretransmission_boxbinary_v1_0.heartbeat_message.dissect,
  [11] = box_boxoptions_binaryretransmission_boxbinary_v1_0.end_of_transmission_message.dissect,
  [12] = box_boxoptions_binaryretransmission_boxbinary_v1_0.error_message.dissect,
  [20] = box_boxoptions_binaryretransmission_boxbinary_v1_0.non_flex_option_instrument_message.dissect,
  [21] = box_boxoptions_binaryretransmission_boxbinary_v1_0.flex_option_instrument_message.dissect,
  [25] = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_non_flex_instrument_message.dissect,
  [26] = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_flex_instrument_message.dissect,
  [58] = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_opening_price_message.dissect,
  [30] = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_market_depth_long_message.dissect,
  [40] = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_market_depth_long_message.dissect,
  [32] = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_market_depth_short_message.dissect,
  [50] = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_2_sided_quote_long_message.dissect,
  [60] = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_2_sided_quote_long_message.dissect,
  [52] = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_2_sided_quote_short_message.dissect,
  [70] = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_1_sided_quote_long_message.dissect,
  [80] = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_1_sided_quote_long_message.dissect,
  [72] = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_1_sided_quote_short_message.dissect,
  [59] = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_request_for_quote_message.dissect,
  [90] = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_trade_message.dissect,
  [91] = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_trade_cancel_message.dissect,
  [95] = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_trade_message.dissect,
  [96] = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_trade_cancel_message.dissect,
  [100] = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_auction_message.dissect,
  [101] = box_boxoptions_binaryretransmission_boxbinary_v1_0.option_exposition_message.dissect,
  [105] = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_auction_message.dissect,
  [106] = box_boxoptions_binaryretransmission_boxbinary_v1_0.complex_order_exposition_message.dissect,
  [110] = box_boxoptions_binaryretransmission_boxbinary_v1_0.trading_status_message.dissect,
}

-- Dissect: Payload
box_boxoptions_binaryretransmission_boxbinary_v1_0.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = box_boxoptions_binaryretransmission_boxbinary_v1_0.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Message Header of every Technical and Business message (3.1.3)

box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header = {}

-- Size: Message Header
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.message_length.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header_filler.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.time_offset_from_reference_time.size

-- Display: Message Header
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: B(2)
  index, message_length = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: B(1)
  index, message_type = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_type.dissect(buffer, index, packet, parent)

  -- Message Header Filler: F(1)
  if show.padding then
    index, message_header_filler = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header_filler.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header_filler.size
  end

  -- Time Offset From Reference Time: B(4)
  index, time_offset_from_reference_time = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.message_header, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: A binary message: its 8 byte header and a payload the message type selects

box_boxoptions_binaryretransmission_boxbinary_v1_0.message = {}

-- Display: Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.message.fields = function(buffer, offset, packet, parent, size_of_message)
  local index = offset

  -- Message Header: Struct of 4 fields
  index, message_header = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 6, 1):uint()

  -- Payload: Runtime Type with 35 branches
  index = box_boxoptions_binaryretransmission_boxbinary_v1_0.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
box_boxoptions_binaryretransmission_boxbinary_v1_0.message.dissect = function(buffer, offset, packet, parent, size_of_message)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(box_boxoptions_binaryretransmission_boxbinary_v1_0.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(box_boxoptions_binaryretransmission_boxbinary_v1_0.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Block Content Bit Field: Bit field which indicates the type of business messages contained within
-- this transmission Block (2.4.2), Bit 0 first

box_boxoptions_binaryretransmission_boxbinary_v1_0.block_content_bit_field = {}

-- Size: Block Content Bit Field
box_boxoptions_binaryretransmission_boxbinary_v1_0.block_content_bit_field.size = 4

-- Parse: Block Content Bit Field
box_boxoptions_binaryretransmission_boxbinary_v1_0.block_content_bit_field.parse = TvbRange.le_uint

-- Display: Block Content Bit Field
box_boxoptions_binaryretransmission_boxbinary_v1_0.block_content_bit_field.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Retransmission Request flag set?
  if bit.band(value, 0x00000001) ~= 0 then
    flags[#flags + 1] = "Retransmission Request"
  end
  -- Is Different Sequence flag set?
  if bit.band(value, 0x00000002) ~= 0 then
    flags[#flags + 1] = "Different Sequence"
  end
  -- Is Administrative Messages flag set?
  if bit.band(value, 0x00000004) ~= 0 then
    flags[#flags + 1] = "Administrative Messages"
  end
  -- Is Option Instrument Present flag set?
  if bit.band(value, 0x00000008) ~= 0 then
    flags[#flags + 1] = "Option Instrument Present"
  end
  -- Is Complex Instrument Present flag set?
  if bit.band(value, 0x00000010) ~= 0 then
    flags[#flags + 1] = "Complex Instrument Present"
  end
  -- Is Opening Price Present flag set?
  if bit.band(value, 0x00000020) ~= 0 then
    flags[#flags + 1] = "Opening Price Present"
  end
  -- Is Market Depth Present flag set?
  if bit.band(value, 0x00000040) ~= 0 then
    flags[#flags + 1] = "Market Depth Present"
  end
  -- Is Market Depth With Customer flag set?
  if bit.band(value, 0x00000080) ~= 0 then
    flags[#flags + 1] = "Market Depth With Customer"
  end
  -- Is Top Of Book Present flag set?
  if bit.band(value, 0x00000100) ~= 0 then
    flags[#flags + 1] = "Top Of Book Present"
  end
  -- Is Top Of Book With Customer flag set?
  if bit.band(value, 0x00000200) ~= 0 then
    flags[#flags + 1] = "Top Of Book With Customer"
  end
  -- Is Auction Present flag set?
  if bit.band(value, 0x00000400) ~= 0 then
    flags[#flags + 1] = "Auction Present"
  end
  -- Is Exposition Present flag set?
  if bit.band(value, 0x00000800) ~= 0 then
    flags[#flags + 1] = "Exposition Present"
  end
  -- Is Trade Present flag set?
  if bit.band(value, 0x00001000) ~= 0 then
    flags[#flags + 1] = "Trade Present"
  end
  -- Is Trading Status Present flag set?
  if bit.band(value, 0x00002000) ~= 0 then
    flags[#flags + 1] = "Trading Status Present"
  end
  -- Is Retransmission Delimiter Present flag set?
  if bit.band(value, 0x00004000) ~= 0 then
    flags[#flags + 1] = "Retransmission Delimiter Present"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Block Content Bit Field
box_boxoptions_binaryretransmission_boxbinary_v1_0.block_content_bit_field.bits = function(range, value, packet, parent)

  -- Retransmission Request: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.retransmission_request, range, value)

  -- Different Sequence: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.different_sequence, range, value)

  -- Administrative Messages: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.administrative_messages, range, value)

  -- Option Instrument Present: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.option_instrument_present, range, value)

  -- Complex Instrument Present: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.complex_instrument_present, range, value)

  -- Opening Price Present: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.opening_price_present, range, value)

  -- Market Depth Present: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.market_depth_present, range, value)

  -- Market Depth With Customer: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.market_depth_with_customer, range, value)

  -- Top Of Book Present: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.top_of_book_present, range, value)

  -- Top Of Book With Customer: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.top_of_book_with_customer, range, value)

  -- Auction Present: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.auction_present, range, value)

  -- Exposition Present: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.exposition_present, range, value)

  -- Trade Present: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.trade_present, range, value)

  -- Trading Status Present: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.trading_status_present, range, value)

  -- Retransmission Delimiter Present: 1 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.retransmission_delimiter_present, range, value)

  -- Reserved Bits: 17 Bit
  tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.reserved_bits, range, value)
end

-- Dissect: Block Content Bit Field
box_boxoptions_binaryretransmission_boxbinary_v1_0.block_content_bit_field.dissect = function(buffer, offset, packet, parent)
  local size = box_boxoptions_binaryretransmission_boxbinary_v1_0.block_content_bit_field.size
  local range = buffer(offset, size)
  local value = box_boxoptions_binaryretransmission_boxbinary_v1_0.block_content_bit_field.parse(range)
  local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.block_content_bit_field.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.block_content_bit_field, range, display)

  if show.structs then
    box_boxoptions_binaryretransmission_boxbinary_v1_0.block_content_bit_field.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Binary Block Header: Binary Messages Block Header: 32 bytes (2.4.1)

box_boxoptions_binaryretransmission_boxbinary_v1_0.binary_block_header = {}

-- Size: Binary Block Header
box_boxoptions_binaryretransmission_boxbinary_v1_0.binary_block_header.size =
  box_boxoptions_binaryretransmission_boxbinary_v1_0.block_size.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_messages_in_block.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.block_content_bit_field.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.line_name.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.block_header_filler.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.reference_timestamp.size + 
  box_boxoptions_binaryretransmission_boxbinary_v1_0.message_sequence_number.size

-- Display: Binary Block Header
box_boxoptions_binaryretransmission_boxbinary_v1_0.binary_block_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Binary Block Header
box_boxoptions_binaryretransmission_boxbinary_v1_0.binary_block_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Size: B(2)
  index, block_size = box_boxoptions_binaryretransmission_boxbinary_v1_0.block_size.dissect(buffer, index, packet, parent)

  -- Number Of Messages In Block: B(2)
  index, number_of_messages_in_block = box_boxoptions_binaryretransmission_boxbinary_v1_0.number_of_messages_in_block.dissect(buffer, index, packet, parent)

  -- Block Content Bit Field: Struct of 16 fields
  index, block_content_bit_field = box_boxoptions_binaryretransmission_boxbinary_v1_0.block_content_bit_field.dissect(buffer, index, packet, parent)

  -- Line Name: X(1)
  index, line_name = box_boxoptions_binaryretransmission_boxbinary_v1_0.line_name.dissect(buffer, index, packet, parent)

  -- Block Header Filler: F(7)
  if show.padding then
    index, block_header_filler = box_boxoptions_binaryretransmission_boxbinary_v1_0.block_header_filler.dissect(buffer, index, packet, parent)
  else
    index = index + box_boxoptions_binaryretransmission_boxbinary_v1_0.block_header_filler.size
  end

  -- Reference Timestamp: B(8)
  index, reference_timestamp = box_boxoptions_binaryretransmission_boxbinary_v1_0.reference_timestamp.dissect(buffer, index, packet, parent)

  -- Store Reference Timestamp Value
  box_boxoptions_binaryretransmission_boxbinary_v1_0.reference_timestamp.current = reference_timestamp

  if not packet.visited then
    box_boxoptions_binaryretransmission_boxbinary_v1_0.conversation.current.reference_timestamp.last = reference_timestamp
  end

  -- Message Sequence Number: B(8)
  index, message_sequence_number = box_boxoptions_binaryretransmission_boxbinary_v1_0.message_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Binary Block Header
box_boxoptions_binaryretransmission_boxbinary_v1_0.binary_block_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.binary_block_header, buffer(offset, 0))
    local index = box_boxoptions_binaryretransmission_boxbinary_v1_0.binary_block_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.binary_block_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return box_boxoptions_binaryretransmission_boxbinary_v1_0.binary_block_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Block: A Binary Block Header followed by its messages

box_boxoptions_binaryretransmission_boxbinary_v1_0.block = {}

-- Display: Block
box_boxoptions_binaryretransmission_boxbinary_v1_0.block.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Block
box_boxoptions_binaryretransmission_boxbinary_v1_0.block.fields = function(buffer, offset, packet, parent, size_of_block)
  local index = offset

  -- Binary Block Header: Struct of 7 fields
  index, binary_block_header = box_boxoptions_binaryretransmission_boxbinary_v1_0.binary_block_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = offset + size_of_block

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.experts.undecoded, "Message Length runs past the end of the payload")
      break
    end

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_length < 8 then
      parent:add_proto_expert_info(omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.experts.message_length_too_small, "Message of "..message_length.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = box_boxoptions_binaryretransmission_boxbinary_v1_0.message.dissect(buffer, index, packet, parent, message_length)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Block
box_boxoptions_binaryretransmission_boxbinary_v1_0.block.dissect = function(buffer, offset, packet, parent, size_of_block)
  local index = offset + size_of_block

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.fields.block, buffer(offset, 0))
    local decoded, failure = pcall(box_boxoptions_binaryretransmission_boxbinary_v1_0.block.fields, bounded, offset, packet, parent, size_of_block)
    if not decoded then
      undecoded(failure, parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.experts.undecoded, "Block does not decode within its "..size_of_block.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Block reads "..(failure - offset).." of its "..size_of_block.." bytes")
    end
    tree.set_len(parent, size_of_block)
    local display = box_boxoptions_binaryretransmission_boxbinary_v1_0.block.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(box_boxoptions_binaryretransmission_boxbinary_v1_0.block.fields, bounded, offset, packet, parent, size_of_block)
    if not decoded then
      undecoded(failure, parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.experts.undecoded, "Block does not decode within its "..size_of_block.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Block reads "..(failure - offset).." of its "..size_of_block.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Block
local block_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < box_boxoptions_binaryretransmission_boxbinary_v1_0.binary_block_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):le_uint()

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Packet: Box Binary Market Data Tcp Packet

box_boxoptions_binaryretransmission_boxbinary_v1_0.packet = {}

-- Verify required size of Tcp packet
box_boxoptions_binaryretransmission_boxbinary_v1_0.packet.requiredsize = function(buffer)
  return buffer:len() >= box_boxoptions_binaryretransmission_boxbinary_v1_0.binary_block_header.size + box_boxoptions_binaryretransmission_boxbinary_v1_0.message_header.size
end

-- Dissect Packet
box_boxoptions_binaryretransmission_boxbinary_v1_0.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = box_boxoptions_binaryretransmission_boxbinary_v1_0.conversation.data(packet)
  if not packet.visited then
    data.reference_timestamp.frames[packet.number] = data.reference_timestamp.last
  end
  box_boxoptions_binaryretransmission_boxbinary_v1_0.reference_timestamp.current = data.reference_timestamp.frames[packet.number]
  box_boxoptions_binaryretransmission_boxbinary_v1_0.conversation.current = data

  local index = 0

  -- Dependency for Block
  local end_of_payload = buffer:len()

  -- Block: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_block = block_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_block < 28 then
      parent:add_proto_expert_info(omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.experts.block_size_too_small, "Block of "..size_of_block.." bytes ends inside its Binary Block Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_block):tvb()
      index = box_boxoptions_binaryretransmission_boxbinary_v1_0.block.dissect(frame, index, packet, parent, size_of_block)
    else
      -- More bytes needed, so set packet information
      packet.desegment_offset = index
      packet.desegment_len = -(available)

      -- Claim the whole buffer: tcp keeps the bytes from desegment_offset for reassembly
      return end_of_payload
    end
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.init()
  box_boxoptions_binaryretransmission_boxbinary_v1_0.reference_timestamp.current = nil
  box_boxoptions_binaryretransmission_boxbinary_v1_0.conversation.current = nil
  box_boxoptions_binaryretransmission_boxbinary_v1_0.conversation.flows = {}
end

-- Dissector for Box BoxOptions BinaryRetransmission BoxBinary 1.0
function omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_box_boxoptions_binaryretransmission_boxbinary_v1_0, buffer(), omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.description, "("..buffer:len().." Bytes)")
  return box_boxoptions_binaryretransmission_boxbinary_v1_0.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
box_boxoptions_binaryretransmission_boxbinary_v1_0.packet.fingerprint = function(buffer)
  if buffer:len() < 35 then
    return false
  end

  local message_type = buffer(34, 1):uint()

  -- Login Message
  if message_type == 1 then
    return true
  end

  -- Login Acknowledgement Message
  if message_type == 2 then
    return true
  end

  -- Logout Message
  if message_type == 3 then
    return true
  end

  -- Logout Acknowledgement Message
  if message_type == 4 then
    return true
  end

  -- Retransmission Request Message
  if message_type == 5 then
    return true
  end

  -- Retransmission Begin Message
  if message_type == 6 then
    return true
  end

  -- Retransmission End Message
  if message_type == 7 then
    return true
  end

  -- Retransmission Line Status Message
  if message_type == 8 then
    return true
  end

  -- Heartbeat Message
  if message_type == 9 then
    return true
  end

  -- End Of Transmission Message
  if message_type == 11 then
    return true
  end

  -- Error Message
  if message_type == 12 then
    return true
  end

  -- Non Flex Option Instrument Message
  if message_type == 20 then
    return true
  end

  -- Flex Option Instrument Message
  if message_type == 21 then
    return true
  end

  -- Complex Non Flex Instrument Message
  if message_type == 25 then
    return true
  end

  -- Complex Flex Instrument Message
  if message_type == 26 then
    return true
  end

  -- Option Opening Price Message
  if message_type == 58 then
    return true
  end

  -- Option Market Depth Long Message
  if message_type == 30 then
    return true
  end

  -- Complex Market Depth Long Message
  if message_type == 40 then
    return true
  end

  -- Option Market Depth Short Message
  if message_type == 32 then
    return true
  end

  -- Option 2 Sided Quote Long Message
  if message_type == 50 then
    return true
  end

  -- Complex 2 Sided Quote Long Message
  if message_type == 60 then
    return true
  end

  -- Option 2 Sided Quote Short Message
  if message_type == 52 then
    return true
  end

  -- Option 1 Sided Quote Long Message
  if message_type == 70 then
    return true
  end

  -- Complex 1 Sided Quote Long Message
  if message_type == 80 then
    return true
  end

  -- Option 1 Sided Quote Short Message
  if message_type == 72 then
    return true
  end

  -- Option Request For Quote Message
  if message_type == 59 then
    return true
  end

  -- Option Trade Message
  if message_type == 90 then
    return true
  end

  -- Option Trade Cancel Message
  if message_type == 91 then
    return true
  end

  -- Complex Order Trade Message
  if message_type == 95 then
    return true
  end

  -- Complex Order Trade Cancel Message
  if message_type == 96 then
    return true
  end

  -- Option Auction Message
  if message_type == 100 then
    return true
  end

  -- Option Exposition Message
  if message_type == 101 then
    return true
  end

  -- Complex Order Auction Message
  if message_type == 105 then
    return true
  end

  -- Complex Order Exposition Message
  if message_type == 106 then
    return true
  end

  -- Trading Status Message
  if message_type == 110 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Box BoxOptions BinaryRetransmission BoxBinary 1.0 (Tcp)
local function omi_box_boxoptions_binaryretransmission_boxbinary_v1_0_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not box_boxoptions_binaryretransmission_boxbinary_v1_0.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not box_boxoptions_binaryretransmission_boxbinary_v1_0.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_box_boxoptions_binaryretransmission_boxbinary_v1_0
  omi_box_boxoptions_binaryretransmission_boxbinary_v1_0.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Box BoxOptions BinaryRetransmission BoxBinary 1.0
omi_box_boxoptions_binaryretransmission_boxbinary_v1_0:register_heuristic("tcp", omi_box_boxoptions_binaryretransmission_boxbinary_v1_0_tcp_heuristic)

-- Register Box BoxOptions BinaryRetransmission BoxBinary 1.0 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_box_boxoptions_binaryretransmission_boxbinary_v1_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Box Options Market
--   Version: 1.0
--   Date: Thursday, April 23, 2026
--   Specification: BOX-Binary-Market-Data-Specifications-v1.0.pdf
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
