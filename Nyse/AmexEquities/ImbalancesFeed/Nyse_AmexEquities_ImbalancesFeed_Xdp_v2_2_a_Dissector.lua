-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nyse AmexEquities ImbalancesFeed Xdp 2.2.a Protocol
local omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a = Proto("Omi.Nyse.AmexEquities.ImbalancesFeed.Xdp.v2.2.a", "Nyse AmexEquities ImbalancesFeed Xdp 2.2.a")

-- Protocol table
local nyse_amexequities_imbalancesfeed_xdp_v2_2_a = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nyse AmexEquities ImbalancesFeed Xdp 2.2.a Fields
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.auction_status = ProtoField.new("Auction Status", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.auctionstatus", ftypes.UINT8, nil, nil, nil, "Indicates whether the auction will run")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.auction_time = ProtoField.new("Auction Time", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.auctiontime", ftypes.UINT16, nil, nil, nil, "Projected Auction Time (hhmm)")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.auction_type = ProtoField.new("Auction Type", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.auctiontype", ftypes.STRING, nil, nil, nil, "Type of auction")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.begin_seq_num = ProtoField.new("Begin Seq Num", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.beginseqnum", ftypes.UINT32, nil, nil, nil, "The beginning sequence number of the range of messages to be retransmitted.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.channel_id = ProtoField.new("Channel Id", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.channelid", ftypes.UINT8, nil, nil, nil, "The ID of the multicast channel over which the packet was sent.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.closing_only_clearing_price = ProtoField.new("Closing Only Clearing Price", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.closingonlyclearingprice", ftypes.UINT32)
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.continuous_book_clearing_price = ProtoField.new("Continuous Book Clearing Price", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.continuousbookclearingprice", ftypes.UINT32)
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.current_refresh_pkt = ProtoField.new("Current Refresh Pkt", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.currentrefreshpkt", ftypes.UINT16, nil, nil, nil, "The current refresh packet in the update")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.delivery_flag = ProtoField.new("Delivery Flag", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.deliveryflag", ftypes.UINT8, nil, nil, nil, "A flag that indicates whether this is an original, retransmitted, or ‘replayed’ message.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.end_seq_num = ProtoField.new("End Seq Num", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.endseqnum", ftypes.UINT32, nil, nil, nil, "The end sequence number of the range of messages to be retransmitted.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.exchange_code = ProtoField.new("Exchange Code", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.exchangecode", ftypes.STRING, nil, nil, nil, "For listed equity markets, the market where this symbol is listed")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.freeze_status = ProtoField.new("Freeze Status", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.freezestatus", ftypes.UINT8)
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.full_refresh_header = ProtoField.new("Full Refresh Header", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.fullrefreshheader", ftypes.STRING, nil, nil, nil, "Sequence number fields that only the full Refresh Header carries.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.halt_condition = ProtoField.new("Halt Condition", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.haltcondition", ftypes.STRING, nil, nil, nil, "Halt condition indicator")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.imbalance_side = ProtoField.new("Imbalance Side", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.imbalanceside", ftypes.STRING, nil, nil, nil, "The side of the TotalImbalanceQty")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.indicative_match_price = ProtoField.new("Indicative Match Price", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.indicativematchprice", ftypes.UINT32, nil, nil, nil, "For Pillar-powered markets, the price that has the highest executable volume of auction-eligible shares, subject to auction collars.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.last_seq_num = ProtoField.new("Last Seq Num", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.lastseqnum", ftypes.UINT32, nil, nil, nil, "The last sequence number sent on the channel for any symbol. The refresh is the state of the order book as of this sequence number.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.last_symbol_seq_num = ProtoField.new("Last Symbol Seq Num", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.lastsymbolseqnum", ftypes.UINT32, nil, nil, nil, "The last symbol sequence number sent for this symbol. The refresh is the symbol state of this symbol as of this symbol sequence number.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.lot_size = ProtoField.new("Lot Size", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.lotsize", ftypes.UINT16, nil, nil, nil, "Round lot size in shares.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.lower_collar = ProtoField.new("Lower Collar", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.lowercollar", ftypes.UINT32, nil, nil, nil, "If the IndicativeMatchPrice is not strictly between the UpperCollar and the LowerCollar, special auction rules apply.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.market_id = ProtoField.new("Market Id", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.marketid", ftypes.UINT16, nil, nil, nil, "ID of the Originating Market")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.market_imbalance_qty = ProtoField.new("Market Imbalance Qty", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.marketimbalanceqty", ftypes.UINT32, nil, nil, nil, "For Pillar-powered markets, the total market order imbalance quantity at the Indicative Match Price. For NYSE, unused and defaulted to 0.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.market_state = ProtoField.new("Market State", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.marketstate", ftypes.STRING, nil, nil, nil, "The current Market State, which this msg updates if the Security Status field contains a Market State Code.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.message_count = ProtoField.new("Message Count", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.messagecount", ftypes.UINT8, nil, nil, nil, "The number of messages in this packet")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.message_size = ProtoField.new("Message Size", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.messagesize", ftypes.UINT16, nil, nil, nil, "The size of this message in bytes")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.message_type = ProtoField.new("Message Type", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.messagetype", ftypes.UINT16, nil, nil, nil, "The type of this message")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.mpv = ProtoField.new("Mpv", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.mpv", ftypes.UINT16, nil, nil, nil, "The minimum increment for a trade price, in 100ths of a cent. Typically 1, or $0.0001, but for some Tick Pilot stocks, can be 500, or $0.05.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.nanoseconds = ProtoField.new("Nanoseconds", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.nanoseconds", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the Send Time")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.next_source_seq_num = ProtoField.new("Next Source Seq Num", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.nextsourceseqnum", ftypes.UINT32, nil, nil, nil, "The sequence number in the next message for this symbol")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.num_extensions = ProtoField.new("Num Extensions", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.numextensions", ftypes.UINT8, nil, nil, nil, "Number of times the halt period has been extended")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.packet_size = ProtoField.new("Packet Size", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.packetsize", ftypes.UINT16, nil, nil, nil, "The size of the packet in bytes, including this 16 byte packet header")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.paired_qty = ProtoField.new("Paired Qty", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.pairedqty", ftypes.UINT32, nil, nil, nil, "For Pillar-powered markets, the number of shares paired off at the Indicative Match Price. For NYSE, the number of shares paired off at the Reference Price, truncated to the nearest round lot quantity.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.prev_close_price = ProtoField.new("Prev Close Price", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.prevcloseprice", ftypes.UINT32, nil, nil, nil, "The previous day’s closing price for this security.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.prev_close_volume = ProtoField.new("Prev Close Volume", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.prevclosevolume", ftypes.UINT32, nil, nil, nil, "The previous day’s closing volume for the security.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.price_1 = ProtoField.new("Price 1", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.price1", ftypes.UINT32, nil, nil, nil, "Default value is 0")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.price_2 = ProtoField.new("Price 2", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.price2", ftypes.UINT32, nil, nil, nil, "Default value is 0")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.price_resolution = ProtoField.new("Price Resolution", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.priceresolution", ftypes.UINT8, nil, nil, nil, "All Penny, Penny/Nickel, Nickel/Dime")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.price_scale_code = ProtoField.new("Price Scale Code", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.pricescalecode", ftypes.UINT8, nil, nil, nil, "Specifies placement of the decimal point in price fields for this security.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.product_id = ProtoField.new("Product Id", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.productid", ftypes.UINT8, nil, nil, nil, "The unique ID for this NYSE feed listed in the feed’s client specification.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.reference_price = ProtoField.new("Reference Price", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.referenceprice", ftypes.UINT32, nil, nil, nil, "See Information on Auctions for details")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.request_seq_num = ProtoField.new("Request Seq Num", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.requestseqnum", ftypes.UINT32, nil, nil, nil, "The sequence number of the request message sent by the client.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.reserved_1 = ProtoField.new("Reserved 1", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.reserved1", ftypes.BYTES, nil, nil, nil, "This field is reserved for future use")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.reserved_2 = ProtoField.new("Reserved 2", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved for future use. Disregard any content.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.reserved_4 = ProtoField.new("Reserved 4", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.reserved4", ftypes.BYTES, nil, nil, nil, "Future use. Any field content should be ignored.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.retransmit_method = ProtoField.new("Retransmit Method", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.retransmitmethod", ftypes.UINT8, nil, nil, nil, "The delivery method for the requested symbol index mapping information.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.round_lot = ProtoField.new("Round Lot", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.roundlot", ftypes.STRING, nil, nil, nil, "Round Lots Accepted")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.seconds_utc = ProtoField.new("Seconds", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this packet was published to the multicast channel, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.seconds = ProtoField.new("Seconds", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this packet was published to the multicast channel, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.security_status = ProtoField.new("Security Status", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.securitystatus", ftypes.STRING, nil, nil, nil, "The new status that this security is transitioning to.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.security_type = ProtoField.new("Security Type", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.securitytype", ftypes.STRING, nil, nil, nil, "Type of Security used by Arca, National and American")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.send_time_utc = ProtoField.new("Send Time", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this packet was published to the multicast channel")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.send_time = ProtoField.new("Send Time", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this packet was published to the multicast channel")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.sequence_number = ProtoField.new("Sequence Number", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.sequencenumber", ftypes.UINT32, nil, nil, nil, "The message sequence number of the first message in this packet")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.session_state = ProtoField.new("Session State", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.sessionstate", ftypes.STRING, nil, nil, nil, "Unused. Defaulted to 0x00.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.significant_imbalance = ProtoField.new("Significant Imbalance", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.significantimbalance", ftypes.STRING, nil, nil, nil, "For Auction Types=C or P in NYSE-listed symbols. Using historical closing data for each symbol,NYSE will set this indicator if the Continuous Book Clearing Price is more than a ‘significant’ range away from the Reference Price.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.source_id = ProtoField.new("Source Id", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.sourceid", ftypes.STRING, nil, nil, nil, "The ID of the client requesting this retransmission . This field is up to 9 characters, null terminated.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.source_time_utc = ProtoField.new("Source Time", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.sourcetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time when this msg was generated in the order book, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.source_time = ProtoField.new("Source Time", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.sourcetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time when this msg was generated in the order book, in seconds since Jan 1, 1970 00:00:00 UTC.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.source_time_ns = ProtoField.new("Source Time Ns", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.sourcetimens", ftypes.UINT32, nil, nil, nil, "The nanosecond offset from the SourceTime")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.ssr_filing_price = ProtoField.new("Ssr Filing Price", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.ssrfilingprice", ftypes.UINT32, nil, nil, nil, "For NYSE, the price at which Sell Short interest in the opening auction will be filed if a Sell Short Restriction is in effect for the security.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.ssr_state = ProtoField.new("Ssr State", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.ssrstate", ftypes.STRING, nil, nil, nil, "The current SSR state, which this msg updates if the Security Status field contains an SSR Code. Valid")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.ssr_triggering_exchange_id = ProtoField.new("Ssr Triggering Exchange Id", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.ssrtriggeringexchangeid", ftypes.STRING, nil, nil, nil, "This field is only populated when securityStatus = A and this security is listed on this exchange. Otherwise it is defaulted to 0x20.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.ssr_triggering_volume = ProtoField.new("Ssr Triggering Volume", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.ssrtriggeringvolume", ftypes.UINT32, nil, nil, nil, "This field is only populated when securityStatus = A and this security is listed on this exchange")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.status = ProtoField.new("Status", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.status", ftypes.STRING, nil, nil, nil, "The reason why the request was rejected.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.symbol = ProtoField.new("Symbol", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.symbol", ftypes.STRING, nil, nil, nil, "Null-terminated ASCII symbol in NYSE Symbology.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.symbol_index = ProtoField.new("Symbol Index", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.symbolindex", ftypes.UINT32, nil, nil, nil, "The unique ID of this symbol for all products within this market. This ID cannot be used to cross reference a security between markets.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.symbol_seq_num = ProtoField.new("Symbol Seq Num", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.symbolseqnum", ftypes.UINT32, nil, nil, nil, "The unique ID of this message in the sequence of messages published for this specific symbol.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.system_id = ProtoField.new("System Id", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.systemid", ftypes.UINT8, nil, nil, nil, "ID of the Originating matching engine server.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.time = ProtoField.new("Time", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.time", ftypes.UINT32, nil, nil, nil, "Format : HHMMSSmmm (mmm = milliseconds)")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.total_imbalance_qty = ProtoField.new("Total Imbalance Qty", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.totalimbalanceqty", ftypes.UINT32, nil, nil, nil, "For Pillar-powered markets, the total imbalance quantity at the Indicative Match Price.For NYSE, the total imbalance quantity at the Reference Price, truncated to the round lot.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.total_refresh_pkts = ProtoField.new("Total Refresh Pkts", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.totalrefreshpkts", ftypes.UINT16, nil, nil, nil, "The total number of refresh packets you should expect in the update")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.unit_of_trade = ProtoField.new("Unit Of Trade", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.unitoftrade", ftypes.UINT16, nil, nil, nil, "This field specifies the security Unit of Trade in shares. Valid values are 1, 10, 50 and 100")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.unpaired_qty = ProtoField.new("Unpaired Qty", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.unpairedqty", ftypes.UINT32, nil, nil, nil, "For NYSE only, during the ClosingAuction,the number of unpaired shares priced at or better than the Reference Price. For non-NYSE markets,0.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.unpaired_side = ProtoField.new("Unpaired Side", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.unpairedside", ftypes.STRING, nil, nil, nil, "The side of the Unpaired Qty")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.upper_collar = ProtoField.new("Upper Collar", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.uppercollar", ftypes.UINT32, nil, nil, nil, "If the IndicativeMatchPrice is not strictly between the UpperCollar and the LowerCollar, special auction rules apply.")

-- Nyse AmexEquities ImbalancesFeed Xdp 2.2.a Framing
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.message = ProtoField.new("Message", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.message", ftypes.STRING)
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.message_header = ProtoField.new("Message Header", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.messageheader", ftypes.STRING)
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.packet = ProtoField.new("Packet", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.packet", ftypes.STRING, nil, nil, nil, "Xdp Udp Packet")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.packet_header = ProtoField.new("Packet Header", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.packetheader", ftypes.STRING)

-- Nyse AmexEquities ImbalancesFeed 2.2.a Application Messages
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.heartbeat_response_message = ProtoField.new("Heartbeat Response Message", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.heartbeatresponsemessage", ftypes.STRING, nil, nil, nil, "Clients who remain connected to the Retransmission Server intraday must respond to a Heartbeat with a Heartbeat Response message within 5 seconds. If no timely client response is received, the connection will be closed.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.imbalance_message = ProtoField.new("Imbalance Message", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.imbalancemessage", ftypes.STRING, nil, nil, nil, "Imbalance messages are sent periodically during auctions to update price and volume information. If there is no change to the calculated fields, no message will be generated.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.message_unavailable_message = ProtoField.new("Message Unavailable Message", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.messageunavailablemessage", ftypes.STRING, nil, nil, nil, "This message will be sent over the Retransmission multicast channels to inform clients of unavailability of a range of messages (or part of a range) for which they may have requested a retransmission.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.refresh_header_message = ProtoField.new("Refresh Header Message", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.refreshheadermessage", ftypes.STRING, nil, nil, nil, "The first message in each packet of refresh messages published over the Refresh multicast channels is of this type.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.refresh_request_message = ProtoField.new("Refresh Request Message", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.refreshrequestmessage", ftypes.STRING, nil, nil, nil, "Clients who have experienced a failure and need a refresh of the state of one or all symbols in a specific channel should send a Retransmission Request message via TCP to the Request Controller. A Request Response message will be sent over the TCP connection back to the client, and if the request was valid, the requested message(s) will be published over the relevant Refresh multicast channel.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.request_response_message = ProtoField.new("Request Response Message", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.requestresponsemessage", ftypes.STRING, nil, nil, nil, "This message will be sent immediately via TCP/IP in response to the client’s request for retransmission, refresh or Symbol Mapping messages.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.retransmission_request_message = ProtoField.new("Retransmission Request Message", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.retransmissionrequestmessage", ftypes.STRING, nil, nil, nil, "Clients who have experienced a sequence number gap and need a retransmission of the missed messages should send a Retransmission Request message via TCP to the Request Controller. A Request Response message will be sent over the TCP connection back to the client, and if the request was valid, the requested message(s) will be re-published over the relevant Retransmission multicast channel.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.security_status_message = ProtoField.new("Security Status Message", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.securitystatusmessage", ftypes.STRING, nil, nil, nil, "This message informs clients of changes in the status of a specific security, such as Trading Halts, Short Sale Restriction state changes, etc.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.sequence_number_reset_message = ProtoField.new("Sequence Number Reset Message", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.sequencenumberresetmessage", ftypes.STRING, nil, nil, nil, "This message is sent to reset the Message Sequence Number at start of day, or in response to failures.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.symbol_clear_message = ProtoField.new("Symbol Clear Message", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.symbolclearmessage", ftypes.STRING, nil, nil, nil, "In case of a failure and recovery of a Matching Engine or an XDP Publisher, the publisher may send a full state refresh for every symbol affected. This kind of unrequested refresh is preceded by a Symbol Clear message. The client should react to receipt of a Symbol Clear message by clearing all state information for the specified symbol in anticipation of receiving a full state refresh.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.symbol_index_mapping_message = ProtoField.new("Symbol Index Mapping Message", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.symbolindexmappingmessage", ftypes.STRING, nil, nil, nil, "This message is published over the real-time data channels at system startup or in the context of a refresh sequence after a Matching Engine or XDP Publisher failover. It provides referential data for a single specified symbol.")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.symbol_index_mapping_request_message = ProtoField.new("Symbol Index Mapping Request Message", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.symbolindexmappingrequestmessage", ftypes.STRING, nil, nil, nil, "This message is sent by clients via TCP/IP requesting the Symbol Index Mapping messages for one or all symbols in a specified channel.")

-- Nyse AmexEquities ImbalancesFeed Xdp 2.2.a Generated Fields
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.message_index = ProtoField.new("Message Index", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.messageindex", ftypes.UINT16)
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.timestamp = ProtoField.new("Timestamp", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.timestamp", ftypes.UINT64)
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.closing_only_clearing_price_calculate = ProtoField.new("Closing Only Clearing Price Calculate", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.closingonlyclearingpricecalculate", ftypes.DOUBLE)
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.continuous_book_clearing_price_calculate = ProtoField.new("Continuous Book Clearing Price Calculate", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.continuousbookclearingpricecalculate", ftypes.DOUBLE)
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.indicative_match_price_calculate = ProtoField.new("Indicative Match Price Calculate", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.indicativematchpricecalculate", ftypes.DOUBLE)
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.lower_collar_calculate = ProtoField.new("Lower Collar Calculate", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.lowercollarcalculate", ftypes.DOUBLE)
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.prev_close_price_calculate = ProtoField.new("Prev Close Price Calculate", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.prevclosepricecalculate", ftypes.DOUBLE)
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.price_1_calculate = ProtoField.new("Price 1 Calculate", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.price1calculate", ftypes.DOUBLE)
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.price_2_calculate = ProtoField.new("Price 2 Calculate", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.price2calculate", ftypes.DOUBLE)
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.reference_price_calculate = ProtoField.new("Reference Price Calculate", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.referencepricecalculate", ftypes.DOUBLE)
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.ssr_filing_price_calculate = ProtoField.new("SSR Filing Price Calculate", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.ssrfilingpricecalculate", ftypes.DOUBLE)
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.upper_collar_calculate = ProtoField.new("Upper Collar Calculate", "nyse.amexequities.imbalancesfeed.xdp.v2.2.a.uppercollarcalculate", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.experts.undecoded = ProtoExpert.new("nyse.amexequities.imbalancesfeed.xdp.v2.2.a.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.experts.trailing_bytes = ProtoExpert.new("nyse.amexequities.imbalancesfeed.xdp.v2.2.a.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.experts.message_size_too_small = ProtoExpert.new("nyse.amexequities.imbalancesfeed.xdp.v2.2.a.messagesizetoosmall", "Message Size too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.experts.uncounted = ProtoExpert.new("nyse.amexequities.imbalancesfeed.xdp.v2.2.a.uncounted", "Bytes remain past the entries the count states", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Nyse AmexEquities ImbalancesFeed Xdp 2.2.a Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp_format = 3

-- Prev Close Price Calculate format (true = decimal-scaled, false = raw mantissa)
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.format_decimals = true


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nyse AmexEquities ImbalancesFeed Xdp 2.2.a Element Dissection Options
show.records = true
show.structs = true
show.application_messages = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Nyse AmexEquities ImbalancesFeed Xdp 2.2.a Show Options
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.resolve_records = Pref.bool("Symbol Index Mapping Message", show.records, "Cache records and resolve cross-packet lookups")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs_changed()

  -- Check if preferences have changed
  if show.records ~= omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.resolve_records then
    show.records = omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.resolve_records
  end
  if show.application_messages ~= omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.show_application_messages then
    show.application_messages = omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.show_application_messages
  end
  if show.headers ~= omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.show_headers then
    show.headers = omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.show_headers
  end
  if show.padding ~= omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.show_padding then
    show.padding = omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.show_padding
  end
  if show.structs ~= omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.show_structs then
    show.structs = omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.show_structs
  end
  if show.indexes ~= omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.show_indexes then
    show.indexes = omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.show_indexes
  end
  if nyse_amexequities_imbalancesfeed_xdp_v2_2_a.format_decimals ~= omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.format_decimals then
    nyse_amexequities_imbalancesfeed_xdp_v2_2_a.format_decimals = omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.format_decimals
  end
  if nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp_format ~= omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.timestamp_format then
    nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp_format = omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prefs.timestamp_format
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
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.conversation = {}
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.conversation.data = function(packet)
  local key = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.conversation.key(packet)
  local data = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.conversation.flows[key]
  if data == nil then
    data = { source_time = { last = nil, frames = {} }, price_scale_code = { last = nil, frames = {} }, symbol_index_mapping_message = {} }
    nyse_amexequities_imbalancesfeed_xdp_v2_2_a.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.conversation.current = nil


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
-- Nyse AmexEquities ImbalancesFeed Xdp 2.2.a Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Auction Status: Indicates whether the auction will run

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_status = {}

-- Size: Auction Status
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_status.size = 1

-- Parse: Auction Status
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_status.parse = TvbRange.uint

-- Display: Auction Status
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_status.labels = {
  [0] = "Auction Status: Will Run Open Close (0)",
  [1] = "Auction Status: Will Run Interest (1)",
  [2] = "Auction Status: Will Not Run Imbalance (2)",
  [3] = "Auction Status: Will Not Run Transition To Closing (3)",
}

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_status.display = function(value)
  return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_status.labels[value] or "Auction Status: Unknown("..value..")"
end

-- Dissect: Auction Status
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_status.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_status.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.auction_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Time: Projected Auction Time (hhmm)

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_time = {}

-- Size: Auction Time
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_time.size = 2

-- Parse: Auction Time
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_time.parse = TvbRange.le_uint

-- Display: Auction Time
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_time.display = function(value)
  local hour = math.floor(value / 100)
  local minute = value % 100

  return string.format("Auction Time: %02d:%02d", hour, minute)
end

-- Dissect: Auction Time
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_time.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_time.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.auction_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: Type of auction

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_type = {}

-- Size: Auction Type
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_type.size = 1

-- Display: Auction Type
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Auction Type: No Value"
  end

  if value == "O" then
    return "Auction Type: Early Opening (O)"
  end
  if value == "M" then
    return "Auction Type: Core Opening (M)"
  end
  if value == "H" then
    return "Auction Type: Reopening (H)"
  end
  if value == "C" then
    return "Auction Type: Closing (C)"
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
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Begin Seq Num: The beginning sequence number of the range of messages to be retransmitted.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.begin_seq_num = {}

-- Size: Begin Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.begin_seq_num.size = 4

-- Parse: Begin Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.begin_seq_num.parse = TvbRange.le_uint

-- Display: Begin Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.begin_seq_num.display = function(value)
  return "Begin Seq Num: "..value
end

-- Dissect: Begin Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.begin_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.begin_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.begin_seq_num.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.begin_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.begin_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Channel Id: The ID of the multicast channel over which the packet was sent.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.channel_id = {}

-- Size: Channel Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.channel_id.size = 1

-- Parse: Channel Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.channel_id.parse = TvbRange.uint

-- Display: Channel Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.channel_id.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.channel_id.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.channel_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Only Clearing Price

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.closing_only_clearing_price = {}

-- Size: Closing Only Clearing Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.closing_only_clearing_price.size = 4

-- Parse: Closing Only Clearing Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.closing_only_clearing_price.parse = TvbRange.le_uint

-- Display: Closing Only Clearing Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.closing_only_clearing_price.display = function(value)
  return "Closing Only Clearing Price: "..value
end

-- Dissect: Closing Only Clearing Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.closing_only_clearing_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.closing_only_clearing_price.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.closing_only_clearing_price.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.closing_only_clearing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.closing_only_clearing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Continuous Book Clearing Price

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.continuous_book_clearing_price = {}

-- Size: Continuous Book Clearing Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.continuous_book_clearing_price.size = 4

-- Parse: Continuous Book Clearing Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.continuous_book_clearing_price.parse = TvbRange.le_uint

-- Display: Continuous Book Clearing Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.continuous_book_clearing_price.display = function(value)
  return "Continuous Book Clearing Price: "..value
end

-- Dissect: Continuous Book Clearing Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.continuous_book_clearing_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.continuous_book_clearing_price.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.continuous_book_clearing_price.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.continuous_book_clearing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.continuous_book_clearing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Refresh Pkt: The current refresh packet in the update

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.current_refresh_pkt = {}

-- Size: Current Refresh Pkt
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.current_refresh_pkt.size = 2

-- Parse: Current Refresh Pkt
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.current_refresh_pkt.parse = TvbRange.le_uint

-- Display: Current Refresh Pkt
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.current_refresh_pkt.display = function(value)
  return "Current Refresh Pkt: "..value
end

-- Dissect: Current Refresh Pkt
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.current_refresh_pkt.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.current_refresh_pkt.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.current_refresh_pkt.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.current_refresh_pkt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.current_refresh_pkt, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Delivery Flag: A flag that indicates whether this is an original, retransmitted, or ‘replayed’
-- message.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.delivery_flag = {}

-- Size: Delivery Flag
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.delivery_flag.size = 1

-- Parse: Delivery Flag
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.delivery_flag.parse = TvbRange.uint

-- Display: Delivery Flag
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.delivery_flag.labels = {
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

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.delivery_flag.display = function(value)
  return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.delivery_flag.labels[value] or "Delivery Flag: Unknown("..value..")"
end

-- Dissect: Delivery Flag
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.delivery_flag.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.delivery_flag.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.delivery_flag.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.delivery_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.delivery_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Seq Num: The end sequence number of the range of messages to be retransmitted.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.end_seq_num = {}

-- Size: End Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.end_seq_num.size = 4

-- Parse: End Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.end_seq_num.parse = TvbRange.le_uint

-- Display: End Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.end_seq_num.display = function(value)
  return "End Seq Num: "..value
end

-- Dissect: End Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.end_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.end_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.end_seq_num.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.end_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.end_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exchange Code: For listed equity markets, the market where this symbol is listed

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.exchange_code = {}

-- Size: Exchange Code
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.exchange_code.size = 1

-- Display: Exchange Code
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.exchange_code.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Exchange Code: No Value"
  end

  return "Exchange Code: "..value
end

-- Dissect: Exchange Code
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.exchange_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.exchange_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.exchange_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.exchange_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Freeze Status

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.freeze_status = {}

-- Size: Freeze Status
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.freeze_status.size = 1

-- Parse: Freeze Status
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.freeze_status.parse = TvbRange.uint

-- Display: Freeze Status
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.freeze_status.labels = {
  [0] = "Freeze Status: No Imbalance Freeze (0)",
  [1] = "Freeze Status: Imbalance Freeze (1)",
}

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.freeze_status.display = function(value)
  return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.freeze_status.labels[value] or "Freeze Status: Unknown("..value..")"
end

-- Dissect: Freeze Status
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.freeze_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.freeze_status.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.freeze_status.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.freeze_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.freeze_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Halt Condition: Halt condition indicator

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.halt_condition = {}

-- Size: Halt Condition
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.halt_condition.size = 1

-- Display: Halt Condition
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.halt_condition.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Halt Condition: No Value"
  end

  return "Halt Condition: "..value
end

-- Dissect: Halt Condition
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.halt_condition.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.halt_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.halt_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.halt_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Side: The side of the TotalImbalanceQty

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.imbalance_side = {}

-- Size: Imbalance Side
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.imbalance_side.size = 1

-- Display: Imbalance Side
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.imbalance_side.display = function(value)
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
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.imbalance_side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.imbalance_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.imbalance_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.imbalance_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Match Price: For Pillar-powered markets, the price that has the highest executable
-- volume of auction-eligible shares, subject to auction collars.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.indicative_match_price = {}

-- Size: Indicative Match Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.indicative_match_price.size = 4

-- Parse: Indicative Match Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.indicative_match_price.parse = TvbRange.le_uint

-- Display: Indicative Match Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.indicative_match_price.display = function(value)
  return "Indicative Match Price: "..value
end

-- Dissect: Indicative Match Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.indicative_match_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.indicative_match_price.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.indicative_match_price.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.indicative_match_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.indicative_match_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Seq Num: The last sequence number sent on the channel for any symbol. The refresh is the
-- state of the order book as of this sequence number.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.last_seq_num = {}

-- Size: Last Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.last_seq_num.size = 4

-- Parse: Last Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.last_seq_num.parse = TvbRange.le_uint

-- Display: Last Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.last_seq_num.display = function(value)
  return "Last Seq Num: "..value
end

-- Dissect: Last Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.last_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.last_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.last_seq_num.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.last_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.last_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Symbol Seq Num: The last symbol sequence number sent for this symbol. The refresh is the
-- symbol state of this symbol as of this symbol sequence number.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.last_symbol_seq_num = {}

-- Size: Last Symbol Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.last_symbol_seq_num.size = 4

-- Parse: Last Symbol Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.last_symbol_seq_num.parse = TvbRange.le_uint

-- Display: Last Symbol Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.last_symbol_seq_num.display = function(value)
  return "Last Symbol Seq Num: "..value
end

-- Dissect: Last Symbol Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.last_symbol_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.last_symbol_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.last_symbol_seq_num.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.last_symbol_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.last_symbol_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Size: Round lot size in shares.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lot_size = {}

-- Size: Lot Size
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lot_size.size = 2

-- Parse: Lot Size
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lot_size.parse = TvbRange.le_uint

-- Display: Lot Size
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lot_size.display = function(value)
  return "Lot Size: "..value
end

-- Dissect: Lot Size
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lot_size.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lot_size.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Collar: If the IndicativeMatchPrice is not strictly between the UpperCollar and the
-- LowerCollar, special auction rules apply.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lower_collar = {}

-- Size: Lower Collar
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lower_collar.size = 4

-- Parse: Lower Collar
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lower_collar.parse = TvbRange.le_uint

-- Display: Lower Collar
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lower_collar.display = function(value)
  return "Lower Collar: "..value
end

-- Dissect: Lower Collar
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lower_collar.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lower_collar.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lower_collar.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lower_collar.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.lower_collar, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Id: ID of the Originating Market

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_id = {}

-- Size: Market Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_id.size = 2

-- Parse: Market Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_id.parse = TvbRange.le_uint

-- Display: Market Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_id.display = function(value)
  return "Market Id: "..value
end

-- Dissect: Market Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_id.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_id.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.market_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Imbalance Qty: For Pillar-powered markets, the total market order imbalance quantity at
-- the Indicative Match Price. For NYSE, unused and defaulted to 0.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_imbalance_qty = {}

-- Size: Market Imbalance Qty
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_imbalance_qty.size = 4

-- Parse: Market Imbalance Qty
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_imbalance_qty.parse = TvbRange.le_uint

-- Display: Market Imbalance Qty
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_imbalance_qty.display = function(value)
  return "Market Imbalance Qty: "..value
end

-- Dissect: Market Imbalance Qty
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_imbalance_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_imbalance_qty.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_imbalance_qty.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_imbalance_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.market_imbalance_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market State: The current Market State, which this msg updates if the Security Status field
-- contains a Market State Code.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_state = {}

-- Size: Market State
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_state.size = 1

-- Display: Market State
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_state.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Market State: No Value"
  end

  return "Market State: "..value
end

-- Dissect: Market State
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_state.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_state.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.market_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: The number of messages in this packet

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_count = {}

-- Size: Message Count
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_count.size = 1

-- Parse: Message Count
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_count.parse = TvbRange.uint

-- Display: Message Count
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_count.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_count.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Size: The size of this message in bytes

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_size = {}

-- Size: Message Size
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_size.size = 2

-- Parse: Message Size
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_size.parse = TvbRange.le_uint

-- Display: Message Size
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_size.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_size.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.message_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: The type of this message

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_type = {}

-- Size: Message Type
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_type.size = 2

-- Parse: Message Type
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_type.parse = TvbRange.le_uint

-- Display: Message Type
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_type.labels = {
  [1] = "Message Type: Sequence Number Reset Message (1)",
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
  [105] = "Message Type: Imbalance Message (105)",
}

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_type.display = function(value)
  return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_type.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_type.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpv: The minimum increment for a trade price, in 100ths of a cent. Typically 1, or $0.0001, but
-- for some Tick Pilot stocks, can be 500, or $0.05.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.mpv = {}

-- Size: Mpv
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.mpv.size = 2

-- Parse: Mpv
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.mpv.parse = TvbRange.le_uint

-- Display: Mpv
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.mpv.display = function(value)
  return "Mpv: "..value
end

-- Dissect: Mpv
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.mpv.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.mpv.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.mpv.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.mpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.mpv, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: The nanosecond offset from the Send Time

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.nanoseconds = {}

-- Size: Nanoseconds
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.nanoseconds.size = 4

-- Parse: Nanoseconds
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.nanoseconds.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.nanoseconds.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Next Source Seq Num: The sequence number in the next message for this symbol

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.next_source_seq_num = {}

-- Size: Next Source Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.next_source_seq_num.size = 4

-- Parse: Next Source Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.next_source_seq_num.parse = TvbRange.le_uint

-- Display: Next Source Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.next_source_seq_num.display = function(value)
  return "Next Source Seq Num: "..value
end

-- Dissect: Next Source Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.next_source_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.next_source_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.next_source_seq_num.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.next_source_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.next_source_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num Extensions: Number of times the halt period has been extended

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.num_extensions = {}

-- Size: Num Extensions
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.num_extensions.size = 1

-- Parse: Num Extensions
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.num_extensions.parse = TvbRange.uint

-- Display: Num Extensions
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.num_extensions.display = function(value)
  return "Num Extensions: "..value
end

-- Dissect: Num Extensions
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.num_extensions.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.num_extensions.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.num_extensions.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.num_extensions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.num_extensions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Size: The size of the packet in bytes, including this 16 byte packet header

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet_size = {}

-- Size: Packet Size
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet_size.size = 2

-- Parse: Packet Size
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet_size.parse = TvbRange.le_uint

-- Display: Packet Size
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet_size.display = function(value)
  return "Packet Size: "..value
end

-- Dissect: Packet Size
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet_size.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet_size.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet_size.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.packet_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Paired Qty: For Pillar-powered markets, the number of shares paired off at the Indicative Match
-- Price. For NYSE, the number of shares paired off at the Reference Price, truncated to the nearest
-- round lot quantity.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.paired_qty = {}

-- Size: Paired Qty
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.paired_qty.size = 4

-- Parse: Paired Qty
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.paired_qty.parse = TvbRange.le_uint

-- Display: Paired Qty
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.paired_qty.display = function(value)
  return "Paired Qty: "..value
end

-- Dissect: Paired Qty
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.paired_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.paired_qty.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.paired_qty.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.paired_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.paired_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prev Close Price: The previous day’s closing price for this security.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_price = {}

-- Size: Prev Close Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_price.size = 4

-- Parse: Prev Close Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_price.parse = TvbRange.le_uint

-- Display: Prev Close Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_price.display = function(value)
  return "Prev Close Price: "..value
end

-- Dissect: Prev Close Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_price.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_price.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.prev_close_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prev Close Volume: The previous day’s closing volume for the security.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_volume = {}

-- Size: Prev Close Volume
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_volume.size = 4

-- Parse: Prev Close Volume
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_volume.parse = TvbRange.le_uint

-- Display: Prev Close Volume
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_volume.display = function(value)
  return "Prev Close Volume: "..value
end

-- Dissect: Prev Close Volume
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_volume.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_volume.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.prev_close_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price 1: Default value is 0

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_1 = {}

-- Size: Price 1
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_1.size = 4

-- Parse: Price 1
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_1.parse = TvbRange.le_uint

-- Display: Price 1
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_1.display = function(value)
  return "Price 1: "..value
end

-- Dissect: Price 1
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_1.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_1.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.price_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price 2: Default value is 0

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_2 = {}

-- Size: Price 2
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_2.size = 4

-- Parse: Price 2
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_2.parse = TvbRange.le_uint

-- Display: Price 2
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_2.display = function(value)
  return "Price 2: "..value
end

-- Dissect: Price 2
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_2.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_2.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.price_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Resolution: All Penny, Penny/Nickel, Nickel/Dime

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_resolution = {}

-- Size: Price Resolution
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_resolution.size = 1

-- Parse: Price Resolution
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_resolution.parse = TvbRange.uint

-- Display: Price Resolution
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_resolution.display = function(value)
  return "Price Resolution: "..value
end

-- Dissect: Price Resolution
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_resolution.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_resolution.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_resolution.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_resolution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.price_resolution, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Scale Code: Specifies placement of the decimal point in price fields for this security.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_scale_code = {}

-- Size: Price Scale Code
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_scale_code.size = 1

-- Parse: Price Scale Code
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_scale_code.parse = TvbRange.uint

-- Store: Price Scale Code
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_scale_code.current = nil

-- Generated: Price Scale Code
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_scale_code.generated = function(value, range, packet, parent)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_scale_code.display(value)
  local price_scale_code = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.price_scale_code, range, value, display)
  tree.set_generated(price_scale_code)
end

-- Display: Price Scale Code
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_scale_code.display = function(value)
  return "Price Scale Code: "..value
end

-- Dissect: Price Scale Code
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_scale_code.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_scale_code.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_scale_code.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_scale_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.price_scale_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Id: The unique ID for this NYSE feed listed in the feed’s client specification.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.product_id = {}

-- Size: Product Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.product_id.size = 1

-- Parse: Product Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.product_id.parse = TvbRange.uint

-- Display: Product Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.product_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.product_id.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.product_id.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.product_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price: See Information on Auctions for details

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reference_price = {}

-- Size: Reference Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reference_price.size = 4

-- Parse: Reference Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reference_price.parse = TvbRange.le_uint

-- Display: Reference Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Dissect: Reference Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reference_price.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reference_price.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Request Seq Num: The sequence number of the request message sent by the client.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.request_seq_num = {}

-- Size: Request Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.request_seq_num.size = 4

-- Parse: Request Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.request_seq_num.parse = TvbRange.le_uint

-- Display: Request Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.request_seq_num.display = function(value)
  return "Request Seq Num: "..value
end

-- Dissect: Request Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.request_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.request_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.request_seq_num.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.request_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.request_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: This field is reserved for future use

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_1 = {}

-- Size: Reserved 1
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_1.size = 1

-- Parse: Reserved 1
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_1.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_1.parse(range):tohex(false, " ")
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 2: Reserved for future use. Disregard any content.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_2 = {}

-- Size: Reserved 2
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_2.size = 2

-- Parse: Reserved 2
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_2.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_2.parse(range):tohex(false, " ")
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Future use. Any field content should be ignored.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_4 = {}

-- Size: Reserved 4
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_4.size = 4

-- Parse: Reserved 4
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_4.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_4.parse(range):tohex(false, " ")
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Retransmit Method: The delivery method for the requested symbol index mapping information.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.retransmit_method = {}

-- Size: Retransmit Method
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.retransmit_method.size = 1

-- Parse: Retransmit Method
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.retransmit_method.parse = TvbRange.uint

-- Display: Retransmit Method
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.retransmit_method.display = function(value)
  return "Retransmit Method: "..value
end

-- Dissect: Retransmit Method
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.retransmit_method.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.retransmit_method.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.retransmit_method.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.retransmit_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.retransmit_method, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot: Round Lots Accepted

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.round_lot = {}

-- Size: Round Lot
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.round_lot.size = 1

-- Display: Round Lot
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.round_lot.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Round Lot: No Value"
  end

  return "Round Lot: "..value
end

-- Dissect: Round Lot
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.round_lot.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.round_lot.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.round_lot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.round_lot, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: The time when this packet was published to the multicast channel, in seconds since Jan
-- 1, 1970 00:00:00 UTC.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.seconds = {}

-- Size: Seconds
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.seconds.size = 4

-- Parse: Seconds
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.seconds.parse = TvbRange.le_uint

-- Dissect: Seconds
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.seconds.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.seconds.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.seconds
  if nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp_format == 3 then field = omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Security Status: The new status that this security is transitioning to.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_status = {}

-- Size: Security Status
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_status.size = 1

-- Display: Security Status
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Status: No Value"
  end

  return "Security Status: "..value
end

-- Dissect: Security Status
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.security_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Type: Type of Security used by Arca, National and American

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_type = {}

-- Size: Security Type
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_type.size = 1

-- Display: Security Type
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Type: No Value"
  end

  return "Security Type: "..value
end

-- Dissect: Security Type
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_type.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: The message sequence number of the first message in this packet

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.sequence_number = {}

-- Size: Sequence Number
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.sequence_number.size = 4

-- Parse: Sequence Number
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.sequence_number.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.sequence_number.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session State: Unused. Defaulted to 0x00.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.session_state = {}

-- Size: Session State
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.session_state.size = 1

-- Display: Session State
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.session_state.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Session State: No Value"
  end

  return "Session State: "..value
end

-- Dissect: Session State
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.session_state.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.session_state.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.session_state.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Session State: No Value"
  end

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.session_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Significant Imbalance: For Auction Types=C or P in NYSE-listed symbols. Using historical closing
-- data for each symbol,NYSE will set this indicator if the Continuous Book Clearing Price is more
-- than a ‘significant’ range away from the Reference Price.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.significant_imbalance = {}

-- Size: Significant Imbalance
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.significant_imbalance.size = 1

-- Display: Significant Imbalance
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.significant_imbalance.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Significant Imbalance: No Value"
  end

  if value == " " then
    return "Significant Imbalance: Not Significant (<whitespace>)"
  end
  if value == "Y" then
    return "Significant Imbalance: Significant (Y)"
  end

  return "Significant Imbalance: Unknown("..value..")"
end

-- Dissect: Significant Imbalance
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.significant_imbalance.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.significant_imbalance.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.significant_imbalance.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.significant_imbalance, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source Id: The ID of the client requesting this retransmission . This field is up to 9
-- characters, null terminated.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_id = {}

-- Size: Source Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_id.size = 10

-- Display: Source Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Source Id: No Value"
  end

  return "Source Id: "..value
end

-- Dissect: Source Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_id.size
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

  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.source_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source Time: The time when this msg was generated in the order book, in seconds since Jan 1, 1970
-- 00:00:00 UTC.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time = {}

-- Size: Source Time
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.size = 4

-- Parse: Source Time
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.parse = TvbRange.le_uint

-- Store: Source Time
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.current = nil

-- Generated: Source Time
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.source_time
  if nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp_format == 3 then field = omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.source_time_utc end
  local source_time = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(source_time)
end

-- Dissect: Source Time
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.source_time
  if nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp_format == 3 then field = omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.source_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Source Time Ns: The nanosecond offset from the SourceTime

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time_ns = {}

-- Size: Source Time Ns
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time_ns.size = 4

-- Parse: Source Time Ns
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time_ns.parse = TvbRange.le_uint

-- Display: Source Time Ns
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time_ns.display = function(value)
  return "Source Time Ns: "..value
end

-- Dissect: Source Time Ns
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time_ns.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time_ns.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time_ns.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time_ns.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.source_time_ns, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ssr Filing Price: For NYSE, the price at which Sell Short interest in the opening auction will be
-- filed if a Sell Short Restriction is in effect for the security.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_filing_price = {}

-- Size: Ssr Filing Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_filing_price.size = 4

-- Parse: Ssr Filing Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_filing_price.parse = TvbRange.le_uint

-- Display: Ssr Filing Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_filing_price.display = function(value)
  return "Ssr Filing Price: "..value
end

-- Dissect: Ssr Filing Price
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_filing_price.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_filing_price.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_filing_price.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_filing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.ssr_filing_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ssr State: The current SSR state, which this msg updates if the Security Status field contains an
-- SSR Code. Valid

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_state = {}

-- Size: Ssr State
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_state.size = 1

-- Display: Ssr State
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_state.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ssr State: No Value"
  end

  return "Ssr State: "..value
end

-- Dissect: Ssr State
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_state.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_state.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.ssr_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ssr Triggering Exchange Id: This field is only populated when securityStatus = A and this
-- security is listed on this exchange. Otherwise it is defaulted to 0x20.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_triggering_exchange_id = {}

-- Size: Ssr Triggering Exchange Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_triggering_exchange_id.size = 1

-- Display: Ssr Triggering Exchange Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_triggering_exchange_id.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ssr Triggering Exchange Id: No Value"
  end

  return "Ssr Triggering Exchange Id: "..value
end

-- Dissect: Ssr Triggering Exchange Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_triggering_exchange_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_triggering_exchange_id.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_triggering_exchange_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.ssr_triggering_exchange_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ssr Triggering Volume: This field is only populated when securityStatus = A and this security is
-- listed on this exchange

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_triggering_volume = {}

-- Size: Ssr Triggering Volume
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_triggering_volume.size = 4

-- Parse: Ssr Triggering Volume
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_triggering_volume.parse = TvbRange.le_uint

-- Display: Ssr Triggering Volume
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_triggering_volume.display = function(value)
  return "Ssr Triggering Volume: "..value
end

-- Dissect: Ssr Triggering Volume
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_triggering_volume.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_triggering_volume.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_triggering_volume.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_triggering_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.ssr_triggering_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status: The reason why the request was rejected.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.status = {}

-- Size: Status
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.status.size = 1

-- Display: Status
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Status: No Value"
  end

  return "Status: "..value
end

-- Dissect: Status
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.status.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Null-terminated ASCII symbol in NYSE Symbology.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol = {}

-- Size: Symbol
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol.size = 11

-- Display: Symbol
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol.size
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

  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Index: The unique ID of this symbol for all products within this market. This ID cannot be
-- used to cross reference a security between markets.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index = {}

-- Size: Symbol Index
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.size = 4

-- Parse: Symbol Index
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.parse = TvbRange.le_uint

-- Lookup: Symbol Index
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.lookup = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.display(value, buffer, offset, packet, parent)

  if not show.records then
    nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_message.current = nil
    tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.symbol_index, range, value, display)

    return offset + length, value
  end

  -- Lookup Symbol Index Mapping Message record
  local record = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.conversation.current.symbol_index_mapping_message[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_message.current = record

  local field_tree = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.symbol_index, range, value, display)

  if record ~= nil then
    if record.symbol ~= nil then
      local entry_symbol = tree.add(field_tree, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.symbol, record.symbol)
      tree.set_generated(entry_symbol)
    end
    if record.price_scale_code ~= nil then
      local entry_price_scale_code = tree.add(field_tree, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.price_scale_code, record.price_scale_code)
      tree.set_generated(entry_price_scale_code)
    end
  end

  return offset + length, value, record
end

-- Display: Symbol Index
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.display = function(value)
  return "Symbol Index: "..value
end

-- Dissect: Symbol Index
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.symbol_index, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Seq Num: The unique ID of this message in the sequence of messages published for this
-- specific symbol.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_seq_num = {}

-- Size: Symbol Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_seq_num.size = 4

-- Parse: Symbol Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_seq_num.parse = TvbRange.le_uint

-- Display: Symbol Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_seq_num.display = function(value)
  return "Symbol Seq Num: "..value
end

-- Dissect: Symbol Seq Num
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_seq_num.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_seq_num.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.symbol_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Id: ID of the Originating matching engine server.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.system_id = {}

-- Size: System Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.system_id.size = 1

-- Parse: System Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.system_id.parse = TvbRange.uint

-- Display: System Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.system_id.display = function(value)
  return "System Id: "..value
end

-- Dissect: System Id
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.system_id.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.system_id.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.system_id.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.system_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.system_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time: Format : HHMMSSmmm (mmm = milliseconds)

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.time = {}

-- Size: Time
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.time.size = 4

-- Parse: Time
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.time.parse = TvbRange.le_uint

-- Display: Time
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.time.display = function(value)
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
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.time.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.time.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.time.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Imbalance Qty: For Pillar-powered markets, the total imbalance quantity at the Indicative
-- Match Price.For NYSE, the total imbalance quantity at the Reference Price, truncated to the round
-- lot.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.total_imbalance_qty = {}

-- Size: Total Imbalance Qty
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.total_imbalance_qty.size = 4

-- Parse: Total Imbalance Qty
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.total_imbalance_qty.parse = TvbRange.le_uint

-- Display: Total Imbalance Qty
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.total_imbalance_qty.display = function(value)
  return "Total Imbalance Qty: "..value
end

-- Dissect: Total Imbalance Qty
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.total_imbalance_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.total_imbalance_qty.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.total_imbalance_qty.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.total_imbalance_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.total_imbalance_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Refresh Pkts: The total number of refresh packets you should expect in the update

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.total_refresh_pkts = {}

-- Size: Total Refresh Pkts
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.total_refresh_pkts.size = 2

-- Parse: Total Refresh Pkts
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.total_refresh_pkts.parse = TvbRange.le_uint

-- Display: Total Refresh Pkts
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.total_refresh_pkts.display = function(value)
  return "Total Refresh Pkts: "..value
end

-- Dissect: Total Refresh Pkts
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.total_refresh_pkts.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.total_refresh_pkts.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.total_refresh_pkts.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.total_refresh_pkts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.total_refresh_pkts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit Of Trade: This field specifies the security Unit of Trade in shares. Valid values are 1, 10,
-- 50 and 100

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unit_of_trade = {}

-- Size: Unit Of Trade
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unit_of_trade.size = 2

-- Parse: Unit Of Trade
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unit_of_trade.parse = TvbRange.le_uint

-- Display: Unit Of Trade
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unit_of_trade.display = function(value)
  return "Unit Of Trade: "..value
end

-- Dissect: Unit Of Trade
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unit_of_trade.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unit_of_trade.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unit_of_trade.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unit_of_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.unit_of_trade, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unpaired Qty: For NYSE only, during the ClosingAuction,the number of unpaired shares priced at or
-- better than the Reference Price. For non-NYSE markets,0.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unpaired_qty = {}

-- Size: Unpaired Qty
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unpaired_qty.size = 4

-- Parse: Unpaired Qty
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unpaired_qty.parse = TvbRange.le_uint

-- Display: Unpaired Qty
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unpaired_qty.display = function(value)
  return "Unpaired Qty: "..value
end

-- Dissect: Unpaired Qty
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unpaired_qty.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unpaired_qty.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unpaired_qty.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unpaired_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.unpaired_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unpaired Side: The side of the Unpaired Qty

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unpaired_side = {}

-- Size: Unpaired Side
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unpaired_side.size = 1

-- Display: Unpaired Side
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unpaired_side.display = function(value)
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
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unpaired_side.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unpaired_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unpaired_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.unpaired_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper Collar: If the IndicativeMatchPrice is not strictly between the UpperCollar and the
-- LowerCollar, special auction rules apply.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.upper_collar = {}

-- Size: Upper Collar
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.upper_collar.size = 4

-- Parse: Upper Collar
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.upper_collar.parse = TvbRange.le_uint

-- Display: Upper Collar
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.upper_collar.display = function(value)
  return "Upper Collar: "..value
end

-- Dissect: Upper Collar
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.upper_collar.dissect = function(buffer, offset, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.upper_collar.size
  local range = buffer(offset, length)
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.upper_collar.parse(range)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.upper_collar.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.upper_collar, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Only Clearing Price Calculate

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.closing_only_clearing_price_calculate = {}

-- Display: Closing Only Clearing Price Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.closing_only_clearing_price_calculate.display = function(value)
  return "Closing Only Clearing Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Closing Only Clearing Price Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.closing_only_clearing_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.closing_only_clearing_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.closing_only_clearing_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.closing_only_clearing_price_calculate, range, value, display)
  local mantissa_display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.closing_only_clearing_price.display(mantissa)

  tree.add(field_tree, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.closing_only_clearing_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Closing Only Clearing Price Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.closing_only_clearing_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_amexequities_imbalancesfeed_xdp_v2_2_a.format_decimals then
    local record = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.closing_only_clearing_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.closing_only_clearing_price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Continuous Book Clearing Price Calculate

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.continuous_book_clearing_price_calculate = {}

-- Display: Continuous Book Clearing Price Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.continuous_book_clearing_price_calculate.display = function(value)
  return "Continuous Book Clearing Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Continuous Book Clearing Price Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.continuous_book_clearing_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.continuous_book_clearing_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.continuous_book_clearing_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.continuous_book_clearing_price_calculate, range, value, display)
  local mantissa_display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.continuous_book_clearing_price.display(mantissa)

  tree.add(field_tree, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.continuous_book_clearing_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Continuous Book Clearing Price Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.continuous_book_clearing_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_amexequities_imbalancesfeed_xdp_v2_2_a.format_decimals then
    local record = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.continuous_book_clearing_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.continuous_book_clearing_price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Indicative Match Price Calculate

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.indicative_match_price_calculate = {}

-- Display: Indicative Match Price Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.indicative_match_price_calculate.display = function(value)
  return "Indicative Match Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Indicative Match Price Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.indicative_match_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.indicative_match_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.indicative_match_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.indicative_match_price_calculate, range, value, display)
  local mantissa_display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.indicative_match_price.display(mantissa)

  tree.add(field_tree, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.indicative_match_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Indicative Match Price Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.indicative_match_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_amexequities_imbalancesfeed_xdp_v2_2_a.format_decimals then
    local record = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.indicative_match_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.indicative_match_price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Lower Collar Calculate

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lower_collar_calculate = {}

-- Display: Lower Collar Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lower_collar_calculate.display = function(value)
  return "Lower Collar Calculate: " .. string.format("%.15g", value)
end

-- Composite: Lower Collar Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lower_collar_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lower_collar.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lower_collar_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.lower_collar_calculate, range, value, display)
  local mantissa_display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lower_collar.display(mantissa)

  tree.add(field_tree, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.lower_collar, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Lower Collar Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lower_collar_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_amexequities_imbalancesfeed_xdp_v2_2_a.format_decimals then
    local record = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lower_collar_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lower_collar.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Prev Close Price Calculate

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_price_calculate = {}

-- Display: Prev Close Price Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_price_calculate.display = function(value)
  return "Prev Close Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Prev Close Price Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_price_calculate.composite = function(buffer, offset, stored_price_scale_code, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ stored_price_scale_code)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.prev_close_price_calculate, range, value, display)
  local mantissa_display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_price.display(mantissa)

  tree.add(field_tree, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.prev_close_price, range, mantissa, mantissa_display)

  local stored_price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(stored_price_scale_code))
  tree.set_generated(stored_price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Prev Close Price Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_amexequities_imbalancesfeed_xdp_v2_2_a.format_decimals then
    local stored_price_scale_code = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_scale_code.current

    if stored_price_scale_code ~= nil then
      return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_price_calculate.composite(buffer, offset, stored_price_scale_code, packet, parent)
    end
  end

  return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Price 1 Calculate

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_1_calculate = {}

-- Display: Price 1 Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_1_calculate.display = function(value)
  return "Price 1 Calculate: " .. string.format("%.15g", value)
end

-- Composite: Price 1 Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_1_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_1.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_1_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.price_1_calculate, range, value, display)
  local mantissa_display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_1.display(mantissa)

  tree.add(field_tree, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.price_1, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Price 1 Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_1_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_amexequities_imbalancesfeed_xdp_v2_2_a.format_decimals then
    local record = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_1_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_1.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Price 2 Calculate

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_2_calculate = {}

-- Display: Price 2 Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_2_calculate.display = function(value)
  return "Price 2 Calculate: " .. string.format("%.15g", value)
end

-- Composite: Price 2 Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_2_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_2.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_2_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.price_2_calculate, range, value, display)
  local mantissa_display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_2.display(mantissa)

  tree.add(field_tree, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.price_2, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Price 2 Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_2_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_amexequities_imbalancesfeed_xdp_v2_2_a.format_decimals then
    local record = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_2_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_2.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Reference Price Calculate

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reference_price_calculate = {}

-- Display: Reference Price Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reference_price_calculate.display = function(value)
  return "Reference Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: Reference Price Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reference_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reference_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reference_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.reference_price_calculate, range, value, display)
  local mantissa_display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reference_price.display(mantissa)

  tree.add(field_tree, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.reference_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Reference Price Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reference_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_amexequities_imbalancesfeed_xdp_v2_2_a.format_decimals then
    local record = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reference_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reference_price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Timestamp

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp = {}

-- Translate: Timestamp
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp.translate = function(source_time_ns, stored_source_time)
  return UInt64.new(stored_source_time) * 1000000000 + source_time_ns
end

-- Display: Timestamp
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp.display = function(source_time_ns, stored_source_time)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_source_time + math.floor(source_time_ns / 1000000000)
  local fraction = source_time_ns % 1000000000

  local format = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp.composite = function(buffer, offset, stored_source_time, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time_ns.size
  local range = buffer(offset, length)
  local source_time_ns = range:le_uint()
  local value = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp.translate(source_time_ns, stored_source_time)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp.display(source_time_ns, stored_source_time, packet)
  parent = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.timestamp, range, value, display)

  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.generated(stored_source_time, range, packet, parent)

  display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time_ns.display(source_time_ns)
  tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.source_time_ns, range, source_time_ns, display)

  return offset + length, value
end

-- Dissect: Timestamp
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp.dissect = function(buffer, offset, packet, parent)
  if nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp_format ~= 0 then
    local stored_source_time = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.current

    if stored_source_time ~= nil then
      return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp.composite(buffer, offset, stored_source_time, packet, parent)
    end
  end

  return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time_ns.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- SSR Filing Price Calculate

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_filing_price_calculate = {}

-- Display: SSR Filing Price Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_filing_price_calculate.display = function(value)
  return "SSR Filing Price Calculate: " .. string.format("%.15g", value)
end

-- Composite: SSR Filing Price Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_filing_price_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_filing_price.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_filing_price_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.ssr_filing_price_calculate, range, value, display)
  local mantissa_display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_filing_price.display(mantissa)

  tree.add(field_tree, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.ssr_filing_price, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: SSR Filing Price Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_filing_price_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_amexequities_imbalancesfeed_xdp_v2_2_a.format_decimals then
    local record = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_filing_price_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_filing_price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Upper Collar Calculate

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.upper_collar_calculate = {}

-- Display: Upper Collar Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.upper_collar_calculate.display = function(value)
  return "Upper Collar Calculate: " .. string.format("%.15g", value)
end

-- Composite: Upper Collar Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.upper_collar_calculate.composite = function(buffer, offset, record, packet, parent)
  local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.upper_collar.size
  local range = buffer(offset, length)
  local mantissa = range:le_uint()
  local value = mantissa / (10 ^ record.price_scale_code)
  local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.upper_collar_calculate.display(value)
  local field_tree = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.upper_collar_calculate, range, value, display)
  local mantissa_display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.upper_collar.display(mantissa)

  tree.add(field_tree, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.upper_collar, range, mantissa, mantissa_display)

  local price_scale_code_entry = tree.add(field_tree, "Price Scale Code: " .. tostring(record.price_scale_code))
  tree.set_generated(price_scale_code_entry)

  return offset + length, value
end

-- Dissect: Upper Collar Calculate
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.upper_collar_calculate.dissect = function(buffer, offset, packet, parent)
  if nyse_amexequities_imbalancesfeed_xdp_v2_2_a.format_decimals then
    local record = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_message.current
    if record ~= nil and record.price_scale_code ~= nil then
      return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.upper_collar_calculate.composite(buffer, offset, record, packet, parent)
    end
  end

  return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.upper_collar.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Nyse AmexEquities ImbalancesFeed Xdp 2.2.a
-----------------------------------------------------------------------

-- ***********************************************************************
-- Imbalance Message: Imbalance messages are sent periodically during auctions to update price and
-- volume information. If there is no change to the calculated fields, no message will be generated.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.imbalance_message = {}

-- Size: Imbalance Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.imbalance_message.size =
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time_ns.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_seq_num.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reference_price.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.paired_qty.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.total_imbalance_qty.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_imbalance_qty.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_time.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_type.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.imbalance_side.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.continuous_book_clearing_price.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.closing_only_clearing_price.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_filing_price.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.indicative_match_price.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.upper_collar.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lower_collar.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_status.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.freeze_status.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.num_extensions.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unpaired_qty.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unpaired_side.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.significant_imbalance.size

-- Display: Imbalance Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.imbalance_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Imbalance Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.imbalance_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexequities_imbalancesfeed_xdp_v2_2_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Reference Price: Binary
  index, reference_price = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reference_price_calculate.dissect(buffer, index, packet, parent)

  -- Paired Qty: Binary
  index, paired_qty = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.paired_qty.dissect(buffer, index, packet, parent)

  -- Total Imbalance Qty: Binary
  index, total_imbalance_qty = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.total_imbalance_qty.dissect(buffer, index, packet, parent)

  -- Market Imbalance Qty: Binary
  index, market_imbalance_qty = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_imbalance_qty.dissect(buffer, index, packet, parent)

  -- Auction Time: Binary
  index, auction_time = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_time.dissect(buffer, index, packet, parent)

  -- Auction Type: ASCII
  index, auction_type = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_type.dissect(buffer, index, packet, parent)

  -- Imbalance Side: ASCII
  index, imbalance_side = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.imbalance_side.dissect(buffer, index, packet, parent)

  -- Continuous Book Clearing Price: Binary
  index, continuous_book_clearing_price = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.continuous_book_clearing_price_calculate.dissect(buffer, index, packet, parent)

  -- Closing Only Clearing Price: Binary
  index, closing_only_clearing_price = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.closing_only_clearing_price_calculate.dissect(buffer, index, packet, parent)

  -- Ssr Filing Price: Binary
  index, ssr_filing_price = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_filing_price_calculate.dissect(buffer, index, packet, parent)

  -- Indicative Match Price: Binary
  index, indicative_match_price = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.indicative_match_price_calculate.dissect(buffer, index, packet, parent)

  -- Upper Collar: Binary
  index, upper_collar = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.upper_collar_calculate.dissect(buffer, index, packet, parent)

  -- Lower Collar: Binary
  index, lower_collar = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lower_collar_calculate.dissect(buffer, index, packet, parent)

  -- Auction Status: Binary
  index, auction_status = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.auction_status.dissect(buffer, index, packet, parent)

  -- Freeze Status: Binary
  index, freeze_status = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.freeze_status.dissect(buffer, index, packet, parent)

  -- Num Extensions: Binary
  index, num_extensions = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.num_extensions.dissect(buffer, index, packet, parent)

  -- Unpaired Qty: Binary
  index, unpaired_qty = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unpaired_qty.dissect(buffer, index, packet, parent)

  -- Unpaired Side: ASCII
  index, unpaired_side = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unpaired_side.dissect(buffer, index, packet, parent)

  -- Significant Imbalance: ASCII
  index, significant_imbalance = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.significant_imbalance.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Imbalance Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.imbalance_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.imbalance_message, buffer(offset, 0))
    local index = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.imbalance_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.imbalance_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.imbalance_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Full Refresh Header: Sequence number fields that only the full Refresh Header carries.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.full_refresh_header = {}

-- Size: Full Refresh Header
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.full_refresh_header.size =
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.last_seq_num.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.last_symbol_seq_num.size

-- Display: Full Refresh Header
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.full_refresh_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Full Refresh Header
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.full_refresh_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Seq Num: Binary
  index, last_seq_num = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.last_seq_num.dissect(buffer, index, packet, parent)

  -- Last Symbol Seq Num: Binary
  index, last_symbol_seq_num = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.last_symbol_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Full Refresh Header
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.full_refresh_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.full_refresh_header, buffer(offset, 0))
    local index = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.full_refresh_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.full_refresh_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.full_refresh_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Refresh Header Message: The first message in each packet of refresh messages published over the
-- Refresh multicast channels is of this type.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.refresh_header_message = {}

-- Calculate size of: Refresh Header Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.refresh_header_message.size = function(buffer, offset)
  local index = 0

  index = index + nyse_amexequities_imbalancesfeed_xdp_v2_2_a.current_refresh_pkt.size

  index = index + nyse_amexequities_imbalancesfeed_xdp_v2_2_a.total_refresh_pkts.size

  local current_refresh_pkt = buffer(offset + 0, 2):le_uint()

  if current_refresh_pkt == 1 then
    index = index + nyse_amexequities_imbalancesfeed_xdp_v2_2_a.full_refresh_header.size

  end

  return index
end

-- Display: Refresh Header Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.refresh_header_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Header Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.refresh_header_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Current Refresh Pkt: Binary
  index, current_refresh_pkt = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.current_refresh_pkt.dissect(buffer, index, packet, parent)

  -- Total Refresh Pkts: Binary
  index, total_refresh_pkts = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.total_refresh_pkts.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Full Refresh Header
  local full_refresh_header = nil

  local full_refresh_header_exists = current_refresh_pkt == 1

  if full_refresh_header_exists then
    index, full_refresh_header = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.full_refresh_header.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Refresh Header Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.refresh_header_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.refresh_header_message, buffer(offset, 0))
    local index = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.refresh_header_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.refresh_header_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.refresh_header_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Status Message: This message informs clients of changes in the status of a specific
-- security, such as Trading Halts, Short Sale Restriction state changes, etc.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_status_message = {}

-- Size: Security Status Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_status_message.size =
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time_ns.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_seq_num.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_status.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.halt_condition.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_4.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_1.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_2.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_triggering_exchange_id.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_triggering_volume.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.time.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_state.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_state.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.session_state.size

-- Display: Security Status Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexequities_imbalancesfeed_xdp_v2_2_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Symbol Seq Num: Binary
  index, symbol_seq_num = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_seq_num.dissect(buffer, index, packet, parent)

  -- Security Status: ASCII
  index, security_status = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_status.dissect(buffer, index, packet, parent)

  -- Halt Condition: ASCII
  index, halt_condition = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.halt_condition.dissect(buffer, index, packet, parent)

  -- Reserved 4: reserved
  if show.padding then
    index, reserved_4 = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_4.size
  end

  -- Price 1: Binary
  index, price_1 = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_1_calculate.dissect(buffer, index, packet, parent)

  -- Price 2: Binary
  index, price_2 = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_2_calculate.dissect(buffer, index, packet, parent)

  -- Ssr Triggering Exchange Id: ASCII
  index, ssr_triggering_exchange_id = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_triggering_exchange_id.dissect(buffer, index, packet, parent)

  -- Ssr Triggering Volume: Binary
  index, ssr_triggering_volume = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_triggering_volume.dissect(buffer, index, packet, parent)

  -- Time: Binary
  index, time = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.time.dissect(buffer, index, packet, parent)

  -- Ssr State: ASCII
  index, ssr_state = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.ssr_state.dissect(buffer, index, packet, parent)

  -- Market State: ASCII
  index, market_state = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_state.dissect(buffer, index, packet, parent)

  -- Session State: ASCII
  index, session_state = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.session_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.security_status_message, buffer(offset, 0))
    local index = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Clear Message: In case of a failure and recovery of a Matching Engine or an XDP Publisher,
-- the publisher may send a full state refresh for every symbol affected. This kind of unrequested
-- refresh is preceded by a Symbol Clear message. The client should react to receipt of a Symbol
-- Clear message by clearing all state information for the specified symbol in anticipation of
-- receiving a full state refresh.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_clear_message = {}

-- Size: Symbol Clear Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_clear_message.size =
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time_ns.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.next_source_seq_num.size

-- Display: Symbol Clear Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Clear Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexequities_imbalancesfeed_xdp_v2_2_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Next Source Seq Num: Binary
  index, next_source_seq_num = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.next_source_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Clear Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.symbol_clear_message, buffer(offset, 0))
    local index = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Unavailable Message: This message will be sent over the Retransmission multicast channels
-- to inform clients of unavailability of a range of messages (or part of a range) for which they
-- may have requested a retransmission.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_unavailable_message = {}

-- Size: Message Unavailable Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_unavailable_message.size =
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.begin_seq_num.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.end_seq_num.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.product_id.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.channel_id.size

-- Display: Message Unavailable Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_unavailable_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Unavailable Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_unavailable_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq Num: Binary
  index, begin_seq_num = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary
  index, end_seq_num = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.end_seq_num.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Unavailable Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_unavailable_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.message_unavailable_message, buffer(offset, 0))
    local index = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_unavailable_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_unavailable_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_unavailable_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Refresh Request Message: Clients who have experienced a failure and need a refresh of the state
-- of one or all symbols in a specific channel should send a Retransmission Request message via TCP
-- to the Request Controller. A Request Response message will be sent over the TCP connection back
-- to the client, and if the request was valid, the requested message(s) will be published over the
-- relevant Refresh multicast channel.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.refresh_request_message = {}

-- Size: Refresh Request Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.refresh_request_message.size =
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_id.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.product_id.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.channel_id.size

-- Display: Refresh Request Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.refresh_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Request Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.refresh_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Refresh Request Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.refresh_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.refresh_request_message, buffer(offset, 0))
    local index = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.refresh_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.refresh_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.refresh_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Index Mapping Request Message: This message is sent by clients via TCP/IP requesting the
-- Symbol Index Mapping messages for one or all symbols in a specified channel.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_request_message = {}

-- Size: Symbol Index Mapping Request Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_request_message.size =
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_id.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.product_id.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.channel_id.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.retransmit_method.size

-- Display: Symbol Index Mapping Request Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Index Mapping Request Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary (record lookup)
  index, symbol_index, symbol_index_record = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.lookup(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.channel_id.dissect(buffer, index, packet, parent)

  -- Retransmit Method: Binary
  index, retransmit_method = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.retransmit_method.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Index Mapping Request Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.symbol_index_mapping_request_message, buffer(offset, 0))
    local index = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Heartbeat Response Message: Clients who remain connected to the Retransmission Server intraday
-- must respond to a Heartbeat with a Heartbeat Response message within 5 seconds. If no timely
-- client response is received, the connection will be closed.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.heartbeat_response_message = {}

-- Size: Heartbeat Response Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.heartbeat_response_message.size =
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_id.size

-- Display: Heartbeat Response Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.heartbeat_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Response Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.heartbeat_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Id: ASCII
  index, source_id = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Response Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.heartbeat_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.heartbeat_response_message, buffer(offset, 0))
    local index = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.heartbeat_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.heartbeat_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.heartbeat_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Request Response Message: This message will be sent immediately via TCP/IP in response to the
-- client’s request for retransmission, refresh or Symbol Mapping messages.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.request_response_message = {}

-- Size: Request Response Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.request_response_message.size =
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.request_seq_num.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.begin_seq_num.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.end_seq_num.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_id.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.product_id.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.channel_id.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.status.size

-- Display: Request Response Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.request_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request Response Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.request_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Seq Num: Binary
  index, request_seq_num = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.request_seq_num.dissect(buffer, index, packet, parent)

  -- Begin Seq Num: Binary
  index, begin_seq_num = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary
  index, end_seq_num = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.end_seq_num.dissect(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.channel_id.dissect(buffer, index, packet, parent)

  -- Status: ASCII
  index, status = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Request Response Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.request_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.request_response_message, buffer(offset, 0))
    local index = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.request_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.request_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.request_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Retransmission Request Message: Clients who have experienced a sequence number gap and need a
-- retransmission of the missed messages should send a Retransmission Request message via TCP to the
-- Request Controller. A Request Response message will be sent over the TCP connection back to the
-- client, and if the request was valid, the requested message(s) will be re-published over the
-- relevant Retransmission multicast channel.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.retransmission_request_message = {}

-- Size: Retransmission Request Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.retransmission_request_message.size =
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.begin_seq_num.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.end_seq_num.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_id.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.product_id.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.channel_id.size

-- Display: Retransmission Request Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.retransmission_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.retransmission_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Seq Num: Binary
  index, begin_seq_num = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.begin_seq_num.dissect(buffer, index, packet, parent)

  -- End Seq Num: Binary
  index, end_seq_num = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.end_seq_num.dissect(buffer, index, packet, parent)

  -- Source Id: ASCII
  index, source_id = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_id.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.retransmission_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.retransmission_request_message, buffer(offset, 0))
    local index = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.retransmission_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.retransmission_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.retransmission_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Index Mapping Message: This message is published over the real-time data channels at
-- system startup or in the context of a refresh sequence after a Matching Engine or XDP Publisher
-- failover. It provides referential data for a single specified symbol.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_message = {}

-- Size: Symbol Index Mapping Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_message.size =
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_1.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_id.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.system_id.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.exchange_code.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_scale_code.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_type.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lot_size.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_price.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_volume.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_resolution.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.round_lot.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.mpv.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unit_of_trade.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_2.size

-- Display: Symbol Index Mapping Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Index Mapping Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Index: Binary
  index, symbol_index = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index.dissect(buffer, index, packet, parent)

  -- Symbol: ASCII
  index, symbol = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol.dissect(buffer, index, packet, parent)

  -- Reserved 1: reserved
  if show.padding then
    index, reserved_1 = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_1.size
  end

  -- Market Id: Binary
  index, market_id = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.market_id.dissect(buffer, index, packet, parent)

  -- System Id: Binary
  index, system_id = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.system_id.dissect(buffer, index, packet, parent)

  -- Exchange Code: ASCII
  index, exchange_code = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.exchange_code.dissect(buffer, index, packet, parent)

  -- Price Scale Code: Binary
  index, price_scale_code = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_scale_code.dissect(buffer, index, packet, parent)

  -- Store Price Scale Code Value
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_scale_code.current = price_scale_code

  if not packet.visited then
    nyse_amexequities_imbalancesfeed_xdp_v2_2_a.conversation.current.price_scale_code.last = price_scale_code
  end

  -- Security Type: ASCII
  index, security_type = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_type.dissect(buffer, index, packet, parent)

  -- Lot Size: Binary
  index, lot_size = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.lot_size.dissect(buffer, index, packet, parent)

  -- Prev Close Price: Binary
  index, prev_close_price = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_price_calculate.dissect(buffer, index, packet, parent)

  -- Prev Close Volume: Binary
  index, prev_close_volume = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.prev_close_volume.dissect(buffer, index, packet, parent)

  -- Price Resolution: Binary
  index, price_resolution = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_resolution.dissect(buffer, index, packet, parent)

  -- Round Lot: ASCII
  index, round_lot = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.round_lot.dissect(buffer, index, packet, parent)

  -- Mpv: Binary
  index, mpv = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.mpv.dissect(buffer, index, packet, parent)

  -- Unit Of Trade: Binary
  index, unit_of_trade = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.unit_of_trade.dissect(buffer, index, packet, parent)

  -- Reserved 2: reserved
  if show.padding then
    index, reserved_2 = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nyse_amexequities_imbalancesfeed_xdp_v2_2_a.reserved_2.size
  end

  -- Cache Symbol Index Mapping Message record by symbol_index
  if show.records and not packet.visited then
    nyse_amexequities_imbalancesfeed_xdp_v2_2_a.conversation.current.symbol_index_mapping_message[symbol_index] = {
      record_frame = packet.number,
      record_previous = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.conversation.current.symbol_index_mapping_message[symbol_index],
      symbol_index = symbol_index,
      symbol = symbol,
      price_scale_code = price_scale_code,
    }
  end

  return index
end

-- Dissect: Symbol Index Mapping Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.symbol_index_mapping_message, buffer(offset, 0))
    local index = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequence Number Reset Message: This message is sent to reset the Message Sequence Number at start
-- of day, or in response to failures.

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.sequence_number_reset_message = {}

-- Size: Sequence Number Reset Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.sequence_number_reset_message.size =
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time_ns.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.product_id.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.channel_id.size

-- Display: Sequence Number Reset Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.sequence_number_reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Number Reset Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.sequence_number_reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Source Time: Binary
  index, source_time = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.dissect(buffer, index, packet, parent)

  -- Store Source Time Value
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.current = source_time

  if not packet.visited then
    nyse_amexequities_imbalancesfeed_xdp_v2_2_a.conversation.current.source_time.last = source_time
  end

  -- Source Time Ns: Binary
  index, source_time_ns = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: Binary
  index, product_id = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.product_id.dissect(buffer, index, packet, parent)

  -- Channel Id: Binary
  index, channel_id = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Number Reset Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.sequence_number_reset_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.sequence_number_reset_message, buffer(offset, 0))
    local index = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.sequence_number_reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.sequence_number_reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.sequence_number_reset_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.payload = {}

-- Dispatch: Payload
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.payload.dispatch = {
  [1] = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.sequence_number_reset_message.dissect,
  [3] = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_message.dissect,
  [10] = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.retransmission_request_message.dissect,
  [11] = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.request_response_message.dissect,
  [12] = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.heartbeat_response_message.dissect,
  [13] = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_index_mapping_request_message.dissect,
  [15] = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.refresh_request_message.dissect,
  [31] = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_unavailable_message.dissect,
  [32] = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.symbol_clear_message.dissect,
  [34] = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.security_status_message.dissect,
  [35] = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.refresh_header_message.dissect,
  [105] = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.imbalance_message.dissect,
}

-- Dissect: Payload
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_header = {}

-- Size: Message Header
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_header.size =
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_size.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_type.size

-- Display: Message Header
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: 2 Byte Unsigned Fixed Width Integer
  index, message_size = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_size.dissect(buffer, index, packet, parent)

  -- Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 12 values
  index, message_type = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.message_header, buffer(offset, 0))
    local index = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message = {}

-- Display: Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 2, 2):le_uint()

  -- Payload: Runtime Type with 12 branches
  index = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Send Time: The time when this packet was published to the multicast channel

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.send_time = {}

-- Size: Send Time
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.send_time.size =
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.seconds.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.nanoseconds.size

-- Display: Send Time
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.send_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Send Time
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.send_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: 4 Byte Unsigned Fixed Width Integer
  index, seconds = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: 4 Byte Unsigned Fixed Width Integer
  index, nanoseconds = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local send_time = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, send_time
end

-- Dissect: Send Time
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.send_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):le_uint()
    local nanoseconds = buffer(offset + 4, 4):le_uint()
    local length = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.send_time.size
    -- The preference picks the field declared in its time base
    local field = omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.send_time_utc
    if nyse_amexequities_imbalancesfeed_xdp_v2_2_a.timestamp_format == 2 then field = omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.send_time end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.send_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.send_time.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet Header

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet_header = {}

-- Size: Packet Header
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet_header.size =
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet_size.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.delivery_flag.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_count.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.sequence_number.size + 
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.send_time.size

-- Display: Packet Header
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Size: 2 Byte Unsigned Fixed Width Integer
  index, packet_size = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet_size.dissect(buffer, index, packet, parent)

  -- Delivery Flag: 1 Byte Unsigned Fixed Width Integer Enum with 11 values
  index, delivery_flag = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.delivery_flag.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message_count.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.sequence_number.dissect(buffer, index, packet, parent)

  -- Send Time: Struct of 2 fields
  index, send_time = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.send_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.fields.packet_header, buffer(offset, 0))
    local index = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Xdp Udp Packet

nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet = {}

-- Verify required size of Udp packet
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet.requiredsize = function(buffer)
  return buffer:len() >= nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet_header.size
end

-- Dissect Packet
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.conversation.data(packet)
  if not packet.visited then
    data.source_time.frames[packet.number] = data.source_time.last
    data.price_scale_code.frames[packet.number] = data.price_scale_code.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
    data.source_time.frames[packet.number] = data.source_time.last
  end
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_scale_code.current = data.price_scale_code.frames[packet.number]
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.current = data.source_time.frames[packet.number]
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload and message_index < message_count do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.experts.undecoded, "Message Size runs past the end of the payload")
      break
    end

    -- Dependency element: Message Size
    local message_size = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if message_size < 4 then
      parent:add_proto_expert_info(omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.experts.message_size_too_small, "Message of "..message_size.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = nyse_amexequities_imbalancesfeed_xdp_v2_2_a.message.dissect(buffer, index, packet, parent, message_size, message_index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Bytes the count leaves are no entry it states
  if message_index >= message_count and index < end_of_payload then
    parent:add_proto_expert_info(omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.experts.uncounted, "Bytes remain past the "..message_count.." Message the count states")
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.init()
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.source_time.current = nil
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.price_scale_code.current = nil
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.conversation.current = nil
  nyse_amexequities_imbalancesfeed_xdp_v2_2_a.conversation.flows = {}
end

-- Dissector for Nyse AmexEquities ImbalancesFeed Xdp 2.2.a
function omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a, buffer(), omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.description, "("..buffer:len().." Bytes)")
  return nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet.fingerprint = function(buffer)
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

  -- Imbalance Message
  if message_type == 105 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nyse AmexEquities ImbalancesFeed Xdp 2.2.a (Udp)
local function omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not nyse_amexequities_imbalancesfeed_xdp_v2_2_a.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a
  omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nyse AmexEquities ImbalancesFeed Xdp 2.2.a
omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a:register_heuristic("udp", omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a_udp_heuristic)

-- Register Nyse AmexEquities ImbalancesFeed Xdp 2.2.a for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nyse_amexequities_imbalancesfeed_xdp_v2_2_a)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: New York Stock Exchange
--   Version: 2.2.a
--   Since: 2.2
--   Date: Friday, March 8, 2019
--   Specification: XDP_Imbalances_Feed_Client_Specification_v2.2a.pdf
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
