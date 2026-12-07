-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq PhlxOptions SpreadDepthOfMarket Itch 2.1 Protocol
local omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1 = Proto("Omi.Nasdaq.PhlxOptions.SpreadDepthOfMarket.Itch.v2.1", "Nasdaq PhlxOptions SpreadDepthOfMarket Itch 2.1")

-- Protocol table
local nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq PhlxOptions SpreadDepthOfMarket Itch 2.1 Fields
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.accepted_session = ProtoField.new("Accepted Session", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.auction_duration = ProtoField.new("Auction Duration", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.auctionduration", ftypes.UINT32, nil, nil, nil, "User defined for Auction Duration. In milliseconds between 3,000 and 300,000")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.auction_event = ProtoField.new("Auction Event", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.auctionevent", ftypes.STRING)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.auction_id = ProtoField.new("Auction Id", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.auctionid", ftypes.UINT32, nil, nil, nil, "Uniquely identifies the Auction for the trading day.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.auction_type = ProtoField.new("Auction Type", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.auctiontype", ftypes.STRING, nil, nil, nil, "Type of Auction")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.change_reason = ProtoField.new("Change Reason", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.changereason", ftypes.STRING)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.client_packet_type = ProtoField.new("Packet Type", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.cmta = ProtoField.new("Cmta", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.cmta", ftypes.STRING, nil, nil, nil, "Attributable Order may provide CMTA to disseminate with order; Spaces when not set")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.cross_number = ProtoField.new("Cross Number", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.crossnumber", ftypes.UINT32, nil, nil, nil, "Trade Group Id. Ties together all trades of a given atomic transaction in the matching engine.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.cross_type = ProtoField.new("Cross Type", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.crosstype", ftypes.STRING)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.current_trading_state = ProtoField.new("Current Trading State", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.currenttradingstate", ftypes.STRING)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.debug_text = ProtoField.new("Debug Text", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.depth_order_capacity = ProtoField.new("Depth Order Capacity", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.depthordercapacity", ftypes.STRING, nil, nil, nil, "Indicates the order capacity")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.depth_side = ProtoField.new("Depth Side", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.depthside", ftypes.STRING, nil, nil, nil, "Indicates the side of the order")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.end_of_replay_sequence_number = ProtoField.new("End Of Replay Sequence Number", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.endofreplaysequencenumber", ftypes.STRING, nil, nil, nil, "Sequence number once the replay is complete.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.event_code = ProtoField.new("Event Code", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.eventcode", ftypes.STRING, nil, nil, nil, "Refer to System Event Codes below")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.exec_flag = ProtoField.new("Exec Flag", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.execflag", ftypes.STRING)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.executed_volume = ProtoField.new("Executed Volume", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.executedvolume", ftypes.UINT32, nil, nil, nil, "The total quantity executed")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.expiration_day = ProtoField.new("Expiration Day", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.expirationday", ftypes.UINT8, nil, nil, nil, "Day of the Month of expiration (1-31)")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.expiration_month = ProtoField.new("Expiration Month", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.expirationmonth", ftypes.UINT8, nil, nil, nil, "Expiration Month of the option (1-12)")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.expiration_year = ProtoField.new("Expiration Year", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.expirationyear", ftypes.UINT8, nil, nil, nil, "Last two digits of the year of the option expiration")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.explicit_strike_price = ProtoField.new("Explicit Strike Price", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.explicitstrikeprice", ftypes.DOUBLE, nil, nil, nil, "Explicit strike price. Refer to Data Types for field processing notes. Zero (0) for Stock Leg.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.flex_dac_leg_information = ProtoField.new("Flex Dac Leg Information", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.flexdacleginformation", ftypes.STRING)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.giveup = ProtoField.new("Giveup", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.giveup", ftypes.STRING, nil, nil, nil, "Attributable Order may provide Give-up to disseminate with order; Spaces when not set")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.leg_information = ProtoField.new("Leg Information", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.leginformation", ftypes.STRING)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.leg_ratio = ProtoField.new("Leg Ratio", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.legratio", ftypes.UINT32)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.match_number = ProtoField.new("Match Number", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.matchnumber", ftypes.UINT32, nil, nil, nil, "Execution Id. Identifies the component of an execution. Unique for a given day.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.message_count = ProtoField.new("Message Count", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.message_length = ProtoField.new("Message Length", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.message_type = ProtoField.new("Message Type", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.new_order_reference_number = ProtoField.new("New Order Reference Number", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.neworderreferencenumber", ftypes.UINT64, nil, nil, nil, "The new reference number associated with the new order")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.number_of_flex_dac_legs = ProtoField.new("Number Of Flex Dac Legs", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.numberofflexdaclegs", ftypes.UINT8, nil, nil, nil, "Number of Flex DAC legs in the strategy Legs")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.number_of_legs = ProtoField.new("Number Of Legs", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.numberoflegs", ftypes.UINT8, nil, nil, nil, "Number of legs in the strategy")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.option_id = ProtoField.new("Option Id", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.optionid", ftypes.UINT32, nil, nil, nil, "Option ID for this leg, valid for the trading day.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.option_type = ProtoField.new("Option Type", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.optiontype", ftypes.STRING)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.order_capacity = ProtoField.new("Order Capacity", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.ordercapacity", ftypes.STRING, nil, nil, nil, "Indicates the order capacity")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.order_reference_number = ProtoField.new("Order Reference Number", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.orderreferencenumber", ftypes.UINT64, nil, nil, nil, "The unique reference number assigned to the new order.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.order_type = ProtoField.new("Order Type", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.ordertype", ftypes.STRING)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.original_order_reference_number = ProtoField.new("Original Order Reference Number", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.originalorderreferencenumber", ftypes.UINT64, nil, nil, nil, "The original reference number associated with the order being replaced.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.owner_id = ProtoField.new("Owner Id", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.ownerid", ftypes.STRING, nil, nil, nil, "Attributable Order may provide Firm ID to disseminate with order; Spaces when not set")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.packet_length = ProtoField.new("Packet Length", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.password = ProtoField.new("Password", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.price_long = ProtoField.new("Price Long", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.pricelong", ftypes.DOUBLE, nil, nil, nil, "The display price of the new order being added to the book.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.price_short = ProtoField.new("Price Short", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.priceshort", ftypes.DOUBLE, nil, nil, nil, "The display price of the new order being added to the book.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.requested_session = ProtoField.new("Requested Session", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.reserved_1 = ProtoField.new("Reserved 1", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.reserved1", ftypes.BYTES, nil, nil, nil, "Not applicable for complex, will be conveyed as space \" \"")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.reserved_16 = ProtoField.new("Reserved 16", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.reserved16", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.reserved_3 = ProtoField.new("Reserved 3", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.reserved3", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.reserved_4 = ProtoField.new("Reserved 4", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.reserved4", ftypes.BYTES, nil, nil, nil, "Not applicable for complex, will be set to zero \"0\"")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.reserved_8 = ProtoField.new("Reserved 8", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.response_price = ProtoField.new("Response Price", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.responseprice", ftypes.DOUBLE, nil, nil, nil, "Price of the aggregated auction responses in fixed point format with 6 whole number places followed by 4 decimal digits.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.response_size = ProtoField.new("Response Size", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.responsesize", ftypes.UINT32, nil, nil, nil, "Size of the aggregated auction responses at the best price (zero if not shown).")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.scope = ProtoField.new("Scope", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.scope", ftypes.STRING)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.security_symbol = ProtoField.new("Security Symbol", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.securitysymbol", ftypes.STRING, nil, nil, nil, "Denotes the option root symbol (security symbol)")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.server_packet_type = ProtoField.new("Packet Type", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.session = ProtoField.new("Session", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.side = ProtoField.new("Side", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.side", ftypes.STRING, nil, nil, nil, "Indicates the side of the order")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.size = ProtoField.new("Size", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.size", ftypes.UINT32)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.strategy_id = ProtoField.new("Strategy Id", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.strategyid", ftypes.UINT32, nil, nil, nil, "Option ID assigned daily. Valid for trading day")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.strategy_id_order_reference = ProtoField.new("Strategy Id Order Reference", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.strategyidorderreference", ftypes.UINT32, nil, nil, nil, "Integer ID of the Strategy, as defined in the Complex Strategy Message")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.strategy_type = ProtoField.new("Strategy Type", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.strategytype", ftypes.STRING)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.timestamp", ftypes.UINT64, nil, nil, nil, "Nanoseconds since midnight.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.tracking_number = ProtoField.new("Tracking Number", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.trackingnumber", ftypes.UINT16, nil, nil, nil, "Internal system tracking number")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.trade_condition = ProtoField.new("Trade Condition", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.tradecondition", ftypes.STRING, nil, nil, nil, "The Trade Condition is the same as defined in the OPRA specification.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.trade_type = ProtoField.new("Trade Type", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.tradetype", ftypes.STRING, nil, nil, nil, "Trade Type Identifier")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Underlying Symbol for the strategy. All legs in this strategy belong to this Underlying")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "The unsequenced (client to server) message carried by the packet, opaque bytes unless an application source dispatches it")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.username = ProtoField.new("Username", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.username", ftypes.STRING, nil, nil, nil, "Session username")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.volume_long = ProtoField.new("Volume Long", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.volumelong", ftypes.UINT32, nil, nil, nil, "The total quantity of the new order being added to the book")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.volume_short = ProtoField.new("Volume Short", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.volumeshort", ftypes.UINT16, nil, nil, nil, "The total quantity of the new order being added to the book")

-- Nasdaq PhlxOptions SpreadDepthOfMarket Itch 2.1 Framing
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.client_packet = ProtoField.new("Tcp Packet", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.client_packet_header = ProtoField.new("Tcp Packet Header", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.message = ProtoField.new("Message", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.message_header = ProtoField.new("Message Header", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.packet = ProtoField.new("Packet", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.server_packet = ProtoField.new("Tcp Packet", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.server_packet_header = ProtoField.new("Tcp Packet Header", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Nasdaq PhlxOptions SpreadDepthOfMarket 2.1 Application Messages
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.add_order_long_form_message = ProtoField.new("Add Order Long Form Message", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.addorderlongformmessage", ftypes.STRING, nil, nil, nil, "A Complex Add Order Message indicates that a new order has been accepted and was added to the displayable book. Long form.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.add_order_short_form_message = ProtoField.new("Add Order Short Form Message", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.addordershortformmessage", ftypes.STRING, nil, nil, nil, "A Complex Add Order Message indicates that a new order has been accepted and was added to the displayable book.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.complex_strategy_auction_message = ProtoField.new("Complex Strategy Auction Message", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.complexstrategyauctionmessage", ftypes.STRING, nil, nil, nil, "This message is used to announce strategy auctions. The start of auction is announced, followed by possible updates on the auction, and announcing the end of the auction.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.complex_strategy_directory_message = ProtoField.new("Complex Strategy Directory Message", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.complexstrategydirectorymessage", ftypes.STRING, nil, nil, nil, "A Complex Strategy Directory Message containing the strategy definition will be sent whenever a complex order is added in the system.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.complex_strategy_trade_message = ProtoField.new("Complex Strategy Trade Message", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.complexstrategytrademessage", ftypes.STRING, nil, nil, nil, "This Options Trade Message is designed to provide execution details for normal match events involving non-display able order types.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.end_of_replay_sequence_message = ProtoField.new("End Of Replay Sequence Message", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.endofreplaysequencemessage", ftypes.STRING, nil, nil, nil, "The End of replay Sequence message reflects the sequence number at the time replay of existing messages is complete.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.single_side_delete_message = ProtoField.new("Single Side Delete Message", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.singlesidedeletemessage", ftypes.STRING, nil, nil, nil, "The message is sent when an order is being cancelled. All remaining contracts are no longer accessible so the side should be removed from the book.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.single_side_executed_message = ProtoField.new("Single Side Executed Message", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.singlesideexecutedmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever a Side order is executed in whole or in part.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.single_side_executed_with_price_message = ProtoField.new("Single Side Executed With Price Message", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.singlesideexecutedwithpricemessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an incoming Side order is executed against the book in whole or in part at a price different from the initial display price.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.single_side_replace_long_form_message = ProtoField.new("Single Side Replace Long Form Message", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.singlesidereplacelongformmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order on the book is replaced. The replacement has a new sequence number and replaces the prior sequence number. Long form.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.single_side_replace_short_form_message = ProtoField.new("Single Side Replace Short Form Message", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.singlesidereplaceshortformmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order on the book is replaced. The replacement has a new sequence number and replaces the prior sequence number.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.single_side_update_message = ProtoField.new("Single Side Update Message", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.singlesideupdatemessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order is being updated for price and (or) contracts. The reference number associated with the order is unchanged.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.strategy_trading_action_message = ProtoField.new("Strategy Trading Action Message", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.strategytradingactionmessage", ftypes.STRING, nil, nil, nil, "The options system uses this administrative message to indicate the current trading status of an index or equity option within the options market.")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.systemeventmessage", ftypes.STRING, nil, nil, nil, "The system event message type is used to signal a market or data feed handler event.")

-- Nasdaq PhlxOptions SpreadDepthOfMarket 2.1 Session Messages
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.client_heartbeat_packet = ProtoField.new("Client Heartbeat Packet", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.clientheartbeatpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.debug_packet = ProtoField.new("Debug Packet", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.end_of_session_packet = ProtoField.new("End Of Session Packet", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.endofsessionpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.login_request_packet = ProtoField.new("Login Request Packet", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.logout_request_packet = ProtoField.new("Logout Request Packet", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.logoutrequestpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.server_heartbeat_packet = ProtoField.new("Server Heartbeat Packet", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.serverheartbeatpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Nasdaq PhlxOptions SpreadDepthOfMarket Itch 2.1 Generated Fields
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.flex_dac_leg_information_index = ProtoField.new("Flex Dac Leg Information Index", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.flexdacleginformationindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.leg_information_index = ProtoField.new("Leg Information Index", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.leginformationindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.message_index = ProtoField.new("Message Index", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.messageindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.messagesequencenumber", ftypes.UINT64)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.sequenceddatapacketsequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.experts.not_a_number = ProtoExpert.new("nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.experts.undecoded = ProtoExpert.new("nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.experts.trailing_bytes = ProtoExpert.new("nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.experts.packet_length_too_small = ProtoExpert.new("nasdaq.phlxoptions.spreaddepthofmarket.itch.v2.1.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Nasdaq PhlxOptions SpreadDepthOfMarket Itch 2.1 Formatting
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
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp_format = 3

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

-- Nasdaq PhlxOptions SpreadDepthOfMarket Itch 2.1 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.repeating_groups = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Nasdaq PhlxOptions SpreadDepthOfMarket Itch 2.1 Show Options
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_headers then
    show.headers = omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_headers
  end
  if show.padding ~= omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_padding then
    show.padding = omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_padding
  end
  if show.repeating_groups ~= omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_repeating_groups then
    show.repeating_groups = omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_repeating_groups
  end
  if show.session_messages ~= omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_session_messages then
    show.session_messages = omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_session_messages
  end
  if show.structs ~= omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_structs then
    show.structs = omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_indexes then
    show.indexes = omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_sequences then
    show.sequences = omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.show_sequences
  end
  if nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp_format ~= omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.timestamp_format then
    nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp_format = omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.timestamp_format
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
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.conversation = {}
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.stream_frame = nil
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.conversation.data = function(packet)
  local key = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.conversation.key(packet)
  local data = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.conversation.current = nil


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
-- Nasdaq PhlxOptions SpreadDepthOfMarket Itch 2.1 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.accepted_session = {}

-- Size: Accepted Session
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.accepted_session.size = 10

-- Display: Accepted Session
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Duration: User defined for Auction Duration. In milliseconds between 3,000 and 300,000

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_duration = {}

-- Size: Auction Duration
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_duration.size = 4

-- Parse: Auction Duration
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_duration.parse = TvbRange.uint

-- Display: Auction Duration
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_duration.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Auction Duration: Not Applicable"
  end

  return "Auction Duration: "..value
end

-- Dissect: Auction Duration
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_duration.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_duration.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_duration.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_duration.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.auction_duration, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Event

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_event = {}

-- Size: Auction Event
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_event.size = 1

-- Parse: Auction Event
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_event.parse = TvbRange.string

-- Display: Auction Event
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_event.labels = {
  ["S"] = "Auction Event: Start (S)",
  ["U"] = "Auction Event: Auction Update (U)",
  ["E"] = "Auction Event: End Of Auction (E)",
}

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_event.display = function(value)
  return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_event.labels[value] or "Auction Event: Unknown("..value..")"
end

-- Dissect: Auction Event
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_event.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_event.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_event.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.auction_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Id: Uniquely identifies the Auction for the trading day.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_id = {}

-- Size: Auction Id
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_id.size = 4

-- Parse: Auction Id
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_id.parse = TvbRange.uint

-- Display: Auction Id
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_id.display = function(value)
  return "Auction Id: "..value
end

-- Dissect: Auction Id
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_id.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: Type of Auction

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_type = {}

-- Size: Auction Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_type.size = 1

-- Parse: Auction Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_type.parse = TvbRange.string

-- Display: Auction Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_type.labels = {
  ["E"] = "Auction Type: Complex Exposure (E)",
  ["P"] = "Auction Type: Price Improvement Pim Auction (P)",
  ["C"] = "Auction Type: Facilitation (C)",
  ["S"] = "Auction Type: Solicitation (S)",
  ["X"] = "Auction Type: Flex Auction (X)",
}

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_type.display = function(value)
  return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_type.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Change Reason

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.change_reason = {}

-- Size: Change Reason
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.change_reason.size = 1

-- Parse: Change Reason
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.change_reason.parse = TvbRange.string

-- Display: Change Reason
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.change_reason.labels = {
  ["U"] = "Change Reason: User (U)",
}

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.change_reason.display = function(value)
  return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.change_reason.labels[value] or "Change Reason: Unknown("..value..")"
end

-- Dissect: Change Reason
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.change_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.change_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.change_reason.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.change_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.change_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type sent by the client

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_type = {}

-- Size: Client Packet Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_type.size = 1

-- Parse: Client Packet Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_type.display = function(value)
  return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_type.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cmta: Attributable Order may provide CMTA to disseminate with order; Spaces when not set

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cmta = {}

-- Size: Cmta
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cmta.size = 6

-- Display: Cmta
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cmta.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cmta: No Value"
  end

  return "Cmta: "..value
end

-- Dissect: Cmta
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cmta.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cmta.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cmta.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Cmta: No Value"
  end

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.cmta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Number: Trade Group Id. Ties together all trades of a given atomic transaction in the
-- matching engine.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_number = {}

-- Size: Cross Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_number.size = 4

-- Parse: Cross Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_number.parse = TvbRange.uint

-- Display: Cross Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_number.display = function(value)
  return "Cross Number: "..value
end

-- Dissect: Cross Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_number.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.cross_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Type

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_type = {}

-- Size: Cross Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_type.size = 1

-- Parse: Cross Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_type.parse = TvbRange.string

-- Display: Cross Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_type.labels = {
  ["E"] = "Cross Type: Complex Exposure Auction (E)",
  ["O"] = "Cross Type: Opening Auction (O)",
  ["R"] = "Cross Type: Reopening Auction (R)",
  ["P"] = "Cross Type: Price Improvement Pim Auction (P)",
  ["C"] = "Cross Type: Facilitation (C)",
  ["S"] = "Cross Type: Solicitation (S)",
  ["X"] = "Cross Type: Flex Auction (X)",
  ["N"] = "Cross Type: None (N)",
}

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_type.display = function(value)
  return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_type.labels[value] or "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_type.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.cross_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Trading State

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.current_trading_state = {}

-- Size: Current Trading State
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.current_trading_state.size = 1

-- Parse: Current Trading State
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.current_trading_state.parse = TvbRange.string

-- Display: Current Trading State
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.current_trading_state.labels = {
  ["H"] = "Current Trading State: Halt In Effect (H)",
  ["T"] = "Current Trading State: Continuous Trading (T)",
  ["I"] = "Current Trading State: Pre Open (I)",
  ["O"] = "Current Trading State: Opening Auction (O)",
  ["R"] = "Current Trading State: Re Opening (R)",
  ["X"] = "Current Trading State: Closed (X)",
}

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.current_trading_state.display = function(value)
  return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.current_trading_state.labels[value] or "Current Trading State: Unknown("..value..")"
end

-- Dissect: Current Trading State
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.current_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.current_trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.current_trading_state.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.current_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.current_trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debug Text: Free form human readable text

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.debug_text = {}

-- Display: Debug Text
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.debug_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Depth Order Capacity: Indicates the order capacity

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_order_capacity = {}

-- Size: Depth Order Capacity
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_order_capacity.size = 1

-- Parse: Depth Order Capacity
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_order_capacity.parse = TvbRange.string

-- Display: Depth Order Capacity
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_order_capacity.labels = {
  ["C"] = "Depth Order Capacity: Customer (C)",
  ["F"] = "Depth Order Capacity: Firm (F)",
  ["M"] = "Depth Order Capacity: Nasdaq Registered Market Maker (M)",
  ["B"] = "Depth Order Capacity: Broker Dealer Order (B)",
  ["P"] = "Depth Order Capacity: Professional Order (P)",
  ["O"] = "Depth Order Capacity: Other Exchange Registered Market Maker (O)",
  ["J"] = "Depth Order Capacity: Jbo Joint Back Office Only Phlx (J)",
}

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_order_capacity.display = function(value)
  return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_order_capacity.labels[value] or "Depth Order Capacity: Unknown("..value..")"
end

-- Dissect: Depth Order Capacity
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_order_capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_order_capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_order_capacity.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_order_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.depth_order_capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Depth Side: Indicates the side of the order

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_side = {}

-- Size: Depth Side
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_side.size = 1

-- Parse: Depth Side
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_side.parse = TvbRange.string

-- Display: Depth Side
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_side.labels = {
  ["B"] = "Depth Side: Buy (B)",
  ["S"] = "Depth Side: Sell (S)",
  ["O"] = "Depth Side: Buy Market (O)",
  ["P"] = "Depth Side: Sell Market (P)",
}

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_side.display = function(value)
  return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_side.labels[value] or "Depth Side: Unknown("..value..")"
end

-- Dissect: Depth Side
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_side.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_side.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.depth_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Of Replay Sequence Number: Sequence number once the replay is complete.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_replay_sequence_number = {}

-- Size: End Of Replay Sequence Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_replay_sequence_number.size = 20

-- Display: End Of Replay Sequence Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_replay_sequence_number.display = function(value)
  return "End Of Replay Sequence Number: "..value
end

-- Dissect: End Of Replay Sequence Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_replay_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_replay_sequence_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_replay_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.end_of_replay_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: Refer to System Event Codes below

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.event_code = {}

-- Size: Event Code
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.event_code.size = 1

-- Parse: Event Code
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Opening Process (Q)",
  ["N"] = "Event Code: Start Of Normal Hours Closing Process (N)",
  ["L"] = "Event Code: Start Of Late Hours Closing Process (L)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
  ["W"] = "Event Code: End Of Wco Early Closing (W)",
}

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.event_code.display = function(value)
  return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.event_code.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Flag

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.exec_flag = {}

-- Size: Exec Flag
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.exec_flag.size = 1

-- Parse: Exec Flag
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.exec_flag.parse = TvbRange.string

-- Display: Exec Flag
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.exec_flag.labels = {
  ["N"] = "Exec Flag: None (N)",
  ["A"] = "Exec Flag: Aon (A)",
}

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.exec_flag.display = function(value)
  return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.exec_flag.labels[value] or "Exec Flag: Unknown("..value..")"
end

-- Dissect: Exec Flag
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.exec_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.exec_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.exec_flag.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.exec_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.exec_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Volume: The total quantity executed

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.executed_volume = {}

-- Size: Executed Volume
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.executed_volume.size = 4

-- Parse: Executed Volume
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.executed_volume.parse = TvbRange.uint

-- Display: Executed Volume
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.executed_volume.display = function(value)
  return "Executed Volume: "..value
end

-- Dissect: Executed Volume
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.executed_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.executed_volume.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.executed_volume.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.executed_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.executed_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Day: Day of the Month of expiration (1-31)

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_day = {}

-- Size: Expiration Day
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_day.size = 1

-- Parse: Expiration Day
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_day.parse = TvbRange.uint

-- Display: Expiration Day
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_day.display = function(value)
  return "Expiration Day: "..value
end

-- Dissect: Expiration Day
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_day.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_day.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_day.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.expiration_day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Month: Expiration Month of the option (1-12)

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_month = {}

-- Size: Expiration Month
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_month.size = 1

-- Parse: Expiration Month
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_month.parse = TvbRange.uint

-- Display: Expiration Month
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_month.display = function(value)
  return "Expiration Month: "..value
end

-- Dissect: Expiration Month
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_month.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_month.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_month.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.expiration_month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Year: Last two digits of the year of the option expiration

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_year = {}

-- Size: Expiration Year
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_year.size = 1

-- Parse: Expiration Year
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_year.parse = TvbRange.uint

-- Display: Expiration Year
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_year.display = function(value)
  return "Expiration Year: "..value
end

-- Dissect: Expiration Year
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_year.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_year.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_year.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.expiration_year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Explicit Strike Price: Explicit strike price. Refer to Data Types for field processing notes.
-- Zero (0) for Stock Leg.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.explicit_strike_price = {}

-- Size: Explicit Strike Price
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.explicit_strike_price.size = 4

-- Parse: Explicit Strike Price
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.explicit_strike_price.parse = TvbRange.int

-- Display: Explicit Strike Price
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.explicit_strike_price.display = function(value)
  return "Explicit Strike Price: "..value
end

-- Translate: Explicit Strike Price
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.explicit_strike_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Explicit Strike Price
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.explicit_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.explicit_strike_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.explicit_strike_price.parse(range)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.explicit_strike_price.translate(raw)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.explicit_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.explicit_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Giveup: Attributable Order may provide Give-up to disseminate with order; Spaces when not set

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.giveup = {}

-- Size: Giveup
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.giveup.size = 6

-- Display: Giveup
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.giveup.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Giveup: No Value"
  end

  return "Giveup: "..value
end

-- Dissect: Giveup
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.giveup.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.giveup.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.giveup.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Giveup: No Value"
  end

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.giveup, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.leg_ratio = {}

-- Size: Leg Ratio
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.leg_ratio.size = 4

-- Parse: Leg Ratio
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.leg_ratio.parse = TvbRange.uint

-- Display: Leg Ratio
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.leg_ratio.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.leg_ratio.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: Execution Id. Identifies the component of an execution. Unique for a given day.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.match_number = {}

-- Size: Match Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.match_number.size = 4

-- Parse: Match Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.match_number.parse = TvbRange.uint

-- Display: Match Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.match_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.match_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.match_number.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_count = {}

-- Size: Message Count
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_count.size = 2

-- Parse: Message Count
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_count.parse = TvbRange.uint

-- Display: Message Count
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_count.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_length = {}

-- Size: Message Length
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_length.size = 2

-- Parse: Message Length
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_length.parse = TvbRange.uint

-- Display: Message Length
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_length.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_type = {}

-- Size: Message Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_type.size = 1

-- Parse: Message Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_type.labels = {
  ["S"] = "Message Type: System Event Message (S)",
  ["s"] = "Message Type: Complex Strategy Directory Message (s)",
  ["H"] = "Message Type: Strategy Trading Action Message (H)",
  ["r"] = "Message Type: Add Order Short Form Message (r)",
  ["o"] = "Message Type: Add Order Long Form Message (o)",
  ["t"] = "Message Type: Single Side Executed Message (t)",
  ["T"] = "Message Type: Single Side Executed With Price Message (T)",
  ["i"] = "Message Type: Single Side Replace Short Form Message (i)",
  ["I"] = "Message Type: Single Side Replace Long Form Message (I)",
  ["D"] = "Message Type: Single Side Delete Message (D)",
  ["P"] = "Message Type: Single Side Update Message (P)",
  ["q"] = "Message Type: Complex Strategy Trade Message (q)",
  ["a"] = "Message Type: Complex Strategy Auction Message (a)",
}

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_type.display = function(value)
  return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_type.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Order Reference Number: The new reference number associated with the new order

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.new_order_reference_number = {}

-- Size: New Order Reference Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.new_order_reference_number.size = 8

-- Parse: New Order Reference Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.new_order_reference_number.parse = TvbRange.uint64

-- Display: New Order Reference Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.new_order_reference_number.display = function(value)
  return "New Order Reference Number: "..value
end

-- Dissect: New Order Reference Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.new_order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.new_order_reference_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.new_order_reference_number.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.new_order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.new_order_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Flex Dac Legs: Number of Flex DAC legs in the strategy Legs

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.number_of_flex_dac_legs = {}

-- Size: Number Of Flex Dac Legs
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.number_of_flex_dac_legs.size = 1

-- Parse: Number Of Flex Dac Legs
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.number_of_flex_dac_legs.parse = TvbRange.uint

-- Display: Number Of Flex Dac Legs
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.number_of_flex_dac_legs.display = function(value)
  return "Number Of Flex Dac Legs: "..value
end

-- Dissect: Number Of Flex Dac Legs
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.number_of_flex_dac_legs.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.number_of_flex_dac_legs.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.number_of_flex_dac_legs.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.number_of_flex_dac_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.number_of_flex_dac_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Legs: Number of legs in the strategy

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.number_of_legs = {}

-- Size: Number Of Legs
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.number_of_legs.size = 1

-- Parse: Number Of Legs
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.number_of_legs.parse = TvbRange.uint

-- Display: Number Of Legs
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.number_of_legs.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.number_of_legs.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Id: Option ID for this leg, valid for the trading day.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.option_id = {}

-- Size: Option Id
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.option_id.size = 4

-- Parse: Option Id
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.option_id.parse = TvbRange.uint

-- Display: Option Id
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.option_id.display = function(value)
  return "Option Id: "..value
end

-- Dissect: Option Id
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.option_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.option_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.option_id.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.option_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.option_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.option_type = {}

-- Size: Option Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.option_type.size = 1

-- Parse: Option Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.option_type.parse = TvbRange.string

-- Display: Option Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.option_type.display = function(value)
  if value == "C" then
    return "Option Type: Call Option (C)"
  end
  if value == "P" then
    return "Option Type: Put Option (P)"
  end
  if value == " " then
    return "Option Type: Stock Leg (<whitespace>)"
  end

  return "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.option_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.option_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.option_type.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Capacity: Indicates the order capacity

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_capacity = {}

-- Size: Order Capacity
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_capacity.size = 1

-- Parse: Order Capacity
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_capacity.parse = TvbRange.string

-- Display: Order Capacity
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_capacity.labels = {
  ["C"] = "Order Capacity: Customer Order (C)",
  ["F"] = "Order Capacity: Firm Order (F)",
  ["M"] = "Order Capacity: Nasdaq Registered Market Maker (M)",
  ["B"] = "Order Capacity: Broker Dealer Oder (B)",
  ["P"] = "Order Capacity: Professional Order (P)",
  ["O"] = "Order Capacity: Other Exchange Registered Market Maker (O)",
  ["J"] = "Order Capacity: Jbo Joint Back Office Only Phlx (J)",
}

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_capacity.display = function(value)
  return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_capacity.labels[value] or "Order Capacity: Unknown("..value..")"
end

-- Dissect: Order Capacity
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_capacity.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.order_capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Reference Number: The unique reference number assigned to the new order.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_reference_number = {}

-- Size: Order Reference Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_reference_number.size = 8

-- Parse: Order Reference Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_reference_number.parse = TvbRange.uint64

-- Display: Order Reference Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_reference_number.display = function(value)
  return "Order Reference Number: "..value
end

-- Dissect: Order Reference Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_reference_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_reference_number.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.order_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Type

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_type = {}

-- Size: Order Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_type.size = 1

-- Parse: Order Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_type.parse = TvbRange.string

-- Display: Order Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_type.labels = {
  ["M"] = "Order Type: Market (M)",
  ["L"] = "Order Type: Limit (L)",
}

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_type.display = function(value)
  return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_type.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.order_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Order Reference Number: The original reference number associated with the order being
-- replaced.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.original_order_reference_number = {}

-- Size: Original Order Reference Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.original_order_reference_number.size = 8

-- Parse: Original Order Reference Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.original_order_reference_number.parse = TvbRange.uint64

-- Display: Original Order Reference Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.original_order_reference_number.display = function(value)
  return "Original Order Reference Number: "..value
end

-- Dissect: Original Order Reference Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.original_order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.original_order_reference_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.original_order_reference_number.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.original_order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.original_order_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Owner Id: Attributable Order may provide Firm ID to disseminate with order; Spaces when not set

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.owner_id = {}

-- Size: Owner Id
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.owner_id.size = 6

-- Display: Owner Id
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.owner_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Owner Id: No Value"
  end

  return "Owner Id: "..value
end

-- Dissect: Owner Id
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.owner_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.owner_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.owner_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Owner Id: No Value"
  end

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.owner_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of data message not including this field

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_length = {}

-- Size: Packet Length
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_length.size = 2

-- Parse: Packet Length
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_length.parse = TvbRange.uint

-- Display: Packet Length
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_length.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_length.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.password = {}

-- Size: Password
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.password.size = 10

-- Display: Password
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.password.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Long: The display price of the new order being added to the book.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long = {}

-- Size: Price Long
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.size = 4

-- Parse: Price Long
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.parse = TvbRange.int

-- Display: Price Long
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.display = function(value)
  return "Price Long: "..value
end

-- Translate: Price Long
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.translate = function(raw)
  return raw/10000
end

-- Dissect: Price Long
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.parse(range)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.translate(raw)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Short: The display price of the new order being added to the book.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_short = {}

-- Size: Price Short
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_short.size = 2

-- Parse: Price Short
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_short.parse = TvbRange.uint

-- Display: Price Short
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_short.display = function(value)
  return "Price Short: "..value
end

-- Translate: Price Short
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Price Short
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_short.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_short.parse(range)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_short.translate(raw)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reject_reason_code = {}

-- Size: Reject Reason Code
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reject_reason_code.size = 1

-- Parse: Reject Reason Code
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reject_reason_code.display = function(value)
  return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reject_reason_code.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reject_reason_code.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.requested_sequence_number = {}

-- Size: Requested Sequence Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.requested_session = {}

-- Size: Requested Session
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.requested_session.size = 10

-- Display: Requested Session
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Not applicable for complex, will be conveyed as space " "

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_1 = {}

-- Size: Reserved 1
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_1.size = 1

-- Parse: Reserved 1
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_1.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_1.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 16: Reserved for future use.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_16 = {}

-- Size: Reserved 16
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_16.size = 16

-- Parse: Reserved 16
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_16.parse = TvbRange.bytes

-- Display: Reserved 16
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_16.display = function(value)
  return "Reserved 16: "..value
end

-- Dissect: Reserved 16
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_16.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_16.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.reserved_16, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 3: Reserved for future use

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_3 = {}

-- Size: Reserved 3
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_3.size = 3

-- Parse: Reserved 3
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_3.parse = TvbRange.bytes

-- Display: Reserved 3
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_3.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_3.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.reserved_3, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Not applicable for complex, will be set to zero "0"

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_4 = {}

-- Size: Reserved 4
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_4.size = 4

-- Parse: Reserved 4
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_4.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_4.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Reserved for future use

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_8 = {}

-- Size: Reserved 8
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_8.size = 8

-- Parse: Reserved 8
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_8.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_8.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Response Price: Price of the aggregated auction responses in fixed point format with 6 whole
-- number places followed by 4 decimal digits.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_price = {}

-- Size: Response Price
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_price.size = 4

-- Parse: Response Price
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_price.parse = TvbRange.int

-- Display: Response Price
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_price.display = function(value)
  return "Response Price: "..value
end

-- Translate: Response Price
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Response Price
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_price.parse(range)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_price.translate(raw)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.response_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Response Size: Size of the aggregated auction responses at the best price (zero if not shown).

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_size = {}

-- Size: Response Size
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_size.size = 4

-- Parse: Response Size
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_size.parse = TvbRange.uint

-- Display: Response Size
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_size.display = function(value)
  return "Response Size: "..value
end

-- Dissect: Response Size
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_size.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.response_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Scope

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.scope = {}

-- Size: Scope
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.scope.size = 1

-- Parse: Scope
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.scope.parse = TvbRange.string

-- Display: Scope
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.scope.labels = {
  ["L"] = "Scope: Local (L)",
  ["N"] = "Scope: National (N)",
}

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.scope.display = function(value)
  return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.scope.labels[value] or "Scope: Unknown("..value..")"
end

-- Dissect: Scope
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.scope.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.scope.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.scope.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.scope, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Denotes the option root symbol (security symbol)

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.security_symbol = {}

-- Size: Security Symbol
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.security_symbol.size = 8

-- Display: Security Symbol
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequence_number = {}

-- Size: Sequence Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequence_number.size = 8

-- Parse: Sequence Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequence_number.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Value identifying sequenced message type

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_message_type = {}

-- Size: Sequenced Message Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_message_type.labels = {
  ["S"] = "Sequenced Message Type: System Event Message (S)",
  ["s"] = "Sequenced Message Type: Complex Strategy Directory Message (s)",
  ["H"] = "Sequenced Message Type: Strategy Trading Action Message (H)",
  ["r"] = "Sequenced Message Type: Add Order Short Form Message (r)",
  ["o"] = "Sequenced Message Type: Add Order Long Form Message (o)",
  ["t"] = "Sequenced Message Type: Single Side Executed Message (t)",
  ["T"] = "Sequenced Message Type: Single Side Executed With Price Message (T)",
  ["i"] = "Sequenced Message Type: Single Side Replace Short Form Message (i)",
  ["I"] = "Sequenced Message Type: Single Side Replace Long Form Message (I)",
  ["D"] = "Sequenced Message Type: Single Side Delete Message (D)",
  ["P"] = "Sequenced Message Type: Single Side Update Message (P)",
  ["q"] = "Sequenced Message Type: Complex Strategy Trade Message (q)",
  ["a"] = "Sequenced Message Type: Complex Strategy Auction Message (a)",
  ["M"] = "Sequenced Message Type: End Of Replay Sequence Message (M)",
}

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_message_type.display = function(value)
  return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_message_type.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type sent by the server

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_type = {}

-- Size: Server Packet Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_type.size = 1

-- Parse: Server Packet Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_type.display = function(value)
  return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_type.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.session = {}

-- Size: Session
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.session.size = 10

-- Display: Session
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.session.size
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

  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Indicates the side of the order

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.side = {}

-- Size: Side
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.side.size = 1

-- Parse: Side
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.side.parse = TvbRange.string

-- Display: Side
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
}

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.side.display = function(value)
  return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.side.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.side.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.size = {}

-- Size: Size
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.size.size = 4

-- Parse: Size
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.size.parse = TvbRange.uint

-- Display: Size
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.size.display = function(value)
  return "Size: "..value
end

-- Dissect: Size
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.size.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Id: Option ID assigned daily. Valid for trading day

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id = {}

-- Size: Strategy Id
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.size = 4

-- Parse: Strategy Id
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.parse = TvbRange.uint

-- Display: Strategy Id
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.display = function(value)
  return "Strategy Id: "..value
end

-- Dissect: Strategy Id
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.strategy_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Id Order Reference: Integer ID of the Strategy, as defined in the Complex Strategy
-- Message

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id_order_reference = {}

-- Size: Strategy Id Order Reference
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id_order_reference.size = 4

-- Parse: Strategy Id Order Reference
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id_order_reference.parse = TvbRange.uint

-- Display: Strategy Id Order Reference
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id_order_reference.display = function(value)
  return "Strategy Id Order Reference: "..value
end

-- Dissect: Strategy Id Order Reference
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id_order_reference.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id_order_reference.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id_order_reference.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id_order_reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.strategy_id_order_reference, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Type

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_type = {}

-- Size: Strategy Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_type.size = 1

-- Parse: Strategy Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_type.parse = TvbRange.string

-- Display: Strategy Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_type.labels = {
  ["V"] = "Strategy Type: Vertical Spread (V)",
  ["T"] = "Strategy Type: Time Spread (T)",
  ["D"] = "Strategy Type: Diagonal Spread (D)",
  ["S"] = "Strategy Type: Straddle (S)",
  ["G"] = "Strategy Type: Strangle (G)",
  ["C"] = "Strategy Type: Combo (C)",
  ["R"] = "Strategy Type: Risk Reversal (R)",
  ["A"] = "Strategy Type: Ratio Spread (A)",
  ["B"] = "Strategy Type: Box Spread (B)",
  ["F"] = "Strategy Type: Butterfly Spread (F)",
  ["U"] = "Strategy Type: Custom (U)",
}

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_type.display = function(value)
  return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_type.labels[value] or "Strategy Type: Unknown("..value..")"
end

-- Dissect: Strategy Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_type.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.strategy_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Nanoseconds since midnight.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp = {}

-- Size: Timestamp
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.size = 8

-- Parse: Timestamp
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tracking Number: Internal system tracking number

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number = {}

-- Size: Tracking Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.size = 2

-- Parse: Tracking Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.parse = TvbRange.uint

-- Display: Tracking Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.display = function(value)
  return "Tracking Number: "..value
end

-- Dissect: Tracking Number
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.tracking_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Condition: The Trade Condition is the same as defined in the OPRA specification.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_condition = {}

-- Size: Trade Condition
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_condition.size = 1

-- Parse: Trade Condition
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_condition.parse = TvbRange.string

-- Display: Trade Condition
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_condition.display = function(value)
  return "Trade Condition: "..value
end

-- Dissect: Trade Condition
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_condition.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_condition.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_condition.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.trade_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Type: Trade Type Identifier

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_type = {}

-- Size: Trade Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_type.size = 1

-- Parse: Trade Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_type.parse = TvbRange.string

-- Display: Trade Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_type.labels = {
  ["E"] = "Trade Type: Electronic Trade (E)",
}

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_type.display = function(value)
  return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_type.labels[value] or "Trade Type: Unknown("..value..")"
end

-- Dissect: Trade Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_type.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.trade_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Underlying Symbol for the strategy. All legs in this strategy belong to this
-- Underlying

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.underlying_symbol = {}

-- Size: Underlying Symbol
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.underlying_symbol.size = 13

-- Display: Underlying Symbol
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_message = {}

-- Display: Unsequenced Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect runtime sized field: Unsequenced Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_message.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.unsequenced_message, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Value identifying unsequenced message type

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_message_type.display = function(value)
  return "Unsequenced Message Type: "..value
end

-- Dissect: Unsequenced Message Type
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_message_type.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.username = {}

-- Size: Username
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.username.size = 6

-- Display: Username
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.username.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume Long: The total quantity of the new order being added to the book

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_long = {}

-- Size: Volume Long
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_long.size = 4

-- Parse: Volume Long
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_long.parse = TvbRange.uint

-- Display: Volume Long
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_long.display = function(value)
  return "Volume Long: "..value
end

-- Dissect: Volume Long
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_long.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_long.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.volume_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume Short: The total quantity of the new order being added to the book

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_short = {}

-- Size: Volume Short
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_short.size = 2

-- Parse: Volume Short
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_short.parse = TvbRange.uint

-- Display: Volume Short
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_short.display = function(value)
  return "Volume Short: "..value
end

-- Dissect: Volume Short
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_short.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_short.parse(range)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.volume_short, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq PhlxOptions SpreadDepthOfMarket Itch 2.1
-----------------------------------------------------------------------

-- ***********************************************************************
-- Flex Dac Leg Information

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.flex_dac_leg_information = {}

-- Size: Flex Dac Leg Information
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.flex_dac_leg_information.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_8.size

-- Display: Flex Dac Leg Information
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.flex_dac_leg_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Flex Dac Leg Information
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.flex_dac_leg_information.fields = function(buffer, offset, packet, parent, flex_dac_leg_information_index)
  local index = offset

  -- Implicit Flex Dac Leg Information Index
  if flex_dac_leg_information_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.flex_dac_leg_information_index, flex_dac_leg_information_index)
    tree.set_generated(iteration)
  end

  -- Reserved 8: Alpha
  if show.padding then
    index, reserved_8 = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_8.size
  end

  return index
end

-- Dissect: Flex Dac Leg Information
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.flex_dac_leg_information.dissect = function(buffer, offset, packet, parent, flex_dac_leg_information_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.flex_dac_leg_information, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.flex_dac_leg_information.fields(buffer, offset, packet, parent, flex_dac_leg_information_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.flex_dac_leg_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.flex_dac_leg_information.fields(buffer, offset, packet, parent, flex_dac_leg_information_index)
  end
end

-- ***********************************************************************
-- Complex Strategy Auction Message: This message is used to announce strategy auctions. The start
-- of auction is announced, followed by possible updates on the auction, and announcing the end of
-- the auction.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_auction_message = {}

-- Calculate size of: Complex Strategy Auction Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_auction_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_id.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_type.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_duration.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_event.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_type.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.side.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.size.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.exec_flag.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_capacity.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.scope.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.owner_id.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.giveup.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cmta.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_price.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_size.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_4.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.number_of_flex_dac_legs.size

  -- Calculate field size from count
  local flex_dac_leg_information_count = buffer(offset + index - 1, 1):uint()
  index = index + flex_dac_leg_information_count * 8

  return index
end

-- Display: Complex Strategy Auction Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_auction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Strategy Auction Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_auction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_id.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_type.dissect(buffer, index, packet, parent)

  -- Auction Duration: Integer
  index, auction_duration = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_duration.dissect(buffer, index, packet, parent)

  -- Auction Event: Alpha
  index, auction_event = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_event.dissect(buffer, index, packet, parent)

  -- Order Type: Alpha
  index, order_type = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_type.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.side.dissect(buffer, index, packet, parent)

  -- Price Long: Integer
  index, price_long = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.dissect(buffer, index, packet, parent)

  -- Size: Integer
  index, size = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.size.dissect(buffer, index, packet, parent)

  -- Exec Flag: Alpha
  index, exec_flag = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.exec_flag.dissect(buffer, index, packet, parent)

  -- Order Capacity: Alpha
  index, order_capacity = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_capacity.dissect(buffer, index, packet, parent)

  -- Scope: Alpha
  index, scope = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.scope.dissect(buffer, index, packet, parent)

  -- Owner Id: Alpha
  index, owner_id = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.owner_id.dissect(buffer, index, packet, parent)

  -- Giveup: Alpha
  index, giveup = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.giveup.dissect(buffer, index, packet, parent)

  -- Cmta: Alpha
  index, cmta = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cmta.dissect(buffer, index, packet, parent)

  -- Response Price: Integer
  index, response_price = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_price.dissect(buffer, index, packet, parent)

  -- Response Size: Integer
  index, response_size = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.response_size.dissect(buffer, index, packet, parent)

  -- Reserved 4: Integer
  if show.padding then
    index, reserved_4 = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_4.size
  end

  -- Number Of Flex Dac Legs: Integer
  index, number_of_flex_dac_legs = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.number_of_flex_dac_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Flex Dac Leg Information
  for flex_dac_leg_information_index = 1, number_of_flex_dac_legs do
    index, flex_dac_leg_information = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.flex_dac_leg_information.dissect(buffer, index, packet, parent, flex_dac_leg_information_index)
  end

  return index
end

-- Dissect: Complex Strategy Auction Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_auction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.complex_strategy_auction_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_auction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_auction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_auction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Strategy Trade Message: This Options Trade Message is designed to provide execution
-- details for normal match events involving non-display able order types.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_trade_message = {}

-- Size: Complex Strategy Trade Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_trade_message.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.match_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_4.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_type.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_long.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_condition.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_id.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_1.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_type.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_16.size

-- Display: Complex Strategy Trade Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Strategy Trade Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Cross Number: Integer
  index, cross_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_number.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.match_number.dissect(buffer, index, packet, parent)

  -- Reserved 4: Integer
  if show.padding then
    index, reserved_4 = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_4.size
  end

  -- Cross Type: Alpha
  index, cross_type = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_type.dissect(buffer, index, packet, parent)

  -- Price Long: Integer
  index, price_long = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.dissect(buffer, index, packet, parent)

  -- Volume Long: Integer
  index, volume_long = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_long.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alpha
  index, trade_condition = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_condition.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: Alpha
  if show.padding then
    index, reserved_1 = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_1.size
  end

  -- Trade Type: Alpha
  index, trade_type = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_type.dissect(buffer, index, packet, parent)

  -- Reserved 16: Alpha
  if show.padding then
    index, reserved_16 = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_16.size
  end

  return index
end

-- Dissect: Complex Strategy Trade Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.complex_strategy_trade_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Update Message: This message is sent whenever an order is being updated for price and
-- (or) contracts. The reference number associated with the order is unchanged.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_update_message = {}

-- Size: Single Side Update Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_update_message.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_reference_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.change_reason.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_long.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_type.size

-- Display: Single Side Update Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Update Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_reference_number.dissect(buffer, index, packet, parent)

  -- Change Reason: Alpha
  index, change_reason = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.change_reason.dissect(buffer, index, packet, parent)

  -- Price Long: Integer
  index, price_long = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.dissect(buffer, index, packet, parent)

  -- Volume Long: Integer
  index, volume_long = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_long.dissect(buffer, index, packet, parent)

  -- Order Type: Alpha
  index, order_type = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Update Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.single_side_update_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Delete Message: The message is sent when an order is being cancelled. All remaining
-- contracts are no longer accessible so the side should be removed from the book.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_delete_message = {}

-- Size: Single Side Delete Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_delete_message.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id_order_reference.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_reference_number.size

-- Display: Single Side Delete Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Delete Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id Order Reference: Integer
  index, strategy_id_order_reference = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id_order_reference.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Delete Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.single_side_delete_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_delete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Replace Long Form Message: This message is sent whenever an order on the book is
-- replaced. The replacement has a new sequence number and replaces the prior sequence number. Long
-- form.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_replace_long_form_message = {}

-- Size: Single Side Replace Long Form Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_replace_long_form_message.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.original_order_reference_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.new_order_reference_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_long.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_type.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.scope.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_3.size

-- Display: Single Side Replace Long Form Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_replace_long_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Replace Long Form Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_replace_long_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Original Order Reference Number: Integer
  index, original_order_reference_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.original_order_reference_number.dissect(buffer, index, packet, parent)

  -- New Order Reference Number: Integer
  index, new_order_reference_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.new_order_reference_number.dissect(buffer, index, packet, parent)

  -- Price Long: Integer
  index, price_long = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.dissect(buffer, index, packet, parent)

  -- Volume Long: Integer
  index, volume_long = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_long.dissect(buffer, index, packet, parent)

  -- Order Type: Alpha
  index, order_type = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_type.dissect(buffer, index, packet, parent)

  -- Scope: Alpha
  index, scope = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.scope.dissect(buffer, index, packet, parent)

  -- Reserved 3: Alpha
  if show.padding then
    index, reserved_3 = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_3.size
  end

  return index
end

-- Dissect: Single Side Replace Long Form Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_replace_long_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.single_side_replace_long_form_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_replace_long_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_replace_long_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_replace_long_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Replace Short Form Message: This message is sent whenever an order on the book is
-- replaced. The replacement has a new sequence number and replaces the prior sequence number.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_replace_short_form_message = {}

-- Size: Single Side Replace Short Form Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_replace_short_form_message.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.original_order_reference_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.new_order_reference_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_short.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_short.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_type.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.scope.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_3.size

-- Display: Single Side Replace Short Form Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_replace_short_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Replace Short Form Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_replace_short_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Original Order Reference Number: Integer
  index, original_order_reference_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.original_order_reference_number.dissect(buffer, index, packet, parent)

  -- New Order Reference Number: Integer
  index, new_order_reference_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.new_order_reference_number.dissect(buffer, index, packet, parent)

  -- Price Short: Integer
  index, price_short = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_short.dissect(buffer, index, packet, parent)

  -- Volume Short: Integer
  index, volume_short = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_short.dissect(buffer, index, packet, parent)

  -- Order Type: Alpha
  index, order_type = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_type.dissect(buffer, index, packet, parent)

  -- Scope: Alpha
  index, scope = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.scope.dissect(buffer, index, packet, parent)

  -- Reserved 3: Alpha
  if show.padding then
    index, reserved_3 = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_3.size
  end

  return index
end

-- Dissect: Single Side Replace Short Form Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_replace_short_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.single_side_replace_short_form_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_replace_short_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_replace_short_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_replace_short_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Executed With Price Message: This message is sent whenever an incoming Side order is
-- executed against the book in whole or in part at a price different from the initial display
-- price.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_executed_with_price_message = {}

-- Size: Single Side Executed With Price Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_executed_with_price_message.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_reference_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.match_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_1.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_long.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_condition.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_id.size

-- Display: Single Side Executed With Price Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_executed_with_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Executed With Price Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_executed_with_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_reference_number.dissect(buffer, index, packet, parent)

  -- Cross Number: Integer
  index, cross_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_number.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.match_number.dissect(buffer, index, packet, parent)

  -- Reserved 1: Alpha
  if show.padding then
    index, reserved_1 = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_1.size
  end

  -- Price Long: Integer
  index, price_long = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.dissect(buffer, index, packet, parent)

  -- Volume Long: Integer
  index, volume_long = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_long.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alpha
  index, trade_condition = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_condition.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Executed With Price Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_executed_with_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.single_side_executed_with_price_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_executed_with_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_executed_with_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_executed_with_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Executed Message: This message is sent whenever a Side order is executed in whole or
-- in part.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_executed_message = {}

-- Size: Single Side Executed Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_executed_message.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_reference_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.executed_volume.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_condition.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_id.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.match_number.size

-- Display: Single Side Executed Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Executed Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_reference_number.dissect(buffer, index, packet, parent)

  -- Executed Volume: Integer
  index, executed_volume = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.executed_volume.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alpha
  index, trade_condition = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.trade_condition.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.auction_id.dissect(buffer, index, packet, parent)

  -- Cross Number: Integer
  index, cross_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.cross_number.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Executed Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.single_side_executed_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Long Form Message: A Complex Add Order Message indicates that a new order has been
-- accepted and was added to the displayable book. Long form.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.add_order_long_form_message = {}

-- Size: Add Order Long Form Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.add_order_long_form_message.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_reference_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_side.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_order_capacity.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_long.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.scope.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_3.size

-- Display: Add Order Long Form Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.add_order_long_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Long Form Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.add_order_long_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_reference_number.dissect(buffer, index, packet, parent)

  -- Depth Side: Alpha
  index, depth_side = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_side.dissect(buffer, index, packet, parent)

  -- Depth Order Capacity: Alpha
  index, depth_order_capacity = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_order_capacity.dissect(buffer, index, packet, parent)

  -- Price Long: Integer
  index, price_long = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_long.dissect(buffer, index, packet, parent)

  -- Volume Long: Integer
  index, volume_long = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_long.dissect(buffer, index, packet, parent)

  -- Scope: Alpha
  index, scope = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.scope.dissect(buffer, index, packet, parent)

  -- Reserved 3: Alpha
  if show.padding then
    index, reserved_3 = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_3.size
  end

  return index
end

-- Dissect: Add Order Long Form Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.add_order_long_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.add_order_long_form_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.add_order_long_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.add_order_long_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.add_order_long_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Short Form Message: A Complex Add Order Message indicates that a new order has been
-- accepted and was added to the displayable book.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.add_order_short_form_message = {}

-- Size: Add Order Short Form Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.add_order_short_form_message.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_reference_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_side.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_order_capacity.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_short.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_short.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.scope.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_3.size

-- Display: Add Order Short Form Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.add_order_short_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Short Form Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.add_order_short_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.order_reference_number.dissect(buffer, index, packet, parent)

  -- Depth Side: Alpha
  index, depth_side = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_side.dissect(buffer, index, packet, parent)

  -- Depth Order Capacity: Alpha
  index, depth_order_capacity = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.depth_order_capacity.dissect(buffer, index, packet, parent)

  -- Price Short: Integer
  index, price_short = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.price_short.dissect(buffer, index, packet, parent)

  -- Volume Short: Integer
  index, volume_short = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.volume_short.dissect(buffer, index, packet, parent)

  -- Scope: Alpha
  index, scope = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.scope.dissect(buffer, index, packet, parent)

  -- Reserved 3: Alpha
  if show.padding then
    index, reserved_3 = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_3.size
  end

  return index
end

-- Dissect: Add Order Short Form Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.add_order_short_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.add_order_short_form_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.add_order_short_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.add_order_short_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.add_order_short_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Strategy Trading Action Message: The options system uses this administrative message to indicate
-- the current trading status of an index or equity option within the options market.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_trading_action_message = {}

-- Size: Strategy Trading Action Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_trading_action_message.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.current_trading_state.size

-- Display: Strategy Trading Action Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Trading Action Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Current Trading State: Alphabetic
  index, current_trading_state = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.current_trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Strategy Trading Action Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.strategy_trading_action_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Information

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.leg_information = {}

-- Size: Leg Information
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.leg_information.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.option_id.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.security_symbol.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_year.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_month.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_day.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.explicit_strike_price.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.option_type.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.side.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.leg_ratio.size

-- Display: Leg Information
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.leg_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Leg Information
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.leg_information.fields = function(buffer, offset, packet, parent, leg_information_index)
  local index = offset

  -- Implicit Leg Information Index
  if leg_information_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.leg_information_index, leg_information_index)
    tree.set_generated(iteration)
  end

  -- Option Id: Integer
  index, option_id = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.option_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration Year: Integer
  index, expiration_year = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_year.dissect(buffer, index, packet, parent)

  -- Expiration Month: Integer
  index, expiration_month = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_month.dissect(buffer, index, packet, parent)

  -- Expiration Day: Integer
  index, expiration_day = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.expiration_day.dissect(buffer, index, packet, parent)

  -- Explicit Strike Price: Integer
  index, explicit_strike_price = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.explicit_strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: Alpha
  index, option_type = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.option_type.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.side.dissect(buffer, index, packet, parent)

  -- Leg Ratio: Integer
  index, leg_ratio = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.leg_ratio.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Leg Information
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.leg_information.dissect = function(buffer, offset, packet, parent, leg_information_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.leg_information, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.leg_information.fields(buffer, offset, packet, parent, leg_information_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.leg_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.leg_information.fields(buffer, offset, packet, parent, leg_information_index)
  end
end

-- ***********************************************************************
-- Complex Strategy Directory Message: A Complex Strategy Directory Message containing the strategy
-- definition will be sent whenever a complex order is added in the system.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_directory_message = {}

-- Calculate size of: Complex Strategy Directory Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_directory_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_type.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.underlying_symbol.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_16.size

  index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.number_of_legs.size

  -- Calculate field size from count
  local leg_information_count = buffer(offset + index - 1, 1):uint()
  index = index + leg_information_count * 25

  return index
end

-- Display: Complex Strategy Directory Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Strategy Directory Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_id.dissect(buffer, index, packet, parent)

  -- Strategy Type: Alphanumeric
  index, strategy_type = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_type.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Reserved 16: Alpha
  if show.padding then
    index, reserved_16 = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reserved_16.size
  end

  -- Number Of Legs: Integer
  index, number_of_legs = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.number_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Leg Information
  for leg_information_index = 1, number_of_legs do
    index, leg_information = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.leg_information.dissect(buffer, index, packet, parent, leg_information_index)
  end

  return index
end

-- Dissect: Complex Strategy Directory Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.complex_strategy_directory_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The system event message type is used to signal a market or data feed
-- handler event.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.system_event_message = {}

-- Size: System Event Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.system_event_message.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.event_code.size

-- Display: System Event Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Udp Payload: Branch

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.udp_payload = {}

-- Dispatch: Udp Payload
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.udp_payload.dispatch = {
  ["S"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.system_event_message.dissect,
  ["s"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_directory_message.dissect,
  ["H"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_trading_action_message.dissect,
  ["r"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.add_order_short_form_message.dissect,
  ["o"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.add_order_long_form_message.dissect,
  ["t"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_executed_message.dissect,
  ["T"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_executed_with_price_message.dissect,
  ["i"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_replace_short_form_message.dissect,
  ["I"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_replace_long_form_message.dissect,
  ["D"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_delete_message.dissect,
  ["P"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_update_message.dissect,
  ["q"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_trade_message.dissect,
  ["a"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_auction_message.dissect,
}

-- Dissect: Udp Payload
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.udp_payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.udp_payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_header = {}

-- Size: Message Header
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_header.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_length.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_type.size

-- Display: Message Header
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 13 values
  index, message_type = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.message_header, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message = {}

-- Read runtime size of: Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.message_sequence_number, UInt64.new(nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Udp Payload: Runtime Type with 13 branches
  index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.udp_payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.message, buffer(offset, 0))
    local current = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_session = {}

-- Display: End Of Session
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.heartbeat = {}

-- Display: Heartbeat
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.messages = {}

-- Dispatch: Messages
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.messages.dispatch = {
  [0] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.heartbeat.dissect,
  [65535] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_session.dissect,
}

-- Dissect: Messages
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.messages.dispatch[message_count]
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
    offset = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_header = {}

-- Size: Packet Header
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_header.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.session.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequence_number.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_count.size

-- Display: Packet Header
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet = {}

-- Verify required size of Udp packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_header.size
end

-- Dissect Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end

-- ***********************************************************************
-- End Of Session Packet: SoupBinTCP server signals end of session; client may now disconnect.
-- Carries no payload

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_session_packet = {}

-- Display: End Of Session Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_session_packet.display = function(packet, parent, length)
  return "End Of Session Packet"
end


-- Dissect: End Of Session Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_session_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_session_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat Packet: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_heartbeat_packet = {}

-- Display: Server Heartbeat Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_heartbeat_packet.display = function(packet, parent, length)
  return "Server Heartbeat Packet"
end


-- Dissect: Server Heartbeat Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_heartbeat_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_heartbeat_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- End Of Replay Sequence Message: The End of replay Sequence message reflects the sequence number
-- at the time replay of existing messages is complete.

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_replay_sequence_message = {}

-- Size: End Of Replay Sequence Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_replay_sequence_message.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_replay_sequence_number.size

-- Display: End Of Replay Sequence Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_replay_sequence_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Replay Sequence Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_replay_sequence_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- End Of Replay Sequence Number: Alphanumeric
  index, end_of_replay_sequence_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_replay_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Replay Sequence Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_replay_sequence_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.end_of_replay_sequence_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_replay_sequence_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_replay_sequence_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_replay_sequence_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_message = {}

-- Dispatch: Sequenced Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_message.dispatch = {
  ["S"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.system_event_message.dissect,
  ["s"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_directory_message.dissect,
  ["H"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.strategy_trading_action_message.dissect,
  ["r"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.add_order_short_form_message.dissect,
  ["o"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.add_order_long_form_message.dissect,
  ["t"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_executed_message.dissect,
  ["T"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_executed_with_price_message.dissect,
  ["i"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_replace_short_form_message.dissect,
  ["I"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_replace_long_form_message.dissect,
  ["D"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_delete_message.dissect,
  ["P"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.single_side_update_message.dissect,
  ["q"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_trade_message.dissect,
  ["a"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.complex_strategy_auction_message.dissect,
  ["M"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_replay_sequence_message.dissect,
}

-- Dissect: Sequenced Message
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.accepted_sequence_number.current)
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
          local sequence = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.stream_frame ~= packet.number or nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.stream_occurrence >= #memo then
          nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.stream_frame = packet.number
          nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.stream_occurrence = 0
        end
        nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.stream_occurrence = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.stream_occurrence + 1
        local value = memo[nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 14 values
  index, sequenced_message_type = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 14 branches
  index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.sequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_rejected_packet = {}

-- Size: Login Rejected Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_rejected_packet.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reject_reason_code.size

-- Display: Login Rejected Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.login_rejected_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_accepted_packet = {}

-- Size: Login Accepted Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_accepted_packet.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.accepted_session.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.accepted_sequence_number.size

-- Display: Login Accepted Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.login_accepted_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.debug_packet = {}

-- Calculate size of: Debug Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.debug_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_payload = {}

-- Dispatch: Server Payload
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_payload.dispatch = {
  ["+"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.debug_packet.dissect,
  ["A"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_accepted_packet.dissect,
  ["J"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_rejected_packet.dissect,
  ["S"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.sequenced_data_packet.dissect,
  ["H"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_heartbeat_packet.dissect,
  ["Z"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.end_of_session_packet.dissect,
}

-- Dissect: Server Payload
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: Packet header of a packet sent by the server

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_header = {}

-- Size: Server Packet Header
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_header.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_length.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_type.size

-- Display: Server Packet Header
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.server_packet_header, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_header.size then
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

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet = {}

-- Verify required size of Tcp packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet_header.size
end

-- Dissect Server Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
  end
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.logout_request_packet = {}

-- Display: Logout Request Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.logout_request_packet.display = function(packet, parent, length)
  return "Logout Request Packet"
end


-- Dissect: Logout Request Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.logout_request_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.logout_request_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat Packet: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_heartbeat_packet = {}

-- Display: Client Heartbeat Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_heartbeat_packet.display = function(packet, parent, length)
  return "Client Heartbeat Packet"
end


-- Dissect: Client Heartbeat Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_heartbeat_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_heartbeat_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String
  index, unsequenced_message_type = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Unsequenced Message
  local size_of_unsequenced_message = packet_length - 2

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_message.dissect(buffer, index, packet, parent, size_of_unsequenced_message)

  return index
end

-- Dissect: Unsequenced Data Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_request_packet = {}

-- Size: Login Request Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_request_packet.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.username.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.password.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.requested_session.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.requested_sequence_number.size

-- Display: Login Request Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.login_request_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_payload = {}

-- Dispatch: Client Payload
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_payload.dispatch = {
  ["+"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.debug_packet.dissect,
  ["L"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.login_request_packet.dissect,
  ["U"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.unsequenced_data_packet.dissect,
  ["R"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_heartbeat_packet.dissect,
  ["O"] = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.logout_request_packet.dissect,
}

-- Dissect: Client Payload
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: Packet header of a packet sent by the client

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_header = {}

-- Size: Client Packet Header
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_header.size =
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_length.size + 
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_type.size

-- Display: Client Packet Header
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.client_packet_header, buffer(offset, 0))
    local index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_header.size then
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

nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet = {}

-- Verify required size of Tcp packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet_header.size
end

-- Dissect Client Packet
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.init()
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.accepted_sequence_number.current = nil
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.conversation.current = nil
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.conversation.flows = {}
end

-- Connection roles for Nasdaq PhlxOptions SpreadDepthOfMarket Itch 2.1: Client is the initiator, Server is the acceptor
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
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.role = function(packet, buffer)
  if omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.acceptor_port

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

  if omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.prefs.swap_sides then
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
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nasdaq PhlxOptions SpreadDepthOfMarket Itch 2.1
function omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.name

  if packet.port_type == 2 then
    local role = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.role(packet, buffer)

    if role == "initiator" then
      -- Dissect protocol
      local protocol = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1, buffer(), omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.description, "("..buffer:len().." Bytes)")
      return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet.dissect(buffer, packet, protocol)
    end

    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1, buffer(), omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.description, "("..buffer:len().." Bytes)")
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet.dissect(buffer, packet, protocol)
  end

  if packet.port_type == 3 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1, buffer(), omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.description, "("..buffer:len().." Bytes)")
    return nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet.dissect(buffer, packet, protocol)
  end
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet.fingerprint = function(buffer)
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
nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for Nasdaq PhlxOptions SpreadDepthOfMarket Itch 2.1 (Tcp)
local function omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1
  omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq PhlxOptions SpreadDepthOfMarket Itch 2.1 (Tcp)
local function omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1
  omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq PhlxOptions SpreadDepthOfMarket Itch 2.1 (Udp)
local function omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1
  omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq PhlxOptions SpreadDepthOfMarket Itch 2.1 (Tcp): apply the heuristic of the sender's connection role
local function omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1_tcp_heuristic(buffer, packet, parent)
  local role = nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.role(packet)
  local initiator = omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1_tcp_initiator_heuristic
  local acceptor = omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1.swap(packet)

  return false
end

-- Register Heuristics for Nasdaq PhlxOptions SpreadDepthOfMarket Itch 2.1
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1:register_heuristic("tcp", omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1_tcp_heuristic)
omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1:register_heuristic("udp", omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1_udp_heuristic)

-- Register Nasdaq PhlxOptions SpreadDepthOfMarket Itch 2.1 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1)

-- Register Nasdaq PhlxOptions SpreadDepthOfMarket Itch 2.1 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_phlxoptions_spreaddepthofmarket_itch_v2_1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 2.1
--   Date: Monday, September 15, 2025
--   Specification: Options_Spread_Feed_2.1.pdf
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
