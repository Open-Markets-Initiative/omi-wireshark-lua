-----------------------------------------------------------------------
-- Nyse NyseEquities IntegratedFeed Xdp v2.3.a Lua Wireshark Dissector
--
-- Protocol:
--   Organization: New York Stock Exchange
--   Version: 2.3.a
--   Since: 2.2
--   Publication: Friday, October 25, 2019
--   Model: Nyse.NyseEquities.IntegratedFeed.Xdp.v2.3.a
--   Specification: XDP_Integrated_Feed_Client_Specification_v2.3a.pdf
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

-- Nyse NyseEquities IntegratedFeed Xdp 2.3.a Protocol
local omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a = Proto("Omi.Nyse.NyseEquities.IntegratedFeed.Xdp.v2.3.a", "Nyse NyseEquities IntegratedFeed Xdp 2.3.a")

-- Protocol table
local nyse_nyseequities_integratedfeed_xdp_v2_3_a = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nyse NyseEquities IntegratedFeed Xdp 2.3.a Fields
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.auction_interest_clearing_price = ProtoField.new("Auction Interest Clearing Price", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.auctioninterestclearingprice", ftypes.UINT32, nil, nil, nil, "For Pillar-powered markets, the price at which all eligible auction-only interest would trade, subject to auction collars For NYSE, the price closest to the reference price where the imbalance of closing-only interest is 0. If a closing-only clearing price is not reached, it is defaulted to 0.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.auction_status = ProtoField.new("Auction Status", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.auctionstatus", ftypes.UINT8, nil, nil, nil, "Indicates whether the auction will run")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.auction_time = ProtoField.new("Auction Time", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.auctiontime", ftypes.UINT16, nil, nil, nil, "Projected Auction Time (hhmm)")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.auction_type = ProtoField.new("Auction Type", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.auctiontype", ftypes.STRING, nil, nil, nil, "Type of auction")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.begin_seq_num = ProtoField.new("Begin Seq Num", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.beginseqnum", ftypes.UINT32, nil, nil, nil, "The beginning sequence number of the range of messages to be retransmitted.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.channel_id = ProtoField.new("Channel Id", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.channelid", ftypes.UINT8, nil, nil, nil, "The ID of the multicast channel over which the packet was sent.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.close = ProtoField.new("Close", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.close", ftypes.UINT32, nil, nil, nil, "The exchange Closing price of this stock for the day. Use the Price Scale in the symbol index msg.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.continuous_book_clearing_price = ProtoField.new("Continuous Book Clearing Price", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.continuousbookclearingprice", ftypes.UINT32, nil, nil, nil, "For Pillar-powered markets, the price at which all interest on the book can trade, including auction and imbalance offset interest, and disregarding auction collars. For NYSE, the indicative matching price, i.e. the price closest to the reference price where the imbalance is 0. If a continuous book clearing price is not reached, it is defaulted to 0.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.cross_id = ProtoField.new("Cross Id", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.crossid", ftypes.UINT32, nil, nil, nil, "Unique identifier for this Cross Trade. Used in Cross Correction message to identify the Cross Trade to correct.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.cross_type = ProtoField.new("Cross Type", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.crosstype", ftypes.STRING, nil, nil, nil, "Reason for the crossing auction.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.current_refresh_pkt = ProtoField.new("Current Refresh Pkt", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.currentrefreshpkt", ftypes.UINT16, nil, nil, nil, "The current refresh packet in the update")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.db_exec_id = ProtoField.new("Db Exec Id", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.dbexecid", ftypes.UINT32, nil, nil, nil, "For Pillar-powered markets, unused, defaulted to 0. For NYSE Tape A symbols, DB ExecID is assigned by the matching engine to all orders that participated in this trade event.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.delivery_flag = ProtoField.new("Delivery Flag", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.deliveryflag", ftypes.UINT8, nil, nil, nil, "A flag that indicates whether this is an original, retransmitted, or ‘replayed’ message.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.end_seq_num = ProtoField.new("End Seq Num", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.endseqnum", ftypes.UINT32, nil, nil, nil, "The end sequence number of the range of messages to be retransmitted.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.exchange_code = ProtoField.new("Exchange Code", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.exchangecode", ftypes.STRING, nil, nil, nil, "For listed equity markets, the market where this symbol is listed")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.firm_id = ProtoField.new("Firm Id", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.firmid", ftypes.STRING, nil, nil, nil, "The market participant’s firm ID. Blank-filled if a firm ID was not specified.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.freeze_status = ProtoField.new("Freeze Status", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.freezestatus", ftypes.UINT8, nil, nil, nil, "Freeze status code")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.full_refresh_header = ProtoField.new("Full Refresh Header", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.fullrefreshheader", ftypes.STRING, nil, nil, nil, "Sequence number fields that only the full Refresh Header carries.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.halt_condition = ProtoField.new("Halt Condition", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.haltcondition", ftypes.STRING, nil, nil, nil, "Halt condition indicator")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.high_price = ProtoField.new("High Price", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.highprice", ftypes.UINT32, nil, nil, nil, "The exchange high price of this stock for the day. Use the Price Scale in the symbol index msg.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.id = ProtoField.new("Id", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.id", ftypes.UINT32, nil, nil, nil, "ID of the originating Matching Engine partition to which this message applies.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.imbalance_side = ProtoField.new("Imbalance Side", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.imbalanceside", ftypes.STRING, nil, nil, nil, "The side of the TotalImbalanceQty")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.indicative_match_price = ProtoField.new("Indicative Match Price", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.indicativematchprice", ftypes.UINT32, nil, nil, nil, "For Pillar-powered markets, the price that has the highest executable volume of auction-eligible shares, subject to auction collars. It includes the non-displayed quantity of Reserve Orders.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.last_seq_num = ProtoField.new("Last Seq Num", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.lastseqnum", ftypes.UINT32, nil, nil, nil, "The last sequence number sent on the channel for any symbol. The refresh is the state of the order book as of this sequence number.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.last_symbol_seq_num = ProtoField.new("Last Symbol Seq Num", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.lastsymbolseqnum", ftypes.UINT32, nil, nil, nil, "The last symbol sequence number sent for this symbol. The refresh is the symbol state of this symbol as of this symbol sequence number.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.lot_size = ProtoField.new("Lot Size", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.lotsize", ftypes.UINT16, nil, nil, nil, "Round lot size in shares.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.low_price = ProtoField.new("Low Price", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.lowprice", ftypes.UINT32, nil, nil, nil, "The exchange Low price of this stock for the day. Use the Price Scale in the symbol index msg.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.lower_collar = ProtoField.new("Lower Collar", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.lowercollar", ftypes.UINT32, nil, nil, nil, "If the IndicativeMatchPrice is not strictly between the UpperCollar and the LowerCollar, special auction rules apply. See Rule 7.35P for details.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.market_id = ProtoField.new("Market Id", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.marketid", ftypes.UINT16, nil, nil, nil, "ID of the Originating Market")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.market_imbalance_qty = ProtoField.new("Market Imbalance Qty", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.marketimbalanceqty", ftypes.UINT32, nil, nil, nil, "For Pillar-powered markets, the total market order imbalance quantity at the Indicative Match Price.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.market_state = ProtoField.new("Market State", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.marketstate", ftypes.STRING, nil, nil, nil, "The current Market State, which this msg updates if the Security Status field contains a Market State Code.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.message_count = ProtoField.new("Message Count", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.messagecount", ftypes.UINT8, nil, nil, nil, "The number of messages in this packet")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.message_size = ProtoField.new("Message Size", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.messagesize", ftypes.UINT16, nil, nil, nil, "The size of this message in bytes")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.message_type = ProtoField.new("Message Type", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.messagetype", ftypes.UINT16, nil, nil, nil, "The type of this message")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.mpv = ProtoField.new("Mpv", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.mpv", ftypes.UINT16, nil, nil, nil, "The minimum increment for a trade price, in 100ths of a cent. Typically 1, or $0.0001, but for some Tick Pilot stocks, can be 500, or $0.05.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.nanoseconds = ProtoField.new("Nanoseconds", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.nanoseconds", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the Send Time")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.new_order_id = ProtoField.new("New Order Id", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.neworderid", ftypes.UINT64, nil, nil, nil, "The new Order ID of the replacement order")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.new_price_parity_splits = ProtoField.new("New Price Parity Splits", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.newpriceparitysplits", ftypes.UINT8, nil, nil, nil, "Resulting number of splits at the new price. Defaulted to 0. Future use by NYSE only.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.next_source_seq_num = ProtoField.new("Next Source Seq Num", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.nextsourceseqnum", ftypes.UINT32, nil, nil, nil, "The sequence number in the next message for this symbol")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.num_extensions = ProtoField.new("Num Extensions", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.numextensions", ftypes.UINT8, nil, nil, nil, "Number of times the halt period has been extended")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.num_parity_splits = ProtoField.new("Num Parity Splits", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.numparitysplits", ftypes.UINT8, nil, nil, nil, "Resulting number of splits at this price level Defaulted to 0. Future use by NYSE only.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.open = ProtoField.new("Open", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.open", ftypes.UINT32, nil, nil, nil, "The exchange Opening price of this stock for the day. Use the Price Scale in the symbol index msg.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.order_id = ProtoField.new("Order Id", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.orderid", ftypes.UINT64, nil, nil, nil, "The unique ID assigned by the matching engine to this order . Can be used to match this message to the gateway Order Report.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.packet_size = ProtoField.new("Packet Size", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.packetsize", ftypes.UINT16, nil, nil, nil, "The size of the packet in bytes, including this 16 byte packet header")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.paired_qty = ProtoField.new("Paired Qty", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.pairedqty", ftypes.UINT32, nil, nil, nil, "For Pillar-powered markets, the number of shares paired off at the Indicative Match Price. For NYSE, the number of shares paired off at the Reference Price, truncated to the nearest round lot quantity.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.position_change = ProtoField.new("Position Change", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.positionchange", ftypes.UINT8, nil, nil, nil, "Currently defaulted to 0.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.prev_close_price = ProtoField.new("Prev Close Price", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.prevcloseprice", ftypes.UINT32, nil, nil, nil, "The previous day’s closing price for this security.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.prev_close_volume = ProtoField.new("Prev Close Volume", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.prevclosevolume", ftypes.UINT32, nil, nil, nil, "The previous day’s closing volume for the security.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.prev_price_parity_splits = ProtoField.new("Prev Price Parity Splits", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.prevpriceparitysplits", ftypes.UINT8, nil, nil, nil, "Resulting number of splits at the previous price Defaulted to 0. Future use by NYSE only.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price = ProtoField.new("Price", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.price", ftypes.UINT32, nil, nil, nil, "The order price. Use with the Price Scale from the symbol-mapping index.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price_1 = ProtoField.new("Price 1", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.price1", ftypes.UINT32, nil, nil, nil, "Default value is 0")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price_2 = ProtoField.new("Price 2", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.price2", ftypes.UINT32, nil, nil, nil, "Default value is 0")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price_resolution = ProtoField.new("Price Resolution", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.priceresolution", ftypes.UINT8, nil, nil, nil, "All Penny, Penny/Nickel, Nickel/Dime")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price_scale_code = ProtoField.new("Price Scale Code", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.pricescalecode", ftypes.UINT8, nil, nil, nil, "Specifies placement of the decimal point in price fields for this security.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.printable_flag = ProtoField.new("Printable Flag", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.printableflag", ftypes.UINT8, nil, nil, nil, "Printable flag values")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.product_id = ProtoField.new("Product Id", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.productid", ftypes.UINT8, nil, nil, nil, "The unique ID for this NYSE feed listed in the feed’s client specification.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.reference_price = ProtoField.new("Reference Price", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.referenceprice", ftypes.UINT32, nil, nil, nil, "For Pillar-powered markets, the Reference Price is used to calculate the Indicative Match Price. For NYSE Tape A symbols, the Reference Price is the Last Sale if the last sale is at or between the current best quote.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.request_seq_num = ProtoField.new("Request Seq Num", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.requestseqnum", ftypes.UINT32, nil, nil, nil, "The sequence number of the request message sent by the client.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.reserved_1 = ProtoField.new("Reserved 1", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.reserved1", ftypes.BYTES, nil, nil, nil, "This field is reserved for future use")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.reserved_2 = ProtoField.new("Reserved 2", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved for future use. Disregard any content.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.reserved_4 = ProtoField.new("Reserved 4", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.reserved4", ftypes.BYTES, nil, nil, nil, "Future use. Any field content should be ignored.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.retransmit_method = ProtoField.new("Retransmit Method", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.retransmitmethod", ftypes.UINT8, nil, nil, nil, "The delivery method for the requested symbol index mapping information.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.round_lot = ProtoField.new("Round Lot", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.roundlot", ftypes.STRING, nil, nil, nil, "Round Lots Accepted")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.rpi_indicator = ProtoField.new("Rpi Indicator", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.rpiindicator", ftypes.STRING, nil, nil, nil, "The side(s) where Retail Price Improvement orders (RPI orders) exist.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.seconds_utc = ProtoField.new("Seconds", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this packet was published to the multicast channel, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.seconds = ProtoField.new("Seconds", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this packet was published to the multicast channel, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.security_status = ProtoField.new("Security Status", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.securitystatus", ftypes.STRING, nil, nil, nil, "The new status that this security is transitioning to.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.security_type = ProtoField.new("Security Type", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.securitytype", ftypes.STRING, nil, nil, nil, "Type of Security used by Arca, National and American")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.send_time_utc = ProtoField.new("Send Time", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this packet was published to the multicast channel")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.send_time = ProtoField.new("Send Time", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this packet was published to the multicast channel")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.sequence_number = ProtoField.new("Sequence Number", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.sequencenumber", ftypes.UINT32, nil, nil, nil, "The message sequence number of the first message in this packet")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.session_state = ProtoField.new("Session State", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.sessionstate", ftypes.STRING, nil, nil, nil, "Unused. Defaulted to 0x00.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.side = ProtoField.new("Side", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.side", ftypes.STRING, nil, nil, nil, "The side of the order. Valid values: ‘B’ – Buy ‘S’ – Sell")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.significant_imbalance = ProtoField.new("Significant Imbalance", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.significantimbalance", ftypes.STRING, nil, nil, nil, "Significant Imbalance Values")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.source_id = ProtoField.new("Source Id", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.sourceid", ftypes.STRING, nil, nil, nil, "The ID of the client requesting this retransmission . This field is up to 9 characters, null terminated.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.source_time_utc = ProtoField.new("Source Time", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.sourcetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this msg was generated in the order book, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.source_time = ProtoField.new("Source Time", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.sourcetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this msg was generated in the order book, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.source_time_ns = ProtoField.new("Source Time Ns", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.sourcetimens", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the SourceTime")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.ssr_filing_price = ProtoField.new("Ssr Filing Price", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.ssrfilingprice", ftypes.UINT32, nil, nil, nil, "For Pillar-powered markets, not supported and defaulted to 0. For NYSE, the price at which Sell Short interest in the opening auction will be filed if a Sell Short Restriction is in effect for the security.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.ssr_state = ProtoField.new("Ssr State", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.ssrstate", ftypes.STRING, nil, nil, nil, "The current SSR state, which this msg updates if the Security Status field contains an SSR Code. Valid")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.ssr_triggering_exchange_id = ProtoField.new("Ssr Triggering Exchange Id", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.ssrtriggeringexchangeid", ftypes.STRING, nil, nil, nil, "This field is only populated when securityStatus = A and this security is listed on this exchange. Otherwise it is defaulted to 0x20.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.ssr_triggering_volume = ProtoField.new("Ssr Triggering Volume", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.ssrtriggeringvolume", ftypes.UINT32, nil, nil, nil, "This field is only populated when securityStatus = A and this security is listed on this exchange")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.status = ProtoField.new("Status", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.status", ftypes.STRING, nil, nil, nil, "The reason why the request was rejected.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.symbol = ProtoField.new("Symbol", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.symbol", ftypes.STRING, nil, nil, nil, "Null-terminated ASCII symbol in NYSE Symbology.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.symbol_index = ProtoField.new("Symbol Index", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.symbolindex", ftypes.UINT32, nil, nil, nil, "The unique ID of this symbol for all products within this market. This ID cannot be used to cross reference a security between markets.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.symbol_seq_num = ProtoField.new("Symbol Seq Num", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.symbolseqnum", ftypes.UINT32, nil, nil, nil, "Reserved for future use. Ignore any content. This usage will become standard across all products in future releases.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.system_id = ProtoField.new("System Id", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.systemid", ftypes.UINT8, nil, nil, nil, "ID of the Originating matching engine server.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.time = ProtoField.new("Time", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.time", ftypes.UINT32, nil, nil, nil, "Format : HHMMSSmmm (mmm = milliseconds)")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.total_imbalance_qty = ProtoField.new("Total Imbalance Qty", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.totalimbalanceqty", ftypes.UINT32, nil, nil, nil, "For Pillar-powered markets, the total imbalance quantity at the Indicative Match Price. For NYSE, the total imbalance quantity at the Reference Price, truncated to the round lot.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.total_refresh_pkts = ProtoField.new("Total Refresh Pkts", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.totalrefreshpkts", ftypes.UINT16, nil, nil, nil, "The total number of refresh packets you should expect in the update")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.total_volume = ProtoField.new("Total Volume", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.totalvolume", ftypes.UINT32, nil, nil, nil, "The exchange cumulative volume for the stock throughout the day.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.trade_id = ProtoField.new("Trade Id", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.tradeid", ftypes.UINT32, nil, nil, nil, "Unique ID assigned by the matching engine to this execution. Used by any subsequent Trade Cancel message to identify this execution.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.unit_of_trade = ProtoField.new("Unit Of Trade", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.unitoftrade", ftypes.UINT16, nil, nil, nil, "This field specifies the security Unit of Trade in shares. Valid values are 1, 10, 50 and 100")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.unpaired_qty = ProtoField.new("Unpaired Qty", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.unpairedqty", ftypes.UINT32, nil, nil, nil, "During the Closing Auction, the number of unpaired shares priced at or better than the Reference Price")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.unpaired_side = ProtoField.new("Unpaired Side", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.unpairedside", ftypes.STRING, nil, nil, nil, "The side of the Unpaired Qty")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.upper_collar = ProtoField.new("Upper Collar", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.uppercollar", ftypes.UINT32, nil, nil, nil, "If the IndicativeMatchPrice is not strictly between the UpperCollar and the LowerCollar, special auction rules apply. See Rule 7.35P for details.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.volume = ProtoField.new("Volume", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.volume", ftypes.UINT32, nil, nil, nil, "The order quantity in shares")

-- Nyse NyseEquities IntegratedFeed Xdp 2.3.a Framing
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.message = ProtoField.new("Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.message", ftypes.STRING)
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.message_header = ProtoField.new("Message Header", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.messageheader", ftypes.STRING)
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.packet = ProtoField.new("Packet", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.packet", ftypes.STRING, nil, nil, nil, "Xdp Udp Packet")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.packet_header = ProtoField.new("Packet Header", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.packetheader", ftypes.STRING)

-- Nyse NyseEquities IntegratedFeed 2.3.a Application Messages
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.add_order_message = ProtoField.new("Add Order Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.addordermessage", ftypes.STRING, nil, nil, nil, "An Add Order message is published when a new visible order has been received and added to the book. The Order ID is assigned by the matching engine and is good for today only. It is unique across all markets, except that for NYSE Tape A symbols, it is only unique per matching engine instance.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.add_order_refresh_message = ProtoField.new("Add Order Refresh Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.addorderrefreshmessage", ftypes.STRING, nil, nil, nil, "The Add Order Refresh message can be sent in either of two contexts: 1) If a client sends a Refresh Request to the Request Controller, an Add Order Refresh message is sent over the Refresh channels as part of the refresh response for every order currently sitting on the book. 2) If NYSE Operations refreshes a symbol, a Symbol Clear message is published, followed by a full refresh. The refresh includes an Add Order Refresh message for every order currently sitting on the book of the symbol.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.cross_correction_message = ProtoField.new("Cross Correction Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.crosscorrectionmessage", ftypes.STRING, nil, nil, nil, "In the event that an earlier Cross Trade has been reported in error, a Cross Correction message is sent.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.cross_trade_message = ProtoField.new("Cross Trade Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.crosstrademessage", ftypes.STRING, nil, nil, nil, "A Cross Trade message is published on completion of a crossing auction, and shows the bulk volume that traded in the auction. The Reason Code field indicates the auction type. Additionally, a non-printable Order Execution or Trade message will be published for each order that traded.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.delete_order_message = ProtoField.new("Delete Order Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.deleteordermessage", ftypes.STRING, nil, nil, nil, "A Delete Order message is published when an order is taken off of the book for any reason except for full execution, in which case an Order Execution message is sent.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.heartbeat_response_message = ProtoField.new("Heartbeat Response Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.heartbeatresponsemessage", ftypes.STRING, nil, nil, nil, "Clients who remain connected to the Retransmission Server intraday must respond to a Heartbeat with a Heartbeat Response message within 5 seconds. If no timely client response is received, the connection will be closed.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.imbalance_message = ProtoField.new("Imbalance Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.imbalancemessage", ftypes.STRING, nil, nil, nil, "Imbalance messages are sent periodically during auctions to update price and volume information. If there is no change to the calculated fields, no message will be generated.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.message_unavailable_message = ProtoField.new("Message Unavailable Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.messageunavailablemessage", ftypes.STRING, nil, nil, nil, "This message will be sent over the Retransmission multicast channels to inform clients of unavailability of a range of messages (or part of a range) for which they may have requested a retransmission.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.modify_order_message = ProtoField.new("Modify Order Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.modifyordermessage", ftypes.STRING, nil, nil, nil, "A Modify Order message is sent when the price or volume of an order is changed due to an event other than a cancel-replace, or full or partial execution. The content of the price and volume fields represent the new values after modification.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.non_displayed_trade_message = ProtoField.new("Non Displayed Trade Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.nondisplayedtrademessage", ftypes.STRING, nil, nil, nil, "An Non Displayed Trade message is sent as a result of a match between two non-displayed orders.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.order_execution_message = ProtoField.new("Order Execution Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.orderexecutionmessage", ftypes.STRING, nil, nil, nil, "An Order Execution message is sent when an order is partially or fully executed.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.refresh_header_message = ProtoField.new("Refresh Header Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.refreshheadermessage", ftypes.STRING, nil, nil, nil, "The first message in each packet of refresh messages published over the Refresh multicast channels is of this type.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.refresh_request_message = ProtoField.new("Refresh Request Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.refreshrequestmessage", ftypes.STRING, nil, nil, nil, "Clients who have experienced a failure and need a refresh of the state of one or all symbols in a specific channel should send a Retransmission Request message via TCP to the Request Controller. A Request Response message will be sent over the TCP connection back to the client, and if the request was valid, the requested message(s) will be published over the relevant Refresh multicast channel.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.replace_order_message = ProtoField.new("Replace Order Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.replaceordermessage", ftypes.STRING, nil, nil, nil, "A Replace Order message is published when a cancel/replace order is received and executed. The sitting order is replaced with a new one containing the same symbol, side and attribution, a new Order ID, and the price and size specified. The sitting order must be removed from the book and replaced with the new order.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.request_response_message = ProtoField.new("Request Response Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.requestresponsemessage", ftypes.STRING, nil, nil, nil, "This message will be sent immediately via TCP/IP in response to the client’s request for retransmission, refresh or Symbol Mapping messages.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.retail_price_improvement_message = ProtoField.new("Retail Price Improvement Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.retailpriceimprovementmessage", ftypes.STRING, nil, nil, nil, "Published when RPI interest (hidden retail price improvement interest) is added or removed between the best bid and best offer price. When all RPI interest for this security is removed from the book, An RPI message with RPIIndicator = ' ' (space character) is published.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.retransmission_request_message = ProtoField.new("Retransmission Request Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.retransmissionrequestmessage", ftypes.STRING, nil, nil, nil, "Clients who have experienced a sequence number gap and need a retransmission of the missed messages should send a Retransmission Request message via TCP to the Request Controller. A Request Response message will be sent over the TCP connection back to the client, and if the request was valid, the requested message(s) will be re-published over the relevant Retransmission multicast channel.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.security_status_message = ProtoField.new("Security Status Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.securitystatusmessage", ftypes.STRING, nil, nil, nil, "This message informs clients of changes in the status of a specific security, such as Trading Halts, Short Sale Restriction state changes, etc.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.sequence_number_reset_message = ProtoField.new("Sequence Number Reset Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.sequencenumberresetmessage", ftypes.STRING, nil, nil, nil, "This message is sent to reset the Message Sequence Number at start of day, or in response to failures.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.source_time_reference_message = ProtoField.new("Source Time Reference Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.sourcetimereferencemessage", ftypes.STRING, nil, nil, nil, "This message is sent at the start of every second during periods of active data publication.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.stock_summary_message = ProtoField.new("Stock Summary Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.stocksummarymessage", ftypes.STRING, nil, nil, nil, "On a separate channel from the main feed, the Stock Summary channel, a Stock Summary message per symbol is sent every 60 seconds. The message is sent regardless of whether there has been a change to the symbol in the last 60 seconds or not.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.symbol_clear_message = ProtoField.new("Symbol Clear Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.symbolclearmessage", ftypes.STRING, nil, nil, nil, "In case of a failure and recovery of a Matching Engine or an XDP Publisher, the publisher may send a full state refresh for every symbol affected. This kind of unrequested refresh is preceded by a Symbol Clear message. The client should react to receipt of a Symbol Clear message by clearing all state information for the specified symbol in anticipation of receiving a full state refresh.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.symbol_index_mapping_message = ProtoField.new("Symbol Index Mapping Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.symbolindexmappingmessage", ftypes.STRING, nil, nil, nil, "This message is published over the real-time data channels at system startup or in the context of a refresh sequence after a Matching Engine or XDP Publisher failover. It provides referential data for a single specified symbol.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.symbol_index_mapping_request_message = ProtoField.new("Symbol Index Mapping Request Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.symbolindexmappingrequestmessage", ftypes.STRING, nil, nil, nil, "This message is sent by clients via TCP/IP requesting the Symbol Index Mapping messages for one or all symbols in a specified channel.")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.trade_cancel_message = ProtoField.new("Trade Cancel Message", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.tradecancelmessage", ftypes.STRING, nil, nil, nil, "In the event that an earlier trade has been reported in error, a Trade Cancel message is sent. This occurs whether the initial report was an Order Execution or a Non-Displayed Trade message.")

-- Nyse NyseEquities IntegratedFeed Xdp 2.3.a Generated Fields
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.message_index = ProtoField.new("Message Index", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.messageindex", ftypes.UINT16)
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.timestamp = ProtoField.new("Timestamp", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.timestamp", ftypes.UINT64)
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.auction_interest_clearing_price_calculate = ProtoField.new("Auction Interest Clearing Price Calculate", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.auctioninterestclearingpricecalculate", ftypes.DOUBLE)
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.continuous_book_clearing_price_calculate = ProtoField.new("Continuous Book Clearing Price Calculate", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.continuousbookclearingpricecalculate", ftypes.DOUBLE)
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.high_price_calculate = ProtoField.new("High Price Calculate", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.highpricecalculate", ftypes.DOUBLE)
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.indicative_match_price_calculate = ProtoField.new("Indicative Match Price Calculate", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.indicativematchpricecalculate", ftypes.DOUBLE)
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.low_price_calculate = ProtoField.new("Low Price Calculate", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.lowpricecalculate", ftypes.DOUBLE)
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.prev_close_price_calculate = ProtoField.new("Prev Close Price Calculate", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.prevclosepricecalculate", ftypes.DOUBLE)
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price_calculate = ProtoField.new("Price Calculate", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.pricecalculate", ftypes.DOUBLE)
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price_1_calculate = ProtoField.new("Price 1 Calculate", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.price1calculate", ftypes.DOUBLE)
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price_2_calculate = ProtoField.new("Price 2 Calculate", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.price2calculate", ftypes.DOUBLE)
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.reference_price_calculate = ProtoField.new("Reference Price Calculate", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.referencepricecalculate", ftypes.DOUBLE)
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.ssr_filing_price_calculate = ProtoField.new("Ssr Filing Price Calculate", "nyse.nyseequities.integratedfeed.xdp.v2.3.a.ssrfilingpricecalculate", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.experts.undecoded = ProtoExpert.new("nyse.nyseequities.integratedfeed.xdp.v2.3.a.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.experts.trailing_bytes = ProtoExpert.new("nyse.nyseequities.integratedfeed.xdp.v2.3.a.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.experts.message_size_too_small = ProtoExpert.new("nyse.nyseequities.integratedfeed.xdp.v2.3.a.messagesizetoosmall", "Message Size too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.experts.uncounted = ProtoExpert.new("nyse.nyseequities.integratedfeed.xdp.v2.3.a.uncounted", "Bytes remain past the entries the count states", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Nyse NyseEquities IntegratedFeed Xdp 2.3.a Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp_format = 3

-- Prev Close Price Calculate format (true = decimal-scaled, false = raw mantissa)
nyse_nyseequities_integratedfeed_xdp_v2_3_a.format_decimals = true


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nyse NyseEquities IntegratedFeed Xdp 2.3.a Element Dissection Options
show.records = true
show.application_messages = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Nyse NyseEquities IntegratedFeed Xdp 2.3.a Show Options
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.resolve_records = Pref.bool("Symbol Index Mapping Message", show.records, "Cache records and resolve cross-packet lookups")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs_changed()

  -- Check if preferences have changed
  if show.records ~= omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.resolve_records then
    show.records = omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.resolve_records
  end
  if show.application_messages ~= omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.show_application_messages then
    show.application_messages = omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.show_application_messages
  end
  if show.headers ~= omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.show_headers then
    show.headers = omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.show_headers
  end
  if show.padding ~= omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.show_padding then
    show.padding = omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.show_padding
  end
  if show.structs ~= omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.show_structs then
    show.structs = omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.show_structs
  end
  if show.indexes ~= omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.show_indexes then
    show.indexes = omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.show_indexes
  end
  if nyse_nyseequities_integratedfeed_xdp_v2_3_a.format_decimals ~= omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.format_decimals then
    nyse_nyseequities_integratedfeed_xdp_v2_3_a.format_decimals = omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.format_decimals
  end
  if nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp_format ~= omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.timestamp_format then
    nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp_format = omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.prefs.timestamp_format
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
nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation = {}
nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.data = function(packet)
  local key = nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.key(packet)
  local data = nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.flows[key]
  if data == nil then
    data = { source_time = { last = nil, frames = {} }, price_scale_code = { last = nil, frames = {} }, symbol_index_mapping_message = {} }
    nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.current = nil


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
-- Nyse NyseEquities IntegratedFeed Xdp 2.3.a Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Auction Interest Clearing Price: For Pillar-powered markets, the price at which all eligible
-- auction-only interest would trade, subject to auction collars For NYSE, the price closest to the
-- reference price where the imbalance of closing-only interest is 0. If a closing-only clearing
-- price is not reached, it is defaulted to 0.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_interest_clearing_price = {}

-- Size: Auction Interest Clearing Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_interest_clearing_price.size = 4

-- Parse: Auction Interest Clearing Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_interest_clearing_price.parse = TvbRange.le_uint

-- Display: Auction Interest Clearing Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_interest_clearing_price.display = function(value)
  return "Auction Interest Clearing Price: "..value
end

-- Dissect: Auction Interest Clearing Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_interest_clearing_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_interest_clearing_price.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_interest_clearing_price.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_interest_clearing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.auction_interest_clearing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Status: Indicates whether the auction will run

nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_status = {}

-- Size: Auction Status
nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_status.size = 1

-- Parse: Auction Status
nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_status.parse = TvbRange.uint

-- Display: Auction Status
nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_status.labels = {
  [0] = "Auction Status: Will Run As Always For Open And Close (0)",
  [1] = "Auction Status: Will Run Interest Exists Inside Or At The Collars Or Is Fully Paired Off (1)",
  [2] = "Auction Status: Will Not Run Because There Is An Imbalance Through The Collars (2)",
  [3] = "Auction Status: Will Not Run Will Transition To The Closing Auction Instead (3)",
}

nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_status.display = function(value)
  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_status.labels[value] or "Auction Status: Unknown("..value..")"
end

-- Dissect: Auction Status
nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_status.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_status.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.auction_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Time: Projected Auction Time (hhmm)

nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_time = {}

-- Size: Auction Time
nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_time.size = 2

-- Parse: Auction Time
nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_time.parse = TvbRange.le_uint

-- Display: Auction Time
nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_time.display = function(value)
  local hour = math.floor(value / 100)
  local minute = value % 100

  return string.format("Auction Time: %02d:%02d", hour, minute)
end

-- Dissect: Auction Time
nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_time.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_time.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.auction_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Type: Type of auction

nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_type = {}

-- Size: Auction Type
nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_type.size = 1

-- Display: Auction Type
nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Auction Type: No Value"
  end

  if value == "O" then
    return "Auction Type: Early Opening Auction Non Nyse Only (O)"
  end
  if value == "M" then
    return "Auction Type: Core Opening Auction (M)"
  end
  if value == "H" then
    return "Auction Type: Reopening Auction Halt Resume (H)"
  end
  if value == "C" then
    return "Auction Type: Closing Auction (C)"
  end
  if value == "P" then
    return "Auction Type: Extreme Closing Imbalance (P)"
  end
  if value == "R" then
    return "Auction Type: Regulatory Closing Imbalance (R)"
  end

  return "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.auction_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Begin Seq Num: The beginning sequence number of the range of messages to be retransmitted.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.begin_seq_num = {}

-- Size: Begin Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.begin_seq_num.size = 4

-- Parse: Begin Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.begin_seq_num.parse = TvbRange.le_uint

-- Display: Begin Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.begin_seq_num.display = function(value)
  return "Begin Seq Num: "..value
end

-- Dissect: Begin Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.begin_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.begin_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.begin_seq_num.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.begin_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.begin_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Channel Id: The ID of the multicast channel over which the packet was sent.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.channel_id = {}

-- Size: Channel Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.channel_id.size = 1

-- Parse: Channel Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.channel_id.parse = TvbRange.uint

-- Display: Channel Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.channel_id.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.channel_id.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.channel_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Close: The exchange Closing price of this stock for the day. Use the Price Scale in the symbol
-- index msg.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.close = {}

-- Size: Close
nyse_nyseequities_integratedfeed_xdp_v2_3_a.close.size = 4

-- Parse: Close
nyse_nyseequities_integratedfeed_xdp_v2_3_a.close.parse = TvbRange.le_uint

-- Display: Close
nyse_nyseequities_integratedfeed_xdp_v2_3_a.close.display = function(value)
  return "Close: "..value
end

-- Dissect: Close
nyse_nyseequities_integratedfeed_xdp_v2_3_a.close.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.close.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.close.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.close, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Continuous Book Clearing Price: For Pillar-powered markets, the price at which all interest on
-- the book can trade, including auction and imbalance offset interest, and disregarding auction
-- collars. For NYSE, the indicative matching price, i.e. the price closest to the reference price
-- where the imbalance is 0. If a continuous book clearing price is not reached, it is defaulted to
-- 0.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.continuous_book_clearing_price = {}

-- Size: Continuous Book Clearing Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.continuous_book_clearing_price.size = 4

-- Parse: Continuous Book Clearing Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.continuous_book_clearing_price.parse = TvbRange.le_uint

-- Display: Continuous Book Clearing Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.continuous_book_clearing_price.display = function(value)
  return "Continuous Book Clearing Price: "..value
end

-- Dissect: Continuous Book Clearing Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.continuous_book_clearing_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.continuous_book_clearing_price.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.continuous_book_clearing_price.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.continuous_book_clearing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.continuous_book_clearing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cross Id: Unique identifier for this Cross Trade. Used in Cross Correction message to identify
-- the Cross Trade to correct.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_id = {}

-- Size: Cross Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_id.size = 4

-- Parse: Cross Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_id.parse = TvbRange.le_uint

-- Display: Cross Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_id.display = function(value)
  return "Cross Id: "..value
end

-- Dissect: Cross Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_id.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_id.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.cross_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cross Type: Reason for the crossing auction.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_type = {}

-- Size: Cross Type
nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_type.size = 1

-- Display: Cross Type
nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_type.display = function(value)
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
  if value == "6" then
    return "Cross Type: Market Center Closing Auction (6)"
  end

  return "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.cross_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Current Refresh Pkt: The current refresh packet in the update

nyse_nyseequities_integratedfeed_xdp_v2_3_a.current_refresh_pkt = {}

-- Size: Current Refresh Pkt
nyse_nyseequities_integratedfeed_xdp_v2_3_a.current_refresh_pkt.size = 2

-- Parse: Current Refresh Pkt
nyse_nyseequities_integratedfeed_xdp_v2_3_a.current_refresh_pkt.parse = TvbRange.le_uint

-- Display: Current Refresh Pkt
nyse_nyseequities_integratedfeed_xdp_v2_3_a.current_refresh_pkt.display = function(value)
  return "Current Refresh Pkt: "..value
end

-- Dissect: Current Refresh Pkt
nyse_nyseequities_integratedfeed_xdp_v2_3_a.current_refresh_pkt.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.current_refresh_pkt.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.current_refresh_pkt.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.current_refresh_pkt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.current_refresh_pkt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Db Exec Id: For Pillar-powered markets, unused, defaulted to 0. For NYSE Tape A symbols, DB
-- ExecID is assigned by the matching engine to all orders that participated in this trade event.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.db_exec_id = {}

-- Size: Db Exec Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.db_exec_id.size = 4

-- Parse: Db Exec Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.db_exec_id.parse = TvbRange.le_uint

-- Display: Db Exec Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.db_exec_id.display = function(value)
  return "Db Exec Id: "..value
end

-- Dissect: Db Exec Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.db_exec_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.db_exec_id.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.db_exec_id.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.db_exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.db_exec_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delivery Flag: A flag that indicates whether this is an original, retransmitted, or ‘replayed’
-- message.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.delivery_flag = {}

-- Size: Delivery Flag
nyse_nyseequities_integratedfeed_xdp_v2_3_a.delivery_flag.size = 1

-- Parse: Delivery Flag
nyse_nyseequities_integratedfeed_xdp_v2_3_a.delivery_flag.parse = TvbRange.uint

-- Display: Delivery Flag
nyse_nyseequities_integratedfeed_xdp_v2_3_a.delivery_flag.labels = {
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

nyse_nyseequities_integratedfeed_xdp_v2_3_a.delivery_flag.display = function(value)
  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.delivery_flag.labels[value] or "Delivery Flag: Unknown("..value..")"
end

-- Dissect: Delivery Flag
nyse_nyseequities_integratedfeed_xdp_v2_3_a.delivery_flag.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.delivery_flag.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.delivery_flag.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.delivery_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.delivery_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Seq Num: The end sequence number of the range of messages to be retransmitted.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.end_seq_num = {}

-- Size: End Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.end_seq_num.size = 4

-- Parse: End Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.end_seq_num.parse = TvbRange.le_uint

-- Display: End Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.end_seq_num.display = function(value)
  return "End Seq Num: "..value
end

-- Dissect: End Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.end_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.end_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.end_seq_num.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.end_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.end_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exchange Code: For listed equity markets, the market where this symbol is listed

nyse_nyseequities_integratedfeed_xdp_v2_3_a.exchange_code = {}

-- Size: Exchange Code
nyse_nyseequities_integratedfeed_xdp_v2_3_a.exchange_code.size = 1

-- Display: Exchange Code
nyse_nyseequities_integratedfeed_xdp_v2_3_a.exchange_code.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Exchange Code: No Value"
  end

  if value == "A" then
    return "Exchange Code: Nyse American (A)"
  end
  if value == "L" then
    return "Exchange Code: Ltse (L)"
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
nyse_nyseequities_integratedfeed_xdp_v2_3_a.exchange_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.exchange_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.exchange_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.exchange_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Firm Id: The market participant’s firm ID. Blank-filled if a firm ID was not specified.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.firm_id = {}

-- Size: Firm Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.firm_id.size = 5

-- Display: Firm Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.firm_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Firm Id: No Value"
  end

  return "Firm Id: "..value
end

-- Dissect: Firm Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.firm_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.firm_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.firm_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Firm Id: No Value"
  end

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.firm_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Freeze Status: Freeze status code

nyse_nyseequities_integratedfeed_xdp_v2_3_a.freeze_status = {}

-- Size: Freeze Status
nyse_nyseequities_integratedfeed_xdp_v2_3_a.freeze_status.size = 1

-- Parse: Freeze Status
nyse_nyseequities_integratedfeed_xdp_v2_3_a.freeze_status.parse = TvbRange.uint

-- Display: Freeze Status
nyse_nyseequities_integratedfeed_xdp_v2_3_a.freeze_status.labels = {
  [0] = "Freeze Status: Imbalance Freeze Not In Effect (0)",
  [1] = "Freeze Status: Imbalance Freeze Is In Effect (1)",
}

nyse_nyseequities_integratedfeed_xdp_v2_3_a.freeze_status.display = function(value)
  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.freeze_status.labels[value] or "Freeze Status: Unknown("..value..")"
end

-- Dissect: Freeze Status
nyse_nyseequities_integratedfeed_xdp_v2_3_a.freeze_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.freeze_status.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.freeze_status.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.freeze_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.freeze_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Halt Condition: Halt condition indicator

nyse_nyseequities_integratedfeed_xdp_v2_3_a.halt_condition = {}

-- Size: Halt Condition
nyse_nyseequities_integratedfeed_xdp_v2_3_a.halt_condition.size = 1

-- Display: Halt Condition
nyse_nyseequities_integratedfeed_xdp_v2_3_a.halt_condition.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Halt Condition: No Value"
  end

  if value == "~" then
    return "Halt Condition: Security Not Delayedhalted (~)"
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
    return "Halt Condition: Luld Pause (M)"
  end
  if value == "X" then
    return "Halt Condition: Equipment Changeover (X)"
  end
  if value == "A" then
    return "Halt Condition: Additional Information Requested (A)"
  end
  if value == "C" then
    return "Halt Condition: Regulatory Concern (C)"
  end
  if value == "E" then
    return "Halt Condition: Merger Effective (E)"
  end
  if value == "F" then
    return "Halt Condition: Etf Component Prices Not Available (F)"
  end
  if value == "N" then
    return "Halt Condition: Corporate Action (N)"
  end
  if value == "O" then
    return "Halt Condition: New Security Offering (O)"
  end
  if value == "V" then
    return "Halt Condition: Intraday Indicative Value Not Available (V)"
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
nyse_nyseequities_integratedfeed_xdp_v2_3_a.halt_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.halt_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.halt_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.halt_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Price: The exchange high price of this stock for the day. Use the Price Scale in the symbol
-- index msg.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.high_price = {}

-- Size: High Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.high_price.size = 4

-- Parse: High Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.high_price.parse = TvbRange.le_uint

-- Display: High Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.high_price.display = function(value)
  return "High Price: "..value
end

-- Dissect: High Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.high_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.high_price.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.high_price.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.high_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Id: ID of the originating Matching Engine partition to which this message applies.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.id = {}

-- Size: Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.id.size = 4

-- Parse: Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.id.parse = TvbRange.le_uint

-- Display: Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.id.display = function(value)
  return "Id: "..value
end

-- Dissect: Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.id.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.id.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Imbalance Side: The side of the TotalImbalanceQty

nyse_nyseequities_integratedfeed_xdp_v2_3_a.imbalance_side = {}

-- Size: Imbalance Side
nyse_nyseequities_integratedfeed_xdp_v2_3_a.imbalance_side.size = 1

-- Display: Imbalance Side
nyse_nyseequities_integratedfeed_xdp_v2_3_a.imbalance_side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Imbalance Side: No Value"
  end

  if value == " " then
    return "Imbalance Side: No Imbalance (<whitespace>)"
  end
  if value == "B" then
    return "Imbalance Side: Buy Side (B)"
  end
  if value == "S" then
    return "Imbalance Side: Sell Side (S)"
  end

  return "Imbalance Side: Unknown("..value..")"
end

-- Dissect: Imbalance Side
nyse_nyseequities_integratedfeed_xdp_v2_3_a.imbalance_side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.imbalance_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.imbalance_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.imbalance_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Indicative Match Price: For Pillar-powered markets, the price that has the highest executable
-- volume of auction-eligible shares, subject to auction collars. It includes the non-displayed
-- quantity of Reserve Orders.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.indicative_match_price = {}

-- Size: Indicative Match Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.indicative_match_price.size = 4

-- Parse: Indicative Match Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.indicative_match_price.parse = TvbRange.le_uint

-- Display: Indicative Match Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.indicative_match_price.display = function(value)
  return "Indicative Match Price: "..value
end

-- Dissect: Indicative Match Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.indicative_match_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.indicative_match_price.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.indicative_match_price.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.indicative_match_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.indicative_match_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Seq Num: The last sequence number sent on the channel for any symbol. The refresh is the
-- state of the order book as of this sequence number.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.last_seq_num = {}

-- Size: Last Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.last_seq_num.size = 4

-- Parse: Last Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.last_seq_num.parse = TvbRange.le_uint

-- Display: Last Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.last_seq_num.display = function(value)
  return "Last Seq Num: "..value
end

-- Dissect: Last Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.last_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.last_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.last_seq_num.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.last_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.last_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Symbol Seq Num: The last symbol sequence number sent for this symbol. The refresh is the
-- symbol state of this symbol as of this symbol sequence number.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.last_symbol_seq_num = {}

-- Size: Last Symbol Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.last_symbol_seq_num.size = 4

-- Parse: Last Symbol Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.last_symbol_seq_num.parse = TvbRange.le_uint

-- Display: Last Symbol Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.last_symbol_seq_num.display = function(value)
  return "Last Symbol Seq Num: "..value
end

-- Dissect: Last Symbol Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.last_symbol_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.last_symbol_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.last_symbol_seq_num.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.last_symbol_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.last_symbol_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lot Size: Round lot size in shares.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.lot_size = {}

-- Size: Lot Size
nyse_nyseequities_integratedfeed_xdp_v2_3_a.lot_size.size = 2

-- Parse: Lot Size
nyse_nyseequities_integratedfeed_xdp_v2_3_a.lot_size.parse = TvbRange.le_uint

-- Display: Lot Size
nyse_nyseequities_integratedfeed_xdp_v2_3_a.lot_size.display = function(value)
  return "Lot Size: "..value
end

-- Dissect: Lot Size
nyse_nyseequities_integratedfeed_xdp_v2_3_a.lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.lot_size.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.lot_size.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.lot_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Price: The exchange Low price of this stock for the day. Use the Price Scale in the symbol
-- index msg.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.low_price = {}

-- Size: Low Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.low_price.size = 4

-- Parse: Low Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.low_price.parse = TvbRange.le_uint

-- Display: Low Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.low_price.display = function(value)
  return "Low Price: "..value
end

-- Dissect: Low Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.low_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.low_price.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.low_price.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.low_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lower Collar: If the IndicativeMatchPrice is not strictly between the UpperCollar and the
-- LowerCollar, special auction rules apply. See Rule 7.35P for details.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.lower_collar = {}

-- Size: Lower Collar
nyse_nyseequities_integratedfeed_xdp_v2_3_a.lower_collar.size = 4

-- Parse: Lower Collar
nyse_nyseequities_integratedfeed_xdp_v2_3_a.lower_collar.parse = TvbRange.le_uint

-- Display: Lower Collar
nyse_nyseequities_integratedfeed_xdp_v2_3_a.lower_collar.display = function(value)
  return "Lower Collar: "..value
end

-- Dissect: Lower Collar
nyse_nyseequities_integratedfeed_xdp_v2_3_a.lower_collar.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.lower_collar.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.lower_collar.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.lower_collar.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.lower_collar, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Id: ID of the Originating Market

nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_id = {}

-- Size: Market Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_id.size = 2

-- Parse: Market Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_id.parse = TvbRange.le_uint

-- Display: Market Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_id.labels = {
  [1] = "Market Id: Nyse Equities (1)",
  [3] = "Market Id: Nyse Arca Equities (3)",
  [4] = "Market Id: Nyse Arca Options (4)",
  [5] = "Market Id: Nyse Bonds (5)",
  [8] = "Market Id: Nyse Amex Options (8)",
  [9] = "Market Id: Nyse American Equities (9)",
  [10] = "Market Id: Nyse National Equities (10)",
  [11] = "Market Id: Nyse Chicago (11)",
}

nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_id.display = function(value)
  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_id.labels[value] or "Market Id: Unknown("..value..")"
end

-- Dissect: Market Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_id.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_id.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.market_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Imbalance Qty: For Pillar-powered markets, the total market order imbalance quantity at
-- the Indicative Match Price.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_imbalance_qty = {}

-- Size: Market Imbalance Qty
nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_imbalance_qty.size = 4

-- Parse: Market Imbalance Qty
nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_imbalance_qty.parse = TvbRange.le_uint

-- Display: Market Imbalance Qty
nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_imbalance_qty.display = function(value)
  return "Market Imbalance Qty: "..value
end

-- Dissect: Market Imbalance Qty
nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_imbalance_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_imbalance_qty.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_imbalance_qty.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_imbalance_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.market_imbalance_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market State: The current Market State, which this msg updates if the Security Status field
-- contains a Market State Code.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_state = {}

-- Size: Market State
nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_state.size = 1

-- Display: Market State
nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_state.display = function(value)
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
nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_state.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_state.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.market_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Count: The number of messages in this packet

nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_count = {}

-- Size: Message Count
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_count.size = 1

-- Parse: Message Count
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_count.parse = TvbRange.uint

-- Display: Message Count
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_count.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_count.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Size: The size of this message in bytes

nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_size = {}

-- Size: Message Size
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_size.size = 2

-- Parse: Message Size
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_size.parse = TvbRange.le_uint

-- Display: Message Size
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_size.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_size.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.message_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: The type of this message

nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_type = {}

-- Size: Message Type
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_type.size = 2

-- Parse: Message Type
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_type.parse = TvbRange.le_uint

-- Display: Message Type
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_type.labels = {
  [1] = "Message Type: Sequence Number Reset Message (1)",
  [2] = "Message Type: Source Time Reference Message (2)",
  [3] = "Message Type: Symbol Index Mapping Message (3)",
  [10] = "Message Type: Retransmission Request Message (10)",
  [11] = "Message Type: Request Response Message (11)",
  [12] = "Message Type: Heartbeat Response Message (12)",
  [13] = "Message Type: Symbol Index Mapping Request Message (13)",
  [15] = "Message Type: Refresh Request Message (15)",
  [31] = "Message Type: Message Unavailable Message (31)",
  [32] = "Message Type: Symbol Clear Message (32)",
  [34] = "Message Type: Security Status Message (34)",
  [35] = "Message Type: Refresh Header Message (35)",
  [100] = "Message Type: Add Order Message (100)",
  [101] = "Message Type: Modify Order Message (101)",
  [104] = "Message Type: Replace Order Message (104)",
  [102] = "Message Type: Delete Order Message (102)",
  [103] = "Message Type: Order Execution Message (103)",
  [110] = "Message Type: Non Displayed Trade Message (110)",
  [112] = "Message Type: Trade Cancel Message (112)",
  [114] = "Message Type: Retail Price Improvement Message (114)",
  [111] = "Message Type: Cross Trade Message (111)",
  [113] = "Message Type: Cross Correction Message (113)",
  [105] = "Message Type: Imbalance Message (105)",
  [106] = "Message Type: Add Order Refresh Message (106)",
  [223] = "Message Type: Stock Summary Message (223)",
}

nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_type.display = function(value)
  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_type.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_type.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mpv: The minimum increment for a trade price, in 100ths of a cent. Typically 1, or $0.0001, but
-- for some Tick Pilot stocks, can be 500, or $0.05.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.mpv = {}

-- Size: Mpv
nyse_nyseequities_integratedfeed_xdp_v2_3_a.mpv.size = 2

-- Parse: Mpv
nyse_nyseequities_integratedfeed_xdp_v2_3_a.mpv.parse = TvbRange.le_uint

-- Display: Mpv
nyse_nyseequities_integratedfeed_xdp_v2_3_a.mpv.display = function(value)
  return "Mpv: "..value
end

-- Dissect: Mpv
nyse_nyseequities_integratedfeed_xdp_v2_3_a.mpv.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.mpv.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.mpv.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.mpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.mpv, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nanoseconds: The nanosecond offset from the Send Time

nyse_nyseequities_integratedfeed_xdp_v2_3_a.nanoseconds = {}

-- Size: Nanoseconds
nyse_nyseequities_integratedfeed_xdp_v2_3_a.nanoseconds.size = 4

-- Parse: Nanoseconds
nyse_nyseequities_integratedfeed_xdp_v2_3_a.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
nyse_nyseequities_integratedfeed_xdp_v2_3_a.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
nyse_nyseequities_integratedfeed_xdp_v2_3_a.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.nanoseconds.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.nanoseconds.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Order Id: The new Order ID of the replacement order

nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_order_id = {}

-- Size: New Order Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_order_id.size = 8

-- Parse: New Order Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_order_id.parse = TvbRange.le_uint64

-- Display: New Order Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_order_id.display = function(value)
  return "New Order Id: "..value
end

-- Dissect: New Order Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_order_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_order_id.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_order_id.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.new_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Price Parity Splits: Resulting number of splits at the new price. Defaulted to 0. Future use
-- by NYSE only.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_price_parity_splits = {}

-- Size: New Price Parity Splits
nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_price_parity_splits.size = 1

-- Parse: New Price Parity Splits
nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_price_parity_splits.parse = TvbRange.uint

-- Display: New Price Parity Splits
nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_price_parity_splits.display = function(value)
  return "New Price Parity Splits: "..value
end

-- Dissect: New Price Parity Splits
nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_price_parity_splits.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_price_parity_splits.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_price_parity_splits.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_price_parity_splits.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.new_price_parity_splits, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Next Source Seq Num: The sequence number in the next message for this symbol

nyse_nyseequities_integratedfeed_xdp_v2_3_a.next_source_seq_num = {}

-- Size: Next Source Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.next_source_seq_num.size = 4

-- Parse: Next Source Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.next_source_seq_num.parse = TvbRange.le_uint

-- Display: Next Source Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.next_source_seq_num.display = function(value)
  return "Next Source Seq Num: "..value
end

-- Dissect: Next Source Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.next_source_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.next_source_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.next_source_seq_num.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.next_source_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.next_source_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Num Extensions: Number of times the halt period has been extended

nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_extensions = {}

-- Size: Num Extensions
nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_extensions.size = 1

-- Parse: Num Extensions
nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_extensions.parse = TvbRange.uint

-- Display: Num Extensions
nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_extensions.display = function(value)
  return "Num Extensions: "..value
end

-- Dissect: Num Extensions
nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_extensions.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_extensions.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_extensions.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_extensions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.num_extensions, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Num Parity Splits: Resulting number of splits at this price level Defaulted to 0. Future use by
-- NYSE only.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_parity_splits = {}

-- Size: Num Parity Splits
nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_parity_splits.size = 1

-- Parse: Num Parity Splits
nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_parity_splits.parse = TvbRange.uint

-- Display: Num Parity Splits
nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_parity_splits.display = function(value)
  return "Num Parity Splits: "..value
end

-- Dissect: Num Parity Splits
nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_parity_splits.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_parity_splits.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_parity_splits.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_parity_splits.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.num_parity_splits, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open: The exchange Opening price of this stock for the day. Use the Price Scale in the symbol
-- index msg.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.open = {}

-- Size: Open
nyse_nyseequities_integratedfeed_xdp_v2_3_a.open.size = 4

-- Parse: Open
nyse_nyseequities_integratedfeed_xdp_v2_3_a.open.parse = TvbRange.le_uint

-- Display: Open
nyse_nyseequities_integratedfeed_xdp_v2_3_a.open.display = function(value)
  return "Open: "..value
end

-- Dissect: Open
nyse_nyseequities_integratedfeed_xdp_v2_3_a.open.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.open.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.open.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.open.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.open, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: The unique ID assigned by the matching engine to this order . Can be used to match this
-- message to the gateway Order Report.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_id = {}

-- Size: Order Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_id.size = 8

-- Parse: Order Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_id.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_id.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Size: The size of the packet in bytes, including this 16 byte packet header

nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet_size = {}

-- Size: Packet Size
nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet_size.size = 2

-- Parse: Packet Size
nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet_size.parse = TvbRange.le_uint

-- Display: Packet Size
nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet_size.display = function(value)
  return "Packet Size: "..value
end

-- Dissect: Packet Size
nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet_size.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet_size.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.packet_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Paired Qty: For Pillar-powered markets, the number of shares paired off at the Indicative Match
-- Price. For NYSE, the number of shares paired off at the Reference Price, truncated to the nearest
-- round lot quantity.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.paired_qty = {}

-- Size: Paired Qty
nyse_nyseequities_integratedfeed_xdp_v2_3_a.paired_qty.size = 4

-- Parse: Paired Qty
nyse_nyseequities_integratedfeed_xdp_v2_3_a.paired_qty.parse = TvbRange.le_uint

-- Display: Paired Qty
nyse_nyseequities_integratedfeed_xdp_v2_3_a.paired_qty.display = function(value)
  return "Paired Qty: "..value
end

-- Dissect: Paired Qty
nyse_nyseequities_integratedfeed_xdp_v2_3_a.paired_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.paired_qty.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.paired_qty.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.paired_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.paired_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Position Change: Currently defaulted to 0.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.position_change = {}

-- Size: Position Change
nyse_nyseequities_integratedfeed_xdp_v2_3_a.position_change.size = 1

-- Parse: Position Change
nyse_nyseequities_integratedfeed_xdp_v2_3_a.position_change.parse = TvbRange.uint

-- Display: Position Change
nyse_nyseequities_integratedfeed_xdp_v2_3_a.position_change.labels = {
  [0] = "Position Change: Kept (0)",
  [1] = "Position Change: Lost (1)",
}

nyse_nyseequities_integratedfeed_xdp_v2_3_a.position_change.display = function(value)
  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.position_change.labels[value] or "Position Change: Unknown("..value..")"
end

-- Dissect: Position Change
nyse_nyseequities_integratedfeed_xdp_v2_3_a.position_change.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.position_change.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.position_change.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.position_change.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.position_change, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Prev Close Price: The previous day’s closing price for this security.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_price = {}

-- Size: Prev Close Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_price.size = 4

-- Parse: Prev Close Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_price.parse = TvbRange.le_uint

-- Display: Prev Close Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_price.display = function(value)
  return "Prev Close Price: "..value
end

-- Dissect: Prev Close Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_price.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_price.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.prev_close_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Prev Close Volume: The previous day’s closing volume for the security.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_volume = {}

-- Size: Prev Close Volume
nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_volume.size = 4

-- Parse: Prev Close Volume
nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_volume.parse = TvbRange.le_uint

-- Display: Prev Close Volume
nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_volume.display = function(value)
  return "Prev Close Volume: "..value
end

-- Dissect: Prev Close Volume
nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_volume.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_volume.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.prev_close_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Prev Price Parity Splits: Resulting number of splits at the previous price Defaulted to 0. Future
-- use by NYSE only.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_price_parity_splits = {}

-- Size: Prev Price Parity Splits
nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_price_parity_splits.size = 1

-- Parse: Prev Price Parity Splits
nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_price_parity_splits.parse = TvbRange.uint

-- Display: Prev Price Parity Splits
nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_price_parity_splits.display = function(value)
  return "Prev Price Parity Splits: "..value
end

-- Dissect: Prev Price Parity Splits
nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_price_parity_splits.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_price_parity_splits.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_price_parity_splits.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_price_parity_splits.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.prev_price_parity_splits, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: The order price. Use with the Price Scale from the symbol-mapping index.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.price = {}

-- Size: Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price.size = 4

-- Parse: Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price.parse = TvbRange.le_uint

-- Display: Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price.display = function(value)
  return "Price: "..value
end

-- Dissect: Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price 1: Default value is 0

nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_1 = {}

-- Size: Price 1
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_1.size = 4

-- Parse: Price 1
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_1.parse = TvbRange.le_uint

-- Display: Price 1
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_1.display = function(value)
  return "Price 1: "..value
end

-- Dissect: Price 1
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_1.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_1.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price 2: Default value is 0

nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_2 = {}

-- Size: Price 2
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_2.size = 4

-- Parse: Price 2
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_2.parse = TvbRange.le_uint

-- Display: Price 2
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_2.display = function(value)
  return "Price 2: "..value
end

-- Dissect: Price 2
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_2.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_2.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Resolution: All Penny, Penny/Nickel, Nickel/Dime

nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_resolution = {}

-- Size: Price Resolution
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_resolution.size = 1

-- Parse: Price Resolution
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_resolution.parse = TvbRange.uint

-- Display: Price Resolution
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_resolution.labels = {
  [0] = "Price Resolution: All Penny (0)",
  [1] = "Price Resolution: Penny Nickel (1)",
  [5] = "Price Resolution: Nickel Dime (5)",
}

nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_resolution.display = function(value)
  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_resolution.labels[value] or "Price Resolution: Unknown("..value..")"
end

-- Dissect: Price Resolution
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_resolution.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_resolution.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_resolution.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_resolution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price_resolution, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Scale Code: Specifies placement of the decimal point in price fields for this security.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_scale_code = {}

-- Size: Price Scale Code
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_scale_code.size = 1

-- Parse: Price Scale Code
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_scale_code.parse = TvbRange.uint

-- Store: Price Scale Code
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_scale_code.current = nil

-- Generated: Price Scale Code
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_scale_code.generated = function(value, range, packet, parent)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_scale_code.display(value)
  local price_scale_code = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price_scale_code, range, value, display)
  tree.set_generated(price_scale_code)
end

-- Display: Price Scale Code
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_scale_code.display = function(value)
  return "Price Scale Code: "..value
end

-- Dissect: Price Scale Code
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_scale_code.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_scale_code.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price_scale_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Printable Flag: Printable flag values

nyse_nyseequities_integratedfeed_xdp_v2_3_a.printable_flag = {}

-- Size: Printable Flag
nyse_nyseequities_integratedfeed_xdp_v2_3_a.printable_flag.size = 1

-- Parse: Printable Flag
nyse_nyseequities_integratedfeed_xdp_v2_3_a.printable_flag.parse = TvbRange.uint

-- Display: Printable Flag
nyse_nyseequities_integratedfeed_xdp_v2_3_a.printable_flag.labels = {
  [0] = "Printable Flag: Not Printed (0)",
  [1] = "Printable Flag: Printed (1)",
}

nyse_nyseequities_integratedfeed_xdp_v2_3_a.printable_flag.display = function(value)
  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.printable_flag.labels[value] or "Printable Flag: Unknown("..value..")"
end

-- Dissect: Printable Flag
nyse_nyseequities_integratedfeed_xdp_v2_3_a.printable_flag.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.printable_flag.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.printable_flag.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.printable_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.printable_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Id: The unique ID for this NYSE feed listed in the feed’s client specification.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.product_id = {}

-- Size: Product Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.product_id.size = 1

-- Parse: Product Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.product_id.parse = TvbRange.uint

-- Display: Product Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.product_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.product_id.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.product_id.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.product_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Price: For Pillar-powered markets, the Reference Price is used to calculate the
-- Indicative Match Price. For NYSE Tape A symbols, the Reference Price is the Last Sale if the last
-- sale is at or between the current best quote.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.reference_price = {}

-- Size: Reference Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.reference_price.size = 4

-- Parse: Reference Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.reference_price.parse = TvbRange.le_uint

-- Display: Reference Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Dissect: Reference Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.reference_price.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.reference_price.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.reference_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request Seq Num: The sequence number of the request message sent by the client.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.request_seq_num = {}

-- Size: Request Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.request_seq_num.size = 4

-- Parse: Request Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.request_seq_num.parse = TvbRange.le_uint

-- Display: Request Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.request_seq_num.display = function(value)
  return "Request Seq Num: "..value
end

-- Dissect: Request Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.request_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.request_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.request_seq_num.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.request_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.request_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: This field is reserved for future use

nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_1 = {}

-- Size: Reserved 1
nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_1.size = 1

-- Parse: Reserved 1
nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_1.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_1.parse(range):tohex(false, " ")
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 2: Reserved for future use. Disregard any content.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_2 = {}

-- Size: Reserved 2
nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_2.size = 2

-- Parse: Reserved 2
nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_2.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_2.parse(range):tohex(false, " ")
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 4: Future use. Any field content should be ignored.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_4 = {}

-- Size: Reserved 4
nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_4.size = 4

-- Parse: Reserved 4
nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_4.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_4.parse(range):tohex(false, " ")
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Retransmit Method: The delivery method for the requested symbol index mapping information.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmit_method = {}

-- Size: Retransmit Method
nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmit_method.size = 1

-- Parse: Retransmit Method
nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmit_method.parse = TvbRange.uint

-- Display: Retransmit Method
nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmit_method.labels = {
  [0] = "Retransmit Method: Udp (0)",
}

nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmit_method.display = function(value)
  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmit_method.labels[value] or "Retransmit Method: Unknown("..value..")"
end

-- Dissect: Retransmit Method
nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmit_method.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmit_method.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmit_method.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmit_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.retransmit_method, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Round Lot: Round Lots Accepted

nyse_nyseequities_integratedfeed_xdp_v2_3_a.round_lot = {}

-- Size: Round Lot
nyse_nyseequities_integratedfeed_xdp_v2_3_a.round_lot.size = 1

-- Display: Round Lot
nyse_nyseequities_integratedfeed_xdp_v2_3_a.round_lot.display = function(value)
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
nyse_nyseequities_integratedfeed_xdp_v2_3_a.round_lot.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.round_lot.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.round_lot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.round_lot, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rpi Indicator: The side(s) where Retail Price Improvement orders (RPI orders) exist.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.rpi_indicator = {}

-- Size: Rpi Indicator
nyse_nyseequities_integratedfeed_xdp_v2_3_a.rpi_indicator.size = 1

-- Display: Rpi Indicator
nyse_nyseequities_integratedfeed_xdp_v2_3_a.rpi_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Rpi Indicator: No Value"
  end

  if value == " " then
    return "Rpi Indicator: No Retail Interest (<whitespace>)"
  end
  if value == "A" then
    return "Rpi Indicator: Retail Interest On The Bid Side (A)"
  end
  if value == "B" then
    return "Rpi Indicator: Retail Interest On The Offer Side (B)"
  end
  if value == "C" then
    return "Rpi Indicator: Retail Interest On The Bid And Offer Sides (C)"
  end

  return "Rpi Indicator: Unknown("..value..")"
end

-- Dissect: Rpi Indicator
nyse_nyseequities_integratedfeed_xdp_v2_3_a.rpi_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.rpi_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.rpi_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.rpi_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seconds: The time when this packet was published to the multicast channel, in seconds since Jan
-- 1, 1970 00:00:00 UTC.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.seconds = {}

-- Size: Seconds
nyse_nyseequities_integratedfeed_xdp_v2_3_a.seconds.size = 4

-- Parse: Seconds
nyse_nyseequities_integratedfeed_xdp_v2_3_a.seconds.parse = TvbRange.le_uint

-- Dissect: Seconds
nyse_nyseequities_integratedfeed_xdp_v2_3_a.seconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.seconds.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.seconds
  if nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp_format == 3 then field = omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Status: The new status that this security is transitioning to.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_status = {}

-- Size: Security Status
nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_status.size = 1

-- Display: Security Status
nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_status.display = function(value)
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
    return "Security Status: Price Indication (I)"
  end
  if value == "G" then
    return "Security Status: Pre Opening Price Indication (G)"
  end

  return "Security Status: Unknown("..value..")"
end

-- Dissect: Security Status
nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.security_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Type: Type of Security used by Arca, National and American

nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_type = {}

-- Size: Security Type
nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_type.size = 1

-- Display: Security Type
nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_type.display = function(value)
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
nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.security_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: The message sequence number of the first message in this packet

nyse_nyseequities_integratedfeed_xdp_v2_3_a.sequence_number = {}

-- Size: Sequence Number
nyse_nyseequities_integratedfeed_xdp_v2_3_a.sequence_number.size = 4

-- Parse: Sequence Number
nyse_nyseequities_integratedfeed_xdp_v2_3_a.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
nyse_nyseequities_integratedfeed_xdp_v2_3_a.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nyse_nyseequities_integratedfeed_xdp_v2_3_a.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.sequence_number.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.sequence_number.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session State: Unused. Defaulted to 0x00.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.session_state = {}

-- Size: Session State
nyse_nyseequities_integratedfeed_xdp_v2_3_a.session_state.size = 1

-- Display: Session State
nyse_nyseequities_integratedfeed_xdp_v2_3_a.session_state.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Session State: No Value"
  end

  return "Session State: "..value
end

-- Dissect: Session State
nyse_nyseequities_integratedfeed_xdp_v2_3_a.session_state.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.session_state.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.session_state.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Session State: No Value"
  end

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.session_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: The side of the order. Valid values: ‘B’ – Buy ‘S’ – Sell

nyse_nyseequities_integratedfeed_xdp_v2_3_a.side = {}

-- Size: Side
nyse_nyseequities_integratedfeed_xdp_v2_3_a.side.size = 1

-- Display: Side
nyse_nyseequities_integratedfeed_xdp_v2_3_a.side.display = function(value)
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
nyse_nyseequities_integratedfeed_xdp_v2_3_a.side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Significant Imbalance: Significant Imbalance Values

nyse_nyseequities_integratedfeed_xdp_v2_3_a.significant_imbalance = {}

-- Size: Significant Imbalance
nyse_nyseequities_integratedfeed_xdp_v2_3_a.significant_imbalance.size = 1

-- Display: Significant Imbalance
nyse_nyseequities_integratedfeed_xdp_v2_3_a.significant_imbalance.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Significant Imbalance: No Value"
  end

  if value == " " then
    return "Significant Imbalance: Default (<whitespace>)"
  end
  if value == "Y" then
    return "Significant Imbalance: The Current Imbalance Is Significant (Y)"
  end

  return "Significant Imbalance: Unknown("..value..")"
end

-- Dissect: Significant Imbalance
nyse_nyseequities_integratedfeed_xdp_v2_3_a.significant_imbalance.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.significant_imbalance.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.significant_imbalance.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.significant_imbalance, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Id: The ID of the client requesting this retransmission . This field is up to 9
-- characters, null terminated.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_id = {}

-- Size: Source Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_id.size = 10

-- Display: Source Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Source Id: No Value"
  end

  return "Source Id: "..value
end

-- Dissect: Source Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_id.size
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

  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.source_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Time: The time when this msg was generated in the order book, in seconds since Jan 1, 1970
-- 00:00:00 UTC.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time = {}

-- Size: Source Time
nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.size = 4

-- Parse: Source Time
nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.parse = TvbRange.le_uint

-- Store: Source Time
nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.current = nil

-- Generated: Source Time
nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.source_time
  if nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp_format == 3 then field = omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.source_time_utc end
  local source_time = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(source_time)
end

-- Dissect: Source Time
nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.source_time
  if nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp_format == 3 then field = omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.source_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Time Ns: The nanosecond offset from the SourceTime

nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns = {}

-- Size: Source Time Ns
nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.size = 4

-- Parse: Source Time Ns
nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.parse = TvbRange.le_uint

-- Display: Source Time Ns
nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.display = function(value)
  return "Source Time Ns: "..value
end

-- Dissect: Source Time Ns
nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.source_time_ns, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ssr Filing Price: For Pillar-powered markets, not supported and defaulted to 0. For NYSE, the
-- price at which Sell Short interest in the opening auction will be filed if a Sell Short
-- Restriction is in effect for the security.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_filing_price = {}

-- Size: Ssr Filing Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_filing_price.size = 4

-- Parse: Ssr Filing Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_filing_price.parse = TvbRange.le_uint

-- Display: Ssr Filing Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_filing_price.display = function(value)
  return "Ssr Filing Price: "..value
end

-- Dissect: Ssr Filing Price
nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_filing_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_filing_price.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_filing_price.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_filing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.ssr_filing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ssr State: The current SSR state, which this msg updates if the Security Status field contains an
-- SSR Code. Valid

nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_state = {}

-- Size: Ssr State
nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_state.size = 1

-- Display: Ssr State
nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_state.display = function(value)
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
nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_state.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_state.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.ssr_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ssr Triggering Exchange Id: This field is only populated when securityStatus = A and this
-- security is listed on this exchange. Otherwise it is defaulted to 0x20.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_triggering_exchange_id = {}

-- Size: Ssr Triggering Exchange Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_triggering_exchange_id.size = 1

-- Display: Ssr Triggering Exchange Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_triggering_exchange_id.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ssr Triggering Exchange Id: No Value"
  end

  if value == "A" then
    return "Ssr Triggering Exchange Id: Nyse American (A)"
  end
  if value == "B" then
    return "Ssr Triggering Exchange Id: Nasdaq Omx Bx (B)"
  end
  if value == "C" then
    return "Ssr Triggering Exchange Id: Nyse National (C)"
  end
  if value == "H" then
    return "Ssr Triggering Exchange Id: Miami Pearl (H)"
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
    return "Ssr Triggering Exchange Id: Nyse Chicago (M)"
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
nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_triggering_exchange_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_triggering_exchange_id.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_triggering_exchange_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.ssr_triggering_exchange_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ssr Triggering Volume: This field is only populated when securityStatus = A and this security is
-- listed on this exchange

nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_triggering_volume = {}

-- Size: Ssr Triggering Volume
nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_triggering_volume.size = 4

-- Parse: Ssr Triggering Volume
nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_triggering_volume.parse = TvbRange.le_uint

-- Display: Ssr Triggering Volume
nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_triggering_volume.display = function(value)
  return "Ssr Triggering Volume: "..value
end

-- Dissect: Ssr Triggering Volume
nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_triggering_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_triggering_volume.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_triggering_volume.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_triggering_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.ssr_triggering_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status: The reason why the request was rejected.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.status = {}

-- Size: Status
nyse_nyseequities_integratedfeed_xdp_v2_3_a.status.size = 1

-- Display: Status
nyse_nyseequities_integratedfeed_xdp_v2_3_a.status.display = function(value)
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
    return "Status: Invalid Msg Type Or Msg Size Mismatch (9)"
  end

  return "Status: Unknown("..value..")"
end

-- Dissect: Status
nyse_nyseequities_integratedfeed_xdp_v2_3_a.status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: Null-terminated ASCII symbol in NYSE Symbology.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol = {}

-- Size: Symbol
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol.size = 11

-- Display: Symbol
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol.size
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

  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Index: The unique ID of this symbol for all products within this market. This ID cannot be
-- used to cross reference a security between markets.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index = {}

-- Size: Symbol Index
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size = 4

-- Parse: Symbol Index
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.parse = TvbRange.le_uint

-- Lookup: Symbol Index
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.lookup = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.display(value, buffer, offset, packet, parent)

  if not show.records then
    nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message.current = nil
    tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.symbol_index, range, value, display)

    return offset + length, value
  end

  -- Lookup Symbol Index Mapping Message record
  local record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.current.symbol_index_mapping_message[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message.current = record

  local field_tree = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.symbol_index, range, value, display)

  if record ~= nil then
    if record.symbol ~= nil then
      local entry_symbol = tree.add(field_tree, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.symbol, record.symbol)
      tree.set_generated(entry_symbol)
    end
    if record.price_scale_code ~= nil then
      local entry_price_scale_code = tree.add(field_tree, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price_scale_code, record.price_scale_code)
      tree.set_generated(entry_price_scale_code)
    end
  end

  return offset + length, value, record
end

-- Display: Symbol Index
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.display = function(value)
  return "Symbol Index: "..value
end

-- Dissect: Symbol Index
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.symbol_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Seq Num: Reserved for future use. Ignore any content. This usage will become standard
-- across all products in future releases.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num = {}

-- Size: Symbol Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.size = 4

-- Parse: Symbol Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.parse = TvbRange.le_uint

-- Display: Symbol Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.display = function(value)
  return "Symbol Seq Num: "..value
end

-- Dissect: Symbol Seq Num
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.symbol_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- System Id: ID of the Originating matching engine server.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.system_id = {}

-- Size: System Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.system_id.size = 1

-- Parse: System Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.system_id.parse = TvbRange.uint

-- Display: System Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.system_id.display = function(value)
  return "System Id: "..value
end

-- Dissect: System Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.system_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.system_id.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.system_id.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.system_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.system_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time: Format : HHMMSSmmm (mmm = milliseconds)

nyse_nyseequities_integratedfeed_xdp_v2_3_a.time = {}

-- Size: Time
nyse_nyseequities_integratedfeed_xdp_v2_3_a.time.size = 4

-- Parse: Time
nyse_nyseequities_integratedfeed_xdp_v2_3_a.time.parse = TvbRange.le_uint

-- Display: Time
nyse_nyseequities_integratedfeed_xdp_v2_3_a.time.display = function(value)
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
nyse_nyseequities_integratedfeed_xdp_v2_3_a.time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.time.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.time.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Imbalance Qty: For Pillar-powered markets, the total imbalance quantity at the Indicative
-- Match Price. For NYSE, the total imbalance quantity at the Reference Price, truncated to the
-- round lot.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_imbalance_qty = {}

-- Size: Total Imbalance Qty
nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_imbalance_qty.size = 4

-- Parse: Total Imbalance Qty
nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_imbalance_qty.parse = TvbRange.le_uint

-- Display: Total Imbalance Qty
nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_imbalance_qty.display = function(value)
  return "Total Imbalance Qty: "..value
end

-- Dissect: Total Imbalance Qty
nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_imbalance_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_imbalance_qty.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_imbalance_qty.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_imbalance_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.total_imbalance_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Refresh Pkts: The total number of refresh packets you should expect in the update

nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_refresh_pkts = {}

-- Size: Total Refresh Pkts
nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_refresh_pkts.size = 2

-- Parse: Total Refresh Pkts
nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_refresh_pkts.parse = TvbRange.le_uint

-- Display: Total Refresh Pkts
nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_refresh_pkts.display = function(value)
  return "Total Refresh Pkts: "..value
end

-- Dissect: Total Refresh Pkts
nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_refresh_pkts.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_refresh_pkts.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_refresh_pkts.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_refresh_pkts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.total_refresh_pkts, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Volume: The exchange cumulative volume for the stock throughout the day.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_volume = {}

-- Size: Total Volume
nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_volume.size = 4

-- Parse: Total Volume
nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_volume.parse = TvbRange.le_uint

-- Display: Total Volume
nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_volume.display = function(value)
  return "Total Volume: "..value
end

-- Dissect: Total Volume
nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_volume.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_volume.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.total_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Id: Unique ID assigned by the matching engine to this execution. Used by any subsequent
-- Trade Cancel message to identify this execution.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_id = {}

-- Size: Trade Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_id.size = 4

-- Parse: Trade Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_id.parse = TvbRange.le_uint

-- Display: Trade Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_id.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_id.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unit Of Trade: This field specifies the security Unit of Trade in shares. Valid values are 1, 10,
-- 50 and 100

nyse_nyseequities_integratedfeed_xdp_v2_3_a.unit_of_trade = {}

-- Size: Unit Of Trade
nyse_nyseequities_integratedfeed_xdp_v2_3_a.unit_of_trade.size = 2

-- Parse: Unit Of Trade
nyse_nyseequities_integratedfeed_xdp_v2_3_a.unit_of_trade.parse = TvbRange.le_uint

-- Display: Unit Of Trade
nyse_nyseequities_integratedfeed_xdp_v2_3_a.unit_of_trade.display = function(value)
  return "Unit Of Trade: "..value
end

-- Dissect: Unit Of Trade
nyse_nyseequities_integratedfeed_xdp_v2_3_a.unit_of_trade.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.unit_of_trade.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.unit_of_trade.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.unit_of_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.unit_of_trade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unpaired Qty: During the Closing Auction, the number of unpaired shares priced at or better than
-- the Reference Price

nyse_nyseequities_integratedfeed_xdp_v2_3_a.unpaired_qty = {}

-- Size: Unpaired Qty
nyse_nyseequities_integratedfeed_xdp_v2_3_a.unpaired_qty.size = 4

-- Parse: Unpaired Qty
nyse_nyseequities_integratedfeed_xdp_v2_3_a.unpaired_qty.parse = TvbRange.le_uint

-- Display: Unpaired Qty
nyse_nyseequities_integratedfeed_xdp_v2_3_a.unpaired_qty.display = function(value)
  return "Unpaired Qty: "..value
end

-- Dissect: Unpaired Qty
nyse_nyseequities_integratedfeed_xdp_v2_3_a.unpaired_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.unpaired_qty.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.unpaired_qty.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.unpaired_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.unpaired_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unpaired Side: The side of the Unpaired Qty

nyse_nyseequities_integratedfeed_xdp_v2_3_a.unpaired_side = {}

-- Size: Unpaired Side
nyse_nyseequities_integratedfeed_xdp_v2_3_a.unpaired_side.size = 1

-- Display: Unpaired Side
nyse_nyseequities_integratedfeed_xdp_v2_3_a.unpaired_side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Unpaired Side: No Value"
  end

  if value == " " then
    return "Unpaired Side: Not Applicable (<whitespace>)"
  end
  if value == "B" then
    return "Unpaired Side: Buy Side (B)"
  end
  if value == "S" then
    return "Unpaired Side: Sell Side (S)"
  end

  return "Unpaired Side: Unknown("..value..")"
end

-- Dissect: Unpaired Side
nyse_nyseequities_integratedfeed_xdp_v2_3_a.unpaired_side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.unpaired_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.unpaired_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.unpaired_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Upper Collar: If the IndicativeMatchPrice is not strictly between the UpperCollar and the
-- LowerCollar, special auction rules apply. See Rule 7.35P for details.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.upper_collar = {}

-- Size: Upper Collar
nyse_nyseequities_integratedfeed_xdp_v2_3_a.upper_collar.size = 4

-- Parse: Upper Collar
nyse_nyseequities_integratedfeed_xdp_v2_3_a.upper_collar.parse = TvbRange.le_uint

-- Display: Upper Collar
nyse_nyseequities_integratedfeed_xdp_v2_3_a.upper_collar.display = function(value)
  return "Upper Collar: "..value
end

-- Dissect: Upper Collar
nyse_nyseequities_integratedfeed_xdp_v2_3_a.upper_collar.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.upper_collar.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.upper_collar.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.upper_collar.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.upper_collar, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume: The order quantity in shares

nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume = {}

-- Size: Volume
nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.size = 4

-- Parse: Volume
nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.parse = TvbRange.le_uint

-- Display: Volume
nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.size
  local range = buffer(offset, length)
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.parse(range)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Interest Clearing Price Calculate

nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_interest_clearing_price_calculate = {}

-- Display: Auction Interest Clearing Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_interest_clearing_price_calculate.display = function(value)
  return "Auction Interest Clearing Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Auction Interest Clearing Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_interest_clearing_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_interest_clearing_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_interest_clearing_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.auction_interest_clearing_price_calculate, range, value, display)
  local mantissa_display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_interest_clearing_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.auction_interest_clearing_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Auction Interest Clearing Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_interest_clearing_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_integratedfeed_xdp_v2_3_a.format_decimals then
    local record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_interest_clearing_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_interest_clearing_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Continuous Book Clearing Price Calculate

nyse_nyseequities_integratedfeed_xdp_v2_3_a.continuous_book_clearing_price_calculate = {}

-- Display: Continuous Book Clearing Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.continuous_book_clearing_price_calculate.display = function(value)
  return "Continuous Book Clearing Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Continuous Book Clearing Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.continuous_book_clearing_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.continuous_book_clearing_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.continuous_book_clearing_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.continuous_book_clearing_price_calculate, range, value, display)
  local mantissa_display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.continuous_book_clearing_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.continuous_book_clearing_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Continuous Book Clearing Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.continuous_book_clearing_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_integratedfeed_xdp_v2_3_a.format_decimals then
    local record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nyseequities_integratedfeed_xdp_v2_3_a.continuous_book_clearing_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.continuous_book_clearing_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- High Price Calculate

nyse_nyseequities_integratedfeed_xdp_v2_3_a.high_price_calculate = {}

-- Display: High Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.high_price_calculate.display = function(value)
  return "High Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: High Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.high_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.high_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.high_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.high_price_calculate, range, value, display)
  local mantissa_display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.high_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.high_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: High Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.high_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_integratedfeed_xdp_v2_3_a.format_decimals then
    local record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nyseequities_integratedfeed_xdp_v2_3_a.high_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.high_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Indicative Match Price Calculate

nyse_nyseequities_integratedfeed_xdp_v2_3_a.indicative_match_price_calculate = {}

-- Display: Indicative Match Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.indicative_match_price_calculate.display = function(value)
  return "Indicative Match Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Indicative Match Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.indicative_match_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.indicative_match_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.indicative_match_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.indicative_match_price_calculate, range, value, display)
  local mantissa_display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.indicative_match_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.indicative_match_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Indicative Match Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.indicative_match_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_integratedfeed_xdp_v2_3_a.format_decimals then
    local record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nyseequities_integratedfeed_xdp_v2_3_a.indicative_match_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.indicative_match_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Low Price Calculate

nyse_nyseequities_integratedfeed_xdp_v2_3_a.low_price_calculate = {}

-- Display: Low Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.low_price_calculate.display = function(value)
  return "Low Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Low Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.low_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.low_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.low_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.low_price_calculate, range, value, display)
  local mantissa_display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.low_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.low_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Low Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.low_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_integratedfeed_xdp_v2_3_a.format_decimals then
    local record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nyseequities_integratedfeed_xdp_v2_3_a.low_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.low_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Prev Close Price Calculate

nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_price_calculate = {}

-- Display: Prev Close Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_price_calculate.display = function(value)
  return "Prev Close Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Prev Close Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_price_calculate.composite = function(buffer, offset, stored_price_scale_code, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ stored_price_scale_code)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.prev_close_price_calculate, range, value, display)
  local mantissa_display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.prev_close_price, range, mantissa, mantissa_display)

  local stored_price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(stored_price_scale_code))
  tree.set_generated(stored_price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Prev Close Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_integratedfeed_xdp_v2_3_a.format_decimals then
    local stored_price_scale_code = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_scale_code.current

    if stored_price_scale_code ~= nil then
      return nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_price_calculate.composite(buffer, offset, stored_price_scale_code, packet, parent)
    end
  end

  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Price Calculate

nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_calculate = {}

-- Display: Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_calculate.display = function(value)
  return "Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price_calculate, range, value, display)
  local mantissa_display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price.display(mantissa)

  tree.add(field_tree, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_integratedfeed_xdp_v2_3_a.format_decimals then
    local record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Price 1 Calculate

nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_1_calculate = {}

-- Display: Price 1 Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_1_calculate.display = function(value)
  return "Price 1 Calculate: " .. string.format("%.15g", value)
end

-- Composite: Price 1 Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_1_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_1.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_1_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price_1_calculate, range, value, display)
  local mantissa_display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_1.display(mantissa)

  tree.add(field_tree, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price_1, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Price 1 Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_1_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_integratedfeed_xdp_v2_3_a.format_decimals then
    local record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_1_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_1.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Price 2 Calculate

nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_2_calculate = {}

-- Display: Price 2 Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_2_calculate.display = function(value)
  return "Price 2 Calculate: " .. string.format("%.15g", value)
end

-- Composite: Price 2 Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_2_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_2.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_2_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price_2_calculate, range, value, display)
  local mantissa_display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_2.display(mantissa)

  tree.add(field_tree, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.price_2, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Price 2 Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_2_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_integratedfeed_xdp_v2_3_a.format_decimals then
    local record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_2_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_2.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Reference Price Calculate

nyse_nyseequities_integratedfeed_xdp_v2_3_a.reference_price_calculate = {}

-- Display: Reference Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.reference_price_calculate.display = function(value)
  return "Reference Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Reference Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.reference_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.reference_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.reference_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.reference_price_calculate, range, value, display)
  local mantissa_display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.reference_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.reference_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Reference Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.reference_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_integratedfeed_xdp_v2_3_a.format_decimals then
    local record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nyseequities_integratedfeed_xdp_v2_3_a.reference_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.reference_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Timestamp

nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp = {}

-- Translate: Timestamp
nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.translate = function(source_time_ns, stored_source_time)
  return UInt64.new(stored_source_time) * 1000000000 + source_time_ns
end

-- Display: Timestamp
nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.display = function(source_time_ns, stored_source_time)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_source_time + math.floor(source_time_ns / 1000000000)
  local fraction = source_time_ns % 1000000000

  local format = nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.composite = function(buffer, offset, stored_source_time, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.size
  local range = buffer(offset, length)
  local source_time_ns = range:le_uint()
  local value = nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.translate(source_time_ns, stored_source_time)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.display(source_time_ns, stored_source_time, packet)
  parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.timestamp, range, value, display)

  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.generated(stored_source_time, range, packet, parent)

  display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.display(source_time_ns)
  tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.source_time_ns, range, source_time_ns, display)

  return offset + length, value
end

-- Dissect: Timestamp
nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp_format ~= 0 then
    local stored_source_time = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.current

    if stored_source_time ~= nil then
      return nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.composite(buffer, offset, stored_source_time, packet, parent)
    end
  end

  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Ssr Filing Price Calculate

nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_filing_price_calculate = {}

-- Display: Ssr Filing Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_filing_price_calculate.display = function(value)
  return "Ssr Filing Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Ssr Filing Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_filing_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_filing_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_filing_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.ssr_filing_price_calculate, range, value, display)
  local mantissa_display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_filing_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.ssr_filing_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Ssr Filing Price Calculate
nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_filing_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nyseequities_integratedfeed_xdp_v2_3_a.format_decimals then
    local record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_filing_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_filing_price.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Nyse NyseEquities IntegratedFeed Xdp 2.3.a
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Stock Summary Message: On a separate channel from the main feed, the Stock Summary channel, a
-- Stock Summary message per symbol is sent every 60 seconds. The message is sent regardless of
-- whether there has been a change to the symbol in the last 60 seconds or not.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.stock_summary_message = {}

-- Size: Stock Summary Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.stock_summary_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.high_price.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.low_price.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.open.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.close.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_volume.size

-- Display: Stock Summary Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.stock_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Summary Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.stock_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.lookup(buffer, index, packet, parent)

  -- High Price: Binary
  index, high_price = nyse_nyseequities_integratedfeed_xdp_v2_3_a.high_price_calculate.dissect(buffer, index, packet, parent)

  -- Low Price: Binary
  index, low_price = nyse_nyseequities_integratedfeed_xdp_v2_3_a.low_price_calculate.dissect(buffer, index, packet, parent)

  -- Open: Binary
  index, open = nyse_nyseequities_integratedfeed_xdp_v2_3_a.open.dissect(buffer, index, packet, parent)

  -- Close: Binary
  index, close = nyse_nyseequities_integratedfeed_xdp_v2_3_a.close.dissect(buffer, index, packet, parent)

  -- Total Volume: Binary
  index, total_volume = nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Summary Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.stock_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.stock_summary_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.stock_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.stock_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.stock_summary_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Add Order Refresh Message: The Add Order Refresh message can be sent in either of two contexts:
-- 1) If a client sends a Refresh Request to the Request Controller, an Add Order Refresh message is
-- sent over the Refresh channels as part of the refresh response for every order currently sitting
-- on the book. 2) If NYSE Operations refreshes a symbol, a Symbol Clear message is published,
-- followed by a full refresh. The refresh includes an Add Order Refresh message for every order
-- currently sitting on the book of the symbol.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.add_order_refresh_message = {}

-- Size: Add Order Refresh Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.add_order_refresh_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.price.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.side.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.firm_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_parity_splits.size

-- Display: Add Order Refresh Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.add_order_refresh_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Refresh Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.add_order_refresh_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_nyseequities_integratedfeed_xdp_v2_3_a.side.dissect(buffer, index, packet, parent)

  -- Firm Id: ASCII
  index, firm_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.firm_id.dissect(buffer, index, packet, parent)

  -- Num Parity Splits: Binary
  index, num_parity_splits = nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_parity_splits.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Refresh Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.add_order_refresh_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.add_order_refresh_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.add_order_refresh_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.add_order_refresh_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.add_order_refresh_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Imbalance Message: Imbalance messages are sent periodically during auctions to update price and
-- volume information. If there is no change to the calculated fields, no message will be generated.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.imbalance_message = {}

-- Size: Imbalance Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.imbalance_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.reference_price.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.paired_qty.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_imbalance_qty.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_imbalance_qty.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_time.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_type.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.imbalance_side.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.continuous_book_clearing_price.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_interest_clearing_price.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_filing_price.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.indicative_match_price.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.upper_collar.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.lower_collar.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_status.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.freeze_status.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_extensions.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.unpaired_qty.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.unpaired_side.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.significant_imbalance.size

-- Display: Imbalance Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.imbalance_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Imbalance Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.imbalance_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Reference Price: Binary
  index, reference_price = nyse_nyseequities_integratedfeed_xdp_v2_3_a.reference_price_calculate.dissect(buffer, index, packet, parent)

  -- Paired Qty: Binary
  index, paired_qty = nyse_nyseequities_integratedfeed_xdp_v2_3_a.paired_qty.dissect(buffer, index, packet, parent)

  -- Total Imbalance Qty: Binary
  index, total_imbalance_qty = nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_imbalance_qty.dissect(buffer, index, packet, parent)

  -- Market Imbalance Qty: Binary
  index, market_imbalance_qty = nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_imbalance_qty.dissect(buffer, index, packet, parent)

  -- Auction Time: Binary
  index, auction_time = nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_time.dissect(buffer, index, packet, parent)

  -- Auction Type: ASCII
  index, auction_type = nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_type.dissect(buffer, index, packet, parent)

  -- Imbalance Side: ASCII
  index, imbalance_side = nyse_nyseequities_integratedfeed_xdp_v2_3_a.imbalance_side.dissect(buffer, index, packet, parent)

  -- Continuous Book Clearing Price: Binary
  index, continuous_book_clearing_price = nyse_nyseequities_integratedfeed_xdp_v2_3_a.continuous_book_clearing_price_calculate.dissect(buffer, index, packet, parent)

  -- Auction Interest Clearing Price: Binary
  index, auction_interest_clearing_price = nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_interest_clearing_price_calculate.dissect(buffer, index, packet, parent)

  -- Ssr Filing Price: Binary
  index, ssr_filing_price = nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_filing_price_calculate.dissect(buffer, index, packet, parent)

  -- Indicative Match Price: Binary
  index, indicative_match_price = nyse_nyseequities_integratedfeed_xdp_v2_3_a.indicative_match_price_calculate.dissect(buffer, index, packet, parent)

  -- Upper Collar: Binary
  index, upper_collar = nyse_nyseequities_integratedfeed_xdp_v2_3_a.upper_collar.dissect(buffer, index, packet, parent)

  -- Lower Collar: Binary
  index, lower_collar = nyse_nyseequities_integratedfeed_xdp_v2_3_a.lower_collar.dissect(buffer, index, packet, parent)

  -- Auction Status: Binary
  index, auction_status = nyse_nyseequities_integratedfeed_xdp_v2_3_a.auction_status.dissect(buffer, index, packet, parent)

  -- Freeze Status: Binary
  index, freeze_status = nyse_nyseequities_integratedfeed_xdp_v2_3_a.freeze_status.dissect(buffer, index, packet, parent)

  -- Num Extensions: Binary
  index, num_extensions = nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_extensions.dissect(buffer, index, packet, parent)

  -- Unpaired Qty: Binary
  index, unpaired_qty = nyse_nyseequities_integratedfeed_xdp_v2_3_a.unpaired_qty.dissect(buffer, index, packet, parent)

  -- Unpaired Side: ASCII
  index, unpaired_side = nyse_nyseequities_integratedfeed_xdp_v2_3_a.unpaired_side.dissect(buffer, index, packet, parent)

  -- Significant Imbalance: ASCII
  index, significant_imbalance = nyse_nyseequities_integratedfeed_xdp_v2_3_a.significant_imbalance.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Imbalance Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.imbalance_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.imbalance_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.imbalance_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.imbalance_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.imbalance_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cross Correction Message: In the event that an earlier Cross Trade has been reported in error, a
-- Cross Correction message is sent.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_correction_message = {}

-- Size: Cross Correction Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_correction_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.size

-- Display: Cross Correction Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cross Correction Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Cross Id: Binary
  index, cross_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_id.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cross Correction Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.cross_correction_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_correction_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cross Trade Message: A Cross Trade message is published on completion of a crossing auction, and
-- shows the bulk volume that traded in the auction. The Reason Code field indicates the auction
-- type. Additionally, a non-printable Order Execution or Trade message will be published for each
-- order that traded.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_trade_message = {}

-- Size: Cross Trade Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_trade_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.price.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_type.size

-- Display: Cross Trade Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cross Trade Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Cross Id: Binary
  index, cross_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.dissect(buffer, index, packet, parent)

  -- Cross Type: ASCII
  index, cross_type = nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cross Trade Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.cross_trade_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retail Price Improvement Message: Published when RPI interest (hidden retail price improvement
-- interest) is added or removed between the best bid and best offer price. When all RPI interest
-- for this security is removed from the book, An RPI message with RPIIndicator = ' ' (space
-- character) is published.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.retail_price_improvement_message = {}

-- Size: Retail Price Improvement Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.retail_price_improvement_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.rpi_indicator.size

-- Display: Retail Price Improvement Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.retail_price_improvement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retail Price Improvement Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.retail_price_improvement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Rpi Indicator: ASCII
  index, rpi_indicator = nyse_nyseequities_integratedfeed_xdp_v2_3_a.rpi_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retail Price Improvement Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.retail_price_improvement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.retail_price_improvement_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.retail_price_improvement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.retail_price_improvement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.retail_price_improvement_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Cancel Message: In the event that an earlier trade has been reported in error, a Trade
-- Cancel message is sent. This occurs whether the initial report was an Order Execution or a
-- Non-Displayed Trade message.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_cancel_message = {}

-- Size: Trade Cancel Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_cancel_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_id.size

-- Display: Trade Cancel Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.trade_cancel_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Non Displayed Trade Message: An Non Displayed Trade message is sent as a result of a match
-- between two non-displayed orders.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.non_displayed_trade_message = {}

-- Size: Non Displayed Trade Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.non_displayed_trade_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.price.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.printable_flag.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.db_exec_id.size

-- Display: Non Displayed Trade Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.non_displayed_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Non Displayed Trade Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.non_displayed_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.dissect(buffer, index, packet, parent)

  -- Printable Flag: Binary
  index, printable_flag = nyse_nyseequities_integratedfeed_xdp_v2_3_a.printable_flag.dissect(buffer, index, packet, parent)

  -- Db Exec Id: Binary
  index, db_exec_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.db_exec_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Non Displayed Trade Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.non_displayed_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.non_displayed_trade_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.non_displayed_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.non_displayed_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.non_displayed_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Execution Message: An Order Execution message is sent when an order is partially or fully
-- executed.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_execution_message = {}

-- Size: Order Execution Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_execution_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.price.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.printable_flag.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_parity_splits.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.db_exec_id.size

-- Display: Order Execution Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_execution_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Execution Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_execution_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_id.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.dissect(buffer, index, packet, parent)

  -- Printable Flag: Binary
  index, printable_flag = nyse_nyseequities_integratedfeed_xdp_v2_3_a.printable_flag.dissect(buffer, index, packet, parent)

  -- Num Parity Splits: Binary
  index, num_parity_splits = nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_parity_splits.dissect(buffer, index, packet, parent)

  -- Db Exec Id: Binary
  index, db_exec_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.db_exec_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Execution Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_execution_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.order_execution_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_execution_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_execution_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_execution_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Delete Order Message: A Delete Order message is published when an order is taken off of the book
-- for any reason except for full execution, in which case an Order Execution message is sent.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.delete_order_message = {}

-- Size: Delete Order Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.delete_order_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_parity_splits.size

-- Display: Delete Order Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.delete_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.delete_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_id.dissect(buffer, index, packet, parent)

  -- Num Parity Splits: Binary
  index, num_parity_splits = nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_parity_splits.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Order Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.delete_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.delete_order_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.delete_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.delete_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.delete_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replace Order Message: A Replace Order message is published when a cancel/replace order is
-- received and executed. The sitting order is replaced with a new one containing the same symbol,
-- side and attribution, a new Order ID, and the price and size specified. The sitting order must be
-- removed from the book and replaced with the new order.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.replace_order_message = {}

-- Size: Replace Order Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.replace_order_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_order_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.price.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_price_parity_splits.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_price_parity_splits.size

-- Display: Replace Order Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.replace_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replace Order Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.replace_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_id.dissect(buffer, index, packet, parent)

  -- New Order Id: Binary
  index, new_order_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_order_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.dissect(buffer, index, packet, parent)

  -- Prev Price Parity Splits: Binary
  index, prev_price_parity_splits = nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_price_parity_splits.dissect(buffer, index, packet, parent)

  -- New Price Parity Splits: Binary
  index, new_price_parity_splits = nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_price_parity_splits.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replace Order Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.replace_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.replace_order_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.replace_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.replace_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.replace_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Modify Order Message: A Modify Order message is sent when the price or volume of an order is
-- changed due to an event other than a cancel-replace, or full or partial execution. The content of
-- the price and volume fields represent the new values after modification.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.modify_order_message = {}

-- Size: Modify Order Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.modify_order_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.price.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.position_change.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_price_parity_splits.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_price_parity_splits.size

-- Display: Modify Order Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.modify_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.modify_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.dissect(buffer, index, packet, parent)

  -- Position Change: Binary
  index, position_change = nyse_nyseequities_integratedfeed_xdp_v2_3_a.position_change.dissect(buffer, index, packet, parent)

  -- Prev Price Parity Splits: Binary
  index, prev_price_parity_splits = nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_price_parity_splits.dissect(buffer, index, packet, parent)

  -- New Price Parity Splits: Binary
  index, new_price_parity_splits = nyse_nyseequities_integratedfeed_xdp_v2_3_a.new_price_parity_splits.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.modify_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.modify_order_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.modify_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.modify_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.modify_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Add Order Message: An Add Order message is published when a new visible order has been received
-- and added to the book. The Order ID is assigned by the matching engine and is good for today
-- only. It is unique across all markets, except that for NYSE Tape A symbols, it is only unique per
-- matching engine instance.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.add_order_message = {}

-- Size: Add Order Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.add_order_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.price.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.side.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.firm_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_parity_splits.size

-- Display: Add Order Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_id.dissect(buffer, index, packet, parent)

  -- Price: Binary
  index, price = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_calculate.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_nyseequities_integratedfeed_xdp_v2_3_a.volume.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_nyseequities_integratedfeed_xdp_v2_3_a.side.dissect(buffer, index, packet, parent)

  -- Firm Id: ASCII
  index, firm_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.firm_id.dissect(buffer, index, packet, parent)

  -- Num Parity Splits: Binary
  index, num_parity_splits = nyse_nyseequities_integratedfeed_xdp_v2_3_a.num_parity_splits.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.add_order_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Full Refresh Header: Sequence number fields that only the full Refresh Header carries.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.full_refresh_header = {}

-- Size: Full Refresh Header
nyse_nyseequities_integratedfeed_xdp_v2_3_a.full_refresh_header.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.last_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.last_symbol_seq_num.size

-- Display: Full Refresh Header
nyse_nyseequities_integratedfeed_xdp_v2_3_a.full_refresh_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Full Refresh Header
nyse_nyseequities_integratedfeed_xdp_v2_3_a.full_refresh_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Seq Num: Binary
  index, last_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.last_seq_num.dissect(buffer, index, packet, parent)

  -- Last Symbol Seq Num: Binary
  index, last_symbol_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.last_symbol_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Full Refresh Header
nyse_nyseequities_integratedfeed_xdp_v2_3_a.full_refresh_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.full_refresh_header, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.full_refresh_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.full_refresh_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.full_refresh_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Header Message: The first message in each packet of refresh messages published over the
-- Refresh multicast channels is of this type.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.refresh_header_message = {}

-- Calculate size of: Refresh Header Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.refresh_header_message.size = function(buffer, offset)
  local index = 0

  index = index + nyse_nyseequities_integratedfeed_xdp_v2_3_a.current_refresh_pkt.size

  index = index + nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_refresh_pkts.size

  local current_refresh_pkt = buffer(offset + 0, 2):le_uint()

  if current_refresh_pkt == 1 then
    index = index + nyse_nyseequities_integratedfeed_xdp_v2_3_a.full_refresh_header.size

  end

  return index
end

-- Display: Refresh Header Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.refresh_header_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Header Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.refresh_header_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Current Refresh Pkt: Binary
  index, current_refresh_pkt = nyse_nyseequities_integratedfeed_xdp_v2_3_a.current_refresh_pkt.dissect(buffer, index, packet, parent)

  -- Total Refresh Pkts: Binary
  index, total_refresh_pkts = nyse_nyseequities_integratedfeed_xdp_v2_3_a.total_refresh_pkts.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Full Refresh Header
  local full_refresh_header = nil

  local full_refresh_header_exists = current_refresh_pkt == 1

  if full_refresh_header_exists then
    index, full_refresh_header = nyse_nyseequities_integratedfeed_xdp_v2_3_a.full_refresh_header.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Refresh Header Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.refresh_header_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.refresh_header_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.refresh_header_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.refresh_header_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.refresh_header_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Security Status Message: This message informs clients of changes in the status of a specific
-- security, such as Trading Halts, Short Sale Restriction state changes, etc.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_status_message = {}

-- Size: Security Status Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_status_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_status.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.halt_condition.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_4.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_1.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_2.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_triggering_exchange_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_triggering_volume.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.time.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_state.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_state.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.session_state.size

-- Display: Security Status Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Security Status: ASCII
  index, security_status = nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_status.dissect(buffer, index, packet, parent)

  -- Halt Condition: ASCII
  index, halt_condition = nyse_nyseequities_integratedfeed_xdp_v2_3_a.halt_condition.dissect(buffer, index, packet, parent)

  -- Reserved 4: reserved
  if show.padding then
    index, reserved_4 = nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_4.size
  end

  -- Price 1: Binary
  index, price_1 = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_1_calculate.dissect(buffer, index, packet, parent)

  -- Price 2: Binary
  index, price_2 = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_2_calculate.dissect(buffer, index, packet, parent)

  -- Ssr Triggering Exchange Id: ASCII
  index, ssr_triggering_exchange_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_triggering_exchange_id.dissect(buffer, index, packet, parent)

  -- Ssr Triggering Volume: Binary
  index, ssr_triggering_volume = nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_triggering_volume.dissect(buffer, index, packet, parent)

  -- Time: Binary
  index, time = nyse_nyseequities_integratedfeed_xdp_v2_3_a.time.dissect(buffer, index, packet, parent)

  -- Ssr State: ASCII
  index, ssr_state = nyse_nyseequities_integratedfeed_xdp_v2_3_a.ssr_state.dissect(buffer, index, packet, parent)

  -- Market State: ASCII
  index, market_state = nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_state.dissect(buffer, index, packet, parent)

  -- Session State: ASCII
  index, session_state = nyse_nyseequities_integratedfeed_xdp_v2_3_a.session_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.security_status_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Clear Message: In case of a failure and recovery of a Matching Engine or an XDP Publisher,
-- the publisher may send a full state refresh for every symbol affected. This kind of unrequested
-- refresh is preceded by a Symbol Clear message. The client should react to receipt of a Symbol
-- Clear message by clearing all state information for the specified symbol in anticipation of
-- receiving a full state refresh.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_clear_message = {}

-- Size: Symbol Clear Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_clear_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.next_source_seq_num.size

-- Display: Symbol Clear Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Clear Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Next Source Seq Num: Binary
  index, next_source_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.next_source_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Clear Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.symbol_clear_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_clear_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message Unavailable Message: This message will be sent over the Retransmission multicast channels
-- to inform clients of unavailability of a range of messages (or part of a range) for which they
-- may have requested a retransmission.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_unavailable_message = {}

-- Size: Message Unavailable Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_unavailable_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.begin_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.end_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.product_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.channel_id.size

-- Display: Message Unavailable Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_unavailable_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Unavailable Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_unavailable_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq Num: Binary
  index, begin_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary
  index, end_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.end_seq_num.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Unavailable Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_unavailable_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.message_unavailable_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_unavailable_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_unavailable_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_unavailable_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Request Message: Clients who have experienced a failure and need a refresh of the state
-- of one or all symbols in a specific channel should send a Retransmission Request message via TCP
-- to the Request Controller. A Request Response message will be sent over the TCP connection back
-- to the client, and if the request was valid, the requested message(s) will be published over the
-- relevant Refresh multicast channel.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.refresh_request_message = {}

-- Size: Refresh Request Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.refresh_request_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.product_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.channel_id.size

-- Display: Refresh Request Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.refresh_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Request Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.refresh_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Refresh Request Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.refresh_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.refresh_request_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.refresh_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.refresh_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.refresh_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Index Mapping Request Message: This message is sent by clients via TCP/IP requesting the
-- Symbol Index Mapping messages for one or all symbols in a specified channel.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_request_message = {}

-- Size: Symbol Index Mapping Request Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_request_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.product_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.channel_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmit_method.size

-- Display: Symbol Index Mapping Request Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Index Mapping Request Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.channel_id.dissect(buffer, index, packet, parent)

  -- Retransmit Method: Binary
  index, retransmit_method = nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmit_method.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Index Mapping Request Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.symbol_index_mapping_request_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Heartbeat Response Message: Clients who remain connected to the Retransmission Server intraday
-- must respond to a Heartbeat with a Heartbeat Response message within 5 seconds. If no timely
-- client response is received, the connection will be closed.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.heartbeat_response_message = {}

-- Size: Heartbeat Response Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.heartbeat_response_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_id.size

-- Display: Heartbeat Response Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.heartbeat_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Response Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.heartbeat_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Id: ASCII
  index, source_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Response Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.heartbeat_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.heartbeat_response_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.heartbeat_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.heartbeat_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.heartbeat_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Request Response Message: This message will be sent immediately via TCP/IP in response to the
-- client’s request for retransmission, refresh or Symbol Mapping messages.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.request_response_message = {}

-- Size: Request Response Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.request_response_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.request_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.begin_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.end_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.product_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.channel_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.status.size

-- Display: Request Response Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.request_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request Response Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.request_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Seq Num: Binary
  index, request_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.request_seq_num.dissect(buffer, index, packet, parent)

  -- Begin Seq Num: Binary
  index, begin_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary
  index, end_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.end_seq_num.dissect(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.channel_id.dissect(buffer, index, packet, parent)

  -- Status: ASCII
  index, status = nyse_nyseequities_integratedfeed_xdp_v2_3_a.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Request Response Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.request_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.request_response_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.request_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.request_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.request_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retransmission Request Message: Clients who have experienced a sequence number gap and need a
-- retransmission of the missed messages should send a Retransmission Request message via TCP to the
-- Request Controller. A Request Response message will be sent over the TCP connection back to the
-- client, and if the request was valid, the requested message(s) will be re-published over the
-- relevant Retransmission multicast channel.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmission_request_message = {}

-- Size: Retransmission Request Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmission_request_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.begin_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.end_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.product_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.channel_id.size

-- Display: Retransmission Request Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmission_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmission_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq Num: Binary
  index, begin_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary
  index, end_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.end_seq_num.dissect(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmission_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.retransmission_request_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmission_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmission_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmission_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Index Mapping Message: This message is published over the real-time data channels at
-- system startup or in the context of a refresh sequence after a Matching Engine or XDP Publisher
-- failover. It provides referential data for a single specified symbol.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message = {}

-- Size: Symbol Index Mapping Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_1.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.system_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.exchange_code.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_scale_code.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_type.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.lot_size.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_price.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_volume.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_resolution.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.round_lot.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.mpv.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.unit_of_trade.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_2.size

-- Display: Symbol Index Mapping Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Index Mapping Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary
  index, symbol_index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index.dissect(buffer, index, packet, parent)

  -- Symbol: ASCII
  index, symbol = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: reserved
  if show.padding then
    index, reserved_1 = nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_1.size
  end

  -- Market Id: Binary
  index, market_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.market_id.dissect(buffer, index, packet, parent)

  -- System Id: Binary
  index, system_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.system_id.dissect(buffer, index, packet, parent)

  -- Exchange Code: ASCII
  index, exchange_code = nyse_nyseequities_integratedfeed_xdp_v2_3_a.exchange_code.dissect(buffer, index, packet, parent)

  -- Price Scale Code: Binary
  index, price_scale_code = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_scale_code.dissect(buffer, index, packet, parent)

  -- Store Price Scale Code Value
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_scale_code.current = price_scale_code

  if not packet.visited then
    nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.current.price_scale_code.last = price_scale_code
  end

  -- Security Type: ASCII
  index, security_type = nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_type.dissect(buffer, index, packet, parent)

  -- Lot Size: Binary
  index, lot_size = nyse_nyseequities_integratedfeed_xdp_v2_3_a.lot_size.dissect(buffer, index, packet, parent)

  -- Prev Close Price: Binary
  index, prev_close_price = nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_price_calculate.dissect(buffer, index, packet, parent)

  -- Prev Close Volume: Binary
  index, prev_close_volume = nyse_nyseequities_integratedfeed_xdp_v2_3_a.prev_close_volume.dissect(buffer, index, packet, parent)

  -- Price Resolution: Binary
  index, price_resolution = nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_resolution.dissect(buffer, index, packet, parent)

  -- Round Lot: ASCII
  index, round_lot = nyse_nyseequities_integratedfeed_xdp_v2_3_a.round_lot.dissect(buffer, index, packet, parent)

  -- Mpv: Binary
  index, mpv = nyse_nyseequities_integratedfeed_xdp_v2_3_a.mpv.dissect(buffer, index, packet, parent)

  -- Unit Of Trade: Binary
  index, unit_of_trade = nyse_nyseequities_integratedfeed_xdp_v2_3_a.unit_of_trade.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nyseequities_integratedfeed_xdp_v2_3_a.reserved_2.size
  end

  -- Cache Symbol Index Mapping Message record by symbol_index
  if show.records and not packet.visited then
    nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.current.symbol_index_mapping_message[symbol_index] = {
      record_frame = packet.number,
      record_previous = nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.current.symbol_index_mapping_message[symbol_index],
      symbol_index = symbol_index,
      symbol = symbol,
      price_scale_code = price_scale_code,
    }
  end

  return index
end

-- Dissect: Symbol Index Mapping Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.symbol_index_mapping_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Source Time Reference Message: This message is sent at the start of every second during periods
-- of active data publication.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_reference_message = {}

-- Size: Source Time Reference Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_reference_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.size

-- Display: Source Time Reference Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_reference_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Source Time Reference Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_reference_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Id: Binary
  index, id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.id.dissect(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Source Time: Binary
  index, source_time = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.current.source_time.last = source_time
  end

  return index
end

-- Dissect: Source Time Reference Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_reference_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.source_time_reference_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_reference_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_reference_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_reference_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequence Number Reset Message: This message is sent to reset the Message Sequence Number at start
-- of day, or in response to failures.

nyse_nyseequities_integratedfeed_xdp_v2_3_a.sequence_number_reset_message = {}

-- Size: Sequence Number Reset Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.sequence_number_reset_message.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_ns.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.product_id.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.channel_id.size

-- Display: Sequence Number Reset Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.sequence_number_reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Number Reset Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.sequence_number_reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.current = source_time

  if not packet.visited then
    nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_nyseequities_integratedfeed_xdp_v2_3_a.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Number Reset Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.sequence_number_reset_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.sequence_number_reset_message, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.sequence_number_reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.sequence_number_reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.sequence_number_reset_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

nyse_nyseequities_integratedfeed_xdp_v2_3_a.payload = {}

-- Dispatch: Payload
nyse_nyseequities_integratedfeed_xdp_v2_3_a.payload.dispatch = {
  [1] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.sequence_number_reset_message.dissect,
  [2] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time_reference_message.dissect,
  [3] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_message.dissect,
  [10] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.retransmission_request_message.dissect,
  [11] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.request_response_message.dissect,
  [12] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.heartbeat_response_message.dissect,
  [13] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_index_mapping_request_message.dissect,
  [15] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.refresh_request_message.dissect,
  [31] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_unavailable_message.dissect,
  [32] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.symbol_clear_message.dissect,
  [34] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.security_status_message.dissect,
  [35] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.refresh_header_message.dissect,
  [100] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.add_order_message.dissect,
  [101] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.modify_order_message.dissect,
  [104] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.replace_order_message.dissect,
  [102] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.delete_order_message.dissect,
  [103] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.order_execution_message.dissect,
  [110] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.non_displayed_trade_message.dissect,
  [112] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.trade_cancel_message.dissect,
  [114] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.retail_price_improvement_message.dissect,
  [111] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_trade_message.dissect,
  [113] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.cross_correction_message.dissect,
  [105] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.imbalance_message.dissect,
  [106] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.add_order_refresh_message.dissect,
  [223] = nyse_nyseequities_integratedfeed_xdp_v2_3_a.stock_summary_message.dissect,
}

-- Dissect: Payload
nyse_nyseequities_integratedfeed_xdp_v2_3_a.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nyse_nyseequities_integratedfeed_xdp_v2_3_a.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header

nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_header = {}

-- Size: Message Header
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_header.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_size.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_type.size

-- Display: Message Header
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: 2 Byte Unsigned Fixed Width Integer
  index, message_size = nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_size.dissect(buffer, index, packet, parent)

  -- Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 25 values
  index, message_type = nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.message_header, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message

nyse_nyseequities_integratedfeed_xdp_v2_3_a.message = {}

-- Display: Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 2, 2):le_uint()

  -- Payload: Runtime Type with 25 branches
  index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nyse_nyseequities_integratedfeed_xdp_v2_3_a.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(nyse_nyseequities_integratedfeed_xdp_v2_3_a.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nyse_nyseequities_integratedfeed_xdp_v2_3_a.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Send Time: The time when this packet was published to the multicast channel

nyse_nyseequities_integratedfeed_xdp_v2_3_a.send_time = {}

-- Size: Send Time
nyse_nyseequities_integratedfeed_xdp_v2_3_a.send_time.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.seconds.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.nanoseconds.size

-- Display: Send Time
nyse_nyseequities_integratedfeed_xdp_v2_3_a.send_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Send Time
nyse_nyseequities_integratedfeed_xdp_v2_3_a.send_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: 4 Byte Unsigned Fixed Width Integer
  index, seconds = nyse_nyseequities_integratedfeed_xdp_v2_3_a.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: 4 Byte Unsigned Fixed Width Integer
  index, nanoseconds = nyse_nyseequities_integratedfeed_xdp_v2_3_a.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local send_time = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, send_time
end

-- Dissect: Send Time
nyse_nyseequities_integratedfeed_xdp_v2_3_a.send_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):le_uint()
    local nanoseconds = buffer(offset + 4, 4):le_uint()
    local length = nyse_nyseequities_integratedfeed_xdp_v2_3_a.send_time.size
    -- The preference picks the field declared in its time base
    local field = omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.send_time_utc
    if nyse_nyseequities_integratedfeed_xdp_v2_3_a.timestamp_format == 2 then field = omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.send_time end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.send_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.send_time.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet Header

nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet_header = {}

-- Size: Packet Header
nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet_header.size =
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet_size.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.delivery_flag.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_count.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.sequence_number.size + 
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.send_time.size

-- Display: Packet Header
nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Size: 2 Byte Unsigned Fixed Width Integer
  index, packet_size = nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet_size.dissect(buffer, index, packet, parent)

  -- Delivery Flag: 1 Byte Unsigned Fixed Width Integer Enum with 11 values
  index, delivery_flag = nyse_nyseequities_integratedfeed_xdp_v2_3_a.delivery_flag.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = nyse_nyseequities_integratedfeed_xdp_v2_3_a.message_count.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = nyse_nyseequities_integratedfeed_xdp_v2_3_a.sequence_number.dissect(buffer, index, packet, parent)

  -- Send Time: Struct of 2 fields
  index, send_time = nyse_nyseequities_integratedfeed_xdp_v2_3_a.send_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.fields.packet_header, buffer(offset, 0))
    local index = nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Xdp Udp Packet

nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet = {}

-- Verify required size of Udp packet
nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet.requiredsize = function(buffer)
  return buffer:len() >= nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet_header.size
end

-- Dissect Packet
nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.data(packet)
  if not packet.visited then
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.price_scale_code.frames[packet.number] = data.price_scale_code.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
  end
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_scale_code.current = data.price_scale_code.frames[packet.number]
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.current = data.source_time.frames[packet.number]
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload and message_index < message_count do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.experts.undecoded, "Message Size runs past the end of the payload")
      break
    end

    -- Dependency element: Message Size
    local message_size = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_size < 4 then
      parent:add_proto_expert_info(omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.experts.message_size_too_small, "Message of "..message_size.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = nyse_nyseequities_integratedfeed_xdp_v2_3_a.message.dissect(buffer, index, packet, parent, message_size, message_index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Bytes the count leaves are no entry it states
  if message_index >= message_count and index < end_of_payload then
    parent:add_proto_expert_info(omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.experts.uncounted, "Bytes remain past the "..message_count.." Message the count states")
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.init()
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.source_time.current = nil
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.price_scale_code.current = nil
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.current = nil
  nyse_nyseequities_integratedfeed_xdp_v2_3_a.conversation.flows = {}
end

-- Dissector for Nyse NyseEquities IntegratedFeed Xdp 2.3.a
function omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a, buffer(), omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.description, "("..buffer:len().." Bytes)")
  return nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet.fingerprint = function(buffer)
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

  -- Symbol Clear Message
  if message_type == 32 then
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

  -- Modify Order Message
  if message_type == 101 then
    return true
  end

  -- Replace Order Message
  if message_type == 104 then
    return true
  end

  -- Delete Order Message
  if message_type == 102 then
    return true
  end

  -- Order Execution Message
  if message_type == 103 then
    return true
  end

  -- Non Displayed Trade Message
  if message_type == 110 then
    return true
  end

  -- Trade Cancel Message
  if message_type == 112 then
    return true
  end

  -- Retail Price Improvement Message
  if message_type == 114 then
    return true
  end

  -- Cross Trade Message
  if message_type == 111 then
    return true
  end

  -- Cross Correction Message
  if message_type == 113 then
    return true
  end

  -- Imbalance Message
  if message_type == 105 then
    return true
  end

  -- Add Order Refresh Message
  if message_type == 106 then
    return true
  end

  -- Stock Summary Message
  if message_type == 223 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nyse NyseEquities IntegratedFeed Xdp 2.3.a (Udp)
local function omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not nyse_nyseequities_integratedfeed_xdp_v2_3_a.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a
  omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nyse NyseEquities IntegratedFeed Xdp 2.3.a
omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a:register_heuristic("udp", omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a_udp_heuristic)

-- Register Nyse NyseEquities IntegratedFeed Xdp 2.3.a for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nyse_nyseequities_integratedfeed_xdp_v2_3_a)
