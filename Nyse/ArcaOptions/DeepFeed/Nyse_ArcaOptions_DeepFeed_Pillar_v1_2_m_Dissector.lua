-----------------------------------------------------------------------
-- Nyse ArcaOptions DeepFeed Pillar v1.2.m Lua Wireshark Dissector
--
-- Protocol:
--   Organization: New York Stock Exchange
--   Version: 1.2.m
--   Since: 1.2.f
--   Publication: Friday, June 5, 2026
--   Model: Nyse.ArcaOptions.DeepFeed.Pillar.v1.2.m
--   Specification: PILLAR_DEEP_Client_Specification.pdf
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

-- Nyse ArcaOptions DeepFeed Pillar 1.2.m Protocol
local omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m = Proto("Omi.Nyse.ArcaOptions.DeepFeed.Pillar.v1.2.m", "Nyse ArcaOptions DeepFeed Pillar 1.2.m")

-- Protocol table
local nyse_arcaoptions_deepfeed_pillar_v1_2_m = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nyse ArcaOptions DeepFeed Pillar 1.2.m Fields
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.auction_id = ProtoField.new("Auction Id", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.auctionid", ftypes.UINT64, nil, nil, nil, "Auction ID for CUBE/COA")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.auction_interest_clearing_price = ProtoField.new("Auction Interest Clearing Price", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.auctioninterestclearingprice", ftypes.INT32, nil, nil, nil, "The price at which all eligible auction-only interest would trade, subject to auction collars.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.auction_status = ProtoField.new("Auction Status", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.auctionstatus", ftypes.UINT8, nil, nil, nil, "Indicates the Auction Status.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.auction_type = ProtoField.new("Auction Type", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.auctiontype", ftypes.STRING, nil, nil, nil, "Type of Auction.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.begin_seq_num = ProtoField.new("Begin Seq Num", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.beginseqnum", ftypes.UINT32, nil, nil, nil, "The beginning sequence number of the range of messages to be retransmitted.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.capacity = ProtoField.new("Capacity", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.capacity", ftypes.STRING, nil, nil, nil, "Customer or Firm capacity specified with the order. Only valid for BOLD (Type = B).")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.channel_id = ProtoField.new("Channel Id", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.channelid", ftypes.UINT8, nil, nil, nil, "The ID of the multicast channel over which the packet was sent.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.close = ProtoField.new("Close", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.close", ftypes.INT32, nil, nil, nil, "The Last price of the series for the day. Use the Price scale from the series index mapping.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.closing_only_indicator = ProtoField.new("Closing Only Indicator", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.closingonlyindicator", ftypes.STRING, nil, nil, nil, "Closing Only Indicator. NYSE Options Select - for intraday added series, this field will be zeroed out.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.complex_series_index_mapping_leg = ProtoField.new("Complex Series Index Mapping Leg", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.complexseriesindexmappingleg", ftypes.STRING)
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.continuous_book_clearing_price = ProtoField.new("Continuous Book Clearing Price", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.continuousbookclearingprice", ftypes.INT32, nil, nil, nil, "The price at which all interest on the book can trade, including auction and imbalance offset interest, and disregarding auction collars.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.contract_multiplier = ProtoField.new("Contract Multiplier", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.contractmultiplier", ftypes.UINT16, nil, nil, nil, "Number of Underlying shares per option contract. NYSE Options Select - for intraday added series, this field will be zeroed out.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.cross_id = ProtoField.new("Cross Id", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.crossid", ftypes.UINT32, nil, nil, nil, "Unique identifier for this Cross Trade.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.cross_type = ProtoField.new("Cross Type", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.crosstype", ftypes.STRING, nil, nil, nil, "Reason for the crossing from the opening and re-opening auction.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.current_refresh_pkt = ProtoField.new("Current Refresh Pkt", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.currentrefreshpkt", ftypes.UINT16, nil, nil, nil, "The current refresh packet in the update")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.cust_indicator = ProtoField.new("Cust Indicator", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.custindicator", ftypes.STRING, nil, nil, nil, "Capacity of the order.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.delivery_flag = ProtoField.new("Delivery Flag", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.deliveryflag", ftypes.UINT8, nil, nil, nil, "A flag that indicates whether this is an original, retransmitted, or ‘replayed’ message")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.end_seq_num = ProtoField.new("End Seq Num", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.endseqnum", ftypes.UINT32, nil, nil, nil, "The end sequence number of the range of messages to be retransmitted.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.eth_eligible = ProtoField.new("Eth Eligible", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.etheligible", ftypes.UINT8, nil, nil, nil, "The Outright series for the underlying symbol is eligible for Extended Trading Sessions. 0 - Not eligible, 1 - Eligible.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.exchange_code = ProtoField.new("Exchange Code", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.exchangecode", ftypes.STRING, nil, nil, nil, "For listed equity markets, the market where this symbol is listed.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.firm_id = ProtoField.new("Firm Id", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.firmid", ftypes.STRING, nil, nil, nil, "The market participant's firm ID (always space). ' ' - (space or 0x20)")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.full_refresh_header = ProtoField.new("Full Refresh Header", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.fullrefreshheader", ftypes.STRING, nil, nil, nil, "Sequence number fields that only the full Refresh Header carries.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.halt_condition = ProtoField.new("Halt Condition", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.haltcondition", ftypes.STRING, nil, nil, nil, "Halt condition.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.high_price = ProtoField.new("High Price", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.highprice", ftypes.INT32, nil, nil, nil, "The Highest price of the series for the day. Use the Price scale from the series index mapping.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.id = ProtoField.new("Id", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.id", ftypes.UINT32, nil, nil, nil, "ID of the originating Matching Engine partition to which this message applies.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.imbalance_side = ProtoField.new("Imbalance Side", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.imbalanceside", ftypes.STRING, nil, nil, nil, "The side of the TotalImbalanceQty.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.indicative_match_price = ProtoField.new("Indicative Match Price", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.indicativematchprice", ftypes.INT32, nil, nil, nil, "The price at which the highest number of contracts would trade, subject to auction collars.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.last_seq_num = ProtoField.new("Last Seq Num", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.lastseqnum", ftypes.UINT32, nil, nil, nil, "The last sequence number sent on the channel for any symbol. The refresh is the state of the order book as of this sequence number.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.last_symbol_seq_num = ProtoField.new("Last Symbol Seq Num", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.lastsymbolseqnum", ftypes.UINT32, nil, nil, nil, "The last symbol sequence number sent for this symbol. The refresh is the symbol state as of this symbol sequence number.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.late_close_eligible = ProtoField.new("Late Close Eligible", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.latecloseeligible", ftypes.UINT8, nil, nil, nil, "The Outright series for the underlying symbol is eligible for a later Core session close. 0 - Not eligible, 1 - Eligible.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.leg_ratio_qty = ProtoField.new("Leg Ratio Qty", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.legratioqty", ftypes.UINT16, nil, nil, nil, "Leg Ratio. This field will repeat for each leg.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.leg_security_type = ProtoField.new("Leg Security Type", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.legsecuritytype", ftypes.STRING, nil, nil, nil, "Leg Security Type. This field will repeat for each leg.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.leg_side = ProtoField.new("Leg Side", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.legside", ftypes.STRING, nil, nil, nil, "Leg side. This field will repeat for each leg.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.lot_size = ProtoField.new("Lot Size", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.lotsize", ftypes.UINT16, nil, nil, nil, "Round lot size in shares.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.low_price = ProtoField.new("Low Price", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.lowprice", ftypes.INT32, nil, nil, nil, "The Lowest price of the series for the day. Use the Price scale from the series index mapping.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.lower_collar = ProtoField.new("Lower Collar", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.lowercollar", ftypes.INT32, nil, nil, nil, "Legal width offer for option")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.market_id = ProtoField.new("Market Id", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.marketid", ftypes.UINT16, nil, nil, nil, "ID of the Originating Market.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.market_imbalance_qty = ProtoField.new("Market Imbalance Qty", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.marketimbalanceqty", ftypes.UINT32, nil, nil, nil, "The total market order imbalance quantity at the Indicative Match Price.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.market_state = ProtoField.new("Market State", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.marketstate", ftypes.STRING, nil, nil, nil, "The current Market State.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.maturity_date = ProtoField.new("Maturity Date", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.maturitydate", ftypes.STRING, nil, nil, nil, "Option maturity date - YYMMDD")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.message_size = ProtoField.new("Message Size", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.messagesize", ftypes.UINT16, nil, nil, nil, "The size of this message in bytes")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.message_type = ProtoField.new("Message Type", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.messagetype", ftypes.UINT16, nil, nil, nil, "The type of this message")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.mpv = ProtoField.new("Mpv", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.mpv", ftypes.DOUBLE, nil, nil, nil, "The minimum trade price increment for this security on the Pillar equity markets, in 100ths of a cent. Typically 1, or $0.0001, but for some Tick Pilot stocks, can be 500, or $0.05. Only populated for the Top and Deep feeds, not for the Complex feed.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.nanoseconds = ProtoField.new("Nanoseconds", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.nanoseconds", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the Send Time")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.new_order_id = ProtoField.new("New Order Id", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.neworderid", ftypes.UINT64, nil, nil, nil, "The new Order ID of the replacement order")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.next_source_seq_num = ProtoField.new("Next Source Seq Num", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.nextsourceseqnum", ftypes.UINT32, nil, nil, nil, "The sequence number in the next message for this symbol")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.no_of_legs = ProtoField.new("No Of Legs", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.nooflegs", ftypes.UINT16, nil, nil, nil, "Number of legs in complex symbol. 2 - 12")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.non_displayed_trade_trade_cond_1 = ProtoField.new("Non Displayed Trade Trade Cond 1", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.nondisplayedtradetradecond1", ftypes.STRING, nil, nil, nil, "Settlement related conditions.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.number_msgs = ProtoField.new("Number Msgs", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.numbermsgs", ftypes.UINT8, nil, nil, nil, "The number of messages in this packet")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.open = ProtoField.new("Open", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.open", ftypes.INT32, nil, nil, nil, "The First price of the series for the day. Use the Price scale from the series index mapping.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.option_symbol_root = ProtoField.new("Option Symbol Root", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.optionsymbolroot", ftypes.STRING, nil, nil, nil, "Root symbol for options in OCC symbology (EX. BRKB)")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_status_halt_condition = ProtoField.new("Options Status Halt Condition", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.optionsstatushaltcondition", ftypes.STRING, nil, nil, nil, "Halt condition for option series.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_status_market_state = ProtoField.new("Options Status Market State", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.optionsstatusmarketstate", ftypes.STRING, nil, nil, nil, "The current Market State.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.order_id = ProtoField.new("Order Id", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.orderid", ftypes.UINT64, nil, nil, nil, "The unique ID assigned by the matching engine to this order.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.paired_qty = ProtoField.new("Paired Qty", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.pairedqty", ftypes.UINT32, nil, nil, nil, "The number of contracts paired off at the Indicative Match Price.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.participant = ProtoField.new("Participant", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.participant", ftypes.UINT32, nil, nil, nil, "OCC Number for the Clearing firm specified with the order. '0' - (0x00) indicates OCC Number was not specified. Only valid for BOLD (Type = B).")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.pkt_size = ProtoField.new("Pkt Size", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.pktsize", ftypes.UINT16, nil, nil, nil, "The size of the packet in bytes, including this 16 byte packet header")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.position_change = ProtoField.new("Position Change", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.positionchange", ftypes.UINT8, nil, nil, nil, "Defaulted to '0'. If the price didn't change, order keeps position. If price changed, order loses position.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.prev_close_price = ProtoField.new("Prev Close Price", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.prevcloseprice", ftypes.INT32, nil, nil, nil, "The previous day's closing price for this security.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.prev_close_volume = ProtoField.new("Prev Close Volume", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.prevclosevolume", ftypes.UINT32, nil, nil, nil, "The previous day's closing volume for the security.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price = ProtoField.new("Price", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.price", ftypes.INT32, nil, nil, nil, "The order price. Use with the Price Scale from the series index mapping.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price_1 = ProtoField.new("Price 1", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.price1", ftypes.INT32, nil, nil, nil, "Default value is 0. SSR Triggering Trade Price or Indication Low Price depending on Security Status.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price_2 = ProtoField.new("Price 2", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.price2", ftypes.INT32, nil, nil, nil, "Default value is 0. Indication High Price if securityStatus = G or I.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price_resolution = ProtoField.new("Price Resolution", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.priceresolution", ftypes.UINT8, nil, nil, nil, "Price resolution.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price_scale_code = ProtoField.new("Price Scale Code", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.pricescalecode", ftypes.UINT8, nil, nil, nil, "Specifies placement of the decimal point in price fields for this security.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price_type = ProtoField.new("Price Type", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.pricetype", ftypes.UINT8, nil, nil, nil, "Price type indicator.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.printable_flag = ProtoField.new("Printable Flag", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.printableflag", ftypes.UINT8, nil, nil, nil, "Indicates whether trade is included in total volume.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.product_id = ProtoField.new("Product Id", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.productid", ftypes.UINT8, nil, nil, nil, "The unique ID for this NYSE feed listed in the feed's client specification.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.put_or_call = ProtoField.new("Put Or Call", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.putorcall", ftypes.UINT8, nil, nil, nil, "Put or Call indicator.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.request_seq_num = ProtoField.new("Request Seq Num", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.requestseqnum", ftypes.UINT32, nil, nil, nil, "The sequence number of the request message sent by the client.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.reserved_1 = ProtoField.new("Reserved 1", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.reserved_2 = ProtoField.new("Reserved 2", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved for Future use")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.reserved_3 = ProtoField.new("Reserved 3", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.reserved3", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.reserved_4 = ProtoField.new("Reserved 4", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.retransmit_method = ProtoField.new("Retransmit Method", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.retransmitmethod", ftypes.UINT8, nil, nil, nil, "The delivery method for the requested symbol index mapping information. 0 - deliver via UDP")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.rfq_side = ProtoField.new("Rfq Side", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.rfqside", ftypes.STRING, nil, nil, nil, "Side of the RFQ.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.rfq_status = ProtoField.new("Rfq Status", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.rfqstatus", ftypes.STRING, nil, nil, nil, "Status field for CUBE/COA")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.round_lot = ProtoField.new("Round Lot", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.roundlot", ftypes.STRING, nil, nil, nil, "Round Lots Accepted.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.second_reserved_4 = ProtoField.new("Second Reserved 4", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.secondreserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.seconds_utc = ProtoField.new("Seconds", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds since Jan 1, 1970 00:00:00 UTC")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.seconds = ProtoField.new("Seconds", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds since Jan 1, 1970 00:00:00 UTC")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.security_status = ProtoField.new("Security Status", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.securitystatus", ftypes.STRING, nil, nil, nil, "The new status that this security is transitioning to.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.security_type = ProtoField.new("Security Type", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.securitytype", ftypes.STRING, nil, nil, nil, "Type of Security used by Pillar markets.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.send_time_utc = ProtoField.new("Send Time", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this packet was published to the multicast channel")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.send_time = ProtoField.new("Send Time", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this packet was published to the multicast channel")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.seq_num = ProtoField.new("Seq Num", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.seqnum", ftypes.UINT32, nil, nil, nil, "The message sequence number of the first message in this packet")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.series_index = ProtoField.new("Series Index", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.seriesindex", ftypes.UINT32, nil, nil, nil, "The unique ID of this series within this market.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.series_seq_num = ProtoField.new("Series Seq Num", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.seriesseqnum", ftypes.UINT32, nil, nil, nil, "The sequence number of this message in the set of all messages for this series")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.series_status = ProtoField.new("Series Status", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.seriesstatus", ftypes.STRING, nil, nil, nil, "The new status that this series is transitioning to.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.series_type = ProtoField.new("Series Type", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.seriestype", ftypes.UINT8, nil, nil, nil, "Identifies series type.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.session_state = ProtoField.new("Session State", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.sessionstate", ftypes.STRING, nil, nil, nil, "Unused. Defaulted to 0x20.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.side = ProtoField.new("Side", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.side", ftypes.STRING, nil, nil, nil, "The side of the order (Buy/Sell).")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.source_id = ProtoField.new("Source Id", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.sourceid", ftypes.STRING, nil, nil, nil, "The ID of the client requesting this retransmission. All trailing characters should be NULL.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.source_time_utc = ProtoField.new("Source Time", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.sourcetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this msg was generated in the order book, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.source_time = ProtoField.new("Source Time", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.sourcetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this msg was generated in the order book, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.source_time_ns = ProtoField.new("Source Time Ns", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.sourcetimens", ftypes.UINT32, nil, nil, nil, "The nanosecond offset (UTC Time) from the Time Reference message.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.ssr_state = ProtoField.new("Ssr State", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.ssrstate", ftypes.STRING, nil, nil, nil, "The current SSR state.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.ssr_triggering_exchange_id = ProtoField.new("Ssr Triggering Exchange Id", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.ssrtriggeringexchangeid", ftypes.STRING, nil, nil, nil, "Only populated when securityStatus = A and this security is listed on this exchange. Otherwise defaulted to space (0x20).")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.ssr_triggering_volume = ProtoField.new("Ssr Triggering Volume", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.ssrtriggeringvolume", ftypes.UINT32, nil, nil, nil, "Default value is 0. Only populated when securityStatus = A and this security is listed on this exchange.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.status = ProtoField.new("Status", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.status", ftypes.STRING, nil, nil, nil, "The reason why the request was rejected.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.strike_price = ProtoField.new("Strike Price", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.strikeprice", ftypes.STRING, nil, nil, nil, "Strike price. ASCII 0-9 with optional decimal point. EG:51.75, 123 (Option only)")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.symbol = ProtoField.new("Symbol", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.symbol", ftypes.STRING, nil, nil, nil, "Null-terminated ASCII symbol in NYSE Symbology.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.symbol_index = ProtoField.new("Symbol Index", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.symbolindex", ftypes.UINT32, nil, nil, nil, "The unique ID of this symbol for all products within this market.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.symbol_price_scale_code = ProtoField.new("Symbol Price Scale Code", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.symbolpricescalecode", ftypes.UINT8, nil, nil, nil, "Specifies placement of the decimal point in price fields for this security.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.symbol_seq_num = ProtoField.new("Symbol Seq Num", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.symbolseqnum", ftypes.UINT32, nil, nil, nil, "Reserved for future use. Ignore any content.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.system_id = ProtoField.new("System Id", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.systemid", ftypes.UINT8, nil, nil, nil, "ID of the Originating matching engine server.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.time = ProtoField.new("Time", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.time", ftypes.UINT32, nil, nil, nil, "Default value is 0. Format: HHMMSSmmm. SSR Trigger Time if securityStatus = A.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.total_imbalance_qty = ProtoField.new("Total Imbalance Qty", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.totalimbalanceqty", ftypes.UINT32, nil, nil, nil, "The total imbalance quantity at the Indicative Match Price.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.total_quantity = ProtoField.new("Total Quantity", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.totalquantity", ftypes.UINT32)
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.total_refresh_pkts = ProtoField.new("Total Refresh Pkts", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.totalrefreshpkts", ftypes.UINT16, nil, nil, nil, "The total number of refresh packets you should expect in the update")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.total_volume = ProtoField.new("Total Volume", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.totalvolume", ftypes.UINT32, nil, nil, nil, "The cumulative volume for the series throughout the day.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.trade_cond_1 = ProtoField.new("Trade Cond 1", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.tradecond1", ftypes.STRING, nil, nil, nil, "Settlement related conditions.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.trade_id = ProtoField.new("Trade Id", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.tradeid", ftypes.UINT32, nil, nil, nil, "Unique ID assigned by the matching engine to this execution.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.type_ = ProtoField.new("Type", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.type", ftypes.STRING, nil, nil, nil, "Order Type of CUBE/BOLD/COA")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.underlying_index = ProtoField.new("Underlying Index", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.underlyingindex", ftypes.UINT32, nil, nil, nil, "Underlying stock mapping index. NYSE Options Select - for intraday added series, this field will be zeroed out.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Underlying symbol for options in NYSE symbology (EX. BRK B). NYSE Options Select - for intraday added series, this field will be zeroed out.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.unit_of_trade = ProtoField.new("Unit Of Trade", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.unitoftrade", ftypes.UINT16, nil, nil, nil, "The Unit of Trade in shares for this security on the Pillar equity markets. Valid values are 1, 10, 50 and 100. Only populated for the Top and Deep feeds, not for the Complex feed.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.upper_collar = ProtoField.new("Upper Collar", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.uppercollar", ftypes.INT32, nil, nil, nil, "Legal width bid for option")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.volume = ProtoField.new("Volume", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.volume", ftypes.UINT32, nil, nil, nil, "The order quantity in contracts")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.working_price = ProtoField.new("Working Price", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.workingprice", ftypes.INT32, nil, nil, nil, "RFQ Price")

-- Nyse ArcaOptions DeepFeed Pillar 1.2.m Framing
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.message = ProtoField.new("Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.message", ftypes.STRING, nil, nil, nil, "Pillar message")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.message_header = ProtoField.new("Message Header", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.messageheader", ftypes.STRING, nil, nil, nil, "Pillar message header")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.packet = ProtoField.new("Packet", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.packet", ftypes.STRING, nil, nil, nil, "Pillar common client udp packet")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.packet_header = ProtoField.new("Packet Header", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.packetheader", ftypes.STRING, nil, nil, nil, "Pillar common client udp packet header")

-- Nyse ArcaOptions DeepFeed 1.2.m Application Messages
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.complex_series_index_mapping_message = ProtoField.new("Complex Series Index Mapping Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.complexseriesindexmappingmessage", ftypes.STRING, nil, nil, nil, "Published over the real-time data channels at system startup or in the context of a refresh sequence. Provides referential data for a single specified options complex series.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.heartbeat_response_message = ProtoField.new("Heartbeat Response Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.heartbeatresponsemessage", ftypes.STRING, nil, nil, nil, "Clients who remain connected to the Retransmission Server intraday must respond to a Heartbeat with a Heartbeat Response message within 5 seconds.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.message_unavailable_message = ProtoField.new("Message Unavailable Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.messageunavailablemessage", ftypes.STRING, nil, nil, nil, "Sent over the Retransmission multicast channels to inform clients of unavailability of a range of messages.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_add_order_message = ProtoField.new("Options Add Order Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.optionsaddordermessage", ftypes.STRING, nil, nil, nil, "Published when a new visible order has been received and added to the book.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_add_order_refresh_message = ProtoField.new("Options Add Order Refresh Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.optionsaddorderrefreshmessage", ftypes.STRING, nil, nil, nil, "Sent as part of a refresh response for every order currently resting on the book.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_cross_trade_message = ProtoField.new("Options Cross Trade Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.optionscrosstrademessage", ftypes.STRING, nil, nil, nil, "Published on completion of a crossing from the opening and re-opening auction, showing the bulk volume that traded in the auction.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_delete_order_message = ProtoField.new("Options Delete Order Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.optionsdeleteordermessage", ftypes.STRING, nil, nil, nil, "Published when an order is taken off of the book for any reason except for full execution.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_imbalance_message = ProtoField.new("Options Imbalance Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.optionsimbalancemessage", ftypes.STRING, nil, nil, nil, "Published every 5 seconds, during opening and re-opening auctions to update price and volume information.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_modify_order_message = ProtoField.new("Options Modify Order Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.optionsmodifyordermessage", ftypes.STRING, nil, nil, nil, "Sent when the price or volume of an order is changed due to an event other than a cancel-replace, or full or partial execution.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_non_displayed_trade_message = ProtoField.new("Options Non Displayed Trade Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.optionsnondisplayedtrademessage", ftypes.STRING, nil, nil, nil, "Published as a result of a match between two non-displayed orders.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_order_execution_message = ProtoField.new("Options Order Execution Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.optionsorderexecutionmessage", ftypes.STRING, nil, nil, nil, "Sent when an order is partially or fully executed.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_outright_series_summary_message = ProtoField.new("Options Outright Series Summary Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.optionsoutrightseriessummarymessage", ftypes.STRING, nil, nil, nil, "Published every 60 seconds on a separate multicast channel. Provides high, low, open, close and total volume per series.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_replace_order_message = ProtoField.new("Options Replace Order Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.optionsreplaceordermessage", ftypes.STRING, nil, nil, nil, "Published when a cancel/replace order is received. The resting order is replaced with a new order containing the same outright or complex series, side and attribution, a new Order ID, and the price and size specified.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_series_rfq_message = ProtoField.new("Options Series Rfq Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.optionsseriesrfqmessage", ftypes.STRING, nil, nil, nil, "Published for outright series. Generated by the matching engine to solicit interest in an auction or order.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_status_message = ProtoField.new("Options Status Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.optionsstatusmessage", ftypes.STRING, nil, nil, nil, "Informs clients of changes in the status of a specific option outright series and complex series, such as Trading Halts.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_trade_cancel_message = ProtoField.new("Options Trade Cancel Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.optionstradecancelmessage", ftypes.STRING, nil, nil, nil, "Published when an earlier trade has been reported in error.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.outright_series_index_mapping_message = ProtoField.new("Outright Series Index Mapping Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.outrightseriesindexmappingmessage", ftypes.STRING, nil, nil, nil, "Published over the real-time data channels at system startup or in the context of a refresh sequence. Provides referential data for a single specified options outright series.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.refresh_header_message = ProtoField.new("Refresh Header Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.refreshheadermessage", ftypes.STRING, nil, nil, nil, "The first message in each packet of refresh messages published over the Refresh multicast channels.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.refresh_request_message = ProtoField.new("Refresh Request Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.refreshrequestmessage", ftypes.STRING, nil, nil, nil, "Sent by clients via TCP/IP to request a refresh of the state of one or all symbols in a specific channel.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.request_response_message = ProtoField.new("Request Response Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.requestresponsemessage", ftypes.STRING, nil, nil, nil, "Sent immediately via TCP/IP in response to the client's request for retransmission, refresh or Symbol Mapping messages.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.retransmission_request_message = ProtoField.new("Retransmission Request Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.retransmissionrequestmessage", ftypes.STRING, nil, nil, nil, "Sent by clients via TCP/IP to request retransmission of missed messages.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.security_status_message = ProtoField.new("Security Status Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.securitystatusmessage", ftypes.STRING, nil, nil, nil, "Informs clients of changes in the status of a specific security or underlying symbol, such as Trading Halts, Short Sale Restriction state changes, etc.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.sequence_number_reset_message = ProtoField.new("Sequence Number Reset Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.sequencenumberresetmessage", ftypes.STRING, nil, nil, nil, "Sent to reset the Message Sequence Number at start of day, or in response to failure recoveries.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.source_time_reference_message = ProtoField.new("Source Time Reference Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.sourcetimereferencemessage", ftypes.STRING, nil, nil, nil, "Sent at the start of every second during periods of active data publication.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.symbol_clear_message = ProtoField.new("Symbol Clear Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.symbolclearmessage", ftypes.STRING, nil, nil, nil, "In case of a failure and recovery, the publisher may send a full state refresh for every symbol or series affected, preceded by a Symbol Clear message.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.symbol_index_mapping_message = ProtoField.new("Symbol Index Mapping Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.symbolindexmappingmessage", ftypes.STRING, nil, nil, nil, "Published over the real-time data channels at system startup or in the context of a refresh sequence. Provides referential data for a single specified symbol or underlying symbol.")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.symbol_index_mapping_request_message = ProtoField.new("Symbol Index Mapping Request Message", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.symbolindexmappingrequestmessage", ftypes.STRING, nil, nil, nil, "Sent by clients via TCP/IP requesting the Symbol Index Mapping messages for one or all symbols in a specified channel.")

-- Nyse ArcaOptions DeepFeed 1.2.m Session Messages
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.heartbeat = ProtoField.new("Heartbeat", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.heartbeat", ftypes.BYTES, nil, nil, nil, "Pillar heartbeat, a packet header with no messages behind it")

-- Nyse ArcaOptions DeepFeed Pillar 1.2.m Generated Fields
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.complex_series_index_mapping_leg_index = ProtoField.new("Complex Series Index Mapping Leg Index", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.complexseriesindexmappinglegindex", ftypes.UINT16)
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.message_index = ProtoField.new("Message Index", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.messageindex", ftypes.UINT16)
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.messagesequencenumber", ftypes.UINT64)
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.timestamp = ProtoField.new("Timestamp", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.timestamp", ftypes.UINT64)
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.auction_interest_clearing_price_calculate = ProtoField.new("Auction Interest Clearing Price Calculate", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.auctioninterestclearingpricecalculate", ftypes.DOUBLE)
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.continuous_book_clearing_price_calculate = ProtoField.new("Continuous Book Clearing Price Calculate", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.continuousbookclearingpricecalculate", ftypes.DOUBLE)
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.high_price_calculate = ProtoField.new("High Price Calculate", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.highpricecalculate", ftypes.DOUBLE)
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.indicative_match_price_calculate = ProtoField.new("Indicative Match Price Calculate", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.indicativematchpricecalculate", ftypes.DOUBLE)
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.low_price_calculate = ProtoField.new("Low Price Calculate", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.lowpricecalculate", ftypes.DOUBLE)
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.prevcloseprice_calculate = ProtoField.new("PrevClosePrice Calculate", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.prevclosepricecalculate", ftypes.DOUBLE)
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price_calculate = ProtoField.new("Price Calculate", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.pricecalculate", ftypes.DOUBLE)
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price_1_calculate = ProtoField.new("Price 1 Calculate", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.price1calculate", ftypes.DOUBLE)
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price_2_calculate = ProtoField.new("Price 2 Calculate", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.price2calculate", ftypes.DOUBLE)
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.working_price_calculate = ProtoField.new("Working Price Calculate", "nyse.arcaoptions.deepfeed.pillar.v1.2.m.workingpricecalculate", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Nyse ArcaOptions DeepFeed Pillar 1.2.m Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp_format = 3

-- PrevClosePrice Calculate format (true = decimal-scaled, false = raw mantissa)
nyse_arcaoptions_deepfeed_pillar_v1_2_m.format_decimals = true


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nyse ArcaOptions DeepFeed Pillar 1.2.m Element Dissection Options
show.records = true
show.repeating_groups = true
show.application_messages = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Nyse ArcaOptions DeepFeed Pillar 1.2.m Show Options
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.resolve_records = Pref.bool("Store Records", show.records, "Cache records and resolve cross-packet lookups")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs_changed()

  -- Check if preferences have changed
  if show.records ~= omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.resolve_records then
    show.records = omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.resolve_records
  end
  if show.application_messages ~= omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_application_messages then
    show.application_messages = omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_application_messages
  end
  if show.headers ~= omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_headers then
    show.headers = omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_headers
  end
  if show.padding ~= omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_padding then
    show.padding = omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_padding
  end
  if show.repeating_groups ~= omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_repeating_groups then
    show.repeating_groups = omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_repeating_groups
  end
  if show.structs ~= omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_structs then
    show.structs = omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_structs
  end
  if show.indexes ~= omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_indexes then
    show.indexes = omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_indexes
  end
  if show.sequences ~= omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_sequences then
    show.sequences = omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.show_sequences
  end
  if nyse_arcaoptions_deepfeed_pillar_v1_2_m.format_decimals ~= omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.format_decimals then
    nyse_arcaoptions_deepfeed_pillar_v1_2_m.format_decimals = omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.format_decimals
  end
  if nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp_format ~= omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.timestamp_format then
    nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp_format = omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.prefs.timestamp_format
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
nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation = {}
nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.data = function(packet)
  local key = nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.key(packet)
  local data = nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.flows[key]
  if data == nil then
    data = { source_time = { last = nil, frames = {} }, symbol_index_mapping_message = {}, outright_series_index_mapping_message = {} }
    nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.current = nil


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


-----------------------------------------------------------------------
-- Nyse ArcaOptions DeepFeed Pillar 1.2.m Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Auction Id: Auction ID for CUBE/COA

nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_id = {}

-- Size: Auction Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_id.size = 8

-- Parse: Auction Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_id.parse = TvbRange.le_uint64

-- Display: Auction Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_id.display = function(value)
  return "Auction Id: "..value
end

-- Dissect: Auction Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_id.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.auction_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Interest Clearing Price: The price at which all eligible auction-only interest would
-- trade, subject to auction collars.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_interest_clearing_price = {}

-- Size: Auction Interest Clearing Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_interest_clearing_price.size = 4

-- Parse: Auction Interest Clearing Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_interest_clearing_price.parse = TvbRange.le_int

-- Display: Auction Interest Clearing Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_interest_clearing_price.display = function(value)
  return "Auction Interest Clearing Price: "..value
end

-- Dissect: Auction Interest Clearing Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_interest_clearing_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_interest_clearing_price.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_interest_clearing_price.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_interest_clearing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.auction_interest_clearing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Status: Indicates the Auction Status.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_status = {}

-- Size: Auction Status
nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_status.size = 1

-- Parse: Auction Status
nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_status.parse = TvbRange.uint

-- Display: Auction Status
nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_status.labels = {
  [0] = "Auction Status: Will Run As Usual (0)",
  [4] = "Auction Status: Auction Will Not Run Because Legal Width Quote Does Not Exist (4)",
  [5] = "Auction Status: Auction Will Not Run Because Market Maker Quote Is Not Received (5)",
}

nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_status.display = function(value)
  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_status.labels[value] or "Auction Status: Unknown("..value..")"
end

-- Dissect: Auction Status
nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_status.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_status.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.auction_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Type: Type of Auction.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_type = {}

-- Size: Auction Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_type.size = 1

-- Display: Auction Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Auction Type: No Value"
  end

  if value == "O" then
    return "Auction Type: Early Opening Auction (O)"
  end
  if value == "M" then
    return "Auction Type: Core Opening Auction (M)"
  end
  if value == "H" then
    return "Auction Type: Reopening Auction Halt Resume (H)"
  end

  return "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.auction_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Begin Seq Num: The beginning sequence number of the range of messages to be retransmitted.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.begin_seq_num = {}

-- Size: Begin Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.begin_seq_num.size = 4

-- Parse: Begin Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.begin_seq_num.parse = TvbRange.le_uint

-- Display: Begin Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.begin_seq_num.display = function(value)
  return "Begin Seq Num: "..value
end

-- Dissect: Begin Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.begin_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.begin_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.begin_seq_num.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.begin_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.begin_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Capacity: Customer or Firm capacity specified with the order. Only valid for BOLD (Type = B).

nyse_arcaoptions_deepfeed_pillar_v1_2_m.capacity = {}

-- Size: Capacity
nyse_arcaoptions_deepfeed_pillar_v1_2_m.capacity.size = 1

-- Display: Capacity
nyse_arcaoptions_deepfeed_pillar_v1_2_m.capacity.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Capacity: No Value"
  end

  if value == " " then
    return "Capacity: Na Space Or 0 X 20 (<whitespace>)"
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
  if value == "5" then
    return "Capacity: Away Market Maker (5)"
  end
  if value == "8" then
    return "Capacity: Professional Customer (8)"
  end

  return "Capacity: Unknown("..value..")"
end

-- Dissect: Capacity
nyse_arcaoptions_deepfeed_pillar_v1_2_m.capacity.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.capacity.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.capacity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Channel Id: The ID of the multicast channel over which the packet was sent.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.channel_id = {}

-- Size: Channel Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.channel_id.size = 1

-- Parse: Channel Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.channel_id.parse = TvbRange.uint

-- Display: Channel Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.channel_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.channel_id.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.channel_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Close: The Last price of the series for the day. Use the Price scale from the series index
-- mapping.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.close = {}

-- Size: Close
nyse_arcaoptions_deepfeed_pillar_v1_2_m.close.size = 4

-- Parse: Close
nyse_arcaoptions_deepfeed_pillar_v1_2_m.close.parse = TvbRange.le_int

-- Display: Close
nyse_arcaoptions_deepfeed_pillar_v1_2_m.close.display = function(value)
  return "Close: "..value
end

-- Dissect: Close
nyse_arcaoptions_deepfeed_pillar_v1_2_m.close.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.close.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.close.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.close, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Only Indicator: Closing Only Indicator. NYSE Options Select - for intraday added series,
-- this field will be zeroed out.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.closing_only_indicator = {}

-- Size: Closing Only Indicator
nyse_arcaoptions_deepfeed_pillar_v1_2_m.closing_only_indicator.size = 1

-- Display: Closing Only Indicator
nyse_arcaoptions_deepfeed_pillar_v1_2_m.closing_only_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Closing Only Indicator: No Value"
  end

  if value == "0" then
    return "Closing Only Indicator: Normal Series (0)"
  end
  if value == "1" then
    return "Closing Only Indicator: Closing Only Series (1)"
  end

  return "Closing Only Indicator: Unknown("..value..")"
end

-- Dissect: Closing Only Indicator
nyse_arcaoptions_deepfeed_pillar_v1_2_m.closing_only_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.closing_only_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.closing_only_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.closing_only_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Continuous Book Clearing Price: The price at which all interest on the book can trade, including
-- auction and imbalance offset interest, and disregarding auction collars.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.continuous_book_clearing_price = {}

-- Size: Continuous Book Clearing Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.continuous_book_clearing_price.size = 4

-- Parse: Continuous Book Clearing Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.continuous_book_clearing_price.parse = TvbRange.le_int

-- Display: Continuous Book Clearing Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.continuous_book_clearing_price.display = function(value)
  return "Continuous Book Clearing Price: "..value
end

-- Dissect: Continuous Book Clearing Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.continuous_book_clearing_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.continuous_book_clearing_price.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.continuous_book_clearing_price.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.continuous_book_clearing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.continuous_book_clearing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contract Multiplier: Number of Underlying shares per option contract. NYSE Options Select - for
-- intraday added series, this field will be zeroed out.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.contract_multiplier = {}

-- Size: Contract Multiplier
nyse_arcaoptions_deepfeed_pillar_v1_2_m.contract_multiplier.size = 2

-- Parse: Contract Multiplier
nyse_arcaoptions_deepfeed_pillar_v1_2_m.contract_multiplier.parse = TvbRange.le_uint

-- Display: Contract Multiplier
nyse_arcaoptions_deepfeed_pillar_v1_2_m.contract_multiplier.display = function(value)
  return "Contract Multiplier: "..value
end

-- Dissect: Contract Multiplier
nyse_arcaoptions_deepfeed_pillar_v1_2_m.contract_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.contract_multiplier.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.contract_multiplier.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.contract_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.contract_multiplier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cross Id: Unique identifier for this Cross Trade.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.cross_id = {}

-- Size: Cross Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.cross_id.size = 4

-- Parse: Cross Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.cross_id.parse = TvbRange.le_uint

-- Display: Cross Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.cross_id.display = function(value)
  return "Cross Id: "..value
end

-- Dissect: Cross Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.cross_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.cross_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.cross_id.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.cross_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.cross_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cross Type: Reason for the crossing from the opening and re-opening auction.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.cross_type = {}

-- Size: Cross Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.cross_type.size = 1

-- Display: Cross Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.cross_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cross Type: No Value"
  end

  if value == "E" then
    return "Cross Type: Market Center Early Opening Auction (E)"
  end
  if value == "O" then
    return "Cross Type: Market Center Opening Auction (O)"
  end
  if value == "5" then
    return "Cross Type: Market Center Reopening Auction (5)"
  end

  return "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.cross_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.cross_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Current Refresh Pkt: The current refresh packet in the update

nyse_arcaoptions_deepfeed_pillar_v1_2_m.current_refresh_pkt = {}

-- Size: Current Refresh Pkt
nyse_arcaoptions_deepfeed_pillar_v1_2_m.current_refresh_pkt.size = 2

-- Parse: Current Refresh Pkt
nyse_arcaoptions_deepfeed_pillar_v1_2_m.current_refresh_pkt.parse = TvbRange.le_uint

-- Display: Current Refresh Pkt
nyse_arcaoptions_deepfeed_pillar_v1_2_m.current_refresh_pkt.display = function(value)
  return "Current Refresh Pkt: "..value
end

-- Dissect: Current Refresh Pkt
nyse_arcaoptions_deepfeed_pillar_v1_2_m.current_refresh_pkt.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.current_refresh_pkt.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.current_refresh_pkt.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.current_refresh_pkt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.current_refresh_pkt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cust Indicator: Capacity of the order.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.cust_indicator = {}

-- Size: Cust Indicator
nyse_arcaoptions_deepfeed_pillar_v1_2_m.cust_indicator.size = 1

-- Display: Cust Indicator
nyse_arcaoptions_deepfeed_pillar_v1_2_m.cust_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cust Indicator: No Value"
  end

  if value == "C" then
    return "Cust Indicator: Customer (C)"
  end
  if value == "N" then
    return "Cust Indicator: Non Customer (N)"
  end
  if value == "D" then
    return "Cust Indicator: Derived For Future Use (D)"
  end

  return "Cust Indicator: Unknown("..value..")"
end

-- Dissect: Cust Indicator
nyse_arcaoptions_deepfeed_pillar_v1_2_m.cust_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.cust_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.cust_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.cust_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delivery Flag: A flag that indicates whether this is an original, retransmitted, or ‘replayed’
-- message

nyse_arcaoptions_deepfeed_pillar_v1_2_m.delivery_flag = {}

-- Size: Delivery Flag
nyse_arcaoptions_deepfeed_pillar_v1_2_m.delivery_flag.size = 1

-- Parse: Delivery Flag
nyse_arcaoptions_deepfeed_pillar_v1_2_m.delivery_flag.parse = TvbRange.uint

-- Display: Delivery Flag
nyse_arcaoptions_deepfeed_pillar_v1_2_m.delivery_flag.labels = {
  [1] = "Delivery Flag: Heartbeat (1)",
  [10] = "Delivery Flag: Pillar Failover (10)",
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

nyse_arcaoptions_deepfeed_pillar_v1_2_m.delivery_flag.display = function(value)
  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.delivery_flag.labels[value] or "Delivery Flag: Unknown("..value..")"
end

-- Dissect: Delivery Flag
nyse_arcaoptions_deepfeed_pillar_v1_2_m.delivery_flag.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.delivery_flag.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.delivery_flag.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.delivery_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.delivery_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Seq Num: The end sequence number of the range of messages to be retransmitted.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.end_seq_num = {}

-- Size: End Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.end_seq_num.size = 4

-- Parse: End Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.end_seq_num.parse = TvbRange.le_uint

-- Display: End Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.end_seq_num.display = function(value)
  return "End Seq Num: "..value
end

-- Dissect: End Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.end_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.end_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.end_seq_num.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.end_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.end_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Eth Eligible: The Outright series for the underlying symbol is eligible for Extended Trading
-- Sessions. 0 - Not eligible, 1 - Eligible.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.eth_eligible = {}

-- Size: Eth Eligible
nyse_arcaoptions_deepfeed_pillar_v1_2_m.eth_eligible.size = 1

-- Parse: Eth Eligible
nyse_arcaoptions_deepfeed_pillar_v1_2_m.eth_eligible.parse = TvbRange.uint

-- Display: Eth Eligible
nyse_arcaoptions_deepfeed_pillar_v1_2_m.eth_eligible.labels = {
  [0] = "Eth Eligible: Not Eligible (0)",
  [1] = "Eth Eligible: Eligible (1)",
}

nyse_arcaoptions_deepfeed_pillar_v1_2_m.eth_eligible.display = function(value)
  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.eth_eligible.labels[value] or "Eth Eligible: Unknown("..value..")"
end

-- Dissect: Eth Eligible
nyse_arcaoptions_deepfeed_pillar_v1_2_m.eth_eligible.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.eth_eligible.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.eth_eligible.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.eth_eligible.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.eth_eligible, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exchange Code: For listed equity markets, the market where this symbol is listed.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.exchange_code = {}

-- Size: Exchange Code
nyse_arcaoptions_deepfeed_pillar_v1_2_m.exchange_code.size = 1

-- Display: Exchange Code
nyse_arcaoptions_deepfeed_pillar_v1_2_m.exchange_code.display = function(value)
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
  if value == " " then
    return "Exchange Code: Otc Or Index Based Product Space Or 0 X 20 (<whitespace>)"
  end

  return "Exchange Code: Unknown("..value..")"
end

-- Dissect: Exchange Code
nyse_arcaoptions_deepfeed_pillar_v1_2_m.exchange_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.exchange_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.exchange_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.exchange_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Firm Id: The market participant's firm ID (always space). ' ' - (space or 0x20)

nyse_arcaoptions_deepfeed_pillar_v1_2_m.firm_id = {}

-- Size: Firm Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.firm_id.size = 5

-- Display: Firm Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.firm_id.display = function(value)
  return "Firm Id: "..value
end

-- Dissect: Firm Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.firm_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.firm_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.firm_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.firm_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Halt Condition: Halt condition.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.halt_condition = {}

-- Size: Halt Condition
nyse_arcaoptions_deepfeed_pillar_v1_2_m.halt_condition.size = 1

-- Display: Halt Condition
nyse_arcaoptions_deepfeed_pillar_v1_2_m.halt_condition.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Halt Condition: No Value"
  end

  if value == "~" then
    return "Halt Condition: Security Not Delayedhalted (~)"
  end
  if value == "D" then
    return "Halt Condition: News Released (D)"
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
    return "Halt Condition: ETF IIV/ETF Components Prices Not Available (F)"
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
nyse_arcaoptions_deepfeed_pillar_v1_2_m.halt_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.halt_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.halt_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.halt_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Price: The Highest price of the series for the day. Use the Price scale from the series
-- index mapping.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.high_price = {}

-- Size: High Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.high_price.size = 4

-- Parse: High Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.high_price.parse = TvbRange.le_int

-- Display: High Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.high_price.display = function(value)
  return "High Price: "..value
end

-- Dissect: High Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.high_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.high_price.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.high_price.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.high_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Id: ID of the originating Matching Engine partition to which this message applies.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.id = {}

-- Size: Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.id.size = 4

-- Parse: Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.id.parse = TvbRange.le_uint

-- Display: Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.id.display = function(value)
  return "Id: "..value
end

-- Dissect: Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.id.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.id.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Imbalance Side: The side of the TotalImbalanceQty.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.imbalance_side = {}

-- Size: Imbalance Side
nyse_arcaoptions_deepfeed_pillar_v1_2_m.imbalance_side.size = 1

-- Display: Imbalance Side
nyse_arcaoptions_deepfeed_pillar_v1_2_m.imbalance_side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Imbalance Side: No Value"
  end

  if value == "B" then
    return "Imbalance Side: Buy Side (B)"
  end
  if value == "S" then
    return "Imbalance Side: Sell Side (S)"
  end
  if value == " " then
    return "Imbalance Side: Space Or 0 X 20 Indicates No Imbalance (<whitespace>)"
  end

  return "Imbalance Side: Unknown("..value..")"
end

-- Dissect: Imbalance Side
nyse_arcaoptions_deepfeed_pillar_v1_2_m.imbalance_side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.imbalance_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.imbalance_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.imbalance_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Indicative Match Price: The price at which the highest number of contracts would trade, subject
-- to auction collars.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.indicative_match_price = {}

-- Size: Indicative Match Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.indicative_match_price.size = 4

-- Parse: Indicative Match Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.indicative_match_price.parse = TvbRange.le_int

-- Display: Indicative Match Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.indicative_match_price.display = function(value)
  return "Indicative Match Price: "..value
end

-- Dissect: Indicative Match Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.indicative_match_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.indicative_match_price.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.indicative_match_price.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.indicative_match_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.indicative_match_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Seq Num: The last sequence number sent on the channel for any symbol. The refresh is the
-- state of the order book as of this sequence number.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.last_seq_num = {}

-- Size: Last Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.last_seq_num.size = 4

-- Parse: Last Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.last_seq_num.parse = TvbRange.le_uint

-- Display: Last Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.last_seq_num.display = function(value)
  return "Last Seq Num: "..value
end

-- Dissect: Last Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.last_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.last_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.last_seq_num.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.last_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.last_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Symbol Seq Num: The last symbol sequence number sent for this symbol. The refresh is the
-- symbol state as of this symbol sequence number.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.last_symbol_seq_num = {}

-- Size: Last Symbol Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.last_symbol_seq_num.size = 4

-- Parse: Last Symbol Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.last_symbol_seq_num.parse = TvbRange.le_uint

-- Display: Last Symbol Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.last_symbol_seq_num.display = function(value)
  return "Last Symbol Seq Num: "..value
end

-- Dissect: Last Symbol Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.last_symbol_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.last_symbol_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.last_symbol_seq_num.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.last_symbol_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.last_symbol_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Late Close Eligible: The Outright series for the underlying symbol is eligible for a later Core
-- session close. 0 - Not eligible, 1 - Eligible.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.late_close_eligible = {}

-- Size: Late Close Eligible
nyse_arcaoptions_deepfeed_pillar_v1_2_m.late_close_eligible.size = 1

-- Parse: Late Close Eligible
nyse_arcaoptions_deepfeed_pillar_v1_2_m.late_close_eligible.parse = TvbRange.uint

-- Display: Late Close Eligible
nyse_arcaoptions_deepfeed_pillar_v1_2_m.late_close_eligible.labels = {
  [0] = "Late Close Eligible: Not Eligible (0)",
  [1] = "Late Close Eligible: Eligible (1)",
}

nyse_arcaoptions_deepfeed_pillar_v1_2_m.late_close_eligible.display = function(value)
  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.late_close_eligible.labels[value] or "Late Close Eligible: Unknown("..value..")"
end

-- Dissect: Late Close Eligible
nyse_arcaoptions_deepfeed_pillar_v1_2_m.late_close_eligible.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.late_close_eligible.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.late_close_eligible.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.late_close_eligible.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.late_close_eligible, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Ratio Qty: Leg Ratio. This field will repeat for each leg.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_ratio_qty = {}

-- Size: Leg Ratio Qty
nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_ratio_qty.size = 2

-- Parse: Leg Ratio Qty
nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_ratio_qty.parse = TvbRange.le_uint

-- Display: Leg Ratio Qty
nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_ratio_qty.display = function(value)
  return "Leg Ratio Qty: "..value
end

-- Dissect: Leg Ratio Qty
nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_ratio_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_ratio_qty.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_ratio_qty.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_ratio_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.leg_ratio_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Security Type: Leg Security Type. This field will repeat for each leg.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_security_type = {}

-- Size: Leg Security Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_security_type.size = 1

-- Display: Leg Security Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_security_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Leg Security Type: No Value"
  end

  if value == "O" then
    return "Leg Security Type: Options Series Leg (O)"
  end
  if value == "E" then
    return "Leg Security Type: Equity Stock Leg (E)"
  end
  if value == "F" then
    return "Leg Security Type: Options Flex Leg (F)"
  end

  return "Leg Security Type: Unknown("..value..")"
end

-- Dissect: Leg Security Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_security_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_security_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.leg_security_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Side: Leg side. This field will repeat for each leg.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_side = {}

-- Size: Leg Side
nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_side.size = 1

-- Display: Leg Side
nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Leg Side: No Value"
  end

  if value == "B" then
    return "Leg Side: Buy (B)"
  end
  if value == "S" then
    return "Leg Side: Sell (S)"
  end

  return "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.leg_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lot Size: Round lot size in shares.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.lot_size = {}

-- Size: Lot Size
nyse_arcaoptions_deepfeed_pillar_v1_2_m.lot_size.size = 2

-- Parse: Lot Size
nyse_arcaoptions_deepfeed_pillar_v1_2_m.lot_size.parse = TvbRange.le_uint

-- Display: Lot Size
nyse_arcaoptions_deepfeed_pillar_v1_2_m.lot_size.display = function(value)
  return "Lot Size: "..value
end

-- Dissect: Lot Size
nyse_arcaoptions_deepfeed_pillar_v1_2_m.lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.lot_size.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.lot_size.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.lot_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Price: The Lowest price of the series for the day. Use the Price scale from the series index
-- mapping.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.low_price = {}

-- Size: Low Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.low_price.size = 4

-- Parse: Low Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.low_price.parse = TvbRange.le_int

-- Display: Low Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.low_price.display = function(value)
  return "Low Price: "..value
end

-- Dissect: Low Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.low_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.low_price.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.low_price.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.low_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lower Collar: Legal width offer for option

nyse_arcaoptions_deepfeed_pillar_v1_2_m.lower_collar = {}

-- Size: Lower Collar
nyse_arcaoptions_deepfeed_pillar_v1_2_m.lower_collar.size = 4

-- Parse: Lower Collar
nyse_arcaoptions_deepfeed_pillar_v1_2_m.lower_collar.parse = TvbRange.le_int

-- Display: Lower Collar
nyse_arcaoptions_deepfeed_pillar_v1_2_m.lower_collar.display = function(value)
  return "Lower Collar: "..value
end

-- Dissect: Lower Collar
nyse_arcaoptions_deepfeed_pillar_v1_2_m.lower_collar.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.lower_collar.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.lower_collar.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.lower_collar.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.lower_collar, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Id: ID of the Originating Market.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_id = {}

-- Size: Market Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_id.size = 2

-- Parse: Market Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_id.parse = TvbRange.le_uint

-- Display: Market Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_id.labels = {
  [1] = "Market Id: Nyse Equities (1)",
  [3] = "Market Id: Nyse Arca Equities (3)",
  [4] = "Market Id: Nyse Arca Options (4)",
  [8] = "Market Id: Nyse American Options (8)",
  [9] = "Market Id: Nyse American Equities (9)",
  [10] = "Market Id: Nyse National Equities (10)",
  [11] = "Market Id: Nyse Texas Equities (11)",
  [200] = "Market Id: Nyse Options Select (200)",
}

nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_id.display = function(value)
  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_id.labels[value] or "Market Id: Unknown("..value..")"
end

-- Dissect: Market Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_id.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.market_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Imbalance Qty: The total market order imbalance quantity at the Indicative Match Price.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_imbalance_qty = {}

-- Size: Market Imbalance Qty
nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_imbalance_qty.size = 4

-- Parse: Market Imbalance Qty
nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_imbalance_qty.parse = TvbRange.le_uint

-- Display: Market Imbalance Qty
nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_imbalance_qty.display = function(value)
  return "Market Imbalance Qty: "..value
end

-- Dissect: Market Imbalance Qty
nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_imbalance_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_imbalance_qty.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_imbalance_qty.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_imbalance_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.market_imbalance_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market State: The current Market State.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_state = {}

-- Size: Market State
nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_state.size = 1

-- Display: Market State
nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_state.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Market State: No Value"
  end

  if value == "P" then
    return "Market State: Pre Opening (P)"
  end
  if value == "E" then
    return "Market State: Early Session (E)"
  end
  if value == "O" then
    return "Market State: Core Session (O)"
  end
  if value == "L" then
    return "Market State: Late Session (L)"
  end
  if value == "X" then
    return "Market State: Closed (X)"
  end

  return "Market State: Unknown("..value..")"
end

-- Dissect: Market State
nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_state.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_state.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.market_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maturity Date: Option maturity date - YYMMDD

nyse_arcaoptions_deepfeed_pillar_v1_2_m.maturity_date = {}

-- Size: Maturity Date
nyse_arcaoptions_deepfeed_pillar_v1_2_m.maturity_date.size = 6

-- Parse: Maturity Date
nyse_arcaoptions_deepfeed_pillar_v1_2_m.maturity_date.parse = TvbRange.string

-- Display: Maturity Date
nyse_arcaoptions_deepfeed_pillar_v1_2_m.maturity_date.display = function(value)
  if #value < 6 then
    return "Maturity Date: "..value
  end

  return "Maturity Date: 20"..value:sub(1, 2).."-"..value:sub(3, 4).."-"..value:sub(5, 6)
end

-- Dissect: Maturity Date
nyse_arcaoptions_deepfeed_pillar_v1_2_m.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.maturity_date.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.maturity_date.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.maturity_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Size: The size of this message in bytes

nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_size = {}

-- Size: Message Size
nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_size.size = 2

-- Parse: Message Size
nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_size.parse = TvbRange.le_uint

-- Display: Message Size
nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_size.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_size.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.message_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: The type of this message

nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_type = {}

-- Size: Message Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_type.size = 2

-- Parse: Message Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_type.parse = TvbRange.le_uint

-- Display: Message Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_type.labels = {
  [1] = "Message Type: Sequence Number Reset Message (1)",
  [2] = "Message Type: Source Time Reference Message (2)",
  [3] = "Message Type: Symbol Index Mapping Message (3)",
  [32] = "Message Type: Symbol Clear Message (32)",
  [34] = "Message Type: Security Status Message (34)",
  [50] = "Message Type: Outright Series Index Mapping Message (50)",
  [51] = "Message Type: Options Status Message (51)",
  [60] = "Message Type: Complex Series Index Mapping Message (60)",
  [10] = "Message Type: Retransmission Request Message (10)",
  [35] = "Message Type: Refresh Header Message (35)",
  [15] = "Message Type: Refresh Request Message (15)",
  [13] = "Message Type: Symbol Index Mapping Request Message (13)",
  [31] = "Message Type: Message Unavailable Message (31)",
  [11] = "Message Type: Request Response Message (11)",
  [12] = "Message Type: Heartbeat Response Message (12)",
  [300] = "Message Type: Options Add Order Message (300)",
  [301] = "Message Type: Options Modify Order Message (301)",
  [302] = "Message Type: Options Delete Order Message (302)",
  [303] = "Message Type: Options Order Execution Message (303)",
  [304] = "Message Type: Options Replace Order Message (304)",
  [305] = "Message Type: Options Imbalance Message (305)",
  [306] = "Message Type: Options Add Order Refresh Message (306)",
  [307] = "Message Type: Options Series Rfq Message (307)",
  [310] = "Message Type: Options Non Displayed Trade Message (310)",
  [311] = "Message Type: Options Cross Trade Message (311)",
  [312] = "Message Type: Options Trade Cancel Message (312)",
  [323] = "Message Type: Options Outright Series Summary Message (323)",
}

nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_type.display = function(value)
  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_type.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_type.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mpv: The minimum trade price increment for this security on the Pillar equity markets, in 100ths
-- of a cent. Typically 1, or $0.0001, but for some Tick Pilot stocks, can be 500, or $0.05. Only
-- populated for the Top and Deep feeds, not for the Complex feed.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.mpv = {}

-- Size: Mpv
nyse_arcaoptions_deepfeed_pillar_v1_2_m.mpv.size = 2

-- Parse: Mpv
nyse_arcaoptions_deepfeed_pillar_v1_2_m.mpv.parse = TvbRange.le_uint

-- Display: Mpv
nyse_arcaoptions_deepfeed_pillar_v1_2_m.mpv.display = function(value)
  return "Mpv: "..value
end

-- Translate: Mpv
nyse_arcaoptions_deepfeed_pillar_v1_2_m.mpv.translate = function(raw)
  return raw/10000
end

-- Dissect: Mpv
nyse_arcaoptions_deepfeed_pillar_v1_2_m.mpv.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.mpv.size
  local range = buffer(offset, length)
  local raw = nyse_arcaoptions_deepfeed_pillar_v1_2_m.mpv.parse(range)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.mpv.translate(raw)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.mpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.mpv, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nanoseconds: The nanosecond offset from the Send Time

nyse_arcaoptions_deepfeed_pillar_v1_2_m.nanoseconds = {}

-- Size: Nanoseconds
nyse_arcaoptions_deepfeed_pillar_v1_2_m.nanoseconds.size = 4

-- Parse: Nanoseconds
nyse_arcaoptions_deepfeed_pillar_v1_2_m.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
nyse_arcaoptions_deepfeed_pillar_v1_2_m.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
nyse_arcaoptions_deepfeed_pillar_v1_2_m.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.nanoseconds.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.nanoseconds.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Order Id: The new Order ID of the replacement order

nyse_arcaoptions_deepfeed_pillar_v1_2_m.new_order_id = {}

-- Size: New Order Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.new_order_id.size = 8

-- Parse: New Order Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.new_order_id.parse = TvbRange.le_uint64

-- Display: New Order Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.new_order_id.display = function(value)
  return "New Order Id: "..value
end

-- Dissect: New Order Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.new_order_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.new_order_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.new_order_id.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.new_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.new_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Next Source Seq Num: The sequence number in the next message for this symbol

nyse_arcaoptions_deepfeed_pillar_v1_2_m.next_source_seq_num = {}

-- Size: Next Source Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.next_source_seq_num.size = 4

-- Parse: Next Source Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.next_source_seq_num.parse = TvbRange.le_uint

-- Display: Next Source Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.next_source_seq_num.display = function(value)
  return "Next Source Seq Num: "..value
end

-- Dissect: Next Source Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.next_source_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.next_source_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.next_source_seq_num.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.next_source_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.next_source_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Of Legs: Number of legs in complex symbol. 2 - 12

nyse_arcaoptions_deepfeed_pillar_v1_2_m.no_of_legs = {}

-- Size: No Of Legs
nyse_arcaoptions_deepfeed_pillar_v1_2_m.no_of_legs.size = 2

-- Parse: No Of Legs
nyse_arcaoptions_deepfeed_pillar_v1_2_m.no_of_legs.parse = TvbRange.le_uint

-- Display: No Of Legs
nyse_arcaoptions_deepfeed_pillar_v1_2_m.no_of_legs.display = function(value)
  return "No Of Legs: "..value
end

-- Dissect: No Of Legs
nyse_arcaoptions_deepfeed_pillar_v1_2_m.no_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.no_of_legs.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.no_of_legs.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.no_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.no_of_legs, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Non Displayed Trade Trade Cond 1: Settlement related conditions.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.non_displayed_trade_trade_cond_1 = {}

-- Size: Non Displayed Trade Trade Cond 1
nyse_arcaoptions_deepfeed_pillar_v1_2_m.non_displayed_trade_trade_cond_1.size = 1

-- Display: Non Displayed Trade Trade Cond 1
nyse_arcaoptions_deepfeed_pillar_v1_2_m.non_displayed_trade_trade_cond_1.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Non Displayed Trade Trade Cond 1: No Value"
  end

  if value == "a" then
    return "Non Displayed Trade Trade Cond 1: Outright Series Orderquote Trading Electronically With A Outright Series Cube Order Or Outright Series Cube Order Trading Electronically With Outright Series Cube Contra Order (a)"
  end
  if value == "c" then
    return "Non Displayed Trade Trade Cond 1: Trading Of An Outright Series Qcc Order Or Customer To Customer Cross Order (c)"
  end
  if value == "e" then
    return "Non Displayed Trade Trade Cond 1: Outright Series Floor Trade (e)"
  end
  if value == "I" then
    return "Non Displayed Trade Trade Cond 1: All Outright Series Electronic Trades Excluding Away Market Executions That Were Not Part Of Certain Transactions (I)"
  end
  if value == "S" then
    return "Non Displayed Trade Trade Cond 1: All Outright Series Trades Generated As Part Of An Intermarket Sweep Order (S)"
  end
  if value == "D" then
    return "Non Displayed Trade Trade Cond 1: Transaction Is Being Reported Late But Is In The Correct Sequence (D)"
  end
  if value == "f" then
    return "Non Displayed Trade Trade Cond 1: Complex Order Trades That Were Not Part Of Certain Transactions (f)"
  end
  if value == "g" then
    return "Non Displayed Trade Trade Cond 1: Complex Order Trading Electronically With A Complex Cube Order Or Complex Cube Order Trading Electronically With Complex Cube Contra Order (g)"
  end
  if value == "h" then
    return "Non Displayed Trade Trade Cond 1: Trading Of A Complex Qcc Order Or Customer To Customer Cross Order (h)"
  end
  if value == "i" then
    return "Non Displayed Trade Trade Cond 1: Complex Order To Complex Order Floor Trade (i)"
  end
  if value == "j" then
    return "Non Displayed Trade Trade Cond 1: Complex Order Trading Electronically With The Outright Series Ordersquotes (j)"
  end
  if value == "m" then
    return "Non Displayed Trade Trade Cond 1: Complex Order To Outright Series Order Floor Trade (m)"
  end
  if value == "p" then
    return "Non Displayed Trade Trade Cond 1: Complex Order With Stock To Complex Order With Stock Floor Trade (p)"
  end
  if value == "s" then
    return "Non Displayed Trade Trade Cond 1: Complex Order With Stock To Outright Series Order Floor Trade (s)"
  end
  if value == "v" then
    return "Non Displayed Trade Trade Cond 1: Extended Hours Trade (v)"
  end
  if value == "H" then
    return "Non Displayed Trade Trade Cond 1: Late Report Of The Opening Trade In The Correct Sequence (H)"
  end
  if value == "F" then
    return "Non Displayed Trade Trade Cond 1: Late Report Of The Opening Trade Out Of Sequence (F)"
  end
  if value == "B" then
    return "Non Displayed Trade Trade Cond 1: Transaction Is Being Reported Late And Is Out Of Sequence (B)"
  end

  return "Non Displayed Trade Trade Cond 1: Unknown("..value..")"
end

-- Dissect: Non Displayed Trade Trade Cond 1
nyse_arcaoptions_deepfeed_pillar_v1_2_m.non_displayed_trade_trade_cond_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.non_displayed_trade_trade_cond_1.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.non_displayed_trade_trade_cond_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.non_displayed_trade_trade_cond_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Msgs: The number of messages in this packet

nyse_arcaoptions_deepfeed_pillar_v1_2_m.number_msgs = {}

-- Size: Number Msgs
nyse_arcaoptions_deepfeed_pillar_v1_2_m.number_msgs.size = 1

-- Parse: Number Msgs
nyse_arcaoptions_deepfeed_pillar_v1_2_m.number_msgs.parse = TvbRange.uint

-- Display: Number Msgs
nyse_arcaoptions_deepfeed_pillar_v1_2_m.number_msgs.display = function(value)
  return "Number Msgs: "..value
end

-- Dissect: Number Msgs
nyse_arcaoptions_deepfeed_pillar_v1_2_m.number_msgs.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.number_msgs.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.number_msgs.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.number_msgs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.number_msgs, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open: The First price of the series for the day. Use the Price scale from the series index
-- mapping.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.open = {}

-- Size: Open
nyse_arcaoptions_deepfeed_pillar_v1_2_m.open.size = 4

-- Parse: Open
nyse_arcaoptions_deepfeed_pillar_v1_2_m.open.parse = TvbRange.le_int

-- Display: Open
nyse_arcaoptions_deepfeed_pillar_v1_2_m.open.display = function(value)
  return "Open: "..value
end

-- Dissect: Open
nyse_arcaoptions_deepfeed_pillar_v1_2_m.open.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.open.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.open.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.open.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.open, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Option Symbol Root: Root symbol for options in OCC symbology (EX. BRKB)

nyse_arcaoptions_deepfeed_pillar_v1_2_m.option_symbol_root = {}

-- Size: Option Symbol Root
nyse_arcaoptions_deepfeed_pillar_v1_2_m.option_symbol_root.size = 6

-- Display: Option Symbol Root
nyse_arcaoptions_deepfeed_pillar_v1_2_m.option_symbol_root.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Option Symbol Root: No Value"
  end

  return "Option Symbol Root: "..value
end

-- Dissect: Option Symbol Root
nyse_arcaoptions_deepfeed_pillar_v1_2_m.option_symbol_root.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.option_symbol_root.size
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

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.option_symbol_root.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.option_symbol_root, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Options Status Halt Condition: Halt condition for option series.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_halt_condition = {}

-- Size: Options Status Halt Condition
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_halt_condition.size = 1

-- Display: Options Status Halt Condition
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_halt_condition.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Options Status Halt Condition: No Value"
  end

  if value == "~" then
    return "Options Status Halt Condition: Series Not Delayedhalted (~)"
  end
  if value == "h" then
    return "Options Status Halt Condition: Option Series Is Halted (h)"
  end

  return "Options Status Halt Condition: Unknown("..value..")"
end

-- Dissect: Options Status Halt Condition
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_halt_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_halt_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_halt_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_status_halt_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Options Status Market State: The current Market State.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_market_state = {}

-- Size: Options Status Market State
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_market_state.size = 1

-- Display: Options Status Market State
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_market_state.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Options Status Market State: No Value"
  end

  if value == "P" then
    return "Options Status Market State: Pre Opening (P)"
  end
  if value == "O" then
    return "Options Status Market State: Core Session (O)"
  end
  if value == "X" then
    return "Options Status Market State: Closed (X)"
  end
  if value == "E" then
    return "Options Status Market State: Early Session Eth Eligible Only (E)"
  end
  if value == "L" then
    return "Options Status Market State: Late Session Eth Eligible Only (L)"
  end

  return "Options Status Market State: Unknown("..value..")"
end

-- Dissect: Options Status Market State
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_market_state.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_market_state.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_market_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_status_market_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: The unique ID assigned by the matching engine to this order.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.order_id = {}

-- Size: Order Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.order_id.size = 8

-- Parse: Order Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.order_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.order_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.order_id.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Paired Qty: The number of contracts paired off at the Indicative Match Price.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.paired_qty = {}

-- Size: Paired Qty
nyse_arcaoptions_deepfeed_pillar_v1_2_m.paired_qty.size = 4

-- Parse: Paired Qty
nyse_arcaoptions_deepfeed_pillar_v1_2_m.paired_qty.parse = TvbRange.le_uint

-- Display: Paired Qty
nyse_arcaoptions_deepfeed_pillar_v1_2_m.paired_qty.display = function(value)
  return "Paired Qty: "..value
end

-- Dissect: Paired Qty
nyse_arcaoptions_deepfeed_pillar_v1_2_m.paired_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.paired_qty.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.paired_qty.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.paired_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.paired_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participant: OCC Number for the Clearing firm specified with the order. '0' - (0x00) indicates
-- OCC Number was not specified. Only valid for BOLD (Type = B).

nyse_arcaoptions_deepfeed_pillar_v1_2_m.participant = {}

-- Size: Participant
nyse_arcaoptions_deepfeed_pillar_v1_2_m.participant.size = 4

-- Parse: Participant
nyse_arcaoptions_deepfeed_pillar_v1_2_m.participant.parse = TvbRange.le_uint

-- Display: Participant
nyse_arcaoptions_deepfeed_pillar_v1_2_m.participant.display = function(value)
  return "Participant: "..value
end

-- Dissect: Participant
nyse_arcaoptions_deepfeed_pillar_v1_2_m.participant.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.participant.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.participant.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.participant.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.participant, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pkt Size: The size of the packet in bytes, including this 16 byte packet header

nyse_arcaoptions_deepfeed_pillar_v1_2_m.pkt_size = {}

-- Size: Pkt Size
nyse_arcaoptions_deepfeed_pillar_v1_2_m.pkt_size.size = 2

-- Parse: Pkt Size
nyse_arcaoptions_deepfeed_pillar_v1_2_m.pkt_size.parse = TvbRange.le_uint

-- Display: Pkt Size
nyse_arcaoptions_deepfeed_pillar_v1_2_m.pkt_size.display = function(value)
  return "Pkt Size: "..value
end

-- Dissect: Pkt Size
nyse_arcaoptions_deepfeed_pillar_v1_2_m.pkt_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.pkt_size.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.pkt_size.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.pkt_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.pkt_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Position Change: Defaulted to '0'. If the price didn't change, order keeps position. If price
-- changed, order loses position.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.position_change = {}

-- Size: Position Change
nyse_arcaoptions_deepfeed_pillar_v1_2_m.position_change.size = 1

-- Parse: Position Change
nyse_arcaoptions_deepfeed_pillar_v1_2_m.position_change.parse = TvbRange.uint

-- Display: Position Change
nyse_arcaoptions_deepfeed_pillar_v1_2_m.position_change.display = function(value)
  return "Position Change: "..value
end

-- Dissect: Position Change
nyse_arcaoptions_deepfeed_pillar_v1_2_m.position_change.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.position_change.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.position_change.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.position_change.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.position_change, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Prev Close Price: The previous day's closing price for this security.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_price = {}

-- Size: Prev Close Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_price.size = 4

-- Parse: Prev Close Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_price.parse = TvbRange.le_int

-- Display: Prev Close Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_price.display = function(value)
  return "Prev Close Price: "..value
end

-- Dissect: Prev Close Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_price.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_price.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.prev_close_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Prev Close Volume: The previous day's closing volume for the security.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_volume = {}

-- Size: Prev Close Volume
nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_volume.size = 4

-- Parse: Prev Close Volume
nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_volume.parse = TvbRange.le_uint

-- Display: Prev Close Volume
nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_volume.display = function(value)
  return "Prev Close Volume: "..value
end

-- Dissect: Prev Close Volume
nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_volume.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_volume.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.prev_close_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: The order price. Use with the Price Scale from the series index mapping.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.price = {}

-- Size: Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price.size = 4

-- Parse: Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price.parse = TvbRange.le_int

-- Display: Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price.display = function(value)
  return "Price: "..value
end

-- Dissect: Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price 1: Default value is 0. SSR Triggering Trade Price or Indication Low Price depending on
-- Security Status.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_1 = {}

-- Size: Price 1
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_1.size = 4

-- Parse: Price 1
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_1.parse = TvbRange.le_int

-- Display: Price 1
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_1.display = function(value)
  return "Price 1: "..value
end

-- Dissect: Price 1
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_1.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_1.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price 2: Default value is 0. Indication High Price if securityStatus = G or I.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_2 = {}

-- Size: Price 2
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_2.size = 4

-- Parse: Price 2
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_2.parse = TvbRange.le_int

-- Display: Price 2
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_2.display = function(value)
  return "Price 2: "..value
end

-- Dissect: Price 2
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_2.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_2.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Resolution: Price resolution.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_resolution = {}

-- Size: Price Resolution
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_resolution.size = 1

-- Parse: Price Resolution
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_resolution.parse = TvbRange.uint

-- Display: Price Resolution
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_resolution.labels = {
  [0] = "Price Resolution: All Penny (0)",
  [1] = "Price Resolution: Penny Nickel (1)",
  [5] = "Price Resolution: Nickel Dime (5)",
}

nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_resolution.display = function(value)
  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_resolution.labels[value] or "Price Resolution: Unknown("..value..")"
end

-- Dissect: Price Resolution
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_resolution.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_resolution.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_resolution.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_resolution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price_resolution, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Scale Code: Specifies placement of the decimal point in price fields for this security.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_scale_code = {}

-- Size: Price Scale Code
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_scale_code.size = 1

-- Parse: Price Scale Code
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_scale_code.parse = TvbRange.uint

-- Display: Price Scale Code
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_scale_code.display = function(value)
  return "Price Scale Code: "..value
end

-- Dissect: Price Scale Code
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_scale_code.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_scale_code.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price_scale_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Type: Price type indicator.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_type = {}

-- Size: Price Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_type.size = 1

-- Parse: Price Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_type.parse = TvbRange.uint

-- Display: Price Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_type.labels = {
  [0] = "Price Type: Strike Price Is Dollar Amount (0)",
  [1] = "Price Type: Strike Price Is Percent Amount (1)",
}

nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_type.display = function(value)
  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_type.labels[value] or "Price Type: Unknown("..value..")"
end

-- Dissect: Price Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_type.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_type.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Printable Flag: Indicates whether trade is included in total volume.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.printable_flag = {}

-- Size: Printable Flag
nyse_arcaoptions_deepfeed_pillar_v1_2_m.printable_flag.size = 1

-- Parse: Printable Flag
nyse_arcaoptions_deepfeed_pillar_v1_2_m.printable_flag.parse = TvbRange.uint

-- Display: Printable Flag
nyse_arcaoptions_deepfeed_pillar_v1_2_m.printable_flag.labels = {
  [0] = "Printable Flag: Trade Not Included In Total Volume (0)",
  [1] = "Printable Flag: Trade Included In Total Volume (1)",
}

nyse_arcaoptions_deepfeed_pillar_v1_2_m.printable_flag.display = function(value)
  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.printable_flag.labels[value] or "Printable Flag: Unknown("..value..")"
end

-- Dissect: Printable Flag
nyse_arcaoptions_deepfeed_pillar_v1_2_m.printable_flag.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.printable_flag.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.printable_flag.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.printable_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.printable_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Id: The unique ID for this NYSE feed listed in the feed's client specification.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.product_id = {}

-- Size: Product Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.product_id.size = 1

-- Parse: Product Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.product_id.parse = TvbRange.uint

-- Display: Product Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.product_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.product_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.product_id.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.product_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Put Or Call: Put or Call indicator.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.put_or_call = {}

-- Size: Put Or Call
nyse_arcaoptions_deepfeed_pillar_v1_2_m.put_or_call.size = 1

-- Parse: Put Or Call
nyse_arcaoptions_deepfeed_pillar_v1_2_m.put_or_call.parse = TvbRange.uint

-- Display: Put Or Call
nyse_arcaoptions_deepfeed_pillar_v1_2_m.put_or_call.labels = {
  [0] = "Put Or Call: Put (0)",
  [1] = "Put Or Call: Call (1)",
}

nyse_arcaoptions_deepfeed_pillar_v1_2_m.put_or_call.display = function(value)
  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.put_or_call.labels[value] or "Put Or Call: Unknown("..value..")"
end

-- Dissect: Put Or Call
nyse_arcaoptions_deepfeed_pillar_v1_2_m.put_or_call.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.put_or_call.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.put_or_call.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.put_or_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.put_or_call, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request Seq Num: The sequence number of the request message sent by the client.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.request_seq_num = {}

-- Size: Request Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.request_seq_num.size = 4

-- Parse: Request Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.request_seq_num.parse = TvbRange.le_uint

-- Display: Request Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.request_seq_num.display = function(value)
  return "Request Seq Num: "..value
end

-- Dissect: Request Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.request_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.request_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.request_seq_num.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.request_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.request_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: Reserved for future use

nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1 = {}

-- Size: Reserved 1
nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.size = 1

-- Parse: Reserved 1
nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.parse(range):tohex(false, " ")
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 2: Reserved for Future use

nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_2 = {}

-- Size: Reserved 2
nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_2.size = 2

-- Parse: Reserved 2
nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_2.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_2.parse(range):tohex(false, " ")
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 3: Reserved for future use

nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_3 = {}

-- Size: Reserved 3
nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_3.size = 3

-- Parse: Reserved 3
nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_3.parse = TvbRange.bytes

-- Display: Reserved 3
nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_3.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_3.parse(range):tohex(false, " ")
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.reserved_3, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 4: Reserved for future use

nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_4 = {}

-- Size: Reserved 4
nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_4.size = 4

-- Parse: Reserved 4
nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_4.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_4.parse(range):tohex(false, " ")
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Retransmit Method: The delivery method for the requested symbol index mapping information. 0 -
-- deliver via UDP

nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmit_method = {}

-- Size: Retransmit Method
nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmit_method.size = 1

-- Parse: Retransmit Method
nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmit_method.parse = TvbRange.uint

-- Display: Retransmit Method
nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmit_method.labels = {
  [0] = "Retransmit Method: Deliver Via Udp (0)",
}

nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmit_method.display = function(value)
  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmit_method.labels[value] or "Retransmit Method: Unknown("..value..")"
end

-- Dissect: Retransmit Method
nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmit_method.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmit_method.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmit_method.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmit_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.retransmit_method, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rfq Side: Side of the RFQ.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.rfq_side = {}

-- Size: Rfq Side
nyse_arcaoptions_deepfeed_pillar_v1_2_m.rfq_side.size = 1

-- Display: Rfq Side
nyse_arcaoptions_deepfeed_pillar_v1_2_m.rfq_side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Rfq Side: No Value"
  end

  if value == "B" then
    return "Rfq Side: Buy (B)"
  end
  if value == "S" then
    return "Rfq Side: Sell (S)"
  end

  return "Rfq Side: Unknown("..value..")"
end

-- Dissect: Rfq Side
nyse_arcaoptions_deepfeed_pillar_v1_2_m.rfq_side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.rfq_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.rfq_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.rfq_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rfq Status: Status field for CUBE/COA

nyse_arcaoptions_deepfeed_pillar_v1_2_m.rfq_status = {}

-- Size: Rfq Status
nyse_arcaoptions_deepfeed_pillar_v1_2_m.rfq_status.size = 1

-- Display: Rfq Status
nyse_arcaoptions_deepfeed_pillar_v1_2_m.rfq_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Rfq Status: No Value"
  end

  if value == "O" then
    return "Rfq Status: Start Of Rfq Auction (O)"
  end
  if value == "Q" then
    return "Rfq Status: End Of Rfq Auction (Q)"
  end

  return "Rfq Status: Unknown("..value..")"
end

-- Dissect: Rfq Status
nyse_arcaoptions_deepfeed_pillar_v1_2_m.rfq_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.rfq_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.rfq_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.rfq_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Round Lot: Round Lots Accepted.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.round_lot = {}

-- Size: Round Lot
nyse_arcaoptions_deepfeed_pillar_v1_2_m.round_lot.size = 1

-- Display: Round Lot
nyse_arcaoptions_deepfeed_pillar_v1_2_m.round_lot.display = function(value)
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
nyse_arcaoptions_deepfeed_pillar_v1_2_m.round_lot.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.round_lot.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.round_lot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.round_lot, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 4: Reserved for future use

nyse_arcaoptions_deepfeed_pillar_v1_2_m.second_reserved_4 = {}

-- Size: Second Reserved 4
nyse_arcaoptions_deepfeed_pillar_v1_2_m.second_reserved_4.size = 4

-- Parse: Second Reserved 4
nyse_arcaoptions_deepfeed_pillar_v1_2_m.second_reserved_4.parse = TvbRange.bytes

-- Display: Second Reserved 4
nyse_arcaoptions_deepfeed_pillar_v1_2_m.second_reserved_4.display = function(value)
  return "Second Reserved 4: "..value
end

-- Dissect: Second Reserved 4
nyse_arcaoptions_deepfeed_pillar_v1_2_m.second_reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.second_reserved_4.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.second_reserved_4.parse(range):tohex(false, " ")
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.second_reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.second_reserved_4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seconds: Seconds since Jan 1, 1970 00:00:00 UTC

nyse_arcaoptions_deepfeed_pillar_v1_2_m.seconds = {}

-- Size: Seconds
nyse_arcaoptions_deepfeed_pillar_v1_2_m.seconds.size = 4

-- Parse: Seconds
nyse_arcaoptions_deepfeed_pillar_v1_2_m.seconds.parse = TvbRange.le_uint

-- Dissect: Seconds
nyse_arcaoptions_deepfeed_pillar_v1_2_m.seconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.seconds.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.seconds
  if nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp_format == 3 then field = omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Status: The new status that this security is transitioning to.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_status = {}

-- Size: Security Status
nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_status.size = 1

-- Display: Security Status
nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_status.display = function(value)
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
  if value == "7" then
    return "Security Status: Core Pre Opening Eth Eligible Only (7)"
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
  if value == "E" then
    return "Security Status: Early Session (E)"
  end
  if value == "O" then
    return "Security Status: Core Session (O)"
  end
  if value == "L" then
    return "Security Status: Late Session (L)"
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
nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.security_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Type: Type of Security used by Pillar markets.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_type = {}

-- Size: Security Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_type.size = 1

-- Display: Security Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_type.display = function(value)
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
nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.security_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seq Num: The message sequence number of the first message in this packet

nyse_arcaoptions_deepfeed_pillar_v1_2_m.seq_num = {}

-- Size: Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.seq_num.size = 4

-- Parse: Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.seq_num.parse = TvbRange.le_uint

-- Display: Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.seq_num.display = function(value)
  return "Seq Num: "..value
end

-- Dissect: Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.seq_num.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.seq_num.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Series Index: The unique ID of this series within this market.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index = {}

-- Size: Series Index
nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.size = 4

-- Parse: Series Index
nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.parse = TvbRange.le_uint

-- Lookup: Series Index
nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.lookup = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.display(value, buffer, offset, packet, parent)

  if not show.records then
    nyse_arcaoptions_deepfeed_pillar_v1_2_m.outright_series_index_mapping_message.current = nil
    tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.series_index, range, value, display)

    return offset + length, value
  end

  -- Lookup Outright Series Index Mapping Message record
  local record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.current.outright_series_index_mapping_message[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.outright_series_index_mapping_message.current = record

  local field_tree = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.series_index, range, value, display)

  if record ~= nil then
    if record.option_symbol_root ~= nil then
      local entry_option_symbol_root = tree.add(field_tree, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.option_symbol_root, record.option_symbol_root)
      tree.set_generated(entry_option_symbol_root)
    end
    if record.price_scale_code ~= nil then
      local entry_price_scale_code = tree.add(field_tree, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price_scale_code, record.price_scale_code)
      tree.set_generated(entry_price_scale_code)
    end
  end

  return offset + length, value, record
end

-- Display: Series Index
nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.display = function(value)
  return "Series Index: "..value
end

-- Dissect: Series Index
nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.series_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Series Seq Num: The sequence number of this message in the set of all messages for this series

nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num = {}

-- Size: Series Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.size = 4

-- Parse: Series Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.parse = TvbRange.le_uint

-- Display: Series Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.display = function(value)
  return "Series Seq Num: "..value
end

-- Dissect: Series Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.series_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Series Status: The new status that this series is transitioning to.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_status = {}

-- Size: Series Status
nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_status.size = 1

-- Display: Series Status
nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Series Status: No Value"
  end

  if value == "4" then
    return "Series Status: Trading Halt (4)"
  end
  if value == "5" then
    return "Series Status: Resume (5)"
  end
  if value == "6" then
    return "Series Status: Suspend (6)"
  end
  if value == "7" then
    return "Series Status: Core Pre Opening Eth Eligible Only (7)"
  end
  if value == "P" then
    return "Series Status: Pre Opening (P)"
  end
  if value == "B" then
    return "Series Status: Begin Accepting Orders (B)"
  end
  if value == "E" then
    return "Series Status: Early Session Eth Eligible Only (E)"
  end
  if value == "O" then
    return "Series Status: Core Session (O)"
  end
  if value == "L" then
    return "Series Status: Late Session Eth Eligible Only (L)"
  end
  if value == "X" then
    return "Series Status: Closed (X)"
  end

  return "Series Status: Unknown("..value..")"
end

-- Dissect: Series Status
nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.series_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Series Type: Identifies series type.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_type = {}

-- Size: Series Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_type.size = 1

-- Parse: Series Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_type.parse = TvbRange.uint

-- Display: Series Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_type.labels = {
  [0] = "Series Type: Standard (0)",
  [1] = "Series Type: Flex (1)",
  [2] = "Series Type: Flex Percentage (2)",
  [4] = "Series Type: Binary (4)",
}

nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_type.display = function(value)
  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_type.labels[value] or "Series Type: Unknown("..value..")"
end

-- Dissect: Series Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_type.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_type.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.series_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session State: Unused. Defaulted to 0x20.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.session_state = {}

-- Size: Session State
nyse_arcaoptions_deepfeed_pillar_v1_2_m.session_state.size = 1

-- Display: Session State
nyse_arcaoptions_deepfeed_pillar_v1_2_m.session_state.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Session State: No Value"
  end

  return "Session State: "..value
end

-- Dissect: Session State
nyse_arcaoptions_deepfeed_pillar_v1_2_m.session_state.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.session_state.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.session_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.session_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: The side of the order (Buy/Sell).

nyse_arcaoptions_deepfeed_pillar_v1_2_m.side = {}

-- Size: Side
nyse_arcaoptions_deepfeed_pillar_v1_2_m.side.size = 1

-- Display: Side
nyse_arcaoptions_deepfeed_pillar_v1_2_m.side.display = function(value)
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
nyse_arcaoptions_deepfeed_pillar_v1_2_m.side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Id: The ID of the client requesting this retransmission. All trailing characters should be
-- NULL.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_id = {}

-- Size: Source Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_id.size = 10

-- Display: Source Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Source Id: No Value"
  end

  return "Source Id: "..value
end

-- Dissect: Source Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_id.size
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

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.source_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Time: The time when this msg was generated in the order book, in seconds since Jan 1, 1970
-- 00:00:00 UTC.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time = {}

-- Size: Source Time
nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.size = 4

-- Parse: Source Time
nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.parse = TvbRange.le_uint

-- Store: Source Time
nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current = nil

-- Generated: Source Time
nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.source_time
  if nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp_format == 3 then field = omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.source_time_utc end
  local source_time = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(source_time)
end

-- Dissect: Source Time
nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.source_time
  if nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp_format == 3 then field = omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.source_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Time Ns: The nanosecond offset (UTC Time) from the Time Reference message.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns = {}

-- Size: Source Time Ns
nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.size = 4

-- Parse: Source Time Ns
nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.parse = TvbRange.le_uint

-- Display: Source Time Ns
nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.display = function(value)
  return "Source Time Ns: "..value
end

-- Dissect: Source Time Ns
nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.source_time_ns, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ssr State: The current SSR state.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_state = {}

-- Size: Ssr State
nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_state.size = 1

-- Display: Ssr State
nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_state.display = function(value)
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
nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_state.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_state.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.ssr_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ssr Triggering Exchange Id: Only populated when securityStatus = A and this security is listed on
-- this exchange. Otherwise defaulted to space (0x20).

nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_triggering_exchange_id = {}

-- Size: Ssr Triggering Exchange Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_triggering_exchange_id.size = 1

-- Display: Ssr Triggering Exchange Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_triggering_exchange_id.display = function(value)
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
  if value == "S" then
    return "Ssr Triggering Exchange Id: Cts (S)"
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
nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_triggering_exchange_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_triggering_exchange_id.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_triggering_exchange_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.ssr_triggering_exchange_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ssr Triggering Volume: Default value is 0. Only populated when securityStatus = A and this
-- security is listed on this exchange.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_triggering_volume = {}

-- Size: Ssr Triggering Volume
nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_triggering_volume.size = 4

-- Parse: Ssr Triggering Volume
nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_triggering_volume.parse = TvbRange.le_uint

-- Display: Ssr Triggering Volume
nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_triggering_volume.display = function(value)
  return "Ssr Triggering Volume: "..value
end

-- Dissect: Ssr Triggering Volume
nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_triggering_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_triggering_volume.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_triggering_volume.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_triggering_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.ssr_triggering_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status: The reason why the request was rejected.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.status = {}

-- Size: Status
nyse_arcaoptions_deepfeed_pillar_v1_2_m.status.size = 1

-- Display: Status
nyse_arcaoptions_deepfeed_pillar_v1_2_m.status.display = function(value)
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
    return "Status: Rejected Due To Maximum Sequence Range (3)"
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
nyse_arcaoptions_deepfeed_pillar_v1_2_m.status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price: Strike price. ASCII 0-9 with optional decimal point. EG:51.75, 123 (Option only)

nyse_arcaoptions_deepfeed_pillar_v1_2_m.strike_price = {}

-- Size: Strike Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.strike_price.size = 10

-- Display: Strike Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.strike_price.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Strike Price: No Value"
  end

  return "Strike Price: "..value
end

-- Dissect: Strike Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.strike_price.size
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

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.strike_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: Null-terminated ASCII symbol in NYSE Symbology.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol = {}

-- Size: Symbol
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol.size = 11

-- Display: Symbol
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol.size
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

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Index: The unique ID of this symbol for all products within this market.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index = {}

-- Size: Symbol Index
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.size = 4

-- Parse: Symbol Index
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.parse = TvbRange.le_uint

-- Lookup: Symbol Index
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.lookup = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.display(value, buffer, offset, packet, parent)

  if not show.records then
    nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_message.current = nil
    tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.symbol_index, range, value, display)

    return offset + length, value
  end

  -- Lookup Symbol Index Mapping Message record
  local record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.current.symbol_index_mapping_message[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_message.current = record

  local field_tree = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.symbol_index, range, value, display)

  if record ~= nil then
    if record.symbol ~= nil then
      local entry_symbol = tree.add(field_tree, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.symbol, record.symbol)
      tree.set_generated(entry_symbol)
    end
    if record.symbol_price_scale_code ~= nil then
      local entry_symbol_price_scale_code = tree.add(field_tree, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.symbol_price_scale_code, record.symbol_price_scale_code)
      tree.set_generated(entry_symbol_price_scale_code)
    end
  end

  return offset + length, value, record
end

-- Display: Symbol Index
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.display = function(value)
  return "Symbol Index: "..value
end

-- Dissect: Symbol Index
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.symbol_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Price Scale Code: Specifies placement of the decimal point in price fields for this
-- security.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_price_scale_code = {}

-- Size: Symbol Price Scale Code
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_price_scale_code.size = 1

-- Parse: Symbol Price Scale Code
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_price_scale_code.parse = TvbRange.uint

-- Display: Symbol Price Scale Code
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_price_scale_code.labels = {
  [6] = "Symbol Price Scale Code: Low Priced Securities (6)",
  [4] = "Symbol Price Scale Code: Medium Priced Securities (4)",
  [3] = "Symbol Price Scale Code: High Priced Securities (3)",
}

nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_price_scale_code.display = function(value)
  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_price_scale_code.labels[value] or "Symbol Price Scale Code: Unknown("..value..")"
end

-- Dissect: Symbol Price Scale Code
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_price_scale_code.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_price_scale_code.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.symbol_price_scale_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Seq Num: Reserved for future use. Ignore any content.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_seq_num = {}

-- Size: Symbol Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_seq_num.size = 4

-- Parse: Symbol Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_seq_num.parse = TvbRange.le_uint

-- Display: Symbol Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_seq_num.display = function(value)
  return "Symbol Seq Num: "..value
end

-- Dissect: Symbol Seq Num
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_seq_num.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.symbol_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- System Id: ID of the Originating matching engine server.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.system_id = {}

-- Size: System Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.system_id.size = 1

-- Parse: System Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.system_id.parse = TvbRange.uint

-- Display: System Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.system_id.display = function(value)
  return "System Id: "..value
end

-- Dissect: System Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.system_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.system_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.system_id.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.system_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.system_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time: Default value is 0. Format: HHMMSSmmm. SSR Trigger Time if securityStatus = A.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.time = {}

-- Size: Time
nyse_arcaoptions_deepfeed_pillar_v1_2_m.time.size = 4

-- Parse: Time
nyse_arcaoptions_deepfeed_pillar_v1_2_m.time.parse = TvbRange.le_uint

-- Display: Time
nyse_arcaoptions_deepfeed_pillar_v1_2_m.time.display = function(value)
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
nyse_arcaoptions_deepfeed_pillar_v1_2_m.time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.time.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.time.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Imbalance Qty: The total imbalance quantity at the Indicative Match Price.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_imbalance_qty = {}

-- Size: Total Imbalance Qty
nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_imbalance_qty.size = 4

-- Parse: Total Imbalance Qty
nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_imbalance_qty.parse = TvbRange.le_uint

-- Display: Total Imbalance Qty
nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_imbalance_qty.display = function(value)
  return "Total Imbalance Qty: "..value
end

-- Dissect: Total Imbalance Qty
nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_imbalance_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_imbalance_qty.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_imbalance_qty.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_imbalance_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.total_imbalance_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Quantity

nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_quantity = {}

-- Size: Total Quantity
nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_quantity.size = 4

-- Parse: Total Quantity
nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_quantity.parse = TvbRange.le_uint

-- Display: Total Quantity
nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_quantity.display = function(value)
  return "Total Quantity: "..value
end

-- Dissect: Total Quantity
nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_quantity.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_quantity.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.total_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Refresh Pkts: The total number of refresh packets you should expect in the update

nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_refresh_pkts = {}

-- Size: Total Refresh Pkts
nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_refresh_pkts.size = 2

-- Parse: Total Refresh Pkts
nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_refresh_pkts.parse = TvbRange.le_uint

-- Display: Total Refresh Pkts
nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_refresh_pkts.display = function(value)
  return "Total Refresh Pkts: "..value
end

-- Dissect: Total Refresh Pkts
nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_refresh_pkts.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_refresh_pkts.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_refresh_pkts.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_refresh_pkts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.total_refresh_pkts, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Volume: The cumulative volume for the series throughout the day.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_volume = {}

-- Size: Total Volume
nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_volume.size = 4

-- Parse: Total Volume
nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_volume.parse = TvbRange.le_uint

-- Display: Total Volume
nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_volume.display = function(value)
  return "Total Volume: "..value
end

-- Dissect: Total Volume
nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_volume.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_volume.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.total_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Cond 1: Settlement related conditions.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_cond_1 = {}

-- Size: Trade Cond 1
nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_cond_1.size = 1

-- Display: Trade Cond 1
nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_cond_1.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Cond 1: No Value"
  end

  if value == "a" then
    return "Trade Cond 1: Outright Series Orderquote Trading Electronically With A Outright Series Cube Order Or Outright Series Cube Order Trading Electronically With Outright Series Cube Contra Order (a)"
  end
  if value == "c" then
    return "Trade Cond 1: Trading Of An Outright Series Qcc Order Or Customer To Customer Cross Order (c)"
  end
  if value == "e" then
    return "Trade Cond 1: Outright Series Floor Trade (e)"
  end
  if value == "I" then
    return "Trade Cond 1: All Outright Series Electronic Trades Excluding Away Market Executions That Were Not Part Of Certain Transactions (I)"
  end
  if value == "S" then
    return "Trade Cond 1: All Outright Series Trades Generated As Part Of An Intermarket Sweep Order (S)"
  end
  if value == "D" then
    return "Trade Cond 1: Transaction Is Being Reported Late But Is In The Correct Sequence (D)"
  end
  if value == "f" then
    return "Trade Cond 1: Complex Order Trades That Were Not Part Of Certain Transactions (f)"
  end
  if value == "g" then
    return "Trade Cond 1: Complex Order Trading Electronically With A Complex Cube Order Or Complex Cube Order Trading Electronically With Complex Cube Contra Order (g)"
  end
  if value == "h" then
    return "Trade Cond 1: Trading Of A Complex Qcc Order Or Customer To Customer Cross Order (h)"
  end
  if value == "i" then
    return "Trade Cond 1: Complex Order To Complex Order Floor Trade (i)"
  end
  if value == "j" then
    return "Trade Cond 1: Complex Order Trading Electronically With The Outright Series Ordersquotes (j)"
  end
  if value == "m" then
    return "Trade Cond 1: Complex Order To Outright Series Order Floor Trade (m)"
  end
  if value == "p" then
    return "Trade Cond 1: Complex Order With Stock To Complex Order With Stock Floor Trade (p)"
  end
  if value == "s" then
    return "Trade Cond 1: Complex Order With Stock To Outright Series Order Floor Trade (s)"
  end
  if value == "v" then
    return "Trade Cond 1: Extended Hours Trade (v)"
  end

  return "Trade Cond 1: Unknown("..value..")"
end

-- Dissect: Trade Cond 1
nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_cond_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_cond_1.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_cond_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.trade_cond_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Id: Unique ID assigned by the matching engine to this execution.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_id = {}

-- Size: Trade Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_id.size = 4

-- Parse: Trade Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_id.parse = TvbRange.le_uint

-- Display: Trade Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_id.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_id.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Type: Order Type of CUBE/BOLD/COA

nyse_arcaoptions_deepfeed_pillar_v1_2_m.type_ = {}

-- Size: Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.type_.size = 1

-- Display: Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.type_.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Type: No Value"
  end

  if value == "B" then
    return "Type: Bold Outright Only (B)"
  end
  if value == "C" then
    return "Type: Coa Complex Only (C)"
  end
  if value == "F" then
    return "Type: Flex Price Improvement Cube (F)"
  end
  if value == "L" then
    return "Type: Flex Aon Solicitation Cube (L)"
  end
  if value == "P" then
    return "Type: Price Improvement Cube (P)"
  end
  if value == "S" then
    return "Type: Aon Solicitation Cube (S)"
  end

  return "Type: Unknown("..value..")"
end

-- Dissect: Type
nyse_arcaoptions_deepfeed_pillar_v1_2_m.type_.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.type_.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.type_.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.type_, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Index: Underlying stock mapping index. NYSE Options Select - for intraday added
-- series, this field will be zeroed out.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.underlying_index = {}

-- Size: Underlying Index
nyse_arcaoptions_deepfeed_pillar_v1_2_m.underlying_index.size = 4

-- Parse: Underlying Index
nyse_arcaoptions_deepfeed_pillar_v1_2_m.underlying_index.parse = TvbRange.le_uint

-- Display: Underlying Index
nyse_arcaoptions_deepfeed_pillar_v1_2_m.underlying_index.display = function(value)
  return "Underlying Index: "..value
end

-- Dissect: Underlying Index
nyse_arcaoptions_deepfeed_pillar_v1_2_m.underlying_index.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.underlying_index.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.underlying_index.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.underlying_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.underlying_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Symbol: Underlying symbol for options in NYSE symbology (EX. BRK B). NYSE Options
-- Select - for intraday added series, this field will be zeroed out.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.underlying_symbol = {}

-- Size: Underlying Symbol
nyse_arcaoptions_deepfeed_pillar_v1_2_m.underlying_symbol.size = 11

-- Display: Underlying Symbol
nyse_arcaoptions_deepfeed_pillar_v1_2_m.underlying_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Symbol: No Value"
  end

  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
nyse_arcaoptions_deepfeed_pillar_v1_2_m.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.underlying_symbol.size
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

  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unit Of Trade: The Unit of Trade in shares for this security on the Pillar equity markets. Valid
-- values are 1, 10, 50 and 100. Only populated for the Top and Deep feeds, not for the Complex
-- feed.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.unit_of_trade = {}

-- Size: Unit Of Trade
nyse_arcaoptions_deepfeed_pillar_v1_2_m.unit_of_trade.size = 2

-- Parse: Unit Of Trade
nyse_arcaoptions_deepfeed_pillar_v1_2_m.unit_of_trade.parse = TvbRange.le_uint

-- Display: Unit Of Trade
nyse_arcaoptions_deepfeed_pillar_v1_2_m.unit_of_trade.display = function(value)
  return "Unit Of Trade: "..value
end

-- Dissect: Unit Of Trade
nyse_arcaoptions_deepfeed_pillar_v1_2_m.unit_of_trade.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.unit_of_trade.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.unit_of_trade.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.unit_of_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.unit_of_trade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Upper Collar: Legal width bid for option

nyse_arcaoptions_deepfeed_pillar_v1_2_m.upper_collar = {}

-- Size: Upper Collar
nyse_arcaoptions_deepfeed_pillar_v1_2_m.upper_collar.size = 4

-- Parse: Upper Collar
nyse_arcaoptions_deepfeed_pillar_v1_2_m.upper_collar.parse = TvbRange.le_int

-- Display: Upper Collar
nyse_arcaoptions_deepfeed_pillar_v1_2_m.upper_collar.display = function(value)
  return "Upper Collar: "..value
end

-- Dissect: Upper Collar
nyse_arcaoptions_deepfeed_pillar_v1_2_m.upper_collar.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.upper_collar.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.upper_collar.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.upper_collar.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.upper_collar, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume: The order quantity in contracts

nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume = {}

-- Size: Volume
nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.size = 4

-- Parse: Volume
nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.parse = TvbRange.le_uint

-- Display: Volume
nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Working Price: RFQ Price

nyse_arcaoptions_deepfeed_pillar_v1_2_m.working_price = {}

-- Size: Working Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.working_price.size = 4

-- Parse: Working Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.working_price.parse = TvbRange.le_int

-- Display: Working Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.working_price.display = function(value)
  return "Working Price: "..value
end

-- Dissect: Working Price
nyse_arcaoptions_deepfeed_pillar_v1_2_m.working_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.working_price.size
  local range = buffer(offset, length)
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.working_price.parse(range)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.working_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.working_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Interest Clearing Price Calculate

nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_interest_clearing_price_calculate = {}

-- Display: Auction Interest Clearing Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_interest_clearing_price_calculate.display = function(value)
  return "Auction Interest Clearing Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Auction Interest Clearing Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_interest_clearing_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_interest_clearing_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_interest_clearing_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.auction_interest_clearing_price_calculate, range, value, display)
  local mantissa_display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_interest_clearing_price.display(mantissa)

  tree.add(field_tree, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.auction_interest_clearing_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Auction Interest Clearing Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_interest_clearing_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_arcaoptions_deepfeed_pillar_v1_2_m.format_decimals then
    local record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.outright_series_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_interest_clearing_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_interest_clearing_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Continuous Book Clearing Price Calculate

nyse_arcaoptions_deepfeed_pillar_v1_2_m.continuous_book_clearing_price_calculate = {}

-- Display: Continuous Book Clearing Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.continuous_book_clearing_price_calculate.display = function(value)
  return "Continuous Book Clearing Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Continuous Book Clearing Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.continuous_book_clearing_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.continuous_book_clearing_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.continuous_book_clearing_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.continuous_book_clearing_price_calculate, range, value, display)
  local mantissa_display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.continuous_book_clearing_price.display(mantissa)

  tree.add(field_tree, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.continuous_book_clearing_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Continuous Book Clearing Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.continuous_book_clearing_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_arcaoptions_deepfeed_pillar_v1_2_m.format_decimals then
    local record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.outright_series_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_arcaoptions_deepfeed_pillar_v1_2_m.continuous_book_clearing_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.continuous_book_clearing_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- High Price Calculate

nyse_arcaoptions_deepfeed_pillar_v1_2_m.high_price_calculate = {}

-- Display: High Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.high_price_calculate.display = function(value)
  return "High Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: High Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.high_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.high_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.high_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.high_price_calculate, range, value, display)
  local mantissa_display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.high_price.display(mantissa)

  tree.add(field_tree, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.high_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: High Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.high_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_arcaoptions_deepfeed_pillar_v1_2_m.format_decimals then
    local record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.outright_series_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_arcaoptions_deepfeed_pillar_v1_2_m.high_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.high_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Indicative Match Price Calculate

nyse_arcaoptions_deepfeed_pillar_v1_2_m.indicative_match_price_calculate = {}

-- Display: Indicative Match Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.indicative_match_price_calculate.display = function(value)
  return "Indicative Match Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Indicative Match Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.indicative_match_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.indicative_match_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.indicative_match_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.indicative_match_price_calculate, range, value, display)
  local mantissa_display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.indicative_match_price.display(mantissa)

  tree.add(field_tree, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.indicative_match_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Indicative Match Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.indicative_match_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_arcaoptions_deepfeed_pillar_v1_2_m.format_decimals then
    local record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.outright_series_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_arcaoptions_deepfeed_pillar_v1_2_m.indicative_match_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.indicative_match_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Low Price Calculate

nyse_arcaoptions_deepfeed_pillar_v1_2_m.low_price_calculate = {}

-- Display: Low Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.low_price_calculate.display = function(value)
  return "Low Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Low Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.low_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.low_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.low_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.low_price_calculate, range, value, display)
  local mantissa_display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.low_price.display(mantissa)

  tree.add(field_tree, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.low_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Low Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.low_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_arcaoptions_deepfeed_pillar_v1_2_m.format_decimals then
    local record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.outright_series_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_arcaoptions_deepfeed_pillar_v1_2_m.low_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.low_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- PrevClosePrice Calculate

nyse_arcaoptions_deepfeed_pillar_v1_2_m.prevcloseprice_calculate = {}

-- Display: PrevClosePrice Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.prevcloseprice_calculate.display = function(value)
  return "PrevClosePrice Calculate: " .. string.format("%.15g", value)
end

-- Composite: PrevClosePrice Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.prevcloseprice_calculate.composite = function(buffer, offset, stored_symbol_price_scale_code, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ stored_symbol_price_scale_code)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.prevcloseprice_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.prevcloseprice_calculate, range, value, display)
  local mantissa_display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_price.display(mantissa)

  tree.add(field_tree, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.prev_close_price, range, mantissa, mantissa_display)

  local stored_symbol_price_scale_code_entry = tree.add(field_tree, "Symbol Price Scale Code: " .. tostring(stored_symbol_price_scale_code))
  tree.set_generated(stored_symbol_price_scale_code_entry)

  return offset + length, value
end

-- Dissect: PrevClosePrice Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.prevcloseprice_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_arcaoptions_deepfeed_pillar_v1_2_m.format_decimals then
    local stored_symbol_price_scale_code = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_price_scale_code.current

    if stored_symbol_price_scale_code ~= nil then
      return nyse_arcaoptions_deepfeed_pillar_v1_2_m.prevcloseprice_calculate.composite(buffer, offset, stored_symbol_price_scale_code, packet, parent)
    end
  end

  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Price Calculate

nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_calculate = {}

-- Display: Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_calculate.display = function(value)
  return "Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price_calculate, range, value, display)
  local mantissa_display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price.display(mantissa)

  tree.add(field_tree, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_arcaoptions_deepfeed_pillar_v1_2_m.format_decimals then
    local record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.outright_series_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Price 1 Calculate

nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_1_calculate = {}

-- Display: Price 1 Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_1_calculate.display = function(value)
  return "Price 1 Calculate: " .. string.format("%.15g", value)
end

-- Composite: Price 1 Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_1_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_1.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.symbol_price_scale_code)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_1_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price_1_calculate, range, value, display)
  local mantissa_display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_1.display(mantissa)

  tree.add(field_tree, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price_1, range, mantissa, mantissa_display)

  local symbol_price_scale_code_entry = tree.add(field_tree, "Symbol Price Scale Code: " .. tostring(record.symbol_price_scale_code))
  tree.set_generated(symbol_price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Price 1 Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_1_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_arcaoptions_deepfeed_pillar_v1_2_m.format_decimals then
    local record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_message.current
    if record ~= nil and record.symbol_price_scale_code ~= nil then
      return nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_1_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_1.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Price 2 Calculate

nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_2_calculate = {}

-- Display: Price 2 Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_2_calculate.display = function(value)
  return "Price 2 Calculate: " .. string.format("%.15g", value)
end

-- Composite: Price 2 Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_2_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_2.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.symbol_price_scale_code)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_2_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price_2_calculate, range, value, display)
  local mantissa_display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_2.display(mantissa)

  tree.add(field_tree, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.price_2, range, mantissa, mantissa_display)

  local symbol_price_scale_code_entry = tree.add(field_tree, "Symbol Price Scale Code: " .. tostring(record.symbol_price_scale_code))
  tree.set_generated(symbol_price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Price 2 Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_2_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_arcaoptions_deepfeed_pillar_v1_2_m.format_decimals then
    local record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_message.current
    if record ~= nil and record.symbol_price_scale_code ~= nil then
      return nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_2_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_2.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Timestamp

nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp = {}

-- Translate: Timestamp
nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.translate = function(source_time_ns, stored_source_time)
  return UInt64.new(stored_source_time) * 1000000000 + source_time_ns
end

-- Display: Timestamp
nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.display = function(source_time_ns, stored_source_time)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_source_time + math.floor(source_time_ns / 1000000000)
  local fraction = source_time_ns % 1000000000

  local format = nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.composite = function(buffer, offset, stored_source_time, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.size
  local range = buffer(offset, length)
  local source_time_ns = range:le_uint()
  local value = nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.translate(source_time_ns, stored_source_time)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.display(source_time_ns, stored_source_time, packet)
  parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.timestamp, range, value, display)

  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.generated(stored_source_time, range, packet, parent)

  display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.display(source_time_ns)
  tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.source_time_ns, range, source_time_ns, display)

  return offset + length, value
end

-- Dissect: Timestamp
nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.dissect = function(buffer, offset, packet, parent)
  if nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp_format ~= 0 then
    local stored_source_time = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current

    if stored_source_time ~= nil then
      return nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.composite(buffer, offset, stored_source_time, packet, parent)
    end
  end

  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Working Price Calculate

nyse_arcaoptions_deepfeed_pillar_v1_2_m.working_price_calculate = {}

-- Display: Working Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.working_price_calculate.display = function(value)
  return "Working Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Working Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.working_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.working_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.working_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.working_price_calculate, range, value, display)
  local mantissa_display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.working_price.display(mantissa)

  tree.add(field_tree, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.working_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Working Price Calculate
nyse_arcaoptions_deepfeed_pillar_v1_2_m.working_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_arcaoptions_deepfeed_pillar_v1_2_m.format_decimals then
    local record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.outright_series_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_arcaoptions_deepfeed_pillar_v1_2_m.working_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.working_price.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Nyse ArcaOptions DeepFeed Pillar 1.2.m
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Options Outright Series Summary Message: Published every 60 seconds on a separate multicast
-- channel. Provides high, low, open, close and total volume per series.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_outright_series_summary_message = {}

-- Size: Options Outright Series Summary Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_outright_series_summary_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.high_price.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.low_price.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.open.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.close.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_volume.size

-- Display: Options Outright Series Summary Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_outright_series_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Outright Series Summary Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_outright_series_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current = source_time

  if not packet.visited then
    nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.lookup(buffer, index, packet, parent)

  -- High Price: Signed Binary
  index, high_price = nyse_arcaoptions_deepfeed_pillar_v1_2_m.high_price_calculate.dissect(buffer, index, packet, parent)

  -- Low Price: Signed Binary
  index, low_price = nyse_arcaoptions_deepfeed_pillar_v1_2_m.low_price_calculate.dissect(buffer, index, packet, parent)

  -- Open: Signed Binary
  index, open = nyse_arcaoptions_deepfeed_pillar_v1_2_m.open.dissect(buffer, index, packet, parent)

  -- Close: Signed Binary
  index, close = nyse_arcaoptions_deepfeed_pillar_v1_2_m.close.dissect(buffer, index, packet, parent)

  -- Total Volume: Binary
  index, total_volume = nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Outright Series Summary Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_outright_series_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_outright_series_summary_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_outright_series_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_outright_series_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_outright_series_summary_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Options Trade Cancel Message: Published when an earlier trade has been reported in error.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_trade_cancel_message = {}

-- Size: Options Trade Cancel Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_trade_cancel_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_id.size

-- Display: Options Trade Cancel Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_trade_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Trade Cancel Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_trade_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.lookup(buffer, index, packet, parent)

  -- Series Seq Num: Binary
  index, series_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Trade Cancel Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_trade_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_trade_cancel_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_trade_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_trade_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_trade_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Options Cross Trade Message: Published on completion of a crossing from the opening and
-- re-opening auction, showing the bulk volume that traded in the auction.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_cross_trade_message = {}

-- Size: Options Cross Trade Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_cross_trade_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.cross_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.price.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.cross_type.size

-- Display: Options Cross Trade Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_cross_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Cross Trade Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_cross_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.lookup(buffer, index, packet, parent)

  -- Series Seq Num: Binary
  index, series_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.dissect(buffer, index, packet, parent)

  -- Cross Id: Binary
  index, cross_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.cross_id.dissect(buffer, index, packet, parent)

  -- Price: Signed Binary
  index, price = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.dissect(buffer, index, packet, parent)

  -- Cross Type: ASCII
  index, cross_type = nyse_arcaoptions_deepfeed_pillar_v1_2_m.cross_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Cross Trade Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_cross_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_cross_trade_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_cross_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_cross_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_cross_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Options Non Displayed Trade Message: Published as a result of a match between two non-displayed
-- orders.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_non_displayed_trade_message = {}

-- Size: Options Non Displayed Trade Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_non_displayed_trade_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.price.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.printable_flag.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.non_displayed_trade_trade_cond_1.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_3.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_type.size

-- Display: Options Non Displayed Trade Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_non_displayed_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Non Displayed Trade Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_non_displayed_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.lookup(buffer, index, packet, parent)

  -- Series Seq Num: Binary
  index, series_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Signed Binary
  index, price = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.dissect(buffer, index, packet, parent)

  -- Printable Flag: Binary
  index, printable_flag = nyse_arcaoptions_deepfeed_pillar_v1_2_m.printable_flag.dissect(buffer, index, packet, parent)

  -- Non Displayed Trade Trade Cond 1: ASCII
  index, non_displayed_trade_trade_cond_1 = nyse_arcaoptions_deepfeed_pillar_v1_2_m.non_displayed_trade_trade_cond_1.dissect(buffer, index, packet, parent)

  -- Reserved 3: Binary
  if show.padding then
    index, reserved_3 = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_3.size
  end

  -- Price Type: Binary
  index, price_type = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Non Displayed Trade Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_non_displayed_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_non_displayed_trade_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_non_displayed_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_non_displayed_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_non_displayed_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Options Series Rfq Message: Published for outright series. Generated by the matching engine to
-- solicit interest in an auction or order.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_series_rfq_message = {}

-- Size: Options Series Rfq Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_series_rfq_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.rfq_side.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.type_.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.capacity.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_quantity.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.working_price.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.participant.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.rfq_status.size

-- Display: Options Series Rfq Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_series_rfq_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Series Rfq Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_series_rfq_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current = source_time

  if not packet.visited then
    nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.lookup(buffer, index, packet, parent)

  -- Series Seq Num: Binary
  index, series_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.dissect(buffer, index, packet, parent)

  -- Rfq Side: ASCII
  index, rfq_side = nyse_arcaoptions_deepfeed_pillar_v1_2_m.rfq_side.dissect(buffer, index, packet, parent)

  -- Type: ASCII
  index, type_ = nyse_arcaoptions_deepfeed_pillar_v1_2_m.type_.dissect(buffer, index, packet, parent)

  -- Capacity: ASCII
  index, capacity = nyse_arcaoptions_deepfeed_pillar_v1_2_m.capacity.dissect(buffer, index, packet, parent)

  -- Total Quantity: Binary
  index, total_quantity = nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_quantity.dissect(buffer, index, packet, parent)

  -- Working Price: Signed Binary
  index, working_price = nyse_arcaoptions_deepfeed_pillar_v1_2_m.working_price_calculate.dissect(buffer, index, packet, parent)

  -- Participant: Binary
  index, participant = nyse_arcaoptions_deepfeed_pillar_v1_2_m.participant.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_id.dissect(buffer, index, packet, parent)

  -- Rfq Status: ASCII
  index, rfq_status = nyse_arcaoptions_deepfeed_pillar_v1_2_m.rfq_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Series Rfq Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_series_rfq_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_series_rfq_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_series_rfq_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_series_rfq_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_series_rfq_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Options Add Order Refresh Message: Sent as part of a refresh response for every order currently
-- resting on the book.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_add_order_refresh_message = {}

-- Size: Options Add Order Refresh Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_add_order_refresh_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.order_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.price.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.side.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.firm_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.cust_indicator.size

-- Display: Options Add Order Refresh Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_add_order_refresh_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Add Order Refresh Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_add_order_refresh_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current = source_time

  if not packet.visited then
    nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.lookup(buffer, index, packet, parent)

  -- Series Seq Num: Binary
  index, series_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.order_id.dissect(buffer, index, packet, parent)

  -- Price: Signed Binary
  index, price = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_arcaoptions_deepfeed_pillar_v1_2_m.side.dissect(buffer, index, packet, parent)

  -- Firm Id: ASCII
  index, firm_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.firm_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: ASCII
  if show.padding then
    index, reserved_1 = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.size
  end

  -- Cust Indicator: ASCII
  index, cust_indicator = nyse_arcaoptions_deepfeed_pillar_v1_2_m.cust_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Add Order Refresh Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_add_order_refresh_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_add_order_refresh_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_add_order_refresh_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_add_order_refresh_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_add_order_refresh_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Options Imbalance Message: Published every 5 seconds, during opening and re-opening auctions to
-- update price and volume information.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_imbalance_message = {}

-- Size: Options Imbalance Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_imbalance_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_4.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.paired_qty.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_imbalance_qty.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_imbalance_qty.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_2.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_type.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.imbalance_side.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.continuous_book_clearing_price.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_interest_clearing_price.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.second_reserved_4.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.indicative_match_price.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.upper_collar.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.lower_collar.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_status.size

-- Display: Options Imbalance Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_imbalance_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Imbalance Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_imbalance_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current = source_time

  if not packet.visited then
    nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.lookup(buffer, index, packet, parent)

  -- Series Seq Num: Binary
  index, series_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.dissect(buffer, index, packet, parent)

  -- Reserved 4: Binary
  if show.padding then
    index, reserved_4 = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_4.size
  end

  -- Paired Qty: Binary
  index, paired_qty = nyse_arcaoptions_deepfeed_pillar_v1_2_m.paired_qty.dissect(buffer, index, packet, parent)

  -- Total Imbalance Qty: Binary
  index, total_imbalance_qty = nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_imbalance_qty.dissect(buffer, index, packet, parent)

  -- Market Imbalance Qty: Binary
  index, market_imbalance_qty = nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_imbalance_qty.dissect(buffer, index, packet, parent)

  -- Reserved 2: Binary
  if show.padding then
    index, reserved_2 = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_2.size
  end

  -- Auction Type: ASCII
  index, auction_type = nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_type.dissect(buffer, index, packet, parent)

  -- Imbalance Side: ASCII
  index, imbalance_side = nyse_arcaoptions_deepfeed_pillar_v1_2_m.imbalance_side.dissect(buffer, index, packet, parent)

  -- Continuous Book Clearing Price: Signed Binary
  index, continuous_book_clearing_price = nyse_arcaoptions_deepfeed_pillar_v1_2_m.continuous_book_clearing_price_calculate.dissect(buffer, index, packet, parent)

  -- Auction Interest Clearing Price: Signed Binary
  index, auction_interest_clearing_price = nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_interest_clearing_price_calculate.dissect(buffer, index, packet, parent)

  -- Second Reserved 4: Binary
  if show.padding then
    index, second_reserved_4 = nyse_arcaoptions_deepfeed_pillar_v1_2_m.second_reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_deepfeed_pillar_v1_2_m.second_reserved_4.size
  end

  -- Indicative Match Price: Signed Binary
  index, indicative_match_price = nyse_arcaoptions_deepfeed_pillar_v1_2_m.indicative_match_price_calculate.dissect(buffer, index, packet, parent)

  -- Upper Collar: Signed Binary
  index, upper_collar = nyse_arcaoptions_deepfeed_pillar_v1_2_m.upper_collar.dissect(buffer, index, packet, parent)

  -- Lower Collar: Signed Binary
  index, lower_collar = nyse_arcaoptions_deepfeed_pillar_v1_2_m.lower_collar.dissect(buffer, index, packet, parent)

  -- Auction Status: Binary
  index, auction_status = nyse_arcaoptions_deepfeed_pillar_v1_2_m.auction_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Imbalance Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_imbalance_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_imbalance_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_imbalance_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_imbalance_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_imbalance_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Options Replace Order Message: Published when a cancel/replace order is received. The resting
-- order is replaced with a new order containing the same outright or complex series, side and
-- attribution, a new Order ID, and the price and size specified.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_replace_order_message = {}

-- Size: Options Replace Order Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_replace_order_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.order_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.new_order_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.price.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.side.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.cust_indicator.size

-- Display: Options Replace Order Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_replace_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Replace Order Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_replace_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.lookup(buffer, index, packet, parent)

  -- Series Seq Num: Binary
  index, series_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.order_id.dissect(buffer, index, packet, parent)

  -- New Order Id: Binary
  index, new_order_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.new_order_id.dissect(buffer, index, packet, parent)

  -- Price: Signed Binary
  index, price = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_arcaoptions_deepfeed_pillar_v1_2_m.side.dissect(buffer, index, packet, parent)

  -- Reserved 1: ASCII
  if show.padding then
    index, reserved_1 = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.size
  end

  -- Cust Indicator: ASCII
  index, cust_indicator = nyse_arcaoptions_deepfeed_pillar_v1_2_m.cust_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Replace Order Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_replace_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_replace_order_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_replace_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_replace_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_replace_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Options Order Execution Message: Sent when an order is partially or fully executed.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_order_execution_message = {}

-- Size: Options Order Execution Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_order_execution_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.order_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.price.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.printable_flag.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_cond_1.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_3.size

-- Display: Options Order Execution Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_order_execution_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Order Execution Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_order_execution_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.lookup(buffer, index, packet, parent)

  -- Series Seq Num: Binary
  index, series_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.order_id.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Signed Binary
  index, price = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.dissect(buffer, index, packet, parent)

  -- Printable Flag: Binary
  index, printable_flag = nyse_arcaoptions_deepfeed_pillar_v1_2_m.printable_flag.dissect(buffer, index, packet, parent)

  -- Reserved 1: ASCII
  if show.padding then
    index, reserved_1 = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.size
  end

  -- Trade Cond 1: ASCII
  index, trade_cond_1 = nyse_arcaoptions_deepfeed_pillar_v1_2_m.trade_cond_1.dissect(buffer, index, packet, parent)

  -- Reserved 3: Binary
  if show.padding then
    index, reserved_3 = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_3.size
  end

  return index
end

-- Dissect: Options Order Execution Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_order_execution_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_order_execution_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_order_execution_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_order_execution_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_order_execution_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Options Delete Order Message: Published when an order is taken off of the book for any reason
-- except for full execution.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_delete_order_message = {}

-- Size: Options Delete Order Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_delete_order_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.order_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.size

-- Display: Options Delete Order Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_delete_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Delete Order Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_delete_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.lookup(buffer, index, packet, parent)

  -- Series Seq Num: Binary
  index, series_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.order_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: ASCII
  if show.padding then
    index, reserved_1 = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.size
  end

  return index
end

-- Dissect: Options Delete Order Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_delete_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_delete_order_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_delete_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_delete_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_delete_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Options Modify Order Message: Sent when the price or volume of an order is changed due to an
-- event other than a cancel-replace, or full or partial execution.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_modify_order_message = {}

-- Size: Options Modify Order Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_modify_order_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.order_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.price.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.position_change.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.side.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.cust_indicator.size

-- Display: Options Modify Order Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_modify_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Modify Order Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_modify_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.lookup(buffer, index, packet, parent)

  -- Series Seq Num: Binary
  index, series_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.order_id.dissect(buffer, index, packet, parent)

  -- Price: Signed Binary
  index, price = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.dissect(buffer, index, packet, parent)

  -- Position Change: Binary
  index, position_change = nyse_arcaoptions_deepfeed_pillar_v1_2_m.position_change.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_arcaoptions_deepfeed_pillar_v1_2_m.side.dissect(buffer, index, packet, parent)

  -- Cust Indicator: ASCII
  index, cust_indicator = nyse_arcaoptions_deepfeed_pillar_v1_2_m.cust_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Modify Order Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_modify_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_modify_order_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_modify_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_modify_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_modify_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Options Add Order Message: Published when a new visible order has been received and added to the
-- book.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_add_order_message = {}

-- Size: Options Add Order Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_add_order_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.order_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.price.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.side.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.firm_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.cust_indicator.size

-- Display: Options Add Order Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Add Order Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.lookup(buffer, index, packet, parent)

  -- Series Seq Num: Binary
  index, series_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.order_id.dissect(buffer, index, packet, parent)

  -- Price: Signed Binary
  index, price = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_arcaoptions_deepfeed_pillar_v1_2_m.volume.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_arcaoptions_deepfeed_pillar_v1_2_m.side.dissect(buffer, index, packet, parent)

  -- Firm Id: ASCII
  index, firm_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.firm_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: ASCII
  if show.padding then
    index, reserved_1 = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.size
  end

  -- Cust Indicator: ASCII
  index, cust_indicator = nyse_arcaoptions_deepfeed_pillar_v1_2_m.cust_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Add Order Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_add_order_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_add_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Heartbeat Response Message: Clients who remain connected to the Retransmission Server intraday
-- must respond to a Heartbeat with a Heartbeat Response message within 5 seconds.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.heartbeat_response_message = {}

-- Size: Heartbeat Response Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.heartbeat_response_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_id.size

-- Display: Heartbeat Response Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.heartbeat_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Response Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.heartbeat_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Id: ASCII
  index, source_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Response Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.heartbeat_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.heartbeat_response_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.heartbeat_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.heartbeat_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.heartbeat_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Request Response Message: Sent immediately via TCP/IP in response to the client's request for
-- retransmission, refresh or Symbol Mapping messages.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.request_response_message = {}

-- Size: Request Response Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.request_response_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.request_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.begin_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.end_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.product_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.channel_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.status.size

-- Display: Request Response Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.request_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request Response Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.request_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Seq Num: Binary
  index, request_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.request_seq_num.dissect(buffer, index, packet, parent)

  -- Begin Seq Num: Binary
  index, begin_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary
  index, end_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.end_seq_num.dissect(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.channel_id.dissect(buffer, index, packet, parent)

  -- Status: ASCII
  index, status = nyse_arcaoptions_deepfeed_pillar_v1_2_m.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Request Response Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.request_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.request_response_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.request_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.request_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.request_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message Unavailable Message: Sent over the Retransmission multicast channels to inform clients of
-- unavailability of a range of messages.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_unavailable_message = {}

-- Size: Message Unavailable Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_unavailable_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.begin_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.end_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.product_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.channel_id.size

-- Display: Message Unavailable Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_unavailable_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Unavailable Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_unavailable_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq Num: Binary
  index, begin_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary
  index, end_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.end_seq_num.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Unavailable Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_unavailable_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.message_unavailable_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_unavailable_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_unavailable_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_unavailable_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Index Mapping Request Message: Sent by clients via TCP/IP requesting the Symbol Index
-- Mapping messages for one or all symbols in a specified channel.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_request_message = {}

-- Size: Symbol Index Mapping Request Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_request_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.product_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.channel_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmit_method.size

-- Display: Symbol Index Mapping Request Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Index Mapping Request Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.lookup(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.channel_id.dissect(buffer, index, packet, parent)

  -- Retransmit Method: Binary
  index, retransmit_method = nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmit_method.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Index Mapping Request Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.symbol_index_mapping_request_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Request Message: Sent by clients via TCP/IP to request a refresh of the state of one or
-- all symbols in a specific channel.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.refresh_request_message = {}

-- Size: Refresh Request Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.refresh_request_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.product_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.channel_id.size

-- Display: Refresh Request Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.refresh_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Request Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.refresh_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.lookup(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Refresh Request Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.refresh_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.refresh_request_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.refresh_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.refresh_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.refresh_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Full Refresh Header: Sequence number fields that only the full Refresh Header carries.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.full_refresh_header = {}

-- Size: Full Refresh Header
nyse_arcaoptions_deepfeed_pillar_v1_2_m.full_refresh_header.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.last_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.last_symbol_seq_num.size

-- Display: Full Refresh Header
nyse_arcaoptions_deepfeed_pillar_v1_2_m.full_refresh_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Full Refresh Header
nyse_arcaoptions_deepfeed_pillar_v1_2_m.full_refresh_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Seq Num: Binary
  index, last_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.last_seq_num.dissect(buffer, index, packet, parent)

  -- Last Symbol Seq Num: Binary
  index, last_symbol_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.last_symbol_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Full Refresh Header
nyse_arcaoptions_deepfeed_pillar_v1_2_m.full_refresh_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.full_refresh_header, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.full_refresh_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.full_refresh_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.full_refresh_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Header Message: The first message in each packet of refresh messages published over the
-- Refresh multicast channels.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.refresh_header_message = {}

-- Calculate size of: Refresh Header Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.refresh_header_message.size = function(buffer, offset)
  local index = 0

  index = index + nyse_arcaoptions_deepfeed_pillar_v1_2_m.current_refresh_pkt.size

  index = index + nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_refresh_pkts.size

  local current_refresh_pkt = buffer(offset + 0, 2):le_uint()

  if current_refresh_pkt == 1 then
    index = index + nyse_arcaoptions_deepfeed_pillar_v1_2_m.full_refresh_header.size

  end

  return index
end

-- Display: Refresh Header Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.refresh_header_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Header Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.refresh_header_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Current Refresh Pkt: Binary
  index, current_refresh_pkt = nyse_arcaoptions_deepfeed_pillar_v1_2_m.current_refresh_pkt.dissect(buffer, index, packet, parent)

  -- Total Refresh Pkts: Binary
  index, total_refresh_pkts = nyse_arcaoptions_deepfeed_pillar_v1_2_m.total_refresh_pkts.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Full Refresh Header
  local full_refresh_header = nil

  local full_refresh_header_exists = current_refresh_pkt == 1

  if full_refresh_header_exists then
    index, full_refresh_header = nyse_arcaoptions_deepfeed_pillar_v1_2_m.full_refresh_header.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Refresh Header Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.refresh_header_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.refresh_header_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.refresh_header_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.refresh_header_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.refresh_header_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retransmission Request Message: Sent by clients via TCP/IP to request retransmission of missed
-- messages.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmission_request_message = {}

-- Size: Retransmission Request Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmission_request_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.begin_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.end_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.product_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.channel_id.size

-- Display: Retransmission Request Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmission_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmission_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq Num: Binary
  index, begin_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary
  index, end_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.end_seq_num.dissect(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmission_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.retransmission_request_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmission_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmission_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmission_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Complex Series Index Mapping Leg

nyse_arcaoptions_deepfeed_pillar_v1_2_m.complex_series_index_mapping_leg = {}

-- Size: Complex Series Index Mapping Leg
nyse_arcaoptions_deepfeed_pillar_v1_2_m.complex_series_index_mapping_leg.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_ratio_qty.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_side.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_security_type.size

-- Display: Complex Series Index Mapping Leg
nyse_arcaoptions_deepfeed_pillar_v1_2_m.complex_series_index_mapping_leg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Series Index Mapping Leg
nyse_arcaoptions_deepfeed_pillar_v1_2_m.complex_series_index_mapping_leg.fields = function(buffer, offset, packet, parent, complex_series_index_mapping_leg_index)
  local index = offset

  -- Implicit Complex Series Index Mapping Leg Index
  if complex_series_index_mapping_leg_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.complex_series_index_mapping_leg_index, complex_series_index_mapping_leg_index)
    tree.set_generated(iteration)
  end

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.lookup(buffer, index, packet, parent)

  -- Leg Ratio Qty: Binary
  index, leg_ratio_qty = nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_ratio_qty.dissect(buffer, index, packet, parent)

  -- Leg Side: ASCII
  index, leg_side = nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Security Type: ASCII
  index, leg_security_type = nyse_arcaoptions_deepfeed_pillar_v1_2_m.leg_security_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Series Index Mapping Leg
nyse_arcaoptions_deepfeed_pillar_v1_2_m.complex_series_index_mapping_leg.dissect = function(buffer, offset, packet, parent, complex_series_index_mapping_leg_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.complex_series_index_mapping_leg, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.complex_series_index_mapping_leg.fields(buffer, offset, packet, parent, complex_series_index_mapping_leg_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.complex_series_index_mapping_leg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.complex_series_index_mapping_leg.fields(buffer, offset, packet, parent, complex_series_index_mapping_leg_index)
  end
end

-----------------------------------------------------------------------
-- Complex Series Index Mapping Message: Published over the real-time data channels at system
-- startup or in the context of a refresh sequence. Provides referential data for a single specified
-- options complex series.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.complex_series_index_mapping_message = {}

-- Calculate size of: Complex Series Index Mapping Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.complex_series_index_mapping_message.size = function(buffer, offset)
  local index = 0

  index = index + nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.size

  index = index + nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_id.size

  index = index + nyse_arcaoptions_deepfeed_pillar_v1_2_m.system_id.size

  index = index + nyse_arcaoptions_deepfeed_pillar_v1_2_m.no_of_legs.size

  -- Calculate field size from count
  local complex_series_index_mapping_leg_count = buffer(offset + index - 2, 2):le_uint()
  index = index + complex_series_index_mapping_leg_count * 8

  return index
end

-- Display: Complex Series Index Mapping Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.complex_series_index_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Series Index Mapping Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.complex_series_index_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.lookup(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_id.dissect(buffer, index, packet, parent)

  -- System Id: Binary
  index, system_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.system_id.dissect(buffer, index, packet, parent)

  -- No Of Legs: Binary
  index, no_of_legs = nyse_arcaoptions_deepfeed_pillar_v1_2_m.no_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Complex Series Index Mapping Leg
  for complex_series_index_mapping_leg_index = 1, no_of_legs do
    index, complex_series_index_mapping_leg = nyse_arcaoptions_deepfeed_pillar_v1_2_m.complex_series_index_mapping_leg.dissect(buffer, index, packet, parent, complex_series_index_mapping_leg_index)
  end

  return index
end

-- Dissect: Complex Series Index Mapping Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.complex_series_index_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.complex_series_index_mapping_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.complex_series_index_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.complex_series_index_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.complex_series_index_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Options Status Message: Informs clients of changes in the status of a specific option outright
-- series and complex series, such as Trading Halts.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_message = {}

-- Size: Options Status Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_status.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_market_state.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_halt_condition.size

-- Display: Options Status Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Status Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current = source_time

  if not packet.visited then
    nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.dissect(buffer, index, packet, parent)

  -- Series Index: Binary (record lookup)
  index, series_index, series_index_record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.lookup(buffer, index, packet, parent)

  -- Series Seq Num: Binary
  index, series_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_seq_num.dissect(buffer, index, packet, parent)

  -- Series Status: ASCII
  index, series_status = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_status.dissect(buffer, index, packet, parent)

  -- Options Status Market State: ASCII
  index, options_status_market_state = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_market_state.dissect(buffer, index, packet, parent)

  -- Options Status Halt Condition: ASCII
  index, options_status_halt_condition = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_halt_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Status Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.options_status_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Outright Series Index Mapping Message: Published over the real-time data channels at system
-- startup or in the context of a refresh sequence. Provides referential data for a single specified
-- options outright series.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.outright_series_index_mapping_message = {}

-- Size: Outright Series Index Mapping Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.outright_series_index_mapping_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_type.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.system_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.option_symbol_root.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.underlying_symbol.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.underlying_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_scale_code.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.contract_multiplier.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.maturity_date.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.put_or_call.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.strike_price.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.closing_only_indicator.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.size

-- Display: Outright Series Index Mapping Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.outright_series_index_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Outright Series Index Mapping Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.outright_series_index_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Series Index: Binary
  index, series_index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_index.dissect(buffer, index, packet, parent)

  -- Series Type: Binary
  index, series_type = nyse_arcaoptions_deepfeed_pillar_v1_2_m.series_type.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_id.dissect(buffer, index, packet, parent)

  -- System Id: Binary
  index, system_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.system_id.dissect(buffer, index, packet, parent)

  -- Option Symbol Root: ASCII
  index, option_symbol_root = nyse_arcaoptions_deepfeed_pillar_v1_2_m.option_symbol_root.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: ASCII
  index, underlying_symbol = nyse_arcaoptions_deepfeed_pillar_v1_2_m.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Underlying Index: Binary
  index, underlying_index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.underlying_index.dissect(buffer, index, packet, parent)

  -- Price Scale Code: Binary
  index, price_scale_code = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_scale_code.dissect(buffer, index, packet, parent)

  -- Contract Multiplier: Binary
  index, contract_multiplier = nyse_arcaoptions_deepfeed_pillar_v1_2_m.contract_multiplier.dissect(buffer, index, packet, parent)

  -- Maturity Date: ASCII
  index, maturity_date = nyse_arcaoptions_deepfeed_pillar_v1_2_m.maturity_date.dissect(buffer, index, packet, parent)

  -- Put Or Call: Binary
  index, put_or_call = nyse_arcaoptions_deepfeed_pillar_v1_2_m.put_or_call.dissect(buffer, index, packet, parent)

  -- Strike Price: ASCII
  index, strike_price = nyse_arcaoptions_deepfeed_pillar_v1_2_m.strike_price.dissect(buffer, index, packet, parent)

  -- Closing Only Indicator: ASCII
  index, closing_only_indicator = nyse_arcaoptions_deepfeed_pillar_v1_2_m.closing_only_indicator.dissect(buffer, index, packet, parent)

  -- Reserved 1: ASCII
  if show.padding then
    index, reserved_1 = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.size
  end

  -- Cache Outright Series Index Mapping Message record by series_index
  if show.records and not packet.visited then
    nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.current.outright_series_index_mapping_message[series_index] = {
      record_frame = packet.number,
      record_previous = nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.current.outright_series_index_mapping_message[series_index],
      series_index = series_index,
      option_symbol_root = option_symbol_root,
      price_scale_code = price_scale_code,
    }
  end

  return index
end

-- Dissect: Outright Series Index Mapping Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.outright_series_index_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.outright_series_index_mapping_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.outright_series_index_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.outright_series_index_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.outright_series_index_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Security Status Message: Informs clients of changes in the status of a specific security or
-- underlying symbol, such as Trading Halts, Short Sale Restriction state changes, etc.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_status_message = {}

-- Size: Security Status Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_status_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_status.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.halt_condition.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_4.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_1.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_2.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_triggering_exchange_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_triggering_volume.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.time.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_state.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_state.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.session_state.size

-- Display: Security Status Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current = source_time

  if not packet.visited then
    nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Security Status: ASCII
  index, security_status = nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_status.dissect(buffer, index, packet, parent)

  -- Halt Condition: ASCII
  index, halt_condition = nyse_arcaoptions_deepfeed_pillar_v1_2_m.halt_condition.dissect(buffer, index, packet, parent)

  -- Reserved 4: Binary
  if show.padding then
    index, reserved_4 = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_4.size
  end

  -- Price 1: Binary
  index, price_1 = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_1_calculate.dissect(buffer, index, packet, parent)

  -- Price 2: Binary
  index, price_2 = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_2_calculate.dissect(buffer, index, packet, parent)

  -- Ssr Triggering Exchange Id: ASCII
  index, ssr_triggering_exchange_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_triggering_exchange_id.dissect(buffer, index, packet, parent)

  -- Ssr Triggering Volume: Binary
  index, ssr_triggering_volume = nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_triggering_volume.dissect(buffer, index, packet, parent)

  -- Time: Binary
  index, time = nyse_arcaoptions_deepfeed_pillar_v1_2_m.time.dissect(buffer, index, packet, parent)

  -- Ssr State: ASCII
  index, ssr_state = nyse_arcaoptions_deepfeed_pillar_v1_2_m.ssr_state.dissect(buffer, index, packet, parent)

  -- Market State: ASCII
  index, market_state = nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_state.dissect(buffer, index, packet, parent)

  -- Session State: ASCII
  index, session_state = nyse_arcaoptions_deepfeed_pillar_v1_2_m.session_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.security_status_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Clear Message: In case of a failure and recovery, the publisher may send a full state
-- refresh for every symbol or series affected, preceded by a Symbol Clear message.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_clear_message = {}

-- Size: Symbol Clear Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_clear_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.next_source_seq_num.size

-- Display: Symbol Clear Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Clear Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current = source_time

  if not packet.visited then
    nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.lookup(buffer, index, packet, parent)

  -- Next Source Seq Num: Binary
  index, next_source_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.next_source_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Clear Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.symbol_clear_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_clear_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Index Mapping Message: Published over the real-time data channels at system startup or in
-- the context of a refresh sequence. Provides referential data for a single specified symbol or
-- underlying symbol.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_message = {}

-- Size: Symbol Index Mapping Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.system_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.exchange_code.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_price_scale_code.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_type.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.lot_size.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_price.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_volume.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_resolution.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.round_lot.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.mpv.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.unit_of_trade.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.late_close_eligible.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.eth_eligible.size

-- Display: Symbol Index Mapping Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Index Mapping Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary
  index, symbol_index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index.dissect(buffer, index, packet, parent)

  -- Symbol: ASCII
  index, symbol = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: ASCII
  if show.padding then
    index, reserved_1 = nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_arcaoptions_deepfeed_pillar_v1_2_m.reserved_1.size
  end

  -- Market Id: Binary
  index, market_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.market_id.dissect(buffer, index, packet, parent)

  -- System Id: Binary
  index, system_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.system_id.dissect(buffer, index, packet, parent)

  -- Exchange Code: ASCII
  index, exchange_code = nyse_arcaoptions_deepfeed_pillar_v1_2_m.exchange_code.dissect(buffer, index, packet, parent)

  -- Symbol Price Scale Code: Binary
  index, symbol_price_scale_code = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_price_scale_code.dissect(buffer, index, packet, parent)

  -- Security Type: ASCII
  index, security_type = nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_type.dissect(buffer, index, packet, parent)

  -- Lot Size: Binary
  index, lot_size = nyse_arcaoptions_deepfeed_pillar_v1_2_m.lot_size.dissect(buffer, index, packet, parent)

  -- Prev Close Price: Binary
  index, prev_close_price = nyse_arcaoptions_deepfeed_pillar_v1_2_m.prevcloseprice_calculate.dissect(buffer, index, packet, parent)

  -- Prev Close Volume: Binary
  index, prev_close_volume = nyse_arcaoptions_deepfeed_pillar_v1_2_m.prev_close_volume.dissect(buffer, index, packet, parent)

  -- Price Resolution: Binary
  index, price_resolution = nyse_arcaoptions_deepfeed_pillar_v1_2_m.price_resolution.dissect(buffer, index, packet, parent)

  -- Round Lot: ASCII
  index, round_lot = nyse_arcaoptions_deepfeed_pillar_v1_2_m.round_lot.dissect(buffer, index, packet, parent)

  -- Mpv: Binary
  index, mpv = nyse_arcaoptions_deepfeed_pillar_v1_2_m.mpv.dissect(buffer, index, packet, parent)

  -- Unit Of Trade: Binary
  index, unit_of_trade = nyse_arcaoptions_deepfeed_pillar_v1_2_m.unit_of_trade.dissect(buffer, index, packet, parent)

  -- Late Close Eligible: Binary
  index, late_close_eligible = nyse_arcaoptions_deepfeed_pillar_v1_2_m.late_close_eligible.dissect(buffer, index, packet, parent)

  -- Eth Eligible: Binary
  index, eth_eligible = nyse_arcaoptions_deepfeed_pillar_v1_2_m.eth_eligible.dissect(buffer, index, packet, parent)

  -- Cache Symbol Index Mapping Message record by symbol_index
  if show.records and not packet.visited then
    nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.current.symbol_index_mapping_message[symbol_index] = {
      record_frame = packet.number,
      record_previous = nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.current.symbol_index_mapping_message[symbol_index],
      symbol_index = symbol_index,
      symbol = symbol,
      symbol_price_scale_code = symbol_price_scale_code,
    }
  end

  return index
end

-- Dissect: Symbol Index Mapping Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.symbol_index_mapping_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Source Time Reference Message: Sent at the start of every second during periods of active data
-- publication.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_reference_message = {}

-- Size: Source Time Reference Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_reference_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.size

-- Display: Source Time Reference Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_reference_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Source Time Reference Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_reference_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Id: Binary
  index, id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.id.dissect(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Source Time: Binary
  index, source_time = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current = source_time

  if not packet.visited then
    nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.current.source_time.last = source_time
  end

  return index
end

-- Dissect: Source Time Reference Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_reference_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.source_time_reference_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_reference_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_reference_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_reference_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequence Number Reset Message: Sent to reset the Message Sequence Number at start of day, or in
-- response to failure recoveries.

nyse_arcaoptions_deepfeed_pillar_v1_2_m.sequence_number_reset_message = {}

-- Size: Sequence Number Reset Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.sequence_number_reset_message.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_ns.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.product_id.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.channel_id.size

-- Display: Sequence Number Reset Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.sequence_number_reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Number Reset Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.sequence_number_reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current = source_time

  if not packet.visited then
    nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_arcaoptions_deepfeed_pillar_v1_2_m.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Number Reset Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.sequence_number_reset_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.sequence_number_reset_message, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.sequence_number_reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.sequence_number_reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.sequence_number_reset_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

nyse_arcaoptions_deepfeed_pillar_v1_2_m.payload = {}

-- Dispatch: Payload
nyse_arcaoptions_deepfeed_pillar_v1_2_m.payload.dispatch = {
  [1] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.sequence_number_reset_message.dissect,
  [2] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time_reference_message.dissect,
  [3] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_message.dissect,
  [32] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_clear_message.dissect,
  [34] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.security_status_message.dissect,
  [50] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.outright_series_index_mapping_message.dissect,
  [51] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_status_message.dissect,
  [60] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.complex_series_index_mapping_message.dissect,
  [10] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.retransmission_request_message.dissect,
  [35] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.refresh_header_message.dissect,
  [15] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.refresh_request_message.dissect,
  [13] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.symbol_index_mapping_request_message.dissect,
  [31] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_unavailable_message.dissect,
  [11] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.request_response_message.dissect,
  [12] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.heartbeat_response_message.dissect,
  [300] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_add_order_message.dissect,
  [301] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_modify_order_message.dissect,
  [302] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_delete_order_message.dissect,
  [303] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_order_execution_message.dissect,
  [304] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_replace_order_message.dissect,
  [305] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_imbalance_message.dissect,
  [306] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_add_order_refresh_message.dissect,
  [307] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_series_rfq_message.dissect,
  [310] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_non_displayed_trade_message.dissect,
  [311] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_cross_trade_message.dissect,
  [312] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_trade_cancel_message.dissect,
  [323] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.options_outright_series_summary_message.dissect,
}

-- Dissect: Payload
nyse_arcaoptions_deepfeed_pillar_v1_2_m.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nyse_arcaoptions_deepfeed_pillar_v1_2_m.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header: Pillar message header

nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_header = {}

-- Size: Message Header
nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_header.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_size.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_type.size

-- Display: Message Header
nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: 2 Byte Unsigned Fixed Width Integer
  index, message_size = nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_size.dissect(buffer, index, packet, parent)

  -- Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 27 values
  index, message_type = nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.message_header, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message: Pillar message

nyse_arcaoptions_deepfeed_pillar_v1_2_m.message = {}

-- Read runtime size of: Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Size
  local message_size = buffer(offset, 2):le_uint()

  return message_size
end

-- Display: Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nyse_arcaoptions_deepfeed_pillar_v1_2_m.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.message_sequence_number, UInt64.new(nyse_arcaoptions_deepfeed_pillar_v1_2_m.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nyse_arcaoptions_deepfeed_pillar_v1_2_m.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 2, 2):le_uint()

  -- Payload: Runtime Type with 27 branches
  index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nyse_arcaoptions_deepfeed_pillar_v1_2_m.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nyse_arcaoptions_deepfeed_pillar_v1_2_m.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.message, buffer(offset, 0))
    local current = nyse_arcaoptions_deepfeed_pillar_v1_2_m.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_arcaoptions_deepfeed_pillar_v1_2_m.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-----------------------------------------------------------------------
-- Heartbeat: Pillar heartbeat, a packet header with no messages behind it

nyse_arcaoptions_deepfeed_pillar_v1_2_m.heartbeat = {}

-- Display: Heartbeat
nyse_arcaoptions_deepfeed_pillar_v1_2_m.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nyse_arcaoptions_deepfeed_pillar_v1_2_m.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Messages: Branch

nyse_arcaoptions_deepfeed_pillar_v1_2_m.messages = {}

-- Dispatch: Messages
nyse_arcaoptions_deepfeed_pillar_v1_2_m.messages.dispatch = {
  [1] = nyse_arcaoptions_deepfeed_pillar_v1_2_m.heartbeat.dissect,
}

-- Dissect: Messages
nyse_arcaoptions_deepfeed_pillar_v1_2_m.messages.dissect = function(buffer, offset, packet, parent, delivery_flag)
  local dissect = nyse_arcaoptions_deepfeed_pillar_v1_2_m.messages.dispatch[delivery_flag]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, number_msgs do

    -- Dependency element: Message Size
    local message_size = buffer(offset, 2):le_uint()

    -- Message: Struct of 2 fields
    offset = nyse_arcaoptions_deepfeed_pillar_v1_2_m.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-----------------------------------------------------------------------
-- Send Time: The time when this packet was published to the multicast channel

nyse_arcaoptions_deepfeed_pillar_v1_2_m.send_time = {}

-- Size: Send Time
nyse_arcaoptions_deepfeed_pillar_v1_2_m.send_time.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.seconds.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.nanoseconds.size

-- Display: Send Time
nyse_arcaoptions_deepfeed_pillar_v1_2_m.send_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Send Time
nyse_arcaoptions_deepfeed_pillar_v1_2_m.send_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: 4 Byte Unsigned Fixed Width Integer
  index, seconds = nyse_arcaoptions_deepfeed_pillar_v1_2_m.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Binary
  index, nanoseconds = nyse_arcaoptions_deepfeed_pillar_v1_2_m.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local send_time = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, send_time
end

-- Dissect: Send Time
nyse_arcaoptions_deepfeed_pillar_v1_2_m.send_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):le_uint()
    local nanoseconds = buffer(offset + 4, 4):le_uint()
    local length = nyse_arcaoptions_deepfeed_pillar_v1_2_m.send_time.size
    -- The preference picks the field declared in its time base
    local field = omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.send_time_utc
    if nyse_arcaoptions_deepfeed_pillar_v1_2_m.timestamp_format == 2 then field = omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.send_time end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.send_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.send_time.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet Header: Pillar common client udp packet header

nyse_arcaoptions_deepfeed_pillar_v1_2_m.packet_header = {}

-- Size: Packet Header
nyse_arcaoptions_deepfeed_pillar_v1_2_m.packet_header.size =
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.pkt_size.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.delivery_flag.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.number_msgs.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.seq_num.size + 
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.send_time.size

-- Display: Packet Header
nyse_arcaoptions_deepfeed_pillar_v1_2_m.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nyse_arcaoptions_deepfeed_pillar_v1_2_m.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Pkt Size: 2 Byte Unsigned Fixed Width Integer
  index, pkt_size = nyse_arcaoptions_deepfeed_pillar_v1_2_m.pkt_size.dissect(buffer, index, packet, parent)

  -- Delivery Flag: 1 Byte Unsigned Fixed Width Integer Enum with 11 values
  index, delivery_flag = nyse_arcaoptions_deepfeed_pillar_v1_2_m.delivery_flag.dissect(buffer, index, packet, parent)

  -- Number Msgs: 1 Byte Unsigned Fixed Width Integer
  index, number_msgs = nyse_arcaoptions_deepfeed_pillar_v1_2_m.number_msgs.dissect(buffer, index, packet, parent)

  -- Seq Num: 4 Byte Unsigned Fixed Width Integer
  index, seq_num = nyse_arcaoptions_deepfeed_pillar_v1_2_m.seq_num.dissect(buffer, index, packet, parent)

  -- Send Time: Struct of 2 fields
  index, send_time = nyse_arcaoptions_deepfeed_pillar_v1_2_m.send_time.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.packet_sequence = seq_num

  return index
end

-- Dissect: Packet Header
nyse_arcaoptions_deepfeed_pillar_v1_2_m.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.fields.packet_header, buffer(offset, 0))
    local index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_arcaoptions_deepfeed_pillar_v1_2_m.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_arcaoptions_deepfeed_pillar_v1_2_m.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Pillar common client udp packet

nyse_arcaoptions_deepfeed_pillar_v1_2_m.packet = {}

-- Verify required size of Udp packet
nyse_arcaoptions_deepfeed_pillar_v1_2_m.packet.requiredsize = function(buffer)
  return buffer:len() >= nyse_arcaoptions_deepfeed_pillar_v1_2_m.packet_header.size
end

-- Dissect Packet
nyse_arcaoptions_deepfeed_pillar_v1_2_m.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.data(packet)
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
  end
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current = data.source_time.frames[packet.number]
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = nyse_arcaoptions_deepfeed_pillar_v1_2_m.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Delivery Flag
  local delivery_flag = buffer(index - 14, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = nyse_arcaoptions_deepfeed_pillar_v1_2_m.messages.dissect(buffer, index, packet, parent, delivery_flag)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.init()
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.source_time.current = nil
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.current = nil
  nyse_arcaoptions_deepfeed_pillar_v1_2_m.conversation.flows = {}
end

-- Dissector for Nyse ArcaOptions DeepFeed Pillar 1.2.m
function omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m, buffer(), omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.description, "("..buffer:len().." Bytes)")
  return nyse_arcaoptions_deepfeed_pillar_v1_2_m.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nyse ArcaOptions DeepFeed Pillar 1.2.m (Udp)
local function omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nyse_arcaoptions_deepfeed_pillar_v1_2_m.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m
  omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nyse ArcaOptions DeepFeed Pillar 1.2.m
omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m:register_heuristic("udp", omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m_udp_heuristic)

-- Register Nyse ArcaOptions DeepFeed Pillar 1.2.m for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nyse_arcaoptions_deepfeed_pillar_v1_2_m)
