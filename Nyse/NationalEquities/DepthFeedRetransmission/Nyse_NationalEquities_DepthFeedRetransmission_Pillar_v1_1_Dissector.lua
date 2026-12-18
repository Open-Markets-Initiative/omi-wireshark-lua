-----------------------------------------------------------------------
-- Nyse NationalEquities DepthFeedRetransmission Pillar v1.1 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: New York Stock Exchange
--   Version: 1.1
--   Since: 1.0
--   Publication: Thursday, July 25, 2024
--   Model: Nyse.NationalEquities.DepthFeedRetransmission.Pillar.v1.1
--   Specification: NYSE_Pillar_Depth_Client_Specification.pdf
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

-- Nyse NationalEquities DepthFeedRetransmission Pillar 1.1 Protocol
local omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1 = Proto("Omi.Nyse.NationalEquities.DepthFeedRetransmission.Pillar.v1.1", "Nyse NationalEquities DepthFeedRetransmission Pillar 1.1")

-- Protocol table
local nyse_nationalequities_depthfeedretransmission_pillar_v1_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nyse NationalEquities DepthFeedRetransmission Pillar 1.1 Fields
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.auction_interest_clearing_price = ProtoField.new("Auction Interest Clearing Price", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.auctioninterestclearingprice", ftypes.INT32, nil, nil, nil, "For non-NYSE markets, the price at which all eligible auction-only interest would trade, subject to auction collars.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.auction_status = ProtoField.new("Auction Status", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.auctionstatus", ftypes.UINT8, nil, nil, nil, "Indicates whether the auction will run")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.auction_time = ProtoField.new("Auction Time", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.auctiontime", ftypes.UINT16, nil, nil, nil, "Projected Auction Time (hhmm)")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.auction_type = ProtoField.new("Auction Type", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.auctiontype", ftypes.STRING, nil, nil, nil, "Auction type indicator")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.begin_seq_num = ProtoField.new("Begin Seq Num", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.beginseqnum", ftypes.UINT32, nil, nil, nil, "The beginning sequence number of the unavailable range of messages.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.channel_id = ProtoField.new("Channel Id", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.channelid", ftypes.UINT8, nil, nil, nil, "The ID of the multicast channel over which the packet was sent.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.continuous_book_clearing_price = ProtoField.new("Continuous Book Clearing Price", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.continuousbookclearingprice", ftypes.INT32, nil, nil, nil, "For non-NYSE markets, the price at which all interest on the book can trade, including auction and imbalance offset interest, and disregarding auction collars.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.delivery_flag = ProtoField.new("Delivery Flag", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.deliveryflag", ftypes.UINT8, nil, nil, nil, "A flag that indicates whether this is an original, retransmitted, or ‘replayed’ message")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.end_seq_num = ProtoField.new("End Seq Num", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.endseqnum", ftypes.UINT32, nil, nil, nil, "The ending sequence number of the unavailable range of messages.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.exchange_code = ProtoField.new("Exchange Code", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.exchangecode", ftypes.STRING, nil, nil, nil, "For listed equity markets, the market where this symbol is listed.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.freeze_status = ProtoField.new("Freeze Status", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.freezestatus", ftypes.UINT8, nil, nil, nil, "Freeze status is the Imbalance Freeze status.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.halt_condition = ProtoField.new("Halt Condition", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.haltcondition", ftypes.STRING, nil, nil, nil, "The halt or other condition associated with the security status change.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.imbalance_side = ProtoField.new("Imbalance Side", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.imbalanceside", ftypes.STRING, nil, nil, nil, "The side of the TotalImbalanceQty")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.indicative_match_price = ProtoField.new("Indicative Match Price", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.indicativematchprice", ftypes.INT32, nil, nil, nil, "For non-NYSE markets, the price at which the highest number of shares would trade, subject to auction collars.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.lot_size = ProtoField.new("Lot Size", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.lotsize", ftypes.UINT16, nil, nil, nil, "Round lot size in shares.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.lower_collar = ProtoField.new("Lower Collar", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.lowercollar", ftypes.INT32, nil, nil, nil, "If the IndicativeMatchPrice is not strictly between the UpperCollar and the LowerCollar, special auction rules apply.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.market_id = ProtoField.new("Market Id", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.marketid", ftypes.UINT16, nil, nil, nil, "The ID of the Originating Market.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.market_imbalance_qty = ProtoField.new("Market Imbalance Qty", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.marketimbalanceqty", ftypes.UINT32, nil, nil, nil, "The total market order imbalance quantity at the Indicative Match Price.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.market_state = ProtoField.new("Market State", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.marketstate", ftypes.STRING, nil, nil, nil, "The current Market State, which this msg updates if the Security Status field contains a Market State Code.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.message_size = ProtoField.new("Message Size", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.messagesize", ftypes.UINT16, nil, nil, nil, "The size of this message in bytes")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.message_type = ProtoField.new("Message Type", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.messagetype", ftypes.UINT16, nil, nil, nil, "The type of this message")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.mpv = ProtoField.new("Mpv", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.mpv", ftypes.UINT16, nil, nil, nil, "The minimum increment for a trade price, in 100ths of a cent. Typically 1, or $0.0001, but for some Tick Pilot stocks, can be 500, or $0.05.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.nanoseconds = ProtoField.new("Nanoseconds", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.nanoseconds", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the Send Time")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.next_source_seq_num = ProtoField.new("Next Source Seq Num", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.nextsourceseqnum", ftypes.UINT32, nil, nil, nil, "The sequence number in the next message for this symbol.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.num_extensions = ProtoField.new("Num Extensions", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.numextensions", ftypes.UINT8, nil, nil, nil, "Number of times the halt period has been extended")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.number_msgs = ProtoField.new("Number Msgs", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.numbermsgs", ftypes.UINT8, nil, nil, nil, "The number of messages in this packet")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.number_of_orders = ProtoField.new("Number Of Orders", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.numberoforders", ftypes.UINT16, nil, nil, nil, "Number of orders at a price point for the specified exchange")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.paired_qty = ProtoField.new("Paired Qty", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.pairedqty", ftypes.UINT32, nil, nil, nil, "For non-NYSE markets, the number of shares paired off at the Indicative Match Price; for NYSE, at the Reference Price.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.participant = ProtoField.new("Participant", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.participant", ftypes.STRING, nil, nil, nil, "Exchange-specific information at a price point, repeating Participants times")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.participants = ProtoField.new("Participants", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.participants", ftypes.UINT8, nil, nil, nil, "Indicates the number of times the following fields will be repeated for a given price/side grouping: Market ID, Number of Orders, Volume")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.pkt_size = ProtoField.new("Pkt Size", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.pktsize", ftypes.UINT16, nil, nil, nil, "The size of the packet in bytes, including this 16 byte packet header")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.prev_close_price = ProtoField.new("Prev Close Price", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.prevcloseprice", ftypes.INT32, nil, nil, nil, "The previous day's closing price for this security.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.prev_close_volume = ProtoField.new("Prev Close Volume", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.prevclosevolume", ftypes.UINT32, nil, nil, nil, "The previous day's closing volume for the security.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price = ProtoField.new("Price", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.price", ftypes.INT32, nil, nil, nil, "The order price. Use with the Price Scale from the symbol-mapping index.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_1 = ProtoField.new("Price 1", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.price1", ftypes.INT32, nil, nil, nil, "Default value is 0. If securityStatus = A and this security is listed on this exchange, then this field is the SSR Triggering Trade Price. If securityStatus = G or I, then this field is the Indication Low Price.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_2 = ProtoField.new("Price 2", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.price2", ftypes.INT32, nil, nil, nil, "Default value is 0. If securityStatus = G or I, then this field is the Indication High Price.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_point = ProtoField.new("Price Point", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.pricepoint", ftypes.STRING, nil, nil, nil, "Price point group repeating UpdateCount times")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_resolution = ProtoField.new("Price Resolution", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.priceresolution", ftypes.UINT8, nil, nil, nil, "Minimum price increment: 0 - All Penny, 1 - Penny/Nickel, 5 - Nickel/Dime.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_scale_code = ProtoField.new("Price Scale Code", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.pricescalecode", ftypes.UINT8, nil, nil, nil, "Specifies placement of the decimal point in price fields for this security.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.product_id = ProtoField.new("Product Id", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.productid", ftypes.UINT8, nil, nil, nil, "The unique ID for this NYSE feed listed in the feed's client specification.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.reference_price = ProtoField.new("Reference Price", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.referenceprice", ftypes.INT32, nil, nil, nil, "The Reference Price is the notional likely price of the auction trade.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.reserved_1 = ProtoField.new("Reserved 1", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.reserved1", ftypes.BYTES, nil, nil, nil, "This field is reserved for future use.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.reserved_2 = ProtoField.new("Reserved 2", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved for future use. Disregard any content.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.round_lot = ProtoField.new("Round Lot", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.roundlot", ftypes.STRING, nil, nil, nil, "Round Lots Accepted: Y - Yes, N - No.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.seconds_utc = ProtoField.new("Seconds", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds since Jan 1, 1970 00:00:00 UTC")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.seconds = ProtoField.new("Seconds", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds since Jan 1, 1970 00:00:00 UTC")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.security_status = ProtoField.new("Security Status", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.securitystatus", ftypes.STRING, nil, nil, nil, "The new status that this security is transitioning to.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.security_type = ProtoField.new("Security Type", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.securitytype", ftypes.STRING, nil, nil, nil, "Type of Security used by Pillar-powered markets.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.send_time_utc = ProtoField.new("Send Time", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this packet was published to the multicast channel")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.send_time = ProtoField.new("Send Time", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this packet was published to the multicast channel")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.seq_num = ProtoField.new("Seq Num", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.seqnum", ftypes.UINT32, nil, nil, nil, "The message sequence number of the first message in this packet")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.session_state = ProtoField.new("Session State", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.sessionstate", ftypes.STRING, nil, nil, nil, "Unused. Defaulted to 0x00.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.side = ProtoField.new("Side", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.side", ftypes.STRING, nil, nil, nil, "The side of the book (Buy/Sell).")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.significant_imbalance = ProtoField.new("Significant Imbalance", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.significantimbalance", ftypes.STRING, nil, nil, nil, "Indicates whether the current Imbalance is significant.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.source_time_utc = ProtoField.new("Source Time", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.sourcetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this msg was generated in the order book, in secs since 1/1/1970 00:00:00 UTC")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.source_time = ProtoField.new("Source Time", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.sourcetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this msg was generated in the order book, in secs since 1/1/1970 00:00:00 UTC")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.source_time_ns = ProtoField.new("Source Time Ns", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.sourcetimens", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the Source Time")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.ssr_filing_price = ProtoField.new("Ssr Filing Price", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.ssrfilingprice", ftypes.INT32, nil, nil, nil, "For NYSE non-Regulatory imbalances, if a Sell Short Restriction is in effect, the price at which Sell Short interest will be filed.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.ssr_state = ProtoField.new("Ssr State", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.ssrstate", ftypes.STRING, nil, nil, nil, "The current SSR state, which this msg updates if the Security Status field contains an SSR Code.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.ssr_triggering_exchange_id = ProtoField.new("Ssr Triggering Exchange Id", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.ssrtriggeringexchangeid", ftypes.STRING, nil, nil, nil, "This field is only populated when securityStatus = A and this security is listed on this exchange. Otherwise it is defaulted to 0x20.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.ssr_triggering_volume = ProtoField.new("Ssr Triggering Volume", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.ssrtriggeringvolume", ftypes.UINT32, nil, nil, nil, "Default value is 0. This field is only populated when securityStatus = A and this security is listed on this exchange.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.symbol = ProtoField.new("Symbol", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.symbol", ftypes.STRING, nil, nil, nil, "Null-terminated ASCII symbol in NYSE Symbology.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.symbol_index = ProtoField.new("Symbol Index", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.symbolindex", ftypes.UINT32, nil, nil, nil, "The ID of the symbol in the Symbol Index msg")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.symbol_seq_num = ProtoField.new("Symbol Seq Num", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.symbolseqnum", ftypes.UINT32, nil, nil, nil, "The sequence number of this message in the set of all messages for this symbol")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.system_id = ProtoField.new("System Id", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.systemid", ftypes.UINT8, nil, nil, nil, "ID of the Originating matching engine server.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.time = ProtoField.new("Time", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.time", ftypes.UINT32, nil, nil, nil, "Default value is 0. Format: HHMMSSmmm (mmm = milliseconds). If securityStatus = A and this security is listed on this exchange, then this field is the SSR Trigger Time.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.total_imbalance_qty = ProtoField.new("Total Imbalance Qty", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.totalimbalanceqty", ftypes.UINT32, nil, nil, nil, "For non-NYSE markets, the total imbalance quantity at the Indicative Match Price; for NYSE, at the Reference Price.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.unit_of_trade = ProtoField.new("Unit Of Trade", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.unitoftrade", ftypes.UINT16, nil, nil, nil, "This field specifies the security Unit of Trade in shares. Valid values are 1, 10, 50 and 100.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.unpaired_qty = ProtoField.new("Unpaired Qty", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.unpairedqty", ftypes.UINT32, nil, nil, nil, "For NYSE only, during the Closing Auction, the number of unpaired shares priced at or better than the Reference Price.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.unpaired_side = ProtoField.new("Unpaired Side", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.unpairedside", ftypes.STRING, nil, nil, nil, "For NYSE only, the side of the Unpaired Qty")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.update_count = ProtoField.new("Update Count", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.updatecount", ftypes.UINT8, nil, nil, nil, "Indicates the number of times the following group fields will be repeated in the message: Price, Side, Participants")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.upper_collar = ProtoField.new("Upper Collar", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.uppercollar", ftypes.INT32, nil, nil, nil, "If the IndicativeMatchPrice is not strictly between the UpperCollar and the LowerCollar, special auction rules apply.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.volume = ProtoField.new("Volume", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.volume", ftypes.UINT32, nil, nil, nil, "Total interest quantity in shares at a price point for the specified exchange")

-- Nyse NationalEquities DepthFeedRetransmission Pillar 1.1 Framing
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.message = ProtoField.new("Message", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.message", ftypes.STRING, nil, nil, nil, "Pillar message")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.message_header = ProtoField.new("Message Header", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.messageheader", ftypes.STRING, nil, nil, nil, "Pillar message header")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.packet = ProtoField.new("Packet", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.packet", ftypes.STRING, nil, nil, nil, "Pillar common client udp packet")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.packet_header = ProtoField.new("Packet Header", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.packetheader", ftypes.STRING, nil, nil, nil, "Pillar common client udp packet header")

-- Nyse NationalEquities DepthFeedRetransmission 1.1 Application Messages
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.delta_message = ProtoField.new("Delta Message", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.deltamessage", ftypes.STRING, nil, nil, nil, "The Delta Message is published each time there is a change to the aggregate limit-order book quantity across the ten best price points on the buy and/or sell side for NYSE Group.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.imbalance_message = ProtoField.new("Imbalance Message", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.imbalancemessage", ftypes.STRING, nil, nil, nil, "Imbalance messages are published once a second during auctions to update price and volume information.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.message_unavailable_message = ProtoField.new("Message Unavailable Message", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.messageunavailablemessage", ftypes.STRING, nil, nil, nil, "This message will be sent over the Retransmission multicast channels to inform clients of unavailability of a range of messages (or part of a range) for which they may have requested a retransmission.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.security_status_message = ProtoField.new("Security Status Message", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.securitystatusmessage", ftypes.STRING, nil, nil, nil, "This message informs clients of changes in the status of a specific security, such as Trading Halts, Short Sale Restriction state changes, etc.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.sequence_number_reset_message = ProtoField.new("Sequence Number Reset Message", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.sequencenumberresetmessage", ftypes.STRING, nil, nil, nil, "This message is sent to reset the Message Sequence Number at start of day, or in response to failures.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.symbol_clear_message = ProtoField.new("Symbol Clear Message", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.symbolclearmessage", ftypes.STRING, nil, nil, nil, "In case of a failure and recovery of a Matching Engine or an Pillar Publisher, the publisher may send a full state refresh for every symbol affected. This unrequested refresh is preceded by a Symbol Clear message. The client should react to receipt of a Symbol Clear message by clearing all state information for the specified symbol in anticipation of receiving a full state refresh.")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.symbol_index_mapping_message = ProtoField.new("Symbol Index Mapping Message", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.symbolindexmappingmessage", ftypes.STRING, nil, nil, nil, "This message is published over the real-time data channels at system startup or in the context of a refresh sequence after a Matching Engine or Pillar Publisher failover. It provides referential data for a single specified symbol.")

-- Nyse NationalEquities DepthFeedRetransmission 1.1 Session Messages
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.heartbeat = ProtoField.new("Heartbeat", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.heartbeat", ftypes.BYTES, nil, nil, nil, "Pillar heartbeat, a packet header with no messages behind it")

-- Nyse NationalEquities DepthFeedRetransmission Pillar 1.1 Generated Fields
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.message_index = ProtoField.new("Message Index", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.messageindex", ftypes.UINT16)
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.participant_index = ProtoField.new("Participant Index", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.participantindex", ftypes.UINT16)
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_point_index = ProtoField.new("Price Point Index", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.pricepointindex", ftypes.UINT16)
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.messagesequencenumber", ftypes.UINT64)
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.timestamp = ProtoField.new("Timestamp", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.timestamp", ftypes.UINT64)
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.auction_interest_clearing_price_calculate = ProtoField.new("Auction Interest Clearing Price Calculate", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.auctioninterestclearingpricecalculate", ftypes.DOUBLE)
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.continuous_book_clearing_price_calculate = ProtoField.new("Continuous Book Clearing Price Calculate", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.continuousbookclearingpricecalculate", ftypes.DOUBLE)
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.indicative_match_price_calculate = ProtoField.new("Indicative Match Price Calculate", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.indicativematchpricecalculate", ftypes.DOUBLE)
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.lower_collar_calculate = ProtoField.new("Lower Collar Calculate", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.lowercollarcalculate", ftypes.DOUBLE)
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.prev_close_price_calculate = ProtoField.new("Prev Close Price Calculate", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.prevclosepricecalculate", ftypes.DOUBLE)
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_calculate = ProtoField.new("Price Calculate", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.pricecalculate", ftypes.DOUBLE)
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_1_calculate = ProtoField.new("Price 1 Calculate", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.price1calculate", ftypes.DOUBLE)
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_2_calculate = ProtoField.new("Price 2 Calculate", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.price2calculate", ftypes.DOUBLE)
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.reference_price_calculate = ProtoField.new("Reference Price Calculate", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.referencepricecalculate", ftypes.DOUBLE)
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.ssr_filing_price_calculate = ProtoField.new("SSR Filing Price Calculate", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.ssrfilingpricecalculate", ftypes.DOUBLE)
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.upper_collar_calculate = ProtoField.new("Upper Collar Calculate", "nyse.nationalequities.depthfeedretransmission.pillar.v1.1.uppercollarcalculate", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Nyse NationalEquities DepthFeedRetransmission Pillar 1.1 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp_format = 3

-- Prev Close Price Calculate format (true = decimal-scaled, false = raw mantissa)
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.format_decimals = true


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nyse NationalEquities DepthFeedRetransmission Pillar 1.1 Element Dissection Options
show.records = true
show.application_messages = true
show.structs = true
show.headers = true
show.repeating_groups = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Nyse NationalEquities DepthFeedRetransmission Pillar 1.1 Show Options
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.resolve_records = Pref.bool("Symbol Index Mapping Message", show.records, "Cache records and resolve cross-packet lookups")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs_changed()

  -- Check if preferences have changed
  if show.records ~= omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.resolve_records then
    show.records = omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.resolve_records
  end
  if show.application_messages ~= omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_application_messages then
    show.application_messages = omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_application_messages
  end
  if show.headers ~= omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_headers then
    show.headers = omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_headers
  end
  if show.padding ~= omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_padding then
    show.padding = omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_padding
  end
  if show.repeating_groups ~= omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_repeating_groups then
    show.repeating_groups = omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_repeating_groups
  end
  if show.structs ~= omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_structs then
    show.structs = omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_structs
  end
  if show.indexes ~= omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_indexes then
    show.indexes = omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_indexes
  end
  if show.sequences ~= omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_sequences then
    show.sequences = omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.show_sequences
  end
  if nyse_nationalequities_depthfeedretransmission_pillar_v1_1.format_decimals ~= omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.format_decimals then
    nyse_nationalequities_depthfeedretransmission_pillar_v1_1.format_decimals = omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.format_decimals
  end
  if nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp_format ~= omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.timestamp_format then
    nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp_format = omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prefs.timestamp_format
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
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation = {}
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation.data = function(packet)
  local key = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation.key(packet)
  local data = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation.flows[key]
  if data == nil then
    data = { source_time = { last = nil, frames = {} }, price_scale_code = { last = nil, frames = {} }, symbol_index_mapping_message = {} }
    nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation.current = nil


-----------------------------------------------------------------------
-- Nyse NationalEquities DepthFeedRetransmission Pillar 1.1 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Auction Interest Clearing Price: For non-NYSE markets, the price at which all eligible
-- auction-only interest would trade, subject to auction collars.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_interest_clearing_price = {}

-- Size: Auction Interest Clearing Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_interest_clearing_price.size = 4

-- Parse: Auction Interest Clearing Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_interest_clearing_price.parse = TvbRange.le_int

-- Display: Auction Interest Clearing Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_interest_clearing_price.display = function(value)
  return "Auction Interest Clearing Price: "..value
end

-- Dissect: Auction Interest Clearing Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_interest_clearing_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_interest_clearing_price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_interest_clearing_price.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_interest_clearing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.auction_interest_clearing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Status: Indicates whether the auction will run

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_status = {}

-- Size: Auction Status
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_status.size = 1

-- Parse: Auction Status
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_status.parse = TvbRange.uint

-- Display: Auction Status
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_status.labels = {
  [0] = "Auction Status: Will Run As Always For Open And Close (0)",
  [1] = "Auction Status: Will Run Interest Exists Inside Or At The Collars Or Is Fully Paired Off (1)",
  [2] = "Auction Status: Will Not Run Because There Is An Imbalance Through The Collars (2)",
  [3] = "Auction Status: Will Not Run Will Transition To The Closing Auction Instead (3)",
}

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_status.display = function(value)
  return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_status.labels[value] or "Auction Status: Unknown("..value..")"
end

-- Dissect: Auction Status
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_status.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_status.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.auction_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Time: Projected Auction Time (hhmm)

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_time = {}

-- Size: Auction Time
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_time.size = 2

-- Parse: Auction Time
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_time.parse = TvbRange.le_uint

-- Display: Auction Time
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_time.display = function(value)
  local hour = math.floor(value / 100)
  local minute = value % 100

  return string.format("Auction Time: %02d:%02d", hour, minute)
end

-- Dissect: Auction Time
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_time.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_time.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.auction_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Type: Auction type indicator

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_type = {}

-- Size: Auction Type
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_type.size = 1

-- Display: Auction Type
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_type.display = function(value)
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
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.auction_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Begin Seq Num: The beginning sequence number of the unavailable range of messages.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.begin_seq_num = {}

-- Size: Begin Seq Num
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.begin_seq_num.size = 4

-- Parse: Begin Seq Num
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.begin_seq_num.parse = TvbRange.le_uint

-- Display: Begin Seq Num
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.begin_seq_num.display = function(value)
  return "Begin Seq Num: "..value
end

-- Dissect: Begin Seq Num
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.begin_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.begin_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.begin_seq_num.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.begin_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.begin_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Channel Id: The ID of the multicast channel over which the packet was sent.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.channel_id = {}

-- Size: Channel Id
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.channel_id.size = 1

-- Parse: Channel Id
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.channel_id.parse = TvbRange.uint

-- Display: Channel Id
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.channel_id.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.channel_id.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.channel_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Continuous Book Clearing Price: For non-NYSE markets, the price at which all interest on the book
-- can trade, including auction and imbalance offset interest, and disregarding auction collars.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.continuous_book_clearing_price = {}

-- Size: Continuous Book Clearing Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.continuous_book_clearing_price.size = 4

-- Parse: Continuous Book Clearing Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.continuous_book_clearing_price.parse = TvbRange.le_int

-- Display: Continuous Book Clearing Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.continuous_book_clearing_price.display = function(value)
  return "Continuous Book Clearing Price: "..value
end

-- Dissect: Continuous Book Clearing Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.continuous_book_clearing_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.continuous_book_clearing_price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.continuous_book_clearing_price.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.continuous_book_clearing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.continuous_book_clearing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delivery Flag: A flag that indicates whether this is an original, retransmitted, or ‘replayed’
-- message

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delivery_flag = {}

-- Size: Delivery Flag
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delivery_flag.size = 1

-- Parse: Delivery Flag
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delivery_flag.parse = TvbRange.uint

-- Display: Delivery Flag
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delivery_flag.labels = {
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

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delivery_flag.display = function(value)
  return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delivery_flag.labels[value] or "Delivery Flag: Unknown("..value..")"
end

-- Dissect: Delivery Flag
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delivery_flag.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delivery_flag.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delivery_flag.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delivery_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.delivery_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Seq Num: The ending sequence number of the unavailable range of messages.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.end_seq_num = {}

-- Size: End Seq Num
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.end_seq_num.size = 4

-- Parse: End Seq Num
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.end_seq_num.parse = TvbRange.le_uint

-- Display: End Seq Num
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.end_seq_num.display = function(value)
  return "End Seq Num: "..value
end

-- Dissect: End Seq Num
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.end_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.end_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.end_seq_num.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.end_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.end_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exchange Code: For listed equity markets, the market where this symbol is listed.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.exchange_code = {}

-- Size: Exchange Code
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.exchange_code.size = 1

-- Display: Exchange Code
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.exchange_code.display = function(value)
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
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.exchange_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.exchange_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.exchange_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.exchange_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Freeze Status: Freeze status is the Imbalance Freeze status.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.freeze_status = {}

-- Size: Freeze Status
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.freeze_status.size = 1

-- Parse: Freeze Status
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.freeze_status.parse = TvbRange.uint

-- Display: Freeze Status
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.freeze_status.labels = {
  [0] = "Freeze Status: Imbalance Freeze Not In Effect (0)",
  [1] = "Freeze Status: Imbalance Freeze Is In Effect (1)",
}

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.freeze_status.display = function(value)
  return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.freeze_status.labels[value] or "Freeze Status: Unknown("..value..")"
end

-- Dissect: Freeze Status
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.freeze_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.freeze_status.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.freeze_status.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.freeze_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.freeze_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Halt Condition: The halt or other condition associated with the security status change.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.halt_condition = {}

-- Size: Halt Condition
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.halt_condition.size = 1

-- Display: Halt Condition
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.halt_condition.display = function(value)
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
  if value == "6" then
    return "Halt Condition: Suspend (6)"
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
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.halt_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.halt_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.halt_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.halt_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Imbalance Side: The side of the TotalImbalanceQty

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.imbalance_side = {}

-- Size: Imbalance Side
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.imbalance_side.size = 1

-- Display: Imbalance Side
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.imbalance_side.display = function(value)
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
    return "Imbalance Side: No Imbalance (<whitespace>)"
  end

  return "Imbalance Side: Unknown("..value..")"
end

-- Dissect: Imbalance Side
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.imbalance_side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.imbalance_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.imbalance_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.imbalance_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Indicative Match Price: For non-NYSE markets, the price at which the highest number of shares
-- would trade, subject to auction collars.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.indicative_match_price = {}

-- Size: Indicative Match Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.indicative_match_price.size = 4

-- Parse: Indicative Match Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.indicative_match_price.parse = TvbRange.le_int

-- Display: Indicative Match Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.indicative_match_price.display = function(value)
  return "Indicative Match Price: "..value
end

-- Dissect: Indicative Match Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.indicative_match_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.indicative_match_price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.indicative_match_price.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.indicative_match_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.indicative_match_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lot Size: Round lot size in shares.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lot_size = {}

-- Size: Lot Size
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lot_size.size = 2

-- Parse: Lot Size
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lot_size.parse = TvbRange.le_uint

-- Display: Lot Size
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lot_size.display = function(value)
  return "Lot Size: "..value
end

-- Dissect: Lot Size
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lot_size.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lot_size.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.lot_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lower Collar: If the IndicativeMatchPrice is not strictly between the UpperCollar and the
-- LowerCollar, special auction rules apply.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lower_collar = {}

-- Size: Lower Collar
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lower_collar.size = 4

-- Parse: Lower Collar
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lower_collar.parse = TvbRange.le_int

-- Display: Lower Collar
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lower_collar.display = function(value)
  return "Lower Collar: "..value
end

-- Dissect: Lower Collar
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lower_collar.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lower_collar.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lower_collar.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lower_collar.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.lower_collar, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Id: The ID of the Originating Market.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_id = {}

-- Size: Market Id
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_id.size = 2

-- Parse: Market Id
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_id.parse = TvbRange.le_uint

-- Display: Market Id
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_id.labels = {
  [1] = "Market Id: Nyse Equities (1)",
  [3] = "Market Id: Nyse Arca Equities (3)",
  [4] = "Market Id: Nyse Arca Options (4)",
  [5] = "Market Id: Nyse Bonds (5)",
  [8] = "Market Id: Nyse American Options (8)",
  [9] = "Market Id: Nyse American Equities (9)",
  [10] = "Market Id: Nyse National Equities (10)",
  [11] = "Market Id: Nyse Texas Equities (11)",
}

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_id.display = function(value)
  return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_id.labels[value] or "Market Id: Unknown("..value..")"
end

-- Dissect: Market Id
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_id.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_id.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.market_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Imbalance Qty: The total market order imbalance quantity at the Indicative Match Price.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_imbalance_qty = {}

-- Size: Market Imbalance Qty
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_imbalance_qty.size = 4

-- Parse: Market Imbalance Qty
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_imbalance_qty.parse = TvbRange.le_uint

-- Display: Market Imbalance Qty
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_imbalance_qty.display = function(value)
  return "Market Imbalance Qty: "..value
end

-- Dissect: Market Imbalance Qty
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_imbalance_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_imbalance_qty.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_imbalance_qty.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_imbalance_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.market_imbalance_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market State: The current Market State, which this msg updates if the Security Status field
-- contains a Market State Code.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_state = {}

-- Size: Market State
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_state.size = 1

-- Display: Market State
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_state.display = function(value)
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
    return "Market State: Late Session Non Nyse Only (L)"
  end
  if value == "X" then
    return "Market State: Closed (X)"
  end

  return "Market State: Unknown("..value..")"
end

-- Dissect: Market State
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_state.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_state.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.market_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Size: The size of this message in bytes

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_size = {}

-- Size: Message Size
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_size.size = 2

-- Parse: Message Size
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_size.parse = TvbRange.le_uint

-- Display: Message Size
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_size.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_size.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.message_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: The type of this message

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_type = {}

-- Size: Message Type
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_type.size = 2

-- Parse: Message Type
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_type.parse = TvbRange.le_uint

-- Display: Message Type
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_type.labels = {
  [1] = "Message Type: Sequence Number Reset Message (1)",
  [3] = "Message Type: Symbol Index Mapping Message (3)",
  [32] = "Message Type: Symbol Clear Message (32)",
  [34] = "Message Type: Security Status Message (34)",
  [31] = "Message Type: Message Unavailable Message (31)",
  [115] = "Message Type: Delta Message (115)",
  [105] = "Message Type: Imbalance Message (105)",
}

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_type.display = function(value)
  return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_type.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_type.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mpv: The minimum increment for a trade price, in 100ths of a cent. Typically 1, or $0.0001, but
-- for some Tick Pilot stocks, can be 500, or $0.05.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.mpv = {}

-- Size: Mpv
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.mpv.size = 2

-- Parse: Mpv
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.mpv.parse = TvbRange.le_uint

-- Display: Mpv
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.mpv.display = function(value)
  return "Mpv: "..value
end

-- Dissect: Mpv
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.mpv.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.mpv.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.mpv.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.mpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.mpv, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nanoseconds: The nanosecond offset from the Send Time

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.nanoseconds = {}

-- Size: Nanoseconds
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.nanoseconds.size = 4

-- Parse: Nanoseconds
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.nanoseconds.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.nanoseconds.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Next Source Seq Num: The sequence number in the next message for this symbol.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.next_source_seq_num = {}

-- Size: Next Source Seq Num
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.next_source_seq_num.size = 4

-- Parse: Next Source Seq Num
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.next_source_seq_num.parse = TvbRange.le_uint

-- Display: Next Source Seq Num
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.next_source_seq_num.display = function(value)
  return "Next Source Seq Num: "..value
end

-- Dissect: Next Source Seq Num
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.next_source_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.next_source_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.next_source_seq_num.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.next_source_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.next_source_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Num Extensions: Number of times the halt period has been extended

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.num_extensions = {}

-- Size: Num Extensions
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.num_extensions.size = 1

-- Parse: Num Extensions
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.num_extensions.parse = TvbRange.uint

-- Display: Num Extensions
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.num_extensions.display = function(value)
  return "Num Extensions: "..value
end

-- Dissect: Num Extensions
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.num_extensions.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.num_extensions.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.num_extensions.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.num_extensions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.num_extensions, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Msgs: The number of messages in this packet

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.number_msgs = {}

-- Size: Number Msgs
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.number_msgs.size = 1

-- Parse: Number Msgs
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.number_msgs.parse = TvbRange.uint

-- Display: Number Msgs
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.number_msgs.display = function(value)
  return "Number Msgs: "..value
end

-- Dissect: Number Msgs
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.number_msgs.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.number_msgs.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.number_msgs.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.number_msgs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.number_msgs, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Orders: Number of orders at a price point for the specified exchange

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.number_of_orders = {}

-- Size: Number Of Orders
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.number_of_orders.size = 2

-- Parse: Number Of Orders
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.number_of_orders.parse = TvbRange.le_uint

-- Display: Number Of Orders
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.number_of_orders.display = function(value)
  return "Number Of Orders: "..value
end

-- Dissect: Number Of Orders
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.number_of_orders.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.number_of_orders.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.number_of_orders.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.number_of_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.number_of_orders, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Paired Qty: For non-NYSE markets, the number of shares paired off at the Indicative Match Price;
-- for NYSE, at the Reference Price.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.paired_qty = {}

-- Size: Paired Qty
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.paired_qty.size = 4

-- Parse: Paired Qty
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.paired_qty.parse = TvbRange.le_uint

-- Display: Paired Qty
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.paired_qty.display = function(value)
  return "Paired Qty: "..value
end

-- Dissect: Paired Qty
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.paired_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.paired_qty.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.paired_qty.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.paired_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.paired_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participants: Indicates the number of times the following fields will be repeated for a given
-- price/side grouping: Market ID, Number of Orders, Volume

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.participants = {}

-- Size: Participants
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.participants.size = 1

-- Parse: Participants
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.participants.parse = TvbRange.uint

-- Display: Participants
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.participants.display = function(value)
  return "Participants: "..value
end

-- Dissect: Participants
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.participants.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.participants.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.participants.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.participants.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.participants, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pkt Size: The size of the packet in bytes, including this 16 byte packet header

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.pkt_size = {}

-- Size: Pkt Size
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.pkt_size.size = 2

-- Parse: Pkt Size
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.pkt_size.parse = TvbRange.le_uint

-- Display: Pkt Size
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.pkt_size.display = function(value)
  return "Pkt Size: "..value
end

-- Dissect: Pkt Size
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.pkt_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.pkt_size.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.pkt_size.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.pkt_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.pkt_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Prev Close Price: The previous day's closing price for this security.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_price = {}

-- Size: Prev Close Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_price.size = 4

-- Parse: Prev Close Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_price.parse = TvbRange.le_int

-- Display: Prev Close Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_price.display = function(value)
  return "Prev Close Price: "..value
end

-- Dissect: Prev Close Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_price.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.prev_close_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Prev Close Volume: The previous day's closing volume for the security.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_volume = {}

-- Size: Prev Close Volume
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_volume.size = 4

-- Parse: Prev Close Volume
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_volume.parse = TvbRange.le_uint

-- Display: Prev Close Volume
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_volume.display = function(value)
  return "Prev Close Volume: "..value
end

-- Dissect: Prev Close Volume
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_volume.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_volume.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.prev_close_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: The order price. Use with the Price Scale from the symbol-mapping index.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price = {}

-- Size: Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price.size = 4

-- Parse: Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price.parse = TvbRange.le_int

-- Display: Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price.display = function(value)
  return "Price: "..value
end

-- Dissect: Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price 1: Default value is 0. If securityStatus = A and this security is listed on this exchange,
-- then this field is the SSR Triggering Trade Price. If securityStatus = G or I, then this field is
-- the Indication Low Price.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_1 = {}

-- Size: Price 1
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_1.size = 4

-- Parse: Price 1
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_1.parse = TvbRange.le_int

-- Display: Price 1
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_1.display = function(value)
  return "Price 1: "..value
end

-- Dissect: Price 1
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_1.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_1.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price 2: Default value is 0. If securityStatus = G or I, then this field is the Indication High
-- Price.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_2 = {}

-- Size: Price 2
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_2.size = 4

-- Parse: Price 2
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_2.parse = TvbRange.le_int

-- Display: Price 2
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_2.display = function(value)
  return "Price 2: "..value
end

-- Dissect: Price 2
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_2.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_2.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Resolution: Minimum price increment: 0 - All Penny, 1 - Penny/Nickel, 5 - Nickel/Dime.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_resolution = {}

-- Size: Price Resolution
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_resolution.size = 1

-- Parse: Price Resolution
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_resolution.parse = TvbRange.uint

-- Display: Price Resolution
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_resolution.labels = {
  [0] = "Price Resolution: All Penny (0)",
  [1] = "Price Resolution: Penny Nickel (1)",
  [5] = "Price Resolution: Nickel Dime (5)",
}

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_resolution.display = function(value)
  return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_resolution.labels[value] or "Price Resolution: Unknown("..value..")"
end

-- Dissect: Price Resolution
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_resolution.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_resolution.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_resolution.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_resolution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_resolution, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Scale Code: Specifies placement of the decimal point in price fields for this security.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_scale_code = {}

-- Size: Price Scale Code
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_scale_code.size = 1

-- Parse: Price Scale Code
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_scale_code.parse = TvbRange.uint

-- Store: Price Scale Code
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_scale_code.current = nil

-- Generated: Price Scale Code
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_scale_code.generated = function(value, range, packet, parent)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_scale_code.display(value)
  local price_scale_code = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_scale_code, range, value, display)
  tree.set_generated(price_scale_code)
end

-- Display: Price Scale Code
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_scale_code.display = function(value)
  return "Price Scale Code: "..value
end

-- Dissect: Price Scale Code
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_scale_code.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_scale_code.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_scale_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Id: The unique ID for this NYSE feed listed in the feed's client specification.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.product_id = {}

-- Size: Product Id
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.product_id.size = 1

-- Parse: Product Id
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.product_id.parse = TvbRange.uint

-- Display: Product Id
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.product_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.product_id.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.product_id.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.product_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Price: The Reference Price is the notional likely price of the auction trade.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reference_price = {}

-- Size: Reference Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reference_price.size = 4

-- Parse: Reference Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reference_price.parse = TvbRange.le_int

-- Display: Reference Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Dissect: Reference Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reference_price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reference_price.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.reference_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: This field is reserved for future use.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_1 = {}

-- Size: Reserved 1
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_1.size = 1

-- Parse: Reserved 1
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_1.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_1.parse(range):tohex(false, " ")
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 2: Reserved for future use. Disregard any content.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_2 = {}

-- Size: Reserved 2
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_2.size = 2

-- Parse: Reserved 2
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_2.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_2.parse(range):tohex(false, " ")
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Round Lot: Round Lots Accepted: Y - Yes, N - No.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.round_lot = {}

-- Size: Round Lot
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.round_lot.size = 1

-- Display: Round Lot
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.round_lot.display = function(value)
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
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.round_lot.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.round_lot.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.round_lot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.round_lot, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seconds: Seconds since Jan 1, 1970 00:00:00 UTC

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.seconds = {}

-- Size: Seconds
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.seconds.size = 4

-- Parse: Seconds
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.seconds.parse = TvbRange.le_uint

-- Dissect: Seconds
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.seconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.seconds.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.seconds
  if nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp_format == 3 then field = omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Status: The new status that this security is transitioning to.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_status = {}

-- Size: Security Status
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_status.size = 1

-- Display: Security Status
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_status.display = function(value)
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
    return "Security Status: Suspend (6)"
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
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.security_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Type: Type of Security used by Pillar-powered markets.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_type = {}

-- Size: Security Type
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_type.size = 1

-- Display: Security Type
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_type.display = function(value)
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
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.security_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seq Num: The message sequence number of the first message in this packet

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.seq_num = {}

-- Size: Seq Num
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.seq_num.size = 4

-- Parse: Seq Num
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.seq_num.parse = TvbRange.le_uint

-- Display: Seq Num
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.seq_num.display = function(value)
  return "Seq Num: "..value
end

-- Dissect: Seq Num
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.seq_num.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session State: Unused. Defaulted to 0x00.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.session_state = {}

-- Size: Session State
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.session_state.size = 1

-- Display: Session State
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.session_state.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Session State: No Value"
  end

  return "Session State: "..value
end

-- Dissect: Session State
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.session_state.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.session_state.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.session_state.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Session State: No Value"
  end

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.session_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: The side of the book (Buy/Sell).

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.side = {}

-- Size: Side
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.side.size = 1

-- Display: Side
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.side.display = function(value)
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
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Significant Imbalance: Indicates whether the current Imbalance is significant.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.significant_imbalance = {}

-- Size: Significant Imbalance
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.significant_imbalance.size = 1

-- Display: Significant Imbalance
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.significant_imbalance.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Significant Imbalance: No Value"
  end

  if value == "Y" then
    return "Significant Imbalance: The Current Imbalance Is Significant (Y)"
  end
  if value == " " then
    return "Significant Imbalance: Default Value Till A Future Implementation Date (<whitespace>)"
  end

  return "Significant Imbalance: Unknown("..value..")"
end

-- Dissect: Significant Imbalance
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.significant_imbalance.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.significant_imbalance.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.significant_imbalance.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.significant_imbalance, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Time: The time when this msg was generated in the order book, in secs since 1/1/1970
-- 00:00:00 UTC

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time = {}

-- Size: Source Time
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.size = 4

-- Parse: Source Time
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.parse = TvbRange.le_uint

-- Store: Source Time
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.current = nil

-- Generated: Source Time
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.source_time
  if nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp_format == 3 then field = omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.source_time_utc end
  local source_time = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(source_time)
end

-- Dissect: Source Time
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.source_time
  if nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp_format == 3 then field = omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.source_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Time Ns: The nanosecond offset from the Source Time

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time_ns = {}

-- Size: Source Time Ns
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time_ns.size = 4

-- Parse: Source Time Ns
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time_ns.parse = TvbRange.le_uint

-- Display: Source Time Ns
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time_ns.display = function(value)
  return "Source Time Ns: "..value
end

-- Dissect: Source Time Ns
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time_ns.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time_ns.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time_ns.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time_ns.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.source_time_ns, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ssr Filing Price: For NYSE non-Regulatory imbalances, if a Sell Short Restriction is in effect,
-- the price at which Sell Short interest will be filed.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_filing_price = {}

-- Size: Ssr Filing Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_filing_price.size = 4

-- Parse: Ssr Filing Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_filing_price.parse = TvbRange.le_int

-- Display: Ssr Filing Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_filing_price.display = function(value)
  return "Ssr Filing Price: "..value
end

-- Dissect: Ssr Filing Price
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_filing_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_filing_price.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_filing_price.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_filing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.ssr_filing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ssr State: The current SSR state, which this msg updates if the Security Status field contains an
-- SSR Code.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_state = {}

-- Size: Ssr State
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_state.size = 1

-- Display: Ssr State
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_state.display = function(value)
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
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_state.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_state.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.ssr_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ssr Triggering Exchange Id: This field is only populated when securityStatus = A and this
-- security is listed on this exchange. Otherwise it is defaulted to 0x20.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_triggering_exchange_id = {}

-- Size: Ssr Triggering Exchange Id
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_triggering_exchange_id.size = 1

-- Display: Ssr Triggering Exchange Id
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_triggering_exchange_id.display = function(value)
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
  if value == "D" then
    return "Ssr Triggering Exchange Id: Finra (D)"
  end
  if value == "G" then
    return "Ssr Triggering Exchange Id: 24X (G)"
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
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_triggering_exchange_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_triggering_exchange_id.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_triggering_exchange_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.ssr_triggering_exchange_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ssr Triggering Volume: Default value is 0. This field is only populated when securityStatus = A
-- and this security is listed on this exchange.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_triggering_volume = {}

-- Size: Ssr Triggering Volume
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_triggering_volume.size = 4

-- Parse: Ssr Triggering Volume
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_triggering_volume.parse = TvbRange.le_uint

-- Display: Ssr Triggering Volume
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_triggering_volume.display = function(value)
  return "Ssr Triggering Volume: "..value
end

-- Dissect: Ssr Triggering Volume
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_triggering_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_triggering_volume.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_triggering_volume.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_triggering_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.ssr_triggering_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: Null-terminated ASCII symbol in NYSE Symbology.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol = {}

-- Size: Symbol
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol.size = 11

-- Display: Symbol
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol.size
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

  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Index: The ID of the symbol in the Symbol Index msg

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index = {}

-- Size: Symbol Index
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.size = 4

-- Parse: Symbol Index
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.parse = TvbRange.le_uint

-- Lookup: Symbol Index
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.lookup = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.display(value, buffer, offset, packet, parent)

  if not show.records then
    nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message.current = nil
    tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.symbol_index, range, value, display)

    return offset + length, value
  end

  -- Lookup Symbol Index Mapping Message record
  local record = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation.current.symbol_index_mapping_message[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message.current = record
  if record ~= nil and record.symbol ~= nil then
    display = "Symbol Index: " .. tostring(record.symbol) .. " (" .. tostring(value) .. ")"
  end

  local field_tree = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.symbol_index, range, value, display)

  if record ~= nil then
    if record.symbol ~= nil then
      local entry_symbol = tree.add(field_tree, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.symbol, record.symbol)
      tree.set_generated(entry_symbol)
    end
    if record.price_scale_code ~= nil then
      local entry_price_scale_code = tree.add(field_tree, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_scale_code, record.price_scale_code)
      tree.set_generated(entry_price_scale_code)
    end
  end

  return offset + length, value, record
end

-- Display: Symbol Index
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.display = function(value)
  return "Symbol Index: "..value
end

-- Dissect: Symbol Index
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.symbol_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Seq Num: The sequence number of this message in the set of all messages for this symbol

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_seq_num = {}

-- Size: Symbol Seq Num
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_seq_num.size = 4

-- Parse: Symbol Seq Num
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_seq_num.parse = TvbRange.le_uint

-- Display: Symbol Seq Num
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_seq_num.display = function(value)
  return "Symbol Seq Num: "..value
end

-- Dissect: Symbol Seq Num
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_seq_num.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.symbol_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- System Id: ID of the Originating matching engine server.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.system_id = {}

-- Size: System Id
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.system_id.size = 1

-- Parse: System Id
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.system_id.parse = TvbRange.uint

-- Display: System Id
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.system_id.display = function(value)
  return "System Id: "..value
end

-- Dissect: System Id
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.system_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.system_id.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.system_id.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.system_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.system_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time: Default value is 0. Format: HHMMSSmmm (mmm = milliseconds). If securityStatus = A and this
-- security is listed on this exchange, then this field is the SSR Trigger Time.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.time = {}

-- Size: Time
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.time.size = 4

-- Parse: Time
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.time.parse = TvbRange.le_uint

-- Display: Time
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.time.display = function(value)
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
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.time.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.time.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Imbalance Qty: For non-NYSE markets, the total imbalance quantity at the Indicative Match
-- Price; for NYSE, at the Reference Price.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.total_imbalance_qty = {}

-- Size: Total Imbalance Qty
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.total_imbalance_qty.size = 4

-- Parse: Total Imbalance Qty
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.total_imbalance_qty.parse = TvbRange.le_uint

-- Display: Total Imbalance Qty
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.total_imbalance_qty.display = function(value)
  return "Total Imbalance Qty: "..value
end

-- Dissect: Total Imbalance Qty
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.total_imbalance_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.total_imbalance_qty.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.total_imbalance_qty.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.total_imbalance_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.total_imbalance_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unit Of Trade: This field specifies the security Unit of Trade in shares. Valid values are 1, 10,
-- 50 and 100.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unit_of_trade = {}

-- Size: Unit Of Trade
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unit_of_trade.size = 2

-- Parse: Unit Of Trade
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unit_of_trade.parse = TvbRange.le_uint

-- Display: Unit Of Trade
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unit_of_trade.display = function(value)
  return "Unit Of Trade: "..value
end

-- Dissect: Unit Of Trade
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unit_of_trade.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unit_of_trade.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unit_of_trade.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unit_of_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.unit_of_trade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unpaired Qty: For NYSE only, during the Closing Auction, the number of unpaired shares priced at
-- or better than the Reference Price.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unpaired_qty = {}

-- Size: Unpaired Qty
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unpaired_qty.size = 4

-- Parse: Unpaired Qty
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unpaired_qty.parse = TvbRange.le_uint

-- Display: Unpaired Qty
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unpaired_qty.display = function(value)
  return "Unpaired Qty: "..value
end

-- Dissect: Unpaired Qty
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unpaired_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unpaired_qty.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unpaired_qty.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unpaired_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.unpaired_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unpaired Side: For NYSE only, the side of the Unpaired Qty

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unpaired_side = {}

-- Size: Unpaired Side
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unpaired_side.size = 1

-- Display: Unpaired Side
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unpaired_side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Unpaired Side: No Value"
  end

  if value == "B" then
    return "Unpaired Side: Buy Side (B)"
  end
  if value == "S" then
    return "Unpaired Side: Sell Side (S)"
  end
  if value == " " then
    return "Unpaired Side: Not Applicable (<whitespace>)"
  end

  return "Unpaired Side: Unknown("..value..")"
end

-- Dissect: Unpaired Side
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unpaired_side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unpaired_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unpaired_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.unpaired_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Update Count: Indicates the number of times the following group fields will be repeated in the
-- message: Price, Side, Participants

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.update_count = {}

-- Size: Update Count
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.update_count.size = 1

-- Parse: Update Count
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.update_count.parse = TvbRange.uint

-- Display: Update Count
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.update_count.display = function(value)
  return "Update Count: "..value
end

-- Dissect: Update Count
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.update_count.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.update_count.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.update_count.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.update_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.update_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Upper Collar: If the IndicativeMatchPrice is not strictly between the UpperCollar and the
-- LowerCollar, special auction rules apply.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.upper_collar = {}

-- Size: Upper Collar
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.upper_collar.size = 4

-- Parse: Upper Collar
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.upper_collar.parse = TvbRange.le_int

-- Display: Upper Collar
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.upper_collar.display = function(value)
  return "Upper Collar: "..value
end

-- Dissect: Upper Collar
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.upper_collar.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.upper_collar.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.upper_collar.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.upper_collar.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.upper_collar, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume: Total interest quantity in shares at a price point for the specified exchange

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.volume = {}

-- Size: Volume
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.volume.size = 4

-- Parse: Volume
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.volume.parse = TvbRange.le_uint

-- Display: Volume
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.volume.size
  local range = buffer(offset, length)
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.volume.parse(range)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Interest Clearing Price Calculate

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_interest_clearing_price_calculate = {}

-- Display: Auction Interest Clearing Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_interest_clearing_price_calculate.display = function(value)
  return "Auction Interest Clearing Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Auction Interest Clearing Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_interest_clearing_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_interest_clearing_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_interest_clearing_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.auction_interest_clearing_price_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_interest_clearing_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.auction_interest_clearing_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Auction Interest Clearing Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_interest_clearing_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_depthfeedretransmission_pillar_v1_1.format_decimals then
    local record = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_interest_clearing_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_interest_clearing_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Continuous Book Clearing Price Calculate

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.continuous_book_clearing_price_calculate = {}

-- Display: Continuous Book Clearing Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.continuous_book_clearing_price_calculate.display = function(value)
  return "Continuous Book Clearing Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Continuous Book Clearing Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.continuous_book_clearing_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.continuous_book_clearing_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.continuous_book_clearing_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.continuous_book_clearing_price_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.continuous_book_clearing_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.continuous_book_clearing_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Continuous Book Clearing Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.continuous_book_clearing_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_depthfeedretransmission_pillar_v1_1.format_decimals then
    local record = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.continuous_book_clearing_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.continuous_book_clearing_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Indicative Match Price Calculate

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.indicative_match_price_calculate = {}

-- Display: Indicative Match Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.indicative_match_price_calculate.display = function(value)
  return "Indicative Match Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Indicative Match Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.indicative_match_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.indicative_match_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.indicative_match_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.indicative_match_price_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.indicative_match_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.indicative_match_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Indicative Match Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.indicative_match_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_depthfeedretransmission_pillar_v1_1.format_decimals then
    local record = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.indicative_match_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.indicative_match_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Lower Collar Calculate

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lower_collar_calculate = {}

-- Display: Lower Collar Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lower_collar_calculate.display = function(value)
  return "Lower Collar Calculate: " .. string.format("%.15g", value)
end

-- Composite: Lower Collar Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lower_collar_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lower_collar.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lower_collar_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.lower_collar_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lower_collar.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.lower_collar, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Lower Collar Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lower_collar_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_depthfeedretransmission_pillar_v1_1.format_decimals then
    local record = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lower_collar_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lower_collar.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Prev Close Price Calculate

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_price_calculate = {}

-- Display: Prev Close Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_price_calculate.display = function(value)
  return "Prev Close Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Prev Close Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_price_calculate.composite = function(buffer, offset, stored_price_scale_code, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ stored_price_scale_code)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.prev_close_price_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.prev_close_price, range, mantissa, mantissa_display)

  local stored_price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(stored_price_scale_code))
  tree.set_generated(stored_price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Prev Close Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_depthfeedretransmission_pillar_v1_1.format_decimals then
    local stored_price_scale_code = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_scale_code.current

    if stored_price_scale_code ~= nil then
      return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_price_calculate.composite(buffer, offset, stored_price_scale_code, packet, parent)
    end
  end

  return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Price Calculate

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_calculate = {}

-- Display: Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_calculate.display = function(value)
  return "Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_depthfeedretransmission_pillar_v1_1.format_decimals then
    local record = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Price 1 Calculate

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_1_calculate = {}

-- Display: Price 1 Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_1_calculate.display = function(value)
  return "Price 1 Calculate: " .. string.format("%.15g", value)
end

-- Composite: Price 1 Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_1_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_1.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_1_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_1_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_1.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_1, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Price 1 Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_1_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_depthfeedretransmission_pillar_v1_1.format_decimals then
    local record = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_1_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_1.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Price 2 Calculate

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_2_calculate = {}

-- Display: Price 2 Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_2_calculate.display = function(value)
  return "Price 2 Calculate: " .. string.format("%.15g", value)
end

-- Composite: Price 2 Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_2_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_2.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_2_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_2_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_2.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_2, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Price 2 Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_2_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_depthfeedretransmission_pillar_v1_1.format_decimals then
    local record = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_2_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_2.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Reference Price Calculate

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reference_price_calculate = {}

-- Display: Reference Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reference_price_calculate.display = function(value)
  return "Reference Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Reference Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reference_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reference_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reference_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.reference_price_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reference_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.reference_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Reference Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reference_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_depthfeedretransmission_pillar_v1_1.format_decimals then
    local record = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reference_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reference_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Timestamp

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp = {}

-- Translate: Timestamp
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp.translate = function(source_time_ns, stored_source_time)
  return UInt64.new(stored_source_time) * 1000000000 + source_time_ns
end

-- Display: Timestamp
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp.display = function(source_time_ns, stored_source_time)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_source_time + math.floor(source_time_ns / 1000000000)
  local fraction = source_time_ns % 1000000000

  local format = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp.composite = function(buffer, offset, stored_source_time, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time_ns.size
  local range = buffer(offset, length)
  local source_time_ns = range:le_uint()
  local value = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp.translate(source_time_ns, stored_source_time)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp.display(source_time_ns, stored_source_time, packet)
  parent = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.timestamp, range, value, display)

  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.generated(stored_source_time, range, packet, parent)

  display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time_ns.display(source_time_ns)
  tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.source_time_ns, range, source_time_ns, display)

  return offset + length, value
end

-- Dissect: Timestamp
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp_format ~= 0 then
    local stored_source_time = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.current

    if stored_source_time ~= nil then
      return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp.composite(buffer, offset, stored_source_time, packet, parent)
    end
  end

  return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time_ns.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- SSR Filing Price Calculate

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_filing_price_calculate = {}

-- Display: SSR Filing Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_filing_price_calculate.display = function(value)
  return "SSR Filing Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: SSR Filing Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_filing_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_filing_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_filing_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.ssr_filing_price_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_filing_price.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.ssr_filing_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: SSR Filing Price Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_filing_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_depthfeedretransmission_pillar_v1_1.format_decimals then
    local record = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_filing_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_filing_price.dissect(buffer, offset, packet, parent)
end

-----------------------------------------------------------------------
-- Upper Collar Calculate

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.upper_collar_calculate = {}

-- Display: Upper Collar Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.upper_collar_calculate.display = function(value)
  return "Upper Collar Calculate: " .. string.format("%.15g", value)
end

-- Composite: Upper Collar Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.upper_collar_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.upper_collar.size
  local range = buffer(offset, length)
  local mantissa = range:le_int()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.upper_collar_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.upper_collar_calculate, range, value, display)
  local mantissa_display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.upper_collar.display(mantissa)

  tree.add(field_tree, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.upper_collar, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Upper Collar Calculate
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.upper_collar_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_nationalequities_depthfeedretransmission_pillar_v1_1.format_decimals then
    local record = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.upper_collar_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.upper_collar.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Nyse NationalEquities DepthFeedRetransmission Pillar 1.1
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Imbalance Message: Imbalance messages are published once a second during auctions to update price
-- and volume information.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.imbalance_message = {}

-- Size: Imbalance Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.imbalance_message.size =
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time_ns.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_seq_num.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reference_price.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.paired_qty.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.total_imbalance_qty.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_imbalance_qty.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_time.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_type.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.imbalance_side.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.continuous_book_clearing_price.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_interest_clearing_price.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_filing_price.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.indicative_match_price.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.upper_collar.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lower_collar.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_status.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.freeze_status.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.num_extensions.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unpaired_qty.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unpaired_side.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.significant_imbalance.size

-- Display: Imbalance Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.imbalance_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Imbalance Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.imbalance_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.current = source_time

  if not packet.visited then
    nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Reference Price: Binary
  index, reference_price = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reference_price_calculate.dissect(buffer, index, packet, parent)

  -- Paired Qty: Binary
  index, paired_qty = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.paired_qty.dissect(buffer, index, packet, parent)

  -- Total Imbalance Qty: Binary
  index, total_imbalance_qty = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.total_imbalance_qty.dissect(buffer, index, packet, parent)

  -- Market Imbalance Qty: Binary
  index, market_imbalance_qty = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_imbalance_qty.dissect(buffer, index, packet, parent)

  -- Auction Time: Binary
  index, auction_time = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_time.dissect(buffer, index, packet, parent)

  -- Auction Type: ASCII
  index, auction_type = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_type.dissect(buffer, index, packet, parent)

  -- Imbalance Side: ASCII
  index, imbalance_side = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.imbalance_side.dissect(buffer, index, packet, parent)

  -- Continuous Book Clearing Price: Binary
  index, continuous_book_clearing_price = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.continuous_book_clearing_price_calculate.dissect(buffer, index, packet, parent)

  -- Auction Interest Clearing Price: Binary
  index, auction_interest_clearing_price = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_interest_clearing_price_calculate.dissect(buffer, index, packet, parent)

  -- Ssr Filing Price: Binary
  index, ssr_filing_price = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_filing_price_calculate.dissect(buffer, index, packet, parent)

  -- Indicative Match Price: Binary
  index, indicative_match_price = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.indicative_match_price_calculate.dissect(buffer, index, packet, parent)

  -- Upper Collar: Binary
  index, upper_collar = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.upper_collar_calculate.dissect(buffer, index, packet, parent)

  -- Lower Collar: Binary
  index, lower_collar = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lower_collar_calculate.dissect(buffer, index, packet, parent)

  -- Auction Status: Binary
  index, auction_status = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.auction_status.dissect(buffer, index, packet, parent)

  -- Freeze Status: Binary
  index, freeze_status = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.freeze_status.dissect(buffer, index, packet, parent)

  -- Num Extensions: Binary
  index, num_extensions = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.num_extensions.dissect(buffer, index, packet, parent)

  -- Unpaired Qty: Binary
  index, unpaired_qty = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unpaired_qty.dissect(buffer, index, packet, parent)

  -- Unpaired Side: ASCII
  index, unpaired_side = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unpaired_side.dissect(buffer, index, packet, parent)

  -- Significant Imbalance: ASCII
  index, significant_imbalance = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.significant_imbalance.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Imbalance Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.imbalance_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.imbalance_message, buffer(offset, 0))
    local index = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.imbalance_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.imbalance_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.imbalance_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Participant: Exchange-specific information at a price point, repeating Participants times

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.participant = {}

-- Size: Participant
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.participant.size =
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_id.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.number_of_orders.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.volume.size

-- Display: Participant
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.participant.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Participant
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.participant.fields = function(buffer, offset, packet, parent, participant_index)
  local index = offset

  -- Implicit Participant Index
  if participant_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.participant_index, participant_index)
    tree.set_generated(iteration)
  end

  -- Market Id: Binary
  index, market_id = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_id.dissect(buffer, index, packet, parent)

  -- Number Of Orders: Binary
  index, number_of_orders = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.number_of_orders.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Participant
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.participant.dissect = function(buffer, offset, packet, parent, participant_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.participant, buffer(offset, 0))
    local index = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.participant.fields(buffer, offset, packet, parent, participant_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.participant.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.participant.fields(buffer, offset, packet, parent, participant_index)
  end
end

-----------------------------------------------------------------------
-- Price Point: Price point group repeating UpdateCount times

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_point = {}

-- Calculate size of: Price Point
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_point.size = function(buffer, offset)
  local index = 0

  index = index + nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price.size

  index = index + nyse_nationalequities_depthfeedretransmission_pillar_v1_1.side.size

  index = index + nyse_nationalequities_depthfeedretransmission_pillar_v1_1.participants.size

  local participants = buffer(offset + 5, 1):uint()

  if participants > 0 then
    -- Calculate field size from count
    local participant_count = buffer(offset + index - 1, 1):uint()
    index = index + participant_count * 8

  end

  return index
end

-- Display: Price Point
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_point.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Point
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_point.fields = function(buffer, offset, packet, parent, price_point_index)
  local index = offset

  -- Implicit Price Point Index
  if price_point_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_point_index, price_point_index)
    tree.set_generated(iteration)
  end

  -- Price: Binary
  index, price = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_calculate.dissect(buffer, index, packet, parent)

  -- Side: ASCII
  index, side = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.side.dissect(buffer, index, packet, parent)

  -- Participants: Binary
  index, participants = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.participants.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Participant
  local participant = nil

  local participant_exists = participants > 0

  if participant_exists then

    -- Repeating: Participant
    for participant_index = 1, participants do
      index, participant = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.participant.dissect(buffer, index, packet, parent, participant_index)
    end
  end

  return index
end

-- Dissect: Price Point
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_point.dissect = function(buffer, offset, packet, parent, price_point_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.price_point, buffer(offset, 0))
    local index = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_point.fields(buffer, offset, packet, parent, price_point_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_point.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_point.fields(buffer, offset, packet, parent, price_point_index)
  end
end

-----------------------------------------------------------------------
-- Delta Message: The Delta Message is published each time there is a change to the aggregate
-- limit-order book quantity across the ten best price points on the buy and/or sell side for NYSE
-- Group.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delta_message = {}

-- Calculate size of: Delta Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delta_message.size = function(buffer, offset)
  local index = 0

  index = index + nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.size

  index = index + nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time_ns.size

  index = index + nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.size

  index = index + nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_seq_num.size

  index = index + nyse_nationalequities_depthfeedretransmission_pillar_v1_1.update_count.size

  local update_count = buffer(offset + 16, 1):uint()

  if update_count > 0 then
    -- Calculate field size from count
    local price_point_count = buffer(offset + index - 1, 1):uint()
    for i = 1, price_point_count do
      index = index + nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_point.size(buffer, offset + index)
    end
  end

  return index
end

-- Display: Delta Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delta_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delta Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delta_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.current = source_time

  if not packet.visited then
    nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Update Count: Binary
  index, update_count = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.update_count.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Price Point
  local price_point = nil

  local price_point_exists = update_count > 0

  if price_point_exists then

    -- Repeating: Price Point
    for price_point_index = 1, update_count do
      index, price_point = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_point.dissect(buffer, index, packet, parent, price_point_index)
    end
  end

  return index
end

-- Dissect: Delta Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delta_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.delta_message, buffer(offset, 0))
    local index = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delta_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delta_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delta_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message Unavailable Message: This message will be sent over the Retransmission multicast channels
-- to inform clients of unavailability of a range of messages (or part of a range) for which they
-- may have requested a retransmission.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_unavailable_message = {}

-- Size: Message Unavailable Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_unavailable_message.size =
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.begin_seq_num.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.end_seq_num.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.product_id.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.channel_id.size

-- Display: Message Unavailable Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_unavailable_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Unavailable Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_unavailable_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq Num: Binary
  index, begin_seq_num = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary
  index, end_seq_num = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.end_seq_num.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Unavailable Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_unavailable_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.message_unavailable_message, buffer(offset, 0))
    local index = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_unavailable_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_unavailable_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_unavailable_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Security Status Message: This message informs clients of changes in the status of a specific
-- security, such as Trading Halts, Short Sale Restriction state changes, etc.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_status_message = {}

-- Size: Security Status Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_status_message.size =
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time_ns.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_seq_num.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_status.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.halt_condition.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_id.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_2.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_1.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_2.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_triggering_exchange_id.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_triggering_volume.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.time.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_state.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_state.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.session_state.size

-- Display: Security Status Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.current = source_time

  if not packet.visited then
    nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Security Status: ASCII
  index, security_status = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_status.dissect(buffer, index, packet, parent)

  -- Halt Condition: ASCII
  index, halt_condition = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.halt_condition.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: Binary
  if show.padding then
    index, reserved_2 = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_2.size
  end

  -- Price 1: Binary
  index, price_1 = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_1_calculate.dissect(buffer, index, packet, parent)

  -- Price 2: Binary
  index, price_2 = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_2_calculate.dissect(buffer, index, packet, parent)

  -- Ssr Triggering Exchange Id: ASCII
  index, ssr_triggering_exchange_id = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_triggering_exchange_id.dissect(buffer, index, packet, parent)

  -- Ssr Triggering Volume: Binary
  index, ssr_triggering_volume = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_triggering_volume.dissect(buffer, index, packet, parent)

  -- Time: Binary
  index, time = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.time.dissect(buffer, index, packet, parent)

  -- Ssr State: ASCII
  index, ssr_state = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.ssr_state.dissect(buffer, index, packet, parent)

  -- Market State: ASCII
  index, market_state = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_state.dissect(buffer, index, packet, parent)

  -- Session State: ASCII
  index, session_state = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.session_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.security_status_message, buffer(offset, 0))
    local index = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Clear Message: In case of a failure and recovery of a Matching Engine or an Pillar
-- Publisher, the publisher may send a full state refresh for every symbol affected. This
-- unrequested refresh is preceded by a Symbol Clear message. The client should react to receipt of
-- a Symbol Clear message by clearing all state information for the specified symbol in anticipation
-- of receiving a full state refresh.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_clear_message = {}

-- Size: Symbol Clear Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_clear_message.size =
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time_ns.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.next_source_seq_num.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_id.size

-- Display: Symbol Clear Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Clear Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.current = source_time

  if not packet.visited then
    nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.lookup(buffer, index, packet, parent)

  -- Next Source Seq Num: Binary
  index, next_source_seq_num = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.next_source_seq_num.dissect(buffer, index, packet, parent)

  -- Market Id: Binary
  index, market_id = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Clear Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.symbol_clear_message, buffer(offset, 0))
    local index = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_clear_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Index Mapping Message: This message is published over the real-time data channels at
-- system startup or in the context of a refresh sequence after a Matching Engine or Pillar
-- Publisher failover. It provides referential data for a single specified symbol.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message = {}

-- Size: Symbol Index Mapping Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message.size =
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_1.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_id.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.system_id.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.exchange_code.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_scale_code.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_type.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lot_size.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_price.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_volume.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_resolution.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.round_lot.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.mpv.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unit_of_trade.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_2.size

-- Display: Symbol Index Mapping Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Index Mapping Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary
  index, symbol_index = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index.dissect(buffer, index, packet, parent)

  -- Symbol: ASCII
  index, symbol = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  if show.padding then
    index, reserved_1 = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_1.size
  end

  -- Market Id: Binary
  index, market_id = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.market_id.dissect(buffer, index, packet, parent)

  -- System Id: Binary
  index, system_id = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.system_id.dissect(buffer, index, packet, parent)

  -- Exchange Code: ASCII
  index, exchange_code = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.exchange_code.dissect(buffer, index, packet, parent)

  -- Price Scale Code: Binary
  index, price_scale_code = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_scale_code.dissect(buffer, index, packet, parent)

  -- Store Price Scale Code Value
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_scale_code.current = price_scale_code

  if not packet.visited then
    nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation.current.price_scale_code.last = price_scale_code
  end

  -- Security Type: ASCII
  index, security_type = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_type.dissect(buffer, index, packet, parent)

  -- Lot Size: Binary
  index, lot_size = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.lot_size.dissect(buffer, index, packet, parent)

  -- Prev Close Price: Binary
  index, prev_close_price = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_price_calculate.dissect(buffer, index, packet, parent)

  -- Prev Close Volume: Binary
  index, prev_close_volume = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.prev_close_volume.dissect(buffer, index, packet, parent)

  -- Price Resolution: Binary
  index, price_resolution = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_resolution.dissect(buffer, index, packet, parent)

  -- Round Lot: ASCII
  index, round_lot = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.round_lot.dissect(buffer, index, packet, parent)

  -- Mpv: Binary
  index, mpv = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.mpv.dissect(buffer, index, packet, parent)

  -- Unit Of Trade: Binary
  index, unit_of_trade = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.unit_of_trade.dissect(buffer, index, packet, parent)

  -- Reserved 2: Binary
  if show.padding then
    index, reserved_2 = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_nationalequities_depthfeedretransmission_pillar_v1_1.reserved_2.size
  end

  -- Cache Symbol Index Mapping Message record by symbol_index
  if show.records and not packet.visited then
    nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation.current.symbol_index_mapping_message[symbol_index] = {
      record_frame = packet.number,
      record_previous = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation.current.symbol_index_mapping_message[symbol_index],
      symbol_index = symbol_index,
      symbol = symbol,
      price_scale_code = price_scale_code,
    }
  end

  return index
end

-- Dissect: Symbol Index Mapping Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.symbol_index_mapping_message, buffer(offset, 0))
    local index = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequence Number Reset Message: This message is sent to reset the Message Sequence Number at start
-- of day, or in response to failures.

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.sequence_number_reset_message = {}

-- Size: Sequence Number Reset Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.sequence_number_reset_message.size =
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time_ns.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.product_id.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.channel_id.size

-- Display: Sequence Number Reset Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.sequence_number_reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Number Reset Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.sequence_number_reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.current = source_time

  if not packet.visited then
    nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Number Reset Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.sequence_number_reset_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.sequence_number_reset_message, buffer(offset, 0))
    local index = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.sequence_number_reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.sequence_number_reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.sequence_number_reset_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.payload = {}

-- Dispatch: Payload
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.payload.dispatch = {
  [1] = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.sequence_number_reset_message.dissect,
  [3] = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_index_mapping_message.dissect,
  [32] = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.symbol_clear_message.dissect,
  [34] = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.security_status_message.dissect,
  [31] = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_unavailable_message.dissect,
  [115] = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delta_message.dissect,
  [105] = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.imbalance_message.dissect,
}

-- Dissect: Payload
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header: Pillar message header

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_header = {}

-- Size: Message Header
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_header.size =
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_size.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_type.size

-- Display: Message Header
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: 2 Byte Unsigned Fixed Width Integer
  index, message_size = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_size.dissect(buffer, index, packet, parent)

  -- Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 7 values
  index, message_type = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.message_header, buffer(offset, 0))
    local index = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message: Pillar message

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message = {}

-- Read runtime size of: Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Size
  local message_size = buffer(offset, 2):le_uint()

  return message_size
end

-- Display: Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nyse_nationalequities_depthfeedretransmission_pillar_v1_1.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.message_sequence_number, UInt64.new(nyse_nationalequities_depthfeedretransmission_pillar_v1_1.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 2, 2):le_uint()

  -- Payload: Runtime Type with 7 branches
  index = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.message, buffer(offset, 0))
    local current = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-----------------------------------------------------------------------
-- Heartbeat: Pillar heartbeat, a packet header with no messages behind it

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.heartbeat = {}

-- Display: Heartbeat
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Messages: Branch

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.messages = {}

-- Dispatch: Messages
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.messages.dispatch = {
  [1] = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.heartbeat.dissect,
}

-- Dissect: Messages
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.messages.dissect = function(buffer, offset, packet, parent, delivery_flag)
  local dissect = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.messages.dispatch[delivery_flag]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, number_msgs do

    -- Dependency element: Message Size
    local message_size = buffer(offset, 2):le_uint()

    -- Message: Struct of 2 fields
    offset = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-----------------------------------------------------------------------
-- Send Time: The time when this packet was published to the multicast channel

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.send_time = {}

-- Size: Send Time
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.send_time.size =
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.seconds.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.nanoseconds.size

-- Display: Send Time
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.send_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Send Time
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.send_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: 4 Byte Unsigned Fixed Width Integer
  index, seconds = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Binary
  index, nanoseconds = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local send_time = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, send_time
end

-- Dissect: Send Time
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.send_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):le_uint()
    local nanoseconds = buffer(offset + 4, 4):le_uint()
    local length = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.send_time.size
    -- The preference picks the field declared in its time base
    local field = omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.send_time_utc
    if nyse_nationalequities_depthfeedretransmission_pillar_v1_1.timestamp_format == 2 then field = omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.send_time end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.send_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.send_time.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet Header: Pillar common client udp packet header

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.packet_header = {}

-- Size: Packet Header
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.packet_header.size =
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.pkt_size.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delivery_flag.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.number_msgs.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.seq_num.size + 
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.send_time.size

-- Display: Packet Header
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Pkt Size: 2 Byte Unsigned Fixed Width Integer
  index, pkt_size = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.pkt_size.dissect(buffer, index, packet, parent)

  -- Delivery Flag: 1 Byte Unsigned Fixed Width Integer Enum with 11 values
  index, delivery_flag = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.delivery_flag.dissect(buffer, index, packet, parent)

  -- Number Msgs: 1 Byte Unsigned Fixed Width Integer
  index, number_msgs = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.number_msgs.dissect(buffer, index, packet, parent)

  -- Seq Num: 4 Byte Unsigned Fixed Width Integer
  index, seq_num = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.seq_num.dissect(buffer, index, packet, parent)

  -- Send Time: Struct of 2 fields
  index, send_time = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.send_time.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.packet_sequence = seq_num

  return index
end

-- Dissect: Packet Header
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.fields.packet_header, buffer(offset, 0))
    local index = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Pillar common client udp packet

nyse_nationalequities_depthfeedretransmission_pillar_v1_1.packet = {}

-- Verify required size of Udp packet
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.packet.requiredsize = function(buffer)
  return buffer:len() >= nyse_nationalequities_depthfeedretransmission_pillar_v1_1.packet_header.size
end

-- Dissect Packet
nyse_nationalequities_depthfeedretransmission_pillar_v1_1.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation.data(packet)
  if not packet.visited then
    data.source_time.frames[packet.number] = data.source_time.last
    data.price_scale_code.frames[packet.number] = data.price_scale_code.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
  end
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.current = data.source_time.frames[packet.number]
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_scale_code.current = data.price_scale_code.frames[packet.number]
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.current = data.source_time.frames[packet.number]
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.current = data.source_time.frames[packet.number]
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.current = data.source_time.frames[packet.number]
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.current = data.source_time.frames[packet.number]
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Delivery Flag
  local delivery_flag = buffer(index - 14, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = nyse_nationalequities_depthfeedretransmission_pillar_v1_1.messages.dissect(buffer, index, packet, parent, delivery_flag)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.init()
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.source_time.current = nil
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.price_scale_code.current = nil
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation.current = nil
  nyse_nationalequities_depthfeedretransmission_pillar_v1_1.conversation.flows = {}
end

-- Dissector for Nyse NationalEquities DepthFeedRetransmission Pillar 1.1
function omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1, buffer(), omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.description, "("..buffer:len().." Bytes)")
  return nyse_nationalequities_depthfeedretransmission_pillar_v1_1.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nyse NationalEquities DepthFeedRetransmission Pillar 1.1 (Udp)
local function omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nyse_nationalequities_depthfeedretransmission_pillar_v1_1.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1
  omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nyse NationalEquities DepthFeedRetransmission Pillar 1.1
omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1:register_heuristic("udp", omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1_udp_heuristic)

-- Register Nyse NationalEquities DepthFeedRetransmission Pillar 1.1 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nyse_nationalequities_depthfeedretransmission_pillar_v1_1)
