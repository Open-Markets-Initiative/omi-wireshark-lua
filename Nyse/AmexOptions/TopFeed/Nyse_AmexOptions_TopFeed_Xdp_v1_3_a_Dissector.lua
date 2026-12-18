-----------------------------------------------------------------------
-- Nyse AmexOptions TopFeed Xdp v1.3.a Lua Wireshark Dissector
--
-- Protocol:
--   Organization: New York Stock Exchange
--   Version: 1.3.a
--   Publication: Wednesday, February 28, 2018
--   Model: Nyse.AmexOptions.TopFeed.Xdp.v1.3.a
--   Specification: XDP_Options_Client_Specification_v1.3a.pdf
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

-- Nyse AmexOptions TopFeed Xdp 1.3.a Protocol
local omi_nyse_amexoptions_topfeed_xdp_v1_3_a = Proto("Omi.Nyse.AmexOptions.TopFeed.Xdp.v1.3.a", "Nyse AmexOptions TopFeed Xdp 1.3.a")

-- Protocol table
local nyse_amexoptions_topfeed_xdp_v1_3_a = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nyse AmexOptions TopFeed Xdp 1.3.a Fields
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.ask_customer_volume = ProtoField.new("Ask Customer Volume", "nyse.amexoptions.topfeed.xdp.v1.3.a.askcustomervolume", ftypes.UINT16, nil, nil, nil, "*Total quantity of customer orders at the Ask price.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.ask_price = ProtoField.new("Ask Price", "nyse.amexoptions.topfeed.xdp.v1.3.a.askprice", ftypes.INT32, nil, nil, nil, "Best Ask price. To be used with the Price Scale Code from the Outright Index Mapping message.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.ask_volume = ProtoField.new("Ask Volume", "nyse.amexoptions.topfeed.xdp.v1.3.a.askvolume", ftypes.UINT16, nil, nil, nil, "Total quantity available at the above Ask price.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.auction_type = ProtoField.new("Auction Type", "nyse.amexoptions.topfeed.xdp.v1.3.a.auctiontype", ftypes.STRING, nil, nil, nil, "AuctionType value")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.bid_customer_volume = ProtoField.new("Bid Customer Volume", "nyse.amexoptions.topfeed.xdp.v1.3.a.bidcustomervolume", ftypes.UINT16, nil, nil, nil, "*Total quantity of customer orders at the Bid price.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.bid_price = ProtoField.new("Bid Price", "nyse.amexoptions.topfeed.xdp.v1.3.a.bidprice", ftypes.INT32, nil, nil, nil, "Best Bid price. To be used with the Price Scale Code from the Outright Index Mapping message.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.bid_volume = ProtoField.new("Bid Volume", "nyse.amexoptions.topfeed.xdp.v1.3.a.bidvolume", ftypes.UINT16, nil, nil, nil, "Total quantity available at the above Bid price.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.capacity = ProtoField.new("Capacity", "nyse.amexoptions.topfeed.xdp.v1.3.a.capacity", ftypes.STRING, nil, nil, nil, "Customer or Firm capacity specified with the order.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.channel_id = ProtoField.new("Channel Id", "nyse.amexoptions.topfeed.xdp.v1.3.a.channelid", ftypes.UINT8, nil, nil, nil, "Multicast channel ID of the symbols being provided.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.close = ProtoField.new("Close", "nyse.amexoptions.topfeed.xdp.v1.3.a.close", ftypes.INT32, nil, nil, nil, "Exchange Closing price of the symbol for the day. Use the Price Scale Code from the symbol index mapping message.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.contract_multiplier = ProtoField.new("Contract Multiplier", "nyse.amexoptions.topfeed.xdp.v1.3.a.contractmultiplier", ftypes.UINT16, nil, nil, nil, "Contract quantity")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.contracts = ProtoField.new("Contracts", "nyse.amexoptions.topfeed.xdp.v1.3.a.contracts", ftypes.UINT16, nil, nil, nil, "The quantity of the order")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.delivery_flag = ProtoField.new("Delivery Flag", "nyse.amexoptions.topfeed.xdp.v1.3.a.deliveryflag", ftypes.UINT8, nil, nil, nil, "A flag that indicates whether this is an original, retransmitted, or ‘replayed’ message.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.exchange_code = ProtoField.new("Exchange Code", "nyse.amexoptions.topfeed.xdp.v1.3.a.exchangecode", ftypes.STRING, nil, nil, nil, "Exchanges where it is listed")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.group_id = ProtoField.new("Group Id", "nyse.amexoptions.topfeed.xdp.v1.3.a.groupid", ftypes.UINT32, nil, nil, nil, "Used by Market Makers. Predefined group of series within a given underlying symbol.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.halt_condition = ProtoField.new("Halt Condition", "nyse.amexoptions.topfeed.xdp.v1.3.a.haltcondition", ftypes.STRING, nil, nil, nil, "Not applicable")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.high_price = ProtoField.new("High Price", "nyse.amexoptions.topfeed.xdp.v1.3.a.highprice", ftypes.INT32, nil, nil, nil, "Exchange high price of the symbol for the day. Use the Price Scale Code from the symbol index mapping message.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.imbalance_side = ProtoField.new("Imbalance Side", "nyse.amexoptions.topfeed.xdp.v1.3.a.imbalanceside", ftypes.STRING, nil, nil, nil, "Side of the imbalance Buy/sell.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.low_price = ProtoField.new("Low Price", "nyse.amexoptions.topfeed.xdp.v1.3.a.lowprice", ftypes.INT32, nil, nil, nil, "Exchange Low price of the symbol for the day. Use the Price Scale Code from the symbol index mapping message.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.market_id = ProtoField.new("Market Id", "nyse.amexoptions.topfeed.xdp.v1.3.a.marketid", ftypes.UINT16, nil, nil, nil, "Identifies originating market")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.market_imbalance_qty = ProtoField.new("Market Imbalance Qty", "nyse.amexoptions.topfeed.xdp.v1.3.a.marketimbalanceqty", ftypes.UINT16, nil, nil, nil, "Total market order imbalance at the indicative opening price.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.market_imbalance_side = ProtoField.new("Market Imbalance Side", "nyse.amexoptions.topfeed.xdp.v1.3.a.marketimbalanceside", ftypes.STRING, nil, nil, nil, "Side of the market imbalance Buy/sell.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.maturity_date = ProtoField.new("Maturity Date", "nyse.amexoptions.topfeed.xdp.v1.3.a.maturitydate", ftypes.STRING, nil, nil, nil, "YY MM DD")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.message_count = ProtoField.new("Message Count", "nyse.amexoptions.topfeed.xdp.v1.3.a.messagecount", ftypes.UINT8, nil, nil, nil, "The number of messages in this packet")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.message_size = ProtoField.new("Message Size", "nyse.amexoptions.topfeed.xdp.v1.3.a.messagesize", ftypes.UINT16, nil, nil, nil, "Size of the message body in bytes including this field.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.message_type = ProtoField.new("Message Type", "nyse.amexoptions.topfeed.xdp.v1.3.a.messagetype", ftypes.UINT16, nil, nil, nil, "The type of this message")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.nanoseconds = ProtoField.new("Nanoseconds", "nyse.amexoptions.topfeed.xdp.v1.3.a.nanoseconds", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the Send Time")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.open = ProtoField.new("Open", "nyse.amexoptions.topfeed.xdp.v1.3.a.open", ftypes.INT32, nil, nil, nil, "Exchange Opening price of the symbol for the day. Use the Price Scale Code from the symbol index mapping message.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.option_symbol_root = ProtoField.new("Option Symbol Root", "nyse.amexoptions.topfeed.xdp.v1.3.a.optionsymbolroot", ftypes.STRING, nil, nil, nil, "OCC root of option symbol")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.original_trade_id = ProtoField.new("Original Trade Id", "nyse.amexoptions.topfeed.xdp.v1.3.a.originaltradeid", ftypes.UINT32, nil, nil, nil, "Original TradeID of the trade.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.packet_size = ProtoField.new("Packet Size", "nyse.amexoptions.topfeed.xdp.v1.3.a.packetsize", ftypes.UINT16, nil, nil, nil, "The size of the packet in bytes, including this 16 byte packet header")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.paired_qty = ProtoField.new("Paired Qty", "nyse.amexoptions.topfeed.xdp.v1.3.a.pairedqty", ftypes.UINT16, nil, nil, nil, "Paired off quantity at the indicative opening price")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.participant = ProtoField.new("Participant", "nyse.amexoptions.topfeed.xdp.v1.3.a.participant", ftypes.STRING, nil, nil, nil, "OCC code for the Clearing firm specified with the order.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.price = ProtoField.new("Price", "nyse.amexoptions.topfeed.xdp.v1.3.a.price", ftypes.INT32, nil, nil, nil, "Price of the trade. Use the Price Scale Code from the symbol index mapping message.symbol index mapping message")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.price_resolution = ProtoField.new("Price Resolution", "nyse.amexoptions.topfeed.xdp.v1.3.a.priceresolution", ftypes.UINT8, nil, nil, nil, "Price Resolution value")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.price_scale_code = ProtoField.new("Price Scale Code", "nyse.amexoptions.topfeed.xdp.v1.3.a.pricescalecode", ftypes.UINT8, nil, nil, nil, "Price Scale Code for price conversion of the symbol. See Price Formats.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.product_id = ProtoField.new("Product Id", "nyse.amexoptions.topfeed.xdp.v1.3.a.productid", ftypes.UINT8, nil, nil, nil, "The unique ID for this NYSE feed listed in the feed’s client specification.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.put_or_call = ProtoField.new("Put Or Call", "nyse.amexoptions.topfeed.xdp.v1.3.a.putorcall", ftypes.UINT8)
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.quote_condition = ProtoField.new("Quote Condition", "nyse.amexoptions.topfeed.xdp.v1.3.a.quotecondition", ftypes.STRING, nil, nil, nil, "Quote condition values: 1-5")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.reference_price = ProtoField.new("Reference Price", "nyse.amexoptions.topfeed.xdp.v1.3.a.referenceprice", ftypes.INT32, nil, nil, nil, "Indicative opening price.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.reserved_1 = ProtoField.new("Reserved 1", "nyse.amexoptions.topfeed.xdp.v1.3.a.reserved1", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.reserved_2 = ProtoField.new("Reserved 2", "nyse.amexoptions.topfeed.xdp.v1.3.a.reserved2", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.reserved_3 = ProtoField.new("Reserved 3", "nyse.amexoptions.topfeed.xdp.v1.3.a.reserved3", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.reserved_a_1 = ProtoField.new("Reserved A 1", "nyse.amexoptions.topfeed.xdp.v1.3.a.reserveda1", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.reserved_b_1 = ProtoField.new("Reserved B 1", "nyse.amexoptions.topfeed.xdp.v1.3.a.reservedb1", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.seconds_utc = ProtoField.new("Seconds", "nyse.amexoptions.topfeed.xdp.v1.3.a.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this packet was published to the multicast channel, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.seconds = ProtoField.new("Seconds", "nyse.amexoptions.topfeed.xdp.v1.3.a.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this packet was published to the multicast channel, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.security_status = ProtoField.new("Security Status", "nyse.amexoptions.topfeed.xdp.v1.3.a.securitystatus", ftypes.STRING, nil, nil, nil, "Security status value")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.security_type = ProtoField.new("Security Type", "nyse.amexoptions.topfeed.xdp.v1.3.a.securitytype", ftypes.STRING, nil, nil, nil, "Type of Security")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.send_time_utc = ProtoField.new("Send Time", "nyse.amexoptions.topfeed.xdp.v1.3.a.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this packet was published to the multicast channel")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.send_time = ProtoField.new("Send Time", "nyse.amexoptions.topfeed.xdp.v1.3.a.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this packet was published to the multicast channel")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.sequence_number = ProtoField.new("Sequence Number", "nyse.amexoptions.topfeed.xdp.v1.3.a.sequencenumber", ftypes.UINT32, nil, nil, nil, "The message sequence number of the first message in this packet")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.series_index = ProtoField.new("Series Index", "nyse.amexoptions.topfeed.xdp.v1.3.a.seriesindex", ftypes.UINT32, nil, nil, nil, "The unique ID of the symbol in the Series Index message")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.side = ProtoField.new("Side", "nyse.amexoptions.topfeed.xdp.v1.3.a.side", ftypes.STRING, nil, nil, nil, "Side of the RFQ")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.source_ns = ProtoField.new("Source Ns", "nyse.amexoptions.topfeed.xdp.v1.3.a.sourcens", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the SourceTime.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.source_time_utc = ProtoField.new("Source Time", "nyse.amexoptions.topfeed.xdp.v1.3.a.sourcetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this msg was generated in the order book, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.source_time = ProtoField.new("Source Time", "nyse.amexoptions.topfeed.xdp.v1.3.a.sourcetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this msg was generated in the order book, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.source_time_ns = ProtoField.new("Source Time Ns", "nyse.amexoptions.topfeed.xdp.v1.3.a.sourcetimens", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the SourceTime.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.stream_id = ProtoField.new("Stream Id", "nyse.amexoptions.topfeed.xdp.v1.3.a.streamid", ftypes.UINT16, nil, nil, nil, "Identifies Stream on which this symbol will be updated")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.strike_price = ProtoField.new("Strike Price", "nyse.amexoptions.topfeed.xdp.v1.3.a.strikeprice", ftypes.STRING, nil, nil, nil, "Strike price. ASCII 0-9 with optional decimal point. EG: 51.75, 123")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.symbol_seq_num = ProtoField.new("Symbol Seq Num", "nyse.amexoptions.topfeed.xdp.v1.3.a.symbolseqnum", ftypes.UINT32, nil, nil, nil, "Sequence number of messages for the outright options symbol.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.system_id = ProtoField.new("System Id", "nyse.amexoptions.topfeed.xdp.v1.3.a.systemid", ftypes.UINT8, nil, nil, nil, "ID of the Originating System")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.total_imbalance_qty = ProtoField.new("Total Imbalance Qty", "nyse.amexoptions.topfeed.xdp.v1.3.a.totalimbalanceqty", ftypes.UINT16, nil, nil, nil, "Total imbalance quantity at the indicative opening price.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.total_volume = ProtoField.new("Total Volume", "nyse.amexoptions.topfeed.xdp.v1.3.a.totalvolume", ftypes.UINT32, nil, nil, nil, "Exchange cumulative volume for the symbol throughout the day.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.trade_cond_1 = ProtoField.new("Trade Cond 1", "nyse.amexoptions.topfeed.xdp.v1.3.a.tradecond1", ftypes.STRING, nil, nil, nil, "TradeCond1 value")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.trade_cond_2 = ProtoField.new("Trade Cond 2", "nyse.amexoptions.topfeed.xdp.v1.3.a.tradecond2", ftypes.STRING, nil, nil, nil, "Complex indicator")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.trade_id = ProtoField.new("Trade Id", "nyse.amexoptions.topfeed.xdp.v1.3.a.tradeid", ftypes.UINT32, nil, nil, nil, "Unique Trade execution ID.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.underlying_index = ProtoField.new("Underlying Index", "nyse.amexoptions.topfeed.xdp.v1.3.a.underlyingindex", ftypes.UINT32, nil, nil, nil, "The unique ID of the symbol in the Series Index message")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.underlying_seq_num = ProtoField.new("Underlying Seq Num", "nyse.amexoptions.topfeed.xdp.v1.3.a.underlyingseqnum", ftypes.UINT32, nil, nil, nil, "Sequence number of messages for the underlying symbol.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "nyse.amexoptions.topfeed.xdp.v1.3.a.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Full symbol in NYSE Symbology.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.volume_2 = ProtoField.new("Volume 2", "nyse.amexoptions.topfeed.xdp.v1.3.a.volume2", ftypes.UINT16, nil, nil, nil, "Total quantity")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.volume_4 = ProtoField.new("Volume 4", "nyse.amexoptions.topfeed.xdp.v1.3.a.volume4", ftypes.UINT32, nil, nil, nil, "Volume of the trade in number of contracts")

-- Nyse AmexOptions TopFeed Xdp 1.3.a Framing
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.message = ProtoField.new("Message", "nyse.amexoptions.topfeed.xdp.v1.3.a.message", ftypes.STRING)
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.message_header = ProtoField.new("Message Header", "nyse.amexoptions.topfeed.xdp.v1.3.a.messageheader", ftypes.STRING)
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.packet = ProtoField.new("Packet", "nyse.amexoptions.topfeed.xdp.v1.3.a.packet", ftypes.STRING, nil, nil, nil, "Xdp Udp Packet")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.packet_header = ProtoField.new("Packet Header", "nyse.amexoptions.topfeed.xdp.v1.3.a.packetheader", ftypes.STRING)

-- Nyse AmexOptions TopFeed 1.3.a Application Messages
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.outright_bold_rfq_message = ProtoField.new("Outright Bold Rfq Message", "nyse.amexoptions.topfeed.xdp.v1.3.a.outrightboldrfqmessage", ftypes.STRING, nil, nil, nil, "The Outright BOLD RFQ (Request for Quote) message notifies clients of a special exposure order (a BOLD order) available for execution on a first-come first-served basis.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.outright_crossing_rfq_message = ProtoField.new("Outright Crossing Rfq Message", "nyse.amexoptions.topfeed.xdp.v1.3.a.outrightcrossingrfqmessage", ftypes.STRING, nil, nil, nil, "The Outright Crossing RFQ (Request for Quote) message is sent out in the event of an auction on an outright order.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.outright_imbalance_message = ProtoField.new("Outright Imbalance Message", "nyse.amexoptions.topfeed.xdp.v1.3.a.outrightimbalancemessage", ftypes.STRING, nil, nil, nil, "The Outright Imbalance message is sent during the Pre-opening phase or a symbol Halt to provide indicative opening price and net imbalance of all orders at that price which are orders eligible for next Auction.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.outright_quote_message = ProtoField.new("Outright Quote Message", "nyse.amexoptions.topfeed.xdp.v1.3.a.outrightquotemessage", ftypes.STRING, nil, nil, nil, "The Outright Quote message provides the price and aggregated volume for the best bid and best offer. Volumes aggregate quote and order interest. The message also indicates aggregated Customer volumes within the overall volumes.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.outright_series_status_message = ProtoField.new("Outright Series Status Message", "nyse.amexoptions.topfeed.xdp.v1.3.a.outrightseriesstatusmessage", ftypes.STRING, nil, nil, nil, "The Series Status message is used to inform the subscribers of changes in symbol status of an outright symbol.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.outright_summary_message = ProtoField.new("Outright Summary Message", "nyse.amexoptions.topfeed.xdp.v1.3.a.outrightsummarymessage", ftypes.STRING, nil, nil, nil, "The Outright summary message provides trading highlights of the day. It is sent out once at the end of the trading day as soon as a symbol closes.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.outright_trade_cancel_message = ProtoField.new("Outright Trade Cancel Message", "nyse.amexoptions.topfeed.xdp.v1.3.a.outrighttradecancelmessage", ftypes.STRING, nil, nil, nil, "The Trade Cancel message is used to cancel or bust a trade.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.outright_trade_correction_message = ProtoField.new("Outright Trade Correction Message", "nyse.amexoptions.topfeed.xdp.v1.3.a.outrighttradecorrectionmessage", ftypes.STRING, nil, nil, nil, "The Trade Correction message is used to correct a trade.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.outright_trade_message = ProtoField.new("Outright Trade Message", "nyse.amexoptions.topfeed.xdp.v1.3.a.outrighttrademessage", ftypes.STRING, nil, nil, nil, "The Outright Trade message is used to publish all Last Sales for outright symbols.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.refresh_outright_imbalance_message = ProtoField.new("Refresh Outright Imbalance Message", "nyse.amexoptions.topfeed.xdp.v1.3.a.refreshoutrightimbalancemessage", ftypes.STRING, nil, nil, nil, "The Refresh Outright Imbalance message is sent in the event no Outright Imbalance messages are published for the symbol for 2 consecutive minutes during Pre-opening or a symbol Halt.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.refresh_outright_quote_message = ProtoField.new("Refresh Outright Quote Message", "nyse.amexoptions.topfeed.xdp.v1.3.a.refreshoutrightquotemessage", ftypes.STRING, nil, nil, nil, "The Refresh Quote message is sent in the event no quote messages are published for the symbol for 2 consecutive minutes.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.refresh_outright_trade_message = ProtoField.new("Refresh Outright Trade Message", "nyse.amexoptions.topfeed.xdp.v1.3.a.refreshoutrighttrademessage", ftypes.STRING, nil, nil, nil, "The Refresh Outright Trade message is sent in the event no Outright Trade messages are published for the symbol for 2 consecutive minutes.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.sequence_number_reset_message = ProtoField.new("Sequence Number Reset Message", "nyse.amexoptions.topfeed.xdp.v1.3.a.sequencenumberresetmessage", ftypes.STRING, nil, nil, nil, "This message is sent to reset the Message Sequence Number at start of day, or in response to failures.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.series_index_mapping_message = ProtoField.new("Series Index Mapping Message", "nyse.amexoptions.topfeed.xdp.v1.3.a.seriesindexmappingmessage", ftypes.STRING, nil, nil, nil, "On system startup, each multicast channel sends all the symbols on its channel. Underlying Index Mapping messages are published first, followed by all Series Index Mapping messages, and for the Complex feed, Complex Symbol Definitions last of all.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.stream_id_message = ProtoField.new("Stream Id Message", "nyse.amexoptions.topfeed.xdp.v1.3.a.streamidmessage", ftypes.STRING, nil, nil, nil, "In all multicast channels, a Stream ID Message is sent immediately after each packet header to uniquely identify the source or Stream ID of the data in the packet.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.underlying_index_mapping_message = ProtoField.new("Underlying Index Mapping Message", "nyse.amexoptions.topfeed.xdp.v1.3.a.underlyingindexmappingmessage", ftypes.STRING, nil, nil, nil, "On system startup, each multicast channel sends all the symbols on its channel. Underlying Index Mapping messages are published first, followed by all Series Index Mapping messages, and for the Complex feed, Complex Symbol Definitions last of all.")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.underlying_status_message = ProtoField.new("Underlying Status Message", "nyse.amexoptions.topfeed.xdp.v1.3.a.underlyingstatusmessage", ftypes.STRING, nil, nil, nil, "The Underlying Status message is used to inform the subscribers of changes in the status of an Underlying symbol.")

-- Nyse AmexOptions TopFeed Xdp 1.3.a Generated Fields
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.message_index = ProtoField.new("Message Index", "nyse.amexoptions.topfeed.xdp.v1.3.a.messageindex", ftypes.UINT16)
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.timestamp = ProtoField.new("Timestamp", "nyse.amexoptions.topfeed.xdp.v1.3.a.timestamp", ftypes.UINT64)
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.ask_price_calculate = ProtoField.new("Ask Price Calculate", "nyse.amexoptions.topfeed.xdp.v1.3.a.askpricecalculate", ftypes.DOUBLE)
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.bid_price_calculate = ProtoField.new("Bid Price Calculate", "nyse.amexoptions.topfeed.xdp.v1.3.a.bidpricecalculate", ftypes.DOUBLE)
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.high_price_calculate = ProtoField.new("High Price Calculate", "nyse.amexoptions.topfeed.xdp.v1.3.a.highpricecalculate", ftypes.DOUBLE)
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.low_price_calculate = ProtoField.new("Low Price Calculate", "nyse.amexoptions.topfeed.xdp.v1.3.a.lowpricecalculate", ftypes.DOUBLE)
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.price_calculate = ProtoField.new("Price Calculate", "nyse.amexoptions.topfeed.xdp.v1.3.a.pricecalculate", ftypes.DOUBLE)
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.reference_price_calculate = ProtoField.new("Reference Price Calculate", "nyse.amexoptions.topfeed.xdp.v1.3.a.referencepricecalculate", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nyse_amexoptions_topfeed_xdp_v1_3_a.experts.undecoded = ProtoExpert.new("nyse.amexoptions.topfeed.xdp.v1.3.a.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.experts.trailing_bytes = ProtoExpert.new("nyse.amexoptions.topfeed.xdp.v1.3.a.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.experts.message_size_too_small = ProtoExpert.new("nyse.amexoptions.topfeed.xdp.v1.3.a.messagesizetoosmall", "Message Size too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.experts.uncounted = ProtoExpert.new("nyse.amexoptions.topfeed.xdp.v1.3.a.uncounted", "Bytes remain past the entries the count states", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Nyse AmexOptions TopFeed Xdp 1.3.a Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp_format = 3

-- Ask Price Calculate format (true = decimal-scaled, false = raw mantissa)
nyse_amexoptions_topfeed_xdp_v1_3_a.format_decimals = true


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nyse AmexOptions TopFeed Xdp 1.3.a Element Dissection Options
show.records = true
show.structs = true
show.headers = true
show.application_messages = true
show.padding = false
show.indexes = true

-- Register Nyse AmexOptions TopFeed Xdp 1.3.a Show Options
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.resolve_records = Pref.bool("Series Index Mapping Message", show.records, "Cache records and resolve cross-packet lookups")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs_changed()

  -- Check if preferences have changed
  if show.records ~= omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.resolve_records then
    show.records = omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.resolve_records
  end
  if show.application_messages ~= omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.show_application_messages then
    show.application_messages = omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.show_application_messages
  end
  if show.headers ~= omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.show_headers then
    show.headers = omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.show_headers
  end
  if show.padding ~= omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.show_padding then
    show.padding = omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.show_padding
  end
  if show.structs ~= omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.show_structs then
    show.structs = omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.show_structs
  end
  if show.indexes ~= omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.show_indexes then
    show.indexes = omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.show_indexes
  end
  if nyse_amexoptions_topfeed_xdp_v1_3_a.format_decimals ~= omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.format_decimals then
    nyse_amexoptions_topfeed_xdp_v1_3_a.format_decimals = omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.format_decimals
  end
  if nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp_format ~= omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.timestamp_format then
    nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp_format = omi_nyse_amexoptions_topfeed_xdp_v1_3_a.prefs.timestamp_format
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
nyse_amexoptions_topfeed_xdp_v1_3_a.conversation = {}
nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.data = function(packet)
  local key = nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.key(packet)
  local data = nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.flows[key]
  if data == nil then
    data = { source_time = { last = nil, frames = {} }, series_index_mapping_message = {} }
    nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.current = nil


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
-- Nyse AmexOptions TopFeed Xdp 1.3.a Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Ask Customer Volume: *Total quantity of customer orders at the Ask price.

nyse_amexoptions_topfeed_xdp_v1_3_a.ask_customer_volume = {}

-- Size: Ask Customer Volume
nyse_amexoptions_topfeed_xdp_v1_3_a.ask_customer_volume.size = 2

-- Parse: Ask Customer Volume
nyse_amexoptions_topfeed_xdp_v1_3_a.ask_customer_volume.parse = TvbRange.le_uint

-- Display: Ask Customer Volume
nyse_amexoptions_topfeed_xdp_v1_3_a.ask_customer_volume.display = function(value)
  return "Ask Customer Volume: "..value
end

-- Dissect: Ask Customer Volume
nyse_amexoptions_topfeed_xdp_v1_3_a.ask_customer_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.ask_customer_volume.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.ask_customer_volume.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.ask_customer_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.ask_customer_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Price: Best Ask price. To be used with the Price Scale Code from the Outright Index Mapping
-- message.

nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price = {}

-- Size: Ask Price
nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price.size = 4

-- Parse: Ask Price
nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price.parse = TvbRange.le_int

-- Display: Ask Price
nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price.display = function(value)
  return "Ask Price: "..value
end

-- Dissect: Ask Price
nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.ask_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Volume: Total quantity available at the above Ask price.

nyse_amexoptions_topfeed_xdp_v1_3_a.ask_volume = {}

-- Size: Ask Volume
nyse_amexoptions_topfeed_xdp_v1_3_a.ask_volume.size = 2

-- Parse: Ask Volume
nyse_amexoptions_topfeed_xdp_v1_3_a.ask_volume.parse = TvbRange.le_uint

-- Display: Ask Volume
nyse_amexoptions_topfeed_xdp_v1_3_a.ask_volume.display = function(value)
  return "Ask Volume: "..value
end

-- Dissect: Ask Volume
nyse_amexoptions_topfeed_xdp_v1_3_a.ask_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.ask_volume.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.ask_volume.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.ask_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.ask_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Type: AuctionType value

nyse_amexoptions_topfeed_xdp_v1_3_a.auction_type = {}

-- Size: Auction Type
nyse_amexoptions_topfeed_xdp_v1_3_a.auction_type.size = 1

-- Display: Auction Type
nyse_amexoptions_topfeed_xdp_v1_3_a.auction_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Auction Type: No Value"
  end

  if value == "O" then
    return "Auction Type: Opening (O)"
  end
  if value == "H" then
    return "Auction Type: Halt (H)"
  end

  return "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
nyse_amexoptions_topfeed_xdp_v1_3_a.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.auction_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.auction_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Customer Volume: *Total quantity of customer orders at the Bid price.

nyse_amexoptions_topfeed_xdp_v1_3_a.bid_customer_volume = {}

-- Size: Bid Customer Volume
nyse_amexoptions_topfeed_xdp_v1_3_a.bid_customer_volume.size = 2

-- Parse: Bid Customer Volume
nyse_amexoptions_topfeed_xdp_v1_3_a.bid_customer_volume.parse = TvbRange.le_uint

-- Display: Bid Customer Volume
nyse_amexoptions_topfeed_xdp_v1_3_a.bid_customer_volume.display = function(value)
  return "Bid Customer Volume: "..value
end

-- Dissect: Bid Customer Volume
nyse_amexoptions_topfeed_xdp_v1_3_a.bid_customer_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.bid_customer_volume.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.bid_customer_volume.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.bid_customer_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.bid_customer_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Price: Best Bid price. To be used with the Price Scale Code from the Outright Index Mapping
-- message.

nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price = {}

-- Size: Bid Price
nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price.size = 4

-- Parse: Bid Price
nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price.parse = TvbRange.le_int

-- Display: Bid Price
nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Dissect: Bid Price
nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.bid_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Volume: Total quantity available at the above Bid price.

nyse_amexoptions_topfeed_xdp_v1_3_a.bid_volume = {}

-- Size: Bid Volume
nyse_amexoptions_topfeed_xdp_v1_3_a.bid_volume.size = 2

-- Parse: Bid Volume
nyse_amexoptions_topfeed_xdp_v1_3_a.bid_volume.parse = TvbRange.le_uint

-- Display: Bid Volume
nyse_amexoptions_topfeed_xdp_v1_3_a.bid_volume.display = function(value)
  return "Bid Volume: "..value
end

-- Dissect: Bid Volume
nyse_amexoptions_topfeed_xdp_v1_3_a.bid_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.bid_volume.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.bid_volume.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.bid_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.bid_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Capacity: Customer or Firm capacity specified with the order.

nyse_amexoptions_topfeed_xdp_v1_3_a.capacity = {}

-- Size: Capacity
nyse_amexoptions_topfeed_xdp_v1_3_a.capacity.size = 1

-- Display: Capacity
nyse_amexoptions_topfeed_xdp_v1_3_a.capacity.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Capacity: No Value"
  end

  if value == " " then
    return "Capacity: Not Specified (<whitespace>)"
  end
  if value == "0" then
    return "Capacity: Customer (0)"
  end
  if value == "1" then
    return "Capacity: Firm (1)"
  end
  if value == "2" then
    return "Capacity: Broker Dealer (2)"
  end
  if value == "3" then
    return "Capacity: Market Maker (3)"
  end
  if value == "8" then
    return "Capacity: Professional Customer (8)"
  end

  return "Capacity: Unknown("..value..")"
end

-- Dissect: Capacity
nyse_amexoptions_topfeed_xdp_v1_3_a.capacity.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.capacity.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.capacity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Channel Id: Multicast channel ID of the symbols being provided.

nyse_amexoptions_topfeed_xdp_v1_3_a.channel_id = {}

-- Size: Channel Id
nyse_amexoptions_topfeed_xdp_v1_3_a.channel_id.size = 1

-- Parse: Channel Id
nyse_amexoptions_topfeed_xdp_v1_3_a.channel_id.parse = TvbRange.uint

-- Display: Channel Id
nyse_amexoptions_topfeed_xdp_v1_3_a.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
nyse_amexoptions_topfeed_xdp_v1_3_a.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.channel_id.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.channel_id.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.channel_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Close: Exchange Closing price of the symbol for the day. Use the Price Scale Code from the symbol
-- index mapping message.

nyse_amexoptions_topfeed_xdp_v1_3_a.close = {}

-- Size: Close
nyse_amexoptions_topfeed_xdp_v1_3_a.close.size = 4

-- Parse: Close
nyse_amexoptions_topfeed_xdp_v1_3_a.close.parse = TvbRange.le_int

-- Display: Close
nyse_amexoptions_topfeed_xdp_v1_3_a.close.display = function(value)
  return "Close: "..value
end

-- Dissect: Close
nyse_amexoptions_topfeed_xdp_v1_3_a.close.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.close.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.close.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.close, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contract Multiplier: Contract quantity

nyse_amexoptions_topfeed_xdp_v1_3_a.contract_multiplier = {}

-- Size: Contract Multiplier
nyse_amexoptions_topfeed_xdp_v1_3_a.contract_multiplier.size = 2

-- Parse: Contract Multiplier
nyse_amexoptions_topfeed_xdp_v1_3_a.contract_multiplier.parse = TvbRange.le_uint

-- Display: Contract Multiplier
nyse_amexoptions_topfeed_xdp_v1_3_a.contract_multiplier.display = function(value)
  return "Contract Multiplier: "..value
end

-- Dissect: Contract Multiplier
nyse_amexoptions_topfeed_xdp_v1_3_a.contract_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.contract_multiplier.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.contract_multiplier.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.contract_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.contract_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contracts: The quantity of the order

nyse_amexoptions_topfeed_xdp_v1_3_a.contracts = {}

-- Size: Contracts
nyse_amexoptions_topfeed_xdp_v1_3_a.contracts.size = 2

-- Parse: Contracts
nyse_amexoptions_topfeed_xdp_v1_3_a.contracts.parse = TvbRange.le_uint

-- Display: Contracts
nyse_amexoptions_topfeed_xdp_v1_3_a.contracts.display = function(value)
  return "Contracts: "..value
end

-- Dissect: Contracts
nyse_amexoptions_topfeed_xdp_v1_3_a.contracts.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.contracts.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.contracts.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.contracts, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delivery Flag: A flag that indicates whether this is an original, retransmitted, or ‘replayed’
-- message.

nyse_amexoptions_topfeed_xdp_v1_3_a.delivery_flag = {}

-- Size: Delivery Flag
nyse_amexoptions_topfeed_xdp_v1_3_a.delivery_flag.size = 1

-- Parse: Delivery Flag
nyse_amexoptions_topfeed_xdp_v1_3_a.delivery_flag.parse = TvbRange.uint

-- Display: Delivery Flag
nyse_amexoptions_topfeed_xdp_v1_3_a.delivery_flag.labels = {
  [1] = "Delivery Flag: Heartbeat (1)",
  [2] = "Delivery Flag: Contains Original And Refresh Msgs (2)",
  [3] = "Delivery Flag: Contains Only Refresh Messages (3)",
  [10] = "Delivery Flag: XDP Failover (10)",
  [11] = "Delivery Flag: Contains Only Original Messages (11)",
  [12] = "Delivery Flag: Sequence Number Reset Message (12)",
}

nyse_amexoptions_topfeed_xdp_v1_3_a.delivery_flag.display = function(value)
  return nyse_amexoptions_topfeed_xdp_v1_3_a.delivery_flag.labels[value] or "Delivery Flag: Unknown("..value..")"
end

-- Dissect: Delivery Flag
nyse_amexoptions_topfeed_xdp_v1_3_a.delivery_flag.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.delivery_flag.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.delivery_flag.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.delivery_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.delivery_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exchange Code: Exchanges where it is listed

nyse_amexoptions_topfeed_xdp_v1_3_a.exchange_code = {}

-- Size: Exchange Code
nyse_amexoptions_topfeed_xdp_v1_3_a.exchange_code.size = 1

-- Display: Exchange Code
nyse_amexoptions_topfeed_xdp_v1_3_a.exchange_code.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Exchange Code: No Value"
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
  if value == "A" then
    return "Exchange Code: Nyse Mkt (A)"
  end
  if value == "1" then
    return "Exchange Code: Global Otc (1)"
  end
  if value == "2" then
    return "Exchange Code: Arca Local Non Tape B Index (2)"
  end

  return "Exchange Code: Unknown("..value..")"
end

-- Dissect: Exchange Code
nyse_amexoptions_topfeed_xdp_v1_3_a.exchange_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.exchange_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.exchange_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.exchange_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Group Id: Used by Market Makers. Predefined group of series within a given underlying symbol.

nyse_amexoptions_topfeed_xdp_v1_3_a.group_id = {}

-- Size: Group Id
nyse_amexoptions_topfeed_xdp_v1_3_a.group_id.size = 4

-- Parse: Group Id
nyse_amexoptions_topfeed_xdp_v1_3_a.group_id.parse = TvbRange.le_uint

-- Display: Group Id
nyse_amexoptions_topfeed_xdp_v1_3_a.group_id.display = function(value)
  return "Group Id: "..value
end

-- Dissect: Group Id
nyse_amexoptions_topfeed_xdp_v1_3_a.group_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.group_id.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.group_id.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Halt Condition: Not applicable

nyse_amexoptions_topfeed_xdp_v1_3_a.halt_condition = {}

-- Size: Halt Condition
nyse_amexoptions_topfeed_xdp_v1_3_a.halt_condition.size = 1

-- Display: Halt Condition
nyse_amexoptions_topfeed_xdp_v1_3_a.halt_condition.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Halt Condition: No Value"
  end

  return "Halt Condition: "..value
end

-- Dissect: Halt Condition
nyse_amexoptions_topfeed_xdp_v1_3_a.halt_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.halt_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.halt_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.halt_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Price: Exchange high price of the symbol for the day. Use the Price Scale Code from the
-- symbol index mapping message.

nyse_amexoptions_topfeed_xdp_v1_3_a.high_price = {}

-- Size: High Price
nyse_amexoptions_topfeed_xdp_v1_3_a.high_price.size = 4

-- Parse: High Price
nyse_amexoptions_topfeed_xdp_v1_3_a.high_price.parse = TvbRange.le_int

-- Display: High Price
nyse_amexoptions_topfeed_xdp_v1_3_a.high_price.display = function(value)
  return "High Price: "..value
end

-- Dissect: High Price
nyse_amexoptions_topfeed_xdp_v1_3_a.high_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.high_price.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.high_price.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.high_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Imbalance Side: Side of the imbalance Buy/sell.

nyse_amexoptions_topfeed_xdp_v1_3_a.imbalance_side = {}

-- Size: Imbalance Side
nyse_amexoptions_topfeed_xdp_v1_3_a.imbalance_side.size = 1

-- Display: Imbalance Side
nyse_amexoptions_topfeed_xdp_v1_3_a.imbalance_side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Imbalance Side: No Value"
  end

  if value == "B" then
    return "Imbalance Side: Buy (B)"
  end
  if value == "S" then
    return "Imbalance Side: Sell (S)"
  end
  if value == " " then
    return "Imbalance Side: No Imbalance (<whitespace>)"
  end

  return "Imbalance Side: Unknown("..value..")"
end

-- Dissect: Imbalance Side
nyse_amexoptions_topfeed_xdp_v1_3_a.imbalance_side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.imbalance_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.imbalance_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.imbalance_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Price: Exchange Low price of the symbol for the day. Use the Price Scale Code from the symbol
-- index mapping message.

nyse_amexoptions_topfeed_xdp_v1_3_a.low_price = {}

-- Size: Low Price
nyse_amexoptions_topfeed_xdp_v1_3_a.low_price.size = 4

-- Parse: Low Price
nyse_amexoptions_topfeed_xdp_v1_3_a.low_price.parse = TvbRange.le_int

-- Display: Low Price
nyse_amexoptions_topfeed_xdp_v1_3_a.low_price.display = function(value)
  return "Low Price: "..value
end

-- Dissect: Low Price
nyse_amexoptions_topfeed_xdp_v1_3_a.low_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.low_price.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.low_price.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.low_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Id: Identifies originating market

nyse_amexoptions_topfeed_xdp_v1_3_a.market_id = {}

-- Size: Market Id
nyse_amexoptions_topfeed_xdp_v1_3_a.market_id.size = 2

-- Parse: Market Id
nyse_amexoptions_topfeed_xdp_v1_3_a.market_id.parse = TvbRange.le_uint

-- Display: Market Id
nyse_amexoptions_topfeed_xdp_v1_3_a.market_id.labels = {
  [1] = "Market Id: Nyse Cash (1)",
  [2] = "Market Id: Europe Cash (2)",
  [3] = "Market Id: Nyse Arca Cash (3)",
  [4] = "Market Id: Nyse Arca Options (4)",
  [5] = "Market Id: Nyse Arca Bonds (5)",
  [6] = "Market Id: Arca Edge (6)",
  [7] = "Market Id: Liffe (7)",
  [8] = "Market Id: Nyse American Options (8)",
  [9] = "Market Id: Nyse Mkt Cash (9)",
}

nyse_amexoptions_topfeed_xdp_v1_3_a.market_id.display = function(value)
  return nyse_amexoptions_topfeed_xdp_v1_3_a.market_id.labels[value] or "Market Id: Unknown("..value..")"
end

-- Dissect: Market Id
nyse_amexoptions_topfeed_xdp_v1_3_a.market_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.market_id.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.market_id.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.market_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.market_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Imbalance Qty: Total market order imbalance at the indicative opening price.

nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_qty = {}

-- Size: Market Imbalance Qty
nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_qty.size = 2

-- Parse: Market Imbalance Qty
nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_qty.parse = TvbRange.le_uint

-- Display: Market Imbalance Qty
nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_qty.display = function(value)
  return "Market Imbalance Qty: "..value
end

-- Dissect: Market Imbalance Qty
nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_qty.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_qty.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.market_imbalance_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Imbalance Side: Side of the market imbalance Buy/sell.

nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_side = {}

-- Size: Market Imbalance Side
nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_side.size = 1

-- Display: Market Imbalance Side
nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Market Imbalance Side: No Value"
  end

  if value == "B" then
    return "Market Imbalance Side: Buy (B)"
  end
  if value == "S" then
    return "Market Imbalance Side: Sell (S)"
  end
  if value == " " then
    return "Market Imbalance Side: No Imbalance (<whitespace>)"
  end

  return "Market Imbalance Side: Unknown("..value..")"
end

-- Dissect: Market Imbalance Side
nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.market_imbalance_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maturity Date: YY MM DD

nyse_amexoptions_topfeed_xdp_v1_3_a.maturity_date = {}

-- Size: Maturity Date
nyse_amexoptions_topfeed_xdp_v1_3_a.maturity_date.size = 6

-- Display: Maturity Date
nyse_amexoptions_topfeed_xdp_v1_3_a.maturity_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Maturity Date: No Value"
  end

  return "Maturity Date: "..value
end

-- Dissect: Maturity Date
nyse_amexoptions_topfeed_xdp_v1_3_a.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.maturity_date.size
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

  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.maturity_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Count: The number of messages in this packet

nyse_amexoptions_topfeed_xdp_v1_3_a.message_count = {}

-- Size: Message Count
nyse_amexoptions_topfeed_xdp_v1_3_a.message_count.size = 1

-- Parse: Message Count
nyse_amexoptions_topfeed_xdp_v1_3_a.message_count.parse = TvbRange.uint

-- Display: Message Count
nyse_amexoptions_topfeed_xdp_v1_3_a.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nyse_amexoptions_topfeed_xdp_v1_3_a.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.message_count.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.message_count.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Size: Size of the message body in bytes including this field.

nyse_amexoptions_topfeed_xdp_v1_3_a.message_size = {}

-- Size: Message Size
nyse_amexoptions_topfeed_xdp_v1_3_a.message_size.size = 2

-- Parse: Message Size
nyse_amexoptions_topfeed_xdp_v1_3_a.message_size.parse = TvbRange.le_uint

-- Display: Message Size
nyse_amexoptions_topfeed_xdp_v1_3_a.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
nyse_amexoptions_topfeed_xdp_v1_3_a.message_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.message_size.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.message_size.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.message_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: The type of this message

nyse_amexoptions_topfeed_xdp_v1_3_a.message_type = {}

-- Size: Message Type
nyse_amexoptions_topfeed_xdp_v1_3_a.message_type.size = 2

-- Parse: Message Type
nyse_amexoptions_topfeed_xdp_v1_3_a.message_type.parse = TvbRange.le_uint

-- Display: Message Type
nyse_amexoptions_topfeed_xdp_v1_3_a.message_type.labels = {
  [401] = "Message Type: Outright Quote Message (401)",
  [407] = "Message Type: Outright Trade Message (407)",
  [409] = "Message Type: Outright Trade Cancel Message (409)",
  [411] = "Message Type: Outright Trade Correction Message (411)",
  [413] = "Message Type: Outright Imbalance Message (413)",
  [415] = "Message Type: Outright Crossing Rfq Message (415)",
  [471] = "Message Type: Outright Bold Rfq Message (471)",
  [417] = "Message Type: Outright Summary Message (417)",
  [419] = "Message Type: Underlying Status Message (419)",
  [421] = "Message Type: Outright Series Status Message (421)",
  [501] = "Message Type: Refresh Outright Quote Message (501)",
  [507] = "Message Type: Refresh Outright Trade Message (507)",
  [509] = "Message Type: Refresh Outright Imbalance Message (509)",
  [435] = "Message Type: Underlying Index Mapping Message (435)",
  [437] = "Message Type: Series Index Mapping Message (437)",
  [455] = "Message Type: Stream Id Message (455)",
  [1] = "Message Type: Sequence Number Reset Message (1)",
}

nyse_amexoptions_topfeed_xdp_v1_3_a.message_type.display = function(value)
  return nyse_amexoptions_topfeed_xdp_v1_3_a.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nyse_amexoptions_topfeed_xdp_v1_3_a.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.message_type.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.message_type.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nanoseconds: The nanosecond offset from the Send Time

nyse_amexoptions_topfeed_xdp_v1_3_a.nanoseconds = {}

-- Size: Nanoseconds
nyse_amexoptions_topfeed_xdp_v1_3_a.nanoseconds.size = 4

-- Parse: Nanoseconds
nyse_amexoptions_topfeed_xdp_v1_3_a.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
nyse_amexoptions_topfeed_xdp_v1_3_a.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
nyse_amexoptions_topfeed_xdp_v1_3_a.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.nanoseconds.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.nanoseconds.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open: Exchange Opening price of the symbol for the day. Use the Price Scale Code from the symbol
-- index mapping message.

nyse_amexoptions_topfeed_xdp_v1_3_a.open = {}

-- Size: Open
nyse_amexoptions_topfeed_xdp_v1_3_a.open.size = 4

-- Parse: Open
nyse_amexoptions_topfeed_xdp_v1_3_a.open.parse = TvbRange.le_int

-- Display: Open
nyse_amexoptions_topfeed_xdp_v1_3_a.open.display = function(value)
  return "Open: "..value
end

-- Dissect: Open
nyse_amexoptions_topfeed_xdp_v1_3_a.open.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.open.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.open.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.open.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.open, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Option Symbol Root: OCC root of option symbol

nyse_amexoptions_topfeed_xdp_v1_3_a.option_symbol_root = {}

-- Size: Option Symbol Root
nyse_amexoptions_topfeed_xdp_v1_3_a.option_symbol_root.size = 5

-- Display: Option Symbol Root
nyse_amexoptions_topfeed_xdp_v1_3_a.option_symbol_root.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Option Symbol Root: No Value"
  end

  return "Option Symbol Root: "..value
end

-- Dissect: Option Symbol Root
nyse_amexoptions_topfeed_xdp_v1_3_a.option_symbol_root.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.option_symbol_root.size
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

  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.option_symbol_root.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.option_symbol_root, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Trade Id: Original TradeID of the trade.

nyse_amexoptions_topfeed_xdp_v1_3_a.original_trade_id = {}

-- Size: Original Trade Id
nyse_amexoptions_topfeed_xdp_v1_3_a.original_trade_id.size = 4

-- Parse: Original Trade Id
nyse_amexoptions_topfeed_xdp_v1_3_a.original_trade_id.parse = TvbRange.le_uint

-- Display: Original Trade Id
nyse_amexoptions_topfeed_xdp_v1_3_a.original_trade_id.display = function(value)
  return "Original Trade Id: "..value
end

-- Dissect: Original Trade Id
nyse_amexoptions_topfeed_xdp_v1_3_a.original_trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.original_trade_id.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.original_trade_id.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.original_trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.original_trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Size: The size of the packet in bytes, including this 16 byte packet header

nyse_amexoptions_topfeed_xdp_v1_3_a.packet_size = {}

-- Size: Packet Size
nyse_amexoptions_topfeed_xdp_v1_3_a.packet_size.size = 2

-- Parse: Packet Size
nyse_amexoptions_topfeed_xdp_v1_3_a.packet_size.parse = TvbRange.le_uint

-- Display: Packet Size
nyse_amexoptions_topfeed_xdp_v1_3_a.packet_size.display = function(value)
  return "Packet Size: "..value
end

-- Dissect: Packet Size
nyse_amexoptions_topfeed_xdp_v1_3_a.packet_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.packet_size.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.packet_size.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.packet_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.packet_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Paired Qty: Paired off quantity at the indicative opening price

nyse_amexoptions_topfeed_xdp_v1_3_a.paired_qty = {}

-- Size: Paired Qty
nyse_amexoptions_topfeed_xdp_v1_3_a.paired_qty.size = 2

-- Parse: Paired Qty
nyse_amexoptions_topfeed_xdp_v1_3_a.paired_qty.parse = TvbRange.le_uint

-- Display: Paired Qty
nyse_amexoptions_topfeed_xdp_v1_3_a.paired_qty.display = function(value)
  return "Paired Qty: "..value
end

-- Dissect: Paired Qty
nyse_amexoptions_topfeed_xdp_v1_3_a.paired_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.paired_qty.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.paired_qty.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.paired_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.paired_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participant: OCC code for the Clearing firm specified with the order.

nyse_amexoptions_topfeed_xdp_v1_3_a.participant = {}

-- Size: Participant
nyse_amexoptions_topfeed_xdp_v1_3_a.participant.size = 4

-- Display: Participant
nyse_amexoptions_topfeed_xdp_v1_3_a.participant.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Participant: No Value"
  end

  return "Participant: "..value
end

-- Dissect: Participant
nyse_amexoptions_topfeed_xdp_v1_3_a.participant.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.participant.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.participant.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Participant: No Value"
  end

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.participant, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Price of the trade. Use the Price Scale Code from the symbol index mapping message.symbol
-- index mapping message

nyse_amexoptions_topfeed_xdp_v1_3_a.price = {}

-- Size: Price
nyse_amexoptions_topfeed_xdp_v1_3_a.price.size = 4

-- Parse: Price
nyse_amexoptions_topfeed_xdp_v1_3_a.price.parse = TvbRange.le_int

-- Display: Price
nyse_amexoptions_topfeed_xdp_v1_3_a.price.display = function(value)
  return "Price: "..value
end

-- Dissect: Price
nyse_amexoptions_topfeed_xdp_v1_3_a.price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.price.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.price.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Resolution: Price Resolution value

nyse_amexoptions_topfeed_xdp_v1_3_a.price_resolution = {}

-- Size: Price Resolution
nyse_amexoptions_topfeed_xdp_v1_3_a.price_resolution.size = 1

-- Parse: Price Resolution
nyse_amexoptions_topfeed_xdp_v1_3_a.price_resolution.parse = TvbRange.uint

-- Display: Price Resolution
nyse_amexoptions_topfeed_xdp_v1_3_a.price_resolution.labels = {
  [0] = "Price Resolution: All Penny (0)",
  [1] = "Price Resolution: Penny Nickel (1)",
  [5] = "Price Resolution: Nickel Dime (5)",
}

nyse_amexoptions_topfeed_xdp_v1_3_a.price_resolution.display = function(value)
  return nyse_amexoptions_topfeed_xdp_v1_3_a.price_resolution.labels[value] or "Price Resolution: Unknown("..value..")"
end

-- Dissect: Price Resolution
nyse_amexoptions_topfeed_xdp_v1_3_a.price_resolution.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.price_resolution.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.price_resolution.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.price_resolution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.price_resolution, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Scale Code: Price Scale Code for price conversion of the symbol. See Price Formats.

nyse_amexoptions_topfeed_xdp_v1_3_a.price_scale_code = {}

-- Size: Price Scale Code
nyse_amexoptions_topfeed_xdp_v1_3_a.price_scale_code.size = 1

-- Parse: Price Scale Code
nyse_amexoptions_topfeed_xdp_v1_3_a.price_scale_code.parse = TvbRange.uint

-- Display: Price Scale Code
nyse_amexoptions_topfeed_xdp_v1_3_a.price_scale_code.display = function(value)
  return "Price Scale Code: "..value
end

-- Dissect: Price Scale Code
nyse_amexoptions_topfeed_xdp_v1_3_a.price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.price_scale_code.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.price_scale_code.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.price_scale_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Id: The unique ID for this NYSE feed listed in the feed’s client specification.

nyse_amexoptions_topfeed_xdp_v1_3_a.product_id = {}

-- Size: Product Id
nyse_amexoptions_topfeed_xdp_v1_3_a.product_id.size = 1

-- Parse: Product Id
nyse_amexoptions_topfeed_xdp_v1_3_a.product_id.parse = TvbRange.uint

-- Display: Product Id
nyse_amexoptions_topfeed_xdp_v1_3_a.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
nyse_amexoptions_topfeed_xdp_v1_3_a.product_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.product_id.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.product_id.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.product_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Put Or Call

nyse_amexoptions_topfeed_xdp_v1_3_a.put_or_call = {}

-- Size: Put Or Call
nyse_amexoptions_topfeed_xdp_v1_3_a.put_or_call.size = 1

-- Parse: Put Or Call
nyse_amexoptions_topfeed_xdp_v1_3_a.put_or_call.parse = TvbRange.uint

-- Display: Put Or Call
nyse_amexoptions_topfeed_xdp_v1_3_a.put_or_call.labels = {
  [0] = "Put Or Call: Put (0)",
  [1] = "Put Or Call: Call (1)",
}

nyse_amexoptions_topfeed_xdp_v1_3_a.put_or_call.display = function(value)
  return nyse_amexoptions_topfeed_xdp_v1_3_a.put_or_call.labels[value] or "Put Or Call: Unknown("..value..")"
end

-- Dissect: Put Or Call
nyse_amexoptions_topfeed_xdp_v1_3_a.put_or_call.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.put_or_call.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.put_or_call.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.put_or_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.put_or_call, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Condition: Quote condition values: 1-5

nyse_amexoptions_topfeed_xdp_v1_3_a.quote_condition = {}

-- Size: Quote Condition
nyse_amexoptions_topfeed_xdp_v1_3_a.quote_condition.size = 1

-- Display: Quote Condition
nyse_amexoptions_topfeed_xdp_v1_3_a.quote_condition.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Quote Condition: No Value"
  end

  if value == "1" then
    return "Quote Condition: Regular Trading (1)"
  end
  if value == "2" then
    return "Quote Condition: Rotation (2)"
  end
  if value == "3" then
    return "Quote Condition: Trading Halted (3)"
  end
  if value == "4" then
    return "Quote Condition: Pre Open (4)"
  end
  if value == "5" then
    return "Quote Condition: Rotation Legal Width Quote Pending (5)"
  end

  return "Quote Condition: Unknown("..value..")"
end

-- Dissect: Quote Condition
nyse_amexoptions_topfeed_xdp_v1_3_a.quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.quote_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.quote_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Price: Indicative opening price.

nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price = {}

-- Size: Reference Price
nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price.size = 4

-- Parse: Reference Price
nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price.parse = TvbRange.le_int

-- Display: Reference Price
nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Dissect: Reference Price
nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.reference_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: Filler

nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_1 = {}

-- Size: Reserved 1
nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_1.size = 1

-- Parse: Reserved 1
nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_1.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_1.parse(range):tohex(false, " ")
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 2: Filler

nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2 = {}

-- Size: Reserved 2
nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.size = 2

-- Parse: Reserved 2
nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.parse(range):tohex(false, " ")
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 3: Filler

nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_3 = {}

-- Size: Reserved 3
nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_3.size = 3

-- Parse: Reserved 3
nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_3.parse = TvbRange.bytes

-- Display: Reserved 3
nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_3.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_3.parse(range):tohex(false, " ")
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.reserved_3, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved A 1: Filler

nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_a_1 = {}

-- Size: Reserved A 1
nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_a_1.size = 1

-- Parse: Reserved A 1
nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_a_1.parse = TvbRange.bytes

-- Display: Reserved A 1
nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_a_1.display = function(value)
  return "Reserved A 1: "..value
end

-- Dissect: Reserved A 1
nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_a_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_a_1.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_a_1.parse(range):tohex(false, " ")
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_a_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.reserved_a_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved B 1: Filler

nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_b_1 = {}

-- Size: Reserved B 1
nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_b_1.size = 1

-- Parse: Reserved B 1
nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_b_1.parse = TvbRange.bytes

-- Display: Reserved B 1
nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_b_1.display = function(value)
  return "Reserved B 1: "..value
end

-- Dissect: Reserved B 1
nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_b_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_b_1.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_b_1.parse(range):tohex(false, " ")
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_b_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.reserved_b_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seconds: The time when this packet was published to the multicast channel, in seconds since Jan
-- 1, 1970 00:00:00 UTC.

nyse_amexoptions_topfeed_xdp_v1_3_a.seconds = {}

-- Size: Seconds
nyse_amexoptions_topfeed_xdp_v1_3_a.seconds.size = 4

-- Parse: Seconds
nyse_amexoptions_topfeed_xdp_v1_3_a.seconds.parse = TvbRange.le_uint

-- Dissect: Seconds
nyse_amexoptions_topfeed_xdp_v1_3_a.seconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.seconds.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.seconds
  if nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp_format == 3 then field = omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Status: Security status value

nyse_amexoptions_topfeed_xdp_v1_3_a.security_status = {}

-- Size: Security Status
nyse_amexoptions_topfeed_xdp_v1_3_a.security_status.size = 1

-- Display: Security Status
nyse_amexoptions_topfeed_xdp_v1_3_a.security_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Status: No Value"
  end

  if value == "L" then
    return "Security Status: Light Up A Dark Series (L)"
  end
  if value == "N" then
    return "Security Status: Open A Dark Series (N)"
  end
  if value == "O" then
    return "Security Status: Open (O)"
  end
  if value == "X" then
    return "Security Status: Close (X)"
  end
  if value == "S" then
    return "Security Status: Halt (S)"
  end
  if value == "U" then
    return "Security Status: Unhalt (U)"
  end
  if value == "T" then
    return "Security Status: Unhalt A Dark Series (T)"
  end
  if value == "Q" then
    return "Security Status: End Of Rfq Auction (Q)"
  end

  return "Security Status: Unknown("..value..")"
end

-- Dissect: Security Status
nyse_amexoptions_topfeed_xdp_v1_3_a.security_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.security_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.security_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Type: Type of Security

nyse_amexoptions_topfeed_xdp_v1_3_a.security_type = {}

-- Size: Security Type
nyse_amexoptions_topfeed_xdp_v1_3_a.security_type.size = 1

-- Display: Security Type
nyse_amexoptions_topfeed_xdp_v1_3_a.security_type.display = function(value)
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
    return "Security Type: American Depository Shares (H)"
  end
  if value == "I" then
    return "Security Type: Units (I)"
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
  if value == "X" then
    return "Security Type: Index (X)"
  end

  return "Security Type: Unknown("..value..")"
end

-- Dissect: Security Type
nyse_amexoptions_topfeed_xdp_v1_3_a.security_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.security_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.security_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: The message sequence number of the first message in this packet

nyse_amexoptions_topfeed_xdp_v1_3_a.sequence_number = {}

-- Size: Sequence Number
nyse_amexoptions_topfeed_xdp_v1_3_a.sequence_number.size = 4

-- Parse: Sequence Number
nyse_amexoptions_topfeed_xdp_v1_3_a.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
nyse_amexoptions_topfeed_xdp_v1_3_a.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nyse_amexoptions_topfeed_xdp_v1_3_a.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.sequence_number.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.sequence_number.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Series Index: The unique ID of the symbol in the Series Index message

nyse_amexoptions_topfeed_xdp_v1_3_a.series_index = {}

-- Size: Series Index
nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.size = 4

-- Parse: Series Index
nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.parse = TvbRange.le_uint

-- Lookup: Series Index
nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.lookup = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.display(value, buffer, offset, packet, parent)

  if not show.records then
    nyse_amexoptions_topfeed_xdp_v1_3_a.series_index_mapping_message.current = nil
    tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.series_index, range, value, display)

    return offset + length, value
  end

  -- Lookup Series Index Mapping Message record
  local record = nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.current.series_index_mapping_message[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  nyse_amexoptions_topfeed_xdp_v1_3_a.series_index_mapping_message.current = record

  local field_tree = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.series_index, range, value, display)

  if record ~= nil then
    if record.option_symbol_root ~= nil then
      local entry_option_symbol_root = tree.add(field_tree, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.option_symbol_root, record.option_symbol_root)
      tree.set_generated(entry_option_symbol_root)
    end
    if record.price_scale_code ~= nil then
      local entry_price_scale_code = tree.add(field_tree, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.price_scale_code, record.price_scale_code)
      tree.set_generated(entry_price_scale_code)
    end
  end

  return offset + length, value, record
end

-- Display: Series Index
nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.display = function(value)
  return "Series Index: "..value
end

-- Dissect: Series Index
nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.series_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: Side of the RFQ

nyse_amexoptions_topfeed_xdp_v1_3_a.side = {}

-- Size: Side
nyse_amexoptions_topfeed_xdp_v1_3_a.side.size = 1

-- Display: Side
nyse_amexoptions_topfeed_xdp_v1_3_a.side.display = function(value)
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
nyse_amexoptions_topfeed_xdp_v1_3_a.side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Ns: The nanosecond offset from the SourceTime.

nyse_amexoptions_topfeed_xdp_v1_3_a.source_ns = {}

-- Size: Source Ns
nyse_amexoptions_topfeed_xdp_v1_3_a.source_ns.size = 4

-- Parse: Source Ns
nyse_amexoptions_topfeed_xdp_v1_3_a.source_ns.parse = TvbRange.le_uint

-- Display: Source Ns
nyse_amexoptions_topfeed_xdp_v1_3_a.source_ns.display = function(value)
  return "Source Ns: "..value
end

-- Dissect: Source Ns
nyse_amexoptions_topfeed_xdp_v1_3_a.source_ns.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.source_ns.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.source_ns.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.source_ns.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.source_ns, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Time: The time when this msg was generated in the order book, in seconds since Jan 1, 1970
-- 00:00:00 UTC.

nyse_amexoptions_topfeed_xdp_v1_3_a.source_time = {}

-- Size: Source Time
nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.size = 4

-- Parse: Source Time
nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.parse = TvbRange.le_uint

-- Store: Source Time
nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = nil

-- Generated: Source Time
nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.source_time
  if nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp_format == 3 then field = omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.source_time_utc end
  local source_time = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(source_time)
end

-- Dissect: Source Time
nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.source_time
  if nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp_format == 3 then field = omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.source_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Time Ns: The nanosecond offset from the SourceTime.

nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns = {}

-- Size: Source Time Ns
nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.size = 4

-- Parse: Source Time Ns
nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.parse = TvbRange.le_uint

-- Display: Source Time Ns
nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.display = function(value)
  return "Source Time Ns: "..value
end

-- Dissect: Source Time Ns
nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.source_time_ns, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stream Id: Identifies Stream on which this symbol will be updated

nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id = {}

-- Size: Stream Id
nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id.size = 2

-- Parse: Stream Id
nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id.parse = TvbRange.le_uint

-- Display: Stream Id
nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id.display = function(value)
  return "Stream Id: "..value
end

-- Dissect: Stream Id
nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.stream_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price: Strike price. ASCII 0-9 with optional decimal point. EG: 51.75, 123

nyse_amexoptions_topfeed_xdp_v1_3_a.strike_price = {}

-- Size: Strike Price
nyse_amexoptions_topfeed_xdp_v1_3_a.strike_price.size = 10

-- Display: Strike Price
nyse_amexoptions_topfeed_xdp_v1_3_a.strike_price.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Strike Price: No Value"
  end

  return "Strike Price: "..value
end

-- Dissect: Strike Price
nyse_amexoptions_topfeed_xdp_v1_3_a.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.strike_price.size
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

  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.strike_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Seq Num: Sequence number of messages for the outright options symbol.

nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num = {}

-- Size: Symbol Seq Num
nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.size = 4

-- Parse: Symbol Seq Num
nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.parse = TvbRange.le_uint

-- Display: Symbol Seq Num
nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.display = function(value)
  return "Symbol Seq Num: "..value
end

-- Dissect: Symbol Seq Num
nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.symbol_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- System Id: ID of the Originating System

nyse_amexoptions_topfeed_xdp_v1_3_a.system_id = {}

-- Size: System Id
nyse_amexoptions_topfeed_xdp_v1_3_a.system_id.size = 1

-- Parse: System Id
nyse_amexoptions_topfeed_xdp_v1_3_a.system_id.parse = TvbRange.uint

-- Display: System Id
nyse_amexoptions_topfeed_xdp_v1_3_a.system_id.display = function(value)
  return "System Id: "..value
end

-- Dissect: System Id
nyse_amexoptions_topfeed_xdp_v1_3_a.system_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.system_id.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.system_id.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.system_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.system_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Imbalance Qty: Total imbalance quantity at the indicative opening price.

nyse_amexoptions_topfeed_xdp_v1_3_a.total_imbalance_qty = {}

-- Size: Total Imbalance Qty
nyse_amexoptions_topfeed_xdp_v1_3_a.total_imbalance_qty.size = 2

-- Parse: Total Imbalance Qty
nyse_amexoptions_topfeed_xdp_v1_3_a.total_imbalance_qty.parse = TvbRange.le_uint

-- Display: Total Imbalance Qty
nyse_amexoptions_topfeed_xdp_v1_3_a.total_imbalance_qty.display = function(value)
  return "Total Imbalance Qty: "..value
end

-- Dissect: Total Imbalance Qty
nyse_amexoptions_topfeed_xdp_v1_3_a.total_imbalance_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.total_imbalance_qty.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.total_imbalance_qty.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.total_imbalance_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.total_imbalance_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Volume: Exchange cumulative volume for the symbol throughout the day.

nyse_amexoptions_topfeed_xdp_v1_3_a.total_volume = {}

-- Size: Total Volume
nyse_amexoptions_topfeed_xdp_v1_3_a.total_volume.size = 4

-- Parse: Total Volume
nyse_amexoptions_topfeed_xdp_v1_3_a.total_volume.parse = TvbRange.le_uint

-- Display: Total Volume
nyse_amexoptions_topfeed_xdp_v1_3_a.total_volume.display = function(value)
  return "Total Volume: "..value
end

-- Dissect: Total Volume
nyse_amexoptions_topfeed_xdp_v1_3_a.total_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.total_volume.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.total_volume.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.total_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Cond 1: TradeCond1 value

nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_1 = {}

-- Size: Trade Cond 1
nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_1.size = 1

-- Display: Trade Cond 1
nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_1.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Cond 1: No Value"
  end

  if value == " " then
    return "Trade Cond 1: Regular Trade (<whitespace>)"
  end
  if value == "I" then
    return "Trade Cond 1: Late Report (I)"
  end
  if value == "R" then
    return "Trade Cond 1: Floor Trade (R)"
  end
  if value == "S" then
    return "Trade Cond 1: ISO Sweep Trade (S)"
  end

  return "Trade Cond 1: Unknown("..value..")"
end

-- Dissect: Trade Cond 1
nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_1.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.trade_cond_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Cond 2: Complex indicator

nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_2 = {}

-- Size: Trade Cond 2
nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_2.size = 1

-- Display: Trade Cond 2
nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_2.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Cond 2: No Value"
  end

  if value == "P" then
    return "Trade Cond 2: Complex Trade With Equity Trade (P)"
  end
  if value == "L" then
    return "Trade Cond 2: Complex Trade (L)"
  end

  return "Trade Cond 2: Unknown("..value..")"
end

-- Dissect: Trade Cond 2
nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_2.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.trade_cond_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Id: Unique Trade execution ID.

nyse_amexoptions_topfeed_xdp_v1_3_a.trade_id = {}

-- Size: Trade Id
nyse_amexoptions_topfeed_xdp_v1_3_a.trade_id.size = 4

-- Parse: Trade Id
nyse_amexoptions_topfeed_xdp_v1_3_a.trade_id.parse = TvbRange.le_uint

-- Display: Trade Id
nyse_amexoptions_topfeed_xdp_v1_3_a.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
nyse_amexoptions_topfeed_xdp_v1_3_a.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.trade_id.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.trade_id.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Index: The unique ID of the symbol in the Series Index message

nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index = {}

-- Size: Underlying Index
nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index.size = 4

-- Parse: Underlying Index
nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index.parse = TvbRange.le_uint

-- Display: Underlying Index
nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index.display = function(value)
  return "Underlying Index: "..value
end

-- Dissect: Underlying Index
nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.underlying_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Seq Num: Sequence number of messages for the underlying symbol.

nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_seq_num = {}

-- Size: Underlying Seq Num
nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_seq_num.size = 4

-- Parse: Underlying Seq Num
nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_seq_num.parse = TvbRange.le_uint

-- Display: Underlying Seq Num
nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_seq_num.display = function(value)
  return "Underlying Seq Num: "..value
end

-- Dissect: Underlying Seq Num
nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_seq_num.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.underlying_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Symbol: Full symbol in NYSE Symbology.

nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_symbol = {}

-- Size: Underlying Symbol
nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_symbol.size = 11

-- Display: Underlying Symbol
nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Symbol: No Value"
  end

  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_symbol.size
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

  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume 2: Total quantity

nyse_amexoptions_topfeed_xdp_v1_3_a.volume_2 = {}

-- Size: Volume 2
nyse_amexoptions_topfeed_xdp_v1_3_a.volume_2.size = 2

-- Parse: Volume 2
nyse_amexoptions_topfeed_xdp_v1_3_a.volume_2.parse = TvbRange.le_uint

-- Display: Volume 2
nyse_amexoptions_topfeed_xdp_v1_3_a.volume_2.display = function(value)
  return "Volume 2: "..value
end

-- Dissect: Volume 2
nyse_amexoptions_topfeed_xdp_v1_3_a.volume_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.volume_2.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.volume_2.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.volume_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.volume_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume 4: Volume of the trade in number of contracts

nyse_amexoptions_topfeed_xdp_v1_3_a.volume_4 = {}

-- Size: Volume 4
nyse_amexoptions_topfeed_xdp_v1_3_a.volume_4.size = 4

-- Parse: Volume 4
nyse_amexoptions_topfeed_xdp_v1_3_a.volume_4.parse = TvbRange.le_uint

-- Display: Volume 4
nyse_amexoptions_topfeed_xdp_v1_3_a.volume_4.display = function(value)
  return "Volume 4: "..value
end

-- Dissect: Volume 4
nyse_amexoptions_topfeed_xdp_v1_3_a.volume_4.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.volume_4.size
  local range = buffer(offset, length)
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.volume_4.parse(range)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.volume_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.volume_4, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Price Calculate

nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price_calculate = {}

-- Display: Ask Price Calculate
nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price_calculate.display = function(value)
  return "Ask Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Ask Price Calculate
nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.ask_price_calculate, range, value, display)
  local mantissa_display = nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price.display(mantissa)

  tree.add(field_tree, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.ask_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Ask Price Calculate
nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_amexoptions_topfeed_xdp_v1_3_a.format_decimals then
    local record = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Bid Price Calculate

nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price_calculate = {}

-- Display: Bid Price Calculate
nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price_calculate.display = function(value)
  return "Bid Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Bid Price Calculate
nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.bid_price_calculate, range, value, display)
  local mantissa_display = nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price.display(mantissa)

  tree.add(field_tree, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.bid_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Bid Price Calculate
nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_amexoptions_topfeed_xdp_v1_3_a.format_decimals then
    local record = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- High Price Calculate

nyse_amexoptions_topfeed_xdp_v1_3_a.high_price_calculate = {}

-- Display: High Price Calculate
nyse_amexoptions_topfeed_xdp_v1_3_a.high_price_calculate.display = function(value)
  return "High Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: High Price Calculate
nyse_amexoptions_topfeed_xdp_v1_3_a.high_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.high_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.high_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.high_price_calculate, range, value, display)
  local mantissa_display = nyse_amexoptions_topfeed_xdp_v1_3_a.high_price.display(mantissa)

  tree.add(field_tree, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.high_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: High Price Calculate
nyse_amexoptions_topfeed_xdp_v1_3_a.high_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_amexoptions_topfeed_xdp_v1_3_a.format_decimals then
    local record = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_amexoptions_topfeed_xdp_v1_3_a.high_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_amexoptions_topfeed_xdp_v1_3_a.high_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Low Price Calculate

nyse_amexoptions_topfeed_xdp_v1_3_a.low_price_calculate = {}

-- Display: Low Price Calculate
nyse_amexoptions_topfeed_xdp_v1_3_a.low_price_calculate.display = function(value)
  return "Low Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Low Price Calculate
nyse_amexoptions_topfeed_xdp_v1_3_a.low_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.low_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.low_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.low_price_calculate, range, value, display)
  local mantissa_display = nyse_amexoptions_topfeed_xdp_v1_3_a.low_price.display(mantissa)

  tree.add(field_tree, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.low_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Low Price Calculate
nyse_amexoptions_topfeed_xdp_v1_3_a.low_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_amexoptions_topfeed_xdp_v1_3_a.format_decimals then
    local record = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_amexoptions_topfeed_xdp_v1_3_a.low_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_amexoptions_topfeed_xdp_v1_3_a.low_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Price Calculate

nyse_amexoptions_topfeed_xdp_v1_3_a.price_calculate = {}

-- Display: Price Calculate
nyse_amexoptions_topfeed_xdp_v1_3_a.price_calculate.display = function(value)
  return "Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Price Calculate
nyse_amexoptions_topfeed_xdp_v1_3_a.price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.price_calculate, range, value, display)
  local mantissa_display = nyse_amexoptions_topfeed_xdp_v1_3_a.price.display(mantissa)

  tree.add(field_tree, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Price Calculate
nyse_amexoptions_topfeed_xdp_v1_3_a.price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_amexoptions_topfeed_xdp_v1_3_a.format_decimals then
    local record = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_amexoptions_topfeed_xdp_v1_3_a.price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_amexoptions_topfeed_xdp_v1_3_a.price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Reference Price Calculate

nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price_calculate = {}

-- Display: Reference Price Calculate
nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price_calculate.display = function(value)
  return "Reference Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Reference Price Calculate
nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.reference_price_calculate, range, value, display)
  local mantissa_display = nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price.display(mantissa)

  tree.add(field_tree, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.reference_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Reference Price Calculate
nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_amexoptions_topfeed_xdp_v1_3_a.format_decimals then
    local record = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Timestamp

nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp = {}

-- Translate: Timestamp
nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp.translate = function(source_time_ns, stored_source_time)
  return UInt64.new(stored_source_time) * 1000000000 + source_time_ns
end

-- Display: Timestamp
nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp.display = function(source_time_ns, stored_source_time)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_source_time + math.floor(source_time_ns / 1000000000)
  local fraction = source_time_ns % 1000000000

  local format = nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp.composite = function(buffer, offset, stored_source_time, packet, parent)
  local length = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.size
  local range = buffer(offset, length)
  local source_time_ns = range:le_uint()
  local value = nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp.translate(source_time_ns, stored_source_time)
  local display = nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp.display(source_time_ns, stored_source_time, packet)
  parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.timestamp, range, value, display)

  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.generated(stored_source_time, range, packet, parent)

  display = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.display(source_time_ns)
  tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.source_time_ns, range, source_time_ns, display)

  return offset + length, value
end

-- Dissect: Timestamp
nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp.dissect = function(buffer, offset, packet, parent)
  if nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp_format ~= 0 then
    local stored_source_time = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current

    if stored_source_time ~= nil then
      return nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp.composite(buffer, offset, stored_source_time, packet, parent)
    end
  end

  return nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Nyse AmexOptions TopFeed Xdp 1.3.a
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Sequence Number Reset Message: This message is sent to reset the Message Sequence Number at start
-- of day, or in response to failures.

nyse_amexoptions_topfeed_xdp_v1_3_a.sequence_number_reset_message = {}

-- Size: Sequence Number Reset Message
nyse_amexoptions_topfeed_xdp_v1_3_a.sequence_number_reset_message.size =
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.product_id.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.channel_id.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.size

-- Display: Sequence Number Reset Message
nyse_amexoptions_topfeed_xdp_v1_3_a.sequence_number_reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Number Reset Message
nyse_amexoptions_topfeed_xdp_v1_3_a.sequence_number_reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_amexoptions_topfeed_xdp_v1_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_amexoptions_topfeed_xdp_v1_3_a.channel_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Sequence Number Reset Message
nyse_amexoptions_topfeed_xdp_v1_3_a.sequence_number_reset_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.sequence_number_reset_message, buffer(offset, 0))
    local index = nyse_amexoptions_topfeed_xdp_v1_3_a.sequence_number_reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_topfeed_xdp_v1_3_a.sequence_number_reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_topfeed_xdp_v1_3_a.sequence_number_reset_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Stream Id Message: In all multicast channels, a Stream ID Message is sent immediately after each
-- packet header to uniquely identify the source or Stream ID of the data in the packet.

nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id_message = {}

-- Size: Stream Id Message
nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id_message.size =
  nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.size

-- Display: Stream Id Message
nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stream Id Message
nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stream Id: Binary
  index, stream_id = nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Stream Id Message
nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.stream_id_message, buffer(offset, 0))
    local index = nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Series Index Mapping Message: On system startup, each multicast channel sends all the symbols on
-- its channel. Underlying Index Mapping messages are published first, followed by all Series Index
-- Mapping messages, and for the Complex feed, Complex Symbol Definitions last of all.

nyse_amexoptions_topfeed_xdp_v1_3_a.series_index_mapping_message = {}

-- Size: Series Index Mapping Message
nyse_amexoptions_topfeed_xdp_v1_3_a.series_index_mapping_message.size =
  nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.channel_id.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_a_1.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.market_id.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.system_id.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_b_1.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.contract_multiplier.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.maturity_date.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.put_or_call.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.strike_price.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.price_scale_code.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_symbol.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.option_symbol_root.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.group_id.size

-- Display: Series Index Mapping Message
nyse_amexoptions_topfeed_xdp_v1_3_a.series_index_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Series Index Mapping Message
nyse_amexoptions_topfeed_xdp_v1_3_a.series_index_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Series Index: Binary
  index, series_index = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_amexoptions_topfeed_xdp_v1_3_a.channel_id.dissect(buffer, index, packet, parent)

  -- Reserved A 1: reserved
  if show.padding then
    index, reserved_a_1 = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_a_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_a_1.size
  end

  -- Market Id: Binary
  index, market_id = nyse_amexoptions_topfeed_xdp_v1_3_a.market_id.dissect(buffer, index, packet, parent)

  -- System Id: Binary
  index, system_id = nyse_amexoptions_topfeed_xdp_v1_3_a.system_id.dissect(buffer, index, packet, parent)

  -- Reserved B 1: reserved
  if show.padding then
    index, reserved_b_1 = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_b_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_b_1.size
  end

  -- Stream Id: Binary
  index, stream_id = nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id.dissect(buffer, index, packet, parent)

  -- Underlying Index: Binary
  index, underlying_index = nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index.dissect(buffer, index, packet, parent)

  -- Contract Multiplier: Binary
  index, contract_multiplier = nyse_amexoptions_topfeed_xdp_v1_3_a.contract_multiplier.dissect(buffer, index, packet, parent)

  -- Maturity Date: ASCII
  index, maturity_date = nyse_amexoptions_topfeed_xdp_v1_3_a.maturity_date.dissect(buffer, index, packet, parent)

  -- Put Or Call: Binary
  index, put_or_call = nyse_amexoptions_topfeed_xdp_v1_3_a.put_or_call.dissect(buffer, index, packet, parent)

  -- Strike Price: ASCII
  index, strike_price = nyse_amexoptions_topfeed_xdp_v1_3_a.strike_price.dissect(buffer, index, packet, parent)

  -- Price Scale Code: Binary
  index, price_scale_code = nyse_amexoptions_topfeed_xdp_v1_3_a.price_scale_code.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: ASCII
  index, underlying_symbol = nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Option Symbol Root: ASCII
  index, option_symbol_root = nyse_amexoptions_topfeed_xdp_v1_3_a.option_symbol_root.dissect(buffer, index, packet, parent)

  -- Group Id: Binary
  index, group_id = nyse_amexoptions_topfeed_xdp_v1_3_a.group_id.dissect(buffer, index, packet, parent)

  -- Cache Series Index Mapping Message record by series_index
  if show.records and not packet.visited then
    nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.current.series_index_mapping_message[series_index] = {
      record_frame = packet.number,
      record_previous = nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.current.series_index_mapping_message[series_index],
      series_index = series_index,
      series_index = series_index,
      option_symbol_root = option_symbol_root,
      price_scale_code = price_scale_code,
    }
  end

  return index
end

-- Dissect: Series Index Mapping Message
nyse_amexoptions_topfeed_xdp_v1_3_a.series_index_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.series_index_mapping_message, buffer(offset, 0))
    local index = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_topfeed_xdp_v1_3_a.series_index_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Underlying Index Mapping Message: On system startup, each multicast channel sends all the symbols
-- on its channel. Underlying Index Mapping messages are published first, followed by all Series
-- Index Mapping messages, and for the Complex feed, Complex Symbol Definitions last of all.

nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index_mapping_message = {}

-- Size: Underlying Index Mapping Message
nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index_mapping_message.size =
  nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_symbol.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.channel_id.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.market_id.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.system_id.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.exchange_code.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.price_scale_code.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.security_type.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.price_resolution.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_1.size

-- Display: Underlying Index Mapping Message
nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Index Mapping Message
nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Underlying Index: Binary
  index, underlying_index = nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: ASCII
  index, underlying_symbol = nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_amexoptions_topfeed_xdp_v1_3_a.channel_id.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_amexoptions_topfeed_xdp_v1_3_a.market_id.dissect(buffer, index, packet, parent)

  -- System Id: Binary
  index, system_id = nyse_amexoptions_topfeed_xdp_v1_3_a.system_id.dissect(buffer, index, packet, parent)

  -- Exchange Code: ASCII
  index, exchange_code = nyse_amexoptions_topfeed_xdp_v1_3_a.exchange_code.dissect(buffer, index, packet, parent)

  -- Price Scale Code: Binary
  index, price_scale_code = nyse_amexoptions_topfeed_xdp_v1_3_a.price_scale_code.dissect(buffer, index, packet, parent)

  -- Security Type: ASCII
  index, security_type = nyse_amexoptions_topfeed_xdp_v1_3_a.security_type.dissect(buffer, index, packet, parent)

  -- Price Resolution: Binary
  index, price_resolution = nyse_amexoptions_topfeed_xdp_v1_3_a.price_resolution.dissect(buffer, index, packet, parent)

  -- Reserved 1: reserved
  if show.padding then
    index, reserved_1 = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_1.size
  end

  return index
end

-- Dissect: Underlying Index Mapping Message
nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.underlying_index_mapping_message, buffer(offset, 0))
    local index = nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Outright Imbalance Message: The Refresh Outright Imbalance message is sent in the event
-- no Outright Imbalance messages are published for the symbol for 2 consecutive minutes during
-- Pre-opening or a symbol Halt.

nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_imbalance_message = {}

-- Size: Refresh Outright Imbalance Message
nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_imbalance_message.size =
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.paired_qty.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.total_imbalance_qty.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_qty.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.auction_type.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.imbalance_side.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_side.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_3.size

-- Display: Refresh Outright Imbalance Message
nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_imbalance_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Outright Imbalance Message
nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_imbalance_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Reference Price: Signed Binary
  index, reference_price = nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price_calculate.dissect(buffer, index, packet, parent)

  -- Paired Qty: Binary
  index, paired_qty = nyse_amexoptions_topfeed_xdp_v1_3_a.paired_qty.dissect(buffer, index, packet, parent)

  -- Total Imbalance Qty: Binary
  index, total_imbalance_qty = nyse_amexoptions_topfeed_xdp_v1_3_a.total_imbalance_qty.dissect(buffer, index, packet, parent)

  -- Market Imbalance Qty: Binary
  index, market_imbalance_qty = nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_qty.dissect(buffer, index, packet, parent)

  -- Auction Type: ASCII
  index, auction_type = nyse_amexoptions_topfeed_xdp_v1_3_a.auction_type.dissect(buffer, index, packet, parent)

  -- Imbalance Side: ASCII
  index, imbalance_side = nyse_amexoptions_topfeed_xdp_v1_3_a.imbalance_side.dissect(buffer, index, packet, parent)

  -- Market Imbalance Side: ASCII
  index, market_imbalance_side = nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_side.dissect(buffer, index, packet, parent)

  -- Reserved 3: reserved
  if show.padding then
    index, reserved_3 = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_3.size
  end

  return index
end

-- Dissect: Refresh Outright Imbalance Message
nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_imbalance_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.refresh_outright_imbalance_message, buffer(offset, 0))
    local index = nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_imbalance_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_imbalance_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_imbalance_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Outright Trade Message: The Refresh Outright Trade message is sent in the event no
-- Outright Trade messages are published for the symbol for 2 consecutive minutes.

nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_trade_message = {}

-- Size: Refresh Outright Trade Message
nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_trade_message.size =
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.trade_id.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.price.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.volume_4.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_1.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_2.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.size

-- Display: Refresh Outright Trade Message
nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Outright Trade Message
nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_amexoptions_topfeed_xdp_v1_3_a.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Signed Binary
  index, price = nyse_amexoptions_topfeed_xdp_v1_3_a.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume 4: Binary
  index, volume_4 = nyse_amexoptions_topfeed_xdp_v1_3_a.volume_4.dissect(buffer, index, packet, parent)

  -- Trade Cond 1: ASCII
  index, trade_cond_1 = nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_1.dissect(buffer, index, packet, parent)

  -- Trade Cond 2: ASCII
  index, trade_cond_2 = nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_2.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Refresh Outright Trade Message
nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.refresh_outright_trade_message, buffer(offset, 0))
    local index = nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Outright Quote Message: The Refresh Quote message is sent in the event no quote messages
-- are published for the symbol for 2 consecutive minutes.

nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_quote_message = {}

-- Size: Refresh Outright Quote Message
nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_quote_message.size =
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.ask_volume.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.bid_volume.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.ask_customer_volume.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.bid_customer_volume.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.quote_condition.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_1.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.size

-- Display: Refresh Outright Quote Message
nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Outright Quote Message
nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Ask Price: Signed Binary
  index, ask_price = nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price_calculate.dissect(buffer, index, packet, parent)

  -- Bid Price: Signed Binary
  index, bid_price = nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price_calculate.dissect(buffer, index, packet, parent)

  -- Ask Volume: Binary
  index, ask_volume = nyse_amexoptions_topfeed_xdp_v1_3_a.ask_volume.dissect(buffer, index, packet, parent)

  -- Bid Volume: Binary
  index, bid_volume = nyse_amexoptions_topfeed_xdp_v1_3_a.bid_volume.dissect(buffer, index, packet, parent)

  -- Ask Customer Volume: Binary
  index, ask_customer_volume = nyse_amexoptions_topfeed_xdp_v1_3_a.ask_customer_volume.dissect(buffer, index, packet, parent)

  -- Bid Customer Volume: Binary
  index, bid_customer_volume = nyse_amexoptions_topfeed_xdp_v1_3_a.bid_customer_volume.dissect(buffer, index, packet, parent)

  -- Quote Condition: ASCII
  index, quote_condition = nyse_amexoptions_topfeed_xdp_v1_3_a.quote_condition.dissect(buffer, index, packet, parent)

  -- Reserved 1: reserved
  if show.padding then
    index, reserved_1 = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_1.size
  end

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Refresh Outright Quote Message
nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.refresh_outright_quote_message, buffer(offset, 0))
    local index = nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_quote_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Outright Series Status Message: The Series Status message is used to inform the subscribers of
-- changes in symbol status of an outright symbol.

nyse_amexoptions_topfeed_xdp_v1_3_a.outright_series_status_message = {}

-- Size: Outright Series Status Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_series_status_message.size =
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.security_status.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.halt_condition.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.size

-- Display: Outright Series Status Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_series_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Outright Series Status Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_series_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Security Status: ASCII
  index, security_status = nyse_amexoptions_topfeed_xdp_v1_3_a.security_status.dissect(buffer, index, packet, parent)

  -- Halt Condition: ASCII
  index, halt_condition = nyse_amexoptions_topfeed_xdp_v1_3_a.halt_condition.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Outright Series Status Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_series_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.outright_series_status_message, buffer(offset, 0))
    local index = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_series_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_series_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_topfeed_xdp_v1_3_a.outright_series_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Underlying Status Message: The Underlying Status message is used to inform the subscribers of
-- changes in the status of an Underlying symbol.

nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_status_message = {}

-- Size: Underlying Status Message
nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_status_message.size =
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_seq_num.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.security_status.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.halt_condition.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.size

-- Display: Underlying Status Message
nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Status Message
nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Underlying Index: Binary
  index, underlying_index = nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index.dissect(buffer, index, packet, parent)

  -- Underlying Seq Num: Binary
  index, underlying_seq_num = nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_seq_num.dissect(buffer, index, packet, parent)

  -- Security Status: ASCII
  index, security_status = nyse_amexoptions_topfeed_xdp_v1_3_a.security_status.dissect(buffer, index, packet, parent)

  -- Halt Condition: ASCII
  index, halt_condition = nyse_amexoptions_topfeed_xdp_v1_3_a.halt_condition.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Underlying Status Message
nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.underlying_status_message, buffer(offset, 0))
    local index = nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Outright Summary Message: The Outright summary message provides trading highlights of the day. It
-- is sent out once at the end of the trading day as soon as a symbol closes.

nyse_amexoptions_topfeed_xdp_v1_3_a.outright_summary_message = {}

-- Size: Outright Summary Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_summary_message.size =
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.high_price.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.low_price.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.open.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.close.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.total_volume.size

-- Display: Outright Summary Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Outright Summary Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- High Price: Signed Binary
  index, high_price = nyse_amexoptions_topfeed_xdp_v1_3_a.high_price_calculate.dissect(buffer, index, packet, parent)

  -- Low Price: Signed Binary
  index, low_price = nyse_amexoptions_topfeed_xdp_v1_3_a.low_price_calculate.dissect(buffer, index, packet, parent)

  -- Open: Signed Binary
  index, open = nyse_amexoptions_topfeed_xdp_v1_3_a.open.dissect(buffer, index, packet, parent)

  -- Close: Signed Binary
  index, close = nyse_amexoptions_topfeed_xdp_v1_3_a.close.dissect(buffer, index, packet, parent)

  -- Total Volume: Binary
  index, total_volume = nyse_amexoptions_topfeed_xdp_v1_3_a.total_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Outright Summary Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.outright_summary_message, buffer(offset, 0))
    local index = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_topfeed_xdp_v1_3_a.outright_summary_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Outright Bold Rfq Message: The Outright BOLD RFQ (Request for Quote) message notifies clients of
-- a special exposure order (a BOLD order) available for execution on a first-come first-served
-- basis.

nyse_amexoptions_topfeed_xdp_v1_3_a.outright_bold_rfq_message = {}

-- Size: Outright Bold Rfq Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_bold_rfq_message.size =
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_ns.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.side.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.capacity.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.contracts.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.price.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.participant.size

-- Display: Outright Bold Rfq Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_bold_rfq_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Outright Bold Rfq Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_bold_rfq_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Ns: Binary
  index, source_ns = nyse_amexoptions_topfeed_xdp_v1_3_a.source_ns.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_amexoptions_topfeed_xdp_v1_3_a.side.dissect(buffer, index, packet, parent)

  -- Capacity: ASCII
  index, capacity = nyse_amexoptions_topfeed_xdp_v1_3_a.capacity.dissect(buffer, index, packet, parent)

  -- Contracts: Binary
  index, contracts = nyse_amexoptions_topfeed_xdp_v1_3_a.contracts.dissect(buffer, index, packet, parent)

  -- Price: Signed Binary
  index, price = nyse_amexoptions_topfeed_xdp_v1_3_a.price_calculate.dissect(buffer, index, packet, parent)

  -- Participant: ASCII
  index, participant = nyse_amexoptions_topfeed_xdp_v1_3_a.participant.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Outright Bold Rfq Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_bold_rfq_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.outright_bold_rfq_message, buffer(offset, 0))
    local index = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_bold_rfq_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_bold_rfq_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_topfeed_xdp_v1_3_a.outright_bold_rfq_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Outright Crossing Rfq Message: The Outright Crossing RFQ (Request for Quote) message is sent out
-- in the event of an auction on an outright order.

nyse_amexoptions_topfeed_xdp_v1_3_a.outright_crossing_rfq_message = {}

-- Size: Outright Crossing Rfq Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_crossing_rfq_message.size =
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_ns.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.side.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_1.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.volume_2.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.price.size

-- Display: Outright Crossing Rfq Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_crossing_rfq_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Outright Crossing Rfq Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_crossing_rfq_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Ns: Binary
  index, source_ns = nyse_amexoptions_topfeed_xdp_v1_3_a.source_ns.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_amexoptions_topfeed_xdp_v1_3_a.side.dissect(buffer, index, packet, parent)

  -- Reserved 1: reserved
  if show.padding then
    index, reserved_1 = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_1.size
  end

  -- Volume 2: Binary
  index, volume_2 = nyse_amexoptions_topfeed_xdp_v1_3_a.volume_2.dissect(buffer, index, packet, parent)

  -- Price: Signed Binary
  index, price = nyse_amexoptions_topfeed_xdp_v1_3_a.price_calculate.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Outright Crossing Rfq Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_crossing_rfq_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.outright_crossing_rfq_message, buffer(offset, 0))
    local index = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_crossing_rfq_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_crossing_rfq_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_topfeed_xdp_v1_3_a.outright_crossing_rfq_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Outright Imbalance Message: The Outright Imbalance message is sent during the Pre-opening phase
-- or a symbol Halt to provide indicative opening price and net imbalance of all orders at that
-- price which are orders eligible for next Auction.

nyse_amexoptions_topfeed_xdp_v1_3_a.outright_imbalance_message = {}

-- Size: Outright Imbalance Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_imbalance_message.size =
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.paired_qty.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.total_imbalance_qty.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_qty.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.auction_type.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.imbalance_side.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_side.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_3.size

-- Display: Outright Imbalance Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_imbalance_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Outright Imbalance Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_imbalance_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Reference Price: Signed Binary
  index, reference_price = nyse_amexoptions_topfeed_xdp_v1_3_a.reference_price_calculate.dissect(buffer, index, packet, parent)

  -- Paired Qty: Binary
  index, paired_qty = nyse_amexoptions_topfeed_xdp_v1_3_a.paired_qty.dissect(buffer, index, packet, parent)

  -- Total Imbalance Qty: Binary
  index, total_imbalance_qty = nyse_amexoptions_topfeed_xdp_v1_3_a.total_imbalance_qty.dissect(buffer, index, packet, parent)

  -- Market Imbalance Qty: Binary
  index, market_imbalance_qty = nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_qty.dissect(buffer, index, packet, parent)

  -- Auction Type: ASCII
  index, auction_type = nyse_amexoptions_topfeed_xdp_v1_3_a.auction_type.dissect(buffer, index, packet, parent)

  -- Imbalance Side: ASCII
  index, imbalance_side = nyse_amexoptions_topfeed_xdp_v1_3_a.imbalance_side.dissect(buffer, index, packet, parent)

  -- Market Imbalance Side: ASCII
  index, market_imbalance_side = nyse_amexoptions_topfeed_xdp_v1_3_a.market_imbalance_side.dissect(buffer, index, packet, parent)

  -- Reserved 3: reserved
  if show.padding then
    index, reserved_3 = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_3.size
  end

  return index
end

-- Dissect: Outright Imbalance Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_imbalance_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.outright_imbalance_message, buffer(offset, 0))
    local index = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_imbalance_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_imbalance_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_topfeed_xdp_v1_3_a.outright_imbalance_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Outright Trade Correction Message: The Trade Correction message is used to correct a trade.

nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_correction_message = {}

-- Size: Outright Trade Correction Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_correction_message.size =
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.original_trade_id.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.trade_id.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.price.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.volume_4.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_1.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_2.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.size

-- Display: Outright Trade Correction Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Outright Trade Correction Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Original Trade Id: Binary
  index, original_trade_id = nyse_amexoptions_topfeed_xdp_v1_3_a.original_trade_id.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_amexoptions_topfeed_xdp_v1_3_a.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Signed Binary
  index, price = nyse_amexoptions_topfeed_xdp_v1_3_a.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume 4: Binary
  index, volume_4 = nyse_amexoptions_topfeed_xdp_v1_3_a.volume_4.dissect(buffer, index, packet, parent)

  -- Trade Cond 1: ASCII
  index, trade_cond_1 = nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_1.dissect(buffer, index, packet, parent)

  -- Trade Cond 2: ASCII
  index, trade_cond_2 = nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_2.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Outright Trade Correction Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.outright_trade_correction_message, buffer(offset, 0))
    local index = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Outright Trade Cancel Message: The Trade Cancel message is used to cancel or bust a trade.

nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_cancel_message = {}

-- Size: Outright Trade Cancel Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_cancel_message.size =
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.original_trade_id.size

-- Display: Outright Trade Cancel Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Outright Trade Cancel Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Original Trade Id: Binary
  index, original_trade_id = nyse_amexoptions_topfeed_xdp_v1_3_a.original_trade_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Outright Trade Cancel Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.outright_trade_cancel_message, buffer(offset, 0))
    local index = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Outright Trade Message: The Outright Trade message is used to publish all Last Sales for outright
-- symbols.

nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_message = {}

-- Size: Outright Trade Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_message.size =
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.trade_id.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.price.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.volume_4.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_1.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_2.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.size

-- Display: Outright Trade Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Outright Trade Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_amexoptions_topfeed_xdp_v1_3_a.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Signed Binary
  index, price = nyse_amexoptions_topfeed_xdp_v1_3_a.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume 4: Binary
  index, volume_4 = nyse_amexoptions_topfeed_xdp_v1_3_a.volume_4.dissect(buffer, index, packet, parent)

  -- Trade Cond 1: ASCII
  index, trade_cond_1 = nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_1.dissect(buffer, index, packet, parent)

  -- Trade Cond 2: ASCII
  index, trade_cond_2 = nyse_amexoptions_topfeed_xdp_v1_3_a.trade_cond_2.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Outright Trade Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.outright_trade_message, buffer(offset, 0))
    local index = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Outright Quote Message: The Outright Quote message provides the price and aggregated volume for
-- the best bid and best offer. Volumes aggregate quote and order interest. The message also
-- indicates aggregated Customer volumes within the overall volumes.

nyse_amexoptions_topfeed_xdp_v1_3_a.outright_quote_message = {}

-- Size: Outright Quote Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_quote_message.size =
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time_ns.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.ask_volume.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.bid_volume.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.ask_customer_volume.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.bid_customer_volume.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.quote_condition.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_1.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.size

-- Display: Outright Quote Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Outright Quote Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_amexoptions_topfeed_xdp_v1_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Ask Price: Signed Binary
  index, ask_price = nyse_amexoptions_topfeed_xdp_v1_3_a.ask_price_calculate.dissect(buffer, index, packet, parent)

  -- Bid Price: Signed Binary
  index, bid_price = nyse_amexoptions_topfeed_xdp_v1_3_a.bid_price_calculate.dissect(buffer, index, packet, parent)

  -- Ask Volume: Binary
  index, ask_volume = nyse_amexoptions_topfeed_xdp_v1_3_a.ask_volume.dissect(buffer, index, packet, parent)

  -- Bid Volume: Binary
  index, bid_volume = nyse_amexoptions_topfeed_xdp_v1_3_a.bid_volume.dissect(buffer, index, packet, parent)

  -- Ask Customer Volume: Binary
  index, ask_customer_volume = nyse_amexoptions_topfeed_xdp_v1_3_a.ask_customer_volume.dissect(buffer, index, packet, parent)

  -- Bid Customer Volume: Binary
  index, bid_customer_volume = nyse_amexoptions_topfeed_xdp_v1_3_a.bid_customer_volume.dissect(buffer, index, packet, parent)

  -- Quote Condition: ASCII
  index, quote_condition = nyse_amexoptions_topfeed_xdp_v1_3_a.quote_condition.dissect(buffer, index, packet, parent)

  -- Reserved 1: reserved
  if show.padding then
    index, reserved_1 = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_1.size
  end

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexoptions_topfeed_xdp_v1_3_a.reserved_2.size
  end

  return index
end

-- Dissect: Outright Quote Message
nyse_amexoptions_topfeed_xdp_v1_3_a.outright_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.outright_quote_message, buffer(offset, 0))
    local index = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_topfeed_xdp_v1_3_a.outright_quote_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

nyse_amexoptions_topfeed_xdp_v1_3_a.payload = {}

-- Dispatch: Payload
nyse_amexoptions_topfeed_xdp_v1_3_a.payload.dispatch = {
  [401] = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_quote_message.dissect,
  [407] = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_message.dissect,
  [409] = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_cancel_message.dissect,
  [411] = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_trade_correction_message.dissect,
  [413] = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_imbalance_message.dissect,
  [415] = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_crossing_rfq_message.dissect,
  [471] = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_bold_rfq_message.dissect,
  [417] = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_summary_message.dissect,
  [419] = nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_status_message.dissect,
  [421] = nyse_amexoptions_topfeed_xdp_v1_3_a.outright_series_status_message.dissect,
  [501] = nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_quote_message.dissect,
  [507] = nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_trade_message.dissect,
  [509] = nyse_amexoptions_topfeed_xdp_v1_3_a.refresh_outright_imbalance_message.dissect,
  [435] = nyse_amexoptions_topfeed_xdp_v1_3_a.underlying_index_mapping_message.dissect,
  [437] = nyse_amexoptions_topfeed_xdp_v1_3_a.series_index_mapping_message.dissect,
  [455] = nyse_amexoptions_topfeed_xdp_v1_3_a.stream_id_message.dissect,
  [1] = nyse_amexoptions_topfeed_xdp_v1_3_a.sequence_number_reset_message.dissect,
}

-- Dissect: Payload
nyse_amexoptions_topfeed_xdp_v1_3_a.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nyse_amexoptions_topfeed_xdp_v1_3_a.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header

nyse_amexoptions_topfeed_xdp_v1_3_a.message_header = {}

-- Size: Message Header
nyse_amexoptions_topfeed_xdp_v1_3_a.message_header.size =
  nyse_amexoptions_topfeed_xdp_v1_3_a.message_size.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.message_type.size

-- Display: Message Header
nyse_amexoptions_topfeed_xdp_v1_3_a.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nyse_amexoptions_topfeed_xdp_v1_3_a.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: 2 Byte Unsigned Fixed Width Integer
  index, message_size = nyse_amexoptions_topfeed_xdp_v1_3_a.message_size.dissect(buffer, index, packet, parent)

  -- Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 17 values
  index, message_type = nyse_amexoptions_topfeed_xdp_v1_3_a.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nyse_amexoptions_topfeed_xdp_v1_3_a.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.message_header, buffer(offset, 0))
    local index = nyse_amexoptions_topfeed_xdp_v1_3_a.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_topfeed_xdp_v1_3_a.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_topfeed_xdp_v1_3_a.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message

nyse_amexoptions_topfeed_xdp_v1_3_a.message = {}

-- Display: Message
nyse_amexoptions_topfeed_xdp_v1_3_a.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nyse_amexoptions_topfeed_xdp_v1_3_a.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nyse_amexoptions_topfeed_xdp_v1_3_a.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 2, 2):le_uint()

  -- Payload: Runtime Type with 17 branches
  index = nyse_amexoptions_topfeed_xdp_v1_3_a.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nyse_amexoptions_topfeed_xdp_v1_3_a.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(nyse_amexoptions_topfeed_xdp_v1_3_a.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_amexoptions_topfeed_xdp_v1_3_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = nyse_amexoptions_topfeed_xdp_v1_3_a.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nyse_amexoptions_topfeed_xdp_v1_3_a.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_amexoptions_topfeed_xdp_v1_3_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Send Time: The time when this packet was published to the multicast channel

nyse_amexoptions_topfeed_xdp_v1_3_a.send_time = {}

-- Size: Send Time
nyse_amexoptions_topfeed_xdp_v1_3_a.send_time.size =
  nyse_amexoptions_topfeed_xdp_v1_3_a.seconds.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.nanoseconds.size

-- Display: Send Time
nyse_amexoptions_topfeed_xdp_v1_3_a.send_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Send Time
nyse_amexoptions_topfeed_xdp_v1_3_a.send_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: 4 Byte Unsigned Fixed Width Integer
  index, seconds = nyse_amexoptions_topfeed_xdp_v1_3_a.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: 4 Byte Unsigned Fixed Width Integer
  index, nanoseconds = nyse_amexoptions_topfeed_xdp_v1_3_a.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local send_time = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, send_time
end

-- Dissect: Send Time
nyse_amexoptions_topfeed_xdp_v1_3_a.send_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):le_uint()
    local nanoseconds = buffer(offset + 4, 4):le_uint()
    local length = nyse_amexoptions_topfeed_xdp_v1_3_a.send_time.size
    -- The preference picks the field declared in its time base
    local field = omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.send_time_utc
    if nyse_amexoptions_topfeed_xdp_v1_3_a.timestamp_format == 2 then field = omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.send_time end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = nyse_amexoptions_topfeed_xdp_v1_3_a.send_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_topfeed_xdp_v1_3_a.send_time.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet Header

nyse_amexoptions_topfeed_xdp_v1_3_a.packet_header = {}

-- Size: Packet Header
nyse_amexoptions_topfeed_xdp_v1_3_a.packet_header.size =
  nyse_amexoptions_topfeed_xdp_v1_3_a.packet_size.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.delivery_flag.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.message_count.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.sequence_number.size + 
  nyse_amexoptions_topfeed_xdp_v1_3_a.send_time.size

-- Display: Packet Header
nyse_amexoptions_topfeed_xdp_v1_3_a.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nyse_amexoptions_topfeed_xdp_v1_3_a.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Size: 2 Byte Unsigned Fixed Width Integer
  index, packet_size = nyse_amexoptions_topfeed_xdp_v1_3_a.packet_size.dissect(buffer, index, packet, parent)

  -- Delivery Flag: 1 Byte Unsigned Fixed Width Integer Enum with 6 values
  index, delivery_flag = nyse_amexoptions_topfeed_xdp_v1_3_a.delivery_flag.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = nyse_amexoptions_topfeed_xdp_v1_3_a.message_count.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = nyse_amexoptions_topfeed_xdp_v1_3_a.sequence_number.dissect(buffer, index, packet, parent)

  -- Send Time: Struct of 2 fields
  index, send_time = nyse_amexoptions_topfeed_xdp_v1_3_a.send_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
nyse_amexoptions_topfeed_xdp_v1_3_a.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a.fields.packet_header, buffer(offset, 0))
    local index = nyse_amexoptions_topfeed_xdp_v1_3_a.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexoptions_topfeed_xdp_v1_3_a.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexoptions_topfeed_xdp_v1_3_a.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Xdp Udp Packet

nyse_amexoptions_topfeed_xdp_v1_3_a.packet = {}

-- Verify required size of Udp packet
nyse_amexoptions_topfeed_xdp_v1_3_a.packet.requiredsize = function(buffer)
  return buffer:len() >= nyse_amexoptions_topfeed_xdp_v1_3_a.packet_header.size
end

-- Dissect Packet
nyse_amexoptions_topfeed_xdp_v1_3_a.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.data(packet)
  if not packet.visited then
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
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
  end
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = nyse_amexoptions_topfeed_xdp_v1_3_a.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload and message_index < message_count do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_nyse_amexoptions_topfeed_xdp_v1_3_a.experts.undecoded, "Message Size runs past the end of the payload")
      break
    end

    -- Dependency element: Message Size
    local message_size = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_size < 4 then
      parent:add_proto_expert_info(omi_nyse_amexoptions_topfeed_xdp_v1_3_a.experts.message_size_too_small, "Message of "..message_size.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = nyse_amexoptions_topfeed_xdp_v1_3_a.message.dissect(buffer, index, packet, parent, message_size, message_index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Bytes the count leaves are no entry it states
  if message_index >= message_count and index < end_of_payload then
    parent:add_proto_expert_info(omi_nyse_amexoptions_topfeed_xdp_v1_3_a.experts.uncounted, "Bytes remain past the "..message_count.." Message the count states")
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nyse_amexoptions_topfeed_xdp_v1_3_a.init()
  nyse_amexoptions_topfeed_xdp_v1_3_a.source_time.current = nil
  nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.current = nil
  nyse_amexoptions_topfeed_xdp_v1_3_a.conversation.flows = {}
end

-- Dissector for Nyse AmexOptions TopFeed Xdp 1.3.a
function omi_nyse_amexoptions_topfeed_xdp_v1_3_a.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nyse_amexoptions_topfeed_xdp_v1_3_a.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nyse_amexoptions_topfeed_xdp_v1_3_a, buffer(), omi_nyse_amexoptions_topfeed_xdp_v1_3_a.description, "("..buffer:len().." Bytes)")
  return nyse_amexoptions_topfeed_xdp_v1_3_a.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
nyse_amexoptions_topfeed_xdp_v1_3_a.packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local message_type = buffer(18, 2):le_uint()

  -- Outright Quote Message
  if message_type == 401 then
    return true
  end

  -- Outright Trade Message
  if message_type == 407 then
    return true
  end

  -- Outright Trade Cancel Message
  if message_type == 409 then
    return true
  end

  -- Outright Trade Correction Message
  if message_type == 411 then
    return true
  end

  -- Outright Imbalance Message
  if message_type == 413 then
    return true
  end

  -- Outright Crossing Rfq Message
  if message_type == 415 then
    return true
  end

  -- Outright Bold Rfq Message
  if message_type == 471 then
    return true
  end

  -- Outright Summary Message
  if message_type == 417 then
    return true
  end

  -- Underlying Status Message
  if message_type == 419 then
    return true
  end

  -- Outright Series Status Message
  if message_type == 421 then
    return true
  end

  -- Refresh Outright Quote Message
  if message_type == 501 then
    return true
  end

  -- Refresh Outright Trade Message
  if message_type == 507 then
    return true
  end

  -- Refresh Outright Imbalance Message
  if message_type == 509 then
    return true
  end

  -- Underlying Index Mapping Message
  if message_type == 435 then
    return true
  end

  -- Series Index Mapping Message
  if message_type == 437 then
    return true
  end

  -- Stream Id Message
  if message_type == 455 then
    return true
  end

  -- Sequence Number Reset Message
  if message_type == 1 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nyse AmexOptions TopFeed Xdp 1.3.a (Udp)
local function omi_nyse_amexoptions_topfeed_xdp_v1_3_a_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nyse_amexoptions_topfeed_xdp_v1_3_a.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not nyse_amexoptions_topfeed_xdp_v1_3_a.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nyse_amexoptions_topfeed_xdp_v1_3_a
  omi_nyse_amexoptions_topfeed_xdp_v1_3_a.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nyse AmexOptions TopFeed Xdp 1.3.a
omi_nyse_amexoptions_topfeed_xdp_v1_3_a:register_heuristic("udp", omi_nyse_amexoptions_topfeed_xdp_v1_3_a_udp_heuristic)

-- Register Nyse AmexOptions TopFeed Xdp 1.3.a for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nyse_amexoptions_topfeed_xdp_v1_3_a)
