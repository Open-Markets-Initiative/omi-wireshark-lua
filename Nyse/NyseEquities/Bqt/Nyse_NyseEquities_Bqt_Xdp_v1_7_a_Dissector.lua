-----------------------------------------------------------------------
-- Nyse NyseEquities Bqt Xdp v1.7.a Lua Wireshark Dissector
--
-- Protocol:
--   Organization: New York Stock Exchange
--   Version: 1.7.a
--   Publication: Wednesday, June 1, 2016
--   Model: Nyse.NyseEquities.Bqt.Xdp.v1.7.a
--   Specification: NYSE_BQT_Client_Specification.pdf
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

-- Nyse NyseEquities Bqt Xdp 1.7.a Protocol
local omi_nyse_nyseequities_bqt_xdp_v1_7_a = Proto("Omi.Nyse.NyseEquities.Bqt.Xdp.v1.7.a", "Nyse NyseEquities Bqt Xdp 1.7.a")

-- Protocol table
local nyse_nyseequities_bqt_xdp_v1_7_a = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nyse NyseEquities Bqt Xdp 1.7.a Fields
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ask_price = ProtoField.new("Ask Price", "nyse.nyseequities.bqt.xdp.v1.7.a.askprice", ftypes.UINT32, nil, nil, nil, "The Ask price. Use the Price scale from the symbol mapping index.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ask_quote_condition = ProtoField.new("Ask Quote Condition", "nyse.nyseequities.bqt.xdp.v1.7.a.askquotecondition", ftypes.STRING)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ask_volume = ProtoField.new("Ask Volume", "nyse.nyseequities.bqt.xdp.v1.7.a.askvolume", ftypes.UINT32, nil, nil, nil, "The Ask size")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.begin_seq_num = ProtoField.new("Begin Seq Num", "nyse.nyseequities.bqt.xdp.v1.7.a.beginseqnum", ftypes.UINT32, nil, nil, nil, "The beginning sequence number of the range of messages to be retransmitted.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.bid_price = ProtoField.new("Bid Price", "nyse.nyseequities.bqt.xdp.v1.7.a.bidprice", ftypes.UINT32, nil, nil, nil, "The Bid price. Use the Price scale from the symbol mapping index.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.bid_quote_condition = ProtoField.new("Bid Quote Condition", "nyse.nyseequities.bqt.xdp.v1.7.a.bidquotecondition", ftypes.STRING)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.bid_volume = ProtoField.new("Bid Volume", "nyse.nyseequities.bqt.xdp.v1.7.a.bidvolume", ftypes.UINT32, nil, nil, nil, "The Bid size")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.channel_id = ProtoField.new("Channel Id", "nyse.nyseequities.bqt.xdp.v1.7.a.channelid", ftypes.UINT8, nil, nil, nil, "The ID of the multicast channel over which the packet was sent.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.close = ProtoField.new("Close", "nyse.nyseequities.bqt.xdp.v1.7.a.close", ftypes.UINT32, nil, nil, nil, "The Closing price of the stock for the day. Use the Price scale from the symbol mapping index.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.close_price = ProtoField.new("Close Price", "nyse.nyseequities.bqt.xdp.v1.7.a.closeprice", ftypes.STRING, nil, nil, nil, "Market ID/Closing Price pairs")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.complete = ProtoField.new("Complete", "nyse.nyseequities.bqt.xdp.v1.7.a.complete", ftypes.UINT8, nil, nil, nil, "Completion indicator")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.current_refresh_pkt = ProtoField.new("Current Refresh Pkt", "nyse.nyseequities.bqt.xdp.v1.7.a.currentrefreshpkt", ftypes.UINT16, nil, nil, nil, "The current refresh packet in the update")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.delivery_flag = ProtoField.new("Delivery Flag", "nyse.nyseequities.bqt.xdp.v1.7.a.deliveryflag", ftypes.UINT8, nil, nil, nil, "A flag that indicates whether this is an original, retransmitted, or ‘replayed’ message.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.end_seq_num = ProtoField.new("End Seq Num", "nyse.nyseequities.bqt.xdp.v1.7.a.endseqnum", ftypes.UINT32, nil, nil, nil, "The end sequence number of the range of messages to be retransmitted.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.exchange_code = ProtoField.new("Exchange Code", "nyse.nyseequities.bqt.xdp.v1.7.a.exchangecode", ftypes.STRING, nil, nil, nil, "For listed equity markets, the market where this symbol is listed")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.full_refresh_header = ProtoField.new("Full Refresh Header", "nyse.nyseequities.bqt.xdp.v1.7.a.fullrefreshheader", ftypes.STRING, nil, nil, nil, "Sequence number fields that only the full Refresh Header carries.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.halt_condition = ProtoField.new("Halt Condition", "nyse.nyseequities.bqt.xdp.v1.7.a.haltcondition", ftypes.STRING, nil, nil, nil, "Halt condition indicator")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.high_price = ProtoField.new("High Price", "nyse.nyseequities.bqt.xdp.v1.7.a.highprice", ftypes.UINT32, nil, nil, nil, "The High price of the stock for the day. Use the Price scale from the symbol mapping index.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.last_seq_num = ProtoField.new("Last Seq Num", "nyse.nyseequities.bqt.xdp.v1.7.a.lastseqnum", ftypes.UINT32, nil, nil, nil, "The last sequence number sent on the channel for any symbol. The refresh is the state of the order book as of this sequence number.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.last_symbol_seq_num = ProtoField.new("Last Symbol Seq Num", "nyse.nyseequities.bqt.xdp.v1.7.a.lastsymbolseqnum", ftypes.UINT32, nil, nil, nil, "The last symbol sequence number sent for this symbol. The refresh is the symbol state of this symbol as of this symbol sequence number.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.liquidity_flag = ProtoField.new("Liquidity Flag", "nyse.nyseequities.bqt.xdp.v1.7.a.liquidityflag", ftypes.UINT8, nil, nil, nil, "This field indicates which side added liquidity to the trade. Bit Shift values: 0x01 Buy Side, 0x02 Sell Side, 0x04 No Liquidity added. A value of 32 or ' ' denotes information not available from source system.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.lot_size = ProtoField.new("Lot Size", "nyse.nyseequities.bqt.xdp.v1.7.a.lotsize", ftypes.UINT16, nil, nil, nil, "Round lot size in shares.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.low_price = ProtoField.new("Low Price", "nyse.nyseequities.bqt.xdp.v1.7.a.lowprice", ftypes.UINT32, nil, nil, nil, "The Low price of the stock for the day. Use the Price scale from the symbol mapping index.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.market_id = ProtoField.new("Market Id", "nyse.nyseequities.bqt.xdp.v1.7.a.marketid", ftypes.UINT16, nil, nil, nil, "ID of the Originating Market")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.market_id_of_best_ask = ProtoField.new("Market Id Of Best Ask", "nyse.nyseequities.bqt.xdp.v1.7.a.marketidofbestask", ftypes.UINT16, nil, nil, nil, "The ID of the Originating Market of best ask")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.market_id_of_best_bid = ProtoField.new("Market Id Of Best Bid", "nyse.nyseequities.bqt.xdp.v1.7.a.marketidofbestbid", ftypes.UINT16, nil, nil, nil, "The ID of the Originating Market of best bid")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.market_id_of_high_price = ProtoField.new("Market Id Of High Price", "nyse.nyseequities.bqt.xdp.v1.7.a.marketidofhighprice", ftypes.UINT16, nil, nil, nil, "The ID of the Originating Market")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.market_id_of_low_price = ProtoField.new("Market Id Of Low Price", "nyse.nyseequities.bqt.xdp.v1.7.a.marketidoflowprice", ftypes.UINT16, nil, nil, nil, "The ID of the Originating Market")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.market_id_of_open_price = ProtoField.new("Market Id Of Open Price", "nyse.nyseequities.bqt.xdp.v1.7.a.marketidofopenprice", ftypes.UINT16, nil, nil, nil, "The ID of the Originating Market")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.market_id_of_the_close = ProtoField.new("Market Id Of The Close", "nyse.nyseequities.bqt.xdp.v1.7.a.marketidoftheclose", ftypes.UINT16, nil, nil, nil, "The ID of the Originating Market")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.market_state = ProtoField.new("Market State", "nyse.nyseequities.bqt.xdp.v1.7.a.marketstate", ftypes.STRING, nil, nil, nil, "The current Market State, which this msg updates if the Security Status field contains a Market State Code.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.message_count = ProtoField.new("Message Count", "nyse.nyseequities.bqt.xdp.v1.7.a.messagecount", ftypes.UINT8, nil, nil, nil, "The number of messages in this packet")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.message_size = ProtoField.new("Message Size", "nyse.nyseequities.bqt.xdp.v1.7.a.messagesize", ftypes.UINT16, nil, nil, nil, "The size of this message in bytes")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.message_type = ProtoField.new("Message Type", "nyse.nyseequities.bqt.xdp.v1.7.a.messagetype", ftypes.UINT16, nil, nil, nil, "The type of this message")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.mpv = ProtoField.new("Mpv", "nyse.nyseequities.bqt.xdp.v1.7.a.mpv", ftypes.UINT16, nil, nil, nil, "The minimum increment for a trade price, in 100ths of a cent. Typically 1, or $0.0001, but for some Tick Pilot stocks, can be 500, or $0.05.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.nanoseconds = ProtoField.new("Nanoseconds", "nyse.nyseequities.bqt.xdp.v1.7.a.nanoseconds", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the Send Time")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.next_source_seq_number = ProtoField.new("Next Source Seq Number", "nyse.nyseequities.bqt.xdp.v1.7.a.nextsourceseqnumber", ftypes.UINT32, nil, nil, nil, "The source sequence number value that the recipient should expect in the immediately succeeding data packet for the specified symbol.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.num_close_prices = ProtoField.new("Num Close Prices", "nyse.nyseequities.bqt.xdp.v1.7.a.numcloseprices", ftypes.UINT8, nil, nil, nil, "The number of Market ID/Closing Price pairs. Values can be 0-3")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ok_for_late_hours = ProtoField.new("Ok For Late Hours", "nyse.nyseequities.bqt.xdp.v1.7.a.okforlatehours", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ok_for_morning_hours = ProtoField.new("Ok For Morning Hours", "nyse.nyseequities.bqt.xdp.v1.7.a.okformorninghours", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ok_for_national_hours_core = ProtoField.new("Ok For National Hours Core", "nyse.nyseequities.bqt.xdp.v1.7.a.okfornationalhourscore", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Ok for national hours (core)")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.open = ProtoField.new("Open", "nyse.nyseequities.bqt.xdp.v1.7.a.open", ftypes.UINT32, nil, nil, nil, "The Opening price of the stock for the day. Use the Price scale from the symbol mapping index.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.original_trade_id = ProtoField.new("Original Trade Id", "nyse.nyseequities.bqt.xdp.v1.7.a.originaltradeid", ftypes.UINT32, nil, nil, nil, "The ID of the Trade being corrected")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.packet_size = ProtoField.new("Packet Size", "nyse.nyseequities.bqt.xdp.v1.7.a.packetsize", ftypes.UINT16, nil, nil, nil, "The size of the packet in bytes, including this 16 byte packet header")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.prev_close_price = ProtoField.new("Prev Close Price", "nyse.nyseequities.bqt.xdp.v1.7.a.prevcloseprice", ftypes.UINT32, nil, nil, nil, "The previous day’s closing price for this security.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.prev_close_volume = ProtoField.new("Prev Close Volume", "nyse.nyseequities.bqt.xdp.v1.7.a.prevclosevolume", ftypes.UINT32, nil, nil, nil, "The previous day’s closing volume for the security.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price = ProtoField.new("Price", "nyse.nyseequities.bqt.xdp.v1.7.a.price", ftypes.UINT32, nil, nil, nil, "The price. Use the PriceScaleCode in the Symbol Mapping msg). See the XDP Common Client Specification.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price_1 = ProtoField.new("Price 1", "nyse.nyseequities.bqt.xdp.v1.7.a.price1", ftypes.UINT32, nil, nil, nil, "Default value is 0")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price_2 = ProtoField.new("Price 2", "nyse.nyseequities.bqt.xdp.v1.7.a.price2", ftypes.UINT32, nil, nil, nil, "Default value is 0")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price_resolution = ProtoField.new("Price Resolution", "nyse.nyseequities.bqt.xdp.v1.7.a.priceresolution", ftypes.UINT8, nil, nil, nil, "All Penny, Penny/Nickel, Nickel/Dime")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price_scale_code = ProtoField.new("Price Scale Code", "nyse.nyseequities.bqt.xdp.v1.7.a.pricescalecode", ftypes.UINT8, nil, nil, nil, "Specifies placement of the decimal point in price fields for this security.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.product_id = ProtoField.new("Product Id", "nyse.nyseequities.bqt.xdp.v1.7.a.productid", ftypes.UINT8, nil, nil, nil, "The unique ID for this NYSE feed listed in the feed’s client specification.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.quote_condition = ProtoField.new("Quote Condition", "nyse.nyseequities.bqt.xdp.v1.7.a.quotecondition", ftypes.STRING, nil, nil, nil, "Quote Condition value")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.reason = ProtoField.new("Reason", "nyse.nyseequities.bqt.xdp.v1.7.a.reason", ftypes.UINT8, nil, nil, nil, "Reason for this update")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.request_seq_num = ProtoField.new("Request Seq Num", "nyse.nyseequities.bqt.xdp.v1.7.a.requestseqnum", ftypes.UINT32, nil, nil, nil, "The sequence number of the request message sent by the client. This can be used by the client to couple this response with the original request message.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.reserved_1 = ProtoField.new("Reserved 1", "nyse.nyseequities.bqt.xdp.v1.7.a.reserved1", ftypes.BYTES, nil, nil, nil, "This field is reserved for future use")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.reserved_2 = ProtoField.new("Reserved 2", "nyse.nyseequities.bqt.xdp.v1.7.a.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved for future use. Disregard any content.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.reserved_5 = ProtoField.new("Reserved 5", "nyse.nyseequities.bqt.xdp.v1.7.a.reserved5", ftypes.UINT8, nil, base.DEC, 0xF8, "Reserved")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.reserved_6 = ProtoField.new("Reserved 6", "nyse.nyseequities.bqt.xdp.v1.7.a.reserved6", ftypes.UINT8, nil, base.DEC, 0xFC, "Reserved")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.retail_interest_on_the_ask_side = ProtoField.new("Retail Interest On The Ask Side", "nyse.nyseequities.bqt.xdp.v1.7.a.retailinterestontheaskside", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.retail_interest_on_the_bid_side = ProtoField.new("Retail Interest On The Bid Side", "nyse.nyseequities.bqt.xdp.v1.7.a.retailinterestonthebidside", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.retail_pricing_indicator = ProtoField.new("Retail Pricing Indicator", "nyse.nyseequities.bqt.xdp.v1.7.a.retailpricingindicator", ftypes.STRING)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.retransmit_method = ProtoField.new("Retransmit Method", "nyse.nyseequities.bqt.xdp.v1.7.a.retransmitmethod", ftypes.UINT8, nil, nil, nil, "The delivery method for the requested symbol index mapping information.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.round_lot = ProtoField.new("Round Lot", "nyse.nyseequities.bqt.xdp.v1.7.a.roundlot", ftypes.STRING, nil, nil, nil, "Round Lots Accepted")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.seconds_utc = ProtoField.new("Seconds", "nyse.nyseequities.bqt.xdp.v1.7.a.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this packet was published to the multicast channel, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.seconds = ProtoField.new("Seconds", "nyse.nyseequities.bqt.xdp.v1.7.a.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this packet was published to the multicast channel, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.security_status = ProtoField.new("Security Status", "nyse.nyseequities.bqt.xdp.v1.7.a.securitystatus", ftypes.STRING, nil, nil, nil, "The new status that this security is transitioning to.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.security_type = ProtoField.new("Security Type", "nyse.nyseequities.bqt.xdp.v1.7.a.securitytype", ftypes.STRING, nil, nil, nil, "Type of Security used by Arca, National and American")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.send_time_utc = ProtoField.new("Send Time", "nyse.nyseequities.bqt.xdp.v1.7.a.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this packet was published to the multicast channel")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.send_time = ProtoField.new("Send Time", "nyse.nyseequities.bqt.xdp.v1.7.a.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this packet was published to the multicast channel")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.sequence_number = ProtoField.new("Sequence Number", "nyse.nyseequities.bqt.xdp.v1.7.a.sequencenumber", ftypes.UINT32, nil, nil, nil, "The message sequence number of the first message in this packet")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.session_state = ProtoField.new("Session State", "nyse.nyseequities.bqt.xdp.v1.7.a.sessionstate", ftypes.STRING, nil, nil, nil, "The current Session State.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.side = ProtoField.new("Side", "nyse.nyseequities.bqt.xdp.v1.7.a.side", ftypes.STRING, nil, nil, nil, "The side of the order")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.source_id = ProtoField.new("Source Id", "nyse.nyseequities.bqt.xdp.v1.7.a.sourceid", ftypes.STRING, nil, nil, nil, "The ID of the client requesting this retransmission . This field is up to 9 characters, null terminated.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.source_time_utc = ProtoField.new("Source Time", "nyse.nyseequities.bqt.xdp.v1.7.a.sourcetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this msg was generated in the order book, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.source_time = ProtoField.new("Source Time", "nyse.nyseequities.bqt.xdp.v1.7.a.sourcetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this msg was generated in the order book, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.source_time_ns = ProtoField.new("Source Time Ns", "nyse.nyseequities.bqt.xdp.v1.7.a.sourcetimens", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the SourceTime")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ssr_state = ProtoField.new("Ssr State", "nyse.nyseequities.bqt.xdp.v1.7.a.ssrstate", ftypes.STRING, nil, nil, nil, "The current SSR state, which this msg updates if the Security Status field contains an SSR Code.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ssr_triggering_exchange_id = ProtoField.new("Ssr Triggering Exchange Id", "nyse.nyseequities.bqt.xdp.v1.7.a.ssrtriggeringexchangeid", ftypes.STRING, nil, nil, nil, "This field is only populated when securityStatus = ‘A’, and otherwise is defaulted to ‘0x20’.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ssr_triggering_volume = ProtoField.new("Ssr Triggering Volume", "nyse.nyseequities.bqt.xdp.v1.7.a.ssrtriggeringvolume", ftypes.UINT32, nil, nil, nil, "Default value is 0. This field is only populated when securityStatus = ‘A’")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.status = ProtoField.new("Status", "nyse.nyseequities.bqt.xdp.v1.7.a.status", ftypes.STRING, nil, nil, nil, "The reason why the request was rejected.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.symbol = ProtoField.new("Symbol", "nyse.nyseequities.bqt.xdp.v1.7.a.symbol", ftypes.STRING, nil, nil, nil, "Null-terminated ASCII symbol in NYSE Symbology.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.symbol_index = ProtoField.new("Symbol Index", "nyse.nyseequities.bqt.xdp.v1.7.a.symbolindex", ftypes.UINT32, nil, nil, nil, "The unique ID of this symbol for all products within this market. This ID cannot be used to cross reference a security between markets.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.symbol_seq_number = ProtoField.new("Symbol Seq Number", "nyse.nyseequities.bqt.xdp.v1.7.a.symbolseqnumber", ftypes.UINT32, nil, nil, nil, "The unique ID of this message in the sequence of messages published for this specific symbol.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.system_id = ProtoField.new("System Id", "nyse.nyseequities.bqt.xdp.v1.7.a.systemid", ftypes.UINT8, nil, nil, nil, "ID of the Originating matching engine server.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.time = ProtoField.new("Time", "nyse.nyseequities.bqt.xdp.v1.7.a.time", ftypes.UINT32, nil, nil, nil, "Format : HHMMSSmmm (mmm = milliseconds)")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.total_refresh_pkts = ProtoField.new("Total Refresh Pkts", "nyse.nyseequities.bqt.xdp.v1.7.a.totalrefreshpkts", ftypes.UINT16, nil, nil, nil, "The total number of refresh packets you should expect in the update")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.total_volume = ProtoField.new("Total Volume", "nyse.nyseequities.bqt.xdp.v1.7.a.totalvolume", ftypes.UINT32, nil, nil, nil, "The cumulative volume for the stock throughout the day.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.trade_condition_1 = ProtoField.new("Trade Condition 1", "nyse.nyseequities.bqt.xdp.v1.7.a.tradecondition1", ftypes.STRING, nil, nil, nil, "Settlement related conditions")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.trade_condition_2 = ProtoField.new("Trade Condition 2", "nyse.nyseequities.bqt.xdp.v1.7.a.tradecondition2", ftypes.STRING, nil, nil, nil, "The reason for Trade Through Exemptions")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.trade_condition_3 = ProtoField.new("Trade Condition 3", "nyse.nyseequities.bqt.xdp.v1.7.a.tradecondition3", ftypes.STRING, nil, nil, nil, "Extended hours/sequencing related conditions")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.trade_condition_4 = ProtoField.new("Trade Condition 4", "nyse.nyseequities.bqt.xdp.v1.7.a.tradecondition4", ftypes.STRING, nil, nil, nil, "SRO Required Detail")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.trade_id = ProtoField.new("Trade Id", "nyse.nyseequities.bqt.xdp.v1.7.a.tradeid", ftypes.UINT32, nil, nil, nil, "The unique Trade ID assigned by the source system")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.trade_session = ProtoField.new("Trade Session", "nyse.nyseequities.bqt.xdp.v1.7.a.tradesession", ftypes.STRING, nil, nil, nil, "A Trading Session can be a combination of the three-bit values")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.trade_through_exempt = ProtoField.new("Trade Through Exempt", "nyse.nyseequities.bqt.xdp.v1.7.a.tradethroughexempt", ftypes.STRING)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.unit_of_trade = ProtoField.new("Unit Of Trade", "nyse.nyseequities.bqt.xdp.v1.7.a.unitoftrade", ftypes.UINT16, nil, nil, nil, "This field specifies the security Unit of Trade in shares. Valid values are 1, 10, 50 and 100")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.volume = ProtoField.new("Volume", "nyse.nyseequities.bqt.xdp.v1.7.a.volume", ftypes.UINT32, nil, nil, nil, "The order quantity in shares.")

-- Nyse NyseEquities Bqt Xdp 1.7.a Framing
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.message = ProtoField.new("Message", "nyse.nyseequities.bqt.xdp.v1.7.a.message", ftypes.STRING)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.message_header = ProtoField.new("Message Header", "nyse.nyseequities.bqt.xdp.v1.7.a.messageheader", ftypes.STRING)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.packet = ProtoField.new("Packet", "nyse.nyseequities.bqt.xdp.v1.7.a.packet", ftypes.STRING, nil, nil, nil, "Xdp Udp Packet")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.packet_header = ProtoField.new("Packet Header", "nyse.nyseequities.bqt.xdp.v1.7.a.packetheader", ftypes.STRING)

-- Nyse NyseEquities Bqt 1.7.a Application Messages
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.bqt_message = ProtoField.new("Bqt Message", "nyse.nyseequities.bqt.xdp.v1.7.a.bqtmessage", ftypes.STRING, nil, nil, nil, "This message is sent when an event causes a change in one or both sides of the BBO.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.consolidated_security_status_message = ProtoField.new("Consolidated Security Status Message", "nyse.nyseequities.bqt.xdp.v1.7.a.consolidatedsecuritystatusmessage", ftypes.STRING, nil, nil, nil, "This message is sent on both the BBO feed and the Trades feed. This message will be sent to inform the subscribers of Trading Halts on the securities traded. The Market ID allows clients to know which exchange is involved.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.consolidated_single_sided_quote_message = ProtoField.new("Consolidated Single Sided Quote Message", "nyse.nyseequities.bqt.xdp.v1.7.a.consolidatedsinglesidedquotemessage", ftypes.STRING, nil, nil, nil, "This message is sent when an event causes a change in only one side of a BBO.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.consolidated_stock_summary_message = ProtoField.new("Consolidated Stock Summary Message", "nyse.nyseequities.bqt.xdp.v1.7.a.consolidatedstocksummarymessage", ftypes.STRING, nil, nil, nil, "The stock summary message is sent every 1 minute regardless of whether there is a change to a particular value or not. In the event that there is no volume on the stock, the stock summary message will not be disseminated.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.consolidated_symbol_clear_message = ProtoField.new("Consolidated Symbol Clear Message", "nyse.nyseequities.bqt.xdp.v1.7.a.consolidatedsymbolclearmessage", ftypes.STRING, nil, nil, nil, "In case of a failure and recovery of a Matching Engine or an XDP Publisher, the publisher may send a full state refresh for every symbol affected. This kind of unrequested refresh is preceded by a Symbol Clear message. The client should react to receipt of a Symbol Clear message by clearing all state information for the specified symbol in anticipation of receiving a full state refresh.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.consolidated_trade_cancel_bust_message = ProtoField.new("Consolidated Trade Cancel Bust Message", "nyse.nyseequities.bqt.xdp.v1.7.a.consolidatedtradecancelbustmessage", ftypes.STRING, nil, nil, nil, "This message is sent when a trade is cancelled")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.consolidated_trade_correction_message = ProtoField.new("Consolidated Trade Correction Message", "nyse.nyseequities.bqt.xdp.v1.7.a.consolidatedtradecorrectionmessage", ftypes.STRING, nil, nil, nil, "This message is sent when a trade is corrected")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.consolidated_trade_message = ProtoField.new("Consolidated Trade Message", "nyse.nyseequities.bqt.xdp.v1.7.a.consolidatedtrademessage", ftypes.STRING, nil, nil, nil, "The Trade messages provided on the Trades feed are the same Trade messages provided to the Cta. All Trades are passed through and marked with the originating Market ID.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.consolidated_trading_session_change_message = ProtoField.new("Consolidated Trading Session Change Message", "nyse.nyseequities.bqt.xdp.v1.7.a.consolidatedtradingsessionchangemessage", ftypes.STRING, nil, nil, nil, "This message is sent on both the BBO feed and the Trades feed.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.consolidated_volume_message = ProtoField.new("Consolidated Volume Message", "nyse.nyseequities.bqt.xdp.v1.7.a.consolidatedvolumemessage", ftypes.STRING, nil, nil, nil, "Published on consolidated volume channels")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.heartbeat_response_message = ProtoField.new("Heartbeat Response Message", "nyse.nyseequities.bqt.xdp.v1.7.a.heartbeatresponsemessage", ftypes.STRING, nil, nil, nil, "Clients who remain connected to the Retransmission Server intraday must respond to a Heartbeat with a Heartbeat Response message within 5 seconds. If no timely client response is received, the connection will be closed.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.message_unavailable_message = ProtoField.new("Message Unavailable Message", "nyse.nyseequities.bqt.xdp.v1.7.a.messageunavailablemessage", ftypes.STRING, nil, nil, nil, "This message will be sent over the Retransmission multicast channels to inform clients of unavailability of a range of messages (or part of a range) for which they may have requested a retransmission.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.refresh_header_message = ProtoField.new("Refresh Header Message", "nyse.nyseequities.bqt.xdp.v1.7.a.refreshheadermessage", ftypes.STRING, nil, nil, nil, "The first message in each packet of refresh messages published over the Refresh multicast channels is of this type.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.refresh_request_message = ProtoField.new("Refresh Request Message", "nyse.nyseequities.bqt.xdp.v1.7.a.refreshrequestmessage", ftypes.STRING, nil, nil, nil, "Clients who have experienced a failure and need a refresh of the state of one or all symbols in a specific channel should send a Retransmission Request message via TCP to the Request Controller. A Request Response message will be sent over the TCP connection back to the client, and if the request was valid, the requested message(s) will be published over the relevant Refresh multicast channel.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.request_response_message = ProtoField.new("Request Response Message", "nyse.nyseequities.bqt.xdp.v1.7.a.requestresponsemessage", ftypes.STRING, nil, nil, nil, "This message will be sent immediately via TCP/IP in response to the client’s request for retransmission, refresh or Symbol Mapping messages.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.retransmission_request_message = ProtoField.new("Retransmission Request Message", "nyse.nyseequities.bqt.xdp.v1.7.a.retransmissionrequestmessage", ftypes.STRING, nil, nil, nil, "Clients who have experienced a sequence number gap and need a retransmission of the missed messages should send a Retransmission Request message via TCP to the Request Controller. A Request Response message will be sent over the TCP connection back to the client, and if the request was valid, the requested message(s) will be re-published over the relevant Retransmission multicast channel.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.sequence_number_reset_message = ProtoField.new("Sequence Number Reset Message", "nyse.nyseequities.bqt.xdp.v1.7.a.sequencenumberresetmessage", ftypes.STRING, nil, nil, nil, "This message is sent to reset the Message Sequence Number at start of day, or in response to failures.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.symbol_index_mapping_message = ProtoField.new("Symbol Index Mapping Message", "nyse.nyseequities.bqt.xdp.v1.7.a.symbolindexmappingmessage", ftypes.STRING, nil, nil, nil, "This message is published over the real-time data channels at system startup or in the context of a refresh sequence after a Matching Engine or XDP Publisher failover. It provides referential data for a single specified symbol.")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.symbol_index_mapping_request_message = ProtoField.new("Symbol Index Mapping Request Message", "nyse.nyseequities.bqt.xdp.v1.7.a.symbolindexmappingrequestmessage", ftypes.STRING, nil, nil, nil, "This message is sent by clients via TCP/IP requesting the Symbol Index Mapping messages for one or all symbols in a specified channel.")

-- Nyse NyseEquities Bqt Xdp 1.7.a Generated Fields
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.close_price_index = ProtoField.new("Close Price Index", "nyse.nyseequities.bqt.xdp.v1.7.a.closepriceindex", ftypes.UINT16)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.message_index = ProtoField.new("Message Index", "nyse.nyseequities.bqt.xdp.v1.7.a.messageindex", ftypes.UINT16)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.timestamp = ProtoField.new("Timestamp", "nyse.nyseequities.bqt.xdp.v1.7.a.timestamp", ftypes.UINT64)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ask_price_calculate = ProtoField.new("Ask Price Calculate", "nyse.nyseequities.bqt.xdp.v1.7.a.askpricecalculate", ftypes.DOUBLE)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.bid_price_calculate = ProtoField.new("Bid Price Calculate", "nyse.nyseequities.bqt.xdp.v1.7.a.bidpricecalculate", ftypes.DOUBLE)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.high_price_calculate = ProtoField.new("High Price Calculate", "nyse.nyseequities.bqt.xdp.v1.7.a.highpricecalculate", ftypes.DOUBLE)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.low_price_calculate = ProtoField.new("Low Price Calculate", "nyse.nyseequities.bqt.xdp.v1.7.a.lowpricecalculate", ftypes.DOUBLE)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.prev_close_price_calculate = ProtoField.new("Prev Close Price Calculate", "nyse.nyseequities.bqt.xdp.v1.7.a.prevclosepricecalculate", ftypes.DOUBLE)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price_calculate = ProtoField.new("Price Calculate", "nyse.nyseequities.bqt.xdp.v1.7.a.pricecalculate", ftypes.DOUBLE)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price_1_calculate = ProtoField.new("Price 1 Calculate", "nyse.nyseequities.bqt.xdp.v1.7.a.price1calculate", ftypes.DOUBLE)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price_2_calculate = ProtoField.new("Price 2 Calculate", "nyse.nyseequities.bqt.xdp.v1.7.a.price2calculate", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nyse_nyseequities_bqt_xdp_v1_7_a.experts.undecoded = ProtoExpert.new("nyse.nyseequities.bqt.xdp.v1.7.a.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.experts.trailing_bytes = ProtoExpert.new("nyse.nyseequities.bqt.xdp.v1.7.a.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.experts.message_size_too_small = ProtoExpert.new("nyse.nyseequities.bqt.xdp.v1.7.a.messagesizetoosmall", "Message Size too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_nyse_nyseequities_bqt_xdp_v1_7_a.experts.uncounted = ProtoExpert.new("nyse.nyseequities.bqt.xdp.v1.7.a.uncounted", "Bytes remain past the entries the count states", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Nyse NyseEquities Bqt Xdp 1.7.a Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nyse_nyseequities_bqt_xdp_v1_7_a.timestamp_format = 3

-- Prev Close Price Calculate format (true = decimal-scaled, false = raw mantissa)
nyse_nyseequities_bqt_xdp_v1_7_a.format_decimals = true


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nyse NyseEquities Bqt Xdp 1.7.a Element Dissection Options
show.records = true
show.application_messages = true
show.repeating_groups = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Nyse NyseEquities Bqt Xdp 1.7.a Show Options
omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.resolve_records = Pref.bool("Symbol Index Mapping Message", show.records, "Cache records and resolve cross-packet lookups")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs_changed()

  -- Check if preferences have changed
  if show.records ~= omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.resolve_records then
    show.records = omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.resolve_records
  end
  if show.application_messages ~= omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.show_application_messages then
    show.application_messages = omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.show_application_messages
  end
  if show.headers ~= omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.show_headers then
    show.headers = omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.show_headers
  end
  if show.padding ~= omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.show_padding then
    show.padding = omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.show_padding
  end
  if show.repeating_groups ~= omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.show_repeating_groups then
    show.repeating_groups = omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.show_repeating_groups
  end
  if show.structs ~= omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.show_structs then
    show.structs = omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.show_structs
  end
  if show.indexes ~= omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.show_indexes then
    show.indexes = omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.show_indexes
  end
  if nyse_nyseequities_bqt_xdp_v1_7_a.format_decimals ~= omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.format_decimals then
    nyse_nyseequities_bqt_xdp_v1_7_a.format_decimals = omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.format_decimals
  end
  if nyse_nyseequities_bqt_xdp_v1_7_a.timestamp_format ~= omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.timestamp_format then
    nyse_nyseequities_bqt_xdp_v1_7_a.timestamp_format = omi_nyse_nyseequities_bqt_xdp_v1_7_a.prefs.timestamp_format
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
nyse_nyseequities_bqt_xdp_v1_7_a.conversation = {}
nyse_nyseequities_bqt_xdp_v1_7_a.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
nyse_nyseequities_bqt_xdp_v1_7_a.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nyse_nyseequities_bqt_xdp_v1_7_a.conversation.data = function(packet)
  local key = nyse_nyseequities_bqt_xdp_v1_7_a.conversation.key(packet)
  local data = nyse_nyseequities_bqt_xdp_v1_7_a.conversation.flows[key]
  if data == nil then
    data = { source_time = { last = nil, frames = {} }, price_scale_code = { last = nil, frames = {} }, symbol_index_mapping_message = {} }
    nyse_nyseequities_bqt_xdp_v1_7_a.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nyse_nyseequities_bqt_xdp_v1_7_a.conversation.current = nil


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
-- Nyse NyseEquities Bqt Xdp 1.7.a Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Ask Price: The Ask price. Use the Price scale from the symbol mapping index.

nyse_nyseequities_bqt_xdp_v1_7_a.ask_price = {}

-- Size: Ask Price
nyse_nyseequities_bqt_xdp_v1_7_a.ask_price.size = 4

-- Parse: Ask Price
nyse_nyseequities_bqt_xdp_v1_7_a.ask_price.parse = TvbRange.le_uint

-- Display: Ask Price
nyse_nyseequities_bqt_xdp_v1_7_a.ask_price.display = function(value)
  return "Ask Price: "..value
end

-- Dissect: Ask Price
nyse_nyseequities_bqt_xdp_v1_7_a.ask_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.ask_price.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.ask_price.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ask_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Quote Condition

nyse_nyseequities_bqt_xdp_v1_7_a.ask_quote_condition = {}

-- Size: Ask Quote Condition
nyse_nyseequities_bqt_xdp_v1_7_a.ask_quote_condition.size = 1

-- Display: Ask Quote Condition
nyse_nyseequities_bqt_xdp_v1_7_a.ask_quote_condition.display = function(value)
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
    return "Ask Quote Condition: Slow On The Bid And Ask (W)"
  end

  return "Ask Quote Condition: Unknown("..value..")"
end

-- Dissect: Ask Quote Condition
nyse_nyseequities_bqt_xdp_v1_7_a.ask_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.ask_quote_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.ask_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ask_quote_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Volume: The Ask size

nyse_nyseequities_bqt_xdp_v1_7_a.ask_volume = {}

-- Size: Ask Volume
nyse_nyseequities_bqt_xdp_v1_7_a.ask_volume.size = 4

-- Parse: Ask Volume
nyse_nyseequities_bqt_xdp_v1_7_a.ask_volume.parse = TvbRange.le_uint

-- Display: Ask Volume
nyse_nyseequities_bqt_xdp_v1_7_a.ask_volume.display = function(value)
  return "Ask Volume: "..value
end

-- Dissect: Ask Volume
nyse_nyseequities_bqt_xdp_v1_7_a.ask_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.ask_volume.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.ask_volume.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.ask_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ask_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Begin Seq Num: The beginning sequence number of the range of messages to be retransmitted.

nyse_nyseequities_bqt_xdp_v1_7_a.begin_seq_num = {}

-- Size: Begin Seq Num
nyse_nyseequities_bqt_xdp_v1_7_a.begin_seq_num.size = 4

-- Parse: Begin Seq Num
nyse_nyseequities_bqt_xdp_v1_7_a.begin_seq_num.parse = TvbRange.le_uint

-- Display: Begin Seq Num
nyse_nyseequities_bqt_xdp_v1_7_a.begin_seq_num.display = function(value)
  return "Begin Seq Num: "..value
end

-- Dissect: Begin Seq Num
nyse_nyseequities_bqt_xdp_v1_7_a.begin_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.begin_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.begin_seq_num.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.begin_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.begin_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Price: The Bid price. Use the Price scale from the symbol mapping index.

nyse_nyseequities_bqt_xdp_v1_7_a.bid_price = {}

-- Size: Bid Price
nyse_nyseequities_bqt_xdp_v1_7_a.bid_price.size = 4

-- Parse: Bid Price
nyse_nyseequities_bqt_xdp_v1_7_a.bid_price.parse = TvbRange.le_uint

-- Display: Bid Price
nyse_nyseequities_bqt_xdp_v1_7_a.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Dissect: Bid Price
nyse_nyseequities_bqt_xdp_v1_7_a.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.bid_price.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.bid_price.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.bid_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Quote Condition

nyse_nyseequities_bqt_xdp_v1_7_a.bid_quote_condition = {}

-- Size: Bid Quote Condition
nyse_nyseequities_bqt_xdp_v1_7_a.bid_quote_condition.size = 1

-- Display: Bid Quote Condition
nyse_nyseequities_bqt_xdp_v1_7_a.bid_quote_condition.display = function(value)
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
    return "Bid Quote Condition: Slow On The Bid And Ask (W)"
  end

  return "Bid Quote Condition: Unknown("..value..")"
end

-- Dissect: Bid Quote Condition
nyse_nyseequities_bqt_xdp_v1_7_a.bid_quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.bid_quote_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.bid_quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.bid_quote_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Volume: The Bid size

nyse_nyseequities_bqt_xdp_v1_7_a.bid_volume = {}

-- Size: Bid Volume
nyse_nyseequities_bqt_xdp_v1_7_a.bid_volume.size = 4

-- Parse: Bid Volume
nyse_nyseequities_bqt_xdp_v1_7_a.bid_volume.parse = TvbRange.le_uint

-- Display: Bid Volume
nyse_nyseequities_bqt_xdp_v1_7_a.bid_volume.display = function(value)
  return "Bid Volume: "..value
end

-- Dissect: Bid Volume
nyse_nyseequities_bqt_xdp_v1_7_a.bid_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.bid_volume.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.bid_volume.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.bid_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.bid_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Channel Id: The ID of the multicast channel over which the packet was sent.

nyse_nyseequities_bqt_xdp_v1_7_a.channel_id = {}

-- Size: Channel Id
nyse_nyseequities_bqt_xdp_v1_7_a.channel_id.size = 1

-- Parse: Channel Id
nyse_nyseequities_bqt_xdp_v1_7_a.channel_id.parse = TvbRange.uint

-- Display: Channel Id
nyse_nyseequities_bqt_xdp_v1_7_a.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
nyse_nyseequities_bqt_xdp_v1_7_a.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.channel_id.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.channel_id.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.channel_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Close: The Closing price of the stock for the day. Use the Price scale from the symbol mapping
-- index.

nyse_nyseequities_bqt_xdp_v1_7_a.close = {}

-- Size: Close
nyse_nyseequities_bqt_xdp_v1_7_a.close.size = 4

-- Parse: Close
nyse_nyseequities_bqt_xdp_v1_7_a.close.parse = TvbRange.le_uint

-- Display: Close
nyse_nyseequities_bqt_xdp_v1_7_a.close.display = function(value)
  return "Close: "..value
end

-- Dissect: Close
nyse_nyseequities_bqt_xdp_v1_7_a.close.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.close.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.close.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.close, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Complete: Completion indicator

nyse_nyseequities_bqt_xdp_v1_7_a.complete = {}

-- Size: Complete
nyse_nyseequities_bqt_xdp_v1_7_a.complete.size = 1

-- Parse: Complete
nyse_nyseequities_bqt_xdp_v1_7_a.complete.parse = TvbRange.uint

-- Display: Complete
nyse_nyseequities_bqt_xdp_v1_7_a.complete.labels = {
  [0] = "Complete: Normal (0)",
  [1] = "Complete: Abnormal (1)",
}

nyse_nyseequities_bqt_xdp_v1_7_a.complete.display = function(value)
  return nyse_nyseequities_bqt_xdp_v1_7_a.complete.labels[value] or "Complete: Unknown("..value..")"
end

-- Dissect: Complete
nyse_nyseequities_bqt_xdp_v1_7_a.complete.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.complete.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.complete.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.complete.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.complete, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Current Refresh Pkt: The current refresh packet in the update

nyse_nyseequities_bqt_xdp_v1_7_a.current_refresh_pkt = {}

-- Size: Current Refresh Pkt
nyse_nyseequities_bqt_xdp_v1_7_a.current_refresh_pkt.size = 2

-- Parse: Current Refresh Pkt
nyse_nyseequities_bqt_xdp_v1_7_a.current_refresh_pkt.parse = TvbRange.le_uint

-- Display: Current Refresh Pkt
nyse_nyseequities_bqt_xdp_v1_7_a.current_refresh_pkt.display = function(value)
  return "Current Refresh Pkt: "..value
end

-- Dissect: Current Refresh Pkt
nyse_nyseequities_bqt_xdp_v1_7_a.current_refresh_pkt.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.current_refresh_pkt.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.current_refresh_pkt.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.current_refresh_pkt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.current_refresh_pkt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delivery Flag: A flag that indicates whether this is an original, retransmitted, or ‘replayed’
-- message.

nyse_nyseequities_bqt_xdp_v1_7_a.delivery_flag = {}

-- Size: Delivery Flag
nyse_nyseequities_bqt_xdp_v1_7_a.delivery_flag.size = 1

-- Parse: Delivery Flag
nyse_nyseequities_bqt_xdp_v1_7_a.delivery_flag.parse = TvbRange.uint

-- Display: Delivery Flag
nyse_nyseequities_bqt_xdp_v1_7_a.delivery_flag.labels = {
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

nyse_nyseequities_bqt_xdp_v1_7_a.delivery_flag.display = function(value)
  return nyse_nyseequities_bqt_xdp_v1_7_a.delivery_flag.labels[value] or "Delivery Flag: Unknown("..value..")"
end

-- Dissect: Delivery Flag
nyse_nyseequities_bqt_xdp_v1_7_a.delivery_flag.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.delivery_flag.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.delivery_flag.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.delivery_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.delivery_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Seq Num: The end sequence number of the range of messages to be retransmitted.

nyse_nyseequities_bqt_xdp_v1_7_a.end_seq_num = {}

-- Size: End Seq Num
nyse_nyseequities_bqt_xdp_v1_7_a.end_seq_num.size = 4

-- Parse: End Seq Num
nyse_nyseequities_bqt_xdp_v1_7_a.end_seq_num.parse = TvbRange.le_uint

-- Display: End Seq Num
nyse_nyseequities_bqt_xdp_v1_7_a.end_seq_num.display = function(value)
  return "End Seq Num: "..value
end

-- Dissect: End Seq Num
nyse_nyseequities_bqt_xdp_v1_7_a.end_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.end_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.end_seq_num.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.end_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.end_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exchange Code: For listed equity markets, the market where this symbol is listed

nyse_nyseequities_bqt_xdp_v1_7_a.exchange_code = {}

-- Size: Exchange Code
nyse_nyseequities_bqt_xdp_v1_7_a.exchange_code.size = 1

-- Display: Exchange Code
nyse_nyseequities_bqt_xdp_v1_7_a.exchange_code.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Exchange Code: No Value"
  end

  if value == "A" then
    return "Exchange Code: Nyse American (A)"
  end
  if value == "B" then
    return "Exchange Code: Global Otc (B)"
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
  if value == "U" then
    return "Exchange Code: Otcbb (U)"
  end
  if value == "V" then
    return "Exchange Code: Other Otc (V)"
  end
  if value == "Z" then
    return "Exchange Code: Bats (Z)"
  end

  return "Exchange Code: Unknown("..value..")"
end

-- Dissect: Exchange Code
nyse_nyseequities_bqt_xdp_v1_7_a.exchange_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.exchange_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.exchange_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.exchange_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Halt Condition: Halt condition indicator

nyse_nyseequities_bqt_xdp_v1_7_a.halt_condition = {}

-- Size: Halt Condition
nyse_nyseequities_bqt_xdp_v1_7_a.halt_condition.size = 1

-- Display: Halt Condition
nyse_nyseequities_bqt_xdp_v1_7_a.halt_condition.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Halt Condition: No Value"
  end

  if value == "~" then
    return "Halt Condition: Security Not Delayedhalted (~)"
  end
  if value == " " then
    return "Halt Condition: Not Applicable (<whitespace>)"
  end
  if value == "D" then
    return "Halt Condition: News Dissemination (D)"
  end
  if value == "I" then
    return "Halt Condition: Order Imbalance (I)"
  end
  if value == "P" then
    return "Halt Condition: News Pending (P)"
  end
  if value == "M" then
    return "Halt Condition: Volatility Trading Pause (M)"
  end
  if value == "X" then
    return "Halt Condition: Equipment Changeover (X)"
  end
  if value == "Z" then
    return "Halt Condition: No Open No Resume (Z)"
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
nyse_nyseequities_bqt_xdp_v1_7_a.halt_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.halt_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.halt_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.halt_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Price: The High price of the stock for the day. Use the Price scale from the symbol mapping
-- index.

nyse_nyseequities_bqt_xdp_v1_7_a.high_price = {}

-- Size: High Price
nyse_nyseequities_bqt_xdp_v1_7_a.high_price.size = 4

-- Parse: High Price
nyse_nyseequities_bqt_xdp_v1_7_a.high_price.parse = TvbRange.le_uint

-- Display: High Price
nyse_nyseequities_bqt_xdp_v1_7_a.high_price.display = function(value)
  return "High Price: "..value
end

-- Dissect: High Price
nyse_nyseequities_bqt_xdp_v1_7_a.high_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.high_price.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.high_price.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.high_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Seq Num: The last sequence number sent on the channel for any symbol. The refresh is the
-- state of the order book as of this sequence number.

nyse_nyseequities_bqt_xdp_v1_7_a.last_seq_num = {}

-- Size: Last Seq Num
nyse_nyseequities_bqt_xdp_v1_7_a.last_seq_num.size = 4

-- Parse: Last Seq Num
nyse_nyseequities_bqt_xdp_v1_7_a.last_seq_num.parse = TvbRange.le_uint

-- Display: Last Seq Num
nyse_nyseequities_bqt_xdp_v1_7_a.last_seq_num.display = function(value)
  return "Last Seq Num: "..value
end

-- Dissect: Last Seq Num
nyse_nyseequities_bqt_xdp_v1_7_a.last_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.last_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.last_seq_num.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.last_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.last_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Symbol Seq Num: The last symbol sequence number sent for this symbol. The refresh is the
-- symbol state of this symbol as of this symbol sequence number.

nyse_nyseequities_bqt_xdp_v1_7_a.last_symbol_seq_num = {}

-- Size: Last Symbol Seq Num
nyse_nyseequities_bqt_xdp_v1_7_a.last_symbol_seq_num.size = 4

-- Parse: Last Symbol Seq Num
nyse_nyseequities_bqt_xdp_v1_7_a.last_symbol_seq_num.parse = TvbRange.le_uint

-- Display: Last Symbol Seq Num
nyse_nyseequities_bqt_xdp_v1_7_a.last_symbol_seq_num.display = function(value)
  return "Last Symbol Seq Num: "..value
end

-- Dissect: Last Symbol Seq Num
nyse_nyseequities_bqt_xdp_v1_7_a.last_symbol_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.last_symbol_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.last_symbol_seq_num.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.last_symbol_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.last_symbol_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidity Flag: This field indicates which side added liquidity to the trade. Bit Shift values:
-- 0x01 Buy Side, 0x02 Sell Side, 0x04 No Liquidity added. A value of 32 or ' ' denotes information
-- not available from source system.

nyse_nyseequities_bqt_xdp_v1_7_a.liquidity_flag = {}

-- Size: Liquidity Flag
nyse_nyseequities_bqt_xdp_v1_7_a.liquidity_flag.size = 1

-- Parse: Liquidity Flag
nyse_nyseequities_bqt_xdp_v1_7_a.liquidity_flag.parse = TvbRange.uint

-- Display: Liquidity Flag
nyse_nyseequities_bqt_xdp_v1_7_a.liquidity_flag.display = function(value)
  return "Liquidity Flag: "..value
end

-- Dissect: Liquidity Flag
nyse_nyseequities_bqt_xdp_v1_7_a.liquidity_flag.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.liquidity_flag.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.liquidity_flag.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.liquidity_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.liquidity_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lot Size: Round lot size in shares.

nyse_nyseequities_bqt_xdp_v1_7_a.lot_size = {}

-- Size: Lot Size
nyse_nyseequities_bqt_xdp_v1_7_a.lot_size.size = 2

-- Parse: Lot Size
nyse_nyseequities_bqt_xdp_v1_7_a.lot_size.parse = TvbRange.le_uint

-- Display: Lot Size
nyse_nyseequities_bqt_xdp_v1_7_a.lot_size.display = function(value)
  return "Lot Size: "..value
end

-- Dissect: Lot Size
nyse_nyseequities_bqt_xdp_v1_7_a.lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.lot_size.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.lot_size.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.lot_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Price: The Low price of the stock for the day. Use the Price scale from the symbol mapping
-- index.

nyse_nyseequities_bqt_xdp_v1_7_a.low_price = {}

-- Size: Low Price
nyse_nyseequities_bqt_xdp_v1_7_a.low_price.size = 4

-- Parse: Low Price
nyse_nyseequities_bqt_xdp_v1_7_a.low_price.parse = TvbRange.le_uint

-- Display: Low Price
nyse_nyseequities_bqt_xdp_v1_7_a.low_price.display = function(value)
  return "Low Price: "..value
end

-- Dissect: Low Price
nyse_nyseequities_bqt_xdp_v1_7_a.low_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.low_price.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.low_price.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.low_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Id: ID of the Originating Market

nyse_nyseequities_bqt_xdp_v1_7_a.market_id = {}

-- Size: Market Id
nyse_nyseequities_bqt_xdp_v1_7_a.market_id.size = 2

-- Parse: Market Id
nyse_nyseequities_bqt_xdp_v1_7_a.market_id.parse = TvbRange.le_uint

-- Display: Market Id
nyse_nyseequities_bqt_xdp_v1_7_a.market_id.labels = {
  [0] = "Market Id: Nyse Group Bqt (0)",
  [1] = "Market Id: Nyse (1)",
  [3] = "Market Id: Nyse Arca (3)",
  [9] = "Market Id: Nyse Mkt (9)",
}

nyse_nyseequities_bqt_xdp_v1_7_a.market_id.display = function(value)
  return nyse_nyseequities_bqt_xdp_v1_7_a.market_id.labels[value] or "Market Id: Unknown("..value..")"
end

-- Dissect: Market Id
nyse_nyseequities_bqt_xdp_v1_7_a.market_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.market_id.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.market_id.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.market_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.market_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Id Of Best Ask: The ID of the Originating Market of best ask

nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_ask = {}

-- Size: Market Id Of Best Ask
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_ask.size = 2

-- Parse: Market Id Of Best Ask
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_ask.parse = TvbRange.le_uint

-- Display: Market Id Of Best Ask
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_ask.labels = {
  [0] = "Market Id Of Best Ask: Nyse Group Bqt (0)",
  [1] = "Market Id Of Best Ask: Nyse (1)",
  [3] = "Market Id Of Best Ask: Nyse Arca (3)",
  [9] = "Market Id Of Best Ask: Nyse Mkt (9)",
}

nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_ask.display = function(value)
  return nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_ask.labels[value] or "Market Id Of Best Ask: Unknown("..value..")"
end

-- Dissect: Market Id Of Best Ask
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_ask.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_ask.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_ask.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_ask.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.market_id_of_best_ask, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Id Of Best Bid: The ID of the Originating Market of best bid

nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_bid = {}

-- Size: Market Id Of Best Bid
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_bid.size = 2

-- Parse: Market Id Of Best Bid
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_bid.parse = TvbRange.le_uint

-- Display: Market Id Of Best Bid
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_bid.labels = {
  [0] = "Market Id Of Best Bid: Nyse Group Bqt (0)",
  [1] = "Market Id Of Best Bid: Nyse (1)",
  [3] = "Market Id Of Best Bid: Nyse Arca (3)",
  [9] = "Market Id Of Best Bid: Nyse Mkt (9)",
}

nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_bid.display = function(value)
  return nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_bid.labels[value] or "Market Id Of Best Bid: Unknown("..value..")"
end

-- Dissect: Market Id Of Best Bid
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_bid.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_bid.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_bid.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_bid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.market_id_of_best_bid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Id Of High Price: The ID of the Originating Market

nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_high_price = {}

-- Size: Market Id Of High Price
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_high_price.size = 2

-- Parse: Market Id Of High Price
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_high_price.parse = TvbRange.le_uint

-- Display: Market Id Of High Price
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_high_price.labels = {
  [0] = "Market Id Of High Price: Nyse Group Bqt (0)",
  [1] = "Market Id Of High Price: Nyse (1)",
  [3] = "Market Id Of High Price: Nyse Arca (3)",
  [9] = "Market Id Of High Price: Nyse Mkt (9)",
}

nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_high_price.display = function(value)
  return nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_high_price.labels[value] or "Market Id Of High Price: Unknown("..value..")"
end

-- Dissect: Market Id Of High Price
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_high_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_high_price.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_high_price.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.market_id_of_high_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Id Of Low Price: The ID of the Originating Market

nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_low_price = {}

-- Size: Market Id Of Low Price
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_low_price.size = 2

-- Parse: Market Id Of Low Price
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_low_price.parse = TvbRange.le_uint

-- Display: Market Id Of Low Price
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_low_price.labels = {
  [0] = "Market Id Of Low Price: Nyse Group Bqt (0)",
  [1] = "Market Id Of Low Price: Nyse (1)",
  [3] = "Market Id Of Low Price: Nyse Arca (3)",
  [9] = "Market Id Of Low Price: Nyse Mkt (9)",
}

nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_low_price.display = function(value)
  return nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_low_price.labels[value] or "Market Id Of Low Price: Unknown("..value..")"
end

-- Dissect: Market Id Of Low Price
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_low_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_low_price.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_low_price.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.market_id_of_low_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Id Of Open Price: The ID of the Originating Market

nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_open_price = {}

-- Size: Market Id Of Open Price
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_open_price.size = 2

-- Parse: Market Id Of Open Price
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_open_price.parse = TvbRange.le_uint

-- Display: Market Id Of Open Price
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_open_price.labels = {
  [0] = "Market Id Of Open Price: Nyse Group Bqt (0)",
  [1] = "Market Id Of Open Price: Nyse (1)",
  [3] = "Market Id Of Open Price: Nyse Arca (3)",
  [9] = "Market Id Of Open Price: Nyse Mkt (9)",
}

nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_open_price.display = function(value)
  return nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_open_price.labels[value] or "Market Id Of Open Price: Unknown("..value..")"
end

-- Dissect: Market Id Of Open Price
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_open_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_open_price.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_open_price.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_open_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.market_id_of_open_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Id Of The Close: The ID of the Originating Market

nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_the_close = {}

-- Size: Market Id Of The Close
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_the_close.size = 2

-- Parse: Market Id Of The Close
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_the_close.parse = TvbRange.le_uint

-- Display: Market Id Of The Close
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_the_close.labels = {
  [0] = "Market Id Of The Close: Nyse Group Bqt (0)",
  [1] = "Market Id Of The Close: Nyse (1)",
  [3] = "Market Id Of The Close: Nyse Arca (3)",
  [9] = "Market Id Of The Close: Nyse Mkt (9)",
}

nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_the_close.display = function(value)
  return nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_the_close.labels[value] or "Market Id Of The Close: Unknown("..value..")"
end

-- Dissect: Market Id Of The Close
nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_the_close.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_the_close.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_the_close.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_the_close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.market_id_of_the_close, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market State: The current Market State, which this msg updates if the Security Status field
-- contains a Market State Code.

nyse_nyseequities_bqt_xdp_v1_7_a.market_state = {}

-- Size: Market State
nyse_nyseequities_bqt_xdp_v1_7_a.market_state.size = 1

-- Display: Market State
nyse_nyseequities_bqt_xdp_v1_7_a.market_state.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Market State: No Value"
  end

  if value == "P" then
    return "Market State: Pre Opening (P)"
  end
  if value == "O" then
    return "Market State: Opened (O)"
  end
  if value == "X" then
    return "Market State: Closed (X)"
  end
  if value == 0 then
    return "Market State: No Value"
  end

  return "Market State: Unknown("..value..")"
end

-- Dissect: Market State
nyse_nyseequities_bqt_xdp_v1_7_a.market_state.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.market_state.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.market_state.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Market State: No Value"
  end

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.market_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Count: The number of messages in this packet

nyse_nyseequities_bqt_xdp_v1_7_a.message_count = {}

-- Size: Message Count
nyse_nyseequities_bqt_xdp_v1_7_a.message_count.size = 1

-- Parse: Message Count
nyse_nyseequities_bqt_xdp_v1_7_a.message_count.parse = TvbRange.uint

-- Display: Message Count
nyse_nyseequities_bqt_xdp_v1_7_a.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nyse_nyseequities_bqt_xdp_v1_7_a.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.message_count.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.message_count.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Size: The size of this message in bytes

nyse_nyseequities_bqt_xdp_v1_7_a.message_size = {}

-- Size: Message Size
nyse_nyseequities_bqt_xdp_v1_7_a.message_size.size = 2

-- Parse: Message Size
nyse_nyseequities_bqt_xdp_v1_7_a.message_size.parse = TvbRange.le_uint

-- Display: Message Size
nyse_nyseequities_bqt_xdp_v1_7_a.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
nyse_nyseequities_bqt_xdp_v1_7_a.message_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.message_size.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.message_size.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.message_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: The type of this message

nyse_nyseequities_bqt_xdp_v1_7_a.message_type = {}

-- Size: Message Type
nyse_nyseequities_bqt_xdp_v1_7_a.message_type.size = 2

-- Parse: Message Type
nyse_nyseequities_bqt_xdp_v1_7_a.message_type.parse = TvbRange.le_uint

-- Display: Message Type
nyse_nyseequities_bqt_xdp_v1_7_a.message_type.labels = {
  [1] = "Message Type: Sequence Number Reset Message (1)",
  [3] = "Message Type: Symbol Index Mapping Message (3)",
  [10] = "Message Type: Retransmission Request Message (10)",
  [11] = "Message Type: Request Response Message (11)",
  [12] = "Message Type: Heartbeat Response Message (12)",
  [13] = "Message Type: Symbol Index Mapping Request Message (13)",
  [15] = "Message Type: Refresh Request Message (15)",
  [31] = "Message Type: Message Unavailable Message (31)",
  [32] = "Message Type: Consolidated Symbol Clear Message (32)",
  [33] = "Message Type: Consolidated Trading Session Change Message (33)",
  [34] = "Message Type: Consolidated Security Status Message (34)",
  [35] = "Message Type: Refresh Header Message (35)",
  [142] = "Message Type: Bqt Message (142)",
  [143] = "Message Type: Consolidated Single Sided Quote Message (143)",
  [220] = "Message Type: Consolidated Trade Message (220)",
  [221] = "Message Type: Consolidated Trade Cancel Bust Message (221)",
  [222] = "Message Type: Consolidated Trade Correction Message (222)",
  [229] = "Message Type: Consolidated Stock Summary Message (229)",
  [240] = "Message Type: Consolidated Volume Message (240)",
}

nyse_nyseequities_bqt_xdp_v1_7_a.message_type.display = function(value)
  return nyse_nyseequities_bqt_xdp_v1_7_a.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nyse_nyseequities_bqt_xdp_v1_7_a.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.message_type.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.message_type.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mpv: The minimum increment for a trade price, in 100ths of a cent. Typically 1, or $0.0001, but
-- for some Tick Pilot stocks, can be 500, or $0.05.

nyse_nyseequities_bqt_xdp_v1_7_a.mpv = {}

-- Size: Mpv
nyse_nyseequities_bqt_xdp_v1_7_a.mpv.size = 2

-- Parse: Mpv
nyse_nyseequities_bqt_xdp_v1_7_a.mpv.parse = TvbRange.le_uint

-- Display: Mpv
nyse_nyseequities_bqt_xdp_v1_7_a.mpv.display = function(value)
  return "Mpv: "..value
end

-- Dissect: Mpv
nyse_nyseequities_bqt_xdp_v1_7_a.mpv.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.mpv.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.mpv.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.mpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.mpv, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nanoseconds: The nanosecond offset from the Send Time

nyse_nyseequities_bqt_xdp_v1_7_a.nanoseconds = {}

-- Size: Nanoseconds
nyse_nyseequities_bqt_xdp_v1_7_a.nanoseconds.size = 4

-- Parse: Nanoseconds
nyse_nyseequities_bqt_xdp_v1_7_a.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
nyse_nyseequities_bqt_xdp_v1_7_a.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
nyse_nyseequities_bqt_xdp_v1_7_a.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.nanoseconds.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.nanoseconds.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Next Source Seq Number: The source sequence number value that the recipient should expect in the
-- immediately succeeding data packet for the specified symbol.

nyse_nyseequities_bqt_xdp_v1_7_a.next_source_seq_number = {}

-- Size: Next Source Seq Number
nyse_nyseequities_bqt_xdp_v1_7_a.next_source_seq_number.size = 4

-- Parse: Next Source Seq Number
nyse_nyseequities_bqt_xdp_v1_7_a.next_source_seq_number.parse = TvbRange.le_uint

-- Display: Next Source Seq Number
nyse_nyseequities_bqt_xdp_v1_7_a.next_source_seq_number.display = function(value)
  return "Next Source Seq Number: "..value
end

-- Dissect: Next Source Seq Number
nyse_nyseequities_bqt_xdp_v1_7_a.next_source_seq_number.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.next_source_seq_number.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.next_source_seq_number.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.next_source_seq_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.next_source_seq_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Num Close Prices: The number of Market ID/Closing Price pairs. Values can be 0-3

nyse_nyseequities_bqt_xdp_v1_7_a.num_close_prices = {}

-- Size: Num Close Prices
nyse_nyseequities_bqt_xdp_v1_7_a.num_close_prices.size = 1

-- Parse: Num Close Prices
nyse_nyseequities_bqt_xdp_v1_7_a.num_close_prices.parse = TvbRange.uint

-- Display: Num Close Prices
nyse_nyseequities_bqt_xdp_v1_7_a.num_close_prices.display = function(value)
  return "Num Close Prices: "..value
end

-- Dissect: Num Close Prices
nyse_nyseequities_bqt_xdp_v1_7_a.num_close_prices.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.num_close_prices.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.num_close_prices.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.num_close_prices.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.num_close_prices, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open: The Opening price of the stock for the day. Use the Price scale from the symbol mapping
-- index.

nyse_nyseequities_bqt_xdp_v1_7_a.open = {}

-- Size: Open
nyse_nyseequities_bqt_xdp_v1_7_a.open.size = 4

-- Parse: Open
nyse_nyseequities_bqt_xdp_v1_7_a.open.parse = TvbRange.le_uint

-- Display: Open
nyse_nyseequities_bqt_xdp_v1_7_a.open.display = function(value)
  return "Open: "..value
end

-- Dissect: Open
nyse_nyseequities_bqt_xdp_v1_7_a.open.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.open.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.open.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.open.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.open, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Trade Id: The ID of the Trade being corrected

nyse_nyseequities_bqt_xdp_v1_7_a.original_trade_id = {}

-- Size: Original Trade Id
nyse_nyseequities_bqt_xdp_v1_7_a.original_trade_id.size = 4

-- Parse: Original Trade Id
nyse_nyseequities_bqt_xdp_v1_7_a.original_trade_id.parse = TvbRange.le_uint

-- Display: Original Trade Id
nyse_nyseequities_bqt_xdp_v1_7_a.original_trade_id.display = function(value)
  return "Original Trade Id: "..value
end

-- Dissect: Original Trade Id
nyse_nyseequities_bqt_xdp_v1_7_a.original_trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.original_trade_id.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.original_trade_id.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.original_trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.original_trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Size: The size of the packet in bytes, including this 16 byte packet header

nyse_nyseequities_bqt_xdp_v1_7_a.packet_size = {}

-- Size: Packet Size
nyse_nyseequities_bqt_xdp_v1_7_a.packet_size.size = 2

-- Parse: Packet Size
nyse_nyseequities_bqt_xdp_v1_7_a.packet_size.parse = TvbRange.le_uint

-- Display: Packet Size
nyse_nyseequities_bqt_xdp_v1_7_a.packet_size.display = function(value)
  return "Packet Size: "..value
end

-- Dissect: Packet Size
nyse_nyseequities_bqt_xdp_v1_7_a.packet_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.packet_size.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.packet_size.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.packet_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.packet_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Prev Close Price: The previous day’s closing price for this security.

nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_price = {}

-- Size: Prev Close Price
nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_price.size = 4

-- Parse: Prev Close Price
nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_price.parse = TvbRange.le_uint

-- Display: Prev Close Price
nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_price.display = function(value)
  return "Prev Close Price: "..value
end

-- Dissect: Prev Close Price
nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_price.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_price.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.prev_close_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Prev Close Volume: The previous day’s closing volume for the security.

nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_volume = {}

-- Size: Prev Close Volume
nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_volume.size = 4

-- Parse: Prev Close Volume
nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_volume.parse = TvbRange.le_uint

-- Display: Prev Close Volume
nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_volume.display = function(value)
  return "Prev Close Volume: "..value
end

-- Dissect: Prev Close Volume
nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_volume.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_volume.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.prev_close_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: The price. Use the PriceScaleCode in the Symbol Mapping msg). See the XDP Common Client
-- Specification.

nyse_nyseequities_bqt_xdp_v1_7_a.price = {}

-- Size: Price
nyse_nyseequities_bqt_xdp_v1_7_a.price.size = 4

-- Parse: Price
nyse_nyseequities_bqt_xdp_v1_7_a.price.parse = TvbRange.le_uint

-- Display: Price
nyse_nyseequities_bqt_xdp_v1_7_a.price.display = function(value)
  return "Price: "..value
end

-- Dissect: Price
nyse_nyseequities_bqt_xdp_v1_7_a.price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.price.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.price.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price 1: Default value is 0

nyse_nyseequities_bqt_xdp_v1_7_a.price_1 = {}

-- Size: Price 1
nyse_nyseequities_bqt_xdp_v1_7_a.price_1.size = 4

-- Parse: Price 1
nyse_nyseequities_bqt_xdp_v1_7_a.price_1.parse = TvbRange.le_uint

-- Display: Price 1
nyse_nyseequities_bqt_xdp_v1_7_a.price_1.display = function(value)
  return "Price 1: "..value
end

-- Dissect: Price 1
nyse_nyseequities_bqt_xdp_v1_7_a.price_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.price_1.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.price_1.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.price_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price 2: Default value is 0

nyse_nyseequities_bqt_xdp_v1_7_a.price_2 = {}

-- Size: Price 2
nyse_nyseequities_bqt_xdp_v1_7_a.price_2.size = 4

-- Parse: Price 2
nyse_nyseequities_bqt_xdp_v1_7_a.price_2.parse = TvbRange.le_uint

-- Display: Price 2
nyse_nyseequities_bqt_xdp_v1_7_a.price_2.display = function(value)
  return "Price 2: "..value
end

-- Dissect: Price 2
nyse_nyseequities_bqt_xdp_v1_7_a.price_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.price_2.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.price_2.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.price_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Resolution: All Penny, Penny/Nickel, Nickel/Dime

nyse_nyseequities_bqt_xdp_v1_7_a.price_resolution = {}

-- Size: Price Resolution
nyse_nyseequities_bqt_xdp_v1_7_a.price_resolution.size = 1

-- Parse: Price Resolution
nyse_nyseequities_bqt_xdp_v1_7_a.price_resolution.parse = TvbRange.uint

-- Display: Price Resolution
nyse_nyseequities_bqt_xdp_v1_7_a.price_resolution.labels = {
  [0] = "Price Resolution: All Penny (0)",
  [1] = "Price Resolution: Penny Nickel (1)",
  [5] = "Price Resolution: Nickel Dime (5)",
}

nyse_nyseequities_bqt_xdp_v1_7_a.price_resolution.display = function(value)
  return nyse_nyseequities_bqt_xdp_v1_7_a.price_resolution.labels[value] or "Price Resolution: Unknown("..value..")"
end

-- Dissect: Price Resolution
nyse_nyseequities_bqt_xdp_v1_7_a.price_resolution.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.price_resolution.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.price_resolution.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.price_resolution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price_resolution, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Scale Code: Specifies placement of the decimal point in price fields for this security.

nyse_nyseequities_bqt_xdp_v1_7_a.price_scale_code = {}

-- Size: Price Scale Code
nyse_nyseequities_bqt_xdp_v1_7_a.price_scale_code.size = 1

-- Parse: Price Scale Code
nyse_nyseequities_bqt_xdp_v1_7_a.price_scale_code.parse = TvbRange.uint

-- Store: Price Scale Code
nyse_nyseequities_bqt_xdp_v1_7_a.price_scale_code.current = nil

-- Generated: Price Scale Code
nyse_nyseequities_bqt_xdp_v1_7_a.price_scale_code.generated = function(value, range, packet, parent)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.price_scale_code.display(value)
  local price_scale_code = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price_scale_code, range, value, display)
  tree.set_generated(price_scale_code)
end

-- Display: Price Scale Code
nyse_nyseequities_bqt_xdp_v1_7_a.price_scale_code.display = function(value)
  return "Price Scale Code: "..value
end

-- Dissect: Price Scale Code
nyse_nyseequities_bqt_xdp_v1_7_a.price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.price_scale_code.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.price_scale_code.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price_scale_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Id: The unique ID for this NYSE feed listed in the feed’s client specification.

nyse_nyseequities_bqt_xdp_v1_7_a.product_id = {}

-- Size: Product Id
nyse_nyseequities_bqt_xdp_v1_7_a.product_id.size = 1

-- Parse: Product Id
nyse_nyseequities_bqt_xdp_v1_7_a.product_id.parse = TvbRange.uint

-- Display: Product Id
nyse_nyseequities_bqt_xdp_v1_7_a.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
nyse_nyseequities_bqt_xdp_v1_7_a.product_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.product_id.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.product_id.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.product_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Condition: Quote Condition value

nyse_nyseequities_bqt_xdp_v1_7_a.quote_condition = {}

-- Size: Quote Condition
nyse_nyseequities_bqt_xdp_v1_7_a.quote_condition.size = 1

-- Display: Quote Condition
nyse_nyseequities_bqt_xdp_v1_7_a.quote_condition.display = function(value)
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
    return "Quote Condition: Slow On The Bid And Ask (W)"
  end
  if value == 0 then
    return "Quote Condition: Empty Quote"
  end

  return "Quote Condition: Unknown("..value..")"
end

-- Dissect: Quote Condition
nyse_nyseequities_bqt_xdp_v1_7_a.quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.quote_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.quote_condition.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Quote Condition: Empty Quote"
  end

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.quote_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reason: Reason for this update

nyse_nyseequities_bqt_xdp_v1_7_a.reason = {}

-- Size: Reason
nyse_nyseequities_bqt_xdp_v1_7_a.reason.size = 1

-- Parse: Reason
nyse_nyseequities_bqt_xdp_v1_7_a.reason.parse = TvbRange.uint

-- Display: Reason
nyse_nyseequities_bqt_xdp_v1_7_a.reason.labels = {
  [0] = "Reason: New Trade (0)",
  [1] = "Reason: Trade Cancellation (1)",
  [2] = "Reason: Trade Error (2)",
  [3] = "Reason: Trade Correction (3)",
  [4] = "Reason: Closing End Trade Summary (4)",
}

nyse_nyseequities_bqt_xdp_v1_7_a.reason.display = function(value)
  return nyse_nyseequities_bqt_xdp_v1_7_a.reason.labels[value] or "Reason: Unknown("..value..")"
end

-- Dissect: Reason
nyse_nyseequities_bqt_xdp_v1_7_a.reason.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.reason.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.reason.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request Seq Num: The sequence number of the request message sent by the client. This can be used
-- by the client to couple this response with the original request message.

nyse_nyseequities_bqt_xdp_v1_7_a.request_seq_num = {}

-- Size: Request Seq Num
nyse_nyseequities_bqt_xdp_v1_7_a.request_seq_num.size = 4

-- Parse: Request Seq Num
nyse_nyseequities_bqt_xdp_v1_7_a.request_seq_num.parse = TvbRange.le_uint

-- Display: Request Seq Num
nyse_nyseequities_bqt_xdp_v1_7_a.request_seq_num.display = function(value)
  return "Request Seq Num: "..value
end

-- Dissect: Request Seq Num
nyse_nyseequities_bqt_xdp_v1_7_a.request_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.request_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.request_seq_num.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.request_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.request_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: This field is reserved for future use

nyse_nyseequities_bqt_xdp_v1_7_a.reserved_1 = {}

-- Size: Reserved 1
nyse_nyseequities_bqt_xdp_v1_7_a.reserved_1.size = 1

-- Parse: Reserved 1
nyse_nyseequities_bqt_xdp_v1_7_a.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nyse_nyseequities_bqt_xdp_v1_7_a.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nyse_nyseequities_bqt_xdp_v1_7_a.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.reserved_1.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.reserved_1.parse(range):tohex(false, " ")
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 2: Reserved for future use. Disregard any content.

nyse_nyseequities_bqt_xdp_v1_7_a.reserved_2 = {}

-- Size: Reserved 2
nyse_nyseequities_bqt_xdp_v1_7_a.reserved_2.size = 2

-- Parse: Reserved 2
nyse_nyseequities_bqt_xdp_v1_7_a.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
nyse_nyseequities_bqt_xdp_v1_7_a.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
nyse_nyseequities_bqt_xdp_v1_7_a.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.reserved_2.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.reserved_2.parse(range):tohex(false, " ")
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Retransmit Method: The delivery method for the requested symbol index mapping information.

nyse_nyseequities_bqt_xdp_v1_7_a.retransmit_method = {}

-- Size: Retransmit Method
nyse_nyseequities_bqt_xdp_v1_7_a.retransmit_method.size = 1

-- Parse: Retransmit Method
nyse_nyseequities_bqt_xdp_v1_7_a.retransmit_method.parse = TvbRange.uint

-- Display: Retransmit Method
nyse_nyseequities_bqt_xdp_v1_7_a.retransmit_method.labels = {
  [0] = "Retransmit Method: Udp (0)",
}

nyse_nyseequities_bqt_xdp_v1_7_a.retransmit_method.display = function(value)
  return nyse_nyseequities_bqt_xdp_v1_7_a.retransmit_method.labels[value] or "Retransmit Method: Unknown("..value..")"
end

-- Dissect: Retransmit Method
nyse_nyseequities_bqt_xdp_v1_7_a.retransmit_method.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.retransmit_method.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.retransmit_method.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.retransmit_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.retransmit_method, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Round Lot: Round Lots Accepted

nyse_nyseequities_bqt_xdp_v1_7_a.round_lot = {}

-- Size: Round Lot
nyse_nyseequities_bqt_xdp_v1_7_a.round_lot.size = 1

-- Display: Round Lot
nyse_nyseequities_bqt_xdp_v1_7_a.round_lot.display = function(value)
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
nyse_nyseequities_bqt_xdp_v1_7_a.round_lot.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.round_lot.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.round_lot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.round_lot, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seconds: The time when this packet was published to the multicast channel, in seconds since Jan
-- 1, 1970 00:00:00 UTC.

nyse_nyseequities_bqt_xdp_v1_7_a.seconds = {}

-- Size: Seconds
nyse_nyseequities_bqt_xdp_v1_7_a.seconds.size = 4

-- Parse: Seconds
nyse_nyseequities_bqt_xdp_v1_7_a.seconds.parse = TvbRange.le_uint

-- Dissect: Seconds
nyse_nyseequities_bqt_xdp_v1_7_a.seconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.seconds.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.seconds
  if nyse_nyseequities_bqt_xdp_v1_7_a.timestamp_format == 3 then field = omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Status: The new status that this security is transitioning to.

nyse_nyseequities_bqt_xdp_v1_7_a.security_status = {}

-- Size: Security Status
nyse_nyseequities_bqt_xdp_v1_7_a.security_status.size = 1

-- Display: Security Status
nyse_nyseequities_bqt_xdp_v1_7_a.security_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Status: No Value"
  end

  if value == "3" then
    return "Security Status: Opening Delay (3)"
  end
  if value == "4" then
    return "Security Status: Trading Halt (4)"
  end
  if value == "5" then
    return "Security Status: Resume (5)"
  end
  if value == "6" then
    return "Security Status: No Openno Resume (6)"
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
  if value == "O" then
    return "Security Status: Opened (O)"
  end
  if value == "X" then
    return "Security Status: Closed (X)"
  end
  if value == "T" then
    return "Security Status: T Time (T)"
  end
  if value == "I" then
    return "Security Status: Price Indication (I)"
  end
  if value == "G" then
    return "Security Status: Pre Opening Price Indication (G)"
  end
  if value == "R" then
    return "Security Status: Rule 15 Indication (R)"
  end

  return "Security Status: Unknown("..value..")"
end

-- Dissect: Security Status
nyse_nyseequities_bqt_xdp_v1_7_a.security_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.security_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.security_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Type: Type of Security used by Arca, National and American

nyse_nyseequities_bqt_xdp_v1_7_a.security_type = {}

-- Size: Security Type
nyse_nyseequities_bqt_xdp_v1_7_a.security_type.size = 1

-- Display: Security Type
nyse_nyseequities_bqt_xdp_v1_7_a.security_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Type: No Value"
  end

  if value == "A" then
    return "Security Type: Adr (A)"
  end
  if value == "C" then
    return "Security Type: Common Stock (C)"
  end
  if value == "D" then
    return "Security Type: Debentures (D)"
  end
  if value == "E" then
    return "Security Type: Etf (E)"
  end
  if value == "F" then
    return "Security Type: Foreign (F)"
  end
  if value == "H" then
    return "Security Type: Us Depositary Shares (H)"
  end
  if value == "I" then
    return "Security Type: Units (I)"
  end
  if value == "L" then
    return "Security Type: Index Linked Notes (L)"
  end
  if value == "M" then
    return "Security Type: Miscliquid Trust (M)"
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
    return "Security Type: Shares Of Beneficiary Interest (S)"
  end
  if value == "T" then
    return "Security Type: Test (T)"
  end
  if value == "U" then
    return "Security Type: Closed End Fund (U)"
  end
  if value == "W" then
    return "Security Type: Warrant (W)"
  end

  return "Security Type: Unknown("..value..")"
end

-- Dissect: Security Type
nyse_nyseequities_bqt_xdp_v1_7_a.security_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.security_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.security_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: The message sequence number of the first message in this packet

nyse_nyseequities_bqt_xdp_v1_7_a.sequence_number = {}

-- Size: Sequence Number
nyse_nyseequities_bqt_xdp_v1_7_a.sequence_number.size = 4

-- Parse: Sequence Number
nyse_nyseequities_bqt_xdp_v1_7_a.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
nyse_nyseequities_bqt_xdp_v1_7_a.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nyse_nyseequities_bqt_xdp_v1_7_a.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.sequence_number.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.sequence_number.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session State: The current Session State.

nyse_nyseequities_bqt_xdp_v1_7_a.session_state = {}

-- Size: Session State
nyse_nyseequities_bqt_xdp_v1_7_a.session_state.size = 1

-- Display: Session State
nyse_nyseequities_bqt_xdp_v1_7_a.session_state.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Session State: No Value"
  end

  if value == "X" then
    return "Session State: Early Session State (X)"
  end
  if value == "Y" then
    return "Session State: Core Session State (Y)"
  end
  if value == "Z" then
    return "Session State: Late Session State (Z)"
  end
  if value == 0 then
    return "Session State: No Value"
  end

  return "Session State: Unknown("..value..")"
end

-- Dissect: Session State
nyse_nyseequities_bqt_xdp_v1_7_a.session_state.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.session_state.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.session_state.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Session State: No Value"
  end

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.session_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: The side of the order

nyse_nyseequities_bqt_xdp_v1_7_a.side = {}

-- Size: Side
nyse_nyseequities_bqt_xdp_v1_7_a.side.size = 1

-- Display: Side
nyse_nyseequities_bqt_xdp_v1_7_a.side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Side: No Value"
  end

  if value == "B" then
    return "Side: Buy (B)"
  end
  if value == "S" then
    return "Side: Sell (S)"
  end

  return "Side: Unknown("..value..")"
end

-- Dissect: Side
nyse_nyseequities_bqt_xdp_v1_7_a.side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Id: The ID of the client requesting this retransmission . This field is up to 9
-- characters, null terminated.

nyse_nyseequities_bqt_xdp_v1_7_a.source_id = {}

-- Size: Source Id
nyse_nyseequities_bqt_xdp_v1_7_a.source_id.size = 10

-- Display: Source Id
nyse_nyseequities_bqt_xdp_v1_7_a.source_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Source Id: No Value"
  end

  return "Source Id: "..value
end

-- Dissect: Source Id
nyse_nyseequities_bqt_xdp_v1_7_a.source_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.source_id.size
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

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.source_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.source_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Time: The time when this msg was generated in the order book, in seconds since Jan 1, 1970
-- 00:00:00 UTC.

nyse_nyseequities_bqt_xdp_v1_7_a.source_time = {}

-- Size: Source Time
nyse_nyseequities_bqt_xdp_v1_7_a.source_time.size = 4

-- Parse: Source Time
nyse_nyseequities_bqt_xdp_v1_7_a.source_time.parse = TvbRange.le_uint

-- Store: Source Time
nyse_nyseequities_bqt_xdp_v1_7_a.source_time.current = nil

-- Generated: Source Time
nyse_nyseequities_bqt_xdp_v1_7_a.source_time.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.source_time
  if nyse_nyseequities_bqt_xdp_v1_7_a.timestamp_format == 3 then field = omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.source_time_utc end
  local source_time = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(source_time)
end

-- Dissect: Source Time
nyse_nyseequities_bqt_xdp_v1_7_a.source_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.source_time.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.source_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.source_time
  if nyse_nyseequities_bqt_xdp_v1_7_a.timestamp_format == 3 then field = omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.source_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Time Ns: The nanosecond offset from the SourceTime

nyse_nyseequities_bqt_xdp_v1_7_a.source_time_ns = {}

-- Size: Source Time Ns
nyse_nyseequities_bqt_xdp_v1_7_a.source_time_ns.size = 4

-- Parse: Source Time Ns
nyse_nyseequities_bqt_xdp_v1_7_a.source_time_ns.parse = TvbRange.le_uint

-- Display: Source Time Ns
nyse_nyseequities_bqt_xdp_v1_7_a.source_time_ns.display = function(value)
  return "Source Time Ns: "..value
end

-- Dissect: Source Time Ns
nyse_nyseequities_bqt_xdp_v1_7_a.source_time_ns.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.source_time_ns.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.source_time_ns.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.source_time_ns.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.source_time_ns, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ssr State: The current SSR state, which this msg updates if the Security Status field contains an
-- SSR Code.

nyse_nyseequities_bqt_xdp_v1_7_a.ssr_state = {}

-- Size: Ssr State
nyse_nyseequities_bqt_xdp_v1_7_a.ssr_state.size = 1

-- Display: Ssr State
nyse_nyseequities_bqt_xdp_v1_7_a.ssr_state.display = function(value)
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
  if value == 0 then
    return "Ssr State: No Value"
  end

  return "Ssr State: Unknown("..value..")"
end

-- Dissect: Ssr State
nyse_nyseequities_bqt_xdp_v1_7_a.ssr_state.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.ssr_state.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.ssr_state.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Ssr State: No Value"
  end

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ssr_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ssr Triggering Exchange Id: This field is only populated when securityStatus = ‘A’, and otherwise
-- is defaulted to ‘0x20’.

nyse_nyseequities_bqt_xdp_v1_7_a.ssr_triggering_exchange_id = {}

-- Size: Ssr Triggering Exchange Id
nyse_nyseequities_bqt_xdp_v1_7_a.ssr_triggering_exchange_id.size = 1

-- Display: Ssr Triggering Exchange Id
nyse_nyseequities_bqt_xdp_v1_7_a.ssr_triggering_exchange_id.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ssr Triggering Exchange Id: No Value"
  end

  if value == "A" then
    return "Ssr Triggering Exchange Id: Nyse Mkt (A)"
  end
  if value == "B" then
    return "Ssr Triggering Exchange Id: Nasdaq Omx Bx (B)"
  end
  if value == "C" then
    return "Ssr Triggering Exchange Id: Nsx (C)"
  end
  if value == "D" then
    return "Ssr Triggering Exchange Id: Finra (D)"
  end
  if value == "I" then
    return "Ssr Triggering Exchange Id: Ise (I)"
  end
  if value == "J" then
    return "Ssr Triggering Exchange Id: Edga (J)"
  end
  if value == "K" then
    return "Ssr Triggering Exchange Id: Edgx (K)"
  end
  if value == "M" then
    return "Ssr Triggering Exchange Id: Chx (M)"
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
  if value == "S" then
    return "Ssr Triggering Exchange Id: Cts (S)"
  end
  if value == "T" then
    return "Ssr Triggering Exchange Id: Nasdaq Omx (T)"
  end
  if value == "W" then
    return "Ssr Triggering Exchange Id: Cbsx (W)"
  end
  if value == "X" then
    return "Ssr Triggering Exchange Id: Nasdaq Omx Psx (X)"
  end
  if value == "Y" then
    return "Ssr Triggering Exchange Id: Bats Y (Y)"
  end
  if value == "Z" then
    return "Ssr Triggering Exchange Id: Bats (Z)"
  end
  if value == " " then
    return "Ssr Triggering Exchange Id: No Value (<whitespace>)"
  end

  return "Ssr Triggering Exchange Id: Unknown("..value..")"
end

-- Dissect: Ssr Triggering Exchange Id
nyse_nyseequities_bqt_xdp_v1_7_a.ssr_triggering_exchange_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.ssr_triggering_exchange_id.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.ssr_triggering_exchange_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ssr_triggering_exchange_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ssr Triggering Volume: Default value is 0. This field is only populated when securityStatus = ‘A’

nyse_nyseequities_bqt_xdp_v1_7_a.ssr_triggering_volume = {}

-- Size: Ssr Triggering Volume
nyse_nyseequities_bqt_xdp_v1_7_a.ssr_triggering_volume.size = 4

-- Parse: Ssr Triggering Volume
nyse_nyseequities_bqt_xdp_v1_7_a.ssr_triggering_volume.parse = TvbRange.le_uint

-- Display: Ssr Triggering Volume
nyse_nyseequities_bqt_xdp_v1_7_a.ssr_triggering_volume.display = function(value)
  return "Ssr Triggering Volume: "..value
end

-- Dissect: Ssr Triggering Volume
nyse_nyseequities_bqt_xdp_v1_7_a.ssr_triggering_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.ssr_triggering_volume.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.ssr_triggering_volume.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.ssr_triggering_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ssr_triggering_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status: The reason why the request was rejected.

nyse_nyseequities_bqt_xdp_v1_7_a.status = {}

-- Size: Status
nyse_nyseequities_bqt_xdp_v1_7_a.status.size = 1

-- Display: Status
nyse_nyseequities_bqt_xdp_v1_7_a.status.display = function(value)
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
  if value == "2" then
    return "Status: Invalid Sequence Range (2)"
  end
  if value == "3" then
    return "Status: Maximum Sequence Range (3)"
  end
  if value == "4" then
    return "Status: Maximum Request In A Day (4)"
  end
  if value == "5" then
    return "Status: Maximum Refresh Requests In A Day (5)"
  end
  if value == "6" then
    return "Status: Old Seq Num Ttl (6)"
  end
  if value == "7" then
    return "Status: Invalid Channel Id (7)"
  end
  if value == "8" then
    return "Status: Invalid Product Id (8)"
  end
  if value == "9" then
    return "Status: Invalid Msg Type Or Mismatch Between Msg Type And Msg Size (9)"
  end

  return "Status: Unknown("..value..")"
end

-- Dissect: Status
nyse_nyseequities_bqt_xdp_v1_7_a.status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: Null-terminated ASCII symbol in NYSE Symbology.

nyse_nyseequities_bqt_xdp_v1_7_a.symbol = {}

-- Size: Symbol
nyse_nyseequities_bqt_xdp_v1_7_a.symbol.size = 11

-- Display: Symbol
nyse_nyseequities_bqt_xdp_v1_7_a.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
nyse_nyseequities_bqt_xdp_v1_7_a.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.symbol.size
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

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Index: The unique ID of this symbol for all products within this market. This ID cannot be
-- used to cross reference a security between markets.

nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index = {}

-- Size: Symbol Index
nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.size = 4

-- Parse: Symbol Index
nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.parse = TvbRange.le_uint

-- Lookup: Symbol Index
nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.lookup = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.display(value, buffer, offset, packet, parent)

  if not show.records then
    nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_message.current = nil
    tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.symbol_index, range, value, display)

    return offset + length, value
  end

  -- Lookup Symbol Index Mapping Message record
  local record = nyse_nyseequities_bqt_xdp_v1_7_a.conversation.current.symbol_index_mapping_message[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_message.current = record

  local field_tree = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.symbol_index, range, value, display)

  if record ~= nil then
    if record.symbol ~= nil then
      local entry_symbol = tree.add(field_tree, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.symbol, record.symbol)
      tree.set_generated(entry_symbol)
    end
    if record.price_scale_code ~= nil then
      local entry_price_scale_code = tree.add(field_tree, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price_scale_code, record.price_scale_code)
      tree.set_generated(entry_price_scale_code)
    end
  end

  return offset + length, value, record
end

-- Display: Symbol Index
nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.display = function(value)
  return "Symbol Index: "..value
end

-- Dissect: Symbol Index
nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.symbol_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Seq Number: The unique ID of this message in the sequence of messages published for this
-- specific symbol.

nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number = {}

-- Size: Symbol Seq Number
nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.size = 4

-- Parse: Symbol Seq Number
nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.parse = TvbRange.le_uint

-- Display: Symbol Seq Number
nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.display = function(value)
  return "Symbol Seq Number: "..value
end

-- Dissect: Symbol Seq Number
nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.symbol_seq_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- System Id: ID of the Originating matching engine server.

nyse_nyseequities_bqt_xdp_v1_7_a.system_id = {}

-- Size: System Id
nyse_nyseequities_bqt_xdp_v1_7_a.system_id.size = 1

-- Parse: System Id
nyse_nyseequities_bqt_xdp_v1_7_a.system_id.parse = TvbRange.uint

-- Display: System Id
nyse_nyseequities_bqt_xdp_v1_7_a.system_id.display = function(value)
  return "System Id: "..value
end

-- Dissect: System Id
nyse_nyseequities_bqt_xdp_v1_7_a.system_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.system_id.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.system_id.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.system_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.system_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time: Format : HHMMSSmmm (mmm = milliseconds)

nyse_nyseequities_bqt_xdp_v1_7_a.time = {}

-- Size: Time
nyse_nyseequities_bqt_xdp_v1_7_a.time.size = 4

-- Parse: Time
nyse_nyseequities_bqt_xdp_v1_7_a.time.parse = TvbRange.le_uint

-- Display: Time
nyse_nyseequities_bqt_xdp_v1_7_a.time.display = function(value)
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
nyse_nyseequities_bqt_xdp_v1_7_a.time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.time.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.time.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Refresh Pkts: The total number of refresh packets you should expect in the update

nyse_nyseequities_bqt_xdp_v1_7_a.total_refresh_pkts = {}

-- Size: Total Refresh Pkts
nyse_nyseequities_bqt_xdp_v1_7_a.total_refresh_pkts.size = 2

-- Parse: Total Refresh Pkts
nyse_nyseequities_bqt_xdp_v1_7_a.total_refresh_pkts.parse = TvbRange.le_uint

-- Display: Total Refresh Pkts
nyse_nyseequities_bqt_xdp_v1_7_a.total_refresh_pkts.display = function(value)
  return "Total Refresh Pkts: "..value
end

-- Dissect: Total Refresh Pkts
nyse_nyseequities_bqt_xdp_v1_7_a.total_refresh_pkts.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.total_refresh_pkts.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.total_refresh_pkts.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.total_refresh_pkts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.total_refresh_pkts, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Volume: The cumulative volume for the stock throughout the day.

nyse_nyseequities_bqt_xdp_v1_7_a.total_volume = {}

-- Size: Total Volume
nyse_nyseequities_bqt_xdp_v1_7_a.total_volume.size = 4

-- Parse: Total Volume
nyse_nyseequities_bqt_xdp_v1_7_a.total_volume.parse = TvbRange.le_uint

-- Display: Total Volume
nyse_nyseequities_bqt_xdp_v1_7_a.total_volume.display = function(value)
  return "Total Volume: "..value
end

-- Dissect: Total Volume
nyse_nyseequities_bqt_xdp_v1_7_a.total_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.total_volume.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.total_volume.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.total_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Condition 1: Settlement related conditions

nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_1 = {}

-- Size: Trade Condition 1
nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_1.size = 1

-- Display: Trade Condition 1
nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_1.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Condition 1: No Value"
  end

  if value == "@" then
    return "Trade Condition 1: Regular Sale (@)"
  end
  if value == "C" then
    return "Trade Condition 1: Cash (C)"
  end
  if value == "N" then
    return "Trade Condition 1: Next Day Trade (N)"
  end
  if value == "R" then
    return "Trade Condition 1: Seller (R)"
  end

  return "Trade Condition 1: Unknown("..value..")"
end

-- Dissect: Trade Condition 1
nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_1.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.trade_condition_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Condition 2: The reason for Trade Through Exemptions

nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_2 = {}

-- Size: Trade Condition 2
nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_2.size = 1

-- Display: Trade Condition 2
nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_2.display = function(value)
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
    return "Trade Condition 2: Derivatively Priced (4)"
  end
  if value == "5" then
    return "Trade Condition 2: Market Center Reopening Trade (5)"
  end
  if value == "6" then
    return "Trade Condition 2: Market Center Closing Trade (6)"
  end
  if value == "9" then
    return "Trade Condition 2: Corrected Last Sale Price (9)"
  end

  return "Trade Condition 2: Unknown("..value..")"
end

-- Dissect: Trade Condition 2
nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_2.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.trade_condition_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Condition 3: Extended hours/sequencing related conditions

nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_3 = {}

-- Size: Trade Condition 3
nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_3.size = 1

-- Display: Trade Condition 3
nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_3.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Condition 3: No Value"
  end

  if value == " " then
    return "Trade Condition 3: Na (<whitespace>)"
  end
  if value == "L" then
    return "Trade Condition 3: Sold Last (L)"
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
nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_3.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_3.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.trade_condition_3, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Condition 4: SRO Required Detail

nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_4 = {}

-- Size: Trade Condition 4
nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_4.size = 1

-- Display: Trade Condition 4
nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_4.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Condition 4: No Value"
  end

  if value == " " then
    return "Trade Condition 4: Na (<whitespace>)"
  end
  if value == "@" then
    return "Trade Condition 4: Regular Sale (@)"
  end
  if value == "B" then
    return "Trade Condition 4: Average Price Trade (B)"
  end
  if value == "E" then
    return "Trade Condition 4: Automatic Execution (E)"
  end
  if value == "H" then
    return "Trade Condition 4: Price Variation Trade (H)"
  end
  if value == "I" then
    return "Trade Condition 4: Odd Lot Trade (I)"
  end
  if value == "K" then
    return "Trade Condition 4: Rule 127 Nyse Only Or Rule 155 Nyse Mkt Only (K)"
  end
  if value == "M" then
    return "Trade Condition 4: Official Closing Price (M)"
  end
  if value == "P" then
    return "Trade Condition 4: Prior Reference Price (P)"
  end
  if value == "Q" then
    return "Trade Condition 4: Official Open Price (Q)"
  end
  if value == "V" then
    return "Trade Condition 4: Stock Option Trade (V)"
  end
  if value == "X" then
    return "Trade Condition 4: Cross Trade (X)"
  end

  return "Trade Condition 4: Unknown("..value..")"
end

-- Dissect: Trade Condition 4
nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_4.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_4.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.trade_condition_4, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Id: The Trade ID identifies a unique Trade execution.

nyse_nyseequities_bqt_xdp_v1_7_a.trade_id = {}

-- Size: Trade Id
nyse_nyseequities_bqt_xdp_v1_7_a.trade_id.size = 4

-- Parse: Trade Id
nyse_nyseequities_bqt_xdp_v1_7_a.trade_id.parse = TvbRange.le_uint

-- Display: Trade Id
nyse_nyseequities_bqt_xdp_v1_7_a.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
nyse_nyseequities_bqt_xdp_v1_7_a.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.trade_id.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.trade_id.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Through Exempt

nyse_nyseequities_bqt_xdp_v1_7_a.trade_through_exempt = {}

-- Size: Trade Through Exempt
nyse_nyseequities_bqt_xdp_v1_7_a.trade_through_exempt.size = 1

-- Display: Trade Through Exempt
nyse_nyseequities_bqt_xdp_v1_7_a.trade_through_exempt.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Through Exempt: No Value"
  end

  if value == "X" then
    return "Trade Through Exempt: 611 Trade through Exempt (X)"
  end
  if value == " " then
    return "Trade Through Exempt: Na (<whitespace>)"
  end

  return "Trade Through Exempt: Unknown("..value..")"
end

-- Dissect: Trade Through Exempt
nyse_nyseequities_bqt_xdp_v1_7_a.trade_through_exempt.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.trade_through_exempt.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_bqt_xdp_v1_7_a.trade_through_exempt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.trade_through_exempt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unit Of Trade: This field specifies the security Unit of Trade in shares. Valid values are 1, 10,
-- 50 and 100

nyse_nyseequities_bqt_xdp_v1_7_a.unit_of_trade = {}

-- Size: Unit Of Trade
nyse_nyseequities_bqt_xdp_v1_7_a.unit_of_trade.size = 2

-- Parse: Unit Of Trade
nyse_nyseequities_bqt_xdp_v1_7_a.unit_of_trade.parse = TvbRange.le_uint

-- Display: Unit Of Trade
nyse_nyseequities_bqt_xdp_v1_7_a.unit_of_trade.display = function(value)
  return "Unit Of Trade: "..value
end

-- Dissect: Unit Of Trade
nyse_nyseequities_bqt_xdp_v1_7_a.unit_of_trade.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.unit_of_trade.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.unit_of_trade.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.unit_of_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.unit_of_trade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume: The order quantity in shares.

nyse_nyseequities_bqt_xdp_v1_7_a.volume = {}

-- Size: Volume
nyse_nyseequities_bqt_xdp_v1_7_a.volume.size = 4

-- Parse: Volume
nyse_nyseequities_bqt_xdp_v1_7_a.volume.parse = TvbRange.le_uint

-- Display: Volume
nyse_nyseequities_bqt_xdp_v1_7_a.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nyse_nyseequities_bqt_xdp_v1_7_a.volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.volume.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.volume.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Price Calculate

nyse_nyseequities_bqt_xdp_v1_7_a.ask_price_calculate = {}

-- Display: Ask Price Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.ask_price_calculate.display = function(value)
  return "Ask Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Ask Price Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.ask_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.ask_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.ask_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ask_price_calculate, range, value, display)
  local mantissa_display = nyse_nyseequities_bqt_xdp_v1_7_a.ask_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ask_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Ask Price Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.ask_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_bqt_xdp_v1_7_a.format_decimals then
    local record = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nyseequities_bqt_xdp_v1_7_a.ask_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nyseequities_bqt_xdp_v1_7_a.ask_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Bid Price Calculate

nyse_nyseequities_bqt_xdp_v1_7_a.bid_price_calculate = {}

-- Display: Bid Price Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.bid_price_calculate.display = function(value)
  return "Bid Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Bid Price Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.bid_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.bid_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.bid_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.bid_price_calculate, range, value, display)
  local mantissa_display = nyse_nyseequities_bqt_xdp_v1_7_a.bid_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.bid_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Bid Price Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.bid_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_bqt_xdp_v1_7_a.format_decimals then
    local record = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nyseequities_bqt_xdp_v1_7_a.bid_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nyseequities_bqt_xdp_v1_7_a.bid_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- High Price Calculate

nyse_nyseequities_bqt_xdp_v1_7_a.high_price_calculate = {}

-- Display: High Price Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.high_price_calculate.display = function(value)
  return "High Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: High Price Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.high_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.high_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.high_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.high_price_calculate, range, value, display)
  local mantissa_display = nyse_nyseequities_bqt_xdp_v1_7_a.high_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.high_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: High Price Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.high_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_bqt_xdp_v1_7_a.format_decimals then
    local record = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nyseequities_bqt_xdp_v1_7_a.high_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nyseequities_bqt_xdp_v1_7_a.high_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Low Price Calculate

nyse_nyseequities_bqt_xdp_v1_7_a.low_price_calculate = {}

-- Display: Low Price Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.low_price_calculate.display = function(value)
  return "Low Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Low Price Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.low_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.low_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.low_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.low_price_calculate, range, value, display)
  local mantissa_display = nyse_nyseequities_bqt_xdp_v1_7_a.low_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.low_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Low Price Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.low_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_bqt_xdp_v1_7_a.format_decimals then
    local record = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nyseequities_bqt_xdp_v1_7_a.low_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nyseequities_bqt_xdp_v1_7_a.low_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Prev Close Price Calculate

nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_price_calculate = {}

-- Display: Prev Close Price Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_price_calculate.display = function(value)
  return "Prev Close Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Prev Close Price Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_price_calculate.composite = function(buffer, offset, stored_price_scale_code, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ stored_price_scale_code)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.prev_close_price_calculate, range, value, display)
  local mantissa_display = nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.prev_close_price, range, mantissa, mantissa_display)

  local stored_price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(stored_price_scale_code))
  tree.set_generated(stored_price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Prev Close Price Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_bqt_xdp_v1_7_a.format_decimals then
    local stored_price_scale_code = nyse_nyseequities_bqt_xdp_v1_7_a.price_scale_code.current

    if stored_price_scale_code ~= nil then
      return nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_price_calculate.composite(buffer, offset, stored_price_scale_code, packet, parent)
    end
  end

  return nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Price Calculate

nyse_nyseequities_bqt_xdp_v1_7_a.price_calculate = {}

-- Display: Price Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.price_calculate.display = function(value)
  return "Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Price Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price_calculate, range, value, display)
  local mantissa_display = nyse_nyseequities_bqt_xdp_v1_7_a.price.display(mantissa)

  tree.add(field_tree, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Price Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_bqt_xdp_v1_7_a.format_decimals then
    local record = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nyseequities_bqt_xdp_v1_7_a.price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nyseequities_bqt_xdp_v1_7_a.price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Price 1 Calculate

nyse_nyseequities_bqt_xdp_v1_7_a.price_1_calculate = {}

-- Display: Price 1 Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.price_1_calculate.display = function(value)
  return "Price 1 Calculate: " .. string.format("%.15g", value)
end

-- Composite: Price 1 Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.price_1_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.price_1.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.price_1_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price_1_calculate, range, value, display)
  local mantissa_display = nyse_nyseequities_bqt_xdp_v1_7_a.price_1.display(mantissa)

  tree.add(field_tree, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price_1, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Price 1 Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.price_1_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_bqt_xdp_v1_7_a.format_decimals then
    local record = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nyseequities_bqt_xdp_v1_7_a.price_1_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nyseequities_bqt_xdp_v1_7_a.price_1.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Price 2 Calculate

nyse_nyseequities_bqt_xdp_v1_7_a.price_2_calculate = {}

-- Display: Price 2 Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.price_2_calculate.display = function(value)
  return "Price 2 Calculate: " .. string.format("%.15g", value)
end

-- Composite: Price 2 Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.price_2_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.price_2.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.price_2_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price_2_calculate, range, value, display)
  local mantissa_display = nyse_nyseequities_bqt_xdp_v1_7_a.price_2.display(mantissa)

  tree.add(field_tree, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.price_2, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Price 2 Calculate
nyse_nyseequities_bqt_xdp_v1_7_a.price_2_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_bqt_xdp_v1_7_a.format_decimals then
    local record = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nyseequities_bqt_xdp_v1_7_a.price_2_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nyseequities_bqt_xdp_v1_7_a.price_2.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Timestamp

nyse_nyseequities_bqt_xdp_v1_7_a.timestamp = {}

-- Translate: Timestamp
nyse_nyseequities_bqt_xdp_v1_7_a.timestamp.translate = function(source_time_ns, stored_source_time)
  return UInt64.new(stored_source_time) * 1000000000 + source_time_ns
end

-- Display: Timestamp
nyse_nyseequities_bqt_xdp_v1_7_a.timestamp.display = function(source_time_ns, stored_source_time)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_source_time + math.floor(source_time_ns / 1000000000)
  local fraction = source_time_ns % 1000000000

  local format = nyse_nyseequities_bqt_xdp_v1_7_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
nyse_nyseequities_bqt_xdp_v1_7_a.timestamp.composite = function(buffer, offset, stored_source_time, packet, parent)
  local length = nyse_nyseequities_bqt_xdp_v1_7_a.source_time_ns.size
  local range = buffer(offset, length)
  local source_time_ns = range:le_uint()
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.timestamp.translate(source_time_ns, stored_source_time)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.timestamp.display(source_time_ns, stored_source_time, packet)
  parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.timestamp, range, value, display)

  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.generated(stored_source_time, range, packet, parent)

  display = nyse_nyseequities_bqt_xdp_v1_7_a.source_time_ns.display(source_time_ns)
  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.source_time_ns, range, source_time_ns, display)

  return offset + length, value
end

-- Dissect: Timestamp
nyse_nyseequities_bqt_xdp_v1_7_a.timestamp.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_bqt_xdp_v1_7_a.timestamp_format ~= 0 then
    local stored_source_time = nyse_nyseequities_bqt_xdp_v1_7_a.source_time.current

    if stored_source_time ~= nil then
      return nyse_nyseequities_bqt_xdp_v1_7_a.timestamp.composite(buffer, offset, stored_source_time, packet, parent)
    end
  end

  return nyse_nyseequities_bqt_xdp_v1_7_a.source_time_ns.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Nyse NyseEquities Bqt Xdp 1.7.a
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Consolidated Volume Message: Published on consolidated volume channels

nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_volume_message = {}

-- Size: Consolidated Volume Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_volume_message.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.total_volume.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.reason.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.complete.size

-- Display: Consolidated Volume Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_volume_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Volume Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_volume_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Number: Binary
  index, symbol_seq_number = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.dissect(buffer, index, packet, parent)

  -- Total Volume: Binary
  index, total_volume = nyse_nyseequities_bqt_xdp_v1_7_a.total_volume.dissect(buffer, index, packet, parent)

  -- Reason: Binary
  index, reason = nyse_nyseequities_bqt_xdp_v1_7_a.reason.dissect(buffer, index, packet, parent)

  -- Complete: Binary
  index, complete = nyse_nyseequities_bqt_xdp_v1_7_a.complete.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated Volume Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_volume_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.consolidated_volume_message, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_volume_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_volume_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_volume_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Close Price: Market ID/Closing Price pairs

nyse_nyseequities_bqt_xdp_v1_7_a.close_price = {}

-- Size: Close Price
nyse_nyseequities_bqt_xdp_v1_7_a.close_price.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_the_close.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.close.size

-- Display: Close Price
nyse_nyseequities_bqt_xdp_v1_7_a.close_price.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Close Price
nyse_nyseequities_bqt_xdp_v1_7_a.close_price.fields = function(buffer, offset, packet, parent, close_price_index)
  local index = offset

  -- Implicit Close Price Index
  if close_price_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.close_price_index, close_price_index)
    tree.set_generated(iteration)
  end

  -- Market Id Of The Close: Binary
  index, market_id_of_the_close = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_the_close.dissect(buffer, index, packet, parent)

  -- Close: Binary
  index, close = nyse_nyseequities_bqt_xdp_v1_7_a.close.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Close Price
nyse_nyseequities_bqt_xdp_v1_7_a.close_price.dissect = function(buffer, offset, packet, parent, close_price_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.close_price, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.close_price.fields(buffer, offset, packet, parent, close_price_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.close_price.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.close_price.fields(buffer, offset, packet, parent, close_price_index)
  end
end

-----------------------------------------------------------------------
-- Consolidated Stock Summary Message: The stock summary message is sent every 1 minute regardless
-- of whether there is a change to a particular value or not. In the event that there is no volume
-- on the stock, the stock summary message will not be disseminated.

nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_stock_summary_message = {}

-- Calculate size of: Consolidated Stock Summary Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_stock_summary_message.size = function(buffer, offset)
  local index = 0

  index = index + nyse_nyseequities_bqt_xdp_v1_7_a.source_time.size

  index = index + nyse_nyseequities_bqt_xdp_v1_7_a.source_time_ns.size

  index = index + nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.size

  index = index + nyse_nyseequities_bqt_xdp_v1_7_a.high_price.size

  index = index + nyse_nyseequities_bqt_xdp_v1_7_a.low_price.size

  index = index + nyse_nyseequities_bqt_xdp_v1_7_a.open.size

  index = index + nyse_nyseequities_bqt_xdp_v1_7_a.total_volume.size

  index = index + nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_high_price.size

  index = index + nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_low_price.size

  index = index + nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_open_price.size

  index = index + nyse_nyseequities_bqt_xdp_v1_7_a.num_close_prices.size

  -- Calculate field size from count
  local close_price_count = buffer(offset + index - 1, 1):uint()
  index = index + close_price_count * 6

  return index
end

-- Display: Consolidated Stock Summary Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_stock_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Stock Summary Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_stock_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nyseequities_bqt_xdp_v1_7_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.current = source_time

  if not packet.visited then
    nyse_nyseequities_bqt_xdp_v1_7_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_bqt_xdp_v1_7_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.lookup(buffer, index, packet, parent)

  -- High Price: Binary
  index, high_price = nyse_nyseequities_bqt_xdp_v1_7_a.high_price_calculate.dissect(buffer, index, packet, parent)

  -- Low Price: Binary
  index, low_price = nyse_nyseequities_bqt_xdp_v1_7_a.low_price_calculate.dissect(buffer, index, packet, parent)

  -- Open: Binary
  index, open = nyse_nyseequities_bqt_xdp_v1_7_a.open.dissect(buffer, index, packet, parent)

  -- Total Volume: Binary
  index, total_volume = nyse_nyseequities_bqt_xdp_v1_7_a.total_volume.dissect(buffer, index, packet, parent)

  -- Market Id Of High Price: Binary
  index, market_id_of_high_price = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_high_price.dissect(buffer, index, packet, parent)

  -- Market Id Of Low Price: Binary
  index, market_id_of_low_price = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_low_price.dissect(buffer, index, packet, parent)

  -- Market Id Of Open Price: Binary
  index, market_id_of_open_price = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_open_price.dissect(buffer, index, packet, parent)

  -- Num Close Prices: Binary
  index, num_close_prices = nyse_nyseequities_bqt_xdp_v1_7_a.num_close_prices.dissect(buffer, index, packet, parent)

  -- Repeating: Close Price
  for close_price_index = 1, num_close_prices do
    index, close_price = nyse_nyseequities_bqt_xdp_v1_7_a.close_price.dissect(buffer, index, packet, parent, close_price_index)
  end

  return index
end

-- Dissect: Consolidated Stock Summary Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_stock_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.consolidated_stock_summary_message, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_stock_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_stock_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_stock_summary_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Consolidated Trade Correction Message: This message is sent when a trade is corrected

nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_correction_message = {}

-- Size: Consolidated Trade Correction Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_correction_message.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time_ns.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.original_trade_id.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.trade_id.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.price.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.volume.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_1.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_2.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_3.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_4.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.trade_through_exempt.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.market_id.size

-- Display: Consolidated Trade Correction Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Trade Correction Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nyseequities_bqt_xdp_v1_7_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.current = source_time

  if not packet.visited then
    nyse_nyseequities_bqt_xdp_v1_7_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_bqt_xdp_v1_7_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Number: Binary
  index, symbol_seq_number = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.dissect(buffer, index, packet, parent)

  -- Original Trade Id: Binary
  index, original_trade_id = nyse_nyseequities_bqt_xdp_v1_7_a.original_trade_id.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_nyseequities_bqt_xdp_v1_7_a.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_nyseequities_bqt_xdp_v1_7_a.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_nyseequities_bqt_xdp_v1_7_a.volume.dissect(buffer, index, packet, parent)

  -- Trade Condition 1: ASCII
  index, trade_condition_1 = nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_1.dissect(buffer, index, packet, parent)

  -- Trade Condition 2: ASCII
  index, trade_condition_2 = nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_2.dissect(buffer, index, packet, parent)

  -- Trade Condition 3: ASCII
  index, trade_condition_3 = nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_3.dissect(buffer, index, packet, parent)

  -- Trade Condition 4: ASCII
  index, trade_condition_4 = nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_4.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt: ASCII
  index, trade_through_exempt = nyse_nyseequities_bqt_xdp_v1_7_a.trade_through_exempt.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_nyseequities_bqt_xdp_v1_7_a.market_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated Trade Correction Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.consolidated_trade_correction_message, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Consolidated Trade Cancel Bust Message: This message is sent when a trade is cancelled

nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_cancel_bust_message = {}

-- Size: Consolidated Trade Cancel Bust Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_cancel_bust_message.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time_ns.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.trade_id.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.market_id.size

-- Display: Consolidated Trade Cancel Bust Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_cancel_bust_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Trade Cancel Bust Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_cancel_bust_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nyseequities_bqt_xdp_v1_7_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.current = source_time

  if not packet.visited then
    nyse_nyseequities_bqt_xdp_v1_7_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_bqt_xdp_v1_7_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Number: Binary
  index, symbol_seq_number = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_nyseequities_bqt_xdp_v1_7_a.trade_id.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_nyseequities_bqt_xdp_v1_7_a.market_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated Trade Cancel Bust Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_cancel_bust_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.consolidated_trade_cancel_bust_message, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_cancel_bust_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_cancel_bust_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_cancel_bust_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Consolidated Trade Message: The Trade messages provided on the Trades feed are the same Trade
-- messages provided to the Cta. All Trades are passed through and marked with the originating
-- Market ID.

nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_message = {}

-- Size: Consolidated Trade Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_message.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time_ns.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.trade_id.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.price.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.volume.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_1.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_2.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_3.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_4.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.trade_through_exempt.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.liquidity_flag.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.ask_price.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.ask_volume.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.bid_price.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.bid_volume.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.market_id.size

-- Display: Consolidated Trade Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Trade Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nyseequities_bqt_xdp_v1_7_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.current = source_time

  if not packet.visited then
    nyse_nyseequities_bqt_xdp_v1_7_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_bqt_xdp_v1_7_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Number: Binary
  index, symbol_seq_number = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_nyseequities_bqt_xdp_v1_7_a.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_nyseequities_bqt_xdp_v1_7_a.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_nyseequities_bqt_xdp_v1_7_a.volume.dissect(buffer, index, packet, parent)

  -- Trade Condition 1: ASCII
  index, trade_condition_1 = nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_1.dissect(buffer, index, packet, parent)

  -- Trade Condition 2: ASCII
  index, trade_condition_2 = nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_2.dissect(buffer, index, packet, parent)

  -- Trade Condition 3: ASCII
  index, trade_condition_3 = nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_3.dissect(buffer, index, packet, parent)

  -- Trade Condition 4: ASCII
  index, trade_condition_4 = nyse_nyseequities_bqt_xdp_v1_7_a.trade_condition_4.dissect(buffer, index, packet, parent)

  -- Trade Through Exempt: ASCII
  index, trade_through_exempt = nyse_nyseequities_bqt_xdp_v1_7_a.trade_through_exempt.dissect(buffer, index, packet, parent)

  -- Liquidity Flag: Binary
  index, liquidity_flag = nyse_nyseequities_bqt_xdp_v1_7_a.liquidity_flag.dissect(buffer, index, packet, parent)

  -- Ask Price: Binary
  index, ask_price = nyse_nyseequities_bqt_xdp_v1_7_a.ask_price_calculate.dissect(buffer, index, packet, parent)

  -- Ask Volume: Binary
  index, ask_volume = nyse_nyseequities_bqt_xdp_v1_7_a.ask_volume.dissect(buffer, index, packet, parent)

  -- Bid Price: Binary
  index, bid_price = nyse_nyseequities_bqt_xdp_v1_7_a.bid_price_calculate.dissect(buffer, index, packet, parent)

  -- Bid Volume: Binary
  index, bid_volume = nyse_nyseequities_bqt_xdp_v1_7_a.bid_volume.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_nyseequities_bqt_xdp_v1_7_a.market_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated Trade Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.consolidated_trade_message, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retail Pricing Indicator

nyse_nyseequities_bqt_xdp_v1_7_a.retail_pricing_indicator = {}

-- Size: Retail Pricing Indicator
nyse_nyseequities_bqt_xdp_v1_7_a.retail_pricing_indicator.size = 1

-- Parse: Retail Pricing Indicator
nyse_nyseequities_bqt_xdp_v1_7_a.retail_pricing_indicator.parse = TvbRange.le_uint

-- Display: Retail Pricing Indicator
nyse_nyseequities_bqt_xdp_v1_7_a.retail_pricing_indicator.display = function(range, value, packet, parent)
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
nyse_nyseequities_bqt_xdp_v1_7_a.retail_pricing_indicator.bits = function(range, value, packet, parent)

  -- Retail Interest On The Bid Side: 1 Bit
  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.retail_interest_on_the_bid_side, range, value)

  -- Retail Interest On The Ask Side: 1 Bit
  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.retail_interest_on_the_ask_side, range, value)

  -- Reserved 6: 6 Bit
  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.reserved_6, range, value)
end

-- Dissect: Retail Pricing Indicator
nyse_nyseequities_bqt_xdp_v1_7_a.retail_pricing_indicator.dissect = function(buffer, offset, packet, parent)
  local size = nyse_nyseequities_bqt_xdp_v1_7_a.retail_pricing_indicator.size
  local range = buffer(offset, size)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.retail_pricing_indicator.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.retail_pricing_indicator.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.retail_pricing_indicator, range, display)

  if show.structs then
    nyse_nyseequities_bqt_xdp_v1_7_a.retail_pricing_indicator.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Consolidated Single Sided Quote Message: This message is sent when an event causes a change in
-- only one side of a BBO.

nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_single_sided_quote_message = {}

-- Size: Consolidated Single Sided Quote Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_single_sided_quote_message.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.side.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.price.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.volume.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.quote_condition.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.retail_pricing_indicator.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.market_id.size

-- Display: Consolidated Single Sided Quote Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_single_sided_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Single Sided Quote Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_single_sided_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Number: Binary
  index, symbol_seq_number = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_nyseequities_bqt_xdp_v1_7_a.side.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_nyseequities_bqt_xdp_v1_7_a.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_nyseequities_bqt_xdp_v1_7_a.volume.dissect(buffer, index, packet, parent)

  -- Quote Condition: ASCII
  index, quote_condition = nyse_nyseequities_bqt_xdp_v1_7_a.quote_condition.dissect(buffer, index, packet, parent)

  -- Retail Pricing Indicator: Struct of 3 fields
  index, retail_pricing_indicator = nyse_nyseequities_bqt_xdp_v1_7_a.retail_pricing_indicator.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_nyseequities_bqt_xdp_v1_7_a.market_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated Single Sided Quote Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_single_sided_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.consolidated_single_sided_quote_message, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_single_sided_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_single_sided_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_single_sided_quote_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Bqt Message: This message is sent when an event causes a change in one or both sides of the BBO.

nyse_nyseequities_bqt_xdp_v1_7_a.bqt_message = {}

-- Size: Bqt Message
nyse_nyseequities_bqt_xdp_v1_7_a.bqt_message.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.ask_price.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.ask_volume.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.bid_price.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.bid_volume.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.ask_quote_condition.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.bid_quote_condition.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.retail_pricing_indicator.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_ask.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_bid.size

-- Display: Bqt Message
nyse_nyseequities_bqt_xdp_v1_7_a.bqt_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bqt Message
nyse_nyseequities_bqt_xdp_v1_7_a.bqt_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Number: Binary
  index, symbol_seq_number = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.dissect(buffer, index, packet, parent)

  -- Ask Price: Binary
  index, ask_price = nyse_nyseequities_bqt_xdp_v1_7_a.ask_price_calculate.dissect(buffer, index, packet, parent)

  -- Ask Volume: Binary
  index, ask_volume = nyse_nyseequities_bqt_xdp_v1_7_a.ask_volume.dissect(buffer, index, packet, parent)

  -- Bid Price: Binary
  index, bid_price = nyse_nyseequities_bqt_xdp_v1_7_a.bid_price_calculate.dissect(buffer, index, packet, parent)

  -- Bid Volume: Binary
  index, bid_volume = nyse_nyseequities_bqt_xdp_v1_7_a.bid_volume.dissect(buffer, index, packet, parent)

  -- Ask Quote Condition: ASCII
  index, ask_quote_condition = nyse_nyseequities_bqt_xdp_v1_7_a.ask_quote_condition.dissect(buffer, index, packet, parent)

  -- Bid Quote Condition: ASCII
  index, bid_quote_condition = nyse_nyseequities_bqt_xdp_v1_7_a.bid_quote_condition.dissect(buffer, index, packet, parent)

  -- Retail Pricing Indicator: Struct of 3 fields
  index, retail_pricing_indicator = nyse_nyseequities_bqt_xdp_v1_7_a.retail_pricing_indicator.dissect(buffer, index, packet, parent)

  -- Market Id Of Best Ask: Binary
  index, market_id_of_best_ask = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_ask.dissect(buffer, index, packet, parent)

  -- Market Id Of Best Bid: Binary
  index, market_id_of_best_bid = nyse_nyseequities_bqt_xdp_v1_7_a.market_id_of_best_bid.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bqt Message
nyse_nyseequities_bqt_xdp_v1_7_a.bqt_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.bqt_message, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.bqt_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.bqt_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.bqt_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Full Refresh Header: Sequence number fields that only the full Refresh Header carries.

nyse_nyseequities_bqt_xdp_v1_7_a.full_refresh_header = {}

-- Size: Full Refresh Header
nyse_nyseequities_bqt_xdp_v1_7_a.full_refresh_header.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.last_seq_num.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.last_symbol_seq_num.size

-- Display: Full Refresh Header
nyse_nyseequities_bqt_xdp_v1_7_a.full_refresh_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Full Refresh Header
nyse_nyseequities_bqt_xdp_v1_7_a.full_refresh_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Seq Num: Binary
  index, last_seq_num = nyse_nyseequities_bqt_xdp_v1_7_a.last_seq_num.dissect(buffer, index, packet, parent)

  -- Last Symbol Seq Num: Binary
  index, last_symbol_seq_num = nyse_nyseequities_bqt_xdp_v1_7_a.last_symbol_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Full Refresh Header
nyse_nyseequities_bqt_xdp_v1_7_a.full_refresh_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.full_refresh_header, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.full_refresh_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.full_refresh_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.full_refresh_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Header Message: The first message in each packet of refresh messages published over the
-- Refresh multicast channels is of this type.

nyse_nyseequities_bqt_xdp_v1_7_a.refresh_header_message = {}

-- Calculate size of: Refresh Header Message
nyse_nyseequities_bqt_xdp_v1_7_a.refresh_header_message.size = function(buffer, offset)
  local index = 0

  index = index + nyse_nyseequities_bqt_xdp_v1_7_a.current_refresh_pkt.size

  index = index + nyse_nyseequities_bqt_xdp_v1_7_a.total_refresh_pkts.size

  local current_refresh_pkt = buffer(offset + 0, 2):le_uint()

  if current_refresh_pkt == 1 then
    index = index + nyse_nyseequities_bqt_xdp_v1_7_a.full_refresh_header.size

  end

  return index
end

-- Display: Refresh Header Message
nyse_nyseequities_bqt_xdp_v1_7_a.refresh_header_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Header Message
nyse_nyseequities_bqt_xdp_v1_7_a.refresh_header_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Current Refresh Pkt: Binary
  index, current_refresh_pkt = nyse_nyseequities_bqt_xdp_v1_7_a.current_refresh_pkt.dissect(buffer, index, packet, parent)

  -- Total Refresh Pkts: Binary
  index, total_refresh_pkts = nyse_nyseequities_bqt_xdp_v1_7_a.total_refresh_pkts.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Full Refresh Header
  local full_refresh_header = nil

  local full_refresh_header_exists = current_refresh_pkt == 1

  if full_refresh_header_exists then
    index, full_refresh_header = nyse_nyseequities_bqt_xdp_v1_7_a.full_refresh_header.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Refresh Header Message
nyse_nyseequities_bqt_xdp_v1_7_a.refresh_header_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.refresh_header_message, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.refresh_header_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.refresh_header_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.refresh_header_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Consolidated Security Status Message: This message is sent on both the BBO feed and the Trades
-- feed. This message will be sent to inform the subscribers of Trading Halts on the securities
-- traded. The Market ID allows clients to know which exchange is involved.

nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_security_status_message = {}

-- Size: Consolidated Security Status Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_security_status_message.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time_ns.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.security_status.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.halt_condition.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.market_id.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.reserved_2.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.price_1.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.price_2.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.ssr_triggering_exchange_id.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.ssr_triggering_volume.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.time.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.ssr_state.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.market_state.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.session_state.size

-- Display: Consolidated Security Status Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_security_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Security Status Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_security_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nyseequities_bqt_xdp_v1_7_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.current = source_time

  if not packet.visited then
    nyse_nyseequities_bqt_xdp_v1_7_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_bqt_xdp_v1_7_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Number: Binary
  index, symbol_seq_number = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.dissect(buffer, index, packet, parent)

  -- Security Status: ASCII
  index, security_status = nyse_nyseequities_bqt_xdp_v1_7_a.security_status.dissect(buffer, index, packet, parent)

  -- Halt Condition: ASCII
  index, halt_condition = nyse_nyseequities_bqt_xdp_v1_7_a.halt_condition.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_nyseequities_bqt_xdp_v1_7_a.market_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_nyseequities_bqt_xdp_v1_7_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nyseequities_bqt_xdp_v1_7_a.reserved_2.size
  end

  -- Price 1: Binary
  index, price_1 = nyse_nyseequities_bqt_xdp_v1_7_a.price_1_calculate.dissect(buffer, index, packet, parent)

  -- Price 2: Binary
  index, price_2 = nyse_nyseequities_bqt_xdp_v1_7_a.price_2_calculate.dissect(buffer, index, packet, parent)

  -- Ssr Triggering Exchange Id: ASCII
  index, ssr_triggering_exchange_id = nyse_nyseequities_bqt_xdp_v1_7_a.ssr_triggering_exchange_id.dissect(buffer, index, packet, parent)

  -- Ssr Triggering Volume: Binary
  index, ssr_triggering_volume = nyse_nyseequities_bqt_xdp_v1_7_a.ssr_triggering_volume.dissect(buffer, index, packet, parent)

  -- Time: Binary
  index, time = nyse_nyseequities_bqt_xdp_v1_7_a.time.dissect(buffer, index, packet, parent)

  -- Ssr State: ASCII
  index, ssr_state = nyse_nyseequities_bqt_xdp_v1_7_a.ssr_state.dissect(buffer, index, packet, parent)

  -- Market State: ASCII
  index, market_state = nyse_nyseequities_bqt_xdp_v1_7_a.market_state.dissect(buffer, index, packet, parent)

  -- Session State: ASCII
  index, session_state = nyse_nyseequities_bqt_xdp_v1_7_a.session_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated Security Status Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_security_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.consolidated_security_status_message, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_security_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_security_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_security_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Session: A Trading Session can be a combination of the three-bit values

nyse_nyseequities_bqt_xdp_v1_7_a.trade_session = {}

-- Size: Trade Session
nyse_nyseequities_bqt_xdp_v1_7_a.trade_session.size = 1

-- Parse: Trade Session
nyse_nyseequities_bqt_xdp_v1_7_a.trade_session.parse = TvbRange.le_uint

-- Display: Trade Session
nyse_nyseequities_bqt_xdp_v1_7_a.trade_session.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Ok For Morning Hours flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Ok For Morning Hours"
  end
  -- Is Ok For National Hours Core flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Ok For National Hours Core"
  end
  -- Is Ok For Late Hours flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Ok For Late Hours"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trade Session
nyse_nyseequities_bqt_xdp_v1_7_a.trade_session.bits = function(range, value, packet, parent)

  -- Ok For Morning Hours: 1 Bit
  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ok_for_morning_hours, range, value)

  -- Ok For National Hours Core: 1 Bit
  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ok_for_national_hours_core, range, value)

  -- Ok For Late Hours: 1 Bit
  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.ok_for_late_hours, range, value)

  -- Reserved 5: 5 Bit
  tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.reserved_5, range, value)
end

-- Dissect: Trade Session
nyse_nyseequities_bqt_xdp_v1_7_a.trade_session.dissect = function(buffer, offset, packet, parent)
  local size = nyse_nyseequities_bqt_xdp_v1_7_a.trade_session.size
  local range = buffer(offset, size)
  local value = nyse_nyseequities_bqt_xdp_v1_7_a.trade_session.parse(range)
  local display = nyse_nyseequities_bqt_xdp_v1_7_a.trade_session.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.trade_session, range, display)

  if show.structs then
    nyse_nyseequities_bqt_xdp_v1_7_a.trade_session.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Consolidated Trading Session Change Message: This message is sent on both the BBO feed and the
-- Trades feed.

nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trading_session_change_message = {}

-- Size: Consolidated Trading Session Change Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trading_session_change_message.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time_ns.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.trade_session.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.market_id.size

-- Display: Consolidated Trading Session Change Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trading_session_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Trading Session Change Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trading_session_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nyseequities_bqt_xdp_v1_7_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.current = source_time

  if not packet.visited then
    nyse_nyseequities_bqt_xdp_v1_7_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_bqt_xdp_v1_7_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Number: Binary
  index, symbol_seq_number = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_seq_number.dissect(buffer, index, packet, parent)

  -- Trade Session: Struct of 4 fields
  index, trade_session = nyse_nyseequities_bqt_xdp_v1_7_a.trade_session.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_nyseequities_bqt_xdp_v1_7_a.market_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated Trading Session Change Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trading_session_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.consolidated_trading_session_change_message, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trading_session_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trading_session_change_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trading_session_change_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Consolidated Symbol Clear Message: In case of a failure and recovery of a Matching Engine or an
-- XDP Publisher, the publisher may send a full state refresh for every symbol affected. This kind
-- of unrequested refresh is preceded by a Symbol Clear message. The client should react to receipt
-- of a Symbol Clear message by clearing all state information for the specified symbol in
-- anticipation of receiving a full state refresh.

nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_symbol_clear_message = {}

-- Size: Consolidated Symbol Clear Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_symbol_clear_message.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time_ns.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.next_source_seq_number.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.market_id.size

-- Display: Consolidated Symbol Clear Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_symbol_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Consolidated Symbol Clear Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_symbol_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nyseequities_bqt_xdp_v1_7_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.current = source_time

  if not packet.visited then
    nyse_nyseequities_bqt_xdp_v1_7_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_bqt_xdp_v1_7_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Next Source Seq Number: Binary
  index, next_source_seq_number = nyse_nyseequities_bqt_xdp_v1_7_a.next_source_seq_number.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_nyseequities_bqt_xdp_v1_7_a.market_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Consolidated Symbol Clear Message
nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_symbol_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.consolidated_symbol_clear_message, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_symbol_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_symbol_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_symbol_clear_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message Unavailable Message: This message will be sent over the Retransmission multicast channels
-- to inform clients of unavailability of a range of messages (or part of a range) for which they
-- may have requested a retransmission.

nyse_nyseequities_bqt_xdp_v1_7_a.message_unavailable_message = {}

-- Size: Message Unavailable Message
nyse_nyseequities_bqt_xdp_v1_7_a.message_unavailable_message.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.begin_seq_num.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.end_seq_num.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.product_id.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.channel_id.size

-- Display: Message Unavailable Message
nyse_nyseequities_bqt_xdp_v1_7_a.message_unavailable_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Unavailable Message
nyse_nyseequities_bqt_xdp_v1_7_a.message_unavailable_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq Num: Binary
  index, begin_seq_num = nyse_nyseequities_bqt_xdp_v1_7_a.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary
  index, end_seq_num = nyse_nyseequities_bqt_xdp_v1_7_a.end_seq_num.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_nyseequities_bqt_xdp_v1_7_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_nyseequities_bqt_xdp_v1_7_a.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Unavailable Message
nyse_nyseequities_bqt_xdp_v1_7_a.message_unavailable_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.message_unavailable_message, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.message_unavailable_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.message_unavailable_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.message_unavailable_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Request Message: Clients who have experienced a failure and need a refresh of the state
-- of one or all symbols in a specific channel should send a Retransmission Request message via TCP
-- to the Request Controller. A Request Response message will be sent over the TCP connection back
-- to the client, and if the request was valid, the requested message(s) will be published over the
-- relevant Refresh multicast channel.

nyse_nyseequities_bqt_xdp_v1_7_a.refresh_request_message = {}

-- Size: Refresh Request Message
nyse_nyseequities_bqt_xdp_v1_7_a.refresh_request_message.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.source_id.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.product_id.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.channel_id.size

-- Display: Refresh Request Message
nyse_nyseequities_bqt_xdp_v1_7_a.refresh_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Request Message
nyse_nyseequities_bqt_xdp_v1_7_a.refresh_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_nyseequities_bqt_xdp_v1_7_a.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_nyseequities_bqt_xdp_v1_7_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_nyseequities_bqt_xdp_v1_7_a.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Refresh Request Message
nyse_nyseequities_bqt_xdp_v1_7_a.refresh_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.refresh_request_message, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.refresh_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.refresh_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.refresh_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Index Mapping Request Message: This message is sent by clients via TCP/IP requesting the
-- Symbol Index Mapping messages for one or all symbols in a specified channel.

nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_request_message = {}

-- Size: Symbol Index Mapping Request Message
nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_request_message.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.source_id.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.product_id.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.channel_id.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.retransmit_method.size

-- Display: Symbol Index Mapping Request Message
nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Index Mapping Request Message
nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_nyseequities_bqt_xdp_v1_7_a.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_nyseequities_bqt_xdp_v1_7_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_nyseequities_bqt_xdp_v1_7_a.channel_id.dissect(buffer, index, packet, parent)

  -- Retransmit Method: Binary
  index, retransmit_method = nyse_nyseequities_bqt_xdp_v1_7_a.retransmit_method.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Index Mapping Request Message
nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.symbol_index_mapping_request_message, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Heartbeat Response Message: Clients who remain connected to the Retransmission Server intraday
-- must respond to a Heartbeat with a Heartbeat Response message within 5 seconds. If no timely
-- client response is received, the connection will be closed.

nyse_nyseequities_bqt_xdp_v1_7_a.heartbeat_response_message = {}

-- Size: Heartbeat Response Message
nyse_nyseequities_bqt_xdp_v1_7_a.heartbeat_response_message.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.source_id.size

-- Display: Heartbeat Response Message
nyse_nyseequities_bqt_xdp_v1_7_a.heartbeat_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Response Message
nyse_nyseequities_bqt_xdp_v1_7_a.heartbeat_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Id: ASCII
  index, source_id = nyse_nyseequities_bqt_xdp_v1_7_a.source_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Response Message
nyse_nyseequities_bqt_xdp_v1_7_a.heartbeat_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.heartbeat_response_message, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.heartbeat_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.heartbeat_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.heartbeat_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Request Response Message: This message will be sent immediately via TCP/IP in response to the
-- client’s request for retransmission, refresh or Symbol Mapping messages.

nyse_nyseequities_bqt_xdp_v1_7_a.request_response_message = {}

-- Size: Request Response Message
nyse_nyseequities_bqt_xdp_v1_7_a.request_response_message.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.request_seq_num.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.begin_seq_num.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.end_seq_num.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.source_id.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.product_id.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.channel_id.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.status.size

-- Display: Request Response Message
nyse_nyseequities_bqt_xdp_v1_7_a.request_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request Response Message
nyse_nyseequities_bqt_xdp_v1_7_a.request_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Seq Num: Binary
  index, request_seq_num = nyse_nyseequities_bqt_xdp_v1_7_a.request_seq_num.dissect(buffer, index, packet, parent)

  -- Begin Seq Num: Binary
  index, begin_seq_num = nyse_nyseequities_bqt_xdp_v1_7_a.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary
  index, end_seq_num = nyse_nyseequities_bqt_xdp_v1_7_a.end_seq_num.dissect(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_nyseequities_bqt_xdp_v1_7_a.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_nyseequities_bqt_xdp_v1_7_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_nyseequities_bqt_xdp_v1_7_a.channel_id.dissect(buffer, index, packet, parent)

  -- Status: ASCII
  index, status = nyse_nyseequities_bqt_xdp_v1_7_a.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Request Response Message
nyse_nyseequities_bqt_xdp_v1_7_a.request_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.request_response_message, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.request_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.request_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.request_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retransmission Request Message: Clients who have experienced a sequence number gap and need a
-- retransmission of the missed messages should send a Retransmission Request message via TCP to the
-- Request Controller. A Request Response message will be sent over the TCP connection back to the
-- client, and if the request was valid, the requested message(s) will be re-published over the
-- relevant Retransmission multicast channel.

nyse_nyseequities_bqt_xdp_v1_7_a.retransmission_request_message = {}

-- Size: Retransmission Request Message
nyse_nyseequities_bqt_xdp_v1_7_a.retransmission_request_message.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.begin_seq_num.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.end_seq_num.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.source_id.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.product_id.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.channel_id.size

-- Display: Retransmission Request Message
nyse_nyseequities_bqt_xdp_v1_7_a.retransmission_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request Message
nyse_nyseequities_bqt_xdp_v1_7_a.retransmission_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq Num: Binary
  index, begin_seq_num = nyse_nyseequities_bqt_xdp_v1_7_a.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary
  index, end_seq_num = nyse_nyseequities_bqt_xdp_v1_7_a.end_seq_num.dissect(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_nyseequities_bqt_xdp_v1_7_a.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_nyseequities_bqt_xdp_v1_7_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_nyseequities_bqt_xdp_v1_7_a.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request Message
nyse_nyseequities_bqt_xdp_v1_7_a.retransmission_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.retransmission_request_message, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.retransmission_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.retransmission_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.retransmission_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Index Mapping Message: This message is published over the real-time data channels at
-- system startup or in the context of a refresh sequence after a Matching Engine or XDP Publisher
-- failover. It provides referential data for a single specified symbol.

nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_message = {}

-- Size: Symbol Index Mapping Message
nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_message.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.symbol.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.reserved_1.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.market_id.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.system_id.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.exchange_code.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.price_scale_code.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.security_type.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.lot_size.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_price.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_volume.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.price_resolution.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.round_lot.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.mpv.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.unit_of_trade.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.reserved_2.size

-- Display: Symbol Index Mapping Message
nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Index Mapping Message
nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary
  index, symbol_index = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index.dissect(buffer, index, packet, parent)

  -- Symbol: ASCII
  index, symbol = nyse_nyseequities_bqt_xdp_v1_7_a.symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: reserved
  if show.padding then
    index, reserved_1 = nyse_nyseequities_bqt_xdp_v1_7_a.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nyseequities_bqt_xdp_v1_7_a.reserved_1.size
  end

  -- Market Id: Binary
  index, market_id = nyse_nyseequities_bqt_xdp_v1_7_a.market_id.dissect(buffer, index, packet, parent)

  -- System Id: Binary
  index, system_id = nyse_nyseequities_bqt_xdp_v1_7_a.system_id.dissect(buffer, index, packet, parent)

  -- Exchange Code: ASCII
  index, exchange_code = nyse_nyseequities_bqt_xdp_v1_7_a.exchange_code.dissect(buffer, index, packet, parent)

  -- Price Scale Code: Binary
  index, price_scale_code = nyse_nyseequities_bqt_xdp_v1_7_a.price_scale_code.dissect(buffer, index, packet, parent)

  -- Store Price Scale Code Value
  nyse_nyseequities_bqt_xdp_v1_7_a.price_scale_code.current = price_scale_code

  if not packet.visited then
    nyse_nyseequities_bqt_xdp_v1_7_a.conversation.current.price_scale_code.last = price_scale_code
  end

  -- Security Type: ASCII
  index, security_type = nyse_nyseequities_bqt_xdp_v1_7_a.security_type.dissect(buffer, index, packet, parent)

  -- Lot Size: Binary
  index, lot_size = nyse_nyseequities_bqt_xdp_v1_7_a.lot_size.dissect(buffer, index, packet, parent)

  -- Prev Close Price: Binary
  index, prev_close_price = nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_price_calculate.dissect(buffer, index, packet, parent)

  -- Prev Close Volume: Binary
  index, prev_close_volume = nyse_nyseequities_bqt_xdp_v1_7_a.prev_close_volume.dissect(buffer, index, packet, parent)

  -- Price Resolution: Binary
  index, price_resolution = nyse_nyseequities_bqt_xdp_v1_7_a.price_resolution.dissect(buffer, index, packet, parent)

  -- Round Lot: ASCII
  index, round_lot = nyse_nyseequities_bqt_xdp_v1_7_a.round_lot.dissect(buffer, index, packet, parent)

  -- Mpv: Binary
  index, mpv = nyse_nyseequities_bqt_xdp_v1_7_a.mpv.dissect(buffer, index, packet, parent)

  -- Unit Of Trade: Binary
  index, unit_of_trade = nyse_nyseequities_bqt_xdp_v1_7_a.unit_of_trade.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_nyseequities_bqt_xdp_v1_7_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nyseequities_bqt_xdp_v1_7_a.reserved_2.size
  end

  -- Cache Symbol Index Mapping Message record by symbol_index
  if show.records and not packet.visited then
    nyse_nyseequities_bqt_xdp_v1_7_a.conversation.current.symbol_index_mapping_message[symbol_index] = {
      record_frame = packet.number,
      record_previous = nyse_nyseequities_bqt_xdp_v1_7_a.conversation.current.symbol_index_mapping_message[symbol_index],
      symbol_index = symbol_index,
      symbol = symbol,
      price_scale_code = price_scale_code,
    }
  end

  return index
end

-- Dissect: Symbol Index Mapping Message
nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.symbol_index_mapping_message, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequence Number Reset Message: This message is sent to reset the Message Sequence Number at start
-- of day, or in response to failures.

nyse_nyseequities_bqt_xdp_v1_7_a.sequence_number_reset_message = {}

-- Size: Sequence Number Reset Message
nyse_nyseequities_bqt_xdp_v1_7_a.sequence_number_reset_message.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time_ns.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.product_id.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.channel_id.size

-- Display: Sequence Number Reset Message
nyse_nyseequities_bqt_xdp_v1_7_a.sequence_number_reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Number Reset Message
nyse_nyseequities_bqt_xdp_v1_7_a.sequence_number_reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nyseequities_bqt_xdp_v1_7_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.current = source_time

  if not packet.visited then
    nyse_nyseequities_bqt_xdp_v1_7_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_bqt_xdp_v1_7_a.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_nyseequities_bqt_xdp_v1_7_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_nyseequities_bqt_xdp_v1_7_a.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Number Reset Message
nyse_nyseequities_bqt_xdp_v1_7_a.sequence_number_reset_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.sequence_number_reset_message, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.sequence_number_reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.sequence_number_reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.sequence_number_reset_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

nyse_nyseequities_bqt_xdp_v1_7_a.payload = {}

-- Dispatch: Payload
nyse_nyseequities_bqt_xdp_v1_7_a.payload.dispatch = {
  [1] = nyse_nyseequities_bqt_xdp_v1_7_a.sequence_number_reset_message.dissect,
  [3] = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_message.dissect,
  [10] = nyse_nyseequities_bqt_xdp_v1_7_a.retransmission_request_message.dissect,
  [11] = nyse_nyseequities_bqt_xdp_v1_7_a.request_response_message.dissect,
  [12] = nyse_nyseequities_bqt_xdp_v1_7_a.heartbeat_response_message.dissect,
  [13] = nyse_nyseequities_bqt_xdp_v1_7_a.symbol_index_mapping_request_message.dissect,
  [15] = nyse_nyseequities_bqt_xdp_v1_7_a.refresh_request_message.dissect,
  [31] = nyse_nyseequities_bqt_xdp_v1_7_a.message_unavailable_message.dissect,
  [32] = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_symbol_clear_message.dissect,
  [33] = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trading_session_change_message.dissect,
  [34] = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_security_status_message.dissect,
  [35] = nyse_nyseequities_bqt_xdp_v1_7_a.refresh_header_message.dissect,
  [142] = nyse_nyseequities_bqt_xdp_v1_7_a.bqt_message.dissect,
  [143] = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_single_sided_quote_message.dissect,
  [220] = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_message.dissect,
  [221] = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_cancel_bust_message.dissect,
  [222] = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_trade_correction_message.dissect,
  [229] = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_stock_summary_message.dissect,
  [240] = nyse_nyseequities_bqt_xdp_v1_7_a.consolidated_volume_message.dissect,
}

-- Dissect: Payload
nyse_nyseequities_bqt_xdp_v1_7_a.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nyse_nyseequities_bqt_xdp_v1_7_a.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header

nyse_nyseequities_bqt_xdp_v1_7_a.message_header = {}

-- Size: Message Header
nyse_nyseequities_bqt_xdp_v1_7_a.message_header.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.message_size.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.message_type.size

-- Display: Message Header
nyse_nyseequities_bqt_xdp_v1_7_a.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nyse_nyseequities_bqt_xdp_v1_7_a.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: 2 Byte Unsigned Fixed Width Integer
  index, message_size = nyse_nyseequities_bqt_xdp_v1_7_a.message_size.dissect(buffer, index, packet, parent)

  -- Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 19 values
  index, message_type = nyse_nyseequities_bqt_xdp_v1_7_a.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nyse_nyseequities_bqt_xdp_v1_7_a.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.message_header, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message

nyse_nyseequities_bqt_xdp_v1_7_a.message = {}

-- Display: Message
nyse_nyseequities_bqt_xdp_v1_7_a.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nyse_nyseequities_bqt_xdp_v1_7_a.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nyse_nyseequities_bqt_xdp_v1_7_a.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 2, 2):le_uint()

  -- Payload: Runtime Type with 19 branches
  index = nyse_nyseequities_bqt_xdp_v1_7_a.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nyse_nyseequities_bqt_xdp_v1_7_a.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(nyse_nyseequities_bqt_xdp_v1_7_a.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_nyseequities_bqt_xdp_v1_7_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nyse_nyseequities_bqt_xdp_v1_7_a.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_nyseequities_bqt_xdp_v1_7_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Send Time: The time when this packet was published to the multicast channel

nyse_nyseequities_bqt_xdp_v1_7_a.send_time = {}

-- Size: Send Time
nyse_nyseequities_bqt_xdp_v1_7_a.send_time.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.seconds.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.nanoseconds.size

-- Display: Send Time
nyse_nyseequities_bqt_xdp_v1_7_a.send_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = nyse_nyseequities_bqt_xdp_v1_7_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Send Time
nyse_nyseequities_bqt_xdp_v1_7_a.send_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: 4 Byte Unsigned Fixed Width Integer
  index, seconds = nyse_nyseequities_bqt_xdp_v1_7_a.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: 4 Byte Unsigned Fixed Width Integer
  index, nanoseconds = nyse_nyseequities_bqt_xdp_v1_7_a.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local send_time = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, send_time
end

-- Dissect: Send Time
nyse_nyseequities_bqt_xdp_v1_7_a.send_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):le_uint()
    local nanoseconds = buffer(offset + 4, 4):le_uint()
    local length = nyse_nyseequities_bqt_xdp_v1_7_a.send_time.size
    -- The preference picks the field declared in its time base
    local field = omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.send_time_utc
    if nyse_nyseequities_bqt_xdp_v1_7_a.timestamp_format == 2 then field = omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.send_time end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.send_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.send_time.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet Header

nyse_nyseequities_bqt_xdp_v1_7_a.packet_header = {}

-- Size: Packet Header
nyse_nyseequities_bqt_xdp_v1_7_a.packet_header.size =
  nyse_nyseequities_bqt_xdp_v1_7_a.packet_size.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.delivery_flag.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.message_count.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.sequence_number.size + 
  nyse_nyseequities_bqt_xdp_v1_7_a.send_time.size

-- Display: Packet Header
nyse_nyseequities_bqt_xdp_v1_7_a.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nyse_nyseequities_bqt_xdp_v1_7_a.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Size: 2 Byte Unsigned Fixed Width Integer
  index, packet_size = nyse_nyseequities_bqt_xdp_v1_7_a.packet_size.dissect(buffer, index, packet, parent)

  -- Delivery Flag: 1 Byte Unsigned Fixed Width Integer Enum with 11 values
  index, delivery_flag = nyse_nyseequities_bqt_xdp_v1_7_a.delivery_flag.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = nyse_nyseequities_bqt_xdp_v1_7_a.message_count.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = nyse_nyseequities_bqt_xdp_v1_7_a.sequence_number.dissect(buffer, index, packet, parent)

  -- Send Time: Struct of 2 fields
  index, send_time = nyse_nyseequities_bqt_xdp_v1_7_a.send_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
nyse_nyseequities_bqt_xdp_v1_7_a.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a.fields.packet_header, buffer(offset, 0))
    local index = nyse_nyseequities_bqt_xdp_v1_7_a.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_bqt_xdp_v1_7_a.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_bqt_xdp_v1_7_a.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Xdp Udp Packet

nyse_nyseequities_bqt_xdp_v1_7_a.packet = {}

-- Verify required size of Udp packet
nyse_nyseequities_bqt_xdp_v1_7_a.packet.requiredsize = function(buffer)
  return buffer:len() >= nyse_nyseequities_bqt_xdp_v1_7_a.packet_header.size
end

-- Dissect Packet
nyse_nyseequities_bqt_xdp_v1_7_a.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nyse_nyseequities_bqt_xdp_v1_7_a.conversation.data(packet)
  if not packet.visited then
    data.source_time.frames[packet.number] = data.source_time.last
    data.price_scale_code.frames[packet.number] = data.price_scale_code.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
  end
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.current = data.source_time.frames[packet.number]
  nyse_nyseequities_bqt_xdp_v1_7_a.price_scale_code.current = data.price_scale_code.frames[packet.number]
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.current = data.source_time.frames[packet.number]
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.current = data.source_time.frames[packet.number]
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.current = data.source_time.frames[packet.number]
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.current = data.source_time.frames[packet.number]
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.current = data.source_time.frames[packet.number]
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.current = data.source_time.frames[packet.number]
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.current = data.source_time.frames[packet.number]
  nyse_nyseequities_bqt_xdp_v1_7_a.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = nyse_nyseequities_bqt_xdp_v1_7_a.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload and message_index < message_count do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_nyse_nyseequities_bqt_xdp_v1_7_a.experts.undecoded, "Message Size runs past the end of the payload")
      break
    end

    -- Dependency element: Message Size
    local message_size = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_size < 4 then
      parent:add_proto_expert_info(omi_nyse_nyseequities_bqt_xdp_v1_7_a.experts.message_size_too_small, "Message of "..message_size.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = nyse_nyseequities_bqt_xdp_v1_7_a.message.dissect(buffer, index, packet, parent, message_size, message_index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Bytes the count leaves are no entry it states
  if message_index >= message_count and index < end_of_payload then
    parent:add_proto_expert_info(omi_nyse_nyseequities_bqt_xdp_v1_7_a.experts.uncounted, "Bytes remain past the "..message_count.." Message the count states")
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nyse_nyseequities_bqt_xdp_v1_7_a.init()
  nyse_nyseequities_bqt_xdp_v1_7_a.source_time.current = nil
  nyse_nyseequities_bqt_xdp_v1_7_a.price_scale_code.current = nil
  nyse_nyseequities_bqt_xdp_v1_7_a.conversation.current = nil
  nyse_nyseequities_bqt_xdp_v1_7_a.conversation.flows = {}
end

-- Dissector for Nyse NyseEquities Bqt Xdp 1.7.a
function omi_nyse_nyseequities_bqt_xdp_v1_7_a.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nyse_nyseequities_bqt_xdp_v1_7_a.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nyse_nyseequities_bqt_xdp_v1_7_a, buffer(), omi_nyse_nyseequities_bqt_xdp_v1_7_a.description, "("..buffer:len().." Bytes)")
  return nyse_nyseequities_bqt_xdp_v1_7_a.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
nyse_nyseequities_bqt_xdp_v1_7_a.packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local message_type = buffer(18, 2):le_uint()

  -- Sequence Number Reset Message
  if message_type == 1 then
    return true
  end

  -- Symbol Index Mapping Message
  if message_type == 3 then
    return true
  end

  -- Retransmission Request Message
  if message_type == 10 then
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

  -- Consolidated Symbol Clear Message
  if message_type == 32 then
    return true
  end

  -- Consolidated Trading Session Change Message
  if message_type == 33 then
    return true
  end

  -- Consolidated Security Status Message
  if message_type == 34 then
    return true
  end

  -- Refresh Header Message
  if message_type == 35 then
    return true
  end

  -- Bqt Message
  if message_type == 142 then
    return true
  end

  -- Consolidated Single Sided Quote Message
  if message_type == 143 then
    return true
  end

  -- Consolidated Trade Message
  if message_type == 220 then
    return true
  end

  -- Consolidated Trade Cancel Bust Message
  if message_type == 221 then
    return true
  end

  -- Consolidated Trade Correction Message
  if message_type == 222 then
    return true
  end

  -- Consolidated Stock Summary Message
  if message_type == 229 then
    return true
  end

  -- Consolidated Volume Message
  if message_type == 240 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nyse NyseEquities Bqt Xdp 1.7.a (Udp)
local function omi_nyse_nyseequities_bqt_xdp_v1_7_a_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nyse_nyseequities_bqt_xdp_v1_7_a.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not nyse_nyseequities_bqt_xdp_v1_7_a.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nyse_nyseequities_bqt_xdp_v1_7_a
  omi_nyse_nyseequities_bqt_xdp_v1_7_a.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nyse NyseEquities Bqt Xdp 1.7.a
omi_nyse_nyseequities_bqt_xdp_v1_7_a:register_heuristic("udp", omi_nyse_nyseequities_bqt_xdp_v1_7_a_udp_heuristic)

-- Register Nyse NyseEquities Bqt Xdp 1.7.a for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nyse_nyseequities_bqt_xdp_v1_7_a)
