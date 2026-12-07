-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq PhlxOptions DepthOfMarket Itch 2.1.2026 Protocol
local omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026 = Proto("Omi.Nasdaq.PhlxOptions.DepthOfMarket.Itch.v2.1.2026", "Nasdaq PhlxOptions DepthOfMarket Itch 2.1.2026")

-- Protocol table
local nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq PhlxOptions DepthOfMarket Itch 2.1.2026 Fields
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.accepted_session = ProtoField.new("Accepted Session", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.ask_price_long = ProtoField.new("Ask Price Long", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.askpricelong", ftypes.DOUBLE, nil, nil, nil, "The display ask price of the new quote.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.ask_price_short = ProtoField.new("Ask Price Short", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.askpriceshort", ftypes.DOUBLE, nil, nil, nil, "The display ask price of the new quote.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.ask_reference_number = ProtoField.new("Ask Reference Number", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.askreferencenumber", ftypes.UINT64, nil, nil, nil, "The ask reference number associated with the new quote")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.ask_size_long = ProtoField.new("Ask Size Long", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.asksizelong", ftypes.UINT32, nil, nil, nil, "The ask quantity of the new quote.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.ask_size_short = ProtoField.new("Ask Size Short", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.asksizeshort", ftypes.UINT16, nil, nil, nil, "The ask quantity of the new quote.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.auction_id = ProtoField.new("Auction Id", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.auctionid", ftypes.UINT32, nil, nil, nil, "Uniquely identifies the Auction for the trading day.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.auction_type = ProtoField.new("Auction Type", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.auctiontype", ftypes.STRING)
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.bid_price_long = ProtoField.new("Bid Price Long", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.bidpricelong", ftypes.DOUBLE, nil, nil, nil, "The display bid price of the new quote.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.bid_price_short = ProtoField.new("Bid Price Short", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.bidpriceshort", ftypes.DOUBLE, nil, nil, nil, "The display bid price of the new quote.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.bid_reference_number = ProtoField.new("Bid Reference Number", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.bidreferencenumber", ftypes.UINT64, nil, nil, nil, "The bid reference number associated with the new quote")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.bid_size_long = ProtoField.new("Bid Size Long", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.bidsizelong", ftypes.UINT32, nil, nil, nil, "The bid quantity of the new quote.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.bid_size_short = ProtoField.new("Bid Size Short", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.bidsizeshort", ftypes.UINT16, nil, nil, nil, "The bid quantity of the new quote.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.cancelled_volume = ProtoField.new("Cancelled Volume", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.cancelledvolume", ftypes.UINT32, nil, nil, nil, "Volume to be removed from the display size of the order as the result of a cancellation.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.change_reason = ProtoField.new("Change Reason", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.changereason", ftypes.STRING)
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.client_packet_type = ProtoField.new("Packet Type", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.closing_type = ProtoField.new("Closing Type", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.closingtype", ftypes.STRING)
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.cross_number = ProtoField.new("Cross Number", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.crossnumber", ftypes.UINT32, nil, nil, nil, "Trade Group Id. Ties together all trades of a given atomic transaction in the matching engine.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.cross_type = ProtoField.new("Cross Type", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.crosstype", ftypes.STRING)
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.current_trading_state = ProtoField.new("Current Trading State", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.currenttradingstate", ftypes.STRING)
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.debug_text = ProtoField.new("Debug Text", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.end_of_replay_sequence_number = ProtoField.new("End Of Replay Sequence Number", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.endofreplaysequencenumber", ftypes.STRING, nil, nil, nil, "Sequence number once the replay is complete.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.event_code = ProtoField.new("Event Code", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.eventcode", ftypes.STRING, nil, nil, nil, "Refer to System Event Codes below")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.executed_volume = ProtoField.new("Executed Volume", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.executedvolume", ftypes.UINT32, nil, nil, nil, "The total quantity executed")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.expiration_day = ProtoField.new("Expiration Day", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.expirationday", ftypes.UINT8, nil, nil, nil, "Day of the Month of expiration (1-31)")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.expiration_month = ProtoField.new("Expiration Month", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.expirationmonth", ftypes.UINT8, nil, nil, nil, "Expiration Month of the option (1-12)")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.expiration_year = ProtoField.new("Expiration Year", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.expirationyear", ftypes.UINT8, nil, nil, nil, "Last two digits of the year of the option expiration")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.explicit_strike_price = ProtoField.new("Explicit Strike Price", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.explicitstrikeprice", ftypes.DOUBLE, nil, nil, nil, "Explicit strike price. Refer to Data Types for field processing notes.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.imbalance_volume = ProtoField.new("Imbalance Volume", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.imbalancevolume", ftypes.UINT32, nil, nil, nil, "Imbalance volume for opening auction. Will be 0 for other auctions")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.instrument_id = ProtoField.new("Instrument Id", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.instrumentid", ftypes.UINT32, nil, nil, nil, "Integer ID of the option, as defined in the Options Directory Message.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.match_number = ProtoField.new("Match Number", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.matchnumber", ftypes.UINT32, nil, nil, nil, "Execution Id. Identifies the component of an execution. Unique for a given day.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.message_count = ProtoField.new("Message Count", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.message_length = ProtoField.new("Message Length", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.message_type = ProtoField.new("Message Type", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.mpv = ProtoField.new("Mpv", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.mpv", ftypes.STRING, nil, nil, nil, "Minimum Price Variation")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.new_reference_number = ProtoField.new("New Reference Number", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.newreferencenumber", ftypes.UINT64, nil, nil, nil, "The new reference number associated with the new order")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.option_type = ProtoField.new("Option Type", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.optiontype", ftypes.STRING)
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.order_capacity = ProtoField.new("Order Capacity", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.ordercapacity", ftypes.STRING)
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.order_reference_number = ProtoField.new("Order Reference Number", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.orderreferencenumber", ftypes.UINT64, nil, nil, nil, "The unique reference number assigned to the new order.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.original_ask_reference_number = ProtoField.new("Original Ask Reference Number", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.originalaskreferencenumber", ftypes.UINT64, nil, nil, nil, "The original ask reference number that is replaced")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.original_bid_reference_number = ProtoField.new("Original Bid Reference Number", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.originalbidreferencenumber", ftypes.UINT64, nil, nil, nil, "The original bid reference number associated with the order being replaced.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.packet_length = ProtoField.new("Packet Length", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.paired_quantity = ProtoField.new("Paired Quantity", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.pairedquantity", ftypes.UINT32, nil, nil, nil, "The total amount that are eligible to be matched at the Current Reference Price.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.password = ProtoField.new("Password", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.price_imbalance_price = ProtoField.new("Price Imbalance Price", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.priceimbalanceprice", ftypes.DOUBLE, nil, nil, nil, "Price in fixed point format with 6 whole number places followed by 4 decimal digits.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.price_long = ProtoField.new("Price Long", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.pricelong", ftypes.DOUBLE, nil, nil, nil, "The display price of the new order being added to the book.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.price_short = ProtoField.new("Price Short", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.priceshort", ftypes.DOUBLE, nil, nil, nil, "The display price of the new order being added to the book.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.printable = ProtoField.new("Printable", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.printable", ftypes.STRING)
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.requested_session = ProtoField.new("Requested Session", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.reserved_16 = ProtoField.new("Reserved 16", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.reserved16", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.reserved_4 = ProtoField.new("Reserved 4", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.security_symbol = ProtoField.new("Security Symbol", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.securitysymbol", ftypes.STRING, nil, nil, nil, "Denotes the option root symbol (security symbol)")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.server_packet_type = ProtoField.new("Packet Type", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.session = ProtoField.new("Session", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.side = ProtoField.new("Side", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.side", ftypes.STRING)
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.side_imbalance_direction = ProtoField.new("Side Imbalance Direction", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.sideimbalancedirection", ftypes.STRING, nil, nil, nil, "Indicates the market side of the imbalance in case of Opening or the direction of the auction in case of Auction")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.strategy_id = ProtoField.new("Strategy Id", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.strategyid", ftypes.UINT32, nil, nil, nil, "Complex Strategy ID in case of a leg execution. Not supported on ISE or MRX Options at this time. Always set to '0'.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.timestamp", ftypes.UINT64, nil, nil, nil, "Nanoseconds since midnight.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.tracking_number = ProtoField.new("Tracking Number", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.trackingnumber", ftypes.UINT16, nil, nil, nil, "Internal system tracking number")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.tradable = ProtoField.new("Tradable", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.tradable", ftypes.STRING)
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.trade_condition = ProtoField.new("Trade Condition", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.tradecondition", ftypes.STRING, nil, nil, nil, "The Trade Condition as defined in the OPRA specification.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.trade_type = ProtoField.new("Trade Type", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.tradetype", ftypes.STRING)
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Denotes the unique symbol assigned to the underlying security within the Exchange System.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "The unsequenced (client to server) message carried by the packet, opaque bytes unless an application source dispatches it")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.username = ProtoField.new("Username", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.username", ftypes.STRING, nil, nil, nil, "Session username")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.volume_long = ProtoField.new("Volume Long", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.volumelong", ftypes.UINT32, nil, nil, nil, "The total quantity of the new order being added to the book")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.volume_short = ProtoField.new("Volume Short", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.volumeshort", ftypes.UINT16, nil, nil, nil, "The total quantity of the new order being added to the book")

-- Nasdaq PhlxOptions DepthOfMarket Itch 2.1.2026 Framing
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.client_packet = ProtoField.new("Tcp Packet", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.client_packet_header = ProtoField.new("Tcp Packet Header", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.message = ProtoField.new("Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.message_header = ProtoField.new("Message Header", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.packet = ProtoField.new("Packet", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.server_packet = ProtoField.new("Tcp Packet", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.server_packet_header = ProtoField.new("Tcp Packet Header", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Nasdaq PhlxOptions DepthOfMarket 2.1.2026 Application Messages
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.add_order_long_form_message = ProtoField.new("Add Order Long Form Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.addorderlongformmessage", ftypes.STRING, nil, nil, nil, "An Add Order Message indicates that a new order has been accepted and was added to the displayable book.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.add_order_short_form_message = ProtoField.new("Add Order Short Form Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.addordershortformmessage", ftypes.STRING, nil, nil, nil, "An Add Order Message indicates that a new order has been accepted and was added to the displayable book.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.add_quote_long_form_message = ProtoField.new("Add Quote Long Form Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.addquotelongformmessage", ftypes.STRING, nil, nil, nil, "An Add Quote Message indicates that a new quote has been accepted and was added to the displayable book.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.add_quote_short_form_message = ProtoField.new("Add Quote Short Form Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.addquoteshortformmessage", ftypes.STRING, nil, nil, nil, "An Add Quote Message indicates that a new quote has been accepted and was added to the displayable book.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.derivative_directory_message = ProtoField.new("Derivative Directory Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.derivativedirectorymessage", ftypes.STRING, nil, nil, nil, "Derivative Directory Message for active options symbols.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.end_of_replay_sequence_message = ProtoField.new("End Of Replay Sequence Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.endofreplaysequencemessage", ftypes.STRING, nil, nil, nil, "The End of replay Sequence message reflects the sequence number at the time replay of existing messages is complete.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.net_order_imbalance_message = ProtoField.new("Net Order Imbalance Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.netorderimbalancemessage", ftypes.STRING, nil, nil, nil, "This message is used to announce opening and re-opening auctions only.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.order_cancel_message = ProtoField.new("Order Cancel Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.ordercancelmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order on the book is modified as a result of a partial cancellation.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.quote_delete_message = ProtoField.new("Quote Delete Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.quotedeletemessage", ftypes.STRING, nil, nil, nil, "The message is sent when a single quote is being cancelled.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.quote_replace_long_form_message = ProtoField.new("Quote Replace Long Form Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.quotereplacelongformmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever a quote on the book is replaced.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.quote_replace_short_form_message = ProtoField.new("Quote Replace Short Form Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.quotereplaceshortformmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever a quote on the book is replaced.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.single_side_delete_message = ProtoField.new("Single Side Delete Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.singlesidedeletemessage", ftypes.STRING, nil, nil, nil, "The message is sent when an order or a side of a quote is being cancelled. All remaining contracts are no longer accessible so the side should be removed from the book.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.single_side_executed_message = ProtoField.new("Single Side Executed Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.singlesideexecutedmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever a Side order is executed in whole or in part.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.single_side_executed_with_price_message = ProtoField.new("Single Side Executed With Price Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.singlesideexecutedwithpricemessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an incoming Side order is executed against the book in whole or in part at a price different from the initial display price.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.single_side_replace_long_form_message = ProtoField.new("Single Side Replace Long Form Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.singlesidereplacelongformmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order or one side of a quote on the book is replaced.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.single_side_replace_short_form_message = ProtoField.new("Single Side Replace Short Form Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.singlesidereplaceshortformmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order or one side of a quote on the book is replaced.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.single_side_update_message = ProtoField.new("Single Side Update Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.singlesideupdatemessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order or a side of a quote is being updated for price and (or) contracts.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.systemeventmessage", ftypes.STRING, nil, nil, nil, "The system event message type is used to signal a market or data feed handler event.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.trade_message = ProtoField.new("Trade Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.trademessage", ftypes.STRING, nil, nil, nil, "This Options Trade Message is designed to provide execution details for normal match events involving non-displayable order types.")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.trading_action_message = ProtoField.new("Trading Action Message", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.tradingactionmessage", ftypes.STRING, nil, nil, nil, "The options system uses this administrative message to indicate the current trading status of an index or equity option within the options market.")

-- Nasdaq PhlxOptions DepthOfMarket 2.1.2026 Session Messages
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.client_heartbeat_packet = ProtoField.new("Client Heartbeat Packet", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.clientheartbeatpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.debug_packet = ProtoField.new("Debug Packet", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.end_of_session_packet = ProtoField.new("End Of Session Packet", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.endofsessionpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.login_request_packet = ProtoField.new("Login Request Packet", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.logout_request_packet = ProtoField.new("Logout Request Packet", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.logoutrequestpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.server_heartbeat_packet = ProtoField.new("Server Heartbeat Packet", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.serverheartbeatpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Nasdaq PhlxOptions DepthOfMarket Itch 2.1.2026 Generated Fields
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.message_index = ProtoField.new("Message Index", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.messageindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.messagesequencenumber", ftypes.UINT64)
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.sequenceddatapacketsequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.experts.not_a_number = ProtoExpert.new("nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.experts.undecoded = ProtoExpert.new("nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.experts.trailing_bytes = ProtoExpert.new("nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.experts.packet_length_too_small = ProtoExpert.new("nasdaq.phlxoptions.depthofmarket.itch.v2.1.2026.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Nasdaq PhlxOptions DepthOfMarket Itch 2.1.2026 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 },
  { 5, "DateTime America/New York", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp_format = 3

-- assumed connection role
local role_enum = {
  { 1, "Resolve from the conversation", 0 },
  { 2, "Initiator", 1 },
  { 3, "Acceptor", 2 }
}


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq PhlxOptions DepthOfMarket Itch 2.1.2026 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Nasdaq PhlxOptions DepthOfMarket Itch 2.1.2026 Show Options
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_headers then
    show.headers = omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_headers
  end
  if show.padding ~= omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_padding then
    show.padding = omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_padding
  end
  if show.session_messages ~= omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_session_messages then
    show.session_messages = omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_session_messages
  end
  if show.structs ~= omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_structs then
    show.structs = omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_indexes then
    show.indexes = omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_sequences then
    show.sequences = omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.show_sequences
  end
  if nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp_format ~= omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.timestamp_format then
    nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp_format = omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.timestamp_format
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
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.conversation = {}
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.stream_frame = nil
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.conversation.data = function(packet)
  local key = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.conversation.key(packet)
  local data = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.conversation.current = nil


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

-- trim leading spaces
trim_left_spaces = function(str)
  local start = 1

  while start <= str:len() and str:byte(start) == 0x20 do
    start = start + 1
  end

  return str:sub(start)
end

-- ascii digits as an unsigned 64 bit value, nil when the run is no number
ascii_to_uint64 = function(str)
  -- UInt64.new reads a leading zero as octal, so "0045296" would read as 298
  local significant = str:match("^%s*0*(%d+)%s*$")

  if significant == nil then
    return nil
  end

  local value = UInt64.new(significant)

  -- UInt64.new stops at its maximum rather than failing, so a wider run is read back
  if #significant > 19 and tostring(value) ~= significant then
    return nil
  end

  return value
end


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Nasdaq PhlxOptions DepthOfMarket Itch 2.1.2026 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.accepted_session = {}

-- Size: Accepted Session
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.accepted_session.size = 10

-- Display: Accepted Session
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Price Long: The display ask price of the new quote.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_long = {}

-- Size: Ask Price Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_long.size = 4

-- Parse: Ask Price Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_long.parse = TvbRange.int

-- Display: Ask Price Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_long.display = function(value)
  return "Ask Price Long: "..value
end

-- Translate: Ask Price Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_long.translate = function(raw)
  return raw/10000
end

-- Dissect: Ask Price Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_long.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_long.parse(range)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_long.translate(raw)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.ask_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Price Short: The display ask price of the new quote.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_short = {}

-- Size: Ask Price Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_short.size = 2

-- Parse: Ask Price Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_short.parse = TvbRange.uint

-- Display: Ask Price Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_short.display = function(value)
  return "Ask Price Short: "..value
end

-- Translate: Ask Price Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Ask Price Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_short.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_short.parse(range)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_short.translate(raw)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.ask_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Reference Number: The ask reference number associated with the new quote

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_reference_number = {}

-- Size: Ask Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_reference_number.size = 8

-- Parse: Ask Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_reference_number.parse = TvbRange.uint64

-- Display: Ask Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_reference_number.display = function(value)
  return "Ask Reference Number: "..value
end

-- Dissect: Ask Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_reference_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_reference_number.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.ask_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size Long: The ask quantity of the new quote.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_long = {}

-- Size: Ask Size Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_long.size = 4

-- Parse: Ask Size Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_long.parse = TvbRange.uint

-- Display: Ask Size Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_long.display = function(value)
  return "Ask Size Long: "..value
end

-- Dissect: Ask Size Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_long.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_long.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.ask_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size Short: The ask quantity of the new quote.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_short = {}

-- Size: Ask Size Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_short.size = 2

-- Parse: Ask Size Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_short.parse = TvbRange.uint

-- Display: Ask Size Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_short.display = function(value)
  return "Ask Size Short: "..value
end

-- Dissect: Ask Size Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_short.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_short.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.ask_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Id: Uniquely identifies the Auction for the trading day.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_id = {}

-- Size: Auction Id
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_id.size = 4

-- Parse: Auction Id
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_id.parse = TvbRange.uint

-- Display: Auction Id
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_id.display = function(value)
  return "Auction Id: "..value
end

-- Dissect: Auction Id
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_id.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_type = {}

-- Size: Auction Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_type.size = 1

-- Parse: Auction Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_type.parse = TvbRange.string

-- Display: Auction Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_type.labels = {
  ["O"] = "Auction Type: Opening (O)",
  ["R"] = "Auction Type: Reopening (R)",
}

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_type.display = function(value)
  return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_type.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Long: The display bid price of the new quote.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_long = {}

-- Size: Bid Price Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_long.size = 4

-- Parse: Bid Price Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_long.parse = TvbRange.int

-- Display: Bid Price Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_long.display = function(value)
  return "Bid Price Long: "..value
end

-- Translate: Bid Price Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_long.translate = function(raw)
  return raw/10000
end

-- Dissect: Bid Price Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_long.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_long.parse(range)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_long.translate(raw)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.bid_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Short: The display bid price of the new quote.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_short = {}

-- Size: Bid Price Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_short.size = 2

-- Parse: Bid Price Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_short.parse = TvbRange.uint

-- Display: Bid Price Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_short.display = function(value)
  return "Bid Price Short: "..value
end

-- Translate: Bid Price Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Price Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_short.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_short.parse(range)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_short.translate(raw)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.bid_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Reference Number: The bid reference number associated with the new quote

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_reference_number = {}

-- Size: Bid Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_reference_number.size = 8

-- Parse: Bid Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_reference_number.parse = TvbRange.uint64

-- Display: Bid Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_reference_number.display = function(value)
  return "Bid Reference Number: "..value
end

-- Dissect: Bid Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_reference_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_reference_number.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.bid_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Long: The bid quantity of the new quote.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_long = {}

-- Size: Bid Size Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_long.size = 4

-- Parse: Bid Size Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_long.parse = TvbRange.uint

-- Display: Bid Size Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_long.display = function(value)
  return "Bid Size Long: "..value
end

-- Dissect: Bid Size Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_long.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_long.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.bid_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Short: The bid quantity of the new quote.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_short = {}

-- Size: Bid Size Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_short.size = 2

-- Parse: Bid Size Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_short.parse = TvbRange.uint

-- Display: Bid Size Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_short.display = function(value)
  return "Bid Size Short: "..value
end

-- Dissect: Bid Size Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_short.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_short.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.bid_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancelled Volume: Volume to be removed from the display size of the order as the result of a
-- cancellation.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cancelled_volume = {}

-- Size: Cancelled Volume
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cancelled_volume.size = 4

-- Parse: Cancelled Volume
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cancelled_volume.parse = TvbRange.uint

-- Display: Cancelled Volume
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cancelled_volume.display = function(value)
  return "Cancelled Volume: "..value
end

-- Dissect: Cancelled Volume
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cancelled_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cancelled_volume.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cancelled_volume.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cancelled_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.cancelled_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Change Reason

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.change_reason = {}

-- Size: Change Reason
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.change_reason.size = 1

-- Parse: Change Reason
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.change_reason.parse = TvbRange.string

-- Display: Change Reason
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.change_reason.labels = {
  ["U"] = "Change Reason: User (U)",
  ["R"] = "Change Reason: Reprice (R)",
  ["S"] = "Change Reason: Suspend (S)",
}

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.change_reason.display = function(value)
  return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.change_reason.labels[value] or "Change Reason: Unknown("..value..")"
end

-- Dissect: Change Reason
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.change_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.change_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.change_reason.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.change_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.change_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type sent by the client

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_type = {}

-- Size: Client Packet Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_type.size = 1

-- Parse: Client Packet Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_type.display = function(value)
  return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_type.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Type

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.closing_type = {}

-- Size: Closing Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.closing_type.size = 1

-- Parse: Closing Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.closing_type.parse = TvbRange.string

-- Display: Closing Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.closing_type.labels = {
  ["N"] = "Closing Type: Normal Hours (N)",
  ["L"] = "Closing Type: Late Hours (L)",
  ["W"] = "Closing Type: Wco Early Closing (W)",
}

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.closing_type.display = function(value)
  return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.closing_type.labels[value] or "Closing Type: Unknown("..value..")"
end

-- Dissect: Closing Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.closing_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.closing_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.closing_type.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.closing_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.closing_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Number: Trade Group Id. Ties together all trades of a given atomic transaction in the
-- matching engine.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_number = {}

-- Size: Cross Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_number.size = 4

-- Parse: Cross Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_number.parse = TvbRange.uint

-- Display: Cross Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_number.display = function(value)
  return "Cross Number: "..value
end

-- Dissect: Cross Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_number.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.cross_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Type

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_type = {}

-- Size: Cross Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_type.size = 1

-- Parse: Cross Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_type.parse = TvbRange.string

-- Display: Cross Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_type.labels = {
  ["B"] = "Cross Type: Block Auction (B)",
  ["O"] = "Cross Type: Opening Auction (O)",
  ["R"] = "Cross Type: Re Opening Auction (R)",
  ["P"] = "Cross Type: Price Improvement Auction (P)",
  ["C"] = "Cross Type: Facilitation (C)",
  ["S"] = "Cross Type: Solicitation (S)",
  ["X"] = "Cross Type: Flex Auction (X)",
  ["N"] = "Cross Type: None (N)",
  ["E"] = "Cross Type: Complex Exposure Auction (E)",
}

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_type.display = function(value)
  return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_type.labels[value] or "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_type.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.cross_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Trading State

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.current_trading_state = {}

-- Size: Current Trading State
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.current_trading_state.size = 1

-- Parse: Current Trading State
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.current_trading_state.parse = TvbRange.string

-- Display: Current Trading State
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.current_trading_state.labels = {
  ["B"] = "Current Trading State: Buy Side Suspended (B)",
  ["S"] = "Current Trading State: Sell Side Suspended (S)",
  ["H"] = "Current Trading State: Halt In Effect (H)",
  ["T"] = "Current Trading State: Continuous Trading (T)",
  ["I"] = "Current Trading State: Pre Open (I)",
  ["O"] = "Current Trading State: Opening Auction (O)",
  ["R"] = "Current Trading State: Re Opening (R)",
  ["X"] = "Current Trading State: Closed (X)",
}

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.current_trading_state.display = function(value)
  return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.current_trading_state.labels[value] or "Current Trading State: Unknown("..value..")"
end

-- Dissect: Current Trading State
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.current_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.current_trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.current_trading_state.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.current_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.current_trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debug Text: Free form human readable text

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.debug_text = {}

-- Display: Debug Text
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.debug_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- End Of Replay Sequence Number: Sequence number once the replay is complete.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_replay_sequence_number = {}

-- Size: End Of Replay Sequence Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_replay_sequence_number.size = 20

-- Display: End Of Replay Sequence Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_replay_sequence_number.display = function(value)
  return "End Of Replay Sequence Number: "..value
end

-- Dissect: End Of Replay Sequence Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_replay_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_replay_sequence_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_replay_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.end_of_replay_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: Refer to System Event Codes below

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.event_code = {}

-- Size: Event Code
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.event_code.size = 1

-- Parse: Event Code
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Opening Process (Q)",
  ["N"] = "Event Code: Start Of Normal Hours Closing Process (N)",
  ["L"] = "Event Code: Start Of Late Hours Closing Process (L)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
  ["W"] = "Event Code: End Of Wco Early Closing (W)",
}

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.event_code.display = function(value)
  return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.event_code.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Volume: The total quantity executed

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.executed_volume = {}

-- Size: Executed Volume
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.executed_volume.size = 4

-- Parse: Executed Volume
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.executed_volume.parse = TvbRange.uint

-- Display: Executed Volume
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.executed_volume.display = function(value)
  return "Executed Volume: "..value
end

-- Dissect: Executed Volume
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.executed_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.executed_volume.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.executed_volume.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.executed_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.executed_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Day: Day of the Month of expiration (1-31)

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_day = {}

-- Size: Expiration Day
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_day.size = 1

-- Parse: Expiration Day
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_day.parse = TvbRange.uint

-- Display: Expiration Day
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_day.display = function(value)
  return "Expiration Day: "..value
end

-- Dissect: Expiration Day
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_day.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_day.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_day.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.expiration_day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Month: Expiration Month of the option (1-12)

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_month = {}

-- Size: Expiration Month
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_month.size = 1

-- Parse: Expiration Month
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_month.parse = TvbRange.uint

-- Display: Expiration Month
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_month.display = function(value)
  return "Expiration Month: "..value
end

-- Dissect: Expiration Month
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_month.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_month.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_month.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.expiration_month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Year: Last two digits of the year of the option expiration

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_year = {}

-- Size: Expiration Year
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_year.size = 1

-- Parse: Expiration Year
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_year.parse = TvbRange.uint

-- Display: Expiration Year
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_year.display = function(value)
  return "Expiration Year: "..value
end

-- Dissect: Expiration Year
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_year.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_year.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_year.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.expiration_year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Explicit Strike Price: Explicit strike price. Refer to Data Types for field processing notes.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.explicit_strike_price = {}

-- Size: Explicit Strike Price
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.explicit_strike_price.size = 4

-- Parse: Explicit Strike Price
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.explicit_strike_price.parse = TvbRange.int

-- Display: Explicit Strike Price
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.explicit_strike_price.display = function(value)
  return "Explicit Strike Price: "..value
end

-- Translate: Explicit Strike Price
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.explicit_strike_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Explicit Strike Price
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.explicit_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.explicit_strike_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.explicit_strike_price.parse(range)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.explicit_strike_price.translate(raw)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.explicit_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.explicit_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Volume: Imbalance volume for opening auction. Will be 0 for other auctions

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.imbalance_volume = {}

-- Size: Imbalance Volume
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.imbalance_volume.size = 4

-- Parse: Imbalance Volume
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.imbalance_volume.parse = TvbRange.uint

-- Display: Imbalance Volume
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.imbalance_volume.display = function(value)
  return "Imbalance Volume: "..value
end

-- Dissect: Imbalance Volume
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.imbalance_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.imbalance_volume.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.imbalance_volume.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.imbalance_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.imbalance_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id: Integer ID of the option, as defined in the Options Directory Message.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id = {}

-- Size: Instrument Id
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.size = 4

-- Parse: Instrument Id
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.parse = TvbRange.uint

-- Display: Instrument Id
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: Execution Id. Identifies the component of an execution. Unique for a given day.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.match_number = {}

-- Size: Match Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.match_number.size = 4

-- Parse: Match Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.match_number.parse = TvbRange.uint

-- Display: Match Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.match_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.match_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.match_number.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_count = {}

-- Size: Message Count
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_count.size = 2

-- Parse: Message Count
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_count.parse = TvbRange.uint

-- Display: Message Count
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_count.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_length = {}

-- Size: Message Length
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_length.size = 2

-- Parse: Message Length
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_length.parse = TvbRange.uint

-- Display: Message Length
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_length.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_type = {}

-- Size: Message Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_type.size = 1

-- Parse: Message Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_type.labels = {
  ["S"] = "Message Type: System Event Message (S)",
  ["m"] = "Message Type: Derivative Directory Message (m)",
  ["H"] = "Message Type: Trading Action Message (H)",
  ["r"] = "Message Type: Add Order Short Form Message (r)",
  ["o"] = "Message Type: Add Order Long Form Message (o)",
  ["j"] = "Message Type: Add Quote Short Form Message (j)",
  ["J"] = "Message Type: Add Quote Long Form Message (J)",
  ["e"] = "Message Type: Single Side Executed Message (e)",
  ["c"] = "Message Type: Single Side Executed With Price Message (c)",
  ["X"] = "Message Type: Order Cancel Message (X)",
  ["u"] = "Message Type: Single Side Replace Short Form Message (u)",
  ["U"] = "Message Type: Single Side Replace Long Form Message (U)",
  ["D"] = "Message Type: Single Side Delete Message (D)",
  ["G"] = "Message Type: Single Side Update Message (G)",
  ["k"] = "Message Type: Quote Replace Short Form Message (k)",
  ["K"] = "Message Type: Quote Replace Long Form Message (K)",
  ["Y"] = "Message Type: Quote Delete Message (Y)",
  ["q"] = "Message Type: Trade Message (q)",
  ["O"] = "Message Type: Net Order Imbalance Message (O)",
}

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_type.display = function(value)
  return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_type.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpv: Minimum Price Variation

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.mpv = {}

-- Size: Mpv
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.mpv.size = 1

-- Parse: Mpv
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.mpv.parse = TvbRange.string

-- Display: Mpv
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.mpv.labels = {
  ["E"] = "Mpv: Penny Everywhere (E)",
  ["S"] = "Mpv: Scaled (S)",
  ["P"] = "Mpv: Penny Pilot (P)",
}

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.mpv.display = function(value)
  return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.mpv.labels[value] or "Mpv: Unknown("..value..")"
end

-- Dissect: Mpv
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.mpv.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.mpv.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.mpv.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.mpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.mpv, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Reference Number: The new reference number associated with the new order

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.new_reference_number = {}

-- Size: New Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.new_reference_number.size = 8

-- Parse: New Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.new_reference_number.parse = TvbRange.uint64

-- Display: New Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.new_reference_number.display = function(value)
  return "New Reference Number: "..value
end

-- Dissect: New Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.new_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.new_reference_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.new_reference_number.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.new_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.new_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.option_type = {}

-- Size: Option Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.option_type.size = 1

-- Parse: Option Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.option_type.parse = TvbRange.string

-- Display: Option Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.option_type.labels = {
  ["C"] = "Option Type: Call (C)",
  ["P"] = "Option Type: Put (P)",
  ["N"] = "Option Type: Not Applicable (N)",
}

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.option_type.display = function(value)
  return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.option_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.option_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.option_type.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Capacity

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_capacity = {}

-- Size: Order Capacity
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_capacity.size = 1

-- Parse: Order Capacity
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_capacity.parse = TvbRange.string

-- Display: Order Capacity
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_capacity.display = function(value)
  if value == "C" then
    return "Order Capacity: Customer Order (C)"
  end
  if value == "F" then
    return "Order Capacity: Firm Order (F)"
  end
  if value == "M" then
    return "Order Capacity: Market Maker Order (M)"
  end
  if value == "B" then
    return "Order Capacity: Broker Dealer Order (B)"
  end
  if value == "P" then
    return "Order Capacity: Professional Order (P)"
  end
  if value == "O" then
    return "Order Capacity: Other Exchange Market Maker Order (O)"
  end
  if value == "J" then
    return "Order Capacity: Joint Back Office (J)"
  end
  if value == " " then
    return "Order Capacity: Na (<whitespace>)"
  end

  return "Order Capacity: Unknown("..value..")"
end

-- Dissect: Order Capacity
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_capacity.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.order_capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Reference Number: The unique reference number assigned to the new order.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number = {}

-- Size: Order Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.size = 8

-- Parse: Order Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.parse = TvbRange.uint64

-- Display: Order Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.display = function(value)
  return "Order Reference Number: "..value
end

-- Dissect: Order Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.order_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Ask Reference Number: The original ask reference number that is replaced

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_ask_reference_number = {}

-- Size: Original Ask Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_ask_reference_number.size = 8

-- Parse: Original Ask Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_ask_reference_number.parse = TvbRange.uint64

-- Display: Original Ask Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_ask_reference_number.display = function(value)
  return "Original Ask Reference Number: "..value
end

-- Dissect: Original Ask Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_ask_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_ask_reference_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_ask_reference_number.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_ask_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.original_ask_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Bid Reference Number: The original bid reference number associated with the order being
-- replaced.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_bid_reference_number = {}

-- Size: Original Bid Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_bid_reference_number.size = 8

-- Parse: Original Bid Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_bid_reference_number.parse = TvbRange.uint64

-- Display: Original Bid Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_bid_reference_number.display = function(value)
  return "Original Bid Reference Number: "..value
end

-- Dissect: Original Bid Reference Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_bid_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_bid_reference_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_bid_reference_number.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_bid_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.original_bid_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of data message not including this field

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_length = {}

-- Size: Packet Length
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_length.size = 2

-- Parse: Packet Length
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_length.parse = TvbRange.uint

-- Display: Packet Length
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_length.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_length.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Paired Quantity: The total amount that are eligible to be matched at the Current Reference Price.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.paired_quantity = {}

-- Size: Paired Quantity
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.paired_quantity.size = 4

-- Parse: Paired Quantity
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.paired_quantity.parse = TvbRange.uint

-- Display: Paired Quantity
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.paired_quantity.display = function(value)
  return "Paired Quantity: "..value
end

-- Dissect: Paired Quantity
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.paired_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.paired_quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.paired_quantity.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.paired_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.paired_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.password = {}

-- Size: Password
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.password.size = 10

-- Display: Password
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.password.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Imbalance Price: Price in fixed point format with 6 whole number places followed by 4
-- decimal digits.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_imbalance_price = {}

-- Size: Price Imbalance Price
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_imbalance_price.size = 4

-- Parse: Price Imbalance Price
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_imbalance_price.parse = TvbRange.int

-- Display: Price Imbalance Price
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_imbalance_price.display = function(value)
  return "Price Imbalance Price: "..value
end

-- Translate: Price Imbalance Price
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_imbalance_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Price Imbalance Price
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_imbalance_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_imbalance_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_imbalance_price.parse(range)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_imbalance_price.translate(raw)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_imbalance_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.price_imbalance_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Long: The display price of the new order being added to the book.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_long = {}

-- Size: Price Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_long.size = 4

-- Parse: Price Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_long.parse = TvbRange.int

-- Display: Price Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_long.display = function(value)
  return "Price Long: "..value
end

-- Translate: Price Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_long.translate = function(raw)
  return raw/10000
end

-- Dissect: Price Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_long.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_long.parse(range)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_long.translate(raw)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Short: The display price of the new order being added to the book.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_short = {}

-- Size: Price Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_short.size = 2

-- Parse: Price Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_short.parse = TvbRange.uint

-- Display: Price Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_short.display = function(value)
  return "Price Short: "..value
end

-- Translate: Price Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Price Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_short.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_short.parse(range)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_short.translate(raw)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Printable

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.printable = {}

-- Size: Printable
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.printable.size = 1

-- Parse: Printable
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.printable.parse = TvbRange.string

-- Display: Printable
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.printable.labels = {
  ["N"] = "Printable: Non Printable (N)",
  ["Y"] = "Printable: Printable (Y)",
}

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.printable.display = function(value)
  return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.printable.labels[value] or "Printable: Unknown("..value..")"
end

-- Dissect: Printable
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.printable.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.printable.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.printable.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.printable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.printable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reject_reason_code = {}

-- Size: Reject Reason Code
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reject_reason_code.size = 1

-- Parse: Reject Reason Code
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reject_reason_code.display = function(value)
  return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reject_reason_code.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reject_reason_code.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.requested_sequence_number = {}

-- Size: Requested Sequence Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.requested_session = {}

-- Size: Requested Session
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.requested_session.size = 10

-- Display: Requested Session
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 16: Reserved for future use.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_16 = {}

-- Size: Reserved 16
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_16.size = 16

-- Parse: Reserved 16
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_16.parse = TvbRange.bytes

-- Display: Reserved 16
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_16.display = function(value)
  return "Reserved 16: "..value
end

-- Dissect: Reserved 16
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_16.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_16.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.reserved_16, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Reserved for future use

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_4 = {}

-- Size: Reserved 4
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_4.size = 4

-- Parse: Reserved 4
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_4.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_4.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Denotes the option root symbol (security symbol)

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.security_symbol = {}

-- Size: Security Symbol
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.security_symbol.size = 8

-- Display: Security Symbol
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequence_number = {}

-- Size: Sequence Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequence_number.size = 8

-- Parse: Sequence Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequence_number.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Value identifying sequenced message type

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_message_type = {}

-- Size: Sequenced Message Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_message_type.labels = {
  ["S"] = "Sequenced Message Type: System Event Message (S)",
  ["m"] = "Sequenced Message Type: Derivative Directory Message (m)",
  ["H"] = "Sequenced Message Type: Trading Action Message (H)",
  ["r"] = "Sequenced Message Type: Add Order Short Form Message (r)",
  ["o"] = "Sequenced Message Type: Add Order Long Form Message (o)",
  ["j"] = "Sequenced Message Type: Add Quote Short Form Message (j)",
  ["J"] = "Sequenced Message Type: Add Quote Long Form Message (J)",
  ["e"] = "Sequenced Message Type: Single Side Executed Message (e)",
  ["c"] = "Sequenced Message Type: Single Side Executed With Price Message (c)",
  ["X"] = "Sequenced Message Type: Order Cancel Message (X)",
  ["u"] = "Sequenced Message Type: Single Side Replace Short Form Message (u)",
  ["U"] = "Sequenced Message Type: Single Side Replace Long Form Message (U)",
  ["D"] = "Sequenced Message Type: Single Side Delete Message (D)",
  ["G"] = "Sequenced Message Type: Single Side Update Message (G)",
  ["k"] = "Sequenced Message Type: Quote Replace Short Form Message (k)",
  ["K"] = "Sequenced Message Type: Quote Replace Long Form Message (K)",
  ["Y"] = "Sequenced Message Type: Quote Delete Message (Y)",
  ["q"] = "Sequenced Message Type: Trade Message (q)",
  ["O"] = "Sequenced Message Type: Net Order Imbalance Message (O)",
  ["M"] = "Sequenced Message Type: End Of Replay Sequence Message (M)",
}

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_message_type.display = function(value)
  return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_message_type.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type sent by the server

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_type = {}

-- Size: Server Packet Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_type.size = 1

-- Parse: Server Packet Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_type.display = function(value)
  return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_type.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.session = {}

-- Size: Session
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.session.size = 10

-- Display: Session
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.session.size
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

  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side = {}

-- Size: Side
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side.size = 1

-- Parse: Side
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side.parse = TvbRange.string

-- Display: Side
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
  ["M"] = "Side: Buy Implied (M)",
  ["N"] = "Side: Sell Implied (N)",
}

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side.display = function(value)
  return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side Imbalance Direction: Indicates the market side of the imbalance in case of Opening or the
-- direction of the auction in case of Auction

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side_imbalance_direction = {}

-- Size: Side Imbalance Direction
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side_imbalance_direction.size = 1

-- Parse: Side Imbalance Direction
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side_imbalance_direction.parse = TvbRange.string

-- Display: Side Imbalance Direction
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side_imbalance_direction.labels = {
  ["B"] = "Side Imbalance Direction: Buy (B)",
  ["S"] = "Side Imbalance Direction: Sell (S)",
}

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side_imbalance_direction.display = function(value)
  return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side_imbalance_direction.labels[value] or "Side Imbalance Direction: Unknown("..value..")"
end

-- Dissect: Side Imbalance Direction
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side_imbalance_direction.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side_imbalance_direction.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side_imbalance_direction.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side_imbalance_direction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.side_imbalance_direction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Id: Complex Strategy ID in case of a leg execution. Not supported on ISE or MRX Options
-- at this time. Always set to '0'.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.strategy_id = {}

-- Size: Strategy Id
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.strategy_id.size = 4

-- Parse: Strategy Id
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.strategy_id.parse = TvbRange.uint

-- Display: Strategy Id
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.strategy_id.display = function(value)
  return "Strategy Id: "..value
end

-- Dissect: Strategy Id
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.strategy_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.strategy_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.strategy_id.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.strategy_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.strategy_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Nanoseconds since midnight.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp = {}

-- Size: Timestamp
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size = 8

-- Parse: Timestamp
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tracking Number: Internal system tracking number

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number = {}

-- Size: Tracking Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size = 2

-- Parse: Tracking Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.parse = TvbRange.uint

-- Display: Tracking Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.display = function(value)
  return "Tracking Number: "..value
end

-- Dissect: Tracking Number
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.tracking_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tradable

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tradable = {}

-- Size: Tradable
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tradable.size = 1

-- Parse: Tradable
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tradable.parse = TvbRange.string

-- Display: Tradable
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tradable.labels = {
  ["Y"] = "Tradable: Tradable (Y)",
  ["N"] = "Tradable: Not Tradable (N)",
}

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tradable.display = function(value)
  return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tradable.labels[value] or "Tradable: Unknown("..value..")"
end

-- Dissect: Tradable
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tradable.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tradable.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tradable.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tradable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.tradable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Condition: The Trade Condition as defined in the OPRA specification.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_condition = {}

-- Size: Trade Condition
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_condition.size = 1

-- Parse: Trade Condition
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_condition.parse = TvbRange.string

-- Display: Trade Condition
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_condition.display = function(value)
  return "Trade Condition: "..value
end

-- Dissect: Trade Condition
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_condition.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_condition.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_condition.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.trade_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Type

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_type = {}

-- Size: Trade Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_type.size = 1

-- Parse: Trade Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_type.parse = TvbRange.string

-- Display: Trade Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_type.labels = {
  ["E"] = "Trade Type: Electronic Trade (E)",
}

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_type.display = function(value)
  return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_type.labels[value] or "Trade Type: Unknown("..value..")"
end

-- Dissect: Trade Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_type.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.trade_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Denotes the unique symbol assigned to the underlying security within the
-- Exchange System.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.underlying_symbol = {}

-- Size: Underlying Symbol
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.underlying_symbol.size = 13

-- Display: Underlying Symbol
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_message = {}

-- Display: Unsequenced Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect runtime sized field: Unsequenced Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_message.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.unsequenced_message, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Value identifying unsequenced message type

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_message_type.display = function(value)
  return "Unsequenced Message Type: "..value
end

-- Dissect: Unsequenced Message Type
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_message_type.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.username = {}

-- Size: Username
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.username.size = 6

-- Display: Username
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.username.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume Long: The total quantity of the new order being added to the book

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_long = {}

-- Size: Volume Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_long.size = 4

-- Parse: Volume Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_long.parse = TvbRange.uint

-- Display: Volume Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_long.display = function(value)
  return "Volume Long: "..value
end

-- Dissect: Volume Long
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_long.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_long.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.volume_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume Short: The total quantity of the new order being added to the book

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_short = {}

-- Size: Volume Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_short.size = 2

-- Parse: Volume Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_short.parse = TvbRange.uint

-- Display: Volume Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_short.display = function(value)
  return "Volume Short: "..value
end

-- Dissect: Volume Short
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_short.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_short.parse(range)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.volume_short, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq PhlxOptions DepthOfMarket Itch 2.1.2026
-----------------------------------------------------------------------

-- ***********************************************************************
-- Net Order Imbalance Message: This message is used to announce opening and re-opening auctions
-- only.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.net_order_imbalance_message = {}

-- Size: Net Order Imbalance Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.net_order_imbalance_message.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_type.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.paired_quantity.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side_imbalance_direction.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_imbalance_price.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.imbalance_volume.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_capacity.size

-- Display: Net Order Imbalance Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.net_order_imbalance_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Net Order Imbalance Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.net_order_imbalance_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_id.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_type.dissect(buffer, index, packet, parent)

  -- Paired Quantity: Integer
  index, paired_quantity = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.paired_quantity.dissect(buffer, index, packet, parent)

  -- Side Imbalance Direction: Alpha
  index, side_imbalance_direction = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side_imbalance_direction.dissect(buffer, index, packet, parent)

  -- Price Imbalance Price: Integer
  index, price_imbalance_price = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_imbalance_price.dissect(buffer, index, packet, parent)

  -- Imbalance Volume: Integer
  index, imbalance_volume = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.imbalance_volume.dissect(buffer, index, packet, parent)

  -- Order Capacity: Alpha
  index, order_capacity = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_capacity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Net Order Imbalance Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.net_order_imbalance_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.net_order_imbalance_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.net_order_imbalance_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.net_order_imbalance_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.net_order_imbalance_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message: This Options Trade Message is designed to provide execution details for normal
-- match events involving non-displayable order types.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_message = {}

-- Size: Trade Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_message.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.match_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.strategy_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_type.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_long.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_long.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_condition.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.printable.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_type.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_16.size

-- Display: Trade Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.dissect(buffer, index, packet, parent)

  -- Cross Number: Integer
  index, cross_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_number.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.match_number.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.strategy_id.dissect(buffer, index, packet, parent)

  -- Cross Type: Alpha
  index, cross_type = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_type.dissect(buffer, index, packet, parent)

  -- Price Long: Integer
  index, price_long = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_long.dissect(buffer, index, packet, parent)

  -- Volume Long: Integer
  index, volume_long = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_long.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alpha
  index, trade_condition = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_condition.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_id.dissect(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.printable.dissect(buffer, index, packet, parent)

  -- Trade Type: Alpha
  index, trade_type = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_type.dissect(buffer, index, packet, parent)

  -- Reserved 16: Alpha
  if show.padding then
    index, reserved_16 = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_16.size
  end

  return index
end

-- Dissect: Trade Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.trade_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Delete Message: The message is sent when a single quote is being cancelled.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_delete_message = {}

-- Size: Quote Delete Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_delete_message.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_reference_number.size

-- Display: Quote Delete Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Delete Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.dissect(buffer, index, packet, parent)

  -- Bid Reference Number: Integer
  index, bid_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_reference_number.dissect(buffer, index, packet, parent)

  -- Ask Reference Number: Integer
  index, ask_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Delete Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.quote_delete_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_delete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Replace Long Form Message: This message is sent whenever a quote on the book is replaced.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_replace_long_form_message = {}

-- Size: Quote Replace Long Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_replace_long_form_message.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_bid_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_ask_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_long.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_long.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_long.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_long.size

-- Display: Quote Replace Long Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_replace_long_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Replace Long Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_replace_long_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.dissect(buffer, index, packet, parent)

  -- Original Bid Reference Number: Integer
  index, original_bid_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_bid_reference_number.dissect(buffer, index, packet, parent)

  -- Bid Reference Number: Integer
  index, bid_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_reference_number.dissect(buffer, index, packet, parent)

  -- Original Ask Reference Number: Integer
  index, original_ask_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_ask_reference_number.dissect(buffer, index, packet, parent)

  -- Ask Reference Number: Integer
  index, ask_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_reference_number.dissect(buffer, index, packet, parent)

  -- Bid Price Long: Integer
  index, bid_price_long = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_long.dissect(buffer, index, packet, parent)

  -- Bid Size Long: Integer
  index, bid_size_long = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_long.dissect(buffer, index, packet, parent)

  -- Ask Price Long: Integer
  index, ask_price_long = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_long.dissect(buffer, index, packet, parent)

  -- Ask Size Long: Integer
  index, ask_size_long = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Replace Long Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_replace_long_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.quote_replace_long_form_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_replace_long_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_replace_long_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_replace_long_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Replace Short Form Message: This message is sent whenever a quote on the book is replaced.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_replace_short_form_message = {}

-- Size: Quote Replace Short Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_replace_short_form_message.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_bid_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_ask_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_short.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_short.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_short.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_short.size

-- Display: Quote Replace Short Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_replace_short_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Replace Short Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_replace_short_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.dissect(buffer, index, packet, parent)

  -- Original Bid Reference Number: Integer
  index, original_bid_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_bid_reference_number.dissect(buffer, index, packet, parent)

  -- Bid Reference Number: Integer
  index, bid_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_reference_number.dissect(buffer, index, packet, parent)

  -- Original Ask Reference Number: Integer
  index, original_ask_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.original_ask_reference_number.dissect(buffer, index, packet, parent)

  -- Ask Reference Number: Integer
  index, ask_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_reference_number.dissect(buffer, index, packet, parent)

  -- Bid Price Short: Integer
  index, bid_price_short = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_short.dissect(buffer, index, packet, parent)

  -- Bid Size Short: Integer
  index, bid_size_short = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_short.dissect(buffer, index, packet, parent)

  -- Ask Price Short: Integer
  index, ask_price_short = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_short.dissect(buffer, index, packet, parent)

  -- Ask Size Short: Integer
  index, ask_size_short = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Replace Short Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_replace_short_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.quote_replace_short_form_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_replace_short_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_replace_short_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_replace_short_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Update Message: This message is sent whenever an order or a side of a quote is being
-- updated for price and (or) contracts.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_update_message = {}

-- Size: Single Side Update Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_update_message.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.change_reason.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_long.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_long.size

-- Display: Single Side Update Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Update Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.dissect(buffer, index, packet, parent)

  -- Change Reason: Alpha
  index, change_reason = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.change_reason.dissect(buffer, index, packet, parent)

  -- Price Long: Integer
  index, price_long = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_long.dissect(buffer, index, packet, parent)

  -- Volume Long: Integer
  index, volume_long = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Update Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.single_side_update_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Delete Message: The message is sent when an order or a side of a quote is being
-- cancelled. All remaining contracts are no longer accessible so the side should be removed from
-- the book.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_delete_message = {}

-- Size: Single Side Delete Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_delete_message.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.size

-- Display: Single Side Delete Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Delete Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Delete Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.single_side_delete_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_delete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Replace Long Form Message: This message is sent whenever an order or one side of a
-- quote on the book is replaced.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_replace_long_form_message = {}

-- Size: Single Side Replace Long Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_replace_long_form_message.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.new_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_long.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_long.size

-- Display: Single Side Replace Long Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_replace_long_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Replace Long Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_replace_long_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.dissect(buffer, index, packet, parent)

  -- New Reference Number: Integer
  index, new_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.new_reference_number.dissect(buffer, index, packet, parent)

  -- Price Long: Integer
  index, price_long = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_long.dissect(buffer, index, packet, parent)

  -- Volume Long: Integer
  index, volume_long = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Replace Long Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_replace_long_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.single_side_replace_long_form_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_replace_long_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_replace_long_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_replace_long_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Replace Short Form Message: This message is sent whenever an order or one side of a
-- quote on the book is replaced.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_replace_short_form_message = {}

-- Size: Single Side Replace Short Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_replace_short_form_message.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.new_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_short.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_short.size

-- Display: Single Side Replace Short Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_replace_short_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Replace Short Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_replace_short_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.dissect(buffer, index, packet, parent)

  -- New Reference Number: Integer
  index, new_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.new_reference_number.dissect(buffer, index, packet, parent)

  -- Price Short: Integer
  index, price_short = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_short.dissect(buffer, index, packet, parent)

  -- Volume Short: Integer
  index, volume_short = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Replace Short Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_replace_short_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.single_side_replace_short_form_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_replace_short_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_replace_short_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_replace_short_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancel Message: This message is sent whenever an order on the book is modified as a result
-- of a partial cancellation.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_cancel_message = {}

-- Size: Order Cancel Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_cancel_message.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cancelled_volume.size

-- Display: Order Cancel Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.dissect(buffer, index, packet, parent)

  -- Cancelled Volume: Integer
  index, cancelled_volume = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cancelled_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.order_cancel_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Executed With Price Message: This message is sent whenever an incoming Side order is
-- executed against the book in whole or in part at a price different from the initial display
-- price.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_executed_with_price_message = {}

-- Size: Single Side Executed With Price Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_executed_with_price_message.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.strategy_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.match_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.printable.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_long.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_long.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_condition.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_id.size

-- Display: Single Side Executed With Price Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_executed_with_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Executed With Price Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_executed_with_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.strategy_id.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.dissect(buffer, index, packet, parent)

  -- Cross Number: Integer
  index, cross_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_number.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.match_number.dissect(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.printable.dissect(buffer, index, packet, parent)

  -- Price Long: Integer
  index, price_long = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_long.dissect(buffer, index, packet, parent)

  -- Volume Long: Integer
  index, volume_long = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_long.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alpha
  index, trade_condition = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_condition.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Executed With Price Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_executed_with_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.single_side_executed_with_price_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_executed_with_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_executed_with_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_executed_with_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Executed Message: This message is sent whenever a Side order is executed in whole or
-- in part.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_executed_message = {}

-- Size: Single Side Executed Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_executed_message.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.strategy_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.executed_volume.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_condition.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.match_number.size

-- Display: Single Side Executed Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Executed Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.strategy_id.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.dissect(buffer, index, packet, parent)

  -- Executed Volume: Integer
  index, executed_volume = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.executed_volume.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alpha
  index, trade_condition = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_condition.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.auction_id.dissect(buffer, index, packet, parent)

  -- Cross Number: Integer
  index, cross_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.cross_number.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Executed Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.single_side_executed_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Quote Long Form Message: An Add Quote Message indicates that a new quote has been accepted
-- and was added to the displayable book.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_quote_long_form_message = {}

-- Size: Add Quote Long Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_quote_long_form_message.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_long.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_long.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_long.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_long.size

-- Display: Add Quote Long Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_quote_long_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Quote Long Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_quote_long_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.dissect(buffer, index, packet, parent)

  -- Bid Reference Number: Integer
  index, bid_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_reference_number.dissect(buffer, index, packet, parent)

  -- Ask Reference Number: Integer
  index, ask_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_reference_number.dissect(buffer, index, packet, parent)

  -- Bid Price Long: Integer
  index, bid_price_long = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_long.dissect(buffer, index, packet, parent)

  -- Bid Size Long: Integer
  index, bid_size_long = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_long.dissect(buffer, index, packet, parent)

  -- Ask Price Long: Integer
  index, ask_price_long = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_long.dissect(buffer, index, packet, parent)

  -- Ask Size Long: Integer
  index, ask_size_long = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Quote Long Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_quote_long_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.add_quote_long_form_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_quote_long_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_quote_long_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_quote_long_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Quote Short Form Message: An Add Quote Message indicates that a new quote has been accepted
-- and was added to the displayable book.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_quote_short_form_message = {}

-- Size: Add Quote Short Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_quote_short_form_message.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_short.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_short.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_short.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_short.size

-- Display: Add Quote Short Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_quote_short_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Quote Short Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_quote_short_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.dissect(buffer, index, packet, parent)

  -- Bid Reference Number: Integer
  index, bid_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_reference_number.dissect(buffer, index, packet, parent)

  -- Ask Reference Number: Integer
  index, ask_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_reference_number.dissect(buffer, index, packet, parent)

  -- Bid Price Short: Integer
  index, bid_price_short = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_price_short.dissect(buffer, index, packet, parent)

  -- Bid Size Short: Integer
  index, bid_size_short = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.bid_size_short.dissect(buffer, index, packet, parent)

  -- Ask Price Short: Integer
  index, ask_price_short = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_price_short.dissect(buffer, index, packet, parent)

  -- Ask Size Short: Integer
  index, ask_size_short = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.ask_size_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Quote Short Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_quote_short_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.add_quote_short_form_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_quote_short_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_quote_short_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_quote_short_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Long Form Message: An Add Order Message indicates that a new order has been accepted
-- and was added to the displayable book.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_order_long_form_message = {}

-- Size: Add Order Long Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_order_long_form_message.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_capacity.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_long.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_long.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_4.size

-- Display: Add Order Long Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_order_long_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Long Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_order_long_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side.dissect(buffer, index, packet, parent)

  -- Order Capacity: Alpha
  index, order_capacity = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_capacity.dissect(buffer, index, packet, parent)

  -- Price Long: Integer
  index, price_long = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_long.dissect(buffer, index, packet, parent)

  -- Volume Long: Integer
  index, volume_long = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_long.dissect(buffer, index, packet, parent)

  -- Reserved 4: Alpha
  if show.padding then
    index, reserved_4 = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_4.size
  end

  return index
end

-- Dissect: Add Order Long Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_order_long_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.add_order_long_form_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_order_long_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_order_long_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_order_long_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Short Form Message: An Add Order Message indicates that a new order has been accepted
-- and was added to the displayable book.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_order_short_form_message = {}

-- Size: Add Order Short Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_order_short_form_message.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_capacity.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_short.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_short.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_4.size

-- Display: Add Order Short Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_order_short_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Short Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_order_short_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_reference_number.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.side.dissect(buffer, index, packet, parent)

  -- Order Capacity: Alpha
  index, order_capacity = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_capacity.dissect(buffer, index, packet, parent)

  -- Price Short: Integer
  index, price_short = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.price_short.dissect(buffer, index, packet, parent)

  -- Volume Short: Integer
  index, volume_short = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.volume_short.dissect(buffer, index, packet, parent)

  -- Reserved 4: Alpha
  if show.padding then
    index, reserved_4 = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_4.size
  end

  return index
end

-- Dissect: Add Order Short Form Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_order_short_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.add_order_short_form_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_order_short_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_order_short_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_order_short_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Action Message: The options system uses this administrative message to indicate the
-- current trading status of an index or equity option within the options market.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trading_action_message = {}

-- Size: Trading Action Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trading_action_message.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.current_trading_state.size

-- Display: Trading Action Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Action Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.dissect(buffer, index, packet, parent)

  -- Current Trading State: Alpha
  index, current_trading_state = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.current_trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Action Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.trading_action_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Derivative Directory Message: Derivative Directory Message for active options symbols.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.derivative_directory_message = {}

-- Size: Derivative Directory Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.derivative_directory_message.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.security_symbol.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_year.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_month.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_day.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.explicit_strike_price.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.option_type.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.underlying_symbol.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.closing_type.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tradable.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.mpv.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_16.size

-- Display: Derivative Directory Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.derivative_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Derivative Directory Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.derivative_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.instrument_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration Year: Integer
  index, expiration_year = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_year.dissect(buffer, index, packet, parent)

  -- Expiration Month: Integer
  index, expiration_month = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_month.dissect(buffer, index, packet, parent)

  -- Expiration Day: Integer
  index, expiration_day = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.expiration_day.dissect(buffer, index, packet, parent)

  -- Explicit Strike Price: Integer
  index, explicit_strike_price = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.explicit_strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: Alpha
  index, option_type = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.option_type.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alpha
  index, underlying_symbol = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Closing Type: Alpha
  index, closing_type = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.closing_type.dissect(buffer, index, packet, parent)

  -- Tradable: Alpha
  index, tradable = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tradable.dissect(buffer, index, packet, parent)

  -- Mpv: Alpha
  index, mpv = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.mpv.dissect(buffer, index, packet, parent)

  -- Reserved 16: Alpha
  if show.padding then
    index, reserved_16 = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reserved_16.size
  end

  return index
end

-- Dissect: Derivative Directory Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.derivative_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.derivative_directory_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.derivative_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.derivative_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.derivative_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The system event message type is used to signal a market or data feed
-- handler event.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.system_event_message = {}

-- Size: System Event Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.system_event_message.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.event_code.size

-- Display: System Event Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Udp Payload: Branch

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.udp_payload = {}

-- Dispatch: Udp Payload
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.udp_payload.dispatch = {
  ["S"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.system_event_message.dissect,
  ["m"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.derivative_directory_message.dissect,
  ["H"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trading_action_message.dissect,
  ["r"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_order_short_form_message.dissect,
  ["o"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_order_long_form_message.dissect,
  ["j"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_quote_short_form_message.dissect,
  ["J"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_quote_long_form_message.dissect,
  ["e"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_executed_message.dissect,
  ["c"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_executed_with_price_message.dissect,
  ["X"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_cancel_message.dissect,
  ["u"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_replace_short_form_message.dissect,
  ["U"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_replace_long_form_message.dissect,
  ["D"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_delete_message.dissect,
  ["G"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_update_message.dissect,
  ["k"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_replace_short_form_message.dissect,
  ["K"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_replace_long_form_message.dissect,
  ["Y"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_delete_message.dissect,
  ["q"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_message.dissect,
  ["O"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.net_order_imbalance_message.dissect,
}

-- Dissect: Udp Payload
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.udp_payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.udp_payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_header = {}

-- Size: Message Header
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_header.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_length.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_type.size

-- Display: Message Header
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 19 values
  index, message_type = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.message_header, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message = {}

-- Read runtime size of: Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.message_sequence_number, UInt64.new(nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Udp Payload: Runtime Type with 19 branches
  index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.udp_payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.message, buffer(offset, 0))
    local current = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_session = {}

-- Display: End Of Session
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.heartbeat = {}

-- Display: Heartbeat
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.messages = {}

-- Dispatch: Messages
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.messages.dispatch = {
  [0] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.heartbeat.dissect,
  [65535] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_session.dissect,
}

-- Dissect: Messages
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 2):uint()

    -- Runtime Size Of: Message
    local size_of_message = message_length + 2

    -- Message: Struct of 2 fields
    offset = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_header = {}

-- Size: Packet Header
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_header.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.session.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequence_number.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_count.size

-- Display: Packet Header
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet = {}

-- Verify required size of Udp packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_header.size
end

-- Dissect Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end

-- ***********************************************************************
-- End Of Session Packet: SoupBinTCP server signals end of session; client may now disconnect.
-- Carries no payload

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_session_packet = {}

-- Display: End Of Session Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_session_packet.display = function(packet, parent, length)
  return "End Of Session Packet"
end


-- Dissect: End Of Session Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_session_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_session_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat Packet: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_heartbeat_packet = {}

-- Display: Server Heartbeat Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_heartbeat_packet.display = function(packet, parent, length)
  return "Server Heartbeat Packet"
end


-- Dissect: Server Heartbeat Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_heartbeat_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_heartbeat_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- End Of Replay Sequence Message: The End of replay Sequence message reflects the sequence number
-- at the time replay of existing messages is complete.

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_replay_sequence_message = {}

-- Size: End Of Replay Sequence Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_replay_sequence_message.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_replay_sequence_number.size

-- Display: End Of Replay Sequence Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_replay_sequence_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Replay Sequence Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_replay_sequence_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- End Of Replay Sequence Number: Alphanumeric
  index, end_of_replay_sequence_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_replay_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Replay Sequence Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_replay_sequence_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.end_of_replay_sequence_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_replay_sequence_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_replay_sequence_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_replay_sequence_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_message = {}

-- Dispatch: Sequenced Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_message.dispatch = {
  ["S"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.system_event_message.dissect,
  ["m"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.derivative_directory_message.dissect,
  ["H"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trading_action_message.dissect,
  ["r"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_order_short_form_message.dissect,
  ["o"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_order_long_form_message.dissect,
  ["j"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_quote_short_form_message.dissect,
  ["J"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.add_quote_long_form_message.dissect,
  ["e"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_executed_message.dissect,
  ["c"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_executed_with_price_message.dissect,
  ["X"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.order_cancel_message.dissect,
  ["u"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_replace_short_form_message.dissect,
  ["U"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_replace_long_form_message.dissect,
  ["D"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_delete_message.dissect,
  ["G"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.single_side_update_message.dissect,
  ["k"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_replace_short_form_message.dissect,
  ["K"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_replace_long_form_message.dissect,
  ["Y"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.quote_delete_message.dissect,
  ["q"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.trade_message.dissect,
  ["O"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.net_order_imbalance_message.dissect,
  ["M"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_replay_sequence_message.dissect,
}

-- Dissect: Sequenced Message
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.accepted_sequence_number.current)
      end
      local value = flow.sequence.next
      if value ~= nil then
        if memo == nil then
          memo = {}
          flow.sequence.frames[packet.number] = memo
        end
        memo[#memo + 1] = value
        flow.sequence.next = value + 1
        if show.sequences then
          local sequence = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.stream_frame ~= packet.number or nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.stream_occurrence >= #memo then
          nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.stream_frame = packet.number
          nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.stream_occurrence = 0
        end
        nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.stream_occurrence = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.stream_occurrence + 1
        local value = memo[nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 20 values
  index, sequenced_message_type = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 20 branches
  index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.sequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_rejected_packet = {}

-- Size: Login Rejected Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_rejected_packet.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reject_reason_code.size

-- Display: Login Rejected Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.login_rejected_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_accepted_packet = {}

-- Size: Login Accepted Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_accepted_packet.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.accepted_session.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.accepted_sequence_number.size

-- Display: Login Accepted Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.login_accepted_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.debug_packet = {}

-- Calculate size of: Debug Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.debug_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_payload = {}

-- Dispatch: Server Payload
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_payload.dispatch = {
  ["+"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.debug_packet.dissect,
  ["A"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_accepted_packet.dissect,
  ["J"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_rejected_packet.dissect,
  ["S"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.sequenced_data_packet.dissect,
  ["H"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_heartbeat_packet.dissect,
  ["Z"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.end_of_session_packet.dissect,
}

-- Dissect: Server Payload
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: Packet header of a packet sent by the server

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_header = {}

-- Size: Server Packet Header
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_header.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_length.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_type.size

-- Display: Server Packet Header
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.server_packet_header, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):uint() + 2

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Server Packet: SoupBinTCP Packet sent by the server

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet = {}

-- Verify required size of Tcp packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet_header.size
end

-- Dissect Server Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
  end
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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

-- ***********************************************************************
-- Logout Request Packet: SoupBinTCP client requests session logout; server completes any in-flight
-- messages then closes. Carries no payload

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.logout_request_packet = {}

-- Display: Logout Request Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.logout_request_packet.display = function(packet, parent, length)
  return "Logout Request Packet"
end


-- Dissect: Logout Request Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.logout_request_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.logout_request_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat Packet: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_heartbeat_packet = {}

-- Display: Client Heartbeat Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_heartbeat_packet.display = function(packet, parent, length)
  return "Client Heartbeat Packet"
end


-- Dissect: Client Heartbeat Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_heartbeat_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_heartbeat_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String
  index, unsequenced_message_type = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Unsequenced Message
  local size_of_unsequenced_message = packet_length - 2

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_message.dissect(buffer, index, packet, parent, size_of_unsequenced_message)

  return index
end

-- Dissect: Unsequenced Data Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_request_packet = {}

-- Size: Login Request Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_request_packet.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.username.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.password.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.requested_session.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.requested_sequence_number.size

-- Display: Login Request Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.login_request_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_payload = {}

-- Dispatch: Client Payload
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_payload.dispatch = {
  ["+"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.debug_packet.dissect,
  ["L"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.login_request_packet.dissect,
  ["U"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.unsequenced_data_packet.dissect,
  ["R"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_heartbeat_packet.dissect,
  ["O"] = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.logout_request_packet.dissect,
}

-- Dissect: Client Payload
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: Packet header of a packet sent by the client

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_header = {}

-- Size: Client Packet Header
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_header.size =
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_length.size + 
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_type.size

-- Display: Client Packet Header
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.client_packet_header, buffer(offset, 0))
    local index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):uint() + 2

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Client Packet: SoupBinTCP Packet sent by the client

nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet = {}

-- Verify required size of Tcp packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet_header.size
end

-- Dissect Client Packet
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.init()
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.accepted_sequence_number.current = nil
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.conversation.current = nil
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.conversation.flows = {}
end

-- Connection roles for Nasdaq PhlxOptions DepthOfMarket Itch 2.1.2026: Client is the initiator, Server is the acceptor
-- Initiator endpoint of each conversation, recorded from its first frame
local initiators = {}

-- Conversations whose first frame proved to be the acceptor's: the heuristic swaps the sides
local swapped = {}

-- Endpoint key of an address and port
local function endpoint(address, port)
  return tostring(address)..":"..tostring(port)
end


-- Conversation key, the same in both directions
local function conversation(packet)
  local source = endpoint(packet.src, packet.src_port)
  local destination = endpoint(packet.dst, packet.dst_port)

  if source < destination then
    return source.." "..destination
  end

  return destination.." "..source
end


-- Connection role of the frame's sender
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.role = function(packet, buffer)
  if omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.acceptor_port

  if acceptor_port ~= 0 and packet.dst_port == acceptor_port then
    return "initiator"
  end

  if acceptor_port ~= 0 and packet.src_port == acceptor_port then
    return "acceptor"
  end

  local key = conversation(packet)
  local sender = endpoint(packet.src, packet.src_port)

  if initiators[key] == nil then
    initiators[key] = sender
  end

  local sender_initiated = initiators[key] == sender

  if omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.prefs.swap_sides then
    sender_initiated = not sender_initiated
  end

  if swapped[key] then
    sender_initiated = not sender_initiated
  end

  if sender_initiated then
    return "initiator"
  end

  return "acceptor"
end


-- Swap the resolved sides of the frame's conversation
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nasdaq PhlxOptions DepthOfMarket Itch 2.1.2026
function omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.name

  if packet.port_type == 2 then
    local role = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.role(packet, buffer)

    if role == "initiator" then
      -- Dissect protocol
      local protocol = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026, buffer(), omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.description, "("..buffer:len().." Bytes)")
      return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet.dissect(buffer, packet, protocol)
    end

    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026, buffer(), omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.description, "("..buffer:len().." Bytes)")
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet.dissect(buffer, packet, protocol)
  end

  if packet.port_type == 3 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026, buffer(), omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.description, "("..buffer:len().." Bytes)")
    return nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet.dissect(buffer, packet, protocol)
  end
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet.fingerprint = function(buffer)
  if buffer:len() < 3 then
    return false
  end

  local client_packet_type = buffer(2, 1):string()

  -- Debug Packet
  if client_packet_type == "+" then
    return true
  end

  -- Login Request Packet
  if client_packet_type == "L" then
    return true
  end

  -- Unsequenced Data Packet
  if client_packet_type == "U" then
    return true
  end

  -- Client Heartbeat Packet
  if client_packet_type == "R" then
    return true
  end

  -- Logout Request Packet
  if client_packet_type == "O" then
    return true
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet.fingerprint = function(buffer)
  if buffer:len() < 3 then
    return false
  end

  local server_packet_type = buffer(2, 1):string()

  -- Debug Packet
  if server_packet_type == "+" then
    return true
  end

  -- Login Accepted Packet
  if server_packet_type == "A" then
    return true
  end

  -- Login Rejected Packet
  if server_packet_type == "J" then
    return true
  end

  -- Sequenced Data Packet
  if server_packet_type == "S" then
    return true
  end

  -- Server Heartbeat Packet
  if server_packet_type == "H" then
    return true
  end

  -- End Of Session Packet
  if server_packet_type == "Z" then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq PhlxOptions DepthOfMarket Itch 2.1.2026 (Tcp)
local function omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026
  omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq PhlxOptions DepthOfMarket Itch 2.1.2026 (Tcp)
local function omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026
  omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq PhlxOptions DepthOfMarket Itch 2.1.2026 (Udp)
local function omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026
  omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq PhlxOptions DepthOfMarket Itch 2.1.2026 (Tcp): apply the heuristic of the sender's connection role
local function omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026_tcp_heuristic(buffer, packet, parent)
  local role = nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.role(packet)
  local initiator = omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026_tcp_initiator_heuristic
  local acceptor = omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026.swap(packet)

  return false
end

-- Register Heuristics for Nasdaq PhlxOptions DepthOfMarket Itch 2.1.2026
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026:register_heuristic("tcp", omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026_tcp_heuristic)
omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026:register_heuristic("udp", omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026_udp_heuristic)

-- Register Nasdaq PhlxOptions DepthOfMarket Itch 2.1.2026 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026)

-- Register Nasdaq PhlxOptions DepthOfMarket Itch 2.1.2026 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_phlxoptions_depthofmarket_itch_v2_1_2026)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 2.1.2026
--   Date: Wednesday, July 8, 2026
--   Specification: Options_Depth_of_Market_Feed_2.1.pdf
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
