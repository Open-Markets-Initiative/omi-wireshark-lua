-----------------------------------------------------------------------
-- Nyse NationalEquities Bqt Xdp v2.4.c Lua Wireshark Dissector
--
-- Protocol:
--   Organization: New York Stock Exchange
--   Version: 2.4.c
--   Since: 2.4.a
--   Publication: Wednesday, October 14, 2026
--   Model: Nyse.NationalEquities.Bqt.Xdp.v2.4.c
--   Specification: NYSE_BQT_Client_Specification.pdf
--   Specification: NYSE_Multiple_Markets_Common_Client_Specification.pdf
--
-- Script:
--   Compiler: 2.0
--   License: GPL-2.0-or-later
--   Authors: Omi Developers
--
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify.
--
-- This dissector code is contributed to The Open Markets Initiative under
-- the license noted above.
--   https://openmarketsinitiative.com
--
-- Copyright (c) 2026 Scaled Sources LLC.
--   https://www.scaledsources.com
--
-----------------------------------------------------------------------

-- Nyse NationalEquities Bqt Xdp 2.4.c Protocol
local omi_nyse_nationalequities_bqt_xdp_v2_4_c = Proto("Omi.Nyse.NationalEquities.Bqt.Xdp.v2.4.c", "Nyse NationalEquities Bqt Xdp 2.4.c")

-- Protocol table
local nyse_nationalequities_bqt_xdp_v2_4_c = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nyse NationalEquities Bqt Xdp 2.4.c Fields
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.ask_price = ProtoField.new("Ask Price", "nyse.nationalequities.bqt.xdp.v2.4.c.askprice", ftypes.INT32, nil, nil, nil, "The Ask price. Use the Price scale from the symbol mapping index.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.ask_quote_condition = ProtoField.new("Ask Quote Condition", "nyse.nationalequities.bqt.xdp.v2.4.c.askquotecondition", ftypes.STRING)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.ask_volume = ProtoField.new("Ask Volume", "nyse.nationalequities.bqt.xdp.v2.4.c.askvolume", ftypes.UINT32, nil, nil, nil, "The Ask size.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.begin_seq_num = ProtoField.new("Begin Seq Num", "nyse.nationalequities.bqt.xdp.v2.4.c.beginseqnum", ftypes.UINT32, nil, nil, nil, "The beginning sequence number of the range of messages to be retransmitted.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.bid_price = ProtoField.new("Bid Price", "nyse.nationalequities.bqt.xdp.v2.4.c.bidprice", ftypes.INT32, nil, nil, nil, "The Bid price. Use the Price scale from the symbol mapping index.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.bid_quote_condition = ProtoField.new("Bid Quote Condition", "nyse.nationalequities.bqt.xdp.v2.4.c.bidquotecondition", ftypes.STRING)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.bid_volume = ProtoField.new("Bid Volume", "nyse.nationalequities.bqt.xdp.v2.4.c.bidvolume", ftypes.UINT32, nil, nil, nil, "The Bid size.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.channel_id = ProtoField.new("Channel Id", "nyse.nationalequities.bqt.xdp.v2.4.c.channelid", ftypes.UINT8, nil, nil, nil, "The ID of the multicast channel over which the packet was sent.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.complete = ProtoField.new("Complete", "nyse.nationalequities.bqt.xdp.v2.4.c.complete", ftypes.UINT8, nil, nil, nil, "Data completeness indicator.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_first_price = ProtoField.new("Consolidated First Price", "nyse.nationalequities.bqt.xdp.v2.4.c.consolidatedfirstprice", ftypes.INT32, nil, nil, nil, "The price of the first last sale eligible transaction on Tapes A, B, or C received on the trading day.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_high_price = ProtoField.new("Consolidated High Price", "nyse.nationalequities.bqt.xdp.v2.4.c.consolidatedhighprice", ftypes.INT32, nil, nil, nil, "The highest price of any high/low eligible transaction on Tapes A, B or C received on the trading day.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_last_price = ProtoField.new("Consolidated Last Price", "nyse.nationalequities.bqt.xdp.v2.4.c.consolidatedlastprice", ftypes.INT32, nil, nil, nil, "The price of the final last sale eligible transaction on Tapes A, B, or C received on the trading day.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_low_price = ProtoField.new("Consolidated Low Price", "nyse.nationalequities.bqt.xdp.v2.4.c.consolidatedlowprice", ftypes.INT32, nil, nil, nil, "The lowest price of any high/low eligible transaction on Tapes A, B or C received on the trading day.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.current_refresh_pkt = ProtoField.new("Current Refresh Pkt", "nyse.nationalequities.bqt.xdp.v2.4.c.currentrefreshpkt", ftypes.UINT16, nil, nil, nil, "The current refresh packet in the update.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.delivery_flag = ProtoField.new("Delivery Flag", "nyse.nationalequities.bqt.xdp.v2.4.c.deliveryflag", ftypes.UINT8, nil, nil, nil, "A flag that indicates whether this is an original, retransmitted, or ‘replayed’ message.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.end_seq_num = ProtoField.new("End Seq Num", "nyse.nationalequities.bqt.xdp.v2.4.c.endseqnum", ftypes.UINT32, nil, nil, nil, "The end sequence number of the range of messages to be retransmitted.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.exchange_code = ProtoField.new("Exchange Code", "nyse.nationalequities.bqt.xdp.v2.4.c.exchangecode", ftypes.STRING, nil, nil, nil, "For listed equity markets, the market where this symbol is listed.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.exec_day_time_utc = ProtoField.new("Exec Day Time", "nyse.nationalequities.bqt.xdp.v2.4.c.execdaytime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The date and time when this Trade occurred at the participant firm, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.exec_day_time = ProtoField.new("Exec Day Time", "nyse.nationalequities.bqt.xdp.v2.4.c.execdaytime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The date and time when this Trade occurred at the participant firm, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.exec_day_time_ns = ProtoField.new("Exec Day Time Ns", "nyse.nationalequities.bqt.xdp.v2.4.c.execdaytimens", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the ExecutionDayTime.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.fractional_consolidated_volume = ProtoField.new("Fractional Consolidated Volume", "nyse.nationalequities.bqt.xdp.v2.4.c.fractionalconsolidatedvolume", ftypes.UINT64, nil, nil, nil, "The cumulative volume for the stock throughout the day, inclusive of any fractional quantity. Implied scale is 6.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.fractional_nyse_group_volume = ProtoField.new("Fractional Nyse Group Volume", "nyse.nationalequities.bqt.xdp.v2.4.c.fractionalnysegroupvolume", ftypes.UINT64, nil, nil, nil, "The cumulative volume for the stock during the day, inclusive of any fractional quantity. Implied scale is 6.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.fractional_volume = ProtoField.new("Fractional Volume", "nyse.nationalequities.bqt.xdp.v2.4.c.fractionalvolume", ftypes.UINT64, nil, nil, nil, "The volume of the trade in shares, inclusive of any fractional quantity. Implied scale is 6.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.full_refresh_header = ProtoField.new("Full Refresh Header", "nyse.nationalequities.bqt.xdp.v2.4.c.fullrefreshheader", ftypes.STRING, nil, nil, nil, "Sequence number fields that only the full Refresh Header carries.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.halt_condition = ProtoField.new("Halt Condition", "nyse.nationalequities.bqt.xdp.v2.4.c.haltcondition", ftypes.STRING, nil, nil, nil, "The halt or other condition associated with the security status change.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.id = ProtoField.new("Id", "nyse.nationalequities.bqt.xdp.v2.4.c.id", ftypes.UINT32, nil, nil, nil, "ID of the originating Matching Engine partition to which this message applies.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.last_seq_num = ProtoField.new("Last Seq Num", "nyse.nationalequities.bqt.xdp.v2.4.c.lastseqnum", ftypes.UINT32, nil, nil, nil, "The last sequence number sent on the channel for any symbol. The refresh is the state of the order book as of this sequence number.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.last_symbol_seq_num = ProtoField.new("Last Symbol Seq Num", "nyse.nationalequities.bqt.xdp.v2.4.c.lastsymbolseqnum", ftypes.UINT32, nil, nil, nil, "The last symbol sequence number sent for this symbol. The refresh is the symbol state of this symbol as of this symbol sequence number.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.lot_size = ProtoField.new("Lot Size", "nyse.nationalequities.bqt.xdp.v2.4.c.lotsize", ftypes.UINT16, nil, nil, nil, "Round lot size in shares.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.market_id = ProtoField.new("Market Id", "nyse.nationalequities.bqt.xdp.v2.4.c.marketid", ftypes.UINT16, nil, nil, nil, "The ID of the Originating Market.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.market_id_of_best_ask = ProtoField.new("Market Id Of Best Ask", "nyse.nationalequities.bqt.xdp.v2.4.c.marketidofbestask", ftypes.UINT16, nil, nil, nil, "The ID of the Originating Market for the Best Ask.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.market_id_of_best_bid = ProtoField.new("Market Id Of Best Bid", "nyse.nationalequities.bqt.xdp.v2.4.c.marketidofbestbid", ftypes.UINT16, nil, nil, nil, "The ID of the Originating Market for the Best Bid.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.market_id_of_open_price = ProtoField.new("Market Id Of Open Price", "nyse.nationalequities.bqt.xdp.v2.4.c.marketidofopenprice", ftypes.UINT16, nil, nil, nil, "The ID of the Originating Market of the Open Price.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.market_state = ProtoField.new("Market State", "nyse.nationalequities.bqt.xdp.v2.4.c.marketstate", ftypes.STRING, nil, nil, nil, "The current Market State, which this msg updates if the Security Status field contains a Market State Code.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.message_count = ProtoField.new("Message Count", "nyse.nationalequities.bqt.xdp.v2.4.c.messagecount", ftypes.UINT8, nil, nil, nil, "The number of messages in this packet")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.message_size = ProtoField.new("Message Size", "nyse.nationalequities.bqt.xdp.v2.4.c.messagesize", ftypes.UINT16, nil, nil, nil, "The size of this message in bytes")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.message_type = ProtoField.new("Message Type", "nyse.nationalequities.bqt.xdp.v2.4.c.messagetype", ftypes.UINT16, nil, nil, nil, "The type of this message")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.mpv = ProtoField.new("Mpv", "nyse.nationalequities.bqt.xdp.v2.4.c.mpv", ftypes.UINT16, nil, nil, nil, "The minimum increment for a trade price, in 100ths of a cent. Typically 1, or $0.0001, but for some Tick Pilot stocks, can be 500, or $0.05.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.nanoseconds = ProtoField.new("Nanoseconds", "nyse.nationalequities.bqt.xdp.v2.4.c.nanoseconds", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the Send Time")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.next_source_seq_num = ProtoField.new("Next Source Seq Num", "nyse.nationalequities.bqt.xdp.v2.4.c.nextsourceseqnum", ftypes.UINT32, nil, nil, nil, "The sequence number in the next message for this symbol.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.num_close_prices = ProtoField.new("Num Close Prices", "nyse.nationalequities.bqt.xdp.v2.4.c.numcloseprices", ftypes.UINT8, nil, nil, nil, "The number of Market ID/Official Close Price pairs. Values can be 0 - 1.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.nyse_group_high_price = ProtoField.new("Nyse Group High Price", "nyse.nationalequities.bqt.xdp.v2.4.c.nysegrouphighprice", ftypes.INT32, nil, nil, nil, "The High price of the stock for the day. Use the Price scale from the symbol mapping index.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.nyse_group_low_price = ProtoField.new("Nyse Group Low Price", "nyse.nationalequities.bqt.xdp.v2.4.c.nysegrouplowprice", ftypes.INT32, nil, nil, nil, "The Low price of the stock for the day. Use the Price scale from the symbol mapping index.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.nyse_group_market_id_of_high_price = ProtoField.new("Nyse Group Market Id Of High Price", "nyse.nationalequities.bqt.xdp.v2.4.c.nysegroupmarketidofhighprice", ftypes.UINT16, nil, nil, nil, "The ID of the Originating Market of the High Price.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.nyse_group_market_id_of_low_price = ProtoField.new("Nyse Group Market Id Of Low Price", "nyse.nationalequities.bqt.xdp.v2.4.c.nysegroupmarketidoflowprice", ftypes.UINT16, nil, nil, nil, "The ID of the Originating Market of the Low Price.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.nyse_group_market_id_of_the_close = ProtoField.new("Nyse Group Market Id Of The Close", "nyse.nationalequities.bqt.xdp.v2.4.c.nysegroupmarketidoftheclose", ftypes.UINT16, nil, nil, nil, "The ID of the Originating Market of the Close Price.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.original_trade_id = ProtoField.new("Original Trade Id", "nyse.nationalequities.bqt.xdp.v2.4.c.originaltradeid", ftypes.UINT32, nil, nil, nil, "The original Trade ID of trade being cancelled.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.packet_size = ProtoField.new("Packet Size", "nyse.nationalequities.bqt.xdp.v2.4.c.packetsize", ftypes.UINT16, nil, nil, nil, "The size of the packet in bytes, including this 16 byte packet header")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.prev_close_price = ProtoField.new("Prev Close Price", "nyse.nationalequities.bqt.xdp.v2.4.c.prevcloseprice", ftypes.INT32, nil, nil, nil, "The previous day's closing price for this security.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.prev_close_volume = ProtoField.new("Prev Close Volume", "nyse.nationalequities.bqt.xdp.v2.4.c.prevclosevolume", ftypes.UINT32, nil, nil, nil, "The previous day's closing volume for the security.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price = ProtoField.new("Price", "nyse.nationalequities.bqt.xdp.v2.4.c.price", ftypes.INT32, nil, nil, nil, "The price. Use the PriceScaleCode in the Symbol Mapping message.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price_1 = ProtoField.new("Price 1", "nyse.nationalequities.bqt.xdp.v2.4.c.price1", ftypes.INT32, nil, nil, nil, "Default value is 0. If securityStatus = A and this security is listed on this exchange, then this field is the SSR Triggering Trade Price. If securityStatus = G or I, then this field is the Indication Low Price.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price_2 = ProtoField.new("Price 2", "nyse.nationalequities.bqt.xdp.v2.4.c.price2", ftypes.INT32, nil, nil, nil, "Default value is 0. If securityStatus = G or I, then this field is the Indication High Price.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price_resolution = ProtoField.new("Price Resolution", "nyse.nationalequities.bqt.xdp.v2.4.c.priceresolution", ftypes.UINT8, nil, nil, nil, "Minimum price increment: 0 - All Penny, 1 - Penny/Nickel, 5 - Nickel/Dime.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price_scale_code = ProtoField.new("Price Scale Code", "nyse.nationalequities.bqt.xdp.v2.4.c.pricescalecode", ftypes.UINT8, nil, nil, nil, "Specifies placement of the decimal point in price fields for this security.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.primary_listing_market_official_close_price = ProtoField.new("Primary Listing Market Official Close Price", "nyse.nationalequities.bqt.xdp.v2.4.c.primarylistingmarketofficialcloseprice", ftypes.INT32, nil, nil, nil, "The Official Close Price of the stock for the originating market captured in the preceding Market ID field.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.primary_listing_market_official_open_price = ProtoField.new("Primary Listing Market Official Open Price", "nyse.nationalequities.bqt.xdp.v2.4.c.primarylistingmarketofficialopenprice", ftypes.INT32, nil, nil, nil, "The Opening price of the stock for the day received from the listing market.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.prior_day_time_utc = ProtoField.new("Prior Day Time", "nyse.nationalequities.bqt.xdp.v2.4.c.priordaytime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The date and time when this Trade occurred at the participant firm, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.prior_day_time = ProtoField.new("Prior Day Time", "nyse.nationalequities.bqt.xdp.v2.4.c.priordaytime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The date and time when this Trade occurred at the participant firm, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.prior_day_time_ns = ProtoField.new("Prior Day Time Ns", "nyse.nationalequities.bqt.xdp.v2.4.c.priordaytimens", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the Prior Day Time")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.product_id = ProtoField.new("Product Id", "nyse.nationalequities.bqt.xdp.v2.4.c.productid", ftypes.UINT8, nil, nil, nil, "The unique ID for this NYSE feed listed in the feed's client specification.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.quote_condition = ProtoField.new("Quote Condition", "nyse.nationalequities.bqt.xdp.v2.4.c.quotecondition", ftypes.STRING)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.reason = ProtoField.new("Reason", "nyse.nationalequities.bqt.xdp.v2.4.c.reason", ftypes.UINT8, nil, nil, nil, "Reason for this update")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.request_seq_num = ProtoField.new("Request Seq Num", "nyse.nationalequities.bqt.xdp.v2.4.c.requestseqnum", ftypes.UINT32, nil, nil, nil, "The sequence number of the request message sent by the client. This can be used by the client to couple this response with the original request message.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.reserved = ProtoField.new("Reserved", "nyse.nationalequities.bqt.xdp.v2.4.c.reserved", ftypes.UINT8, nil, base.DEC, 0xFC)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.reserved_1 = ProtoField.new("Reserved 1", "nyse.nationalequities.bqt.xdp.v2.4.c.reserved1", ftypes.BYTES, nil, nil, nil, "This field is reserved for future use.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.reserved_2 = ProtoField.new("Reserved 2", "nyse.nationalequities.bqt.xdp.v2.4.c.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved for future use. Disregard any content.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.retail_interest_on_the_ask_side = ProtoField.new("Retail Interest On The Ask Side", "nyse.nationalequities.bqt.xdp.v2.4.c.retailinterestontheaskside", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.retail_interest_on_the_bid_side = ProtoField.new("Retail Interest On The Bid Side", "nyse.nationalequities.bqt.xdp.v2.4.c.retailinterestonthebidside", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.retail_pricing_indicator = ProtoField.new("Retail Pricing Indicator", "nyse.nationalequities.bqt.xdp.v2.4.c.retailpricingindicator", ftypes.STRING)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.retransmit_method = ProtoField.new("Retransmit Method", "nyse.nationalequities.bqt.xdp.v2.4.c.retransmitmethod", ftypes.UINT8, nil, nil, nil, "The delivery method for the requested symbol index mapping information. Valid values: 0 - deliver via UDP.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.round_lot = ProtoField.new("Round Lot", "nyse.nationalequities.bqt.xdp.v2.4.c.roundlot", ftypes.STRING, nil, nil, nil, "Round Lots Accepted: Y - Yes, N - No.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.seconds_utc = ProtoField.new("Seconds", "nyse.nationalequities.bqt.xdp.v2.4.c.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this packet was published to the multicast channel, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.seconds = ProtoField.new("Seconds", "nyse.nationalequities.bqt.xdp.v2.4.c.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this packet was published to the multicast channel, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.security_status = ProtoField.new("Security Status", "nyse.nationalequities.bqt.xdp.v2.4.c.securitystatus", ftypes.STRING, nil, nil, nil, "The new status that this security is transitioning to.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.security_type = ProtoField.new("Security Type", "nyse.nationalequities.bqt.xdp.v2.4.c.securitytype", ftypes.STRING, nil, nil, nil, "Type of Security used by Pillar-powered markets.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.send_time_utc = ProtoField.new("Send Time", "nyse.nationalequities.bqt.xdp.v2.4.c.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this packet was published to the multicast channel")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.send_time = ProtoField.new("Send Time", "nyse.nationalequities.bqt.xdp.v2.4.c.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this packet was published to the multicast channel")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.sequence_number = ProtoField.new("Sequence Number", "nyse.nationalequities.bqt.xdp.v2.4.c.sequencenumber", ftypes.UINT32, nil, nil, nil, "The message sequence number of the first message in this packet")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.session_state = ProtoField.new("Session State", "nyse.nationalequities.bqt.xdp.v2.4.c.sessionstate", ftypes.STRING, nil, nil, nil, "Unused. Defaulted to 0x00.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.side = ProtoField.new("Side", "nyse.nationalequities.bqt.xdp.v2.4.c.side", ftypes.STRING, nil, nil, nil, "The side of the order - Buy/Sell.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.source_id = ProtoField.new("Source Id", "nyse.nationalequities.bqt.xdp.v2.4.c.sourceid", ftypes.STRING, nil, nil, nil, "The ID of the client requesting this retransmission. All trailing characters should be NULL.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.source_time_utc = ProtoField.new("Source Time", "nyse.nationalequities.bqt.xdp.v2.4.c.sourcetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this msg was generated by the NYSE Pillar TRF platform, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.source_time = ProtoField.new("Source Time", "nyse.nationalequities.bqt.xdp.v2.4.c.sourcetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this msg was generated by the NYSE Pillar TRF platform, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.source_time_ns = ProtoField.new("Source Time Ns", "nyse.nationalequities.bqt.xdp.v2.4.c.sourcetimens", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the Source Time")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.ssr_state = ProtoField.new("Ssr State", "nyse.nationalequities.bqt.xdp.v2.4.c.ssrstate", ftypes.STRING, nil, nil, nil, "The current SSR state, which this msg updates if the Security Status field contains an SSR Code.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.ssr_triggering_exchange_id = ProtoField.new("Ssr Triggering Exchange Id", "nyse.nationalequities.bqt.xdp.v2.4.c.ssrtriggeringexchangeid", ftypes.STRING, nil, nil, nil, "This field is only populated when securityStatus = A and this security is listed on this exchange. Otherwise it is defaulted to 0x20.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.ssr_triggering_volume = ProtoField.new("Ssr Triggering Volume", "nyse.nationalequities.bqt.xdp.v2.4.c.ssrtriggeringvolume", ftypes.UINT32, nil, nil, nil, "Default value is 0. This field is only populated when securityStatus = A and this security is listed on this exchange.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.status = ProtoField.new("Status", "nyse.nationalequities.bqt.xdp.v2.4.c.status", ftypes.STRING, nil, nil, nil, "The reason why the request was rejected.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.symbol = ProtoField.new("Symbol", "nyse.nationalequities.bqt.xdp.v2.4.c.symbol", ftypes.STRING, nil, nil, nil, "Null-terminated ASCII symbol in NYSE Symbology.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.symbol_index = ProtoField.new("Symbol Index", "nyse.nationalequities.bqt.xdp.v2.4.c.symbolindex", ftypes.UINT32, nil, nil, nil, "The unique ID of the symbol in the Symbol Index msg")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.symbol_seq_num = ProtoField.new("Symbol Seq Num", "nyse.nationalequities.bqt.xdp.v2.4.c.symbolseqnum", ftypes.UINT32, nil, nil, nil, "The symbol sequence number.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.symbol_seq_number = ProtoField.new("Symbol Seq Number", "nyse.nationalequities.bqt.xdp.v2.4.c.symbolseqnumber", ftypes.UINT32, nil, nil, nil, "The unique ID of this message in the sequence of messages published for this specific symbol.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.system_id = ProtoField.new("System Id", "nyse.nationalequities.bqt.xdp.v2.4.c.systemid", ftypes.UINT8, nil, nil, nil, "ID of the Originating matching engine server.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.time = ProtoField.new("Time", "nyse.nationalequities.bqt.xdp.v2.4.c.time", ftypes.UINT32, nil, nil, nil, "Default value is 0. Format: HHMMSSmmm (mmm = milliseconds). If securityStatus = A and this security is listed on this exchange, then this field is the SSR Trigger Time.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.total_refresh_pkts = ProtoField.new("Total Refresh Pkts", "nyse.nationalequities.bqt.xdp.v2.4.c.totalrefreshpkts", ftypes.UINT16, nil, nil, nil, "The total number of refresh packets you should expect in the update.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trade_cond_1 = ProtoField.new("Trade Cond 1", "nyse.nationalequities.bqt.xdp.v2.4.c.tradecond1", ftypes.STRING, nil, nil, nil, "Settlement related conditions.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trade_cond_2 = ProtoField.new("Trade Cond 2", "nyse.nationalequities.bqt.xdp.v2.4.c.tradecond2", ftypes.STRING, nil, nil, nil, "The reason for Trade Through Exemptions.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trade_cond_3 = ProtoField.new("Trade Cond 3", "nyse.nationalequities.bqt.xdp.v2.4.c.tradecond3", ftypes.STRING, nil, nil, nil, "Extended hours/sequencing related conditions.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trade_cond_4 = ProtoField.new("Trade Cond 4", "nyse.nationalequities.bqt.xdp.v2.4.c.tradecond4", ftypes.STRING, nil, nil, nil, "SRO Required Detail.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trade_condition_1 = ProtoField.new("Trade Condition 1", "nyse.nationalequities.bqt.xdp.v2.4.c.tradecondition1", ftypes.STRING, nil, nil, nil, "Settlement related conditions.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trade_condition_2 = ProtoField.new("Trade Condition 2", "nyse.nationalequities.bqt.xdp.v2.4.c.tradecondition2", ftypes.STRING, nil, nil, nil, "The reason for Trade Through Exemptions.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trade_condition_3 = ProtoField.new("Trade Condition 3", "nyse.nationalequities.bqt.xdp.v2.4.c.tradecondition3", ftypes.STRING, nil, nil, nil, "Extended hours/sequencing related conditions.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trade_condition_4 = ProtoField.new("Trade Condition 4", "nyse.nationalequities.bqt.xdp.v2.4.c.tradecondition4", ftypes.STRING, nil, nil, nil, "SRO Required Detail.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trade_id = ProtoField.new("Trade Id", "nyse.nationalequities.bqt.xdp.v2.4.c.tradeid", ftypes.UINT32, nil, nil, nil, "Unique identifier for this trade.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.unit_of_trade = ProtoField.new("Unit Of Trade", "nyse.nationalequities.bqt.xdp.v2.4.c.unitoftrade", ftypes.UINT16, nil, nil, nil, "This field specifies the security Unit of Trade in shares. Valid values are 1, 10, 50 and 100.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.volume = ProtoField.new("Volume", "nyse.nationalequities.bqt.xdp.v2.4.c.volume", ftypes.UINT32, nil, nil, nil, "The order quantity in shares.")

-- Nyse NationalEquities Bqt Xdp 2.4.c Framing
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.message = ProtoField.new("Message", "nyse.nationalequities.bqt.xdp.v2.4.c.message", ftypes.STRING)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.message_header = ProtoField.new("Message Header", "nyse.nationalequities.bqt.xdp.v2.4.c.messageheader", ftypes.STRING)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.packet = ProtoField.new("Packet", "nyse.nationalequities.bqt.xdp.v2.4.c.packet", ftypes.STRING, nil, nil, nil, "Xdp Udp Packet")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.packet_header = ProtoField.new("Packet Header", "nyse.nationalequities.bqt.xdp.v2.4.c.packetheader", ftypes.STRING)

-- Nyse NationalEquities Bqt 2.4.c Application Messages
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.best_quotes_message = ProtoField.new("Best Quotes Message", "nyse.nationalequities.bqt.xdp.v2.4.c.bestquotesmessage", ftypes.STRING, nil, nil, nil, "This message is sent when an event causes a change in one or both sides of the BBO.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_fractional_stock_summary_message = ProtoField.new("Consolidated Fractional Stock Summary Message", "nyse.nationalequities.bqt.xdp.v2.4.c.consolidatedfractionalstocksummarymessage", ftypes.STRING, nil, nil, nil, "The stock summary message is sent every 1 minute, after a security is Open.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_fractional_volume_message = ProtoField.new("Consolidated Fractional Volume Message", "nyse.nationalequities.bqt.xdp.v2.4.c.consolidatedfractionalvolumemessage", ftypes.STRING)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_single_sided_quote_message = ProtoField.new("Consolidated Single Sided Quote Message", "nyse.nationalequities.bqt.xdp.v2.4.c.consolidatedsinglesidedquotemessage", ftypes.STRING, nil, nil, nil, "This message is sent when an event causes a change in only one side of a BBO.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_trade_cancel_message = ProtoField.new("Consolidated Trade Cancel Message", "nyse.nationalequities.bqt.xdp.v2.4.c.consolidatedtradecancelmessage", ftypes.STRING, nil, nil, nil, "This message is published when a trade is cancelled.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_trade_correction_message = ProtoField.new("Consolidated Trade Correction Message", "nyse.nationalequities.bqt.xdp.v2.4.c.consolidatedtradecorrectionmessage", ftypes.STRING, nil, nil, nil, "This message is published when a trade is corrected.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_trade_message = ProtoField.new("Consolidated Trade Message", "nyse.nationalequities.bqt.xdp.v2.4.c.consolidatedtrademessage", ftypes.STRING)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.heartbeat_response_message = ProtoField.new("Heartbeat Response Message", "nyse.nationalequities.bqt.xdp.v2.4.c.heartbeatresponsemessage", ftypes.STRING, nil, nil, nil, "Clients who remain connected to the Retransmission Server intraday must respond to a Heartbeat with a Heartbeat Response message within 5 seconds. If no timely client response is received, the connection will be closed.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.message_unavailable_message = ProtoField.new("Message Unavailable Message", "nyse.nationalequities.bqt.xdp.v2.4.c.messageunavailablemessage", ftypes.STRING, nil, nil, nil, "This message will be sent over the Retransmission multicast channels to inform clients of unavailability of a range of messages (or part of a range) for which they may have requested a retransmission.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.refresh_header_message = ProtoField.new("Refresh Header Message", "nyse.nationalequities.bqt.xdp.v2.4.c.refreshheadermessage", ftypes.STRING, nil, nil, nil, "The first message in each packet of refresh messages published over the Refresh multicast channels is of this type.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.refresh_request_message = ProtoField.new("Refresh Request Message", "nyse.nationalequities.bqt.xdp.v2.4.c.refreshrequestmessage", ftypes.STRING, nil, nil, nil, "Clients who have experienced a failure and need a refresh of the state of one or all symbols in a specific channel should send a Refresh Request message via TCP to the Request Controller.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.request_response_message = ProtoField.new("Request Response Message", "nyse.nationalequities.bqt.xdp.v2.4.c.requestresponsemessage", ftypes.STRING, nil, nil, nil, "This message will be sent immediately via TCP/IP in response to the client's request for retransmission, refresh or Symbol Mapping messages.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.retransmission_request_message = ProtoField.new("Retransmission Request Message", "nyse.nationalequities.bqt.xdp.v2.4.c.retransmissionrequestmessage", ftypes.STRING, nil, nil, nil, "Clients who have experienced a sequence number gap and need a retransmission of the missed messages should send a Retransmission Request message via TCP to the Request Controller.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.security_status_message = ProtoField.new("Security Status Message", "nyse.nationalequities.bqt.xdp.v2.4.c.securitystatusmessage", ftypes.STRING, nil, nil, nil, "This message informs clients of changes in the status of a specific security, such as Trading Halts, Short Sale Restriction state changes, etc.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.sequence_number_reset_message = ProtoField.new("Sequence Number Reset Message", "nyse.nationalequities.bqt.xdp.v2.4.c.sequencenumberresetmessage", ftypes.STRING, nil, nil, nil, "This message is sent to reset the Message Sequence Number at start of day, or in response to failures.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.source_time_reference_message = ProtoField.new("Source Time Reference Message", "nyse.nationalequities.bqt.xdp.v2.4.c.sourcetimereferencemessage", ftypes.STRING, nil, nil, nil, "For high-volume feeds, this message is sent at the start of every second during periods of active data publication. The client can concatenate the SourceTime field with the SourceTimeNS field in subsequent market data messages to get full 8-byte Matching Engine event timestamps.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.symbol_clear_message = ProtoField.new("Symbol Clear Message", "nyse.nationalequities.bqt.xdp.v2.4.c.symbolclearmessage", ftypes.STRING, nil, nil, nil, "In case of a failure and recovery of a Matching Engine or an Pillar Publisher, the publisher may send a full state refresh for every symbol affected. This unrequested refresh is preceded by a Symbol Clear message. The client should react to receipt of a Symbol Clear message by clearing all state information for the specified symbol in anticipation of receiving a full state refresh.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.symbol_index_mapping_message = ProtoField.new("Symbol Index Mapping Message", "nyse.nationalequities.bqt.xdp.v2.4.c.symbolindexmappingmessage", ftypes.STRING, nil, nil, nil, "This message is published over the real-time data channels at system startup or in the context of a refresh sequence after a Matching Engine or Pillar Publisher failover. It provides referential data for a single specified symbol.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.symbol_index_mapping_request_message = ProtoField.new("Symbol Index Mapping Request Message", "nyse.nationalequities.bqt.xdp.v2.4.c.symbolindexmappingrequestmessage", ftypes.STRING, nil, nil, nil, "This message is sent by clients via TCP/IP requesting the Symbol Index Mapping messages for one or all symbols in a specified channel.")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trf_fractional_prior_day_trade_cancel_message = ProtoField.new("Trf Fractional Prior Day Trade Cancel Message", "nyse.nationalequities.bqt.xdp.v2.4.c.trffractionalpriordaytradecancelmessage", ftypes.STRING)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trf_fractional_prior_day_trade_message = ProtoField.new("Trf Fractional Prior Day Trade Message", "nyse.nationalequities.bqt.xdp.v2.4.c.trffractionalpriordaytrademessage", ftypes.STRING)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trf_fractional_trade_correction_message = ProtoField.new("Trf Fractional Trade Correction Message", "nyse.nationalequities.bqt.xdp.v2.4.c.trffractionaltradecorrectionmessage", ftypes.STRING)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trf_fractional_trade_message = ProtoField.new("Trf Fractional Trade Message", "nyse.nationalequities.bqt.xdp.v2.4.c.trffractionaltrademessage", ftypes.STRING)

-- Nyse NationalEquities Bqt Xdp 2.4.c Generated Fields
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.message_index = ProtoField.new("Message Index", "nyse.nationalequities.bqt.xdp.v2.4.c.messageindex", ftypes.UINT16)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.timestamp = ProtoField.new("Timestamp", "nyse.nationalequities.bqt.xdp.v2.4.c.timestamp", ftypes.UINT64)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.ask_price_calculate = ProtoField.new("Ask Price Calculate", "nyse.nationalequities.bqt.xdp.v2.4.c.askpricecalculate", ftypes.DOUBLE)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.bid_price_calculate = ProtoField.new("Bid Price Calculate", "nyse.nationalequities.bqt.xdp.v2.4.c.bidpricecalculate", ftypes.DOUBLE)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_first_price_calculate = ProtoField.new("Consolidated First Price Calculate", "nyse.nationalequities.bqt.xdp.v2.4.c.consolidatedfirstpricecalculate", ftypes.DOUBLE)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_high_price_calculate = ProtoField.new("Consolidated High Price Calculate", "nyse.nationalequities.bqt.xdp.v2.4.c.consolidatedhighpricecalculate", ftypes.DOUBLE)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_last_price_calculate = ProtoField.new("Consolidated Last Price Calculate", "nyse.nationalequities.bqt.xdp.v2.4.c.consolidatedlastpricecalculate", ftypes.DOUBLE)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_low_price_calculate = ProtoField.new("Consolidated Low Price Calculate", "nyse.nationalequities.bqt.xdp.v2.4.c.consolidatedlowpricecalculate", ftypes.DOUBLE)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.nyse_group_high_price_calculate = ProtoField.new("NYSE Group High Price Calculate", "nyse.nationalequities.bqt.xdp.v2.4.c.nysegrouphighpricecalculate", ftypes.DOUBLE)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.nyse_group_low_price_calculate = ProtoField.new("NYSE Group Low Price Calculate", "nyse.nationalequities.bqt.xdp.v2.4.c.nysegrouplowpricecalculate", ftypes.DOUBLE)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.prev_close_price_calculate = ProtoField.new("Prev Close Price Calculate", "nyse.nationalequities.bqt.xdp.v2.4.c.prevclosepricecalculate", ftypes.DOUBLE)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price_calculate = ProtoField.new("Price Calculate", "nyse.nationalequities.bqt.xdp.v2.4.c.pricecalculate", ftypes.DOUBLE)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price_1_calculate = ProtoField.new("Price 1 Calculate", "nyse.nationalequities.bqt.xdp.v2.4.c.price1calculate", ftypes.DOUBLE)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price_2_calculate = ProtoField.new("Price 2 Calculate", "nyse.nationalequities.bqt.xdp.v2.4.c.price2calculate", ftypes.DOUBLE)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.primary_listing_market_official_close_price_calculate = ProtoField.new("Primary Listing Market Official Close Price Calculate", "nyse.nationalequities.bqt.xdp.v2.4.c.primarylistingmarketofficialclosepricecalculate", ftypes.DOUBLE)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.primary_listing_market_official_open_price_calculate = ProtoField.new("Primary Listing Market Official Open Price Calculate", "nyse.nationalequities.bqt.xdp.v2.4.c.primarylistingmarketofficialopenpricecalculate", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nyse_nationalequities_bqt_xdp_v2_4_c.experts.undecoded = ProtoExpert.new("nyse.nationalequities.bqt.xdp.v2.4.c.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.experts.trailing_bytes = ProtoExpert.new("nyse.nationalequities.bqt.xdp.v2.4.c.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.experts.message_size_too_small = ProtoExpert.new("nyse.nationalequities.bqt.xdp.v2.4.c.messagesizetoosmall", "Message Size too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_nyse_nationalequities_bqt_xdp_v2_4_c.experts.uncounted = ProtoExpert.new("nyse.nationalequities.bqt.xdp.v2.4.c.uncounted", "Bytes remain past the entries the count states", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Nyse NationalEquities Bqt Xdp 2.4.c Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nyse_nationalequities_bqt_xdp_v2_4_c.timestamp_format = 3

-- Prev Close Price Calculate format (true = decimal-scaled, false = raw mantissa)
nyse_nationalequities_bqt_xdp_v2_4_c.format_decimals = true


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nyse NationalEquities Bqt Xdp 2.4.c Element Dissection Options
show.records = true
show.application_messages = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Nyse NationalEquities Bqt Xdp 2.4.c Show Options
omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.resolve_records = Pref.bool("Symbol Index Mapping Message", show.records, "Cache records and resolve cross-packet lookups")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs_changed()

  -- Check if preferences have changed
  if show.records ~= omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.resolve_records then
    show.records = omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.resolve_records
  end
  if show.application_messages ~= omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.show_application_messages then
    show.application_messages = omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.show_application_messages
  end
  if show.headers ~= omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.show_headers then
    show.headers = omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.show_headers
  end
  if show.padding ~= omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.show_padding then
    show.padding = omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.show_padding
  end
  if show.structs ~= omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.show_structs then
    show.structs = omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.show_structs
  end
  if show.indexes ~= omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.show_indexes then
    show.indexes = omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.show_indexes
  end
  if nyse_nationalequities_bqt_xdp_v2_4_c.format_decimals ~= omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.format_decimals then
    nyse_nationalequities_bqt_xdp_v2_4_c.format_decimals = omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.format_decimals
  end
  if nyse_nationalequities_bqt_xdp_v2_4_c.timestamp_format ~= omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.timestamp_format then
    nyse_nationalequities_bqt_xdp_v2_4_c.timestamp_format = omi_nyse_nationalequities_bqt_xdp_v2_4_c.prefs.timestamp_format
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
nyse_nationalequities_bqt_xdp_v2_4_c.conversation = {}
nyse_nationalequities_bqt_xdp_v2_4_c.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
nyse_nationalequities_bqt_xdp_v2_4_c.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end

-- Get/create our protocol's data record for the current packet's flow
nyse_nationalequities_bqt_xdp_v2_4_c.conversation.data = function(packet)
  local key = nyse_nationalequities_bqt_xdp_v2_4_c.conversation.key(packet)
  local data = nyse_nationalequities_bqt_xdp_v2_4_c.conversation.flows[key]
  if data == nil then
    data = { source_time = { last = nil, frames = {} }, price_scale_code = { last = nil, frames = {} }, symbol_index_mapping_message = {} }
    nyse_nationalequities_bqt_xdp_v2_4_c.conversation.flows[key] = data
  end
  return data
end

-- Handle to the current packet's conversation data
nyse_nationalequities_bqt_xdp_v2_4_c.conversation.current = nil


-----------------------------------------------------------------------
-- Protocol Functions
-----------------------------------------------------------------------


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Nyse NationalEquities Bqt Xdp 2.4.c Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Ask Price: The Ask price. Use the Price scale from the symbol mapping index.

nyse_nationalequities_bqt_xdp_v2_4_c.ask_price = {}

-- Size: Ask Price
nyse_nationalequities_bqt_xdp_v2_4_c.ask_price.size = 4

-- Parse: Ask Price
nyse_nationalequities_bqt_xdp_v2_4_c.ask_price.parse = TvbRange.le_int

-- Display: Ask Price
nyse_nationalequities_bqt_xdp_v2_4_c.ask_price.display = function(value)
  return "Ask Price: "..value
end

-- Dissect: Ask Price
nyse_nationalequities_bqt_xdp_v2_4_c.ask_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.ask_price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.ask_price.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.ask_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Quote Condition

nyse_nationalequities_bqt_xdp_v2_4_c.ask_quote_condition = {}

-- Size: Ask Quote Condition
nyse_nationalequities_bqt_xdp_v2_4_c.ask_quote_condition.size = 1

-- Display: Ask Quote Condition
nyse_nationalequities_bqt_xdp_v2_4_c.ask_quote_condition.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ask Quote Condition: No Value"
  end

  if value == "C" then
    return "Ask Quote Condition: Closing (C)"
  end
  if value == "O" then
    return "Ask Quote Condition: Opening Quote (O)"
  end
  if value == "R" then
    return "Ask Quote Condition: Regular Quote (R)"
  end
  if value == "W" then
    return "Ask Quote Condition: Slow On The Bid And Ask Due To Set Slow List (W)"
  end

  return "Ask Quote Condition: Unknown("..value..")"
end

-- Dissect: Ask Quote Condition
nyse_nationalequities_bqt_xdp_v2_4_c.ask_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.ask_quote_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.ask_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.ask_quote_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Volume: The Ask size.

nyse_nationalequities_bqt_xdp_v2_4_c.ask_volume = {}

-- Size: Ask Volume
nyse_nationalequities_bqt_xdp_v2_4_c.ask_volume.size = 4

-- Parse: Ask Volume
nyse_nationalequities_bqt_xdp_v2_4_c.ask_volume.parse = TvbRange.le_uint

-- Display: Ask Volume
nyse_nationalequities_bqt_xdp_v2_4_c.ask_volume.display = function(value)
  return "Ask Volume: "..value
end

-- Dissect: Ask Volume
nyse_nationalequities_bqt_xdp_v2_4_c.ask_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.ask_volume.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.ask_volume.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.ask_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.ask_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Begin Seq Num: The beginning sequence number of the range of messages to be retransmitted.

nyse_nationalequities_bqt_xdp_v2_4_c.begin_seq_num = {}

-- Size: Begin Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.begin_seq_num.size = 4

-- Parse: Begin Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.begin_seq_num.parse = TvbRange.le_uint

-- Display: Begin Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.begin_seq_num.display = function(value)
  return "Begin Seq Num: "..value
end

-- Dissect: Begin Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.begin_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.begin_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.begin_seq_num.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.begin_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.begin_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Price: The Bid price. Use the Price scale from the symbol mapping index.

nyse_nationalequities_bqt_xdp_v2_4_c.bid_price = {}

-- Size: Bid Price
nyse_nationalequities_bqt_xdp_v2_4_c.bid_price.size = 4

-- Parse: Bid Price
nyse_nationalequities_bqt_xdp_v2_4_c.bid_price.parse = TvbRange.le_int

-- Display: Bid Price
nyse_nationalequities_bqt_xdp_v2_4_c.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Dissect: Bid Price
nyse_nationalequities_bqt_xdp_v2_4_c.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.bid_price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.bid_price.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.bid_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Quote Condition

nyse_nationalequities_bqt_xdp_v2_4_c.bid_quote_condition = {}

-- Size: Bid Quote Condition
nyse_nationalequities_bqt_xdp_v2_4_c.bid_quote_condition.size = 1

-- Display: Bid Quote Condition
nyse_nationalequities_bqt_xdp_v2_4_c.bid_quote_condition.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Bid Quote Condition: No Value"
  end

  if value == "C" then
    return "Bid Quote Condition: Closing (C)"
  end
  if value == "O" then
    return "Bid Quote Condition: Opening Quote (O)"
  end
  if value == "R" then
    return "Bid Quote Condition: Regular Quote (R)"
  end
  if value == "W" then
    return "Bid Quote Condition: Slow On The Bid And Ask Due To Set Slow List (W)"
  end

  return "Bid Quote Condition: Unknown("..value..")"
end

-- Dissect: Bid Quote Condition
nyse_nationalequities_bqt_xdp_v2_4_c.bid_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.bid_quote_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.bid_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.bid_quote_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Volume: The Bid size.

nyse_nationalequities_bqt_xdp_v2_4_c.bid_volume = {}

-- Size: Bid Volume
nyse_nationalequities_bqt_xdp_v2_4_c.bid_volume.size = 4

-- Parse: Bid Volume
nyse_nationalequities_bqt_xdp_v2_4_c.bid_volume.parse = TvbRange.le_uint

-- Display: Bid Volume
nyse_nationalequities_bqt_xdp_v2_4_c.bid_volume.display = function(value)
  return "Bid Volume: "..value
end

-- Dissect: Bid Volume
nyse_nationalequities_bqt_xdp_v2_4_c.bid_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.bid_volume.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.bid_volume.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.bid_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.bid_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Channel Id: The ID of the multicast channel over which the packet was sent.

nyse_nationalequities_bqt_xdp_v2_4_c.channel_id = {}

-- Size: Channel Id
nyse_nationalequities_bqt_xdp_v2_4_c.channel_id.size = 1

-- Parse: Channel Id
nyse_nationalequities_bqt_xdp_v2_4_c.channel_id.parse = TvbRange.uint

-- Display: Channel Id
nyse_nationalequities_bqt_xdp_v2_4_c.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
nyse_nationalequities_bqt_xdp_v2_4_c.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.channel_id.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.channel_id.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.channel_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Complete: Data completeness indicator.

nyse_nationalequities_bqt_xdp_v2_4_c.complete = {}

-- Size: Complete
nyse_nationalequities_bqt_xdp_v2_4_c.complete.size = 1

-- Parse: Complete
nyse_nationalequities_bqt_xdp_v2_4_c.complete.parse = TvbRange.uint

-- Display: Complete
nyse_nationalequities_bqt_xdp_v2_4_c.complete.labels = {
  [0] = "Complete: Normal Data Is Complete (0)",
  [1] = "Complete: An Unrecoverable Gap Was Experienced In The Input Stream So Data May Not Be Complete (1)",
}

nyse_nationalequities_bqt_xdp_v2_4_c.complete.display = function(value)
  return nyse_nationalequities_bqt_xdp_v2_4_c.complete.labels[value] or "Complete: Unknown("..value..")"
end

-- Dissect: Complete
nyse_nationalequities_bqt_xdp_v2_4_c.complete.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.complete.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.complete.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.complete.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.complete, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Consolidated First Price: The price of the first last sale eligible transaction on Tapes A, B, or
-- C received on the trading day.

nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_first_price = {}

-- Size: Consolidated First Price
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_first_price.size = 4

-- Parse: Consolidated First Price
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_first_price.parse = TvbRange.le_int

-- Display: Consolidated First Price
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_first_price.display = function(value)
  return "Consolidated First Price: "..value
end

-- Dissect: Consolidated First Price
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_first_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_first_price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_first_price.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_first_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_first_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Consolidated High Price: The highest price of any high/low eligible transaction on Tapes A, B or
-- C received on the trading day.

nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_high_price = {}

-- Size: Consolidated High Price
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_high_price.size = 4

-- Parse: Consolidated High Price
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_high_price.parse = TvbRange.le_int

-- Display: Consolidated High Price
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_high_price.display = function(value)
  return "Consolidated High Price: "..value
end

-- Dissect: Consolidated High Price
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_high_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_high_price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_high_price.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_high_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Consolidated Last Price: The price of the final last sale eligible transaction on Tapes A, B, or
-- C received on the trading day.

nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_last_price = {}

-- Size: Consolidated Last Price
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_last_price.size = 4

-- Parse: Consolidated Last Price
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_last_price.parse = TvbRange.le_int

-- Display: Consolidated Last Price
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_last_price.display = function(value)
  return "Consolidated Last Price: "..value
end

-- Dissect: Consolidated Last Price
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_last_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_last_price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_last_price.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_last_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_last_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Consolidated Low Price: The lowest price of any high/low eligible transaction on Tapes A, B or C
-- received on the trading day.

nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_low_price = {}

-- Size: Consolidated Low Price
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_low_price.size = 4

-- Parse: Consolidated Low Price
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_low_price.parse = TvbRange.le_int

-- Display: Consolidated Low Price
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_low_price.display = function(value)
  return "Consolidated Low Price: "..value
end

-- Dissect: Consolidated Low Price
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_low_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_low_price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_low_price.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_low_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Current Refresh Pkt: The current refresh packet in the update.

nyse_nationalequities_bqt_xdp_v2_4_c.current_refresh_pkt = {}

-- Size: Current Refresh Pkt
nyse_nationalequities_bqt_xdp_v2_4_c.current_refresh_pkt.size = 2

-- Parse: Current Refresh Pkt
nyse_nationalequities_bqt_xdp_v2_4_c.current_refresh_pkt.parse = TvbRange.le_uint

-- Display: Current Refresh Pkt
nyse_nationalequities_bqt_xdp_v2_4_c.current_refresh_pkt.display = function(value)
  return "Current Refresh Pkt: "..value
end

-- Dissect: Current Refresh Pkt
nyse_nationalequities_bqt_xdp_v2_4_c.current_refresh_pkt.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.current_refresh_pkt.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.current_refresh_pkt.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.current_refresh_pkt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.current_refresh_pkt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delivery Flag: A flag that indicates whether this is an original, retransmitted, or ‘replayed’
-- message.

nyse_nationalequities_bqt_xdp_v2_4_c.delivery_flag = {}

-- Size: Delivery Flag
nyse_nationalequities_bqt_xdp_v2_4_c.delivery_flag.size = 1

-- Parse: Delivery Flag
nyse_nationalequities_bqt_xdp_v2_4_c.delivery_flag.parse = TvbRange.uint

-- Display: Delivery Flag
nyse_nationalequities_bqt_xdp_v2_4_c.delivery_flag.labels = {
  [1] = "Delivery Flag: Heartbeat (1)",
  [10] = "Delivery Flag: Xdp Failover (10)",
  [11] = "Delivery Flag: Original Message (11)",
  [12] = "Delivery Flag: Sequence Number Reset Message (12)",
  [13] = "Delivery Flag: One Retransmission Packet (13)",
  [15] = "Delivery Flag: Retransmission Sequence Message (15)",
  [17] = "Delivery Flag: One Refresh Packet (17)",
  [18] = "Delivery Flag: Refresh Sequence Start (18)",
  [19] = "Delivery Flag: Refresh Sequence Message (19)",
  [20] = "Delivery Flag: Refresh Sequence End (20)",
  [21] = "Delivery Flag: Message Unavailable (21)",
}

nyse_nationalequities_bqt_xdp_v2_4_c.delivery_flag.display = function(value)
  return nyse_nationalequities_bqt_xdp_v2_4_c.delivery_flag.labels[value] or "Delivery Flag: Unknown("..value..")"
end

-- Dissect: Delivery Flag
nyse_nationalequities_bqt_xdp_v2_4_c.delivery_flag.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.delivery_flag.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.delivery_flag.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.delivery_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.delivery_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Seq Num: The end sequence number of the range of messages to be retransmitted.

nyse_nationalequities_bqt_xdp_v2_4_c.end_seq_num = {}

-- Size: End Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.end_seq_num.size = 4

-- Parse: End Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.end_seq_num.parse = TvbRange.le_uint

-- Display: End Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.end_seq_num.display = function(value)
  return "End Seq Num: "..value
end

-- Dissect: End Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.end_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.end_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.end_seq_num.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.end_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.end_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exchange Code: For listed equity markets, the market where this symbol is listed.

nyse_nationalequities_bqt_xdp_v2_4_c.exchange_code = {}

-- Size: Exchange Code
nyse_nationalequities_bqt_xdp_v2_4_c.exchange_code.size = 1

-- Display: Exchange Code
nyse_nationalequities_bqt_xdp_v2_4_c.exchange_code.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Exchange Code: No Value"
  end

  if value == "A" then
    return "Exchange Code: Nyse American (A)"
  end
  if value == "F" then
    return "Exchange Code: Txse (F)"
  end
  if value == "L" then
    return "Exchange Code: Ltse (L)"
  end
  if value == "M" then
    return "Exchange Code: Nyse Texas (M)"
  end
  if value == "N" then
    return "Exchange Code: Nyse (N)"
  end
  if value == "P" then
    return "Exchange Code: Nyse Arca (P)"
  end
  if value == "Q" then
    return "Exchange Code: Nasdaq (Q)"
  end
  if value == "V" then
    return "Exchange Code: Iex (V)"
  end
  if value == "Z" then
    return "Exchange Code: Cboe (Z)"
  end

  return "Exchange Code: Unknown("..value..")"
end

-- Dissect: Exchange Code
nyse_nationalequities_bqt_xdp_v2_4_c.exchange_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.exchange_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.exchange_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.exchange_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Day Time: The date and time when this Trade occurred at the participant firm, in seconds
-- since Jan 1, 1970 00:00:00 UTC.

nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time = {}

-- Size: Exec Day Time
nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time.size = 4

-- Parse: Exec Day Time
nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time.parse = TvbRange.le_uint

-- Dissect: Exec Day Time
nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.exec_day_time
  if nyse_nationalequities_bqt_xdp_v2_4_c.timestamp_format == 3 then field = omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.exec_day_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Day Time Ns: The nanosecond offset from the ExecutionDayTime.

nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time_ns = {}

-- Size: Exec Day Time Ns
nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time_ns.size = 4

-- Parse: Exec Day Time Ns
nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time_ns.parse = TvbRange.le_uint

-- Display: Exec Day Time Ns
nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time_ns.display = function(value)
  return "Exec Day Time Ns: "..value
end

-- Dissect: Exec Day Time Ns
nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time_ns.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time_ns.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time_ns.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time_ns.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.exec_day_time_ns, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fractional Consolidated Volume: The cumulative volume for the stock throughout the day, inclusive
-- of any fractional quantity. Implied scale is 6.

nyse_nationalequities_bqt_xdp_v2_4_c.fractional_consolidated_volume = {}

-- Size: Fractional Consolidated Volume
nyse_nationalequities_bqt_xdp_v2_4_c.fractional_consolidated_volume.size = 8

-- Parse: Fractional Consolidated Volume
nyse_nationalequities_bqt_xdp_v2_4_c.fractional_consolidated_volume.parse = TvbRange.le_uint64

-- Display: Fractional Consolidated Volume
nyse_nationalequities_bqt_xdp_v2_4_c.fractional_consolidated_volume.display = function(value)
  return "Fractional Consolidated Volume: "..value
end

-- Dissect: Fractional Consolidated Volume
nyse_nationalequities_bqt_xdp_v2_4_c.fractional_consolidated_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.fractional_consolidated_volume.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.fractional_consolidated_volume.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.fractional_consolidated_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.fractional_consolidated_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fractional Nyse Group Volume: The cumulative volume for the stock during the day, inclusive of
-- any fractional quantity. Implied scale is 6.

nyse_nationalequities_bqt_xdp_v2_4_c.fractional_nyse_group_volume = {}

-- Size: Fractional Nyse Group Volume
nyse_nationalequities_bqt_xdp_v2_4_c.fractional_nyse_group_volume.size = 8

-- Parse: Fractional Nyse Group Volume
nyse_nationalequities_bqt_xdp_v2_4_c.fractional_nyse_group_volume.parse = TvbRange.le_uint64

-- Display: Fractional Nyse Group Volume
nyse_nationalequities_bqt_xdp_v2_4_c.fractional_nyse_group_volume.display = function(value)
  return "Fractional Nyse Group Volume: "..value
end

-- Dissect: Fractional Nyse Group Volume
nyse_nationalequities_bqt_xdp_v2_4_c.fractional_nyse_group_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.fractional_nyse_group_volume.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.fractional_nyse_group_volume.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.fractional_nyse_group_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.fractional_nyse_group_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fractional Volume: The volume of the trade in shares, inclusive of any fractional quantity.
-- Implied scale is 6.

nyse_nationalequities_bqt_xdp_v2_4_c.fractional_volume = {}

-- Size: Fractional Volume
nyse_nationalequities_bqt_xdp_v2_4_c.fractional_volume.size = 8

-- Parse: Fractional Volume
nyse_nationalequities_bqt_xdp_v2_4_c.fractional_volume.parse = TvbRange.le_uint64

-- Display: Fractional Volume
nyse_nationalequities_bqt_xdp_v2_4_c.fractional_volume.display = function(value)
  return "Fractional Volume: "..value
end

-- Dissect: Fractional Volume
nyse_nationalequities_bqt_xdp_v2_4_c.fractional_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.fractional_volume.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.fractional_volume.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.fractional_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.fractional_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Halt Condition: The halt or other condition associated with the security status change.

nyse_nationalequities_bqt_xdp_v2_4_c.halt_condition = {}

-- Size: Halt Condition
nyse_nationalequities_bqt_xdp_v2_4_c.halt_condition.size = 1

-- Display: Halt Condition
nyse_nationalequities_bqt_xdp_v2_4_c.halt_condition.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Halt Condition: No Value"
  end

  if value == "~" then
    return "Halt Condition: Security Not Delayedhalted (~)"
  end
  if value == "D" then
    return "Halt Condition: News Released News Dissemination (D)"
  end
  if value == "I" then
    return "Halt Condition: Order Imbalance (I)"
  end
  if value == "P" then
    return "Halt Condition: News Pending (P)"
  end
  if value == "M" then
    return "Halt Condition: Luld Pause (M)"
  end
  if value == "X" then
    return "Halt Condition: Equipment Changeover (X)"
  end
  if value == "A" then
    return "Halt Condition: Sip Outage Material Sip Latency Or Extraordinary Market Activity (A)"
  end
  if value == "C" then
    return "Halt Condition: Regulatory Concern (C)"
  end
  if value == "E" then
    return "Halt Condition: Merger Effective (E)"
  end
  if value == "F" then
    return "Halt Condition: Etf Iiv Etf Component Prices Not Available (F)"
  end
  if value == "N" then
    return "Halt Condition: Corporate Action (N)"
  end
  if value == "O" then
    return "Halt Condition: New Security Offering (O)"
  end
  if value == "V" then
    return "Halt Condition: Primary Listing Exchange Discretionary Halt (V)"
  end
  if value == "6" then
    return "Halt Condition: Suspend Operational Halt (6)"
  end
  if value == "1" then
    return "Halt Condition: Market Wide Circuit Breaker Halt Level 1 (1)"
  end
  if value == "2" then
    return "Halt Condition: Market Wide Circuit Breaker Halt Level 2 (2)"
  end
  if value == "3" then
    return "Halt Condition: Market Wide Circuit Breaker Halt Level 3 (3)"
  end

  return "Halt Condition: Unknown("..value..")"
end

-- Dissect: Halt Condition
nyse_nationalequities_bqt_xdp_v2_4_c.halt_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.halt_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.halt_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.halt_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Id: ID of the originating Matching Engine partition to which this message applies.

nyse_nationalequities_bqt_xdp_v2_4_c.id = {}

-- Size: Id
nyse_nationalequities_bqt_xdp_v2_4_c.id.size = 4

-- Parse: Id
nyse_nationalequities_bqt_xdp_v2_4_c.id.parse = TvbRange.le_uint

-- Display: Id
nyse_nationalequities_bqt_xdp_v2_4_c.id.display = function(value)
  return "Id: "..value
end

-- Dissect: Id
nyse_nationalequities_bqt_xdp_v2_4_c.id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.id.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.id.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Seq Num: The last sequence number sent on the channel for any symbol. The refresh is the
-- state of the order book as of this sequence number.

nyse_nationalequities_bqt_xdp_v2_4_c.last_seq_num = {}

-- Size: Last Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.last_seq_num.size = 4

-- Parse: Last Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.last_seq_num.parse = TvbRange.le_uint

-- Display: Last Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.last_seq_num.display = function(value)
  return "Last Seq Num: "..value
end

-- Dissect: Last Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.last_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.last_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.last_seq_num.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.last_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.last_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Symbol Seq Num: The last symbol sequence number sent for this symbol. The refresh is the
-- symbol state of this symbol as of this symbol sequence number.

nyse_nationalequities_bqt_xdp_v2_4_c.last_symbol_seq_num = {}

-- Size: Last Symbol Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.last_symbol_seq_num.size = 4

-- Parse: Last Symbol Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.last_symbol_seq_num.parse = TvbRange.le_uint

-- Display: Last Symbol Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.last_symbol_seq_num.display = function(value)
  return "Last Symbol Seq Num: "..value
end

-- Dissect: Last Symbol Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.last_symbol_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.last_symbol_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.last_symbol_seq_num.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.last_symbol_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.last_symbol_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lot Size: Round lot size in shares.

nyse_nationalequities_bqt_xdp_v2_4_c.lot_size = {}

-- Size: Lot Size
nyse_nationalequities_bqt_xdp_v2_4_c.lot_size.size = 2

-- Parse: Lot Size
nyse_nationalequities_bqt_xdp_v2_4_c.lot_size.parse = TvbRange.le_uint

-- Display: Lot Size
nyse_nationalequities_bqt_xdp_v2_4_c.lot_size.display = function(value)
  return "Lot Size: "..value
end

-- Dissect: Lot Size
nyse_nationalequities_bqt_xdp_v2_4_c.lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.lot_size.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.lot_size.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.lot_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Id: The ID of the Originating Market.

nyse_nationalequities_bqt_xdp_v2_4_c.market_id = {}

-- Size: Market Id
nyse_nationalequities_bqt_xdp_v2_4_c.market_id.size = 2

-- Parse: Market Id
nyse_nationalequities_bqt_xdp_v2_4_c.market_id.parse = TvbRange.le_uint

-- Display: Market Id
nyse_nationalequities_bqt_xdp_v2_4_c.market_id.labels = {
  [1] = "Market Id: Nyse Equities (1)",
  [3] = "Market Id: Nyse Arca Equities (3)",
  [4] = "Market Id: Nyse Arca Options (4)",
  [5] = "Market Id: Nyse Bonds (5)",
  [8] = "Market Id: Nyse American Options (8)",
  [9] = "Market Id: Nyse American Equities (9)",
  [10] = "Market Id: Nyse National Equities (10)",
  [11] = "Market Id: Nyse Texas Equities (11)",
  [0] = "Market Id: Nyse Group Bqt (0)",
  [255] = "Market Id: Nyse Trf (255)",
}

nyse_nationalequities_bqt_xdp_v2_4_c.market_id.display = function(value)
  return nyse_nationalequities_bqt_xdp_v2_4_c.market_id.labels[value] or "Market Id: Unknown("..value..")"
end

-- Dissect: Market Id
nyse_nationalequities_bqt_xdp_v2_4_c.market_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.market_id.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.market_id.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.market_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.market_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Id Of Best Ask: The ID of the Originating Market for the Best Ask.

nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_best_ask = {}

-- Size: Market Id Of Best Ask
nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_best_ask.size = 2

-- Parse: Market Id Of Best Ask
nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_best_ask.parse = TvbRange.le_uint

-- Display: Market Id Of Best Ask
nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_best_ask.display = function(value)
  return "Market Id Of Best Ask: "..value
end

-- Dissect: Market Id Of Best Ask
nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_best_ask.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_best_ask.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_best_ask.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_best_ask.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.market_id_of_best_ask, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Id Of Best Bid: The ID of the Originating Market for the Best Bid.

nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_best_bid = {}

-- Size: Market Id Of Best Bid
nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_best_bid.size = 2

-- Parse: Market Id Of Best Bid
nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_best_bid.parse = TvbRange.le_uint

-- Display: Market Id Of Best Bid
nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_best_bid.display = function(value)
  return "Market Id Of Best Bid: "..value
end

-- Dissect: Market Id Of Best Bid
nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_best_bid.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_best_bid.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_best_bid.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_best_bid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.market_id_of_best_bid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Id Of Open Price: The ID of the Originating Market of the Open Price.

nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_open_price = {}

-- Size: Market Id Of Open Price
nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_open_price.size = 2

-- Parse: Market Id Of Open Price
nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_open_price.parse = TvbRange.le_uint

-- Display: Market Id Of Open Price
nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_open_price.display = function(value)
  return "Market Id Of Open Price: "..value
end

-- Dissect: Market Id Of Open Price
nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_open_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_open_price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_open_price.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_open_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.market_id_of_open_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market State: The current Market State, which this msg updates if the Security Status field
-- contains a Market State Code.

nyse_nationalequities_bqt_xdp_v2_4_c.market_state = {}

-- Size: Market State
nyse_nationalequities_bqt_xdp_v2_4_c.market_state.size = 1

-- Display: Market State
nyse_nationalequities_bqt_xdp_v2_4_c.market_state.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Market State: No Value"
  end

  if value == "P" then
    return "Market State: Pre Opening (P)"
  end
  if value == "N" then
    return "Market State: Overnight Session (N)"
  end
  if value == "E" then
    return "Market State: Early Session (E)"
  end
  if value == "O" then
    return "Market State: Core Session (O)"
  end
  if value == "L" then
    return "Market State: Late Session Non Nyse Only (L)"
  end
  if value == "X" then
    return "Market State: Closed (X)"
  end

  return "Market State: Unknown("..value..")"
end

-- Dissect: Market State
nyse_nationalequities_bqt_xdp_v2_4_c.market_state.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.market_state.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.market_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.market_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Count: The number of messages in this packet

nyse_nationalequities_bqt_xdp_v2_4_c.message_count = {}

-- Size: Message Count
nyse_nationalequities_bqt_xdp_v2_4_c.message_count.size = 1

-- Parse: Message Count
nyse_nationalequities_bqt_xdp_v2_4_c.message_count.parse = TvbRange.uint

-- Display: Message Count
nyse_nationalequities_bqt_xdp_v2_4_c.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nyse_nationalequities_bqt_xdp_v2_4_c.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.message_count.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.message_count.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Size: The size of this message in bytes

nyse_nationalequities_bqt_xdp_v2_4_c.message_size = {}

-- Size: Message Size
nyse_nationalequities_bqt_xdp_v2_4_c.message_size.size = 2

-- Parse: Message Size
nyse_nationalequities_bqt_xdp_v2_4_c.message_size.parse = TvbRange.le_uint

-- Display: Message Size
nyse_nationalequities_bqt_xdp_v2_4_c.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
nyse_nationalequities_bqt_xdp_v2_4_c.message_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.message_size.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.message_size.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.message_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: The type of this message

nyse_nationalequities_bqt_xdp_v2_4_c.message_type = {}

-- Size: Message Type
nyse_nationalequities_bqt_xdp_v2_4_c.message_type.size = 2

-- Parse: Message Type
nyse_nationalequities_bqt_xdp_v2_4_c.message_type.parse = TvbRange.le_uint

-- Display: Message Type
nyse_nationalequities_bqt_xdp_v2_4_c.message_type.labels = {
  [1] = "Message Type: Sequence Number Reset Message (1)",
  [2] = "Message Type: Source Time Reference Message (2)",
  [3] = "Message Type: Symbol Index Mapping Message (3)",
  [32] = "Message Type: Symbol Clear Message (32)",
  [34] = "Message Type: Security Status Message (34)",
  [10] = "Message Type: Retransmission Request Message (10)",
  [13] = "Message Type: Symbol Index Mapping Request Message (13)",
  [15] = "Message Type: Refresh Request Message (15)",
  [31] = "Message Type: Message Unavailable Message (31)",
  [35] = "Message Type: Refresh Header Message (35)",
  [11] = "Message Type: Request Response Message (11)",
  [12] = "Message Type: Heartbeat Response Message (12)",
  [142] = "Message Type: Best Quotes Message (142)",
  [143] = "Message Type: Consolidated Single Sided Quote Message (143)",
  [210] = "Message Type: Trf Fractional Trade Message (210)",
  [220] = "Message Type: Consolidated Trade Message (220)",
  [221] = "Message Type: Consolidated Trade Cancel Message (221)",
  [212] = "Message Type: Trf Fractional Trade Correction Message (212)",
  [222] = "Message Type: Consolidated Trade Correction Message (222)",
  [213] = "Message Type: Trf Fractional Prior Day Trade Message (213)",
  [214] = "Message Type: Trf Fractional Prior Day Trade Cancel Message (214)",
  [202] = "Message Type: Consolidated Fractional Stock Summary Message (202)",
  [201] = "Message Type: Consolidated Fractional Volume Message (201)",
}

nyse_nationalequities_bqt_xdp_v2_4_c.message_type.display = function(value)
  return nyse_nationalequities_bqt_xdp_v2_4_c.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nyse_nationalequities_bqt_xdp_v2_4_c.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.message_type.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.message_type.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mpv: The minimum increment for a trade price, in 100ths of a cent. Typically 1, or $0.0001, but
-- for some Tick Pilot stocks, can be 500, or $0.05.

nyse_nationalequities_bqt_xdp_v2_4_c.mpv = {}

-- Size: Mpv
nyse_nationalequities_bqt_xdp_v2_4_c.mpv.size = 2

-- Parse: Mpv
nyse_nationalequities_bqt_xdp_v2_4_c.mpv.parse = TvbRange.le_uint

-- Display: Mpv
nyse_nationalequities_bqt_xdp_v2_4_c.mpv.display = function(value)
  return "Mpv: "..value
end

-- Dissect: Mpv
nyse_nationalequities_bqt_xdp_v2_4_c.mpv.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.mpv.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.mpv.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.mpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.mpv, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nanoseconds: The nanosecond offset from the Send Time

nyse_nationalequities_bqt_xdp_v2_4_c.nanoseconds = {}

-- Size: Nanoseconds
nyse_nationalequities_bqt_xdp_v2_4_c.nanoseconds.size = 4

-- Parse: Nanoseconds
nyse_nationalequities_bqt_xdp_v2_4_c.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
nyse_nationalequities_bqt_xdp_v2_4_c.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
nyse_nationalequities_bqt_xdp_v2_4_c.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.nanoseconds.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.nanoseconds.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Next Source Seq Num: The sequence number in the next message for this symbol.

nyse_nationalequities_bqt_xdp_v2_4_c.next_source_seq_num = {}

-- Size: Next Source Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.next_source_seq_num.size = 4

-- Parse: Next Source Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.next_source_seq_num.parse = TvbRange.le_uint

-- Display: Next Source Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.next_source_seq_num.display = function(value)
  return "Next Source Seq Num: "..value
end

-- Dissect: Next Source Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.next_source_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.next_source_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.next_source_seq_num.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.next_source_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.next_source_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Num Close Prices: The number of Market ID/Official Close Price pairs. Values can be 0 - 1.

nyse_nationalequities_bqt_xdp_v2_4_c.num_close_prices = {}

-- Size: Num Close Prices
nyse_nationalequities_bqt_xdp_v2_4_c.num_close_prices.size = 1

-- Parse: Num Close Prices
nyse_nationalequities_bqt_xdp_v2_4_c.num_close_prices.parse = TvbRange.uint

-- Display: Num Close Prices
nyse_nationalequities_bqt_xdp_v2_4_c.num_close_prices.display = function(value)
  return "Num Close Prices: "..value
end

-- Dissect: Num Close Prices
nyse_nationalequities_bqt_xdp_v2_4_c.num_close_prices.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.num_close_prices.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.num_close_prices.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.num_close_prices.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.num_close_prices, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nyse Group High Price: The High price of the stock for the day. Use the Price scale from the
-- symbol mapping index.

nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_high_price = {}

-- Size: Nyse Group High Price
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_high_price.size = 4

-- Parse: Nyse Group High Price
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_high_price.parse = TvbRange.le_int

-- Display: Nyse Group High Price
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_high_price.display = function(value)
  return "Nyse Group High Price: "..value
end

-- Dissect: Nyse Group High Price
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_high_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_high_price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_high_price.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.nyse_group_high_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nyse Group Low Price: The Low price of the stock for the day. Use the Price scale from the symbol
-- mapping index.

nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_low_price = {}

-- Size: Nyse Group Low Price
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_low_price.size = 4

-- Parse: Nyse Group Low Price
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_low_price.parse = TvbRange.le_int

-- Display: Nyse Group Low Price
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_low_price.display = function(value)
  return "Nyse Group Low Price: "..value
end

-- Dissect: Nyse Group Low Price
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_low_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_low_price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_low_price.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.nyse_group_low_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nyse Group Market Id Of High Price: The ID of the Originating Market of the High Price.

nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_high_price = {}

-- Size: Nyse Group Market Id Of High Price
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_high_price.size = 2

-- Parse: Nyse Group Market Id Of High Price
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_high_price.parse = TvbRange.le_uint

-- Display: Nyse Group Market Id Of High Price
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_high_price.display = function(value)
  return "Nyse Group Market Id Of High Price: "..value
end

-- Dissect: Nyse Group Market Id Of High Price
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_high_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_high_price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_high_price.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.nyse_group_market_id_of_high_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nyse Group Market Id Of Low Price: The ID of the Originating Market of the Low Price.

nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_low_price = {}

-- Size: Nyse Group Market Id Of Low Price
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_low_price.size = 2

-- Parse: Nyse Group Market Id Of Low Price
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_low_price.parse = TvbRange.le_uint

-- Display: Nyse Group Market Id Of Low Price
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_low_price.display = function(value)
  return "Nyse Group Market Id Of Low Price: "..value
end

-- Dissect: Nyse Group Market Id Of Low Price
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_low_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_low_price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_low_price.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.nyse_group_market_id_of_low_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nyse Group Market Id Of The Close: The ID of the Originating Market of the Close Price.

nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_the_close = {}

-- Size: Nyse Group Market Id Of The Close
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_the_close.size = 2

-- Parse: Nyse Group Market Id Of The Close
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_the_close.parse = TvbRange.le_uint

-- Display: Nyse Group Market Id Of The Close
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_the_close.display = function(value)
  return "Nyse Group Market Id Of The Close: "..value
end

-- Dissect: Nyse Group Market Id Of The Close
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_the_close.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_the_close.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_the_close.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_the_close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.nyse_group_market_id_of_the_close, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Trade Id: The original Trade ID of trade being cancelled.

nyse_nationalequities_bqt_xdp_v2_4_c.original_trade_id = {}

-- Size: Original Trade Id
nyse_nationalequities_bqt_xdp_v2_4_c.original_trade_id.size = 4

-- Parse: Original Trade Id
nyse_nationalequities_bqt_xdp_v2_4_c.original_trade_id.parse = TvbRange.le_uint

-- Display: Original Trade Id
nyse_nationalequities_bqt_xdp_v2_4_c.original_trade_id.display = function(value)
  return "Original Trade Id: "..value
end

-- Dissect: Original Trade Id
nyse_nationalequities_bqt_xdp_v2_4_c.original_trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.original_trade_id.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.original_trade_id.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.original_trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.original_trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Size: The size of the packet in bytes, including this 16 byte packet header

nyse_nationalequities_bqt_xdp_v2_4_c.packet_size = {}

-- Size: Packet Size
nyse_nationalequities_bqt_xdp_v2_4_c.packet_size.size = 2

-- Parse: Packet Size
nyse_nationalequities_bqt_xdp_v2_4_c.packet_size.parse = TvbRange.le_uint

-- Display: Packet Size
nyse_nationalequities_bqt_xdp_v2_4_c.packet_size.display = function(value)
  return "Packet Size: "..value
end

-- Dissect: Packet Size
nyse_nationalequities_bqt_xdp_v2_4_c.packet_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.packet_size.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.packet_size.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.packet_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.packet_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Prev Close Price: The previous day's closing price for this security.

nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_price = {}

-- Size: Prev Close Price
nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_price.size = 4

-- Parse: Prev Close Price
nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_price.parse = TvbRange.le_int

-- Display: Prev Close Price
nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_price.display = function(value)
  return "Prev Close Price: "..value
end

-- Dissect: Prev Close Price
nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_price.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.prev_close_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Prev Close Volume: The previous day's closing volume for the security.

nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_volume = {}

-- Size: Prev Close Volume
nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_volume.size = 4

-- Parse: Prev Close Volume
nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_volume.parse = TvbRange.le_uint

-- Display: Prev Close Volume
nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_volume.display = function(value)
  return "Prev Close Volume: "..value
end

-- Dissect: Prev Close Volume
nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_volume.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_volume.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.prev_close_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: The price. Use the PriceScaleCode in the Symbol Mapping message.

nyse_nationalequities_bqt_xdp_v2_4_c.price = {}

-- Size: Price
nyse_nationalequities_bqt_xdp_v2_4_c.price.size = 4

-- Parse: Price
nyse_nationalequities_bqt_xdp_v2_4_c.price.parse = TvbRange.le_int

-- Display: Price
nyse_nationalequities_bqt_xdp_v2_4_c.price.display = function(value)
  return "Price: "..value
end

-- Dissect: Price
nyse_nationalequities_bqt_xdp_v2_4_c.price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.price.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price 1: Default value is 0. If securityStatus = A and this security is listed on this exchange,
-- then this field is the SSR Triggering Trade Price. If securityStatus = G or I, then this field is
-- the Indication Low Price.

nyse_nationalequities_bqt_xdp_v2_4_c.price_1 = {}

-- Size: Price 1
nyse_nationalequities_bqt_xdp_v2_4_c.price_1.size = 4

-- Parse: Price 1
nyse_nationalequities_bqt_xdp_v2_4_c.price_1.parse = TvbRange.le_int

-- Display: Price 1
nyse_nationalequities_bqt_xdp_v2_4_c.price_1.display = function(value)
  return "Price 1: "..value
end

-- Dissect: Price 1
nyse_nationalequities_bqt_xdp_v2_4_c.price_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.price_1.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.price_1.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.price_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price 2: Default value is 0. If securityStatus = G or I, then this field is the Indication High
-- Price.

nyse_nationalequities_bqt_xdp_v2_4_c.price_2 = {}

-- Size: Price 2
nyse_nationalequities_bqt_xdp_v2_4_c.price_2.size = 4

-- Parse: Price 2
nyse_nationalequities_bqt_xdp_v2_4_c.price_2.parse = TvbRange.le_int

-- Display: Price 2
nyse_nationalequities_bqt_xdp_v2_4_c.price_2.display = function(value)
  return "Price 2: "..value
end

-- Dissect: Price 2
nyse_nationalequities_bqt_xdp_v2_4_c.price_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.price_2.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.price_2.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.price_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Resolution: Minimum price increment: 0 - All Penny, 1 - Penny/Nickel, 5 - Nickel/Dime.

nyse_nationalequities_bqt_xdp_v2_4_c.price_resolution = {}

-- Size: Price Resolution
nyse_nationalequities_bqt_xdp_v2_4_c.price_resolution.size = 1

-- Parse: Price Resolution
nyse_nationalequities_bqt_xdp_v2_4_c.price_resolution.parse = TvbRange.uint

-- Display: Price Resolution
nyse_nationalequities_bqt_xdp_v2_4_c.price_resolution.labels = {
  [0] = "Price Resolution: All Penny (0)",
  [1] = "Price Resolution: Penny Nickel (1)",
  [5] = "Price Resolution: Nickel Dime (5)",
}

nyse_nationalequities_bqt_xdp_v2_4_c.price_resolution.display = function(value)
  return nyse_nationalequities_bqt_xdp_v2_4_c.price_resolution.labels[value] or "Price Resolution: Unknown("..value..")"
end

-- Dissect: Price Resolution
nyse_nationalequities_bqt_xdp_v2_4_c.price_resolution.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.price_resolution.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.price_resolution.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.price_resolution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price_resolution, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Scale Code: Specifies placement of the decimal point in price fields for this security.

nyse_nationalequities_bqt_xdp_v2_4_c.price_scale_code = {}

-- Size: Price Scale Code
nyse_nationalequities_bqt_xdp_v2_4_c.price_scale_code.size = 1

-- Parse: Price Scale Code
nyse_nationalequities_bqt_xdp_v2_4_c.price_scale_code.parse = TvbRange.uint

-- Store: Price Scale Code
nyse_nationalequities_bqt_xdp_v2_4_c.price_scale_code.current = nil

-- Generated: Price Scale Code
nyse_nationalequities_bqt_xdp_v2_4_c.price_scale_code.generated = function(value, range, packet, parent)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.price_scale_code.display(value)
  local price_scale_code = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price_scale_code, range, value, display)
  tree.set_generated(price_scale_code)
end

-- Display: Price Scale Code
nyse_nationalequities_bqt_xdp_v2_4_c.price_scale_code.labels = {
  [6] = "Price Scale Code: Low Priced Securities (6)",
  [4] = "Price Scale Code: Medium Priced Securities (4)",
  [3] = "Price Scale Code: High Priced Securities (3)",
}

nyse_nationalequities_bqt_xdp_v2_4_c.price_scale_code.display = function(value)
  return nyse_nationalequities_bqt_xdp_v2_4_c.price_scale_code.labels[value] or "Price Scale Code: Unknown("..value..")"
end

-- Dissect: Price Scale Code
nyse_nationalequities_bqt_xdp_v2_4_c.price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.price_scale_code.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.price_scale_code.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price_scale_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Primary Listing Market Official Close Price: The Official Close Price of the stock for the
-- originating market captured in the preceding Market ID field.

nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_close_price = {}

-- Size: Primary Listing Market Official Close Price
nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_close_price.size = 4

-- Parse: Primary Listing Market Official Close Price
nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_close_price.parse = TvbRange.le_int

-- Display: Primary Listing Market Official Close Price
nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_close_price.display = function(value)
  return "Primary Listing Market Official Close Price: "..value
end

-- Dissect: Primary Listing Market Official Close Price
nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_close_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_close_price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_close_price.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_close_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.primary_listing_market_official_close_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Primary Listing Market Official Open Price: The Opening price of the stock for the day received
-- from the listing market.

nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_open_price = {}

-- Size: Primary Listing Market Official Open Price
nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_open_price.size = 4

-- Parse: Primary Listing Market Official Open Price
nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_open_price.parse = TvbRange.le_int

-- Display: Primary Listing Market Official Open Price
nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_open_price.display = function(value)
  return "Primary Listing Market Official Open Price: "..value
end

-- Dissect: Primary Listing Market Official Open Price
nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_open_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_open_price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_open_price.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_open_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.primary_listing_market_official_open_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Prior Day Time: The date and time when this Trade occurred at the participant firm, in seconds
-- since Jan 1, 1970 00:00:00 UTC.

nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time = {}

-- Size: Prior Day Time
nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time.size = 4

-- Parse: Prior Day Time
nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time.parse = TvbRange.le_uint

-- Dissect: Prior Day Time
nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.prior_day_time
  if nyse_nationalequities_bqt_xdp_v2_4_c.timestamp_format == 3 then field = omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.prior_day_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Prior Day Time Ns: The nanosecond offset from the Prior Day Time

nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time_ns = {}

-- Size: Prior Day Time Ns
nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time_ns.size = 4

-- Parse: Prior Day Time Ns
nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time_ns.parse = TvbRange.le_uint

-- Display: Prior Day Time Ns
nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time_ns.display = function(value)
  return "Prior Day Time Ns: "..value
end

-- Dissect: Prior Day Time Ns
nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time_ns.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time_ns.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time_ns.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time_ns.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.prior_day_time_ns, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Id: The unique ID for this NYSE feed listed in the feed's client specification.

nyse_nationalequities_bqt_xdp_v2_4_c.product_id = {}

-- Size: Product Id
nyse_nationalequities_bqt_xdp_v2_4_c.product_id.size = 1

-- Parse: Product Id
nyse_nationalequities_bqt_xdp_v2_4_c.product_id.parse = TvbRange.uint

-- Display: Product Id
nyse_nationalequities_bqt_xdp_v2_4_c.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
nyse_nationalequities_bqt_xdp_v2_4_c.product_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.product_id.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.product_id.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.product_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Condition

nyse_nationalequities_bqt_xdp_v2_4_c.quote_condition = {}

-- Size: Quote Condition
nyse_nationalequities_bqt_xdp_v2_4_c.quote_condition.size = 1

-- Display: Quote Condition
nyse_nationalequities_bqt_xdp_v2_4_c.quote_condition.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Quote Condition: Empty Quote"
  end

  if value == "C" then
    return "Quote Condition: Closing (C)"
  end
  if value == "O" then
    return "Quote Condition: Opening Quote (O)"
  end
  if value == "R" then
    return "Quote Condition: Regular Quote (R)"
  end
  if value == "W" then
    return "Quote Condition: Slow On The Bid And Ask Due To Set Slow List (W)"
  end
  if value == 0 then
    return "Quote Condition: Empty Quote"
  end

  return "Quote Condition: Unknown("..value..")"
end

-- Dissect: Quote Condition
nyse_nationalequities_bqt_xdp_v2_4_c.quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.quote_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.quote_condition.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Quote Condition: Empty Quote"
  end

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.quote_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reason: Reason for this update

nyse_nationalequities_bqt_xdp_v2_4_c.reason = {}

-- Size: Reason
nyse_nationalequities_bqt_xdp_v2_4_c.reason.size = 1

-- Parse: Reason
nyse_nationalequities_bqt_xdp_v2_4_c.reason.parse = TvbRange.uint

-- Display: Reason
nyse_nationalequities_bqt_xdp_v2_4_c.reason.labels = {
  [0] = "Reason: New Trade (0)",
  [1] = "Reason: Trade Cancellation (1)",
  [2] = "Reason: Trade Error (2)",
  [3] = "Reason: Trade Correction (3)",
  [4] = "Reason: Closing End Trade Summary (4)",
}

nyse_nationalequities_bqt_xdp_v2_4_c.reason.display = function(value)
  return nyse_nationalequities_bqt_xdp_v2_4_c.reason.labels[value] or "Reason: Unknown("..value..")"
end

-- Dissect: Reason
nyse_nationalequities_bqt_xdp_v2_4_c.reason.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.reason.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.reason.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request Seq Num: The sequence number of the request message sent by the client. This can be used
-- by the client to couple this response with the original request message.

nyse_nationalequities_bqt_xdp_v2_4_c.request_seq_num = {}

-- Size: Request Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.request_seq_num.size = 4

-- Parse: Request Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.request_seq_num.parse = TvbRange.le_uint

-- Display: Request Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.request_seq_num.display = function(value)
  return "Request Seq Num: "..value
end

-- Dissect: Request Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.request_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.request_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.request_seq_num.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.request_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.request_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: This field is reserved for future use.

nyse_nationalequities_bqt_xdp_v2_4_c.reserved_1 = {}

-- Size: Reserved 1
nyse_nationalequities_bqt_xdp_v2_4_c.reserved_1.size = 1

-- Parse: Reserved 1
nyse_nationalequities_bqt_xdp_v2_4_c.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nyse_nationalequities_bqt_xdp_v2_4_c.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nyse_nationalequities_bqt_xdp_v2_4_c.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.reserved_1.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.reserved_1.parse(range):tohex(false, " ")
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 2: Reserved for future use. Disregard any content.

nyse_nationalequities_bqt_xdp_v2_4_c.reserved_2 = {}

-- Size: Reserved 2
nyse_nationalequities_bqt_xdp_v2_4_c.reserved_2.size = 2

-- Parse: Reserved 2
nyse_nationalequities_bqt_xdp_v2_4_c.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
nyse_nationalequities_bqt_xdp_v2_4_c.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
nyse_nationalequities_bqt_xdp_v2_4_c.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.reserved_2.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.reserved_2.parse(range):tohex(false, " ")
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Retransmit Method: The delivery method for the requested symbol index mapping information. Valid
-- values: 0 - deliver via UDP.

nyse_nationalequities_bqt_xdp_v2_4_c.retransmit_method = {}

-- Size: Retransmit Method
nyse_nationalequities_bqt_xdp_v2_4_c.retransmit_method.size = 1

-- Parse: Retransmit Method
nyse_nationalequities_bqt_xdp_v2_4_c.retransmit_method.parse = TvbRange.uint

-- Display: Retransmit Method
nyse_nationalequities_bqt_xdp_v2_4_c.retransmit_method.labels = {
  [0] = "Retransmit Method: Deliver Via Udp (0)",
}

nyse_nationalequities_bqt_xdp_v2_4_c.retransmit_method.display = function(value)
  return nyse_nationalequities_bqt_xdp_v2_4_c.retransmit_method.labels[value] or "Retransmit Method: Unknown("..value..")"
end

-- Dissect: Retransmit Method
nyse_nationalequities_bqt_xdp_v2_4_c.retransmit_method.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.retransmit_method.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.retransmit_method.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.retransmit_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.retransmit_method, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Round Lot: Round Lots Accepted: Y - Yes, N - No.

nyse_nationalequities_bqt_xdp_v2_4_c.round_lot = {}

-- Size: Round Lot
nyse_nationalequities_bqt_xdp_v2_4_c.round_lot.size = 1

-- Display: Round Lot
nyse_nationalequities_bqt_xdp_v2_4_c.round_lot.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Round Lot: No Value"
  end

  if value == "Y" then
    return "Round Lot: Yes (Y)"
  end
  if value == "N" then
    return "Round Lot: No (N)"
  end

  return "Round Lot: Unknown("..value..")"
end

-- Dissect: Round Lot
nyse_nationalequities_bqt_xdp_v2_4_c.round_lot.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.round_lot.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.round_lot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.round_lot, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seconds: The time when this packet was published to the multicast channel, in seconds since Jan
-- 1, 1970 00:00:00 UTC.

nyse_nationalequities_bqt_xdp_v2_4_c.seconds = {}

-- Size: Seconds
nyse_nationalequities_bqt_xdp_v2_4_c.seconds.size = 4

-- Parse: Seconds
nyse_nationalequities_bqt_xdp_v2_4_c.seconds.parse = TvbRange.le_uint

-- Dissect: Seconds
nyse_nationalequities_bqt_xdp_v2_4_c.seconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.seconds.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.seconds
  if nyse_nationalequities_bqt_xdp_v2_4_c.timestamp_format == 3 then field = omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Status: The new status that this security is transitioning to.

nyse_nationalequities_bqt_xdp_v2_4_c.security_status = {}

-- Size: Security Status
nyse_nationalequities_bqt_xdp_v2_4_c.security_status.size = 1

-- Display: Security Status
nyse_nationalequities_bqt_xdp_v2_4_c.security_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Status: No Value"
  end

  if value == "4" then
    return "Security Status: Trading Halt (4)"
  end
  if value == "5" then
    return "Security Status: Resume (5)"
  end
  if value == "6" then
    return "Security Status: Suspend Operational Halt (6)"
  end
  if value == "A" then
    return "Security Status: Short Sale Restriction Activated Day 1 (A)"
  end
  if value == "C" then
    return "Security Status: Short Sale Restriction Continued Day 2 (C)"
  end
  if value == "D" then
    return "Security Status: Short Sale Restriction Deactivated (D)"
  end
  if value == "P" then
    return "Security Status: Pre Opening (P)"
  end
  if value == "B" then
    return "Security Status: Begin Accepting Orders (B)"
  end
  if value == "N" then
    return "Security Status: Overnight Session (N)"
  end
  if value == "E" then
    return "Security Status: Early Session (E)"
  end
  if value == "O" then
    return "Security Status: Core Session (O)"
  end
  if value == "L" then
    return "Security Status: Late Session Non Nyse Only (L)"
  end
  if value == "X" then
    return "Security Status: Closed (X)"
  end
  if value == "I" then
    return "Security Status: Halt Resume Price Indication (I)"
  end
  if value == "G" then
    return "Security Status: Pre Opening Price Indication (G)"
  end

  return "Security Status: Unknown("..value..")"
end

-- Dissect: Security Status
nyse_nationalequities_bqt_xdp_v2_4_c.security_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.security_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.security_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Type: Type of Security used by Pillar-powered markets.

nyse_nationalequities_bqt_xdp_v2_4_c.security_type = {}

-- Size: Security Type
nyse_nationalequities_bqt_xdp_v2_4_c.security_type.size = 1

-- Display: Security Type
nyse_nationalequities_bqt_xdp_v2_4_c.security_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Type: No Value"
  end

  if value == "A" then
    return "Security Type: American Depositary Receipts (A)"
  end
  if value == "C" then
    return "Security Type: Common Stock (C)"
  end
  if value == "D" then
    return "Security Type: Debentures (D)"
  end
  if value == "E" then
    return "Security Type: Exchange Traded Funds (E)"
  end
  if value == "F" then
    return "Security Type: Foreign (F)"
  end
  if value == "H" then
    return "Security Type: American Depositary Shares (H)"
  end
  if value == "I" then
    return "Security Type: Units (I)"
  end
  if value == "L" then
    return "Security Type: Index Linked Notes (L)"
  end
  if value == "M" then
    return "Security Type: Other Blank (M)"
  end
  if value == "O" then
    return "Security Type: Ordinary Shares (O)"
  end
  if value == "P" then
    return "Security Type: Preferred Stock (P)"
  end
  if value == "R" then
    return "Security Type: Rights (R)"
  end
  if value == "S" then
    return "Security Type: Shares Of Beneficial Interest (S)"
  end
  if value == "T" then
    return "Security Type: Test (T)"
  end
  if value == "U" then
    return "Security Type: Closed End Fund (U)"
  end
  if value == "W" then
    return "Security Type: Warrants (W)"
  end

  return "Security Type: Unknown("..value..")"
end

-- Dissect: Security Type
nyse_nationalequities_bqt_xdp_v2_4_c.security_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.security_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.security_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: The message sequence number of the first message in this packet

nyse_nationalequities_bqt_xdp_v2_4_c.sequence_number = {}

-- Size: Sequence Number
nyse_nationalequities_bqt_xdp_v2_4_c.sequence_number.size = 4

-- Parse: Sequence Number
nyse_nationalequities_bqt_xdp_v2_4_c.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
nyse_nationalequities_bqt_xdp_v2_4_c.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nyse_nationalequities_bqt_xdp_v2_4_c.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.sequence_number.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.sequence_number.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session State: Unused. Defaulted to 0x00.

nyse_nationalequities_bqt_xdp_v2_4_c.session_state = {}

-- Size: Session State
nyse_nationalequities_bqt_xdp_v2_4_c.session_state.size = 1

-- Display: Session State
nyse_nationalequities_bqt_xdp_v2_4_c.session_state.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Session State: No Value"
  end

  return "Session State: "..value
end

-- Dissect: Session State
nyse_nationalequities_bqt_xdp_v2_4_c.session_state.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.session_state.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.session_state.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Session State: No Value"
  end

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.session_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: The side of the order - Buy/Sell.

nyse_nationalequities_bqt_xdp_v2_4_c.side = {}

-- Size: Side
nyse_nationalequities_bqt_xdp_v2_4_c.side.size = 1

-- Display: Side
nyse_nationalequities_bqt_xdp_v2_4_c.side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Side: No Value"
  end

  if value == "B" then
    return "Side: Buy (B)"
  end
  if value == "S" then
    return "Side: Sell Offer (S)"
  end

  return "Side: Unknown("..value..")"
end

-- Dissect: Side
nyse_nationalequities_bqt_xdp_v2_4_c.side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Id: The ID of the client requesting this retransmission. All trailing characters should be
-- NULL.

nyse_nationalequities_bqt_xdp_v2_4_c.source_id = {}

-- Size: Source Id
nyse_nationalequities_bqt_xdp_v2_4_c.source_id.size = 10

-- Display: Source Id
nyse_nationalequities_bqt_xdp_v2_4_c.source_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Source Id: No Value"
  end

  return "Source Id: "..value
end

-- Dissect: Source Id
nyse_nationalequities_bqt_xdp_v2_4_c.source_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.source_id.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.source_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.source_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Time: The time when this msg was generated by the NYSE Pillar TRF platform, in seconds
-- since Jan 1, 1970 00:00:00 UTC.

nyse_nationalequities_bqt_xdp_v2_4_c.source_time = {}

-- Size: Source Time
nyse_nationalequities_bqt_xdp_v2_4_c.source_time.size = 4

-- Parse: Source Time
nyse_nationalequities_bqt_xdp_v2_4_c.source_time.parse = TvbRange.le_uint

-- Store: Source Time
nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = nil

-- Generated: Source Time
nyse_nationalequities_bqt_xdp_v2_4_c.source_time.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.source_time
  if nyse_nationalequities_bqt_xdp_v2_4_c.timestamp_format == 3 then field = omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.source_time_utc end
  local source_time = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(source_time)
end

-- Dissect: Source Time
nyse_nationalequities_bqt_xdp_v2_4_c.source_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.source_time.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.source_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.source_time
  if nyse_nationalequities_bqt_xdp_v2_4_c.timestamp_format == 3 then field = omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.source_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Time Ns: The nanosecond offset from the Source Time

nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns = {}

-- Size: Source Time Ns
nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.size = 4

-- Parse: Source Time Ns
nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.parse = TvbRange.le_uint

-- Display: Source Time Ns
nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.display = function(value)
  return "Source Time Ns: "..value
end

-- Dissect: Source Time Ns
nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.source_time_ns, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ssr State: The current SSR state, which this msg updates if the Security Status field contains an
-- SSR Code.

nyse_nationalequities_bqt_xdp_v2_4_c.ssr_state = {}

-- Size: Ssr State
nyse_nationalequities_bqt_xdp_v2_4_c.ssr_state.size = 1

-- Display: Ssr State
nyse_nationalequities_bqt_xdp_v2_4_c.ssr_state.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ssr State: No Value"
  end

  if value == "~" then
    return "Ssr State: No Short Sale Restriction In Effect (~)"
  end
  if value == "E" then
    return "Ssr State: Short Sale Restriction In Effect (E)"
  end

  return "Ssr State: Unknown("..value..")"
end

-- Dissect: Ssr State
nyse_nationalequities_bqt_xdp_v2_4_c.ssr_state.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.ssr_state.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.ssr_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.ssr_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ssr Triggering Exchange Id: This field is only populated when securityStatus = A and this
-- security is listed on this exchange. Otherwise it is defaulted to 0x20.

nyse_nationalequities_bqt_xdp_v2_4_c.ssr_triggering_exchange_id = {}

-- Size: Ssr Triggering Exchange Id
nyse_nationalequities_bqt_xdp_v2_4_c.ssr_triggering_exchange_id.size = 1

-- Display: Ssr Triggering Exchange Id
nyse_nationalequities_bqt_xdp_v2_4_c.ssr_triggering_exchange_id.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ssr Triggering Exchange Id: No Value"
  end

  if value == "A" then
    return "Ssr Triggering Exchange Id: Nyse American (A)"
  end
  if value == "B" then
    return "Ssr Triggering Exchange Id: Nasdaq Omx Tx (B)"
  end
  if value == "C" then
    return "Ssr Triggering Exchange Id: Nyse National (C)"
  end
  if value == "D" then
    return "Ssr Triggering Exchange Id: Finra (D)"
  end
  if value == "F" then
    return "Ssr Triggering Exchange Id: Txse (F)"
  end
  if value == "G" then
    return "Ssr Triggering Exchange Id: 24X (G)"
  end
  if value == "H" then
    return "Ssr Triggering Exchange Id: Miax Pearl (H)"
  end
  if value == "I" then
    return "Ssr Triggering Exchange Id: Nasdaq Ise (I)"
  end
  if value == "J" then
    return "Ssr Triggering Exchange Id: Cboe Edga (J)"
  end
  if value == "K" then
    return "Ssr Triggering Exchange Id: Cboe Edgx (K)"
  end
  if value == "L" then
    return "Ssr Triggering Exchange Id: Ltse (L)"
  end
  if value == "M" then
    return "Ssr Triggering Exchange Id: Nyse Texas (M)"
  end
  if value == "N" then
    return "Ssr Triggering Exchange Id: Nyse (N)"
  end
  if value == "P" then
    return "Ssr Triggering Exchange Id: Nyse Arca (P)"
  end
  if value == "Q" then
    return "Ssr Triggering Exchange Id: Nasdaq (Q)"
  end
  if value == "T" then
    return "Ssr Triggering Exchange Id: Nasdaq Omx (T)"
  end
  if value == "U" then
    return "Ssr Triggering Exchange Id: Memx (U)"
  end
  if value == "V" then
    return "Ssr Triggering Exchange Id: Iex (V)"
  end
  if value == "W" then
    return "Ssr Triggering Exchange Id: Cbsx (W)"
  end
  if value == "X" then
    return "Ssr Triggering Exchange Id: Nasdaq Omx Psx (X)"
  end
  if value == "Y" then
    return "Ssr Triggering Exchange Id: Cboe Byx (Y)"
  end
  if value == "Z" then
    return "Ssr Triggering Exchange Id: Cboe Bzx (Z)"
  end
  if value == " " then
    return "Ssr Triggering Exchange Id: No Value (<whitespace>)"
  end

  return "Ssr Triggering Exchange Id: Unknown("..value..")"
end

-- Dissect: Ssr Triggering Exchange Id
nyse_nationalequities_bqt_xdp_v2_4_c.ssr_triggering_exchange_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.ssr_triggering_exchange_id.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.ssr_triggering_exchange_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.ssr_triggering_exchange_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ssr Triggering Volume: Default value is 0. This field is only populated when securityStatus = A
-- and this security is listed on this exchange.

nyse_nationalequities_bqt_xdp_v2_4_c.ssr_triggering_volume = {}

-- Size: Ssr Triggering Volume
nyse_nationalequities_bqt_xdp_v2_4_c.ssr_triggering_volume.size = 4

-- Parse: Ssr Triggering Volume
nyse_nationalequities_bqt_xdp_v2_4_c.ssr_triggering_volume.parse = TvbRange.le_uint

-- Display: Ssr Triggering Volume
nyse_nationalequities_bqt_xdp_v2_4_c.ssr_triggering_volume.display = function(value)
  return "Ssr Triggering Volume: "..value
end

-- Dissect: Ssr Triggering Volume
nyse_nationalequities_bqt_xdp_v2_4_c.ssr_triggering_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.ssr_triggering_volume.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.ssr_triggering_volume.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.ssr_triggering_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.ssr_triggering_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status: The reason why the request was rejected.

nyse_nationalequities_bqt_xdp_v2_4_c.status = {}

-- Size: Status
nyse_nationalequities_bqt_xdp_v2_4_c.status.size = 1

-- Display: Status
nyse_nationalequities_bqt_xdp_v2_4_c.status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Status: No Value"
  end

  if value == "0" then
    return "Status: Message Was Accepted (0)"
  end
  if value == "1" then
    return "Status: Rejected Due To An Invalid Source Id (1)"
  end
  if value == "3" then
    return "Status: Rejected Due To Maximum Sequence Range See Threshold Limits (3)"
  end
  if value == "4" then
    return "Status: Rejected Due To Maximum Request In A Day (4)"
  end
  if value == "5" then
    return "Status: Rejected Due To Maximum Number Of Refresh Requests In A Day (5)"
  end
  if value == "6" then
    return "Status: Rejected Request Message Seq Num Ttl Time To Live Is Too Old Use Refresh To Recover Current State If Necessary (6)"
  end
  if value == "7" then
    return "Status: Rejected Due To An Invalid Channel Id (7)"
  end
  if value == "8" then
    return "Status: Rejected Due To An Invalid Product Id (8)"
  end
  if value == "9" then
    return "Status: Rejected Due To 1 Invalid Msg Type Or 2 Mismatch Between Msg Type And Msg Size (9)"
  end

  return "Status: Unknown("..value..")"
end

-- Dissect: Status
nyse_nationalequities_bqt_xdp_v2_4_c.status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: Null-terminated ASCII symbol in NYSE Symbology.

nyse_nationalequities_bqt_xdp_v2_4_c.symbol = {}

-- Size: Symbol
nyse_nationalequities_bqt_xdp_v2_4_c.symbol.size = 11

-- Display: Symbol
nyse_nationalequities_bqt_xdp_v2_4_c.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
nyse_nationalequities_bqt_xdp_v2_4_c.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.symbol.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Index: The unique ID of the symbol in the Symbol Index msg

nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index = {}

-- Size: Symbol Index
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.size = 4

-- Parse: Symbol Index
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.parse = TvbRange.le_uint

-- Lookup: Symbol Index
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.lookup = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.display(value, buffer, offset, packet, parent)

  if not show.records then
    nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.current = nil
    tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.symbol_index, range, value, display)

    return offset + length, value
  end

  -- Lookup Symbol Index Mapping Message record
  local record = nyse_nationalequities_bqt_xdp_v2_4_c.conversation.current.symbol_index_mapping_message[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.current = record

  local field_tree = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.symbol_index, range, value, display)

  if record ~= nil then
    if record.symbol ~= nil then
      local entry_symbol = tree.add(field_tree, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.symbol, record.symbol)
      tree.set_generated(entry_symbol)
    end
    if record.price_scale_code ~= nil then
      local entry_price_scale_code = tree.add(field_tree, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price_scale_code, record.price_scale_code)
      tree.set_generated(entry_price_scale_code)
    end
  end

  return offset + length, value, record
end

-- Display: Symbol Index
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.display = function(value)
  return "Symbol Index: "..value
end

-- Dissect: Symbol Index
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.symbol_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Seq Num: The symbol sequence number.

nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_num = {}

-- Size: Symbol Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_num.size = 4

-- Parse: Symbol Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_num.parse = TvbRange.le_uint

-- Display: Symbol Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_num.display = function(value)
  return "Symbol Seq Num: "..value
end

-- Dissect: Symbol Seq Num
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_num.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.symbol_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Seq Number: The unique ID of this message in the sequence of messages published for this
-- specific symbol.

nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_number = {}

-- Size: Symbol Seq Number
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_number.size = 4

-- Parse: Symbol Seq Number
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_number.parse = TvbRange.le_uint

-- Display: Symbol Seq Number
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_number.display = function(value)
  return "Symbol Seq Number: "..value
end

-- Dissect: Symbol Seq Number
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_number.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_number.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_number.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.symbol_seq_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- System Id: ID of the Originating matching engine server.

nyse_nationalequities_bqt_xdp_v2_4_c.system_id = {}

-- Size: System Id
nyse_nationalequities_bqt_xdp_v2_4_c.system_id.size = 1

-- Parse: System Id
nyse_nationalequities_bqt_xdp_v2_4_c.system_id.parse = TvbRange.uint

-- Display: System Id
nyse_nationalequities_bqt_xdp_v2_4_c.system_id.display = function(value)
  return "System Id: "..value
end

-- Dissect: System Id
nyse_nationalequities_bqt_xdp_v2_4_c.system_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.system_id.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.system_id.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.system_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.system_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time: Default value is 0. Format: HHMMSSmmm (mmm = milliseconds). If securityStatus = A and this
-- security is listed on this exchange, then this field is the SSR Trigger Time.

nyse_nationalequities_bqt_xdp_v2_4_c.time = {}

-- Size: Time
nyse_nationalequities_bqt_xdp_v2_4_c.time.size = 4

-- Parse: Time
nyse_nationalequities_bqt_xdp_v2_4_c.time.parse = TvbRange.le_uint

-- Display: Time
nyse_nationalequities_bqt_xdp_v2_4_c.time.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Time: Not Applicable"
  end

  local hour = math.floor(value / 10000000)
  local minute = math.floor(value / 100000) % 100
  local second = math.floor(value / 1000) % 100
  local millisecond = value % 1000

  return string.format("Time: %02d:%02d:%02d.%03d", hour, minute, second, millisecond)
end

-- Dissect: Time
nyse_nationalequities_bqt_xdp_v2_4_c.time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.time.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.time.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Refresh Pkts: The total number of refresh packets you should expect in the update.

nyse_nationalequities_bqt_xdp_v2_4_c.total_refresh_pkts = {}

-- Size: Total Refresh Pkts
nyse_nationalequities_bqt_xdp_v2_4_c.total_refresh_pkts.size = 2

-- Parse: Total Refresh Pkts
nyse_nationalequities_bqt_xdp_v2_4_c.total_refresh_pkts.parse = TvbRange.le_uint

-- Display: Total Refresh Pkts
nyse_nationalequities_bqt_xdp_v2_4_c.total_refresh_pkts.display = function(value)
  return "Total Refresh Pkts: "..value
end

-- Dissect: Total Refresh Pkts
nyse_nationalequities_bqt_xdp_v2_4_c.total_refresh_pkts.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.total_refresh_pkts.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.total_refresh_pkts.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.total_refresh_pkts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.total_refresh_pkts, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Cond 1: Settlement related conditions.

nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_1 = {}

-- Size: Trade Cond 1
nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_1.size = 1

-- Display: Trade Cond 1
nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_1.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Cond 1: No Value"
  end

  if value == "@" then
    return "Trade Cond 1: Regular Sale (@)"
  end
  if value == " " then
    return "Trade Cond 1: Regular Sale Trf Only (<whitespace>)"
  end
  if value == "C" then
    return "Trade Cond 1: Cash Trf Or Texas Only (C)"
  end
  if value == "R" then
    return "Trade Cond 1: Seller Trf Only (R)"
  end

  return "Trade Cond 1: Unknown("..value..")"
end

-- Dissect: Trade Cond 1
nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_1.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trade_cond_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Cond 2: The reason for Trade Through Exemptions.

nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_2 = {}

-- Size: Trade Cond 2
nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_2.size = 1

-- Display: Trade Cond 2
nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_2.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Cond 2: No Value"
  end

  if value == " " then
    return "Trade Cond 2: Na (<whitespace>)"
  end
  if value == "F" then
    return "Trade Cond 2: Intermarket Sweep Order (F)"
  end
  if value == "O" then
    return "Trade Cond 2: Market Center Opening Trade (O)"
  end
  if value == "4" then
    return "Trade Cond 2: Derivatively Priced Trf Only (4)"
  end
  if value == "5" then
    return "Trade Cond 2: Reopening Trade (5)"
  end
  if value == "6" then
    return "Trade Cond 2: Market Center Closing Trade (6)"
  end
  if value == "7" then
    return "Trade Cond 2: Qualified Contingent Trade Trf Or Texas Only (7)"
  end
  if value == "9" then
    return "Trade Cond 2: Corrected Consolidated Close (9)"
  end

  return "Trade Cond 2: Unknown("..value..")"
end

-- Dissect: Trade Cond 2
nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_2.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trade_cond_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Cond 3: Extended hours/sequencing related conditions.

nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_3 = {}

-- Size: Trade Cond 3
nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_3.size = 1

-- Display: Trade Cond 3
nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_3.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Cond 3: No Value"
  end

  if value == " " then
    return "Trade Cond 3: Na (<whitespace>)"
  end
  if value == "T" then
    return "Trade Cond 3: Extended Hours Trade (T)"
  end
  if value == "U" then
    return "Trade Cond 3: Extended Hours Sold Out Of Sequence (U)"
  end
  if value == "Z" then
    return "Trade Cond 3: Sold (Z)"
  end

  return "Trade Cond 3: Unknown("..value..")"
end

-- Dissect: Trade Cond 3
nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_3.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_3.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trade_cond_3, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Cond 4: SRO Required Detail.

nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_4 = {}

-- Size: Trade Cond 4
nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_4.size = 1

-- Display: Trade Cond 4
nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_4.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Cond 4: No Value"
  end

  if value == " " then
    return "Trade Cond 4: Na (<whitespace>)"
  end
  if value == "I" then
    return "Trade Cond 4: Odd Lot Trade (I)"
  end
  if value == "M" then
    return "Trade Cond 4: Official Closing Price (M)"
  end
  if value == "Q" then
    return "Trade Cond 4: Official Open Price (Q)"
  end
  if value == "V" then
    return "Trade Cond 4: Contingent Trade Trf Or Texas Only (V)"
  end
  if value == "P" then
    return "Trade Cond 4: Prior Reference Price Trf Only (P)"
  end
  if value == "W" then
    return "Trade Cond 4: Weighted Average Price Trf Only (W)"
  end

  return "Trade Cond 4: Unknown("..value..")"
end

-- Dissect: Trade Cond 4
nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_4.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_4.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trade_cond_4, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Condition 1: Settlement related conditions.

nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_1 = {}

-- Size: Trade Condition 1
nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_1.size = 1

-- Display: Trade Condition 1
nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_1.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Condition 1: No Value"
  end

  if value == "@" then
    return "Trade Condition 1: Regular Sale (@)"
  end
  if value == " " then
    return "Trade Condition 1: Regular Sale For Trf (<whitespace>)"
  end
  if value == "C" then
    return "Trade Condition 1: Cash Trf Or Texas Only (C)"
  end
  if value == "R" then
    return "Trade Condition 1: Seller Trf Only (R)"
  end

  return "Trade Condition 1: Unknown("..value..")"
end

-- Dissect: Trade Condition 1
nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_1.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trade_condition_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Condition 2: The reason for Trade Through Exemptions.

nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_2 = {}

-- Size: Trade Condition 2
nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_2.size = 1

-- Display: Trade Condition 2
nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_2.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Condition 2: No Value"
  end

  if value == " " then
    return "Trade Condition 2: Na (<whitespace>)"
  end
  if value == "F" then
    return "Trade Condition 2: Intermarket Sweep Order (F)"
  end
  if value == "O" then
    return "Trade Condition 2: Market Center Opening Trade (O)"
  end
  if value == "4" then
    return "Trade Condition 2: Derivatively Priced Trf Only (4)"
  end
  if value == "5" then
    return "Trade Condition 2: Market Center Reopening Trade (5)"
  end
  if value == "6" then
    return "Trade Condition 2: Market Center Closing Trade (6)"
  end
  if value == "7" then
    return "Trade Condition 2: Qualified Contingent Trade Trf Or Texas Only (7)"
  end
  if value == "9" then
    return "Trade Condition 2: Corrected Last Sale Price (9)"
  end

  return "Trade Condition 2: Unknown("..value..")"
end

-- Dissect: Trade Condition 2
nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_2.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trade_condition_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Condition 3: Extended hours/sequencing related conditions.

nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_3 = {}

-- Size: Trade Condition 3
nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_3.size = 1

-- Display: Trade Condition 3
nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_3.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Condition 3: No Value"
  end

  if value == " " then
    return "Trade Condition 3: Na (<whitespace>)"
  end
  if value == "T" then
    return "Trade Condition 3: Extended Hours Trade (T)"
  end
  if value == "U" then
    return "Trade Condition 3: Extended Hours Sold Out Of Sequence (U)"
  end
  if value == "Z" then
    return "Trade Condition 3: Sold (Z)"
  end

  return "Trade Condition 3: Unknown("..value..")"
end

-- Dissect: Trade Condition 3
nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_3.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_3.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trade_condition_3, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Condition 4: SRO Required Detail.

nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_4 = {}

-- Size: Trade Condition 4
nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_4.size = 1

-- Display: Trade Condition 4
nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_4.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Condition 4: No Value"
  end

  if value == "@" then
    return "Trade Condition 4: Regular Sale (@)"
  end
  if value == " " then
    return "Trade Condition 4: Na (<whitespace>)"
  end
  if value == "I" then
    return "Trade Condition 4: Odd Lot Trade (I)"
  end
  if value == "M" then
    return "Trade Condition 4: Official Closing Price (M)"
  end
  if value == "Q" then
    return "Trade Condition 4: Official Open Price (Q)"
  end
  if value == "V" then
    return "Trade Condition 4: Contingent Trade Trf Or Texas Only (V)"
  end
  if value == "P" then
    return "Trade Condition 4: Prior Reference Price Trf Only (P)"
  end
  if value == "W" then
    return "Trade Condition 4: Weighted Average Price Trf Only (W)"
  end

  return "Trade Condition 4: Unknown("..value..")"
end

-- Dissect: Trade Condition 4
nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_4.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_4.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trade_condition_4, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Id: Unique identifier for this trade.

nyse_nationalequities_bqt_xdp_v2_4_c.trade_id = {}

-- Size: Trade Id
nyse_nationalequities_bqt_xdp_v2_4_c.trade_id.size = 4

-- Parse: Trade Id
nyse_nationalequities_bqt_xdp_v2_4_c.trade_id.parse = TvbRange.le_uint

-- Display: Trade Id
nyse_nationalequities_bqt_xdp_v2_4_c.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
nyse_nationalequities_bqt_xdp_v2_4_c.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.trade_id.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.trade_id.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unit Of Trade: This field specifies the security Unit of Trade in shares. Valid values are 1, 10,
-- 50 and 100.

nyse_nationalequities_bqt_xdp_v2_4_c.unit_of_trade = {}

-- Size: Unit Of Trade
nyse_nationalequities_bqt_xdp_v2_4_c.unit_of_trade.size = 2

-- Parse: Unit Of Trade
nyse_nationalequities_bqt_xdp_v2_4_c.unit_of_trade.parse = TvbRange.le_uint

-- Display: Unit Of Trade
nyse_nationalequities_bqt_xdp_v2_4_c.unit_of_trade.display = function(value)
  return "Unit Of Trade: "..value
end

-- Dissect: Unit Of Trade
nyse_nationalequities_bqt_xdp_v2_4_c.unit_of_trade.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.unit_of_trade.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.unit_of_trade.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.unit_of_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.unit_of_trade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume: The order quantity in shares.

nyse_nationalequities_bqt_xdp_v2_4_c.volume = {}

-- Size: Volume
nyse_nationalequities_bqt_xdp_v2_4_c.volume.size = 4

-- Parse: Volume
nyse_nationalequities_bqt_xdp_v2_4_c.volume.parse = TvbRange.le_uint

-- Display: Volume
nyse_nationalequities_bqt_xdp_v2_4_c.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nyse_nationalequities_bqt_xdp_v2_4_c.volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.volume.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.volume.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Price Calculate

nyse_nationalequities_bqt_xdp_v2_4_c.ask_price_calculate = {}

-- Display: Ask Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.ask_price_calculate.display = function(value)
  return "Ask Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Ask Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.ask_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.ask_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.ask_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.ask_price_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_bqt_xdp_v2_4_c.ask_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.ask_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Ask Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.ask_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_bqt_xdp_v2_4_c.format_decimals then
    local record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_bqt_xdp_v2_4_c.ask_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_bqt_xdp_v2_4_c.ask_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Bid Price Calculate

nyse_nationalequities_bqt_xdp_v2_4_c.bid_price_calculate = {}

-- Display: Bid Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.bid_price_calculate.display = function(value)
  return "Bid Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Bid Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.bid_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.bid_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.bid_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.bid_price_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_bqt_xdp_v2_4_c.bid_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.bid_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Bid Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.bid_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_bqt_xdp_v2_4_c.format_decimals then
    local record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_bqt_xdp_v2_4_c.bid_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_bqt_xdp_v2_4_c.bid_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Consolidated First Price Calculate

nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_first_price_calculate = {}

-- Display: Consolidated First Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_first_price_calculate.display = function(value)
  return "Consolidated First Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Consolidated First Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_first_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_first_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_first_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_first_price_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_first_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_first_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Consolidated First Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_first_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_bqt_xdp_v2_4_c.format_decimals then
    local record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_first_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_first_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Consolidated High Price Calculate

nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_high_price_calculate = {}

-- Display: Consolidated High Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_high_price_calculate.display = function(value)
  return "Consolidated High Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Consolidated High Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_high_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_high_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_high_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_high_price_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_high_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_high_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Consolidated High Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_high_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_bqt_xdp_v2_4_c.format_decimals then
    local record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_high_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_high_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Consolidated Last Price Calculate

nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_last_price_calculate = {}

-- Display: Consolidated Last Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_last_price_calculate.display = function(value)
  return "Consolidated Last Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Consolidated Last Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_last_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_last_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_last_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_last_price_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_last_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_last_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Consolidated Last Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_last_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_bqt_xdp_v2_4_c.format_decimals then
    local record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_last_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_last_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Consolidated Low Price Calculate

nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_low_price_calculate = {}

-- Display: Consolidated Low Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_low_price_calculate.display = function(value)
  return "Consolidated Low Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Consolidated Low Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_low_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_low_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_low_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_low_price_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_low_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_low_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Consolidated Low Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_low_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_bqt_xdp_v2_4_c.format_decimals then
    local record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_low_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_low_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- NYSE Group High Price Calculate

nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_high_price_calculate = {}

-- Display: NYSE Group High Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_high_price_calculate.display = function(value)
  return "NYSE Group High Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: NYSE Group High Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_high_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_high_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_high_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.nyse_group_high_price_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_high_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.nyse_group_high_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: NYSE Group High Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_high_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_bqt_xdp_v2_4_c.format_decimals then
    local record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_high_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_high_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- NYSE Group Low Price Calculate

nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_low_price_calculate = {}

-- Display: NYSE Group Low Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_low_price_calculate.display = function(value)
  return "NYSE Group Low Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: NYSE Group Low Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_low_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_low_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_low_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.nyse_group_low_price_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_low_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.nyse_group_low_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: NYSE Group Low Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_low_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_bqt_xdp_v2_4_c.format_decimals then
    local record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_low_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_low_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Prev Close Price Calculate

nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_price_calculate = {}

-- Display: Prev Close Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_price_calculate.display = function(value)
  return "Prev Close Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Prev Close Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_price_calculate.composite = function(buffer, offset, stored_price_scale_code, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ stored_price_scale_code)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.prev_close_price_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.prev_close_price, range, mantissa, mantissa_display)

  local stored_price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(stored_price_scale_code))
  tree.set_generated(stored_price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Prev Close Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_bqt_xdp_v2_4_c.format_decimals then
    local stored_price_scale_code = nyse_nationalequities_bqt_xdp_v2_4_c.price_scale_code.current

    if stored_price_scale_code ~= nil then
      return nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_price_calculate.composite(buffer, offset, stored_price_scale_code, packet, parent)
    end
  end

  return nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Price Calculate

nyse_nationalequities_bqt_xdp_v2_4_c.price_calculate = {}

-- Display: Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.price_calculate.display = function(value)
  return "Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_bqt_xdp_v2_4_c.price.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_bqt_xdp_v2_4_c.format_decimals then
    local record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_bqt_xdp_v2_4_c.price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_bqt_xdp_v2_4_c.price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Price 1 Calculate

nyse_nationalequities_bqt_xdp_v2_4_c.price_1_calculate = {}

-- Display: Price 1 Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.price_1_calculate.display = function(value)
  return "Price 1 Calculate: " .. string.format("%.15g", value)
end

-- Composite: Price 1 Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.price_1_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.price_1.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.price_1_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price_1_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_bqt_xdp_v2_4_c.price_1.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price_1, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Price 1 Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.price_1_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_bqt_xdp_v2_4_c.format_decimals then
    local record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_bqt_xdp_v2_4_c.price_1_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_bqt_xdp_v2_4_c.price_1.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Price 2 Calculate

nyse_nationalequities_bqt_xdp_v2_4_c.price_2_calculate = {}

-- Display: Price 2 Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.price_2_calculate.display = function(value)
  return "Price 2 Calculate: " .. string.format("%.15g", value)
end

-- Composite: Price 2 Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.price_2_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.price_2.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.price_2_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price_2_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_bqt_xdp_v2_4_c.price_2.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.price_2, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Price 2 Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.price_2_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_bqt_xdp_v2_4_c.format_decimals then
    local record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_bqt_xdp_v2_4_c.price_2_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_bqt_xdp_v2_4_c.price_2.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Primary Listing Market Official Close Price Calculate

nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_close_price_calculate = {}

-- Display: Primary Listing Market Official Close Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_close_price_calculate.display = function(value)
  return "Primary Listing Market Official Close Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Primary Listing Market Official Close Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_close_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_close_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_close_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.primary_listing_market_official_close_price_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_close_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.primary_listing_market_official_close_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Primary Listing Market Official Close Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_close_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_bqt_xdp_v2_4_c.format_decimals then
    local record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_close_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_close_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Primary Listing Market Official Open Price Calculate

nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_open_price_calculate = {}

-- Display: Primary Listing Market Official Open Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_open_price_calculate.display = function(value)
  return "Primary Listing Market Official Open Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Primary Listing Market Official Open Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_open_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_open_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_open_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.primary_listing_market_official_open_price_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_open_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.primary_listing_market_official_open_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Primary Listing Market Official Open Price Calculate
nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_open_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_bqt_xdp_v2_4_c.format_decimals then
    local record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_open_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_open_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Timestamp

nyse_nationalequities_bqt_xdp_v2_4_c.timestamp = {}

-- Translate: Timestamp
nyse_nationalequities_bqt_xdp_v2_4_c.timestamp.translate = function(source_time_ns, stored_source_time)
  return UInt64.new(stored_source_time) * 1000000000 + source_time_ns
end

-- Display: Timestamp
nyse_nationalequities_bqt_xdp_v2_4_c.timestamp.display = function(source_time_ns, stored_source_time)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_source_time + math.floor(source_time_ns / 1000000000)
  local fraction = source_time_ns % 1000000000

  local format = nyse_nationalequities_bqt_xdp_v2_4_c.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
nyse_nationalequities_bqt_xdp_v2_4_c.timestamp.composite = function(buffer, offset, stored_source_time, packet, parent)
  local length = nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.size
  local range = buffer(offset, length)
  local source_time_ns = range:le_uint()
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.timestamp.translate(source_time_ns, stored_source_time)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.timestamp.display(source_time_ns, stored_source_time, packet)
  parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.timestamp, range, value, display)

  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.generated(stored_source_time, range, packet, parent)

  display = nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.display(source_time_ns)
  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.source_time_ns, range, source_time_ns, display)

  return offset + length, value
end

-- Dissect: Timestamp
nyse_nationalequities_bqt_xdp_v2_4_c.timestamp.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_bqt_xdp_v2_4_c.timestamp_format ~= 0 then
    local stored_source_time = nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current

    if stored_source_time ~= nil then
      return nyse_nationalequities_bqt_xdp_v2_4_c.timestamp.composite(buffer, offset, stored_source_time, packet, parent)
    end
  end

  return nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Nyse NationalEquities Bqt Xdp 2.4.c
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Consolidated Fractional Volume Message

nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_fractional_volume_message = {}

-- Size: Consolidated Fractional Volume Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_fractional_volume_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_number.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.fractional_consolidated_volume.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.reason.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.complete.size

-- Display: Consolidated Fractional Volume Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_fractional_volume_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Fractional Volume Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_fractional_volume_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Number: Binary
  index, symbol_seq_number = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_number.dissect(buffer, index, packet, parent)

  -- Fractional Consolidated Volume: Binary
  index, fractional_consolidated_volume = nyse_nationalequities_bqt_xdp_v2_4_c.fractional_consolidated_volume.dissect(buffer, index, packet, parent)

  -- Reason: Binary
  index, reason = nyse_nationalequities_bqt_xdp_v2_4_c.reason.dissect(buffer, index, packet, parent)

  -- Complete: Binary
  index, complete = nyse_nationalequities_bqt_xdp_v2_4_c.complete.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated Fractional Volume Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_fractional_volume_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_fractional_volume_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_fractional_volume_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_fractional_volume_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_fractional_volume_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Consolidated Fractional Stock Summary Message: The stock summary message is sent every 1 minute,
-- after a security is Open.

nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_fractional_stock_summary_message = {}

-- Size: Consolidated Fractional Stock Summary Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_fractional_stock_summary_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_high_price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_low_price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_open_price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.fractional_nyse_group_volume.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_high_price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_low_price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_open_price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.num_close_prices.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_the_close.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_close_price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_high_price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_low_price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_first_price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_last_price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.complete.size

-- Display: Consolidated Fractional Stock Summary Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_fractional_stock_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Fractional Stock Summary Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_fractional_stock_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nationalequities_bqt_xdp_v2_4_c.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = source_time

  if not packet.visited then
    nyse_nationalequities_bqt_xdp_v2_4_c.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nationalequities_bqt_xdp_v2_4_c.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.lookup(buffer, index, packet, parent)

  -- Nyse Group High Price: Binary
  index, nyse_group_high_price = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_high_price_calculate.dissect(buffer, index, packet, parent)

  -- Nyse Group Low Price: Binary
  index, nyse_group_low_price = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_low_price_calculate.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Official Open Price: Binary
  index, primary_listing_market_official_open_price = nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_open_price_calculate.dissect(buffer, index, packet, parent)

  -- Fractional Nyse Group Volume: Binary
  index, fractional_nyse_group_volume = nyse_nationalequities_bqt_xdp_v2_4_c.fractional_nyse_group_volume.dissect(buffer, index, packet, parent)

  -- Nyse Group Market Id Of High Price: Binary
  index, nyse_group_market_id_of_high_price = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_high_price.dissect(buffer, index, packet, parent)

  -- Nyse Group Market Id Of Low Price: Binary
  index, nyse_group_market_id_of_low_price = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_low_price.dissect(buffer, index, packet, parent)

  -- Market Id Of Open Price: Binary
  index, market_id_of_open_price = nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_open_price.dissect(buffer, index, packet, parent)

  -- Num Close Prices: Binary
  index, num_close_prices = nyse_nationalequities_bqt_xdp_v2_4_c.num_close_prices.dissect(buffer, index, packet, parent)

  -- Nyse Group Market Id Of The Close: Binary
  index, nyse_group_market_id_of_the_close = nyse_nationalequities_bqt_xdp_v2_4_c.nyse_group_market_id_of_the_close.dissect(buffer, index, packet, parent)

  -- Primary Listing Market Official Close Price: Binary
  index, primary_listing_market_official_close_price = nyse_nationalequities_bqt_xdp_v2_4_c.primary_listing_market_official_close_price_calculate.dissect(buffer, index, packet, parent)

  -- Consolidated High Price: Binary
  index, consolidated_high_price = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_high_price_calculate.dissect(buffer, index, packet, parent)

  -- Consolidated Low Price: Binary
  index, consolidated_low_price = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_low_price_calculate.dissect(buffer, index, packet, parent)

  -- Consolidated First Price: Binary
  index, consolidated_first_price = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_first_price_calculate.dissect(buffer, index, packet, parent)

  -- Consolidated Last Price: Binary
  index, consolidated_last_price = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_last_price_calculate.dissect(buffer, index, packet, parent)

  -- Complete: Binary
  index, complete = nyse_nationalequities_bqt_xdp_v2_4_c.complete.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated Fractional Stock Summary Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_fractional_stock_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_fractional_stock_summary_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_fractional_stock_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_fractional_stock_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_fractional_stock_summary_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trf Fractional Prior Day Trade Cancel Message

nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_prior_day_trade_cancel_message = {}

-- Size: Trf Fractional Prior Day Trade Cancel Message
nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_prior_day_trade_cancel_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_num.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.fractional_volume.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time_ns.size

-- Display: Trf Fractional Prior Day Trade Cancel Message
nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_prior_day_trade_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trf Fractional Prior Day Trade Cancel Message
nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_prior_day_trade_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nationalequities_bqt_xdp_v2_4_c.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = source_time

  if not packet.visited then
    nyse_nationalequities_bqt_xdp_v2_4_c.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nationalequities_bqt_xdp_v2_4_c.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_nationalequities_bqt_xdp_v2_4_c.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_nationalequities_bqt_xdp_v2_4_c.price_calculate.dissect(buffer, index, packet, parent)

  -- Fractional Volume: Binary
  index, fractional_volume = nyse_nationalequities_bqt_xdp_v2_4_c.fractional_volume.dissect(buffer, index, packet, parent)

  -- Prior Day Time: Binary
  index, prior_day_time = nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time.dissect(buffer, index, packet, parent)

  -- Prior Day Time Ns: Binary
  index, prior_day_time_ns = nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time_ns.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trf Fractional Prior Day Trade Cancel Message
nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_prior_day_trade_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trf_fractional_prior_day_trade_cancel_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_prior_day_trade_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_prior_day_trade_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_prior_day_trade_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trf Fractional Prior Day Trade Message

nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_prior_day_trade_message = {}

-- Size: Trf Fractional Prior Day Trade Message
nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_prior_day_trade_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_num.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.fractional_volume.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_1.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_2.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_3.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_4.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time_ns.size

-- Display: Trf Fractional Prior Day Trade Message
nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_prior_day_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trf Fractional Prior Day Trade Message
nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_prior_day_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nationalequities_bqt_xdp_v2_4_c.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = source_time

  if not packet.visited then
    nyse_nationalequities_bqt_xdp_v2_4_c.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nationalequities_bqt_xdp_v2_4_c.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_nationalequities_bqt_xdp_v2_4_c.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_nationalequities_bqt_xdp_v2_4_c.price_calculate.dissect(buffer, index, packet, parent)

  -- Fractional Volume: Binary
  index, fractional_volume = nyse_nationalequities_bqt_xdp_v2_4_c.fractional_volume.dissect(buffer, index, packet, parent)

  -- Trade Cond 1: ASCII
  index, trade_cond_1 = nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_1.dissect(buffer, index, packet, parent)

  -- Trade Cond 2: ASCII
  index, trade_cond_2 = nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_2.dissect(buffer, index, packet, parent)

  -- Trade Cond 3: ASCII
  index, trade_cond_3 = nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_3.dissect(buffer, index, packet, parent)

  -- Trade Cond 4: ASCII
  index, trade_cond_4 = nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_4.dissect(buffer, index, packet, parent)

  -- Prior Day Time: Binary
  index, prior_day_time = nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time.dissect(buffer, index, packet, parent)

  -- Prior Day Time Ns: Binary
  index, prior_day_time_ns = nyse_nationalequities_bqt_xdp_v2_4_c.prior_day_time_ns.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trf Fractional Prior Day Trade Message
nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_prior_day_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trf_fractional_prior_day_trade_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_prior_day_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_prior_day_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_prior_day_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Consolidated Trade Correction Message: This message is published when a trade is corrected.

nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_correction_message = {}

-- Size: Consolidated Trade Correction Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_correction_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_number.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.original_trade_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.volume.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_1.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_2.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_3.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_4.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.market_id.size

-- Display: Consolidated Trade Correction Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Trade Correction Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nationalequities_bqt_xdp_v2_4_c.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = source_time

  if not packet.visited then
    nyse_nationalequities_bqt_xdp_v2_4_c.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nationalequities_bqt_xdp_v2_4_c.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Number: Binary
  index, symbol_seq_number = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_number.dissect(buffer, index, packet, parent)

  -- Original Trade Id: Binary
  index, original_trade_id = nyse_nationalequities_bqt_xdp_v2_4_c.original_trade_id.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_nationalequities_bqt_xdp_v2_4_c.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_nationalequities_bqt_xdp_v2_4_c.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_nationalequities_bqt_xdp_v2_4_c.volume.dissect(buffer, index, packet, parent)

  -- Trade Condition 1: ASCII
  index, trade_condition_1 = nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_1.dissect(buffer, index, packet, parent)

  -- Trade Condition 2: ASCII
  index, trade_condition_2 = nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_2.dissect(buffer, index, packet, parent)

  -- Trade Condition 3: ASCII
  index, trade_condition_3 = nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_3.dissect(buffer, index, packet, parent)

  -- Trade Condition 4: ASCII
  index, trade_condition_4 = nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_4.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_nationalequities_bqt_xdp_v2_4_c.market_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated Trade Correction Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_trade_correction_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trf Fractional Trade Correction Message

nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_trade_correction_message = {}

-- Size: Trf Fractional Trade Correction Message
nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_trade_correction_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_num.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.original_trade_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.fractional_volume.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_1.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_2.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_3.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_4.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time_ns.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.market_id.size

-- Display: Trf Fractional Trade Correction Message
nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trf Fractional Trade Correction Message
nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nationalequities_bqt_xdp_v2_4_c.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = source_time

  if not packet.visited then
    nyse_nationalequities_bqt_xdp_v2_4_c.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nationalequities_bqt_xdp_v2_4_c.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Original Trade Id: Binary
  index, original_trade_id = nyse_nationalequities_bqt_xdp_v2_4_c.original_trade_id.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_nationalequities_bqt_xdp_v2_4_c.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_nationalequities_bqt_xdp_v2_4_c.price_calculate.dissect(buffer, index, packet, parent)

  -- Fractional Volume: Binary
  index, fractional_volume = nyse_nationalequities_bqt_xdp_v2_4_c.fractional_volume.dissect(buffer, index, packet, parent)

  -- Trade Cond 1: ASCII
  index, trade_cond_1 = nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_1.dissect(buffer, index, packet, parent)

  -- Trade Cond 2: ASCII
  index, trade_cond_2 = nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_2.dissect(buffer, index, packet, parent)

  -- Trade Cond 3: ASCII
  index, trade_cond_3 = nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_3.dissect(buffer, index, packet, parent)

  -- Trade Cond 4: ASCII
  index, trade_cond_4 = nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_4.dissect(buffer, index, packet, parent)

  -- Exec Day Time: Binary
  index, exec_day_time = nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time.dissect(buffer, index, packet, parent)

  -- Exec Day Time Ns: Binary
  index, exec_day_time_ns = nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time_ns.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_nationalequities_bqt_xdp_v2_4_c.market_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trf Fractional Trade Correction Message
nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trf_fractional_trade_correction_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Consolidated Trade Cancel Message: This message is published when a trade is cancelled.

nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_cancel_message = {}

-- Size: Consolidated Trade Cancel Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_cancel_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_number.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.original_trade_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.market_id.size

-- Display: Consolidated Trade Cancel Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Trade Cancel Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nationalequities_bqt_xdp_v2_4_c.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = source_time

  if not packet.visited then
    nyse_nationalequities_bqt_xdp_v2_4_c.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nationalequities_bqt_xdp_v2_4_c.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Number: Binary
  index, symbol_seq_number = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_number.dissect(buffer, index, packet, parent)

  -- Original Trade Id: Binary
  index, original_trade_id = nyse_nationalequities_bqt_xdp_v2_4_c.original_trade_id.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_nationalequities_bqt_xdp_v2_4_c.market_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated Trade Cancel Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_trade_cancel_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Consolidated Trade Message

nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_message = {}

-- Size: Consolidated Trade Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_number.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.volume.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_1.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_2.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_3.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_4.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.market_id.size

-- Display: Consolidated Trade Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Trade Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nationalequities_bqt_xdp_v2_4_c.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = source_time

  if not packet.visited then
    nyse_nationalequities_bqt_xdp_v2_4_c.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nationalequities_bqt_xdp_v2_4_c.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Number: Binary
  index, symbol_seq_number = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_number.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_nationalequities_bqt_xdp_v2_4_c.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_nationalequities_bqt_xdp_v2_4_c.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_nationalequities_bqt_xdp_v2_4_c.volume.dissect(buffer, index, packet, parent)

  -- Trade Condition 1: ASCII
  index, trade_condition_1 = nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_1.dissect(buffer, index, packet, parent)

  -- Trade Condition 2: ASCII
  index, trade_condition_2 = nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_2.dissect(buffer, index, packet, parent)

  -- Trade Condition 3: ASCII
  index, trade_condition_3 = nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_3.dissect(buffer, index, packet, parent)

  -- Trade Condition 4: ASCII
  index, trade_condition_4 = nyse_nationalequities_bqt_xdp_v2_4_c.trade_condition_4.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_nationalequities_bqt_xdp_v2_4_c.market_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated Trade Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_trade_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trf Fractional Trade Message

nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_trade_message = {}

-- Size: Trf Fractional Trade Message
nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_trade_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_num.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.fractional_volume.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_1.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_2.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_3.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_4.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time_ns.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.market_id.size

-- Display: Trf Fractional Trade Message
nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trf Fractional Trade Message
nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nationalequities_bqt_xdp_v2_4_c.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = source_time

  if not packet.visited then
    nyse_nationalequities_bqt_xdp_v2_4_c.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nationalequities_bqt_xdp_v2_4_c.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_nationalequities_bqt_xdp_v2_4_c.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_nationalequities_bqt_xdp_v2_4_c.price_calculate.dissect(buffer, index, packet, parent)

  -- Fractional Volume: Binary
  index, fractional_volume = nyse_nationalequities_bqt_xdp_v2_4_c.fractional_volume.dissect(buffer, index, packet, parent)

  -- Trade Cond 1: ASCII
  index, trade_cond_1 = nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_1.dissect(buffer, index, packet, parent)

  -- Trade Cond 2: ASCII
  index, trade_cond_2 = nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_2.dissect(buffer, index, packet, parent)

  -- Trade Cond 3: ASCII
  index, trade_cond_3 = nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_3.dissect(buffer, index, packet, parent)

  -- Trade Cond 4: ASCII
  index, trade_cond_4 = nyse_nationalequities_bqt_xdp_v2_4_c.trade_cond_4.dissect(buffer, index, packet, parent)

  -- Exec Day Time: Binary
  index, exec_day_time = nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time.dissect(buffer, index, packet, parent)

  -- Exec Day Time Ns: Binary
  index, exec_day_time_ns = nyse_nationalequities_bqt_xdp_v2_4_c.exec_day_time_ns.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_nationalequities_bqt_xdp_v2_4_c.market_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trf Fractional Trade Message
nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.trf_fractional_trade_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retail Pricing Indicator

nyse_nationalequities_bqt_xdp_v2_4_c.retail_pricing_indicator = {}

-- Size: Retail Pricing Indicator
nyse_nationalequities_bqt_xdp_v2_4_c.retail_pricing_indicator.size = 1

-- Parse: Retail Pricing Indicator
nyse_nationalequities_bqt_xdp_v2_4_c.retail_pricing_indicator.parse = TvbRange.le_uint

-- Display: Retail Pricing Indicator
nyse_nationalequities_bqt_xdp_v2_4_c.retail_pricing_indicator.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Retail Interest On The Bid Side flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Retail Interest On The Bid Side"
  end
  -- Is Retail Interest On The Ask Side flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Retail Interest On The Ask Side"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Retail Pricing Indicator
nyse_nationalequities_bqt_xdp_v2_4_c.retail_pricing_indicator.bits = function(range, value, packet, parent)

  -- Retail Interest On The Bid Side: 1 Bit
  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.retail_interest_on_the_bid_side, range, value)

  -- Retail Interest On The Ask Side: 1 Bit
  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.retail_interest_on_the_ask_side, range, value)

  -- Reserved: 6 Bit
  tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.reserved, range, value)
end

-- Dissect: Retail Pricing Indicator
nyse_nationalequities_bqt_xdp_v2_4_c.retail_pricing_indicator.dissect = function(buffer, offset, packet, parent)
  local size = nyse_nationalequities_bqt_xdp_v2_4_c.retail_pricing_indicator.size
  local range = buffer(offset, size)
  local value = nyse_nationalequities_bqt_xdp_v2_4_c.retail_pricing_indicator.parse(range)
  local display = nyse_nationalequities_bqt_xdp_v2_4_c.retail_pricing_indicator.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.retail_pricing_indicator, range, display)

  if show.structs then
    nyse_nationalequities_bqt_xdp_v2_4_c.retail_pricing_indicator.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Consolidated Single Sided Quote Message: This message is sent when an event causes a change in
-- only one side of a BBO.

nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_single_sided_quote_message = {}

-- Size: Consolidated Single Sided Quote Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_single_sided_quote_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_number.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.side.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.volume.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.quote_condition.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.retail_pricing_indicator.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.market_id.size

-- Display: Consolidated Single Sided Quote Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_single_sided_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Single Sided Quote Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_single_sided_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Number: Binary
  index, symbol_seq_number = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_number.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_nationalequities_bqt_xdp_v2_4_c.side.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_nationalequities_bqt_xdp_v2_4_c.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_nationalequities_bqt_xdp_v2_4_c.volume.dissect(buffer, index, packet, parent)

  -- Quote Condition: ASCII
  index, quote_condition = nyse_nationalequities_bqt_xdp_v2_4_c.quote_condition.dissect(buffer, index, packet, parent)

  -- Retail Pricing Indicator: Struct of 3 fields
  index, retail_pricing_indicator = nyse_nationalequities_bqt_xdp_v2_4_c.retail_pricing_indicator.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_nationalequities_bqt_xdp_v2_4_c.market_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated Single Sided Quote Message
nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_single_sided_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.consolidated_single_sided_quote_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_single_sided_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_single_sided_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_single_sided_quote_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Best Quotes Message: This message is sent when an event causes a change in one or both sides of
-- the BBO.

nyse_nationalequities_bqt_xdp_v2_4_c.best_quotes_message = {}

-- Size: Best Quotes Message
nyse_nationalequities_bqt_xdp_v2_4_c.best_quotes_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_number.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.ask_price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.ask_volume.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.bid_price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.bid_volume.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.ask_quote_condition.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.bid_quote_condition.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.retail_pricing_indicator.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_best_ask.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_best_bid.size

-- Display: Best Quotes Message
nyse_nationalequities_bqt_xdp_v2_4_c.best_quotes_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Quotes Message
nyse_nationalequities_bqt_xdp_v2_4_c.best_quotes_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Number: Binary
  index, symbol_seq_number = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_number.dissect(buffer, index, packet, parent)

  -- Ask Price: Binary
  index, ask_price = nyse_nationalequities_bqt_xdp_v2_4_c.ask_price_calculate.dissect(buffer, index, packet, parent)

  -- Ask Volume: Binary
  index, ask_volume = nyse_nationalequities_bqt_xdp_v2_4_c.ask_volume.dissect(buffer, index, packet, parent)

  -- Bid Price: Binary
  index, bid_price = nyse_nationalequities_bqt_xdp_v2_4_c.bid_price_calculate.dissect(buffer, index, packet, parent)

  -- Bid Volume: Binary
  index, bid_volume = nyse_nationalequities_bqt_xdp_v2_4_c.bid_volume.dissect(buffer, index, packet, parent)

  -- Ask Quote Condition: ASCII
  index, ask_quote_condition = nyse_nationalequities_bqt_xdp_v2_4_c.ask_quote_condition.dissect(buffer, index, packet, parent)

  -- Bid Quote Condition: ASCII
  index, bid_quote_condition = nyse_nationalequities_bqt_xdp_v2_4_c.bid_quote_condition.dissect(buffer, index, packet, parent)

  -- Retail Pricing Indicator: Struct of 3 fields
  index, retail_pricing_indicator = nyse_nationalequities_bqt_xdp_v2_4_c.retail_pricing_indicator.dissect(buffer, index, packet, parent)

  -- Market Id Of Best Ask: Binary
  index, market_id_of_best_ask = nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_best_ask.dissect(buffer, index, packet, parent)

  -- Market Id Of Best Bid: Binary
  index, market_id_of_best_bid = nyse_nationalequities_bqt_xdp_v2_4_c.market_id_of_best_bid.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Quotes Message
nyse_nationalequities_bqt_xdp_v2_4_c.best_quotes_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.best_quotes_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.best_quotes_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.best_quotes_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.best_quotes_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Heartbeat Response Message: Clients who remain connected to the Retransmission Server intraday
-- must respond to a Heartbeat with a Heartbeat Response message within 5 seconds. If no timely
-- client response is received, the connection will be closed.

nyse_nationalequities_bqt_xdp_v2_4_c.heartbeat_response_message = {}

-- Size: Heartbeat Response Message
nyse_nationalequities_bqt_xdp_v2_4_c.heartbeat_response_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.source_id.size

-- Display: Heartbeat Response Message
nyse_nationalequities_bqt_xdp_v2_4_c.heartbeat_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Response Message
nyse_nationalequities_bqt_xdp_v2_4_c.heartbeat_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Id: ASCII
  index, source_id = nyse_nationalequities_bqt_xdp_v2_4_c.source_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Response Message
nyse_nationalequities_bqt_xdp_v2_4_c.heartbeat_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.heartbeat_response_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.heartbeat_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.heartbeat_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.heartbeat_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Request Response Message: This message will be sent immediately via TCP/IP in response to the
-- client's request for retransmission, refresh or Symbol Mapping messages.

nyse_nationalequities_bqt_xdp_v2_4_c.request_response_message = {}

-- Size: Request Response Message
nyse_nationalequities_bqt_xdp_v2_4_c.request_response_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.request_seq_num.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.begin_seq_num.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.end_seq_num.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.source_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.product_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.channel_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.status.size

-- Display: Request Response Message
nyse_nationalequities_bqt_xdp_v2_4_c.request_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request Response Message
nyse_nationalequities_bqt_xdp_v2_4_c.request_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Seq Num: Binary
  index, request_seq_num = nyse_nationalequities_bqt_xdp_v2_4_c.request_seq_num.dissect(buffer, index, packet, parent)

  -- Begin Seq Num: Binary
  index, begin_seq_num = nyse_nationalequities_bqt_xdp_v2_4_c.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary
  index, end_seq_num = nyse_nationalequities_bqt_xdp_v2_4_c.end_seq_num.dissect(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_nationalequities_bqt_xdp_v2_4_c.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_nationalequities_bqt_xdp_v2_4_c.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_nationalequities_bqt_xdp_v2_4_c.channel_id.dissect(buffer, index, packet, parent)

  -- Status: ASCII
  index, status = nyse_nationalequities_bqt_xdp_v2_4_c.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Request Response Message
nyse_nationalequities_bqt_xdp_v2_4_c.request_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.request_response_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.request_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.request_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.request_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Full Refresh Header: Sequence number fields that only the full Refresh Header carries.

nyse_nationalequities_bqt_xdp_v2_4_c.full_refresh_header = {}

-- Size: Full Refresh Header
nyse_nationalequities_bqt_xdp_v2_4_c.full_refresh_header.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.last_seq_num.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.last_symbol_seq_num.size

-- Display: Full Refresh Header
nyse_nationalequities_bqt_xdp_v2_4_c.full_refresh_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Full Refresh Header
nyse_nationalequities_bqt_xdp_v2_4_c.full_refresh_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Seq Num: Binary
  index, last_seq_num = nyse_nationalequities_bqt_xdp_v2_4_c.last_seq_num.dissect(buffer, index, packet, parent)

  -- Last Symbol Seq Num: Binary
  index, last_symbol_seq_num = nyse_nationalequities_bqt_xdp_v2_4_c.last_symbol_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Full Refresh Header
nyse_nationalequities_bqt_xdp_v2_4_c.full_refresh_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.full_refresh_header, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.full_refresh_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.full_refresh_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.full_refresh_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Header Message: The first message in each packet of refresh messages published over the
-- Refresh multicast channels is of this type.

nyse_nationalequities_bqt_xdp_v2_4_c.refresh_header_message = {}

-- Calculate size of: Refresh Header Message
nyse_nationalequities_bqt_xdp_v2_4_c.refresh_header_message.size = function(buffer, offset)
  local index = 0

  index = index + nyse_nationalequities_bqt_xdp_v2_4_c.current_refresh_pkt.size

  index = index + nyse_nationalequities_bqt_xdp_v2_4_c.total_refresh_pkts.size

  local current_refresh_pkt = buffer(offset + 0, 2):le_uint()

  if current_refresh_pkt == 1 then
    index = index + nyse_nationalequities_bqt_xdp_v2_4_c.full_refresh_header.size

  end

  return index
end

-- Display: Refresh Header Message
nyse_nationalequities_bqt_xdp_v2_4_c.refresh_header_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Header Message
nyse_nationalequities_bqt_xdp_v2_4_c.refresh_header_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Current Refresh Pkt: Binary
  index, current_refresh_pkt = nyse_nationalequities_bqt_xdp_v2_4_c.current_refresh_pkt.dissect(buffer, index, packet, parent)

  -- Total Refresh Pkts: Binary
  index, total_refresh_pkts = nyse_nationalequities_bqt_xdp_v2_4_c.total_refresh_pkts.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Full Refresh Header
  local full_refresh_header = nil

  local full_refresh_header_exists = current_refresh_pkt == 1

  if full_refresh_header_exists then
    index, full_refresh_header = nyse_nationalequities_bqt_xdp_v2_4_c.full_refresh_header.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Refresh Header Message
nyse_nationalequities_bqt_xdp_v2_4_c.refresh_header_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.refresh_header_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.refresh_header_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.refresh_header_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.refresh_header_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message Unavailable Message: This message will be sent over the Retransmission multicast channels
-- to inform clients of unavailability of a range of messages (or part of a range) for which they
-- may have requested a retransmission.

nyse_nationalequities_bqt_xdp_v2_4_c.message_unavailable_message = {}

-- Size: Message Unavailable Message
nyse_nationalequities_bqt_xdp_v2_4_c.message_unavailable_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.begin_seq_num.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.end_seq_num.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.product_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.channel_id.size

-- Display: Message Unavailable Message
nyse_nationalequities_bqt_xdp_v2_4_c.message_unavailable_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Unavailable Message
nyse_nationalequities_bqt_xdp_v2_4_c.message_unavailable_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq Num: Binary
  index, begin_seq_num = nyse_nationalequities_bqt_xdp_v2_4_c.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary
  index, end_seq_num = nyse_nationalequities_bqt_xdp_v2_4_c.end_seq_num.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_nationalequities_bqt_xdp_v2_4_c.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_nationalequities_bqt_xdp_v2_4_c.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Unavailable Message
nyse_nationalequities_bqt_xdp_v2_4_c.message_unavailable_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.message_unavailable_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.message_unavailable_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.message_unavailable_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.message_unavailable_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Request Message: Clients who have experienced a failure and need a refresh of the state
-- of one or all symbols in a specific channel should send a Refresh Request message via TCP to the
-- Request Controller.

nyse_nationalequities_bqt_xdp_v2_4_c.refresh_request_message = {}

-- Size: Refresh Request Message
nyse_nationalequities_bqt_xdp_v2_4_c.refresh_request_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.source_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.product_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.channel_id.size

-- Display: Refresh Request Message
nyse_nationalequities_bqt_xdp_v2_4_c.refresh_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Request Message
nyse_nationalequities_bqt_xdp_v2_4_c.refresh_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.lookup(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_nationalequities_bqt_xdp_v2_4_c.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_nationalequities_bqt_xdp_v2_4_c.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_nationalequities_bqt_xdp_v2_4_c.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Refresh Request Message
nyse_nationalequities_bqt_xdp_v2_4_c.refresh_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.refresh_request_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.refresh_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.refresh_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.refresh_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Index Mapping Request Message: This message is sent by clients via TCP/IP requesting the
-- Symbol Index Mapping messages for one or all symbols in a specified channel.

nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_request_message = {}

-- Size: Symbol Index Mapping Request Message
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_request_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.source_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.product_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.channel_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.retransmit_method.size

-- Display: Symbol Index Mapping Request Message
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Index Mapping Request Message
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.lookup(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_nationalequities_bqt_xdp_v2_4_c.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_nationalequities_bqt_xdp_v2_4_c.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_nationalequities_bqt_xdp_v2_4_c.channel_id.dissect(buffer, index, packet, parent)

  -- Retransmit Method: Binary
  index, retransmit_method = nyse_nationalequities_bqt_xdp_v2_4_c.retransmit_method.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Index Mapping Request Message
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.symbol_index_mapping_request_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retransmission Request Message: Clients who have experienced a sequence number gap and need a
-- retransmission of the missed messages should send a Retransmission Request message via TCP to the
-- Request Controller.

nyse_nationalequities_bqt_xdp_v2_4_c.retransmission_request_message = {}

-- Size: Retransmission Request Message
nyse_nationalequities_bqt_xdp_v2_4_c.retransmission_request_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.begin_seq_num.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.end_seq_num.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.source_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.product_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.channel_id.size

-- Display: Retransmission Request Message
nyse_nationalequities_bqt_xdp_v2_4_c.retransmission_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request Message
nyse_nationalequities_bqt_xdp_v2_4_c.retransmission_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq Num: Binary
  index, begin_seq_num = nyse_nationalequities_bqt_xdp_v2_4_c.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary
  index, end_seq_num = nyse_nationalequities_bqt_xdp_v2_4_c.end_seq_num.dissect(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_nationalequities_bqt_xdp_v2_4_c.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_nationalequities_bqt_xdp_v2_4_c.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_nationalequities_bqt_xdp_v2_4_c.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request Message
nyse_nationalequities_bqt_xdp_v2_4_c.retransmission_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.retransmission_request_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.retransmission_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.retransmission_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.retransmission_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Security Status Message: This message informs clients of changes in the status of a specific
-- security, such as Trading Halts, Short Sale Restriction state changes, etc.

nyse_nationalequities_bqt_xdp_v2_4_c.security_status_message = {}

-- Size: Security Status Message
nyse_nationalequities_bqt_xdp_v2_4_c.security_status_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_num.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.security_status.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.halt_condition.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.market_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.reserved_2.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.price_1.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.price_2.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.ssr_triggering_exchange_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.ssr_triggering_volume.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.time.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.ssr_state.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.market_state.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.session_state.size

-- Display: Security Status Message
nyse_nationalequities_bqt_xdp_v2_4_c.security_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Message
nyse_nationalequities_bqt_xdp_v2_4_c.security_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nationalequities_bqt_xdp_v2_4_c.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = source_time

  if not packet.visited then
    nyse_nationalequities_bqt_xdp_v2_4_c.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nationalequities_bqt_xdp_v2_4_c.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Security Status: ASCII
  index, security_status = nyse_nationalequities_bqt_xdp_v2_4_c.security_status.dissect(buffer, index, packet, parent)

  -- Halt Condition: ASCII
  index, halt_condition = nyse_nationalequities_bqt_xdp_v2_4_c.halt_condition.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_nationalequities_bqt_xdp_v2_4_c.market_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: Binary
  if show.padding then
    index, reserved_2 = nyse_nationalequities_bqt_xdp_v2_4_c.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_bqt_xdp_v2_4_c.reserved_2.size
  end

  -- Price 1: Binary
  index, price_1 = nyse_nationalequities_bqt_xdp_v2_4_c.price_1_calculate.dissect(buffer, index, packet, parent)

  -- Price 2: Binary
  index, price_2 = nyse_nationalequities_bqt_xdp_v2_4_c.price_2_calculate.dissect(buffer, index, packet, parent)

  -- Ssr Triggering Exchange Id: ASCII
  index, ssr_triggering_exchange_id = nyse_nationalequities_bqt_xdp_v2_4_c.ssr_triggering_exchange_id.dissect(buffer, index, packet, parent)

  -- Ssr Triggering Volume: Binary
  index, ssr_triggering_volume = nyse_nationalequities_bqt_xdp_v2_4_c.ssr_triggering_volume.dissect(buffer, index, packet, parent)

  -- Time: Binary
  index, time = nyse_nationalequities_bqt_xdp_v2_4_c.time.dissect(buffer, index, packet, parent)

  -- Ssr State: ASCII
  index, ssr_state = nyse_nationalequities_bqt_xdp_v2_4_c.ssr_state.dissect(buffer, index, packet, parent)

  -- Market State: ASCII
  index, market_state = nyse_nationalequities_bqt_xdp_v2_4_c.market_state.dissect(buffer, index, packet, parent)

  -- Session State: ASCII
  index, session_state = nyse_nationalequities_bqt_xdp_v2_4_c.session_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status Message
nyse_nationalequities_bqt_xdp_v2_4_c.security_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.security_status_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.security_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.security_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.security_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Clear Message: In case of a failure and recovery of a Matching Engine or an Pillar
-- Publisher, the publisher may send a full state refresh for every symbol affected. This
-- unrequested refresh is preceded by a Symbol Clear message. The client should react to receipt of
-- a Symbol Clear message by clearing all state information for the specified symbol in anticipation
-- of receiving a full state refresh.

nyse_nationalequities_bqt_xdp_v2_4_c.symbol_clear_message = {}

-- Size: Symbol Clear Message
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_clear_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.next_source_seq_num.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.market_id.size

-- Display: Symbol Clear Message
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Clear Message
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nationalequities_bqt_xdp_v2_4_c.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = source_time

  if not packet.visited then
    nyse_nationalequities_bqt_xdp_v2_4_c.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nationalequities_bqt_xdp_v2_4_c.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.lookup(buffer, index, packet, parent)

  -- Next Source Seq Num: Binary
  index, next_source_seq_num = nyse_nationalequities_bqt_xdp_v2_4_c.next_source_seq_num.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_nationalequities_bqt_xdp_v2_4_c.market_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Clear Message
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.symbol_clear_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.symbol_clear_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Index Mapping Message: This message is published over the real-time data channels at
-- system startup or in the context of a refresh sequence after a Matching Engine or Pillar
-- Publisher failover. It provides referential data for a single specified symbol.

nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message = {}

-- Size: Symbol Index Mapping Message
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.reserved_1.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.market_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.system_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.exchange_code.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.price_scale_code.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.security_type.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.lot_size.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_price.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_volume.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.price_resolution.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.round_lot.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.mpv.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.unit_of_trade.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.reserved_2.size

-- Display: Symbol Index Mapping Message
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Index Mapping Message
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary
  index, symbol_index = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index.dissect(buffer, index, packet, parent)

  -- Symbol: ASCII
  index, symbol = nyse_nationalequities_bqt_xdp_v2_4_c.symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  if show.padding then
    index, reserved_1 = nyse_nationalequities_bqt_xdp_v2_4_c.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_bqt_xdp_v2_4_c.reserved_1.size
  end

  -- Market Id: Binary
  index, market_id = nyse_nationalequities_bqt_xdp_v2_4_c.market_id.dissect(buffer, index, packet, parent)

  -- System Id: Binary
  index, system_id = nyse_nationalequities_bqt_xdp_v2_4_c.system_id.dissect(buffer, index, packet, parent)

  -- Exchange Code: ASCII
  index, exchange_code = nyse_nationalequities_bqt_xdp_v2_4_c.exchange_code.dissect(buffer, index, packet, parent)

  -- Price Scale Code: Binary
  index, price_scale_code = nyse_nationalequities_bqt_xdp_v2_4_c.price_scale_code.dissect(buffer, index, packet, parent)

  -- Store Price Scale Code Value
  nyse_nationalequities_bqt_xdp_v2_4_c.price_scale_code.current = price_scale_code

  if not packet.visited then
    nyse_nationalequities_bqt_xdp_v2_4_c.conversation.current.price_scale_code.last = price_scale_code
  end

  -- Security Type: ASCII
  index, security_type = nyse_nationalequities_bqt_xdp_v2_4_c.security_type.dissect(buffer, index, packet, parent)

  -- Lot Size: Binary
  index, lot_size = nyse_nationalequities_bqt_xdp_v2_4_c.lot_size.dissect(buffer, index, packet, parent)

  -- Prev Close Price: Binary
  index, prev_close_price = nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_price_calculate.dissect(buffer, index, packet, parent)

  -- Prev Close Volume: Binary
  index, prev_close_volume = nyse_nationalequities_bqt_xdp_v2_4_c.prev_close_volume.dissect(buffer, index, packet, parent)

  -- Price Resolution: Binary
  index, price_resolution = nyse_nationalequities_bqt_xdp_v2_4_c.price_resolution.dissect(buffer, index, packet, parent)

  -- Round Lot: ASCII
  index, round_lot = nyse_nationalequities_bqt_xdp_v2_4_c.round_lot.dissect(buffer, index, packet, parent)

  -- Mpv: Binary
  index, mpv = nyse_nationalequities_bqt_xdp_v2_4_c.mpv.dissect(buffer, index, packet, parent)

  -- Unit Of Trade: Binary
  index, unit_of_trade = nyse_nationalequities_bqt_xdp_v2_4_c.unit_of_trade.dissect(buffer, index, packet, parent)

  -- Reserved 2: Binary
  if show.padding then
    index, reserved_2 = nyse_nationalequities_bqt_xdp_v2_4_c.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_bqt_xdp_v2_4_c.reserved_2.size
  end

  -- Cache Symbol Index Mapping Message record by symbol_index
  if show.records and not packet.visited then
    nyse_nationalequities_bqt_xdp_v2_4_c.conversation.current.symbol_index_mapping_message[symbol_index] = {
      record_frame = packet.number,
      record_previous = nyse_nationalequities_bqt_xdp_v2_4_c.conversation.current.symbol_index_mapping_message[symbol_index],
      symbol_index = symbol_index,
      symbol = symbol,
      price_scale_code = price_scale_code,
    }
  end

  return index
end

-- Dissect: Symbol Index Mapping Message
nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.symbol_index_mapping_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Source Time Reference Message: For high-volume feeds, this message is sent at the start of every
-- second during periods of active data publication. The client can concatenate the SourceTime field
-- with the SourceTimeNS field in subsequent market data messages to get full 8-byte Matching Engine
-- event timestamps.

nyse_nationalequities_bqt_xdp_v2_4_c.source_time_reference_message = {}

-- Size: Source Time Reference Message
nyse_nationalequities_bqt_xdp_v2_4_c.source_time_reference_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_num.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.size

-- Display: Source Time Reference Message
nyse_nationalequities_bqt_xdp_v2_4_c.source_time_reference_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Source Time Reference Message
nyse_nationalequities_bqt_xdp_v2_4_c.source_time_reference_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Id: Binary
  index, id = nyse_nationalequities_bqt_xdp_v2_4_c.id.dissect(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Source Time: Binary
  index, source_time = nyse_nationalequities_bqt_xdp_v2_4_c.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = source_time

  if not packet.visited then
    nyse_nationalequities_bqt_xdp_v2_4_c.conversation.current.source_time.last = source_time
  end

  return index
end

-- Dissect: Source Time Reference Message
nyse_nationalequities_bqt_xdp_v2_4_c.source_time_reference_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.source_time_reference_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.source_time_reference_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.source_time_reference_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.source_time_reference_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequence Number Reset Message: This message is sent to reset the Message Sequence Number at start
-- of day, or in response to failures.

nyse_nationalequities_bqt_xdp_v2_4_c.sequence_number_reset_message = {}

-- Size: Sequence Number Reset Message
nyse_nationalequities_bqt_xdp_v2_4_c.sequence_number_reset_message.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time_ns.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.product_id.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.channel_id.size

-- Display: Sequence Number Reset Message
nyse_nationalequities_bqt_xdp_v2_4_c.sequence_number_reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Number Reset Message
nyse_nationalequities_bqt_xdp_v2_4_c.sequence_number_reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nationalequities_bqt_xdp_v2_4_c.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = source_time

  if not packet.visited then
    nyse_nationalequities_bqt_xdp_v2_4_c.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nationalequities_bqt_xdp_v2_4_c.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_nationalequities_bqt_xdp_v2_4_c.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_nationalequities_bqt_xdp_v2_4_c.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Number Reset Message
nyse_nationalequities_bqt_xdp_v2_4_c.sequence_number_reset_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.sequence_number_reset_message, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.sequence_number_reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.sequence_number_reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.sequence_number_reset_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

nyse_nationalequities_bqt_xdp_v2_4_c.payload = {}

-- Dispatch: Payload
nyse_nationalequities_bqt_xdp_v2_4_c.payload.dispatch = {
  [1] = nyse_nationalequities_bqt_xdp_v2_4_c.sequence_number_reset_message.dissect,
  [2] = nyse_nationalequities_bqt_xdp_v2_4_c.source_time_reference_message.dissect,
  [3] = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_message.dissect,
  [32] = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_clear_message.dissect,
  [34] = nyse_nationalequities_bqt_xdp_v2_4_c.security_status_message.dissect,
  [10] = nyse_nationalequities_bqt_xdp_v2_4_c.retransmission_request_message.dissect,
  [13] = nyse_nationalequities_bqt_xdp_v2_4_c.symbol_index_mapping_request_message.dissect,
  [15] = nyse_nationalequities_bqt_xdp_v2_4_c.refresh_request_message.dissect,
  [31] = nyse_nationalequities_bqt_xdp_v2_4_c.message_unavailable_message.dissect,
  [35] = nyse_nationalequities_bqt_xdp_v2_4_c.refresh_header_message.dissect,
  [11] = nyse_nationalequities_bqt_xdp_v2_4_c.request_response_message.dissect,
  [12] = nyse_nationalequities_bqt_xdp_v2_4_c.heartbeat_response_message.dissect,
  [142] = nyse_nationalequities_bqt_xdp_v2_4_c.best_quotes_message.dissect,
  [143] = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_single_sided_quote_message.dissect,
  [210] = nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_trade_message.dissect,
  [220] = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_message.dissect,
  [221] = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_cancel_message.dissect,
  [212] = nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_trade_correction_message.dissect,
  [222] = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_trade_correction_message.dissect,
  [213] = nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_prior_day_trade_message.dissect,
  [214] = nyse_nationalequities_bqt_xdp_v2_4_c.trf_fractional_prior_day_trade_cancel_message.dissect,
  [202] = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_fractional_stock_summary_message.dissect,
  [201] = nyse_nationalequities_bqt_xdp_v2_4_c.consolidated_fractional_volume_message.dissect,
}

-- Dissect: Payload
nyse_nationalequities_bqt_xdp_v2_4_c.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nyse_nationalequities_bqt_xdp_v2_4_c.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header

nyse_nationalequities_bqt_xdp_v2_4_c.message_header = {}

-- Size: Message Header
nyse_nationalequities_bqt_xdp_v2_4_c.message_header.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.message_size.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.message_type.size

-- Display: Message Header
nyse_nationalequities_bqt_xdp_v2_4_c.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nyse_nationalequities_bqt_xdp_v2_4_c.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: 2 Byte Unsigned Fixed Width Integer
  index, message_size = nyse_nationalequities_bqt_xdp_v2_4_c.message_size.dissect(buffer, index, packet, parent)

  -- Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 23 values
  index, message_type = nyse_nationalequities_bqt_xdp_v2_4_c.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nyse_nationalequities_bqt_xdp_v2_4_c.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.message_header, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message

nyse_nationalequities_bqt_xdp_v2_4_c.message = {}

-- Display: Message
nyse_nationalequities_bqt_xdp_v2_4_c.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nyse_nationalequities_bqt_xdp_v2_4_c.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nyse_nationalequities_bqt_xdp_v2_4_c.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 2, 2):le_uint()

  -- Payload: Runtime Type with 23 branches
  index = nyse_nationalequities_bqt_xdp_v2_4_c.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nyse_nationalequities_bqt_xdp_v2_4_c.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(nyse_nationalequities_bqt_xdp_v2_4_c.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_nationalequities_bqt_xdp_v2_4_c.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nyse_nationalequities_bqt_xdp_v2_4_c.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_nationalequities_bqt_xdp_v2_4_c.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Send Time: The time when this packet was published to the multicast channel

nyse_nationalequities_bqt_xdp_v2_4_c.send_time = {}

-- Size: Send Time
nyse_nationalequities_bqt_xdp_v2_4_c.send_time.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.seconds.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.nanoseconds.size

-- Display: Send Time
nyse_nationalequities_bqt_xdp_v2_4_c.send_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = nyse_nationalequities_bqt_xdp_v2_4_c.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Send Time
nyse_nationalequities_bqt_xdp_v2_4_c.send_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: 4 Byte Unsigned Fixed Width Integer
  index, seconds = nyse_nationalequities_bqt_xdp_v2_4_c.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: 4 Byte Unsigned Fixed Width Integer
  index, nanoseconds = nyse_nationalequities_bqt_xdp_v2_4_c.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local send_time = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, send_time
end

-- Dissect: Send Time
nyse_nationalequities_bqt_xdp_v2_4_c.send_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):le_uint()
    local nanoseconds = buffer(offset + 4, 4):le_uint()
    local length = nyse_nationalequities_bqt_xdp_v2_4_c.send_time.size
    -- The preference picks the field declared in its time base
    local field = omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.send_time_utc
    if nyse_nationalequities_bqt_xdp_v2_4_c.timestamp_format == 2 then field = omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.send_time end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.send_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.send_time.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet Header

nyse_nationalequities_bqt_xdp_v2_4_c.packet_header = {}

-- Size: Packet Header
nyse_nationalequities_bqt_xdp_v2_4_c.packet_header.size =
  nyse_nationalequities_bqt_xdp_v2_4_c.packet_size.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.delivery_flag.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.message_count.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.sequence_number.size + 
  nyse_nationalequities_bqt_xdp_v2_4_c.send_time.size

-- Display: Packet Header
nyse_nationalequities_bqt_xdp_v2_4_c.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nyse_nationalequities_bqt_xdp_v2_4_c.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Size: 2 Byte Unsigned Fixed Width Integer
  index, packet_size = nyse_nationalequities_bqt_xdp_v2_4_c.packet_size.dissect(buffer, index, packet, parent)

  -- Delivery Flag: 1 Byte Unsigned Fixed Width Integer Enum with 11 values
  index, delivery_flag = nyse_nationalequities_bqt_xdp_v2_4_c.delivery_flag.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = nyse_nationalequities_bqt_xdp_v2_4_c.message_count.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = nyse_nationalequities_bqt_xdp_v2_4_c.sequence_number.dissect(buffer, index, packet, parent)

  -- Send Time: Struct of 2 fields
  index, send_time = nyse_nationalequities_bqt_xdp_v2_4_c.send_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
nyse_nationalequities_bqt_xdp_v2_4_c.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c.fields.packet_header, buffer(offset, 0))
    local index = nyse_nationalequities_bqt_xdp_v2_4_c.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_bqt_xdp_v2_4_c.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_bqt_xdp_v2_4_c.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Xdp Udp Packet

nyse_nationalequities_bqt_xdp_v2_4_c.packet = {}

-- Verify required size of Udp packet
nyse_nationalequities_bqt_xdp_v2_4_c.packet.requiredsize = function(buffer)
  return buffer:len() >= nyse_nationalequities_bqt_xdp_v2_4_c.packet_header.size
end

-- Dissect Packet
nyse_nationalequities_bqt_xdp_v2_4_c.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nyse_nationalequities_bqt_xdp_v2_4_c.conversation.data(packet)
  if not packet.visited then
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.price_scale_code.frames[packet.number] = data.price_scale_code.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
  end
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = data.source_time.frames[packet.number]
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = data.source_time.frames[packet.number]
  nyse_nationalequities_bqt_xdp_v2_4_c.price_scale_code.current = data.price_scale_code.frames[packet.number]
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = data.source_time.frames[packet.number]
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = data.source_time.frames[packet.number]
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = data.source_time.frames[packet.number]
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = data.source_time.frames[packet.number]
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = data.source_time.frames[packet.number]
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = data.source_time.frames[packet.number]
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = data.source_time.frames[packet.number]
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = data.source_time.frames[packet.number]
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = data.source_time.frames[packet.number]
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = data.source_time.frames[packet.number]
  nyse_nationalequities_bqt_xdp_v2_4_c.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = nyse_nationalequities_bqt_xdp_v2_4_c.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload and message_index < message_count do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_nyse_nationalequities_bqt_xdp_v2_4_c.experts.undecoded, "Message Size runs past the end of the payload")
      break
    end

    -- Dependency element: Message Size
    local message_size = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_size < 4 then
      parent:add_proto_expert_info(omi_nyse_nationalequities_bqt_xdp_v2_4_c.experts.message_size_too_small, "Message of "..message_size.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = nyse_nationalequities_bqt_xdp_v2_4_c.message.dissect(buffer, index, packet, parent, message_size, message_index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Bytes the count leaves are no entry it states
  if message_index >= message_count and index < end_of_payload then
    parent:add_proto_expert_info(omi_nyse_nationalequities_bqt_xdp_v2_4_c.experts.uncounted, "Bytes remain past the "..message_count.." Message the count states")
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nyse_nationalequities_bqt_xdp_v2_4_c.init()
  nyse_nationalequities_bqt_xdp_v2_4_c.source_time.current = nil
  nyse_nationalequities_bqt_xdp_v2_4_c.price_scale_code.current = nil
  nyse_nationalequities_bqt_xdp_v2_4_c.conversation.current = nil
  nyse_nationalequities_bqt_xdp_v2_4_c.conversation.flows = {}
end

-- Dissector for Nyse NationalEquities Bqt Xdp 2.4.c
function omi_nyse_nationalequities_bqt_xdp_v2_4_c.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nyse_nationalequities_bqt_xdp_v2_4_c.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nyse_nationalequities_bqt_xdp_v2_4_c, buffer(), omi_nyse_nationalequities_bqt_xdp_v2_4_c.description, "("..buffer:len().." Bytes)")
  return nyse_nationalequities_bqt_xdp_v2_4_c.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
nyse_nationalequities_bqt_xdp_v2_4_c.packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local message_type = buffer(18, 2):le_uint()

  -- Sequence Number Reset Message
  if message_type == 1 then
    return true
  end

  -- Source Time Reference Message
  if message_type == 2 then
    return true
  end

  -- Symbol Index Mapping Message
  if message_type == 3 then
    return true
  end

  -- Symbol Clear Message
  if message_type == 32 then
    return true
  end

  -- Security Status Message
  if message_type == 34 then
    return true
  end

  -- Retransmission Request Message
  if message_type == 10 then
    return true
  end

  -- Symbol Index Mapping Request Message
  if message_type == 13 then
    return true
  end

  -- Refresh Request Message
  if message_type == 15 then
    return true
  end

  -- Message Unavailable Message
  if message_type == 31 then
    return true
  end

  -- Refresh Header Message
  if message_type == 35 then
    return true
  end

  -- Request Response Message
  if message_type == 11 then
    return true
  end

  -- Heartbeat Response Message
  if message_type == 12 then
    return true
  end

  -- Best Quotes Message
  if message_type == 142 then
    return true
  end

  -- Consolidated Single Sided Quote Message
  if message_type == 143 then
    return true
  end

  -- Trf Fractional Trade Message
  if message_type == 210 then
    return true
  end

  -- Consolidated Trade Message
  if message_type == 220 then
    return true
  end

  -- Consolidated Trade Cancel Message
  if message_type == 221 then
    return true
  end

  -- Trf Fractional Trade Correction Message
  if message_type == 212 then
    return true
  end

  -- Consolidated Trade Correction Message
  if message_type == 222 then
    return true
  end

  -- Trf Fractional Prior Day Trade Message
  if message_type == 213 then
    return true
  end

  -- Trf Fractional Prior Day Trade Cancel Message
  if message_type == 214 then
    return true
  end

  -- Consolidated Fractional Stock Summary Message
  if message_type == 202 then
    return true
  end

  -- Consolidated Fractional Volume Message
  if message_type == 201 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nyse NationalEquities Bqt Xdp 2.4.c (Udp)
local function omi_nyse_nationalequities_bqt_xdp_v2_4_c_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nyse_nationalequities_bqt_xdp_v2_4_c.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not nyse_nationalequities_bqt_xdp_v2_4_c.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nyse_nationalequities_bqt_xdp_v2_4_c
  omi_nyse_nationalequities_bqt_xdp_v2_4_c.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nyse NationalEquities Bqt Xdp 2.4.c
omi_nyse_nationalequities_bqt_xdp_v2_4_c:register_heuristic("udp", omi_nyse_nationalequities_bqt_xdp_v2_4_c_udp_heuristic)

-- Register Nyse NationalEquities Bqt Xdp 2.4.c for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nyse_nationalequities_bqt_xdp_v2_4_c)
