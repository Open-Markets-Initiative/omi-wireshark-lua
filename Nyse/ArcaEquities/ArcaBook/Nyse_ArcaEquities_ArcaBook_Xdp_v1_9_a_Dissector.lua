-----------------------------------------------------------------------
-- Nyse ArcaEquities ArcaBook Xdp v1.9.a Lua Wireshark Dissector
--
-- Protocol:
--   Organization: New York Stock Exchange
--   Version: 1.9.a
--   Publication: Monday, March 24, 2014
--   Model: Nyse.ArcaEquities.ArcaBook.Xdp.v1.9.a
--   Specification: XDP_Depth_of_Book_Client_Spec.pdf
--   Specification: XDP Common Client Spec v1.0.pdf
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

-- Nyse ArcaEquities ArcaBook Xdp 1.9.a Protocol
local omi_nyse_arcaequities_arcabook_xdp_v1_9_a = Proto("Omi.Nyse.ArcaEquities.ArcaBook.Xdp.v1.9.a", "Nyse ArcaEquities ArcaBook Xdp 1.9.a")

-- Protocol table
local nyse_arcaequities_arcabook_xdp_v1_9_a = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nyse ArcaEquities ArcaBook Xdp 1.9.a Fields
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.auction_time = ProtoField.new("Auction Time", "nyse.arcaequities.arcabook.xdp.v1.9.a.auctiontime", ftypes.UINT16, nil, nil, nil, "Projected Auction Time (hhmm)")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.auction_type = ProtoField.new("Auction Type", "nyse.arcaequities.arcabook.xdp.v1.9.a.auctiontype", ftypes.STRING, nil, nil, nil, "Auction type. For the NYSE / NYSE MKT, the opening imbalance will have an \"M\" Auction Type.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.begin_seq_num = ProtoField.new("Begin Seq Num", "nyse.arcaequities.arcabook.xdp.v1.9.a.beginseqnum", ftypes.UINT32, nil, nil, nil, "The beginning sequence number of the requested range of messages to be retransmitted.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.channel_id = ProtoField.new("Channel Id", "nyse.arcaequities.arcabook.xdp.v1.9.a.channelid", ftypes.UINT8, nil, nil, nil, "This field contains the multicast channel ID over which the packet was sent.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.closing_only_clearing_price = ProtoField.new("Closing Only Clearing Price", "nyse.arcaequities.arcabook.xdp.v1.9.a.closingonlyclearingprice", ftypes.UINT32, nil, nil, nil, "This field contains the indicative price against closing only order only. This field is a future enhancement for NYSE Arca and will have a '0' value until such time. This field is not yet implemented and is left as a future release.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.continuous_book_clearing_price = ProtoField.new("Continuous Book Clearing Price", "nyse.arcaequities.arcabook.xdp.v1.9.a.continuousbookclearingprice", ftypes.UINT32, nil, nil, nil, "The Continuous Book Clearing Price is defined as the price closest to last sale where imbalance is zero. If a Book Clearing Price is not reached, a zero will be published. This field is a future enhancement for NYSE Arca and will have a '0' value until such time. This field is not yet implemented and is left as a future release.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.current_refresh_pkt = ProtoField.new("Current Refresh Pkt", "nyse.arcaequities.arcabook.xdp.v1.9.a.currentrefreshpkt", ftypes.UINT16, nil, nil, nil, "This field represents the current refresh packet in the update")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.delivery_flag = ProtoField.new("Delivery Flag", "nyse.arcaequities.arcabook.xdp.v1.9.a.deliveryflag", ftypes.UINT8, nil, nil, nil, "A flag that indicates whether this is an original, retransmitted, or ‘replayed’ message.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.end_seq_num = ProtoField.new("End Seq Num", "nyse.arcaequities.arcabook.xdp.v1.9.a.endseqnum", ftypes.UINT32, nil, nil, nil, "The end sequence number of the requested range of messages to be retransmitted.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.exchange_code = ProtoField.new("Exchange Code", "nyse.arcaequities.arcabook.xdp.v1.9.a.exchangecode", ftypes.STRING, nil, nil, nil, "Exchanges where it is listed")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.filler = ProtoField.new("Filler", "nyse.arcaequities.arcabook.xdp.v1.9.a.filler", ftypes.BYTES, nil, nil, nil, "This field is reserved for future use")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.firm_id = ProtoField.new("Firm Id", "nyse.arcaequities.arcabook.xdp.v1.9.a.firmid", ftypes.STRING, nil, nil, nil, "This field provides market participant's firm ID")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.full_refresh_header = ProtoField.new("Full Refresh Header", "nyse.arcaequities.arcabook.xdp.v1.9.a.fullrefreshheader", ftypes.STRING, nil, nil, nil, "Sequence number fields that only the full Refresh Header carries.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.halt_condition = ProtoField.new("Halt Condition", "nyse.arcaequities.arcabook.xdp.v1.9.a.haltcondition", ftypes.STRING)
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.imbalance_side = ProtoField.new("Imbalance Side", "nyse.arcaequities.arcabook.xdp.v1.9.a.imbalanceside", ftypes.STRING, nil, nil, nil, "This field indicates the side of the imbalance Buy/sell. This field is a future enhancement for NYSE Arca and will have a '0' value until such time. This field is not yet implemented and is left as a future release.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.last_seq_num = ProtoField.new("Last Seq Num", "nyse.arcaequities.arcabook.xdp.v1.9.a.lastseqnum", ftypes.UINT32, nil, nil, nil, "This field contains the last sequence number sent on the feed. The refresh is the state of the book as of this sequence number.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.last_symbol_seq_num = ProtoField.new("Last Symbol Seq Num", "nyse.arcaequities.arcabook.xdp.v1.9.a.lastsymbolseqnum", ftypes.UINT32, nil, nil, nil, "This field contains the last symbol sequence number sent on the feed. The refresh is the symbol state of the book as of this sequence number.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.market_id = ProtoField.new("Market Id", "nyse.arcaequities.arcabook.xdp.v1.9.a.marketid", ftypes.UINT16, nil, nil, nil, "ID of the Originating Market")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.market_imbalance_qty = ProtoField.new("Market Imbalance Qty", "nyse.arcaequities.arcabook.xdp.v1.9.a.marketimbalanceqty", ftypes.INT32, nil, nil, nil, "This field indicates the total market order imbalance at the reference price. For NYSE Arca, positive or negative Imbalance Quantities denote a Buy or Sell imbalance, respectively.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.message_count = ProtoField.new("Message Count", "nyse.arcaequities.arcabook.xdp.v1.9.a.messagecount", ftypes.UINT8, nil, nil, nil, "The number of messages in this packet")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.message_size = ProtoField.new("Message Size", "nyse.arcaequities.arcabook.xdp.v1.9.a.messagesize", ftypes.UINT16, nil, nil, nil, "The size of this message in bytes")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.message_type = ProtoField.new("Message Type", "nyse.arcaequities.arcabook.xdp.v1.9.a.messagetype", ftypes.UINT16, nil, nil, nil, "The type of this message")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.nanoseconds = ProtoField.new("Nanoseconds", "nyse.arcaequities.arcabook.xdp.v1.9.a.nanoseconds", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the Send Time")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.next_source_seq_num = ProtoField.new("Next Source Seq Num", "nyse.arcaequities.arcabook.xdp.v1.9.a.nextsourceseqnum", ftypes.UINT32, nil, nil, nil, "This field contains the source sequence number value that the recipient should expect in the immediately succeeding data packet for the specific symbol")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.ok_for_late_hours = ProtoField.new("Ok For Late Hours", "nyse.arcaequities.arcabook.xdp.v1.9.a.okforlatehours", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.ok_for_morning_hours = ProtoField.new("Ok For Morning Hours", "nyse.arcaequities.arcabook.xdp.v1.9.a.okformorninghours", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.ok_for_national_hours_core = ProtoField.new("Ok For National Hours Core", "nyse.arcaequities.arcabook.xdp.v1.9.a.okfornationalhourscore", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Ok for national hours (core)")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.order_id = ProtoField.new("Order Id", "nyse.arcaequities.arcabook.xdp.v1.9.a.orderid", ftypes.UINT32, nil, nil, nil, "The Order ID identifies a unique order.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.order_idgtc_indicator = ProtoField.new("Order Idgtc Indicator", "nyse.arcaequities.arcabook.xdp.v1.9.a.orderidgtcindicator", ftypes.UINT8, nil, nil, nil, "This field specifies if Trade Order ID is a GTC order")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.packet_size = ProtoField.new("Packet Size", "nyse.arcaequities.arcabook.xdp.v1.9.a.packetsize", ftypes.UINT16, nil, nil, nil, "The size of the packet in bytes, including this 16 byte packet header")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.paired_qty = ProtoField.new("Paired Qty", "nyse.arcaequities.arcabook.xdp.v1.9.a.pairedqty", ftypes.UINT32, nil, nil, nil, "This field contains the paired off quantity at the reference price point")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.prev_close_price = ProtoField.new("Prev Close Price", "nyse.arcaequities.arcabook.xdp.v1.9.a.prevcloseprice", ftypes.UINT32, nil, nil, nil, "This field contains the previous day's closing price for the security.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.prev_close_volume = ProtoField.new("Prev Close Volume", "nyse.arcaequities.arcabook.xdp.v1.9.a.prevclosevolume", ftypes.UINT32, nil, nil, nil, "This field contains the previous day's closing volume for the security.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.price = ProtoField.new("Price", "nyse.arcaequities.arcabook.xdp.v1.9.a.price", ftypes.UINT32, nil, nil, nil, "This field contains the price point. Use the Price scale from the symbol-mapping index.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.price_resolution = ProtoField.new("Price Resolution", "nyse.arcaequities.arcabook.xdp.v1.9.a.priceresolution", ftypes.UINT8, nil, nil, nil, "All Penny, Penny/Nickel, Nickel/Dime")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.price_scale_code = ProtoField.new("Price Scale Code", "nyse.arcaequities.arcabook.xdp.v1.9.a.pricescalecode", ftypes.UINT8, nil, nil, nil, "Price scale for price conversion of the symbol.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.product_id = ProtoField.new("Product Id", "nyse.arcaequities.arcabook.xdp.v1.9.a.productid", ftypes.UINT8, nil, nil, nil, "The product ID used in the XDP header to identify the NYSE Euronext feed.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.reason_code = ProtoField.new("Reason Code", "nyse.arcaequities.arcabook.xdp.v1.9.a.reasoncode", ftypes.UINT8, nil, nil, nil, "Modify Reason: 5 - Change (lost position in book), 6 - Routed (keep position in book), 7 - Modify Fill keep position. Reason Code 7 not applicable to NYSE or NYSE MKT. This field is left as a future enhancement. The default value is currently set as 0, which has no underlying meaning.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.reference_price = ProtoField.new("Reference Price", "nyse.arcaequities.arcabook.xdp.v1.9.a.referenceprice", ftypes.UINT32, nil, nil, nil, "The Reference Price is the Last Sale if the last sale is at or between the current best quote. Otherwise the Reference Price is the Bid Price if last sale is lower than Bid price, or the Offer price if last sale is higher than Offer price.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.request_seq_num = ProtoField.new("Request Seq Num", "nyse.arcaequities.arcabook.xdp.v1.9.a.requestseqnum", ftypes.UINT32, nil, nil, nil, "This field contains the request message sequence number assigned by the client. It is used by the client to couple the request with the response message.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.reserved = ProtoField.new("Reserved", "nyse.arcaequities.arcabook.xdp.v1.9.a.reserved", ftypes.UINT8, nil, base.DEC, 0xF8)
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.retransmit_method = ProtoField.new("Retransmit Method", "nyse.arcaequities.arcabook.xdp.v1.9.a.retransmitmethod", ftypes.UINT8, nil, nil, nil, "This field identifies the Retransmission method for the symbol index mapping. Valid values:")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.round_lot = ProtoField.new("Round Lot", "nyse.arcaequities.arcabook.xdp.v1.9.a.roundlot", ftypes.STRING, nil, nil, nil, "Round Lot Accepted")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.seconds_utc = ProtoField.new("Seconds", "nyse.arcaequities.arcabook.xdp.v1.9.a.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this packet was published to the multicast channel, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.seconds = ProtoField.new("Seconds", "nyse.arcaequities.arcabook.xdp.v1.9.a.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this packet was published to the multicast channel, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.security_status = ProtoField.new("Security Status", "nyse.arcaequities.arcabook.xdp.v1.9.a.securitystatus", ftypes.STRING, nil, nil, nil, "Halt Status Codes and Short Sale Restriction Codes. Note: For NYSE Arca, only the following values are valid: '4', '5' and 'E'.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.security_type = ProtoField.new("Security Type", "nyse.arcaequities.arcabook.xdp.v1.9.a.securitytype", ftypes.STRING, nil, nil, nil, "Type of Security")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.send_time_utc = ProtoField.new("Send Time", "nyse.arcaequities.arcabook.xdp.v1.9.a.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this packet was published to the multicast channel")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.send_time = ProtoField.new("Send Time", "nyse.arcaequities.arcabook.xdp.v1.9.a.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this packet was published to the multicast channel")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.sequence_number = ProtoField.new("Sequence Number", "nyse.arcaequities.arcabook.xdp.v1.9.a.sequencenumber", ftypes.UINT32, nil, nil, nil, "The message sequence number of the first message in this packet")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.side = ProtoField.new("Side", "nyse.arcaequities.arcabook.xdp.v1.9.a.side", ftypes.STRING, nil, nil, nil, "This field indicates the side of the order Buy/Sell.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.source_id = ProtoField.new("Source Id", "nyse.arcaequities.arcabook.xdp.v1.9.a.sourceid", ftypes.STRING, nil, nil, nil, "This field represents the name of the source requesting retransmission. This field is 9 characters, null terminated.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.source_time_utc = ProtoField.new("Source Time", "nyse.arcaequities.arcabook.xdp.v1.9.a.sourcetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field specifies the time when the msg was generated in the order book. The number represents the number of seconds in UTC time (EPOCH)")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.source_time = ProtoField.new("Source Time", "nyse.arcaequities.arcabook.xdp.v1.9.a.sourcetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field specifies the time when the msg was generated in the order book. The number represents the number of seconds in UTC time (EPOCH)")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.source_time_ns = ProtoField.new("Source Time Ns", "nyse.arcaequities.arcabook.xdp.v1.9.a.sourcetimens", ftypes.UINT32, nil, nil, nil, "This field represents the nanosecond offset from the time reference second in UTC time (EPOCH)")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.ssr_filing_price = ProtoField.new("Ssr Filing Price", "nyse.arcaequities.arcabook.xdp.v1.9.a.ssrfilingprice", ftypes.UINT32, nil, nil, nil, "This field contains the SSR Filing Price, the price at which Sell Short interest will be filed in the matching in the event a Sell Short Restriction is in effect for the security. It is based on the National Best Bid at 9:30am and remains static after it has been determined. This field is a future enhancement for NYSE Arca and will have a '0' value until such time. This field is not yet implemented and is left as a future release.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.status = ProtoField.new("Status", "nyse.arcaequities.arcabook.xdp.v1.9.a.status", ftypes.STRING, nil, nil, nil, "This is a flag that indicates the reason why the request was rejected. Valid values:")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.symbol = ProtoField.new("Symbol", "nyse.arcaequities.arcabook.xdp.v1.9.a.symbol", ftypes.STRING, nil, nil, nil, "This field contains the full symbol in NYSE Symbology. A sequence of characters representing the symbol, padded with NULLs.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.symbol_index = ProtoField.new("Symbol Index", "nyse.arcaequities.arcabook.xdp.v1.9.a.symbolindex", ftypes.UINT32, nil, nil, nil, "This field identifies the numerical representation of the symbol.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.symbol_seq_num = ProtoField.new("Symbol Seq Num", "nyse.arcaequities.arcabook.xdp.v1.9.a.symbolseqnum", ftypes.UINT32, nil, nil, nil, "This field contains the symbol sequence number")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.system_id = ProtoField.new("System Id", "nyse.arcaequities.arcabook.xdp.v1.9.a.systemid", ftypes.UINT8, nil, nil, nil, "ID of the Originating System. This field is not yet applicable to the NYSE & NYSE MKT equities market")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.total_imbalance_qty = ProtoField.new("Total Imbalance Qty", "nyse.arcaequities.arcabook.xdp.v1.9.a.totalimbalanceqty", ftypes.INT32, nil, nil, nil, "This field contains the total imbalance quantity at the reference price point. For NYSE Arca, positive or negative Imbalance Quantities denote a Buy or Sell imbalance, respectively.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.total_refresh_pkts = ProtoField.new("Total Refresh Pkts", "nyse.arcaequities.arcabook.xdp.v1.9.a.totalrefreshpkts", ftypes.UINT16, nil, nil, nil, "This field represents the total number of refresh packets you should expect in the update")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.trade_id = ProtoField.new("Trade Id", "nyse.arcaequities.arcabook.xdp.v1.9.a.tradeid", ftypes.UINT32, nil, nil, nil, "The TradeID identifies a unique transaction in the matching engine and allows clients to correlate execution reports to the last sale.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.trade_session = ProtoField.new("Trade Session", "nyse.arcaequities.arcabook.xdp.v1.9.a.tradesession", ftypes.UINT8, nil, nil, nil, "Trading sessions the order is eligible for. For NYSE and NYSE MKT, only 2 is applicable.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.trading_session = ProtoField.new("Trading Session", "nyse.arcaequities.arcabook.xdp.v1.9.a.tradingsession", ftypes.STRING, nil, nil, nil, "A Trading session can be a combination of the three-bit values")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.uot = ProtoField.new("Uot", "nyse.arcaequities.arcabook.xdp.v1.9.a.uot", ftypes.UINT16, nil, nil, nil, "Lot Size requirement.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.vendor = ProtoField.new("Vendor", "nyse.arcaequities.arcabook.xdp.v1.9.a.vendor", ftypes.UINT8, nil, nil, nil, "This field identifies which vendor this mapping applies to:")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.vendor_id = ProtoField.new("Vendor Id", "nyse.arcaequities.arcabook.xdp.v1.9.a.vendorid", ftypes.UINT64, nil, nil, nil, "See Vendor Mapping Table below")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.vendor_id_2 = ProtoField.new("Vendor Id 2", "nyse.arcaequities.arcabook.xdp.v1.9.a.vendorid2", ftypes.STRING, nil, nil, nil, "See Vendor Mapping Table below")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.volume = ProtoField.new("Volume", "nyse.arcaequities.arcabook.xdp.v1.9.a.volume", ftypes.UINT32, nil, nil, nil, "This field contains the order quantity in shares.")

-- Nyse ArcaEquities ArcaBook Xdp 1.9.a Framing
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.message = ProtoField.new("Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.message", ftypes.STRING)
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.message_header = ProtoField.new("Message Header", "nyse.arcaequities.arcabook.xdp.v1.9.a.messageheader", ftypes.STRING)
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.packet = ProtoField.new("Packet", "nyse.arcaequities.arcabook.xdp.v1.9.a.packet", ftypes.STRING, nil, nil, nil, "Xdp Udp Packet")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.packet_header = ProtoField.new("Packet Header", "nyse.arcaequities.arcabook.xdp.v1.9.a.packetheader", ftypes.STRING)

-- Nyse ArcaEquities ArcaBook 1.9.a Application Messages
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.add_order_message = ProtoField.new("Add Order Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.addordermessage", ftypes.STRING, nil, nil, nil, "Order Book Add Order message. Size of the message: 31 bytes (NYSE, NYSE MKT and NYSE Arca).")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.add_order_refresh_message = ProtoField.new("Add Order Refresh Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.addorderrefreshmessage", ftypes.STRING, nil, nil, nil, "Sent only during a refresh or after a symbol clear which will result in a book refresh. Size of the message: 35 bytes (NYSE, NYSE MKT and NYSE Arca).")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.attributed_add_order_message = ProtoField.new("Attributed Add Order Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.attributedaddordermessage", ftypes.STRING, nil, nil, nil, "Order Book Attribution Add Order message. Size of the message: NYSE 31 bytes, NYSE MKT 31 bytes, NYSE Arca 36 bytes.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.attributed_add_order_refresh_message = ProtoField.new("Attributed Add Order Refresh Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.attributedaddorderrefreshmessage", ftypes.STRING, nil, nil, nil, "Sent by NYSE Arca only during a refresh or after a symbol clear which will result in a book refresh. Size of the message: NYSE 35 bytes, NYSE MKT 35 bytes, NYSE Arca 40 bytes.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.delete_order_message = ProtoField.new("Delete Order Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.deleteordermessage", ftypes.STRING, nil, nil, nil, "Sent when an order is taken off of the order book: the order is cancelled, expires, or is routed to an away market. Size of the message: 23 bytes (NYSE, NYSE MKT and NYSE Arca).")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.execution_message = ProtoField.new("Execution Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.executionmessage", ftypes.STRING, nil, nil, nil, "Order Book Execution message. With reason codes set to zero, a partial fill is followed by a modify message and a full fill by a delete message for the executed OrderID; with reason codes in use, only the execution message is sent, with reason code 7 (reduce the order's volume) or 3 (remove the order). Size of the message: 34 bytes (NYSE, NYSE MKT and NYSE Arca).")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.heartbeat_response_message = ProtoField.new("Heartbeat Response Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.heartbeatresponsemessage", ftypes.STRING, nil, nil, nil, "Clients that choose to establish and remain connected to the Retransmission Server intraday must respond to a heartbeat message with a heartbeat response message.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.imbalance_message = ProtoField.new("Imbalance Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.imbalancemessage", ftypes.STRING, nil, nil, nil, "Imbalance message. Size of the message: 52 bytes (NYSE, NYSE MKT and NYSE Arca).")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.message_unavailable_message = ProtoField.new("Message Unavailable Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.messageunavailablemessage", ftypes.STRING, nil, nil, nil, "This message will be sent to inform the subscribers of unavailability of a range of messages for which they may have requested retransmission via the Retransmission Multicast channels.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.modify_order_message = ProtoField.new("Modify Order Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.modifyordermessage", ftypes.STRING, nil, nil, nil, "Sent when an order in the Order Book is modified: the price or the size of the order changes, or the order is routed to an away market with some shares remaining in the Order Book. The Order ID refers to the original order sent in the add order message. Size of the message: 31 bytes (NYSE, NYSE MKT and NYSE Arca).")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.refresh_header_message = ProtoField.new("Refresh Header Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.refreshheadermessage", ftypes.STRING, nil, nil, nil, "This message is the first message type sent each refresh packet and will never been sent out as its own packet.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.refresh_request_message = ProtoField.new("Refresh Request Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.refreshrequestmessage", ftypes.STRING, nil, nil, nil, "This message is sent by clients requesting a refresh. The system will provide the appropriate message(s) in response.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.request_response_message = ProtoField.new("Request Response Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.requestresponsemessage", ftypes.STRING, nil, nil, nil, "This message will be sent immediately via TCP/IP in response to the client’s request for retransmission, refresh or symbol mapping messages.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.retransmission_request_message = ProtoField.new("Retransmission Request Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.retransmissionrequestmessage", ftypes.STRING, nil, nil, nil, "This message is sent by clients requesting missing messages identified by a sequence number gap. Upon receipt of a valid retransmission request message, the requested message(s) will be sent. The requested message(s) have the same message format and content as the original sent by the system.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.security_status_message = ProtoField.new("Security Status Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.securitystatusmessage", ftypes.STRING, nil, nil, nil, "This message will be sent to inform the subscribers of Trading Halts on the securities traded.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.sequence_number_reset_message = ProtoField.new("Sequence Number Reset Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.sequencenumberresetmessage", ftypes.STRING, nil, nil, nil, "This message is sent to ‘reset’ the Packet Sequence Number at start of day, in response to failures, and so forth. Note that this message will contain a valid sequence number.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.source_time_reference_message = ProtoField.new("Source Time Reference Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.sourcetimereferencemessage", ftypes.STRING, nil, nil, nil, "Time Reference messages are sent only in the production multicast streams and represent the whole number of seconds in UTC time from the Matching Engines. These messages are sent out when required, not during specific time intervals.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.symbol_clear_message = ProtoField.new("Symbol Clear Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.symbolclearmessage", ftypes.STRING, nil, nil, nil, "The following table describes the body fields of a Symbol Clear message. This message is sent by NYSE Euronext in response to issues with a specific symbol, i.e. system problems that corrupt order book, a local failover, or DR situation.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.symbol_index_mapping_message = ProtoField.new("Symbol Index Mapping Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.symbolindexmappingmessage", ftypes.STRING, nil, nil, nil, "This message is sent to Subscribers via TCP/IP or Multicast upon request of the Symbol index mapping. A Binary zero in any field (including ASCII) unless specified represents that the information is not currently available.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.symbol_index_mapping_request_message = ProtoField.new("Symbol Index Mapping Request Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.symbolindexmappingrequestmessage", ftypes.STRING, nil, nil, nil, "This message is sent by Subscribers via TCP/IP requesting the Symbol index mapping")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.trading_session_change_message = ProtoField.new("Trading Session Change Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.tradingsessionchangemessage", ftypes.STRING, nil, nil, nil, "This message is sent in response to a trading session change for a specific symbol. All open order that is not in the same Trading Session should be deleted for that symbol.")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.vendor_mapping_message = ProtoField.new("Vendor Mapping Message", "nyse.arcaequities.arcabook.xdp.v1.9.a.vendormappingmessage", ftypes.STRING, nil, nil, nil, "This message will be sent to inform the subscribers of other vendor symbology that maps to NYSE Symbols")

-- Nyse ArcaEquities ArcaBook Xdp 1.9.a Generated Fields
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.message_index = ProtoField.new("Message Index", "nyse.arcaequities.arcabook.xdp.v1.9.a.messageindex", ftypes.UINT16)
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.timestamp = ProtoField.new("Timestamp", "nyse.arcaequities.arcabook.xdp.v1.9.a.timestamp", ftypes.UINT64)
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.closing_only_clearing_price_calculate = ProtoField.new("Closing Only Clearing Price Calculate", "nyse.arcaequities.arcabook.xdp.v1.9.a.closingonlyclearingpricecalculate", ftypes.DOUBLE)
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.continuous_book_clearing_price_calculate = ProtoField.new("Continuous Book Clearing Price Calculate", "nyse.arcaequities.arcabook.xdp.v1.9.a.continuousbookclearingpricecalculate", ftypes.DOUBLE)
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.prev_close_price_calculate = ProtoField.new("Prev Close Price Calculate", "nyse.arcaequities.arcabook.xdp.v1.9.a.prevclosepricecalculate", ftypes.DOUBLE)
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.price_calculate = ProtoField.new("Price Calculate", "nyse.arcaequities.arcabook.xdp.v1.9.a.pricecalculate", ftypes.DOUBLE)
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.reference_price_calculate = ProtoField.new("Reference Price Calculate", "nyse.arcaequities.arcabook.xdp.v1.9.a.referencepricecalculate", ftypes.DOUBLE)
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.ssr_filing_price_calculate = ProtoField.new("SSR Filing Price Calculate", "nyse.arcaequities.arcabook.xdp.v1.9.a.ssrfilingpricecalculate", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nyse_arcaequities_arcabook_xdp_v1_9_a.experts.undecoded = ProtoExpert.new("nyse.arcaequities.arcabook.xdp.v1.9.a.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.experts.trailing_bytes = ProtoExpert.new("nyse.arcaequities.arcabook.xdp.v1.9.a.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.experts.message_size_too_small = ProtoExpert.new("nyse.arcaequities.arcabook.xdp.v1.9.a.messagesizetoosmall", "Message Size too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.experts.uncounted = ProtoExpert.new("nyse.arcaequities.arcabook.xdp.v1.9.a.uncounted", "Bytes remain past the entries the count states", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Nyse ArcaEquities ArcaBook Xdp 1.9.a Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp_format = 3

-- Prev Close Price Calculate format (true = decimal-scaled, false = raw mantissa)
nyse_arcaequities_arcabook_xdp_v1_9_a.format_decimals = true


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nyse ArcaEquities ArcaBook Xdp 1.9.a Element Dissection Options
show.records = true
show.application_messages = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Nyse ArcaEquities ArcaBook Xdp 1.9.a Show Options
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.resolve_records = Pref.bool("Symbol Index Mapping Message", show.records, "Cache records and resolve cross-packet lookups")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs_changed()

  -- Check if preferences have changed
  if show.records ~= omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.resolve_records then
    show.records = omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.resolve_records
  end
  if show.application_messages ~= omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.show_application_messages then
    show.application_messages = omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.show_application_messages
  end
  if show.headers ~= omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.show_headers then
    show.headers = omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.show_headers
  end
  if show.padding ~= omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.show_padding then
    show.padding = omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.show_padding
  end
  if show.structs ~= omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.show_structs then
    show.structs = omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.show_structs
  end
  if show.indexes ~= omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.show_indexes then
    show.indexes = omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.show_indexes
  end
  if nyse_arcaequities_arcabook_xdp_v1_9_a.format_decimals ~= omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.format_decimals then
    nyse_arcaequities_arcabook_xdp_v1_9_a.format_decimals = omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.format_decimals
  end
  if nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp_format ~= omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.timestamp_format then
    nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp_format = omi_nyse_arcaequities_arcabook_xdp_v1_9_a.prefs.timestamp_format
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
nyse_arcaequities_arcabook_xdp_v1_9_a.conversation = {}
nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.data = function(packet)
  local key = nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.key(packet)
  local data = nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.flows[key]
  if data == nil then
    data = { source_time = { last = nil, frames = {} }, price_scale_code = { last = nil, frames = {} }, symbol_index_mapping_message = {} }
    nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.current = nil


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
-- Nyse ArcaEquities ArcaBook Xdp 1.9.a Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Auction Time: Projected Auction Time (hhmm)

nyse_arcaequities_arcabook_xdp_v1_9_a.auction_time = {}

-- Size: Auction Time
nyse_arcaequities_arcabook_xdp_v1_9_a.auction_time.size = 2

-- Parse: Auction Time
nyse_arcaequities_arcabook_xdp_v1_9_a.auction_time.parse = TvbRange.le_uint

-- Display: Auction Time
nyse_arcaequities_arcabook_xdp_v1_9_a.auction_time.display = function(value)
  local hour = math.floor(value / 100)
  local minute = value % 100

  return string.format("Auction Time: %02d:%02d", hour, minute)
end

-- Dissect: Auction Time
nyse_arcaequities_arcabook_xdp_v1_9_a.auction_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.auction_time.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.auction_time.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.auction_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.auction_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Type: Auction type. For the NYSE / NYSE MKT, the opening imbalance will have an "M"
-- Auction Type.

nyse_arcaequities_arcabook_xdp_v1_9_a.auction_type = {}

-- Size: Auction Type
nyse_arcaequities_arcabook_xdp_v1_9_a.auction_type.size = 1

-- Display: Auction Type
nyse_arcaequities_arcabook_xdp_v1_9_a.auction_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Auction Type: No Value"
  end

  if value == "O" then
    return "Auction Type: Open 4 Am Arca Only (O)"
  end
  if value == "M" then
    return "Auction Type: Market 930 Am (M)"
  end
  if value == "H" then
    return "Auction Type: Halt (H)"
  end
  if value == "C" then
    return "Auction Type: Closing (C)"
  end
  if value == "R" then
    return "Auction Type: Regulatory Imbalance (R)"
  end

  return "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
nyse_arcaequities_arcabook_xdp_v1_9_a.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.auction_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.auction_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Begin Seq Num: The beginning sequence number of the requested range of messages to be
-- retransmitted.

nyse_arcaequities_arcabook_xdp_v1_9_a.begin_seq_num = {}

-- Size: Begin Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.begin_seq_num.size = 4

-- Parse: Begin Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.begin_seq_num.parse = TvbRange.le_uint

-- Display: Begin Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.begin_seq_num.display = function(value)
  return "Begin Seq Num: "..value
end

-- Dissect: Begin Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.begin_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.begin_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.begin_seq_num.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.begin_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.begin_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Channel Id: This field contains the multicast channel ID over which the packet was sent.

nyse_arcaequities_arcabook_xdp_v1_9_a.channel_id = {}

-- Size: Channel Id
nyse_arcaequities_arcabook_xdp_v1_9_a.channel_id.size = 1

-- Parse: Channel Id
nyse_arcaequities_arcabook_xdp_v1_9_a.channel_id.parse = TvbRange.uint

-- Display: Channel Id
nyse_arcaequities_arcabook_xdp_v1_9_a.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
nyse_arcaequities_arcabook_xdp_v1_9_a.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.channel_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.channel_id.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.channel_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Only Clearing Price: This field contains the indicative price against closing only order
-- only. This field is a future enhancement for NYSE Arca and will have a '0' value until such time.
-- This field is not yet implemented and is left as a future release.

nyse_arcaequities_arcabook_xdp_v1_9_a.closing_only_clearing_price = {}

-- Size: Closing Only Clearing Price
nyse_arcaequities_arcabook_xdp_v1_9_a.closing_only_clearing_price.size = 4

-- Parse: Closing Only Clearing Price
nyse_arcaequities_arcabook_xdp_v1_9_a.closing_only_clearing_price.parse = TvbRange.le_uint

-- Display: Closing Only Clearing Price
nyse_arcaequities_arcabook_xdp_v1_9_a.closing_only_clearing_price.display = function(value)
  return "Closing Only Clearing Price: "..value
end

-- Dissect: Closing Only Clearing Price
nyse_arcaequities_arcabook_xdp_v1_9_a.closing_only_clearing_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.closing_only_clearing_price.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.closing_only_clearing_price.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.closing_only_clearing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.closing_only_clearing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Continuous Book Clearing Price: The Continuous Book Clearing Price is defined as the price
-- closest to last sale where imbalance is zero. If a Book Clearing Price is not reached, a zero
-- will be published. This field is a future enhancement for NYSE Arca and will have a '0' value
-- until such time. This field is not yet implemented and is left as a future release.

nyse_arcaequities_arcabook_xdp_v1_9_a.continuous_book_clearing_price = {}

-- Size: Continuous Book Clearing Price
nyse_arcaequities_arcabook_xdp_v1_9_a.continuous_book_clearing_price.size = 4

-- Parse: Continuous Book Clearing Price
nyse_arcaequities_arcabook_xdp_v1_9_a.continuous_book_clearing_price.parse = TvbRange.le_uint

-- Display: Continuous Book Clearing Price
nyse_arcaequities_arcabook_xdp_v1_9_a.continuous_book_clearing_price.display = function(value)
  return "Continuous Book Clearing Price: "..value
end

-- Dissect: Continuous Book Clearing Price
nyse_arcaequities_arcabook_xdp_v1_9_a.continuous_book_clearing_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.continuous_book_clearing_price.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.continuous_book_clearing_price.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.continuous_book_clearing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.continuous_book_clearing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Current Refresh Pkt: This field represents the current refresh packet in the update

nyse_arcaequities_arcabook_xdp_v1_9_a.current_refresh_pkt = {}

-- Size: Current Refresh Pkt
nyse_arcaequities_arcabook_xdp_v1_9_a.current_refresh_pkt.size = 2

-- Parse: Current Refresh Pkt
nyse_arcaequities_arcabook_xdp_v1_9_a.current_refresh_pkt.parse = TvbRange.le_uint

-- Display: Current Refresh Pkt
nyse_arcaequities_arcabook_xdp_v1_9_a.current_refresh_pkt.display = function(value)
  return "Current Refresh Pkt: "..value
end

-- Dissect: Current Refresh Pkt
nyse_arcaequities_arcabook_xdp_v1_9_a.current_refresh_pkt.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.current_refresh_pkt.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.current_refresh_pkt.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.current_refresh_pkt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.current_refresh_pkt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delivery Flag: A flag that indicates whether this is an original, retransmitted, or ‘replayed’
-- message.

nyse_arcaequities_arcabook_xdp_v1_9_a.delivery_flag = {}

-- Size: Delivery Flag
nyse_arcaequities_arcabook_xdp_v1_9_a.delivery_flag.size = 1

-- Parse: Delivery Flag
nyse_arcaequities_arcabook_xdp_v1_9_a.delivery_flag.parse = TvbRange.uint

-- Display: Delivery Flag
nyse_arcaequities_arcabook_xdp_v1_9_a.delivery_flag.labels = {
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

nyse_arcaequities_arcabook_xdp_v1_9_a.delivery_flag.display = function(value)
  return nyse_arcaequities_arcabook_xdp_v1_9_a.delivery_flag.labels[value] or "Delivery Flag: Unknown("..value..")"
end

-- Dissect: Delivery Flag
nyse_arcaequities_arcabook_xdp_v1_9_a.delivery_flag.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.delivery_flag.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.delivery_flag.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.delivery_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.delivery_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Seq Num: The end sequence number of the requested range of messages to be retransmitted.

nyse_arcaequities_arcabook_xdp_v1_9_a.end_seq_num = {}

-- Size: End Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.end_seq_num.size = 4

-- Parse: End Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.end_seq_num.parse = TvbRange.le_uint

-- Display: End Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.end_seq_num.display = function(value)
  return "End Seq Num: "..value
end

-- Dissect: End Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.end_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.end_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.end_seq_num.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.end_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.end_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exchange Code: Exchanges where it is listed

nyse_arcaequities_arcabook_xdp_v1_9_a.exchange_code = {}

-- Size: Exchange Code
nyse_arcaequities_arcabook_xdp_v1_9_a.exchange_code.size = 1

-- Display: Exchange Code
nyse_arcaequities_arcabook_xdp_v1_9_a.exchange_code.display = function(value)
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
  if value == "Z" then
    return "Exchange Code: Bats (Z)"
  end

  return "Exchange Code: Unknown("..value..")"
end

-- Dissect: Exchange Code
nyse_arcaequities_arcabook_xdp_v1_9_a.exchange_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.exchange_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.exchange_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.exchange_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler: This field is reserved for future use

nyse_arcaequities_arcabook_xdp_v1_9_a.filler = {}

-- Size: Filler
nyse_arcaequities_arcabook_xdp_v1_9_a.filler.size = 1

-- Parse: Filler
nyse_arcaequities_arcabook_xdp_v1_9_a.filler.parse = TvbRange.bytes

-- Display: Filler
nyse_arcaequities_arcabook_xdp_v1_9_a.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
nyse_arcaequities_arcabook_xdp_v1_9_a.filler.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.filler.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.filler.parse(range):tohex(false, " ")
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.filler, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Firm Id: This field provides market participant's firm ID

nyse_arcaequities_arcabook_xdp_v1_9_a.firm_id = {}

-- Size: Firm Id
nyse_arcaequities_arcabook_xdp_v1_9_a.firm_id.size = 5

-- Display: Firm Id
nyse_arcaequities_arcabook_xdp_v1_9_a.firm_id.display = function(value)
  return "Firm Id: "..value
end

-- Dissect: Firm Id
nyse_arcaequities_arcabook_xdp_v1_9_a.firm_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.firm_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.firm_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.firm_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Halt Condition

nyse_arcaequities_arcabook_xdp_v1_9_a.halt_condition = {}

-- Size: Halt Condition
nyse_arcaequities_arcabook_xdp_v1_9_a.halt_condition.size = 1

-- Display: Halt Condition
nyse_arcaequities_arcabook_xdp_v1_9_a.halt_condition.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Halt Condition: No Value"
  end

  if value == " " then
    return "Halt Condition: Not Applicable (<whitespace>)"
  end
  if value == "~" then
    return "Halt Condition: Security Not Delayedhalted (~)"
  end
  if value == "A" then
    return "Halt Condition: As Of Update (A)"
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
  if value == "J" then
    return "Halt Condition: Due To Related Security News Dissemination (J)"
  end
  if value == "K" then
    return "Halt Condition: Due To Related Security News Pending (K)"
  end
  if value == "M" then
    return "Halt Condition: Volatility Trading Pause (M)"
  end
  if value == "Q" then
    return "Halt Condition: Due To Related Security (Q)"
  end
  if value == "S" then
    return "Halt Condition: Related Security Not Used (S)"
  end
  if value == "V" then
    return "Halt Condition: In View Of Common (V)"
  end
  if value == "X" then
    return "Halt Condition: Equipment Changeover (X)"
  end
  if value == "Y" then
    return "Halt Condition: Sub Penny Trading (Y)"
  end
  if value == "Z" then
    return "Halt Condition: No Open No Resume (Z)"
  end

  return "Halt Condition: Unknown("..value..")"
end

-- Dissect: Halt Condition
nyse_arcaequities_arcabook_xdp_v1_9_a.halt_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.halt_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.halt_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.halt_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Imbalance Side: This field indicates the side of the imbalance Buy/sell. This field is a future
-- enhancement for NYSE Arca and will have a '0' value until such time. This field is not yet
-- implemented and is left as a future release.

nyse_arcaequities_arcabook_xdp_v1_9_a.imbalance_side = {}

-- Size: Imbalance Side
nyse_arcaequities_arcabook_xdp_v1_9_a.imbalance_side.size = 1

-- Display: Imbalance Side
nyse_arcaequities_arcabook_xdp_v1_9_a.imbalance_side.display = function(value)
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
  if value == 0 then
    return "Imbalance Side: No Value"
  end

  return "Imbalance Side: Unknown("..value..")"
end

-- Dissect: Imbalance Side
nyse_arcaequities_arcabook_xdp_v1_9_a.imbalance_side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.imbalance_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.imbalance_side.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 and range:raw() ~= "\32" then
    display = "Imbalance Side: No Value"
  end

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.imbalance_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Seq Num: This field contains the last sequence number sent on the feed. The refresh is the
-- state of the book as of this sequence number.

nyse_arcaequities_arcabook_xdp_v1_9_a.last_seq_num = {}

-- Size: Last Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.last_seq_num.size = 4

-- Parse: Last Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.last_seq_num.parse = TvbRange.le_uint

-- Display: Last Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.last_seq_num.display = function(value)
  return "Last Seq Num: "..value
end

-- Dissect: Last Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.last_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.last_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.last_seq_num.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.last_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.last_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Symbol Seq Num: This field contains the last symbol sequence number sent on the feed. The
-- refresh is the symbol state of the book as of this sequence number.

nyse_arcaequities_arcabook_xdp_v1_9_a.last_symbol_seq_num = {}

-- Size: Last Symbol Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.last_symbol_seq_num.size = 4

-- Parse: Last Symbol Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.last_symbol_seq_num.parse = TvbRange.le_uint

-- Display: Last Symbol Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.last_symbol_seq_num.display = function(value)
  return "Last Symbol Seq Num: "..value
end

-- Dissect: Last Symbol Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.last_symbol_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.last_symbol_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.last_symbol_seq_num.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.last_symbol_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.last_symbol_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Id: ID of the Originating Market

nyse_arcaequities_arcabook_xdp_v1_9_a.market_id = {}

-- Size: Market Id
nyse_arcaequities_arcabook_xdp_v1_9_a.market_id.size = 2

-- Parse: Market Id
nyse_arcaequities_arcabook_xdp_v1_9_a.market_id.parse = TvbRange.le_uint

-- Display: Market Id
nyse_arcaequities_arcabook_xdp_v1_9_a.market_id.labels = {
  [1] = "Market Id: Nyse Cash (1)",
  [2] = "Market Id: Europe Cash (2)",
  [3] = "Market Id: Nyse Arca Cash (3)",
  [4] = "Market Id: Nyse Arca Options (4)",
  [5] = "Market Id: Nyse Arca Bonds (5)",
  [6] = "Market Id: Arca Edge (6)",
  [7] = "Market Id: Liffe (7)",
  [8] = "Market Id: Nyse Amex Options (8)",
  [9] = "Market Id: Nyse Mkt Cash (9)",
}

nyse_arcaequities_arcabook_xdp_v1_9_a.market_id.display = function(value)
  return nyse_arcaequities_arcabook_xdp_v1_9_a.market_id.labels[value] or "Market Id: Unknown("..value..")"
end

-- Dissect: Market Id
nyse_arcaequities_arcabook_xdp_v1_9_a.market_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.market_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.market_id.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.market_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.market_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Imbalance Qty: This field indicates the total market order imbalance at the reference
-- price. For NYSE Arca, positive or negative Imbalance Quantities denote a Buy or Sell imbalance,
-- respectively.

nyse_arcaequities_arcabook_xdp_v1_9_a.market_imbalance_qty = {}

-- Size: Market Imbalance Qty
nyse_arcaequities_arcabook_xdp_v1_9_a.market_imbalance_qty.size = 4

-- Parse: Market Imbalance Qty
nyse_arcaequities_arcabook_xdp_v1_9_a.market_imbalance_qty.parse = TvbRange.le_int

-- Display: Market Imbalance Qty
nyse_arcaequities_arcabook_xdp_v1_9_a.market_imbalance_qty.display = function(value)
  return "Market Imbalance Qty: "..value
end

-- Dissect: Market Imbalance Qty
nyse_arcaequities_arcabook_xdp_v1_9_a.market_imbalance_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.market_imbalance_qty.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.market_imbalance_qty.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.market_imbalance_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.market_imbalance_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Count: The number of messages in this packet

nyse_arcaequities_arcabook_xdp_v1_9_a.message_count = {}

-- Size: Message Count
nyse_arcaequities_arcabook_xdp_v1_9_a.message_count.size = 1

-- Parse: Message Count
nyse_arcaequities_arcabook_xdp_v1_9_a.message_count.parse = TvbRange.uint

-- Display: Message Count
nyse_arcaequities_arcabook_xdp_v1_9_a.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nyse_arcaequities_arcabook_xdp_v1_9_a.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.message_count.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.message_count.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Size: The size of this message in bytes

nyse_arcaequities_arcabook_xdp_v1_9_a.message_size = {}

-- Size: Message Size
nyse_arcaequities_arcabook_xdp_v1_9_a.message_size.size = 2

-- Parse: Message Size
nyse_arcaequities_arcabook_xdp_v1_9_a.message_size.parse = TvbRange.le_uint

-- Display: Message Size
nyse_arcaequities_arcabook_xdp_v1_9_a.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
nyse_arcaequities_arcabook_xdp_v1_9_a.message_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.message_size.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.message_size.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.message_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: The type of this message

nyse_arcaequities_arcabook_xdp_v1_9_a.message_type = {}

-- Size: Message Type
nyse_arcaequities_arcabook_xdp_v1_9_a.message_type.size = 2

-- Parse: Message Type
nyse_arcaequities_arcabook_xdp_v1_9_a.message_type.parse = TvbRange.le_uint

-- Display: Message Type
nyse_arcaequities_arcabook_xdp_v1_9_a.message_type.labels = {
  [1] = "Message Type: Sequence Number Reset Message (1)",
  [2] = "Message Type: Source Time Reference Message (2)",
  [12] = "Message Type: Heartbeat Response Message (12)",
  [10] = "Message Type: Retransmission Request Message (10)",
  [15] = "Message Type: Refresh Request Message (15)",
  [11] = "Message Type: Request Response Message (11)",
  [13] = "Message Type: Symbol Index Mapping Request Message (13)",
  [3] = "Message Type: Symbol Index Mapping Message (3)",
  [4] = "Message Type: Vendor Mapping Message (4)",
  [31] = "Message Type: Message Unavailable Message (31)",
  [32] = "Message Type: Symbol Clear Message (32)",
  [33] = "Message Type: Trading Session Change Message (33)",
  [34] = "Message Type: Security Status Message (34)",
  [35] = "Message Type: Refresh Header Message (35)",
  [100] = "Message Type: Add Order Message (100)",
  [107] = "Message Type: Attributed Add Order Message (107)",
  [101] = "Message Type: Modify Order Message (101)",
  [102] = "Message Type: Delete Order Message (102)",
  [103] = "Message Type: Execution Message (103)",
  [106] = "Message Type: Add Order Refresh Message (106)",
  [108] = "Message Type: Attributed Add Order Refresh Message (108)",
  [105] = "Message Type: Imbalance Message (105)",
}

nyse_arcaequities_arcabook_xdp_v1_9_a.message_type.display = function(value)
  return nyse_arcaequities_arcabook_xdp_v1_9_a.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nyse_arcaequities_arcabook_xdp_v1_9_a.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.message_type.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.message_type.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nanoseconds: The nanosecond offset from the Send Time

nyse_arcaequities_arcabook_xdp_v1_9_a.nanoseconds = {}

-- Size: Nanoseconds
nyse_arcaequities_arcabook_xdp_v1_9_a.nanoseconds.size = 4

-- Parse: Nanoseconds
nyse_arcaequities_arcabook_xdp_v1_9_a.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
nyse_arcaequities_arcabook_xdp_v1_9_a.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
nyse_arcaequities_arcabook_xdp_v1_9_a.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.nanoseconds.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.nanoseconds.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Next Source Seq Num: This field contains the source sequence number value that the recipient
-- should expect in the immediately succeeding data packet for the specific symbol

nyse_arcaequities_arcabook_xdp_v1_9_a.next_source_seq_num = {}

-- Size: Next Source Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.next_source_seq_num.size = 4

-- Parse: Next Source Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.next_source_seq_num.parse = TvbRange.le_uint

-- Display: Next Source Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.next_source_seq_num.display = function(value)
  return "Next Source Seq Num: "..value
end

-- Dissect: Next Source Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.next_source_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.next_source_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.next_source_seq_num.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.next_source_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.next_source_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: The Order ID identifies a unique order.

nyse_arcaequities_arcabook_xdp_v1_9_a.order_id = {}

-- Size: Order Id
nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.size = 4

-- Parse: Order Id
nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.parse = TvbRange.le_uint

-- Display: Order Id
nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Idgtc Indicator: This field specifies if Trade Order ID is a GTC order

nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator = {}

-- Size: Order Idgtc Indicator
nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.size = 1

-- Parse: Order Idgtc Indicator
nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.parse = TvbRange.uint

-- Display: Order Idgtc Indicator
nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.labels = {
  [0] = "Order Idgtc Indicator: Day Order (0)",
  [1] = "Order Idgtc Indicator: Gtc Order (1)",
}

nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.display = function(value)
  return nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.labels[value] or "Order Idgtc Indicator: Unknown("..value..")"
end

-- Dissect: Order Idgtc Indicator
nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.order_idgtc_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Size: The size of the packet in bytes, including this 16 byte packet header

nyse_arcaequities_arcabook_xdp_v1_9_a.packet_size = {}

-- Size: Packet Size
nyse_arcaequities_arcabook_xdp_v1_9_a.packet_size.size = 2

-- Parse: Packet Size
nyse_arcaequities_arcabook_xdp_v1_9_a.packet_size.parse = TvbRange.le_uint

-- Display: Packet Size
nyse_arcaequities_arcabook_xdp_v1_9_a.packet_size.display = function(value)
  return "Packet Size: "..value
end

-- Dissect: Packet Size
nyse_arcaequities_arcabook_xdp_v1_9_a.packet_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.packet_size.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.packet_size.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.packet_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.packet_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Paired Qty: This field contains the paired off quantity at the reference price point

nyse_arcaequities_arcabook_xdp_v1_9_a.paired_qty = {}

-- Size: Paired Qty
nyse_arcaequities_arcabook_xdp_v1_9_a.paired_qty.size = 4

-- Parse: Paired Qty
nyse_arcaequities_arcabook_xdp_v1_9_a.paired_qty.parse = TvbRange.le_uint

-- Display: Paired Qty
nyse_arcaequities_arcabook_xdp_v1_9_a.paired_qty.display = function(value)
  return "Paired Qty: "..value
end

-- Dissect: Paired Qty
nyse_arcaequities_arcabook_xdp_v1_9_a.paired_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.paired_qty.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.paired_qty.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.paired_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.paired_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Prev Close Price: This field contains the previous day's closing price for the security.

nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_price = {}

-- Size: Prev Close Price
nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_price.size = 4

-- Parse: Prev Close Price
nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_price.parse = TvbRange.le_uint

-- Display: Prev Close Price
nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_price.display = function(value)
  return "Prev Close Price: "..value
end

-- Dissect: Prev Close Price
nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_price.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_price.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.prev_close_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Prev Close Volume: This field contains the previous day's closing volume for the security.

nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_volume = {}

-- Size: Prev Close Volume
nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_volume.size = 4

-- Parse: Prev Close Volume
nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_volume.parse = TvbRange.le_uint

-- Display: Prev Close Volume
nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_volume.display = function(value)
  return "Prev Close Volume: "..value
end

-- Dissect: Prev Close Volume
nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_volume.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_volume.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.prev_close_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: This field contains the price point. Use the Price scale from the symbol-mapping index.

nyse_arcaequities_arcabook_xdp_v1_9_a.price = {}

-- Size: Price
nyse_arcaequities_arcabook_xdp_v1_9_a.price.size = 4

-- Parse: Price
nyse_arcaequities_arcabook_xdp_v1_9_a.price.parse = TvbRange.le_uint

-- Display: Price
nyse_arcaequities_arcabook_xdp_v1_9_a.price.display = function(value)
  return "Price: "..value
end

-- Dissect: Price
nyse_arcaequities_arcabook_xdp_v1_9_a.price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.price.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.price.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Resolution: All Penny, Penny/Nickel, Nickel/Dime

nyse_arcaequities_arcabook_xdp_v1_9_a.price_resolution = {}

-- Size: Price Resolution
nyse_arcaequities_arcabook_xdp_v1_9_a.price_resolution.size = 1

-- Parse: Price Resolution
nyse_arcaequities_arcabook_xdp_v1_9_a.price_resolution.parse = TvbRange.uint

-- Display: Price Resolution
nyse_arcaequities_arcabook_xdp_v1_9_a.price_resolution.labels = {
  [0] = "Price Resolution: All Penny (0)",
  [1] = "Price Resolution: Penny Nickel (1)",
  [5] = "Price Resolution: Nickel Dime (5)",
}

nyse_arcaequities_arcabook_xdp_v1_9_a.price_resolution.display = function(value)
  return nyse_arcaequities_arcabook_xdp_v1_9_a.price_resolution.labels[value] or "Price Resolution: Unknown("..value..")"
end

-- Dissect: Price Resolution
nyse_arcaequities_arcabook_xdp_v1_9_a.price_resolution.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.price_resolution.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.price_resolution.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.price_resolution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.price_resolution, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Scale Code: Price scale for price conversion of the symbol.

nyse_arcaequities_arcabook_xdp_v1_9_a.price_scale_code = {}

-- Size: Price Scale Code
nyse_arcaequities_arcabook_xdp_v1_9_a.price_scale_code.size = 1

-- Parse: Price Scale Code
nyse_arcaequities_arcabook_xdp_v1_9_a.price_scale_code.parse = TvbRange.uint

-- Store: Price Scale Code
nyse_arcaequities_arcabook_xdp_v1_9_a.price_scale_code.current = nil

-- Generated: Price Scale Code
nyse_arcaequities_arcabook_xdp_v1_9_a.price_scale_code.generated = function(value, range, packet, parent)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.price_scale_code.display(value)
  local price_scale_code = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.price_scale_code, range, value, display)
  tree.set_generated(price_scale_code)
end

-- Display: Price Scale Code
nyse_arcaequities_arcabook_xdp_v1_9_a.price_scale_code.display = function(value)
  return "Price Scale Code: "..value
end

-- Dissect: Price Scale Code
nyse_arcaequities_arcabook_xdp_v1_9_a.price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.price_scale_code.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.price_scale_code.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.price_scale_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Id: The product ID used in the XDP header to identify the NYSE Euronext feed.

nyse_arcaequities_arcabook_xdp_v1_9_a.product_id = {}

-- Size: Product Id
nyse_arcaequities_arcabook_xdp_v1_9_a.product_id.size = 1

-- Parse: Product Id
nyse_arcaequities_arcabook_xdp_v1_9_a.product_id.parse = TvbRange.uint

-- Display: Product Id
nyse_arcaequities_arcabook_xdp_v1_9_a.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
nyse_arcaequities_arcabook_xdp_v1_9_a.product_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.product_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.product_id.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.product_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reason Code: Modify Reason: 5 - Change (lost position in book), 6 - Routed (keep position in
-- book), 7 - Modify Fill keep position. Reason Code 7 not applicable to NYSE or NYSE MKT. This
-- field is left as a future enhancement. The default value is currently set as 0, which has no
-- underlying meaning.

nyse_arcaequities_arcabook_xdp_v1_9_a.reason_code = {}

-- Size: Reason Code
nyse_arcaequities_arcabook_xdp_v1_9_a.reason_code.size = 1

-- Parse: Reason Code
nyse_arcaequities_arcabook_xdp_v1_9_a.reason_code.parse = TvbRange.uint

-- Display: Reason Code
nyse_arcaequities_arcabook_xdp_v1_9_a.reason_code.display = function(value)
  return "Reason Code: "..value
end

-- Dissect: Reason Code
nyse_arcaequities_arcabook_xdp_v1_9_a.reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.reason_code.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.reason_code.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.reason_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Price: The Reference Price is the Last Sale if the last sale is at or between the
-- current best quote. Otherwise the Reference Price is the Bid Price if last sale is lower than Bid
-- price, or the Offer price if last sale is higher than Offer price.

nyse_arcaequities_arcabook_xdp_v1_9_a.reference_price = {}

-- Size: Reference Price
nyse_arcaequities_arcabook_xdp_v1_9_a.reference_price.size = 4

-- Parse: Reference Price
nyse_arcaequities_arcabook_xdp_v1_9_a.reference_price.parse = TvbRange.le_uint

-- Display: Reference Price
nyse_arcaequities_arcabook_xdp_v1_9_a.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Dissect: Reference Price
nyse_arcaequities_arcabook_xdp_v1_9_a.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.reference_price.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.reference_price.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.reference_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request Seq Num: This field contains the request message sequence number assigned by the client.
-- It is used by the client to couple the request with the response message.

nyse_arcaequities_arcabook_xdp_v1_9_a.request_seq_num = {}

-- Size: Request Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.request_seq_num.size = 4

-- Parse: Request Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.request_seq_num.parse = TvbRange.le_uint

-- Display: Request Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.request_seq_num.display = function(value)
  return "Request Seq Num: "..value
end

-- Dissect: Request Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.request_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.request_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.request_seq_num.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.request_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.request_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Retransmit Method: This field identifies the Retransmission method for the symbol index mapping.
-- Valid values:

nyse_arcaequities_arcabook_xdp_v1_9_a.retransmit_method = {}

-- Size: Retransmit Method
nyse_arcaequities_arcabook_xdp_v1_9_a.retransmit_method.size = 1

-- Parse: Retransmit Method
nyse_arcaequities_arcabook_xdp_v1_9_a.retransmit_method.parse = TvbRange.uint

-- Display: Retransmit Method
nyse_arcaequities_arcabook_xdp_v1_9_a.retransmit_method.labels = {
  [0] = "Retransmit Method: Retransmit Via Udp (0)",
}

nyse_arcaequities_arcabook_xdp_v1_9_a.retransmit_method.display = function(value)
  return nyse_arcaequities_arcabook_xdp_v1_9_a.retransmit_method.labels[value] or "Retransmit Method: Unknown("..value..")"
end

-- Dissect: Retransmit Method
nyse_arcaequities_arcabook_xdp_v1_9_a.retransmit_method.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.retransmit_method.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.retransmit_method.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.retransmit_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.retransmit_method, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Round Lot: Round Lot Accepted

nyse_arcaequities_arcabook_xdp_v1_9_a.round_lot = {}

-- Size: Round Lot
nyse_arcaequities_arcabook_xdp_v1_9_a.round_lot.size = 1

-- Display: Round Lot
nyse_arcaequities_arcabook_xdp_v1_9_a.round_lot.display = function(value)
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
nyse_arcaequities_arcabook_xdp_v1_9_a.round_lot.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.round_lot.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.round_lot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.round_lot, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seconds: The time when this packet was published to the multicast channel, in seconds since Jan
-- 1, 1970 00:00:00 UTC.

nyse_arcaequities_arcabook_xdp_v1_9_a.seconds = {}

-- Size: Seconds
nyse_arcaequities_arcabook_xdp_v1_9_a.seconds.size = 4

-- Parse: Seconds
nyse_arcaequities_arcabook_xdp_v1_9_a.seconds.parse = TvbRange.le_uint

-- Dissect: Seconds
nyse_arcaequities_arcabook_xdp_v1_9_a.seconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.seconds.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.seconds
  if nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp_format == 3 then field = omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Status: Halt Status Codes and Short Sale Restriction Codes. Note: For NYSE Arca, only
-- the following values are valid: '4', '5' and 'E'.

nyse_arcaequities_arcabook_xdp_v1_9_a.security_status = {}

-- Size: Security Status
nyse_arcaequities_arcabook_xdp_v1_9_a.security_status.size = 1

-- Display: Security Status
nyse_arcaequities_arcabook_xdp_v1_9_a.security_status.display = function(value)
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
  if value == "~" then
    return "Security Status: No Short Sale In Effect (~)"
  end
  if value == "E" then
    return "Security Status: Short Sale Restriction In Effect (E)"
  end

  return "Security Status: Unknown("..value..")"
end

-- Dissect: Security Status
nyse_arcaequities_arcabook_xdp_v1_9_a.security_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.security_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.security_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Type: Type of Security

nyse_arcaequities_arcabook_xdp_v1_9_a.security_type = {}

-- Size: Security Type
nyse_arcaequities_arcabook_xdp_v1_9_a.security_type.size = 1

-- Display: Security Type
nyse_arcaequities_arcabook_xdp_v1_9_a.security_type.display = function(value)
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
    return "Security Type: American Depositary Shares (H)"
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
    return "Security Type: Units (U)"
  end
  if value == "W" then
    return "Security Type: Warrant (W)"
  end

  return "Security Type: Unknown("..value..")"
end

-- Dissect: Security Type
nyse_arcaequities_arcabook_xdp_v1_9_a.security_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.security_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.security_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: The message sequence number of the first message in this packet

nyse_arcaequities_arcabook_xdp_v1_9_a.sequence_number = {}

-- Size: Sequence Number
nyse_arcaequities_arcabook_xdp_v1_9_a.sequence_number.size = 4

-- Parse: Sequence Number
nyse_arcaequities_arcabook_xdp_v1_9_a.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
nyse_arcaequities_arcabook_xdp_v1_9_a.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nyse_arcaequities_arcabook_xdp_v1_9_a.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.sequence_number.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.sequence_number.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: This field indicates the side of the order Buy/Sell.

nyse_arcaequities_arcabook_xdp_v1_9_a.side = {}

-- Size: Side
nyse_arcaequities_arcabook_xdp_v1_9_a.side.size = 1

-- Display: Side
nyse_arcaequities_arcabook_xdp_v1_9_a.side.display = function(value)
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
nyse_arcaequities_arcabook_xdp_v1_9_a.side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Id: This field represents the name of the source requesting retransmission. This field is
-- 9 characters, null terminated.

nyse_arcaequities_arcabook_xdp_v1_9_a.source_id = {}

-- Size: Source Id
nyse_arcaequities_arcabook_xdp_v1_9_a.source_id.size = 10

-- Display: Source Id
nyse_arcaequities_arcabook_xdp_v1_9_a.source_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Source Id: No Value"
  end

  return "Source Id: "..value
end

-- Dissect: Source Id
nyse_arcaequities_arcabook_xdp_v1_9_a.source_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.source_id.size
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

  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.source_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.source_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Time: This field specifies the time when the msg was generated in the order book. The
-- number represents the number of seconds in UTC time (EPOCH)

nyse_arcaequities_arcabook_xdp_v1_9_a.source_time = {}

-- Size: Source Time
nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.size = 4

-- Parse: Source Time
nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.parse = TvbRange.le_uint

-- Store: Source Time
nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.current = nil

-- Generated: Source Time
nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.source_time
  if nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp_format == 3 then field = omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.source_time_utc end
  local source_time = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(source_time)
end

-- Dissect: Source Time
nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.source_time
  if nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp_format == 3 then field = omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.source_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Time Ns: This field represents the nanosecond offset from the time reference second in UTC
-- time (EPOCH)

nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns = {}

-- Size: Source Time Ns
nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.size = 4

-- Parse: Source Time Ns
nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.parse = TvbRange.le_uint

-- Display: Source Time Ns
nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.display = function(value)
  return "Source Time Ns: "..value
end

-- Dissect: Source Time Ns
nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.source_time_ns, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ssr Filing Price: This field contains the SSR Filing Price, the price at which Sell Short
-- interest will be filed in the matching in the event a Sell Short Restriction is in effect for the
-- security. It is based on the National Best Bid at 9:30am and remains static after it has been
-- determined. This field is a future enhancement for NYSE Arca and will have a '0' value until such
-- time. This field is not yet implemented and is left as a future release.

nyse_arcaequities_arcabook_xdp_v1_9_a.ssr_filing_price = {}

-- Size: Ssr Filing Price
nyse_arcaequities_arcabook_xdp_v1_9_a.ssr_filing_price.size = 4

-- Parse: Ssr Filing Price
nyse_arcaequities_arcabook_xdp_v1_9_a.ssr_filing_price.parse = TvbRange.le_uint

-- Display: Ssr Filing Price
nyse_arcaequities_arcabook_xdp_v1_9_a.ssr_filing_price.display = function(value)
  return "Ssr Filing Price: "..value
end

-- Dissect: Ssr Filing Price
nyse_arcaequities_arcabook_xdp_v1_9_a.ssr_filing_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.ssr_filing_price.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.ssr_filing_price.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.ssr_filing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.ssr_filing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status: This is a flag that indicates the reason why the request was rejected. Valid values:

nyse_arcaequities_arcabook_xdp_v1_9_a.status = {}

-- Size: Status
nyse_arcaequities_arcabook_xdp_v1_9_a.status.size = 1

-- Display: Status
nyse_arcaequities_arcabook_xdp_v1_9_a.status.display = function(value)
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
    return "Status: Rejected Due To Invalid Sequence Range (2)"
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
nyse_arcaequities_arcabook_xdp_v1_9_a.status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: This field contains the full symbol in NYSE Symbology. A sequence of characters
-- representing the symbol, padded with NULLs.

nyse_arcaequities_arcabook_xdp_v1_9_a.symbol = {}

-- Size: Symbol
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol.size = 11

-- Display: Symbol
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol.size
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

  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Index: This field identifies the numerical representation of the symbol.

nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index = {}

-- Size: Symbol Index
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.size = 4

-- Parse: Symbol Index
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.parse = TvbRange.le_uint

-- Lookup: Symbol Index
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.lookup = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.display(value, buffer, offset, packet, parent)

  if not show.records then
    nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_message.current = nil
    tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.symbol_index, range, value, display)

    return offset + length, value
  end

  -- Lookup Symbol Index Mapping Message record
  local record = nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.current.symbol_index_mapping_message[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_message.current = record

  local field_tree = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.symbol_index, range, value, display)

  if record ~= nil then
    if record.symbol ~= nil then
      local entry_symbol = tree.add(field_tree, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.symbol, record.symbol)
      tree.set_generated(entry_symbol)
    end
    if record.price_scale_code ~= nil then
      local entry_price_scale_code = tree.add(field_tree, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.price_scale_code, record.price_scale_code)
      tree.set_generated(entry_price_scale_code)
    end
  end

  return offset + length, value, record
end

-- Display: Symbol Index
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.display = function(value)
  return "Symbol Index: "..value
end

-- Dissect: Symbol Index
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.symbol_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Seq Num: This field contains the symbol sequence number

nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num = {}

-- Size: Symbol Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.size = 4

-- Parse: Symbol Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.parse = TvbRange.le_uint

-- Display: Symbol Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.display = function(value)
  return "Symbol Seq Num: "..value
end

-- Dissect: Symbol Seq Num
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.symbol_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- System Id: ID of the Originating System. This field is not yet applicable to the NYSE & NYSE MKT
-- equities market

nyse_arcaequities_arcabook_xdp_v1_9_a.system_id = {}

-- Size: System Id
nyse_arcaequities_arcabook_xdp_v1_9_a.system_id.size = 1

-- Parse: System Id
nyse_arcaequities_arcabook_xdp_v1_9_a.system_id.parse = TvbRange.uint

-- Display: System Id
nyse_arcaequities_arcabook_xdp_v1_9_a.system_id.display = function(value)
  return "System Id: "..value
end

-- Dissect: System Id
nyse_arcaequities_arcabook_xdp_v1_9_a.system_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.system_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.system_id.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.system_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.system_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Imbalance Qty: This field contains the total imbalance quantity at the reference price
-- point. For NYSE Arca, positive or negative Imbalance Quantities denote a Buy or Sell imbalance,
-- respectively.

nyse_arcaequities_arcabook_xdp_v1_9_a.total_imbalance_qty = {}

-- Size: Total Imbalance Qty
nyse_arcaequities_arcabook_xdp_v1_9_a.total_imbalance_qty.size = 4

-- Parse: Total Imbalance Qty
nyse_arcaequities_arcabook_xdp_v1_9_a.total_imbalance_qty.parse = TvbRange.le_int

-- Display: Total Imbalance Qty
nyse_arcaequities_arcabook_xdp_v1_9_a.total_imbalance_qty.display = function(value)
  return "Total Imbalance Qty: "..value
end

-- Dissect: Total Imbalance Qty
nyse_arcaequities_arcabook_xdp_v1_9_a.total_imbalance_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.total_imbalance_qty.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.total_imbalance_qty.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.total_imbalance_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.total_imbalance_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Refresh Pkts: This field represents the total number of refresh packets you should expect
-- in the update

nyse_arcaequities_arcabook_xdp_v1_9_a.total_refresh_pkts = {}

-- Size: Total Refresh Pkts
nyse_arcaequities_arcabook_xdp_v1_9_a.total_refresh_pkts.size = 2

-- Parse: Total Refresh Pkts
nyse_arcaequities_arcabook_xdp_v1_9_a.total_refresh_pkts.parse = TvbRange.le_uint

-- Display: Total Refresh Pkts
nyse_arcaequities_arcabook_xdp_v1_9_a.total_refresh_pkts.display = function(value)
  return "Total Refresh Pkts: "..value
end

-- Dissect: Total Refresh Pkts
nyse_arcaequities_arcabook_xdp_v1_9_a.total_refresh_pkts.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.total_refresh_pkts.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.total_refresh_pkts.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.total_refresh_pkts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.total_refresh_pkts, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Id: The TradeID identifies a unique transaction in the matching engine and allows clients
-- to correlate execution reports to the last sale.

nyse_arcaequities_arcabook_xdp_v1_9_a.trade_id = {}

-- Size: Trade Id
nyse_arcaequities_arcabook_xdp_v1_9_a.trade_id.size = 4

-- Parse: Trade Id
nyse_arcaequities_arcabook_xdp_v1_9_a.trade_id.parse = TvbRange.le_uint

-- Display: Trade Id
nyse_arcaequities_arcabook_xdp_v1_9_a.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
nyse_arcaequities_arcabook_xdp_v1_9_a.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.trade_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.trade_id.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Session: Trading sessions the order is eligible for. For NYSE and NYSE MKT, only 2 is
-- applicable.

nyse_arcaequities_arcabook_xdp_v1_9_a.trade_session = {}

-- Size: Trade Session
nyse_arcaequities_arcabook_xdp_v1_9_a.trade_session.size = 1

-- Parse: Trade Session
nyse_arcaequities_arcabook_xdp_v1_9_a.trade_session.parse = TvbRange.uint

-- Display: Trade Session
nyse_arcaequities_arcabook_xdp_v1_9_a.trade_session.labels = {
  [1] = "Trade Session: Ok For Morning Hours (1)",
  [2] = "Trade Session: Ok For National Hours Core (2)",
  [3] = "Trade Session: Ok For Morning And Core (3)",
  [4] = "Trade Session: Ok For Late Hours (4)",
  [6] = "Trade Session: Ok For Core And Late (6)",
  [7] = "Trade Session: Ok For Morning Core And Late (7)",
}

nyse_arcaequities_arcabook_xdp_v1_9_a.trade_session.display = function(value)
  return nyse_arcaequities_arcabook_xdp_v1_9_a.trade_session.labels[value] or "Trade Session: Unknown("..value..")"
end

-- Dissect: Trade Session
nyse_arcaequities_arcabook_xdp_v1_9_a.trade_session.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.trade_session.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.trade_session.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.trade_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.trade_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Uot: Lot Size requirement.

nyse_arcaequities_arcabook_xdp_v1_9_a.uot = {}

-- Size: Uot
nyse_arcaequities_arcabook_xdp_v1_9_a.uot.size = 2

-- Parse: Uot
nyse_arcaequities_arcabook_xdp_v1_9_a.uot.parse = TvbRange.le_uint

-- Display: Uot
nyse_arcaequities_arcabook_xdp_v1_9_a.uot.display = function(value)
  return "Uot: "..value
end

-- Dissect: Uot
nyse_arcaequities_arcabook_xdp_v1_9_a.uot.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.uot.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.uot.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.uot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.uot, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vendor: This field identifies which vendor this mapping applies to:

nyse_arcaequities_arcabook_xdp_v1_9_a.vendor = {}

-- Size: Vendor
nyse_arcaequities_arcabook_xdp_v1_9_a.vendor.size = 1

-- Parse: Vendor
nyse_arcaequities_arcabook_xdp_v1_9_a.vendor.parse = TvbRange.uint

-- Display: Vendor
nyse_arcaequities_arcabook_xdp_v1_9_a.vendor.labels = {
  [0] = "Vendor: Comstock (0)",
  [1] = "Vendor: Bloomberg (1)",
}

nyse_arcaequities_arcabook_xdp_v1_9_a.vendor.display = function(value)
  return nyse_arcaequities_arcabook_xdp_v1_9_a.vendor.labels[value] or "Vendor: Unknown("..value..")"
end

-- Dissect: Vendor
nyse_arcaequities_arcabook_xdp_v1_9_a.vendor.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.vendor.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.vendor.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.vendor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.vendor, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vendor Id: See Vendor Mapping Table below

nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_id = {}

-- Size: Vendor Id
nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_id.size = 8

-- Parse: Vendor Id
nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_id.parse = TvbRange.le_uint64

-- Display: Vendor Id
nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_id.display = function(value)
  return "Vendor Id: "..value
end

-- Dissect: Vendor Id
nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_id.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.vendor_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vendor Id 2: See Vendor Mapping Table below

nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_id_2 = {}

-- Size: Vendor Id 2
nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_id_2.size = 20

-- Display: Vendor Id 2
nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_id_2.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Vendor Id 2: No Value"
  end

  return "Vendor Id 2: "..value
end

-- Dissect: Vendor Id 2
nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_id_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_id_2.size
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

  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_id_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.vendor_id_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume: This field contains the order quantity in shares.

nyse_arcaequities_arcabook_xdp_v1_9_a.volume = {}

-- Size: Volume
nyse_arcaequities_arcabook_xdp_v1_9_a.volume.size = 4

-- Parse: Volume
nyse_arcaequities_arcabook_xdp_v1_9_a.volume.parse = TvbRange.le_uint

-- Display: Volume
nyse_arcaequities_arcabook_xdp_v1_9_a.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nyse_arcaequities_arcabook_xdp_v1_9_a.volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.volume.size
  local range = buffer(offset, length)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.volume.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Only Clearing Price Calculate

nyse_arcaequities_arcabook_xdp_v1_9_a.closing_only_clearing_price_calculate = {}

-- Display: Closing Only Clearing Price Calculate
nyse_arcaequities_arcabook_xdp_v1_9_a.closing_only_clearing_price_calculate.display = function(value)
  return "Closing Only Clearing Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Closing Only Clearing Price Calculate
nyse_arcaequities_arcabook_xdp_v1_9_a.closing_only_clearing_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.closing_only_clearing_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.closing_only_clearing_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.closing_only_clearing_price_calculate, range, value, display)
  local mantissa_display = nyse_arcaequities_arcabook_xdp_v1_9_a.closing_only_clearing_price.display(mantissa)

  tree.add(field_tree, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.closing_only_clearing_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Closing Only Clearing Price Calculate
nyse_arcaequities_arcabook_xdp_v1_9_a.closing_only_clearing_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_arcaequities_arcabook_xdp_v1_9_a.format_decimals then
    local record = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_arcaequities_arcabook_xdp_v1_9_a.closing_only_clearing_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_arcaequities_arcabook_xdp_v1_9_a.closing_only_clearing_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Continuous Book Clearing Price Calculate

nyse_arcaequities_arcabook_xdp_v1_9_a.continuous_book_clearing_price_calculate = {}

-- Display: Continuous Book Clearing Price Calculate
nyse_arcaequities_arcabook_xdp_v1_9_a.continuous_book_clearing_price_calculate.display = function(value)
  return "Continuous Book Clearing Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Continuous Book Clearing Price Calculate
nyse_arcaequities_arcabook_xdp_v1_9_a.continuous_book_clearing_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.continuous_book_clearing_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.continuous_book_clearing_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.continuous_book_clearing_price_calculate, range, value, display)
  local mantissa_display = nyse_arcaequities_arcabook_xdp_v1_9_a.continuous_book_clearing_price.display(mantissa)

  tree.add(field_tree, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.continuous_book_clearing_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Continuous Book Clearing Price Calculate
nyse_arcaequities_arcabook_xdp_v1_9_a.continuous_book_clearing_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_arcaequities_arcabook_xdp_v1_9_a.format_decimals then
    local record = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_arcaequities_arcabook_xdp_v1_9_a.continuous_book_clearing_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_arcaequities_arcabook_xdp_v1_9_a.continuous_book_clearing_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Prev Close Price Calculate

nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_price_calculate = {}

-- Display: Prev Close Price Calculate
nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_price_calculate.display = function(value)
  return "Prev Close Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Prev Close Price Calculate
nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_price_calculate.composite = function(buffer, offset, stored_price_scale_code, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ stored_price_scale_code)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.prev_close_price_calculate, range, value, display)
  local mantissa_display = nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_price.display(mantissa)

  tree.add(field_tree, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.prev_close_price, range, mantissa, mantissa_display)

  local stored_price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(stored_price_scale_code))
  tree.set_generated(stored_price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Prev Close Price Calculate
nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_arcaequities_arcabook_xdp_v1_9_a.format_decimals then
    local stored_price_scale_code = nyse_arcaequities_arcabook_xdp_v1_9_a.price_scale_code.current

    if stored_price_scale_code ~= nil then
      return nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_price_calculate.composite(buffer, offset, stored_price_scale_code, packet, parent)
    end
  end

  return nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Price Calculate

nyse_arcaequities_arcabook_xdp_v1_9_a.price_calculate = {}

-- Display: Price Calculate
nyse_arcaequities_arcabook_xdp_v1_9_a.price_calculate.display = function(value)
  return "Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Price Calculate
nyse_arcaequities_arcabook_xdp_v1_9_a.price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.price_calculate, range, value, display)
  local mantissa_display = nyse_arcaequities_arcabook_xdp_v1_9_a.price.display(mantissa)

  tree.add(field_tree, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Price Calculate
nyse_arcaequities_arcabook_xdp_v1_9_a.price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_arcaequities_arcabook_xdp_v1_9_a.format_decimals then
    local record = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_arcaequities_arcabook_xdp_v1_9_a.price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_arcaequities_arcabook_xdp_v1_9_a.price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Reference Price Calculate

nyse_arcaequities_arcabook_xdp_v1_9_a.reference_price_calculate = {}

-- Display: Reference Price Calculate
nyse_arcaequities_arcabook_xdp_v1_9_a.reference_price_calculate.display = function(value)
  return "Reference Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Reference Price Calculate
nyse_arcaequities_arcabook_xdp_v1_9_a.reference_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.reference_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.reference_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.reference_price_calculate, range, value, display)
  local mantissa_display = nyse_arcaequities_arcabook_xdp_v1_9_a.reference_price.display(mantissa)

  tree.add(field_tree, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.reference_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Reference Price Calculate
nyse_arcaequities_arcabook_xdp_v1_9_a.reference_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_arcaequities_arcabook_xdp_v1_9_a.format_decimals then
    local record = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_arcaequities_arcabook_xdp_v1_9_a.reference_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_arcaequities_arcabook_xdp_v1_9_a.reference_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Timestamp

nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp = {}

-- Translate: Timestamp
nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp.translate = function(source_time_ns, stored_source_time)
  return UInt64.new(stored_source_time) * 1000000000 + source_time_ns
end

-- Display: Timestamp
nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp.display = function(source_time_ns, stored_source_time)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_source_time + math.floor(source_time_ns / 1000000000)
  local fraction = source_time_ns % 1000000000

  local format = nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp.composite = function(buffer, offset, stored_source_time, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.size
  local range = buffer(offset, length)
  local source_time_ns = range:le_uint()
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp.translate(source_time_ns, stored_source_time)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp.display(source_time_ns, stored_source_time, packet)
  parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.timestamp, range, value, display)

  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.generated(stored_source_time, range, packet, parent)

  display = nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.display(source_time_ns)
  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.source_time_ns, range, source_time_ns, display)

  return offset + length, value
end

-- Dissect: Timestamp
nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp.dissect = function(buffer, offset, packet, parent)
  if nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp_format ~= 0 then
    local stored_source_time = nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.current

    if stored_source_time ~= nil then
      return nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp.composite(buffer, offset, stored_source_time, packet, parent)
    end
  end

  return nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- SSR Filing Price Calculate

nyse_arcaequities_arcabook_xdp_v1_9_a.ssr_filing_price_calculate = {}

-- Display: SSR Filing Price Calculate
nyse_arcaequities_arcabook_xdp_v1_9_a.ssr_filing_price_calculate.display = function(value)
  return "SSR Filing Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: SSR Filing Price Calculate
nyse_arcaequities_arcabook_xdp_v1_9_a.ssr_filing_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_arcaequities_arcabook_xdp_v1_9_a.ssr_filing_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.ssr_filing_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.ssr_filing_price_calculate, range, value, display)
  local mantissa_display = nyse_arcaequities_arcabook_xdp_v1_9_a.ssr_filing_price.display(mantissa)

  tree.add(field_tree, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.ssr_filing_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: SSR Filing Price Calculate
nyse_arcaequities_arcabook_xdp_v1_9_a.ssr_filing_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_arcaequities_arcabook_xdp_v1_9_a.format_decimals then
    local record = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_arcaequities_arcabook_xdp_v1_9_a.ssr_filing_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_arcaequities_arcabook_xdp_v1_9_a.ssr_filing_price.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Nyse ArcaEquities ArcaBook Xdp 1.9.a
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Imbalance Message: Imbalance message. Size of the message: 52 bytes (NYSE, NYSE MKT and NYSE
-- Arca).

nyse_arcaequities_arcabook_xdp_v1_9_a.imbalance_message = {}

-- Size: Imbalance Message
nyse_arcaequities_arcabook_xdp_v1_9_a.imbalance_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.reference_price.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.paired_qty.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.total_imbalance_qty.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.market_imbalance_qty.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.auction_time.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.auction_type.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.imbalance_side.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.continuous_book_clearing_price.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.closing_only_clearing_price.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.ssr_filing_price.size

-- Display: Imbalance Message
nyse_arcaequities_arcabook_xdp_v1_9_a.imbalance_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Imbalance Message
nyse_arcaequities_arcabook_xdp_v1_9_a.imbalance_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary Integer
  index, source_time = nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.current = source_time

  if not packet.visited then
    nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary Integer
  index, source_time_ns = nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary Integer (record lookup)
  index, symbol_index, symbol_index_record = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary Integer
  index, symbol_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Reference Price: Binary Integer
  index, reference_price = nyse_arcaequities_arcabook_xdp_v1_9_a.reference_price_calculate.dissect(buffer, index, packet, parent)

  -- Paired Qty: Binary Integer
  index, paired_qty = nyse_arcaequities_arcabook_xdp_v1_9_a.paired_qty.dissect(buffer, index, packet, parent)

  -- Total Imbalance Qty: Binary Integer
  index, total_imbalance_qty = nyse_arcaequities_arcabook_xdp_v1_9_a.total_imbalance_qty.dissect(buffer, index, packet, parent)

  -- Market Imbalance Qty: Binary Integer
  index, market_imbalance_qty = nyse_arcaequities_arcabook_xdp_v1_9_a.market_imbalance_qty.dissect(buffer, index, packet, parent)

  -- Auction Time: Binary Integer
  index, auction_time = nyse_arcaequities_arcabook_xdp_v1_9_a.auction_time.dissect(buffer, index, packet, parent)

  -- Auction Type: ASCII Character
  index, auction_type = nyse_arcaequities_arcabook_xdp_v1_9_a.auction_type.dissect(buffer, index, packet, parent)

  -- Imbalance Side: ASCII Character
  index, imbalance_side = nyse_arcaequities_arcabook_xdp_v1_9_a.imbalance_side.dissect(buffer, index, packet, parent)

  -- Continuous Book Clearing Price: Binary Integer
  index, continuous_book_clearing_price = nyse_arcaequities_arcabook_xdp_v1_9_a.continuous_book_clearing_price_calculate.dissect(buffer, index, packet, parent)

  -- Closing Only Clearing Price: Binary Integer
  index, closing_only_clearing_price = nyse_arcaequities_arcabook_xdp_v1_9_a.closing_only_clearing_price_calculate.dissect(buffer, index, packet, parent)

  -- Ssr Filing Price: Binary Integer
  index, ssr_filing_price = nyse_arcaequities_arcabook_xdp_v1_9_a.ssr_filing_price_calculate.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Imbalance Message
nyse_arcaequities_arcabook_xdp_v1_9_a.imbalance_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.imbalance_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.imbalance_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.imbalance_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.imbalance_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Attributed Add Order Refresh Message: Sent by NYSE Arca only during a refresh or after a symbol
-- clear which will result in a book refresh. Size of the message: NYSE 35 bytes, NYSE MKT 35 bytes,
-- NYSE Arca 40 bytes.

nyse_arcaequities_arcabook_xdp_v1_9_a.attributed_add_order_refresh_message = {}

-- Size: Attributed Add Order Refresh Message
nyse_arcaequities_arcabook_xdp_v1_9_a.attributed_add_order_refresh_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.price.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.volume.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.side.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.trade_session.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.firm_id.size

-- Display: Attributed Add Order Refresh Message
nyse_arcaequities_arcabook_xdp_v1_9_a.attributed_add_order_refresh_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Attributed Add Order Refresh Message
nyse_arcaequities_arcabook_xdp_v1_9_a.attributed_add_order_refresh_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary Integer
  index, source_time = nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.current = source_time

  if not packet.visited then
    nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary Integer
  index, source_time_ns = nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary Integer (record lookup)
  index, symbol_index, symbol_index_record = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary Integer
  index, symbol_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary Integer
  index, order_id = nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.dissect(buffer, index, packet, parent)

  -- Price: Binary Integer
  index, price = nyse_arcaequities_arcabook_xdp_v1_9_a.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary Integer
  index, volume = nyse_arcaequities_arcabook_xdp_v1_9_a.volume.dissect(buffer, index, packet, parent)

  -- Side: ASCII Character
  index, side = nyse_arcaequities_arcabook_xdp_v1_9_a.side.dissect(buffer, index, packet, parent)

  -- Order Idgtc Indicator: Binary Integer
  index, order_idgtc_indicator = nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.dissect(buffer, index, packet, parent)

  -- Trade Session: Binary Integer
  index, trade_session = nyse_arcaequities_arcabook_xdp_v1_9_a.trade_session.dissect(buffer, index, packet, parent)

  -- Firm Id: ASCII Character
  index, firm_id = nyse_arcaequities_arcabook_xdp_v1_9_a.firm_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Attributed Add Order Refresh Message
nyse_arcaequities_arcabook_xdp_v1_9_a.attributed_add_order_refresh_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.attributed_add_order_refresh_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.attributed_add_order_refresh_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.attributed_add_order_refresh_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.attributed_add_order_refresh_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Add Order Refresh Message: Sent only during a refresh or after a symbol clear which will result
-- in a book refresh. Size of the message: 35 bytes (NYSE, NYSE MKT and NYSE Arca).

nyse_arcaequities_arcabook_xdp_v1_9_a.add_order_refresh_message = {}

-- Size: Add Order Refresh Message
nyse_arcaequities_arcabook_xdp_v1_9_a.add_order_refresh_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.price.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.volume.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.side.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.trade_session.size

-- Display: Add Order Refresh Message
nyse_arcaequities_arcabook_xdp_v1_9_a.add_order_refresh_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Refresh Message
nyse_arcaequities_arcabook_xdp_v1_9_a.add_order_refresh_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary Integer
  index, source_time = nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.current = source_time

  if not packet.visited then
    nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary Integer
  index, source_time_ns = nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary Integer (record lookup)
  index, symbol_index, symbol_index_record = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary Integer
  index, symbol_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary Integer
  index, order_id = nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.dissect(buffer, index, packet, parent)

  -- Price: Binary Integer
  index, price = nyse_arcaequities_arcabook_xdp_v1_9_a.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary Integer
  index, volume = nyse_arcaequities_arcabook_xdp_v1_9_a.volume.dissect(buffer, index, packet, parent)

  -- Side: ASCII Character
  index, side = nyse_arcaequities_arcabook_xdp_v1_9_a.side.dissect(buffer, index, packet, parent)

  -- Order Idgtc Indicator: Binary Integer
  index, order_idgtc_indicator = nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.dissect(buffer, index, packet, parent)

  -- Trade Session: Binary Integer
  index, trade_session = nyse_arcaequities_arcabook_xdp_v1_9_a.trade_session.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Refresh Message
nyse_arcaequities_arcabook_xdp_v1_9_a.add_order_refresh_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.add_order_refresh_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.add_order_refresh_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.add_order_refresh_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.add_order_refresh_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Message: Order Book Execution message. With reason codes set to zero, a partial fill is
-- followed by a modify message and a full fill by a delete message for the executed OrderID; with
-- reason codes in use, only the execution message is sent, with reason code 7 (reduce the order's
-- volume) or 3 (remove the order). Size of the message: 34 bytes (NYSE, NYSE MKT and NYSE Arca).

nyse_arcaequities_arcabook_xdp_v1_9_a.execution_message = {}

-- Size: Execution Message
nyse_arcaequities_arcabook_xdp_v1_9_a.execution_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.price.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.volume.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.reason_code.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.trade_id.size

-- Display: Execution Message
nyse_arcaequities_arcabook_xdp_v1_9_a.execution_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Message
nyse_arcaequities_arcabook_xdp_v1_9_a.execution_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary Integer
  index, source_time_ns = nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary Integer (record lookup)
  index, symbol_index, symbol_index_record = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary Integer
  index, symbol_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary Integer
  index, order_id = nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.dissect(buffer, index, packet, parent)

  -- Price: Binary Integer
  index, price = nyse_arcaequities_arcabook_xdp_v1_9_a.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary Integer
  index, volume = nyse_arcaequities_arcabook_xdp_v1_9_a.volume.dissect(buffer, index, packet, parent)

  -- Order Idgtc Indicator: Binary Integer
  index, order_idgtc_indicator = nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.dissect(buffer, index, packet, parent)

  -- Reason Code: Binary Integer
  index, reason_code = nyse_arcaequities_arcabook_xdp_v1_9_a.reason_code.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary Integer
  index, trade_id = nyse_arcaequities_arcabook_xdp_v1_9_a.trade_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Message
nyse_arcaequities_arcabook_xdp_v1_9_a.execution_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.execution_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.execution_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.execution_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.execution_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Delete Order Message: Sent when an order is taken off of the order book: the order is cancelled,
-- expires, or is routed to an away market. Size of the message: 23 bytes (NYSE, NYSE MKT and NYSE
-- Arca).

nyse_arcaequities_arcabook_xdp_v1_9_a.delete_order_message = {}

-- Size: Delete Order Message
nyse_arcaequities_arcabook_xdp_v1_9_a.delete_order_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.side.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.reason_code.size

-- Display: Delete Order Message
nyse_arcaequities_arcabook_xdp_v1_9_a.delete_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Message
nyse_arcaequities_arcabook_xdp_v1_9_a.delete_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary Integer
  index, source_time_ns = nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary Integer (record lookup)
  index, symbol_index, symbol_index_record = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary Integer
  index, symbol_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary Integer
  index, order_id = nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.dissect(buffer, index, packet, parent)

  -- Side: ASCII Character
  index, side = nyse_arcaequities_arcabook_xdp_v1_9_a.side.dissect(buffer, index, packet, parent)

  -- Order Idgtc Indicator: Binary Integer
  index, order_idgtc_indicator = nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.dissect(buffer, index, packet, parent)

  -- Reason Code: Binary Integer
  index, reason_code = nyse_arcaequities_arcabook_xdp_v1_9_a.reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Order Message
nyse_arcaequities_arcabook_xdp_v1_9_a.delete_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.delete_order_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.delete_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.delete_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.delete_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Modify Order Message: Sent when an order in the Order Book is modified: the price or the size of
-- the order changes, or the order is routed to an away market with some shares remaining in the
-- Order Book. The Order ID refers to the original order sent in the add order message. Size of the
-- message: 31 bytes (NYSE, NYSE MKT and NYSE Arca).

nyse_arcaequities_arcabook_xdp_v1_9_a.modify_order_message = {}

-- Size: Modify Order Message
nyse_arcaequities_arcabook_xdp_v1_9_a.modify_order_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.price.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.volume.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.side.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.reason_code.size

-- Display: Modify Order Message
nyse_arcaequities_arcabook_xdp_v1_9_a.modify_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Message
nyse_arcaequities_arcabook_xdp_v1_9_a.modify_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary Integer
  index, source_time_ns = nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary Integer (record lookup)
  index, symbol_index, symbol_index_record = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary Integer
  index, symbol_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary Integer
  index, order_id = nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.dissect(buffer, index, packet, parent)

  -- Price: Binary Integer
  index, price = nyse_arcaequities_arcabook_xdp_v1_9_a.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary Integer
  index, volume = nyse_arcaequities_arcabook_xdp_v1_9_a.volume.dissect(buffer, index, packet, parent)

  -- Side: ASCII Character
  index, side = nyse_arcaequities_arcabook_xdp_v1_9_a.side.dissect(buffer, index, packet, parent)

  -- Order Idgtc Indicator: Binary Integer
  index, order_idgtc_indicator = nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.dissect(buffer, index, packet, parent)

  -- Reason Code: Binary Integer
  index, reason_code = nyse_arcaequities_arcabook_xdp_v1_9_a.reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Message
nyse_arcaequities_arcabook_xdp_v1_9_a.modify_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.modify_order_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.modify_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.modify_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.modify_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Attributed Add Order Message: Order Book Attribution Add Order message. Size of the message: NYSE
-- 31 bytes, NYSE MKT 31 bytes, NYSE Arca 36 bytes.

nyse_arcaequities_arcabook_xdp_v1_9_a.attributed_add_order_message = {}

-- Size: Attributed Add Order Message
nyse_arcaequities_arcabook_xdp_v1_9_a.attributed_add_order_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.price.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.volume.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.side.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.trade_session.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.firm_id.size

-- Display: Attributed Add Order Message
nyse_arcaequities_arcabook_xdp_v1_9_a.attributed_add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Attributed Add Order Message
nyse_arcaequities_arcabook_xdp_v1_9_a.attributed_add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary Integer
  index, source_time_ns = nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary Integer (record lookup)
  index, symbol_index, symbol_index_record = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary Integer
  index, symbol_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary Integer
  index, order_id = nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.dissect(buffer, index, packet, parent)

  -- Price: Binary Integer
  index, price = nyse_arcaequities_arcabook_xdp_v1_9_a.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary Integer
  index, volume = nyse_arcaequities_arcabook_xdp_v1_9_a.volume.dissect(buffer, index, packet, parent)

  -- Side: ASCII Character
  index, side = nyse_arcaequities_arcabook_xdp_v1_9_a.side.dissect(buffer, index, packet, parent)

  -- Order Idgtc Indicator: Binary Integer
  index, order_idgtc_indicator = nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.dissect(buffer, index, packet, parent)

  -- Trade Session: Binary Integer
  index, trade_session = nyse_arcaequities_arcabook_xdp_v1_9_a.trade_session.dissect(buffer, index, packet, parent)

  -- Firm Id: ASCII Character
  index, firm_id = nyse_arcaequities_arcabook_xdp_v1_9_a.firm_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Attributed Add Order Message
nyse_arcaequities_arcabook_xdp_v1_9_a.attributed_add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.attributed_add_order_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.attributed_add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.attributed_add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.attributed_add_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Add Order Message: Order Book Add Order message. Size of the message: 31 bytes (NYSE, NYSE MKT
-- and NYSE Arca).

nyse_arcaequities_arcabook_xdp_v1_9_a.add_order_message = {}

-- Size: Add Order Message
nyse_arcaequities_arcabook_xdp_v1_9_a.add_order_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.price.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.volume.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.side.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.trade_session.size

-- Display: Add Order Message
nyse_arcaequities_arcabook_xdp_v1_9_a.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
nyse_arcaequities_arcabook_xdp_v1_9_a.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary Integer
  index, source_time_ns = nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary Integer (record lookup)
  index, symbol_index, symbol_index_record = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary Integer
  index, symbol_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary Integer
  index, order_id = nyse_arcaequities_arcabook_xdp_v1_9_a.order_id.dissect(buffer, index, packet, parent)

  -- Price: Binary Integer
  index, price = nyse_arcaequities_arcabook_xdp_v1_9_a.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary Integer
  index, volume = nyse_arcaequities_arcabook_xdp_v1_9_a.volume.dissect(buffer, index, packet, parent)

  -- Side: ASCII Character
  index, side = nyse_arcaequities_arcabook_xdp_v1_9_a.side.dissect(buffer, index, packet, parent)

  -- Order Idgtc Indicator: Binary Integer
  index, order_idgtc_indicator = nyse_arcaequities_arcabook_xdp_v1_9_a.order_idgtc_indicator.dissect(buffer, index, packet, parent)

  -- Trade Session: Binary Integer
  index, trade_session = nyse_arcaequities_arcabook_xdp_v1_9_a.trade_session.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
nyse_arcaequities_arcabook_xdp_v1_9_a.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.add_order_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Full Refresh Header: Sequence number fields that only the full Refresh Header carries.

nyse_arcaequities_arcabook_xdp_v1_9_a.full_refresh_header = {}

-- Size: Full Refresh Header
nyse_arcaequities_arcabook_xdp_v1_9_a.full_refresh_header.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.last_seq_num.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.last_symbol_seq_num.size

-- Display: Full Refresh Header
nyse_arcaequities_arcabook_xdp_v1_9_a.full_refresh_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Full Refresh Header
nyse_arcaequities_arcabook_xdp_v1_9_a.full_refresh_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Seq Num: Binary Integer
  index, last_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.last_seq_num.dissect(buffer, index, packet, parent)

  -- Last Symbol Seq Num: Binary Integer
  index, last_symbol_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.last_symbol_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Full Refresh Header
nyse_arcaequities_arcabook_xdp_v1_9_a.full_refresh_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.full_refresh_header, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.full_refresh_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.full_refresh_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.full_refresh_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Header Message: This message is the first message type sent each refresh packet and will
-- never been sent out as its own packet.

nyse_arcaequities_arcabook_xdp_v1_9_a.refresh_header_message = {}

-- Calculate size of: Refresh Header Message
nyse_arcaequities_arcabook_xdp_v1_9_a.refresh_header_message.size = function(buffer, offset)
  local index = 0

  index = index + nyse_arcaequities_arcabook_xdp_v1_9_a.current_refresh_pkt.size

  index = index + nyse_arcaequities_arcabook_xdp_v1_9_a.total_refresh_pkts.size

  local current_refresh_pkt = buffer(offset + 0, 2):le_uint()

  if current_refresh_pkt == 1 then
    index = index + nyse_arcaequities_arcabook_xdp_v1_9_a.full_refresh_header.size

  end

  return index
end

-- Display: Refresh Header Message
nyse_arcaequities_arcabook_xdp_v1_9_a.refresh_header_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Header Message
nyse_arcaequities_arcabook_xdp_v1_9_a.refresh_header_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Current Refresh Pkt: Binary Integer
  index, current_refresh_pkt = nyse_arcaequities_arcabook_xdp_v1_9_a.current_refresh_pkt.dissect(buffer, index, packet, parent)

  -- Total Refresh Pkts: Binary Integer
  index, total_refresh_pkts = nyse_arcaequities_arcabook_xdp_v1_9_a.total_refresh_pkts.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Full Refresh Header
  local full_refresh_header = nil

  local full_refresh_header_exists = current_refresh_pkt == 1

  if full_refresh_header_exists then
    index, full_refresh_header = nyse_arcaequities_arcabook_xdp_v1_9_a.full_refresh_header.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Refresh Header Message
nyse_arcaequities_arcabook_xdp_v1_9_a.refresh_header_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.refresh_header_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.refresh_header_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.refresh_header_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.refresh_header_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Security Status Message: This message will be sent to inform the subscribers of Trading Halts on
-- the securities traded.

nyse_arcaequities_arcabook_xdp_v1_9_a.security_status_message = {}

-- Size: Security Status Message
nyse_arcaequities_arcabook_xdp_v1_9_a.security_status_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.security_status.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.halt_condition.size

-- Display: Security Status Message
nyse_arcaequities_arcabook_xdp_v1_9_a.security_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Message
nyse_arcaequities_arcabook_xdp_v1_9_a.security_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary Integer
  index, source_time = nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.current = source_time

  if not packet.visited then
    nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary Integer
  index, source_time_ns = nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary Integer (record lookup)
  index, symbol_index, symbol_index_record = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary Integer
  index, symbol_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Security Status: ASCII
  index, security_status = nyse_arcaequities_arcabook_xdp_v1_9_a.security_status.dissect(buffer, index, packet, parent)

  -- Halt Condition: ASCII
  index, halt_condition = nyse_arcaequities_arcabook_xdp_v1_9_a.halt_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status Message
nyse_arcaequities_arcabook_xdp_v1_9_a.security_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.security_status_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.security_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.security_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.security_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trading Session: A Trading session can be a combination of the three-bit values

nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session = {}

-- Size: Trading Session
nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session.size = 1

-- Parse: Trading Session
nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session.parse = TvbRange.le_uint

-- Display: Trading Session
nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session.display = function(range, value, packet, parent)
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

-- Dissect Bit Fields: Trading Session
nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session.bits = function(range, value, packet, parent)

  -- Ok For Morning Hours: 1 Bit
  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.ok_for_morning_hours, range, value)

  -- Ok For National Hours Core: 1 Bit
  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.ok_for_national_hours_core, range, value)

  -- Ok For Late Hours: 1 Bit
  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.ok_for_late_hours, range, value)

  -- Reserved: 5 Bit
  tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.reserved, range, value)
end

-- Dissect: Trading Session
nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session.dissect = function(buffer, offset, packet, parent)
  local size = nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session.size
  local range = buffer(offset, size)
  local value = nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session.parse(range)
  local display = nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.trading_session, range, display)

  if show.structs then
    nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Trading Session Change Message: This message is sent in response to a trading session change for
-- a specific symbol. All open order that is not in the same Trading Session should be deleted for
-- that symbol.

nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session_change_message = {}

-- Size: Trading Session Change Message
nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session_change_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session.size

-- Display: Trading Session Change Message
nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Session Change Message
nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary Integer
  index, source_time = nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.current = source_time

  if not packet.visited then
    nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary Integer
  index, source_time_ns = nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary Integer (record lookup)
  index, symbol_index, symbol_index_record = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary Integer
  index, symbol_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Trading Session: Struct of 4 fields
  index, trading_session = nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Session Change Message
nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.trading_session_change_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session_change_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session_change_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Clear Message: The following table describes the body fields of a Symbol Clear message.
-- This message is sent by NYSE Euronext in response to issues with a specific symbol, i.e. system
-- problems that corrupt order book, a local failover, or DR situation.

nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_clear_message = {}

-- Size: Symbol Clear Message
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_clear_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.next_source_seq_num.size

-- Display: Symbol Clear Message
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Clear Message
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary Integer
  index, source_time = nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.current = source_time

  if not packet.visited then
    nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary Integer
  index, source_time_ns = nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary Integer (record lookup)
  index, symbol_index, symbol_index_record = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Next Source Seq Num: Binary Integer
  index, next_source_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.next_source_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Clear Message
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.symbol_clear_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_clear_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message Unavailable Message: This message will be sent to inform the subscribers of
-- unavailability of a range of messages for which they may have requested retransmission via the
-- Retransmission Multicast channels.

nyse_arcaequities_arcabook_xdp_v1_9_a.message_unavailable_message = {}

-- Size: Message Unavailable Message
nyse_arcaequities_arcabook_xdp_v1_9_a.message_unavailable_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.begin_seq_num.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.end_seq_num.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.product_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.channel_id.size

-- Display: Message Unavailable Message
nyse_arcaequities_arcabook_xdp_v1_9_a.message_unavailable_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Unavailable Message
nyse_arcaequities_arcabook_xdp_v1_9_a.message_unavailable_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq Num: Binary Integer
  index, begin_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary Integer
  index, end_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.end_seq_num.dissect(buffer, index, packet, parent)

  -- Product Id: Binary Integer
  index, product_id = nyse_arcaequities_arcabook_xdp_v1_9_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary Integer
  index, channel_id = nyse_arcaequities_arcabook_xdp_v1_9_a.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Unavailable Message
nyse_arcaequities_arcabook_xdp_v1_9_a.message_unavailable_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.message_unavailable_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.message_unavailable_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.message_unavailable_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.message_unavailable_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Vendor Mapping Message: This message will be sent to inform the subscribers of other vendor
-- symbology that maps to NYSE Symbols

nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_mapping_message = {}

-- Size: Vendor Mapping Message
nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_mapping_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_id_2.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.vendor.size

-- Display: Vendor Mapping Message
nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Vendor Mapping Message
nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary Integer (record lookup)
  index, symbol_index, symbol_index_record = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Vendor Id: Binary Integer
  index, vendor_id = nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_id.dissect(buffer, index, packet, parent)

  -- Vendor Id 2: ASCII
  index, vendor_id_2 = nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_id_2.dissect(buffer, index, packet, parent)

  -- Vendor: Binary Integer
  index, vendor = nyse_arcaequities_arcabook_xdp_v1_9_a.vendor.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Vendor Mapping Message
nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.vendor_mapping_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Index Mapping Message: This message is sent to Subscribers via TCP/IP or Multicast upon
-- request of the Symbol index mapping. A Binary zero in any field (including ASCII) unless
-- specified represents that the information is not currently available.

nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_message = {}

-- Size: Symbol Index Mapping Message
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.filler.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.market_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.system_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.exchange_code.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.price_scale_code.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.security_type.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.uot.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_price.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_volume.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.price_resolution.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.round_lot.size

-- Display: Symbol Index Mapping Message
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Index Mapping Message
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary Integer
  index, symbol_index = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.dissect(buffer, index, packet, parent)

  -- Symbol: ASCII
  index, symbol = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol.dissect(buffer, index, packet, parent)

  -- Filler: reserved
  if show.padding then
    index, filler = nyse_arcaequities_arcabook_xdp_v1_9_a.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaequities_arcabook_xdp_v1_9_a.filler.size
  end

  -- Market Id: Binary Integer
  index, market_id = nyse_arcaequities_arcabook_xdp_v1_9_a.market_id.dissect(buffer, index, packet, parent)

  -- System Id: Binary Integer
  index, system_id = nyse_arcaequities_arcabook_xdp_v1_9_a.system_id.dissect(buffer, index, packet, parent)

  -- Exchange Code: ASCII
  index, exchange_code = nyse_arcaequities_arcabook_xdp_v1_9_a.exchange_code.dissect(buffer, index, packet, parent)

  -- Price Scale Code: Binary Integer
  index, price_scale_code = nyse_arcaequities_arcabook_xdp_v1_9_a.price_scale_code.dissect(buffer, index, packet, parent)

  -- Store Price Scale Code Value
  nyse_arcaequities_arcabook_xdp_v1_9_a.price_scale_code.current = price_scale_code

  if not packet.visited then
    nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.current.price_scale_code.last = price_scale_code
  end

  -- Security Type: ASCII
  index, security_type = nyse_arcaequities_arcabook_xdp_v1_9_a.security_type.dissect(buffer, index, packet, parent)

  -- Uot: Binary Integer
  index, uot = nyse_arcaequities_arcabook_xdp_v1_9_a.uot.dissect(buffer, index, packet, parent)

  -- Prev Close Price: Binary Integer
  index, prev_close_price = nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_price_calculate.dissect(buffer, index, packet, parent)

  -- Prev Close Volume: Binary Integer
  index, prev_close_volume = nyse_arcaequities_arcabook_xdp_v1_9_a.prev_close_volume.dissect(buffer, index, packet, parent)

  -- Price Resolution: Binary Integer
  index, price_resolution = nyse_arcaequities_arcabook_xdp_v1_9_a.price_resolution.dissect(buffer, index, packet, parent)

  -- Round Lot: ASCII
  index, round_lot = nyse_arcaequities_arcabook_xdp_v1_9_a.round_lot.dissect(buffer, index, packet, parent)

  -- Cache Symbol Index Mapping Message record by symbol_index
  if show.records and not packet.visited then
    nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.current.symbol_index_mapping_message[symbol_index] = {
      record_frame = packet.number,
      record_previous = nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.current.symbol_index_mapping_message[symbol_index],
      symbol_index = symbol_index,
      symbol = symbol,
      price_scale_code = price_scale_code,
    }
  end

  return index
end

-- Dissect: Symbol Index Mapping Message
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.symbol_index_mapping_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Index Mapping Request Message: This message is sent by Subscribers via TCP/IP requesting
-- the Symbol index mapping

nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_request_message = {}

-- Size: Symbol Index Mapping Request Message
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_request_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.product_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.channel_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.retransmit_method.size

-- Display: Symbol Index Mapping Request Message
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Index Mapping Request Message
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary Integer (record lookup)
  index, symbol_index, symbol_index_record = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_arcaequities_arcabook_xdp_v1_9_a.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary Integer
  index, product_id = nyse_arcaequities_arcabook_xdp_v1_9_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary Integer
  index, channel_id = nyse_arcaequities_arcabook_xdp_v1_9_a.channel_id.dissect(buffer, index, packet, parent)

  -- Retransmit Method: Binary Integer
  index, retransmit_method = nyse_arcaequities_arcabook_xdp_v1_9_a.retransmit_method.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Index Mapping Request Message
nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.symbol_index_mapping_request_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Request Response Message: This message will be sent immediately via TCP/IP in response to the
-- client’s request for retransmission, refresh or symbol mapping messages.

nyse_arcaequities_arcabook_xdp_v1_9_a.request_response_message = {}

-- Size: Request Response Message
nyse_arcaequities_arcabook_xdp_v1_9_a.request_response_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.request_seq_num.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.begin_seq_num.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.end_seq_num.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.product_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.channel_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.status.size

-- Display: Request Response Message
nyse_arcaequities_arcabook_xdp_v1_9_a.request_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request Response Message
nyse_arcaequities_arcabook_xdp_v1_9_a.request_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Seq Num: Binary Integer
  index, request_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.request_seq_num.dissect(buffer, index, packet, parent)

  -- Begin Seq Num: Binary Integer
  index, begin_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary Integer
  index, end_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.end_seq_num.dissect(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_arcaequities_arcabook_xdp_v1_9_a.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary Integer
  index, product_id = nyse_arcaequities_arcabook_xdp_v1_9_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary Integer
  index, channel_id = nyse_arcaequities_arcabook_xdp_v1_9_a.channel_id.dissect(buffer, index, packet, parent)

  -- Status: ASCII
  index, status = nyse_arcaequities_arcabook_xdp_v1_9_a.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Request Response Message
nyse_arcaequities_arcabook_xdp_v1_9_a.request_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.request_response_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.request_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.request_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.request_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Request Message: This message is sent by clients requesting a refresh. The system will
-- provide the appropriate message(s) in response.

nyse_arcaequities_arcabook_xdp_v1_9_a.refresh_request_message = {}

-- Size: Refresh Request Message
nyse_arcaequities_arcabook_xdp_v1_9_a.refresh_request_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.product_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.channel_id.size

-- Display: Refresh Request Message
nyse_arcaequities_arcabook_xdp_v1_9_a.refresh_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Request Message
nyse_arcaequities_arcabook_xdp_v1_9_a.refresh_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary Integer (record lookup)
  index, symbol_index, symbol_index_record = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_arcaequities_arcabook_xdp_v1_9_a.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary Integer
  index, product_id = nyse_arcaequities_arcabook_xdp_v1_9_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary Integer
  index, channel_id = nyse_arcaequities_arcabook_xdp_v1_9_a.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Refresh Request Message
nyse_arcaequities_arcabook_xdp_v1_9_a.refresh_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.refresh_request_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.refresh_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.refresh_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.refresh_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retransmission Request Message: This message is sent by clients requesting missing messages
-- identified by a sequence number gap. Upon receipt of a valid retransmission request message, the
-- requested message(s) will be sent. The requested message(s) have the same message format and
-- content as the original sent by the system.

nyse_arcaequities_arcabook_xdp_v1_9_a.retransmission_request_message = {}

-- Size: Retransmission Request Message
nyse_arcaequities_arcabook_xdp_v1_9_a.retransmission_request_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.begin_seq_num.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.end_seq_num.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.product_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.channel_id.size

-- Display: Retransmission Request Message
nyse_arcaequities_arcabook_xdp_v1_9_a.retransmission_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request Message
nyse_arcaequities_arcabook_xdp_v1_9_a.retransmission_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq Num: Binary Integer
  index, begin_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary Integer
  index, end_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.end_seq_num.dissect(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_arcaequities_arcabook_xdp_v1_9_a.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary Integer
  index, product_id = nyse_arcaequities_arcabook_xdp_v1_9_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary Integer
  index, channel_id = nyse_arcaequities_arcabook_xdp_v1_9_a.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request Message
nyse_arcaequities_arcabook_xdp_v1_9_a.retransmission_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.retransmission_request_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.retransmission_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.retransmission_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.retransmission_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Heartbeat Response Message: Clients that choose to establish and remain connected to the
-- Retransmission Server intraday must respond to a heartbeat message with a heartbeat response
-- message.

nyse_arcaequities_arcabook_xdp_v1_9_a.heartbeat_response_message = {}

-- Size: Heartbeat Response Message
nyse_arcaequities_arcabook_xdp_v1_9_a.heartbeat_response_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_id.size

-- Display: Heartbeat Response Message
nyse_arcaequities_arcabook_xdp_v1_9_a.heartbeat_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Response Message
nyse_arcaequities_arcabook_xdp_v1_9_a.heartbeat_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Id: ASCII
  index, source_id = nyse_arcaequities_arcabook_xdp_v1_9_a.source_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Response Message
nyse_arcaequities_arcabook_xdp_v1_9_a.heartbeat_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.heartbeat_response_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.heartbeat_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.heartbeat_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.heartbeat_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Source Time Reference Message: Time Reference messages are sent only in the production multicast
-- streams and represent the whole number of seconds in UTC time from the Matching Engines. These
-- messages are sent out when required, not during specific time intervals.

nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_reference_message = {}

-- Size: Source Time Reference Message
nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_reference_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.size

-- Display: Source Time Reference Message
nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_reference_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Source Time Reference Message
nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_reference_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary Integer (record lookup)
  index, symbol_index, symbol_index_record = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary Integer
  index, symbol_seq_num = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Source Time: Binary Integer
  index, source_time = nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.current = source_time

  if not packet.visited then
    nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.current.source_time.last = source_time
  end

  return index
end

-- Dissect: Source Time Reference Message
nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_reference_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.source_time_reference_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_reference_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_reference_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_reference_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequence Number Reset Message: This message is sent to ‘reset’ the Packet Sequence Number at
-- start of day, in response to failures, and so forth. Note that this message will contain a valid
-- sequence number.

nyse_arcaequities_arcabook_xdp_v1_9_a.sequence_number_reset_message = {}

-- Size: Sequence Number Reset Message
nyse_arcaequities_arcabook_xdp_v1_9_a.sequence_number_reset_message.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_ns.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.product_id.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.channel_id.size

-- Display: Sequence Number Reset Message
nyse_arcaequities_arcabook_xdp_v1_9_a.sequence_number_reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Number Reset Message
nyse_arcaequities_arcabook_xdp_v1_9_a.sequence_number_reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary Integer
  index, source_time = nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.current = source_time

  if not packet.visited then
    nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary Integer
  index, source_time_ns = nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: Binary Integer
  index, product_id = nyse_arcaequities_arcabook_xdp_v1_9_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary Integer
  index, channel_id = nyse_arcaequities_arcabook_xdp_v1_9_a.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Number Reset Message
nyse_arcaequities_arcabook_xdp_v1_9_a.sequence_number_reset_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.sequence_number_reset_message, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.sequence_number_reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.sequence_number_reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.sequence_number_reset_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

nyse_arcaequities_arcabook_xdp_v1_9_a.payload = {}

-- Dispatch: Payload
nyse_arcaequities_arcabook_xdp_v1_9_a.payload.dispatch = {
  [1] = nyse_arcaequities_arcabook_xdp_v1_9_a.sequence_number_reset_message.dissect,
  [2] = nyse_arcaequities_arcabook_xdp_v1_9_a.source_time_reference_message.dissect,
  [12] = nyse_arcaequities_arcabook_xdp_v1_9_a.heartbeat_response_message.dissect,
  [10] = nyse_arcaequities_arcabook_xdp_v1_9_a.retransmission_request_message.dissect,
  [15] = nyse_arcaequities_arcabook_xdp_v1_9_a.refresh_request_message.dissect,
  [11] = nyse_arcaequities_arcabook_xdp_v1_9_a.request_response_message.dissect,
  [13] = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_request_message.dissect,
  [3] = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_index_mapping_message.dissect,
  [4] = nyse_arcaequities_arcabook_xdp_v1_9_a.vendor_mapping_message.dissect,
  [31] = nyse_arcaequities_arcabook_xdp_v1_9_a.message_unavailable_message.dissect,
  [32] = nyse_arcaequities_arcabook_xdp_v1_9_a.symbol_clear_message.dissect,
  [33] = nyse_arcaequities_arcabook_xdp_v1_9_a.trading_session_change_message.dissect,
  [34] = nyse_arcaequities_arcabook_xdp_v1_9_a.security_status_message.dissect,
  [35] = nyse_arcaequities_arcabook_xdp_v1_9_a.refresh_header_message.dissect,
  [100] = nyse_arcaequities_arcabook_xdp_v1_9_a.add_order_message.dissect,
  [107] = nyse_arcaequities_arcabook_xdp_v1_9_a.attributed_add_order_message.dissect,
  [101] = nyse_arcaequities_arcabook_xdp_v1_9_a.modify_order_message.dissect,
  [102] = nyse_arcaequities_arcabook_xdp_v1_9_a.delete_order_message.dissect,
  [103] = nyse_arcaequities_arcabook_xdp_v1_9_a.execution_message.dissect,
  [106] = nyse_arcaequities_arcabook_xdp_v1_9_a.add_order_refresh_message.dissect,
  [108] = nyse_arcaequities_arcabook_xdp_v1_9_a.attributed_add_order_refresh_message.dissect,
  [105] = nyse_arcaequities_arcabook_xdp_v1_9_a.imbalance_message.dissect,
}

-- Dissect: Payload
nyse_arcaequities_arcabook_xdp_v1_9_a.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nyse_arcaequities_arcabook_xdp_v1_9_a.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header

nyse_arcaequities_arcabook_xdp_v1_9_a.message_header = {}

-- Size: Message Header
nyse_arcaequities_arcabook_xdp_v1_9_a.message_header.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.message_size.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.message_type.size

-- Display: Message Header
nyse_arcaequities_arcabook_xdp_v1_9_a.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nyse_arcaequities_arcabook_xdp_v1_9_a.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: 2 Byte Unsigned Fixed Width Integer
  index, message_size = nyse_arcaequities_arcabook_xdp_v1_9_a.message_size.dissect(buffer, index, packet, parent)

  -- Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 22 values
  index, message_type = nyse_arcaequities_arcabook_xdp_v1_9_a.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nyse_arcaequities_arcabook_xdp_v1_9_a.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.message_header, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message

nyse_arcaequities_arcabook_xdp_v1_9_a.message = {}

-- Display: Message
nyse_arcaequities_arcabook_xdp_v1_9_a.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nyse_arcaequities_arcabook_xdp_v1_9_a.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nyse_arcaequities_arcabook_xdp_v1_9_a.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 2, 2):le_uint()

  -- Payload: Runtime Type with 22 branches
  index = nyse_arcaequities_arcabook_xdp_v1_9_a.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nyse_arcaequities_arcabook_xdp_v1_9_a.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(nyse_arcaequities_arcabook_xdp_v1_9_a.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_arcaequities_arcabook_xdp_v1_9_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nyse_arcaequities_arcabook_xdp_v1_9_a.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_arcaequities_arcabook_xdp_v1_9_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Send Time: The time when this packet was published to the multicast channel

nyse_arcaequities_arcabook_xdp_v1_9_a.send_time = {}

-- Size: Send Time
nyse_arcaequities_arcabook_xdp_v1_9_a.send_time.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.seconds.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.nanoseconds.size

-- Display: Send Time
nyse_arcaequities_arcabook_xdp_v1_9_a.send_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Send Time
nyse_arcaequities_arcabook_xdp_v1_9_a.send_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: 4 Byte Unsigned Fixed Width Integer
  index, seconds = nyse_arcaequities_arcabook_xdp_v1_9_a.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: 4 Byte Unsigned Fixed Width Integer
  index, nanoseconds = nyse_arcaequities_arcabook_xdp_v1_9_a.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local send_time = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, send_time
end

-- Dissect: Send Time
nyse_arcaequities_arcabook_xdp_v1_9_a.send_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):le_uint()
    local nanoseconds = buffer(offset + 4, 4):le_uint()
    local length = nyse_arcaequities_arcabook_xdp_v1_9_a.send_time.size
    -- The preference picks the field declared in its time base
    local field = omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.send_time_utc
    if nyse_arcaequities_arcabook_xdp_v1_9_a.timestamp_format == 2 then field = omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.send_time end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.send_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.send_time.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet Header

nyse_arcaequities_arcabook_xdp_v1_9_a.packet_header = {}

-- Size: Packet Header
nyse_arcaequities_arcabook_xdp_v1_9_a.packet_header.size =
  nyse_arcaequities_arcabook_xdp_v1_9_a.packet_size.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.delivery_flag.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.message_count.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.sequence_number.size + 
  nyse_arcaequities_arcabook_xdp_v1_9_a.send_time.size

-- Display: Packet Header
nyse_arcaequities_arcabook_xdp_v1_9_a.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nyse_arcaequities_arcabook_xdp_v1_9_a.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Size: 2 Byte Unsigned Fixed Width Integer
  index, packet_size = nyse_arcaequities_arcabook_xdp_v1_9_a.packet_size.dissect(buffer, index, packet, parent)

  -- Delivery Flag: 1 Byte Unsigned Fixed Width Integer Enum with 11 values
  index, delivery_flag = nyse_arcaequities_arcabook_xdp_v1_9_a.delivery_flag.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = nyse_arcaequities_arcabook_xdp_v1_9_a.message_count.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = nyse_arcaequities_arcabook_xdp_v1_9_a.sequence_number.dissect(buffer, index, packet, parent)

  -- Send Time: Struct of 2 fields
  index, send_time = nyse_arcaequities_arcabook_xdp_v1_9_a.send_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
nyse_arcaequities_arcabook_xdp_v1_9_a.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a.fields.packet_header, buffer(offset, 0))
    local index = nyse_arcaequities_arcabook_xdp_v1_9_a.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaequities_arcabook_xdp_v1_9_a.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaequities_arcabook_xdp_v1_9_a.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Xdp Udp Packet

nyse_arcaequities_arcabook_xdp_v1_9_a.packet = {}

-- Verify required size of Udp packet
nyse_arcaequities_arcabook_xdp_v1_9_a.packet.requiredsize = function(buffer)
  return buffer:len() >= nyse_arcaequities_arcabook_xdp_v1_9_a.packet_header.size
end

-- Dissect Packet
nyse_arcaequities_arcabook_xdp_v1_9_a.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.data(packet)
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
  end
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaequities_arcabook_xdp_v1_9_a.price_scale_code.current = data.price_scale_code.frames[packet.number]
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = nyse_arcaequities_arcabook_xdp_v1_9_a.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload and message_index < message_count do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_nyse_arcaequities_arcabook_xdp_v1_9_a.experts.undecoded, "Message Size runs past the end of the payload")
      break
    end

    -- Dependency element: Message Size
    local message_size = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_size < 4 then
      parent:add_proto_expert_info(omi_nyse_arcaequities_arcabook_xdp_v1_9_a.experts.message_size_too_small, "Message of "..message_size.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = nyse_arcaequities_arcabook_xdp_v1_9_a.message.dissect(buffer, index, packet, parent, message_size, message_index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Bytes the count leaves are no entry it states
  if message_index >= message_count and index < end_of_payload then
    parent:add_proto_expert_info(omi_nyse_arcaequities_arcabook_xdp_v1_9_a.experts.uncounted, "Bytes remain past the "..message_count.." Message the count states")
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nyse_arcaequities_arcabook_xdp_v1_9_a.init()
  nyse_arcaequities_arcabook_xdp_v1_9_a.source_time.current = nil
  nyse_arcaequities_arcabook_xdp_v1_9_a.price_scale_code.current = nil
  nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.current = nil
  nyse_arcaequities_arcabook_xdp_v1_9_a.conversation.flows = {}
end

-- Dissector for Nyse ArcaEquities ArcaBook Xdp 1.9.a
function omi_nyse_arcaequities_arcabook_xdp_v1_9_a.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nyse_arcaequities_arcabook_xdp_v1_9_a.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nyse_arcaequities_arcabook_xdp_v1_9_a, buffer(), omi_nyse_arcaequities_arcabook_xdp_v1_9_a.description, "("..buffer:len().." Bytes)")
  return nyse_arcaequities_arcabook_xdp_v1_9_a.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
nyse_arcaequities_arcabook_xdp_v1_9_a.packet.fingerprint = function(buffer)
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

  -- Heartbeat Response Message
  if message_type == 12 then
    return true
  end

  -- Retransmission Request Message
  if message_type == 10 then
    return true
  end

  -- Refresh Request Message
  if message_type == 15 then
    return true
  end

  -- Request Response Message
  if message_type == 11 then
    return true
  end

  -- Symbol Index Mapping Request Message
  if message_type == 13 then
    return true
  end

  -- Symbol Index Mapping Message
  if message_type == 3 then
    return true
  end

  -- Vendor Mapping Message
  if message_type == 4 then
    return true
  end

  -- Message Unavailable Message
  if message_type == 31 then
    return true
  end

  -- Symbol Clear Message
  if message_type == 32 then
    return true
  end

  -- Trading Session Change Message
  if message_type == 33 then
    return true
  end

  -- Security Status Message
  if message_type == 34 then
    return true
  end

  -- Refresh Header Message
  if message_type == 35 then
    return true
  end

  -- Add Order Message
  if message_type == 100 then
    return true
  end

  -- Attributed Add Order Message
  if message_type == 107 then
    return true
  end

  -- Modify Order Message
  if message_type == 101 then
    return true
  end

  -- Delete Order Message
  if message_type == 102 then
    return true
  end

  -- Execution Message
  if message_type == 103 then
    return true
  end

  -- Add Order Refresh Message
  if message_type == 106 then
    return true
  end

  -- Attributed Add Order Refresh Message
  if message_type == 108 then
    return true
  end

  -- Imbalance Message
  if message_type == 105 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nyse ArcaEquities ArcaBook Xdp 1.9.a (Udp)
local function omi_nyse_arcaequities_arcabook_xdp_v1_9_a_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nyse_arcaequities_arcabook_xdp_v1_9_a.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not nyse_arcaequities_arcabook_xdp_v1_9_a.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nyse_arcaequities_arcabook_xdp_v1_9_a
  omi_nyse_arcaequities_arcabook_xdp_v1_9_a.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nyse ArcaEquities ArcaBook Xdp 1.9.a
omi_nyse_arcaequities_arcabook_xdp_v1_9_a:register_heuristic("udp", omi_nyse_arcaequities_arcabook_xdp_v1_9_a_udp_heuristic)

-- Register Nyse ArcaEquities ArcaBook Xdp 1.9.a for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nyse_arcaequities_arcabook_xdp_v1_9_a)
