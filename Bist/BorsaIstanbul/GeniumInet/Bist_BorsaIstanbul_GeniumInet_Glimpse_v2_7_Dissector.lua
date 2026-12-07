-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Bist BorsaIstanbul GeniumInet Glimpse 2.7 Protocol
local omi_bist_borsaistanbul_geniuminet_glimpse_v2_7 = Proto("Omi.Bist.BorsaIstanbul.GeniumInet.Glimpse.v2.7", "Bist BorsaIstanbul GeniumInet Glimpse 2.7")

-- Protocol table
local bist_borsaistanbul_geniuminet_glimpse_v2_7 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Bist BorsaIstanbul GeniumInet Glimpse 2.7 Fields
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "bist.borsaistanbul.geniuminet.glimpse.v2.7.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.accepted_session = ProtoField.new("Accepted Session", "bist.borsaistanbul.geniuminet.glimpse.v2.7.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.bait_implied_order = ProtoField.new("Bait Implied Order", "bist.borsaistanbul.geniuminet.glimpse.v2.7.baitimpliedorder", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Bait/implied order")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.block_lot_size = ProtoField.new("Block Lot Size", "bist.borsaistanbul.geniuminet.glimpse.v2.7.blocklotsize", ftypes.UINT32, nil, nil, nil, "Indicates the number of securities that represents a block lot for the order book. A value of 0 indicates that this lot type is undefined for the order book")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.client_packet_type = ProtoField.new("Packet Type", "bist.borsaistanbul.geniuminet.glimpse.v2.7.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.combination_order_book_id = ProtoField.new("Combination Order Book Id", "bist.borsaistanbul.geniuminet.glimpse.v2.7.combinationorderbookid", ftypes.UINT32, nil, nil, nil, "Denotes the primary identifier of the combination order book")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.debug_text = ProtoField.new("Debug Text", "bist.borsaistanbul.geniuminet.glimpse.v2.7.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.decimals_in_nominal_value = ProtoField.new("Decimals In Nominal Value", "bist.borsaistanbul.geniuminet.glimpse.v2.7.decimalsinnominalvalue", ftypes.UINT16, nil, nil, nil, "Number of decimals in Nominal Value")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.decimals_in_price = ProtoField.new("Decimals In Price", "bist.borsaistanbul.geniuminet.glimpse.v2.7.decimalsinprice", ftypes.UINT16, nil, nil, nil, "Number of decimals used in price for this order book. A value of 256 means that the instrument is traded in fractions (each fraction is 1/256)")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.decimals_in_strike_price = ProtoField.new("Decimals In Strike Price", "bist.borsaistanbul.geniuminet.glimpse.v2.7.decimalsinstrikeprice", ftypes.UINT16, nil, nil, nil, "Number of decimals used in Strike Price for this order book. Only applicable for derivative instruments")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.expiration_date = ProtoField.new("Expiration Date", "bist.borsaistanbul.geniuminet.glimpse.v2.7.expirationdate", ftypes.UINT32, nil, nil, nil, "Date of order expiration. Only applicable for derivative instruments. Valid format is YYYYMMDD")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.financial_product = ProtoField.new("Financial Product", "bist.borsaistanbul.geniuminet.glimpse.v2.7.financialproduct", ftypes.UINT8, nil, nil, nil, "Financial product type of the order book")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.isin = ProtoField.new("Isin", "bist.borsaistanbul.geniuminet.glimpse.v2.7.isin", ftypes.STRING, nil, nil, nil, "ISIN code identifying security")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.leg_order_book_id = ProtoField.new("Leg Order Book Id", "bist.borsaistanbul.geniuminet.glimpse.v2.7.legorderbookid", ftypes.UINT32, nil, nil, nil, "Order book ID of the leg instrument")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.leg_ratio = ProtoField.new("Leg Ratio", "bist.borsaistanbul.geniuminet.glimpse.v2.7.legratio", ftypes.UINT32)
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.leg_side = ProtoField.new("Leg Side", "bist.borsaistanbul.geniuminet.glimpse.v2.7.legside", ftypes.STRING, nil, nil, nil, "Leg side of the combination")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.long_name = ProtoField.new("Long Name", "bist.borsaistanbul.geniuminet.glimpse.v2.7.longname", ftypes.STRING, nil, nil, nil, "Human-readable long name of security")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.lot_type = ProtoField.new("Lot Type", "bist.borsaistanbul.geniuminet.glimpse.v2.7.lottype", ftypes.UINT8)
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.nanoseconds = ProtoField.new("Nanoseconds", "bist.borsaistanbul.geniuminet.glimpse.v2.7.nanoseconds", ftypes.UINT32, nil, nil, nil, "Nanoseconds portion of the timestamp")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.nominal_value = ProtoField.new("Nominal Value", "bist.borsaistanbul.geniuminet.glimpse.v2.7.nominalvalue", ftypes.UINT64)
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.number_of_legs = ProtoField.new("Number Of Legs", "bist.borsaistanbul.geniuminet.glimpse.v2.7.numberoflegs", ftypes.UINT8, nil, nil, nil, "Number of legs. Only applicable for combination instruments")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.odd_lot_size = ProtoField.new("Odd Lot Size", "bist.borsaistanbul.geniuminet.glimpse.v2.7.oddlotsize", ftypes.UINT32, nil, nil, nil, "Indicates the number of securities that represents an odd lot for the order book. A value of 0 indicates that this lot type is undefined for the order book")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.order_attributes = ProtoField.new("Order Attributes", "bist.borsaistanbul.geniuminet.glimpse.v2.7.orderattributes", ftypes.STRING, nil, nil, nil, "Additional order attributes. Applicable types may be defined by the marketplace")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.order_book_id = ProtoField.new("Order Book Id", "bist.borsaistanbul.geniuminet.glimpse.v2.7.orderbookid", ftypes.UINT32, nil, nil, nil, "Denotes the primary identifier of an order book. Expired Order book IDs may be reused for new instruments.")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.order_id = ProtoField.new("Order Id", "bist.borsaistanbul.geniuminet.glimpse.v2.7.orderid", ftypes.UINT64, nil, nil, nil, "The identifier assigned to the new order. Only unique per order book and side")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.packet_length = ProtoField.new("Packet Length", "bist.borsaistanbul.geniuminet.glimpse.v2.7.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.participant_id = ProtoField.new("Participant Id", "bist.borsaistanbul.geniuminet.glimpse.v2.7.participantid", ftypes.STRING, nil, nil, nil, "Market participant identifier associated with the entered order")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.password = ProtoField.new("Password", "bist.borsaistanbul.geniuminet.glimpse.v2.7.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.price = ProtoField.new("Price", "bist.borsaistanbul.geniuminet.glimpse.v2.7.price", ftypes.INT32, nil, nil, nil, "The display price of the new order. If bit 31 is set (MIN_INT), this represents a market order")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.price_from = ProtoField.new("Price From", "bist.borsaistanbul.geniuminet.glimpse.v2.7.pricefrom", ftypes.INT32, nil, nil, nil, "Start of price range for this entry")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.price_to = ProtoField.new("Price To", "bist.borsaistanbul.geniuminet.glimpse.v2.7.priceto", ftypes.INT32, nil, nil, nil, "End of price range for this entry. Zero (0) means infinity")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.put_or_call = ProtoField.new("Put Or Call", "bist.borsaistanbul.geniuminet.glimpse.v2.7.putorcall", ftypes.UINT8, nil, nil, nil, "Option type. A value of 0 indicates that Put or Call is undefined for the order book")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.quantity = ProtoField.new("Quantity", "bist.borsaistanbul.geniuminet.glimpse.v2.7.quantity", ftypes.UINT64, nil, nil, nil, "The visible quantity of the order. Orders with an undisclosed quantity will have this field set to 0")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.ranking_sequence_number = ProtoField.new("Ranking Sequence Number", "bist.borsaistanbul.geniuminet.glimpse.v2.7.rankingsequencenumber", ftypes.UINT32, nil, nil, nil, "Transaction-based and sequential number starting from 1. Used only in ranking logic with ranking time. Does not show order book position")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.ranking_time_utc = ProtoField.new("Ranking Time", "bist.borsaistanbul.geniuminet.glimpse.v2.7.rankingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Ranking timestamp, in nanoseconds")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.ranking_time = ProtoField.new("Ranking Time", "bist.borsaistanbul.geniuminet.glimpse.v2.7.rankingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Ranking timestamp, in nanoseconds")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.ranking_type = ProtoField.new("Ranking Type", "bist.borsaistanbul.geniuminet.glimpse.v2.7.rankingtype", ftypes.UINT8, nil, nil, nil, "Specifies what ranking type should be used. 1 = Price Time")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "bist.borsaistanbul.geniuminet.glimpse.v2.7.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "bist.borsaistanbul.geniuminet.glimpse.v2.7.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.requested_session = ProtoField.new("Requested Session", "bist.borsaistanbul.geniuminet.glimpse.v2.7.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.reserved_13 = ProtoField.new("Reserved 13", "bist.borsaistanbul.geniuminet.glimpse.v2.7.reserved13", ftypes.UINT16, nil, base.DEC, 0x1FFF, "Reserved")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.reserved_2 = ProtoField.new("Reserved 2", "bist.borsaistanbul.geniuminet.glimpse.v2.7.reserved2", ftypes.UINT16, nil, base.DEC, 0xC000, "Reserved")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.reserved_4 = ProtoField.new("Reserved 4", "bist.borsaistanbul.geniuminet.glimpse.v2.7.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.round_lot_size = ProtoField.new("Round Lot Size", "bist.borsaistanbul.geniuminet.glimpse.v2.7.roundlotsize", ftypes.UINT32, nil, nil, nil, "Indicates the quantity that represents a round lot for the issue")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.second_utc = ProtoField.new("Second", "bist.borsaistanbul.geniuminet.glimpse.v2.7.second.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Unix time (number of seconds since 1970-01-01 00:00:00 UTC)")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.second = ProtoField.new("Second", "bist.borsaistanbul.geniuminet.glimpse.v2.7.second", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Unix time (number of seconds since 1970-01-01 00:00:00 UTC)")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.sequence_number = ProtoField.new("Sequence Number", "bist.borsaistanbul.geniuminet.glimpse.v2.7.sequencenumber", ftypes.STRING, nil, nil, nil, "Genium INET ITCH SoupBinTCP sequence number when the snapshot was taken. To be used when logging in to the SoupBinTCP ITCH feed. While GLIMPSE is a binary feed, the SoupBinTCP sequence number is represented using ASCII characters")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "bist.borsaistanbul.geniuminet.glimpse.v2.7.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.server_packet_type = ProtoField.new("Packet Type", "bist.borsaistanbul.geniuminet.glimpse.v2.7.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.short_sale_restriction = ProtoField.new("Short Sale Restriction", "bist.borsaistanbul.geniuminet.glimpse.v2.7.shortsalerestriction", ftypes.UINT8, nil, nil, nil, "Specifies Short Sell status and what Short Sell validation rule should be used")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.side = ProtoField.new("Side", "bist.borsaistanbul.geniuminet.glimpse.v2.7.side", ftypes.STRING, nil, nil, nil, "Buy or sell order")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.state_name = ProtoField.new("State Name", "bist.borsaistanbul.geniuminet.glimpse.v2.7.statename", ftypes.STRING, nil, nil, nil, "Name of Order Book State")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.strike_price = ProtoField.new("Strike Price", "bist.borsaistanbul.geniuminet.glimpse.v2.7.strikeprice", ftypes.INT32, nil, nil, nil, "Only applicable for derivative instruments")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.symbol = ProtoField.new("Symbol", "bist.borsaistanbul.geniuminet.glimpse.v2.7.symbol", ftypes.STRING, nil, nil, nil, "Security short name")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.tick_size = ProtoField.new("Tick Size", "bist.borsaistanbul.geniuminet.glimpse.v2.7.ticksize", ftypes.UINT64, nil, nil, nil, "Tick Size for the given price range")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.trading_currency = ProtoField.new("Trading Currency", "bist.borsaistanbul.geniuminet.glimpse.v2.7.tradingcurrency", ftypes.STRING)
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.underlying_order_book_id = ProtoField.new("Underlying Order Book Id", "bist.borsaistanbul.geniuminet.glimpse.v2.7.underlyingorderbookid", ftypes.UINT32, nil, nil, nil, "Order book ID of underlying instrument. Only applicable for derivative instruments except for combinations")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "bist.borsaistanbul.geniuminet.glimpse.v2.7.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "The unsequenced (client to server) message carried by the packet, opaque bytes unless an application source dispatches it")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "bist.borsaistanbul.geniuminet.glimpse.v2.7.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.username = ProtoField.new("Username", "bist.borsaistanbul.geniuminet.glimpse.v2.7.username", ftypes.STRING, nil, nil, nil, "Session username")

-- Bist BorsaIstanbul GeniumInet Glimpse 2.7 Framing
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.client_packet = ProtoField.new("Packet", "bist.borsaistanbul.geniuminet.glimpse.v2.7.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.client_packet_header = ProtoField.new("Packet Header", "bist.borsaistanbul.geniuminet.glimpse.v2.7.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "bist.borsaistanbul.geniuminet.glimpse.v2.7.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.server_packet = ProtoField.new("Packet", "bist.borsaistanbul.geniuminet.glimpse.v2.7.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.server_packet_header = ProtoField.new("Packet Header", "bist.borsaistanbul.geniuminet.glimpse.v2.7.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "bist.borsaistanbul.geniuminet.glimpse.v2.7.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Bist BorsaIstanbul GeniumInet 2.7 Application Messages
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.add_order_no_mpid_attribution = ProtoField.new("Add Order No Mpid Attribution", "bist.borsaistanbul.geniuminet.glimpse.v2.7.addordernompidattribution", ftypes.STRING, nil, nil, nil, "Indicates that a new order has been accepted by the Genium INET Trading system and was added to the displayable book. Generated for unattributed orders. The message includes an Order ID that is unique per order book and side.")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.add_order_with_mpid_attribution = ProtoField.new("Add Order With Mpid Attribution", "bist.borsaistanbul.geniuminet.glimpse.v2.7.addorderwithmpidattribution", ftypes.STRING, nil, nil, nil, "Note: not applicable for BIST markets. Would be generated for attributed orders and quotations entered into the Genium INET Trading system.")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.combination_order_book_leg = ProtoField.new("Combination Order Book Leg", "bist.borsaistanbul.geniuminet.glimpse.v2.7.combinationorderbookleg", ftypes.STRING, nil, nil, nil, "A specialized directory message used when Combination order books are traded at the marketplace. It represents both standard combinations defined by the exchange, and tailor-made combinations created by members.")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.end_of_snapshot_message = ProtoField.new("End Of Snapshot Message", "bist.borsaistanbul.geniuminet.glimpse.v2.7.endofsnapshotmessage", ftypes.STRING, nil, nil, nil, "Returns the current ITCH sequence number to be used when connecting to the ITCH feed. To maintain a real-time order display, firms should begin to process real-time Genium INET ITCH messages beginning with the sequence number stated in this snapshot message. After transmission, the user will be logged out immediately by the system.")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.order_book_directory = ProtoField.new("Order Book Directory", "bist.borsaistanbul.geniuminet.glimpse.v2.7.orderbookdirectory", ftypes.STRING, nil, nil, nil, "Order book directory messages are disseminated for all active securities, including halted securities, in the Genium INET Trading system.")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.order_book_state_message = ProtoField.new("Order Book State Message", "bist.borsaistanbul.geniuminet.glimpse.v2.7.orderbookstatemessage", ftypes.STRING, nil, nil, nil, "Relays information on order book state changes.")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.seconds_message = ProtoField.new("Seconds Message", "bist.borsaistanbul.geniuminet.glimpse.v2.7.secondsmessage", ftypes.STRING, nil, nil, nil, "Sent every second for which at least one message is being generated. Contains the number of seconds since the start of 1970-01-01 00:00:00 UTC, also called Unix Time.")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.short_sell_status = ProtoField.new("Short Sell Status", "bist.borsaistanbul.geniuminet.glimpse.v2.7.shortsellstatus", ftypes.STRING, nil, nil, nil, "Indicates the short sell rules of an order book. Sent for order books which might have short sell allowing prior to the start of system. If an order book is absent from this message, clients should assume that the order book has no short selling rules at the start-of-day reference data messages.")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.tick_size_table_entry = ProtoField.new("Tick Size Table Entry", "bist.borsaistanbul.geniuminet.glimpse.v2.7.ticksizetableentry", ftypes.STRING, nil, nil, nil, "Contains information on a tick size for a price range. Together, all Tick Size messages with the same order book ID form a complete Tick Size Table.")

-- Bist BorsaIstanbul GeniumInet 2.7 Session Messages
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "bist.borsaistanbul.geniuminet.glimpse.v2.7.clientheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.debug_packet = ProtoField.new("Debug Packet", "bist.borsaistanbul.geniuminet.glimpse.v2.7.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.end_of_session = ProtoField.new("End Of Session", "bist.borsaistanbul.geniuminet.glimpse.v2.7.endofsession", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "bist.borsaistanbul.geniuminet.glimpse.v2.7.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "bist.borsaistanbul.geniuminet.glimpse.v2.7.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.login_request_packet = ProtoField.new("Login Request Packet", "bist.borsaistanbul.geniuminet.glimpse.v2.7.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.logout_request = ProtoField.new("Logout Request", "bist.borsaistanbul.geniuminet.glimpse.v2.7.logoutrequest", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "bist.borsaistanbul.geniuminet.glimpse.v2.7.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "bist.borsaistanbul.geniuminet.glimpse.v2.7.serverheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "bist.borsaistanbul.geniuminet.glimpse.v2.7.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Bist BorsaIstanbul GeniumInet Glimpse 2.7 Generated Fields
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "bist.borsaistanbul.geniuminet.glimpse.v2.7.sequenceddatapacketsequencenumber", ftypes.UINT64)
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.timestamp = ProtoField.new("Timestamp", "bist.borsaistanbul.geniuminet.glimpse.v2.7.timestamp", ftypes.UINT64)
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.scaled_nominal_value = ProtoField.new("Scaled Nominal Value", "bist.borsaistanbul.geniuminet.glimpse.v2.7.scalednominalvalue", ftypes.DOUBLE)
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.scaled_price = ProtoField.new("Scaled Price", "bist.borsaistanbul.geniuminet.glimpse.v2.7.scaledprice", ftypes.DOUBLE)
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.scaled_price_from = ProtoField.new("Scaled Price From", "bist.borsaistanbul.geniuminet.glimpse.v2.7.scaledpricefrom", ftypes.DOUBLE)
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.scaled_price_to = ProtoField.new("Scaled Price To", "bist.borsaistanbul.geniuminet.glimpse.v2.7.scaledpriceto", ftypes.DOUBLE)
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.scaled_strike_price = ProtoField.new("Scaled Strike Price", "bist.borsaistanbul.geniuminet.glimpse.v2.7.scaledstrikeprice", ftypes.DOUBLE)
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.scaled_tick_size = ProtoField.new("Scaled Tick Size", "bist.borsaistanbul.geniuminet.glimpse.v2.7.scaledticksize", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.experts.not_a_number = ProtoExpert.new("bist.borsaistanbul.geniuminet.glimpse.v2.7.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.experts.undecoded = ProtoExpert.new("bist.borsaistanbul.geniuminet.glimpse.v2.7.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.experts.trailing_bytes = ProtoExpert.new("bist.borsaistanbul.geniuminet.glimpse.v2.7.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.experts.packet_length_too_small = ProtoExpert.new("bist.borsaistanbul.geniuminet.glimpse.v2.7.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Bist BorsaIstanbul GeniumInet Glimpse 2.7 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp_format = 3

-- Scaled Nominal Value format (true = decimal-scaled, false = raw mantissa)
bist_borsaistanbul_geniuminet_glimpse_v2_7.format_decimals = true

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

-- Bist BorsaIstanbul GeniumInet Glimpse 2.7 Element Dissection Options
show.records = true
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.padding = false
show.sequences = true

-- Register Bist BorsaIstanbul GeniumInet Glimpse 2.7 Show Options
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.resolve_records = Pref.bool("Order Book Directory", show.records, "Cache records and resolve cross-packet lookups")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs_changed()

  -- Check if preferences have changed
  if show.records ~= omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.resolve_records then
    show.records = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.resolve_records
  end
  if show.application_messages ~= omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.show_application_messages then
    show.application_messages = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.show_application_messages
  end
  if show.headers ~= omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.show_headers then
    show.headers = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.show_headers
  end
  if show.padding ~= omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.show_padding then
    show.padding = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.show_padding
  end
  if show.session_messages ~= omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.show_session_messages then
    show.session_messages = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.show_session_messages
  end
  if show.structs ~= omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.show_structs then
    show.structs = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.show_structs
  end
  if show.sequences ~= omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.show_sequences then
    show.sequences = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.show_sequences
  end
  if bist_borsaistanbul_geniuminet_glimpse_v2_7.format_decimals ~= omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.format_decimals then
    bist_borsaistanbul_geniuminet_glimpse_v2_7.format_decimals = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.format_decimals
  end
  if bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp_format ~= omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.timestamp_format then
    bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp_format = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.timestamp_format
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
bist_borsaistanbul_geniuminet_glimpse_v2_7.conversation = {}
bist_borsaistanbul_geniuminet_glimpse_v2_7.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
bist_borsaistanbul_geniuminet_glimpse_v2_7.stream_frame = nil
bist_borsaistanbul_geniuminet_glimpse_v2_7.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
bist_borsaistanbul_geniuminet_glimpse_v2_7.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
bist_borsaistanbul_geniuminet_glimpse_v2_7.conversation.data = function(packet)
  local key = bist_borsaistanbul_geniuminet_glimpse_v2_7.conversation.key(packet)
  local data = bist_borsaistanbul_geniuminet_glimpse_v2_7.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, second = { last = nil, frames = {} }, order_book_directory = {}, sequence = { next = nil, frames = {} } }
    bist_borsaistanbul_geniuminet_glimpse_v2_7.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
bist_borsaistanbul_geniuminet_glimpse_v2_7.conversation.current = nil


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
-- Bist BorsaIstanbul GeniumInet Glimpse 2.7 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

bist_borsaistanbul_geniuminet_glimpse_v2_7.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
bist_borsaistanbul_geniuminet_glimpse_v2_7.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
bist_borsaistanbul_geniuminet_glimpse_v2_7.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
bist_borsaistanbul_geniuminet_glimpse_v2_7.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

bist_borsaistanbul_geniuminet_glimpse_v2_7.accepted_session = {}

-- Size: Accepted Session
bist_borsaistanbul_geniuminet_glimpse_v2_7.accepted_session.size = 10

-- Display: Accepted Session
bist_borsaistanbul_geniuminet_glimpse_v2_7.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
bist_borsaistanbul_geniuminet_glimpse_v2_7.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Lot Size: Indicates the number of securities that represents a block lot for the order
-- book. A value of 0 indicates that this lot type is undefined for the order book

bist_borsaistanbul_geniuminet_glimpse_v2_7.block_lot_size = {}

-- Size: Block Lot Size
bist_borsaistanbul_geniuminet_glimpse_v2_7.block_lot_size.size = 4

-- Parse: Block Lot Size
bist_borsaistanbul_geniuminet_glimpse_v2_7.block_lot_size.parse = TvbRange.uint

-- Display: Block Lot Size
bist_borsaistanbul_geniuminet_glimpse_v2_7.block_lot_size.display = function(value)
  return "Block Lot Size: "..value
end

-- Dissect: Block Lot Size
bist_borsaistanbul_geniuminet_glimpse_v2_7.block_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.block_lot_size.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.block_lot_size.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.block_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.block_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type sent by the client

bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_type = {}

-- Size: Client Packet Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_type.size = 1

-- Parse: Client Packet Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_type.display = function(value)
  return bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_type.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_type.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Combination Order Book Id: Denotes the primary identifier of the combination order book

bist_borsaistanbul_geniuminet_glimpse_v2_7.combination_order_book_id = {}

-- Size: Combination Order Book Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.combination_order_book_id.size = 4

-- Parse: Combination Order Book Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.combination_order_book_id.parse = TvbRange.uint

-- Display: Combination Order Book Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.combination_order_book_id.display = function(value)
  return "Combination Order Book Id: "..value
end

-- Dissect: Combination Order Book Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.combination_order_book_id.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.combination_order_book_id.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.combination_order_book_id.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.combination_order_book_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.combination_order_book_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debug Text: Free form human readable text

bist_borsaistanbul_geniuminet_glimpse_v2_7.debug_text = {}

-- Display: Debug Text
bist_borsaistanbul_geniuminet_glimpse_v2_7.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
bist_borsaistanbul_geniuminet_glimpse_v2_7.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.debug_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Decimals In Nominal Value: Number of decimals in Nominal Value

bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_nominal_value = {}

-- Size: Decimals In Nominal Value
bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_nominal_value.size = 2

-- Parse: Decimals In Nominal Value
bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_nominal_value.parse = TvbRange.uint

-- Display: Decimals In Nominal Value
bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_nominal_value.labels = {
  [0] = "Decimals In Nominal Value: Zero Decimals (0)",
  [1] = "Decimals In Nominal Value: One Decimals (1)",
  [2] = "Decimals In Nominal Value: Two Decimals (2)",
  [3] = "Decimals In Nominal Value: Three Decimals (3)",
  [4] = "Decimals In Nominal Value: Four Decimals (4)",
  [5] = "Decimals In Nominal Value: Five Decimals (5)",
  [6] = "Decimals In Nominal Value: Six Decimals (6)",
  [7] = "Decimals In Nominal Value: Seven Decimals (7)",
  [8] = "Decimals In Nominal Value: Eight Decimals (8)",
  [9] = "Decimals In Nominal Value: Nine Decimals (9)",
}

bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_nominal_value.display = function(value)
  return bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_nominal_value.labels[value] or "Decimals In Nominal Value: Unknown("..value..")"
end

-- Dissect: Decimals In Nominal Value
bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_nominal_value.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_nominal_value.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_nominal_value.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_nominal_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.decimals_in_nominal_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Decimals In Price: Number of decimals used in price for this order book. A value of 256 means
-- that the instrument is traded in fractions (each fraction is 1/256)

bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_price = {}

-- Size: Decimals In Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_price.size = 2

-- Parse: Decimals In Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_price.parse = TvbRange.uint

-- Display: Decimals In Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_price.display = function(value)
  return "Decimals In Price: "..value
end

-- Dissect: Decimals In Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_price.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_price.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_price.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.decimals_in_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Decimals In Strike Price: Number of decimals used in Strike Price for this order book. Only
-- applicable for derivative instruments

bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_strike_price = {}

-- Size: Decimals In Strike Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_strike_price.size = 2

-- Parse: Decimals In Strike Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_strike_price.parse = TvbRange.uint

-- Display: Decimals In Strike Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_strike_price.labels = {
  [0] = "Decimals In Strike Price: Zero Decimals (0)",
  [1] = "Decimals In Strike Price: One Decimals (1)",
  [2] = "Decimals In Strike Price: Two Decimals (2)",
  [3] = "Decimals In Strike Price: Three Decimals (3)",
  [4] = "Decimals In Strike Price: Four Decimals (4)",
  [5] = "Decimals In Strike Price: Five Decimals (5)",
  [6] = "Decimals In Strike Price: Six Decimals (6)",
  [7] = "Decimals In Strike Price: Seven Decimals (7)",
  [8] = "Decimals In Strike Price: Eight Decimals (8)",
  [9] = "Decimals In Strike Price: Nine Decimals (9)",
}

bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_strike_price.display = function(value)
  return bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_strike_price.labels[value] or "Decimals In Strike Price: Unknown("..value..")"
end

-- Dissect: Decimals In Strike Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_strike_price.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_strike_price.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.decimals_in_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Date: Date of order expiration. Only applicable for derivative instruments. Valid
-- format is YYYYMMDD

bist_borsaistanbul_geniuminet_glimpse_v2_7.expiration_date = {}

-- Size: Expiration Date
bist_borsaistanbul_geniuminet_glimpse_v2_7.expiration_date.size = 4

-- Parse: Expiration Date
bist_borsaistanbul_geniuminet_glimpse_v2_7.expiration_date.parse = TvbRange.uint

-- Display: Expiration Date
bist_borsaistanbul_geniuminet_glimpse_v2_7.expiration_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Expiration Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Expiration Date
bist_borsaistanbul_geniuminet_glimpse_v2_7.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.expiration_date.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.expiration_date.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.expiration_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Product: Financial product type of the order book

bist_borsaistanbul_geniuminet_glimpse_v2_7.financial_product = {}

-- Size: Financial Product
bist_borsaistanbul_geniuminet_glimpse_v2_7.financial_product.size = 1

-- Parse: Financial Product
bist_borsaistanbul_geniuminet_glimpse_v2_7.financial_product.parse = TvbRange.uint

-- Display: Financial Product
bist_borsaistanbul_geniuminet_glimpse_v2_7.financial_product.labels = {
  [1] = "Financial Product: Option (1)",
  [2] = "Financial Product: Forward (2)",
  [3] = "Financial Product: Future (3)",
  [4] = "Financial Product: Fra (4)",
  [5] = "Financial Product: Cash (5)",
  [6] = "Financial Product: Payment (6)",
  [7] = "Financial Product: Exchange Rate (7)",
  [8] = "Financial Product: Interest Rate Swap (8)",
  [9] = "Financial Product: Repo (9)",
  [10] = "Financial Product: Synthetic Box Leg Or Reference (10)",
  [11] = "Financial Product: Standard Combination (11)",
  [12] = "Financial Product: Guarantee (12)",
  [13] = "Financial Product: Otc General (13)",
  [14] = "Financial Product: Equity Warrant (14)",
  [15] = "Financial Product: Security Lending (15)",
  [18] = "Financial Product: Certificate (18)",
}

bist_borsaistanbul_geniuminet_glimpse_v2_7.financial_product.display = function(value)
  return bist_borsaistanbul_geniuminet_glimpse_v2_7.financial_product.labels[value] or "Financial Product: Unknown("..value..")"
end

-- Dissect: Financial Product
bist_borsaistanbul_geniuminet_glimpse_v2_7.financial_product.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.financial_product.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.financial_product.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.financial_product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.financial_product, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Isin: ISIN code identifying security

bist_borsaistanbul_geniuminet_glimpse_v2_7.isin = {}

-- Size: Isin
bist_borsaistanbul_geniuminet_glimpse_v2_7.isin.size = 12

-- Display: Isin
bist_borsaistanbul_geniuminet_glimpse_v2_7.isin.display = function(value)
  return "Isin: "..value
end

-- Dissect: Isin
bist_borsaistanbul_geniuminet_glimpse_v2_7.isin.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.isin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.isin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Order Book Id: Order book ID of the leg instrument

bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_order_book_id = {}

-- Size: Leg Order Book Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_order_book_id.size = 4

-- Parse: Leg Order Book Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_order_book_id.parse = TvbRange.uint

-- Display: Leg Order Book Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_order_book_id.display = function(value)
  return "Leg Order Book Id: "..value
end

-- Dissect: Leg Order Book Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_order_book_id.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_order_book_id.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_order_book_id.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_order_book_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.leg_order_book_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio

bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_ratio = {}

-- Size: Leg Ratio
bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_ratio.size = 4

-- Parse: Leg Ratio
bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_ratio.parse = TvbRange.uint

-- Display: Leg Ratio
bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_ratio.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_ratio.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Side: Leg side of the combination

bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_side = {}

-- Size: Leg Side
bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_side.size = 1

-- Parse: Leg Side
bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_side.parse = TvbRange.string

-- Display: Leg Side
bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_side.labels = {
  ["B"] = "Leg Side: As Defined (B)",
  ["C"] = "Leg Side: Opposite (C)",
}

bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_side.display = function(value)
  return bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_side.labels[value] or "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_side.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_side.parse(range, ENC_ISO_8859_1)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.leg_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Long Name: Human-readable long name of security

bist_borsaistanbul_geniuminet_glimpse_v2_7.long_name = {}

-- Size: Long Name
bist_borsaistanbul_geniuminet_glimpse_v2_7.long_name.size = 32

-- Display: Long Name
bist_borsaistanbul_geniuminet_glimpse_v2_7.long_name.display = function(value)
  return "Long Name: "..value
end

-- Dissect: Long Name
bist_borsaistanbul_geniuminet_glimpse_v2_7.long_name.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.long_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.long_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.long_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Type

bist_borsaistanbul_geniuminet_glimpse_v2_7.lot_type = {}

-- Size: Lot Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.lot_type.size = 1

-- Parse: Lot Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.lot_type.parse = TvbRange.uint

-- Display: Lot Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.lot_type.labels = {
  [2] = "Lot Type: Round Lot (2)",
}

bist_borsaistanbul_geniuminet_glimpse_v2_7.lot_type.display = function(value)
  return bist_borsaistanbul_geniuminet_glimpse_v2_7.lot_type.labels[value] or "Lot Type: Unknown("..value..")"
end

-- Dissect: Lot Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.lot_type.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.lot_type.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.lot_type.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.lot_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.lot_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Nanoseconds portion of the timestamp

bist_borsaistanbul_geniuminet_glimpse_v2_7.nanoseconds = {}

-- Size: Nanoseconds
bist_borsaistanbul_geniuminet_glimpse_v2_7.nanoseconds.size = 4

-- Parse: Nanoseconds
bist_borsaistanbul_geniuminet_glimpse_v2_7.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
bist_borsaistanbul_geniuminet_glimpse_v2_7.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
bist_borsaistanbul_geniuminet_glimpse_v2_7.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.nanoseconds.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.nanoseconds.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nominal Value

bist_borsaistanbul_geniuminet_glimpse_v2_7.nominal_value = {}

-- Size: Nominal Value
bist_borsaistanbul_geniuminet_glimpse_v2_7.nominal_value.size = 8

-- Parse: Nominal Value
bist_borsaistanbul_geniuminet_glimpse_v2_7.nominal_value.parse = TvbRange.uint64

-- Display: Nominal Value
bist_borsaistanbul_geniuminet_glimpse_v2_7.nominal_value.display = function(value)
  return "Nominal Value: "..value
end

-- Dissect: Nominal Value
bist_borsaistanbul_geniuminet_glimpse_v2_7.nominal_value.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.nominal_value.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.nominal_value.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.nominal_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.nominal_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Legs: Number of legs. Only applicable for combination instruments

bist_borsaistanbul_geniuminet_glimpse_v2_7.number_of_legs = {}

-- Size: Number Of Legs
bist_borsaistanbul_geniuminet_glimpse_v2_7.number_of_legs.size = 1

-- Parse: Number Of Legs
bist_borsaistanbul_geniuminet_glimpse_v2_7.number_of_legs.parse = TvbRange.uint

-- Display: Number Of Legs
bist_borsaistanbul_geniuminet_glimpse_v2_7.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
bist_borsaistanbul_geniuminet_glimpse_v2_7.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.number_of_legs.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.number_of_legs.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Size: Indicates the number of securities that represents an odd lot for the order book. A
-- value of 0 indicates that this lot type is undefined for the order book

bist_borsaistanbul_geniuminet_glimpse_v2_7.odd_lot_size = {}

-- Size: Odd Lot Size
bist_borsaistanbul_geniuminet_glimpse_v2_7.odd_lot_size.size = 4

-- Parse: Odd Lot Size
bist_borsaistanbul_geniuminet_glimpse_v2_7.odd_lot_size.parse = TvbRange.uint

-- Display: Odd Lot Size
bist_borsaistanbul_geniuminet_glimpse_v2_7.odd_lot_size.display = function(value)
  return "Odd Lot Size: "..value
end

-- Dissect: Odd Lot Size
bist_borsaistanbul_geniuminet_glimpse_v2_7.odd_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.odd_lot_size.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.odd_lot_size.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.odd_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.odd_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Book Id: Denotes the primary identifier of an order book. Expired Order book IDs may be
-- reused for new instruments.

bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id = {}

-- Size: Order Book Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.size = 4

-- Parse: Order Book Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.parse = TvbRange.uint

-- Lookup: Order Book Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.lookup = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.display(value, buffer, offset, packet, parent)

  if not show.records then
    bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_directory.current = nil
    tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.order_book_id, range, value, display)

    return offset + length, value
  end

  -- Lookup Order Book Directory record
  local record = bist_borsaistanbul_geniuminet_glimpse_v2_7.conversation.current.order_book_directory[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_directory.current = record

  local field_tree = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.order_book_id, range, value, display)

  if record ~= nil then
    if record.decimals_in_price ~= nil then
      local entry_decimals_in_price = tree.add(field_tree, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.decimals_in_price, record.decimals_in_price)
      tree.set_generated(entry_decimals_in_price)
    end
  end

  return offset + length, value, record
end

-- Display: Order Book Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.display = function(value)
  return "Order Book Id: "..value
end

-- Dissect: Order Book Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.order_book_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: The identifier assigned to the new order. Only unique per order book and side

bist_borsaistanbul_geniuminet_glimpse_v2_7.order_id = {}

-- Size: Order Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_id.size = 8

-- Parse: Order Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_id.parse = TvbRange.uint64

-- Display: Order Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_id.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_id.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_id.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of data message not including this field

bist_borsaistanbul_geniuminet_glimpse_v2_7.packet_length = {}

-- Size: Packet Length
bist_borsaistanbul_geniuminet_glimpse_v2_7.packet_length.size = 2

-- Parse: Packet Length
bist_borsaistanbul_geniuminet_glimpse_v2_7.packet_length.parse = TvbRange.uint

-- Display: Packet Length
bist_borsaistanbul_geniuminet_glimpse_v2_7.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
bist_borsaistanbul_geniuminet_glimpse_v2_7.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.packet_length.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.packet_length.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Market participant identifier associated with the entered order

bist_borsaistanbul_geniuminet_glimpse_v2_7.participant_id = {}

-- Size: Participant Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.participant_id.size = 7

-- Display: Participant Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.participant_id.display = function(value)
  return "Participant Id: "..value
end

-- Dissect: Participant Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

bist_borsaistanbul_geniuminet_glimpse_v2_7.password = {}

-- Size: Password
bist_borsaistanbul_geniuminet_glimpse_v2_7.password.size = 10

-- Display: Password
bist_borsaistanbul_geniuminet_glimpse_v2_7.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
bist_borsaistanbul_geniuminet_glimpse_v2_7.password.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: The display price of the new order. If bit 31 is set (MIN_INT), this represents a market
-- order

bist_borsaistanbul_geniuminet_glimpse_v2_7.price = {}

-- Size: Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.price.size = 4

-- Parse: Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.price.parse = TvbRange.int

-- Display: Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.price.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Price: No Value"
  end

  return "Price: "..value
end

-- Dissect: Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.price.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.price.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.price.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price From: Start of price range for this entry

bist_borsaistanbul_geniuminet_glimpse_v2_7.price_from = {}

-- Size: Price From
bist_borsaistanbul_geniuminet_glimpse_v2_7.price_from.size = 4

-- Parse: Price From
bist_borsaistanbul_geniuminet_glimpse_v2_7.price_from.parse = TvbRange.int

-- Display: Price From
bist_borsaistanbul_geniuminet_glimpse_v2_7.price_from.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Price From: No Value"
  end

  return "Price From: "..value
end

-- Dissect: Price From
bist_borsaistanbul_geniuminet_glimpse_v2_7.price_from.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.price_from.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.price_from.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.price_from.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.price_from, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price To: End of price range for this entry. Zero (0) means infinity

bist_borsaistanbul_geniuminet_glimpse_v2_7.price_to = {}

-- Size: Price To
bist_borsaistanbul_geniuminet_glimpse_v2_7.price_to.size = 4

-- Parse: Price To
bist_borsaistanbul_geniuminet_glimpse_v2_7.price_to.parse = TvbRange.int

-- Display: Price To
bist_borsaistanbul_geniuminet_glimpse_v2_7.price_to.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Price To: No Value"
  end
  if value == 0 then
    return "Price To: Infinity"
  end

  return "Price To: "..value
end

-- Dissect: Price To
bist_borsaistanbul_geniuminet_glimpse_v2_7.price_to.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.price_to.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.price_to.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.price_to.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.price_to, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Put Or Call: Option type. A value of 0 indicates that Put or Call is undefined for the order book

bist_borsaistanbul_geniuminet_glimpse_v2_7.put_or_call = {}

-- Size: Put Or Call
bist_borsaistanbul_geniuminet_glimpse_v2_7.put_or_call.size = 1

-- Parse: Put Or Call
bist_borsaistanbul_geniuminet_glimpse_v2_7.put_or_call.parse = TvbRange.uint

-- Display: Put Or Call
bist_borsaistanbul_geniuminet_glimpse_v2_7.put_or_call.labels = {
  [0] = "Put Or Call: Undefined (0)",
  [1] = "Put Or Call: Call (1)",
  [2] = "Put Or Call: Put (2)",
}

bist_borsaistanbul_geniuminet_glimpse_v2_7.put_or_call.display = function(value)
  return bist_borsaistanbul_geniuminet_glimpse_v2_7.put_or_call.labels[value] or "Put Or Call: Unknown("..value..")"
end

-- Dissect: Put Or Call
bist_borsaistanbul_geniuminet_glimpse_v2_7.put_or_call.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.put_or_call.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.put_or_call.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.put_or_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.put_or_call, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: The visible quantity of the order. Orders with an undisclosed quantity will have this
-- field set to 0

bist_borsaistanbul_geniuminet_glimpse_v2_7.quantity = {}

-- Size: Quantity
bist_borsaistanbul_geniuminet_glimpse_v2_7.quantity.size = 8

-- Parse: Quantity
bist_borsaistanbul_geniuminet_glimpse_v2_7.quantity.parse = TvbRange.uint64

-- Display: Quantity
bist_borsaistanbul_geniuminet_glimpse_v2_7.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
bist_borsaistanbul_geniuminet_glimpse_v2_7.quantity.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.quantity.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.quantity.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ranking Sequence Number: Transaction-based and sequential number starting from 1. Used only in
-- ranking logic with ranking time. Does not show order book position

bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_sequence_number = {}

-- Size: Ranking Sequence Number
bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_sequence_number.size = 4

-- Parse: Ranking Sequence Number
bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_sequence_number.parse = TvbRange.uint

-- Display: Ranking Sequence Number
bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_sequence_number.display = function(value)
  return "Ranking Sequence Number: "..value
end

-- Dissect: Ranking Sequence Number
bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_sequence_number.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_sequence_number.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.ranking_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ranking Time: Ranking timestamp, in nanoseconds

bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_time = {}

-- Size: Ranking Time
bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_time.size = 8

-- Parse: Ranking Time
bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_time.parse = TvbRange.uint64

-- Dissect: Ranking Time
bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_time.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_time.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.ranking_time
  if bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp_format == 3 then field = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.ranking_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Ranking Type: Specifies what ranking type should be used. 1 = Price Time

bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_type = {}

-- Size: Ranking Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_type.size = 1

-- Parse: Ranking Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_type.parse = TvbRange.uint

-- Display: Ranking Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_type.labels = {
  [1] = "Ranking Type: Price Time (1)",
}

bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_type.display = function(value)
  return bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_type.labels[value] or "Ranking Type: Unknown("..value..")"
end

-- Dissect: Ranking Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_type.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_type.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_type.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.ranking_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

bist_borsaistanbul_geniuminet_glimpse_v2_7.reject_reason_code = {}

-- Size: Reject Reason Code
bist_borsaistanbul_geniuminet_glimpse_v2_7.reject_reason_code.size = 1

-- Parse: Reject Reason Code
bist_borsaistanbul_geniuminet_glimpse_v2_7.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
bist_borsaistanbul_geniuminet_glimpse_v2_7.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

bist_borsaistanbul_geniuminet_glimpse_v2_7.reject_reason_code.display = function(value)
  return bist_borsaistanbul_geniuminet_glimpse_v2_7.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
bist_borsaistanbul_geniuminet_glimpse_v2_7.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.reject_reason_code.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.reject_reason_code.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

bist_borsaistanbul_geniuminet_glimpse_v2_7.requested_sequence_number = {}

-- Size: Requested Sequence Number
bist_borsaistanbul_geniuminet_glimpse_v2_7.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
bist_borsaistanbul_geniuminet_glimpse_v2_7.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
bist_borsaistanbul_geniuminet_glimpse_v2_7.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

bist_borsaistanbul_geniuminet_glimpse_v2_7.requested_session = {}

-- Size: Requested Session
bist_borsaistanbul_geniuminet_glimpse_v2_7.requested_session.size = 10

-- Display: Requested Session
bist_borsaistanbul_geniuminet_glimpse_v2_7.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
bist_borsaistanbul_geniuminet_glimpse_v2_7.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Reserved

bist_borsaistanbul_geniuminet_glimpse_v2_7.reserved_4 = {}

-- Size: Reserved 4
bist_borsaistanbul_geniuminet_glimpse_v2_7.reserved_4.size = 4

-- Parse: Reserved 4
bist_borsaistanbul_geniuminet_glimpse_v2_7.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
bist_borsaistanbul_geniuminet_glimpse_v2_7.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
bist_borsaistanbul_geniuminet_glimpse_v2_7.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.reserved_4.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.reserved_4.parse(range):tohex(false, " ")
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Indicates the quantity that represents a round lot for the issue

bist_borsaistanbul_geniuminet_glimpse_v2_7.round_lot_size = {}

-- Size: Round Lot Size
bist_borsaistanbul_geniuminet_glimpse_v2_7.round_lot_size.size = 4

-- Parse: Round Lot Size
bist_borsaistanbul_geniuminet_glimpse_v2_7.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
bist_borsaistanbul_geniuminet_glimpse_v2_7.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
bist_borsaistanbul_geniuminet_glimpse_v2_7.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.round_lot_size.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.round_lot_size.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second: Unix time (number of seconds since 1970-01-01 00:00:00 UTC)

bist_borsaistanbul_geniuminet_glimpse_v2_7.second = {}

-- Size: Second
bist_borsaistanbul_geniuminet_glimpse_v2_7.second.size = 4

-- Parse: Second
bist_borsaistanbul_geniuminet_glimpse_v2_7.second.parse = TvbRange.uint

-- Store: Second
bist_borsaistanbul_geniuminet_glimpse_v2_7.second.current = nil

-- Generated: Second
bist_borsaistanbul_geniuminet_glimpse_v2_7.second.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.second
  if bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp_format == 3 then field = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.second_utc end
  local second = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(second)
end

-- Dissect: Second
bist_borsaistanbul_geniuminet_glimpse_v2_7.second.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.second.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.second.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.second
  if bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp_format == 3 then field = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.second_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Genium INET ITCH SoupBinTCP sequence number when the snapshot was taken. To be
-- used when logging in to the SoupBinTCP ITCH feed. While GLIMPSE is a binary feed, the SoupBinTCP
-- sequence number is represented using ASCII characters

bist_borsaistanbul_geniuminet_glimpse_v2_7.sequence_number = {}

-- Size: Sequence Number
bist_borsaistanbul_geniuminet_glimpse_v2_7.sequence_number.size = 20

-- Display: Sequence Number
bist_borsaistanbul_geniuminet_glimpse_v2_7.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
bist_borsaistanbul_geniuminet_glimpse_v2_7.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.sequence_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Value identifying sequenced message type

bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_message_type = {}

-- Size: Sequenced Message Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_message_type.labels = {
  ["T"] = "Sequenced Message Type: Seconds Message (T)",
  ["R"] = "Sequenced Message Type: Order Book Directory (R)",
  ["M"] = "Sequenced Message Type: Combination Order Book Leg (M)",
  ["L"] = "Sequenced Message Type: Tick Size Table Entry (L)",
  ["V"] = "Sequenced Message Type: Short Sell Status (V)",
  ["O"] = "Sequenced Message Type: Order Book State Message (O)",
  ["A"] = "Sequenced Message Type: Add Order No Mpid Attribution (A)",
  ["F"] = "Sequenced Message Type: Add Order With Mpid Attribution (F)",
  ["G"] = "Sequenced Message Type: End Of Snapshot Message (G)",
}

bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_message_type.display = function(value)
  return bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_message_type.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type sent by the server

bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_type = {}

-- Size: Server Packet Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_type.size = 1

-- Parse: Server Packet Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_type.display = function(value)
  return bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_type.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_type.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sale Restriction: Specifies Short Sell status and what Short Sell validation rule should be
-- used

bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sale_restriction = {}

-- Size: Short Sale Restriction
bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sale_restriction.size = 1

-- Parse: Short Sale Restriction
bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sale_restriction.parse = TvbRange.uint

-- Display: Short Sale Restriction
bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sale_restriction.labels = {
  [0] = "Short Sale Restriction: No Restrictions (0)",
  [1] = "Short Sale Restriction: Short Selling Not Allowed (1)",
  [2] = "Short Sale Restriction: Short Selling Allowed With Up Tick Rule (2)",
}

bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sale_restriction.display = function(value)
  return bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sale_restriction.labels[value] or "Short Sale Restriction: Unknown("..value..")"
end

-- Dissect: Short Sale Restriction
bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sale_restriction.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sale_restriction.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sale_restriction.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sale_restriction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.short_sale_restriction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Buy or sell order

bist_borsaistanbul_geniuminet_glimpse_v2_7.side = {}

-- Size: Side
bist_borsaistanbul_geniuminet_glimpse_v2_7.side.size = 1

-- Parse: Side
bist_borsaistanbul_geniuminet_glimpse_v2_7.side.parse = TvbRange.string

-- Display: Side
bist_borsaistanbul_geniuminet_glimpse_v2_7.side.labels = {
  ["B"] = "Side: Buy Order (B)",
  ["S"] = "Side: Sell Order (S)",
}

bist_borsaistanbul_geniuminet_glimpse_v2_7.side.display = function(value)
  return bist_borsaistanbul_geniuminet_glimpse_v2_7.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
bist_borsaistanbul_geniuminet_glimpse_v2_7.side.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.side.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.side.parse(range, ENC_ISO_8859_1)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- State Name: Name of Order Book State

bist_borsaistanbul_geniuminet_glimpse_v2_7.state_name = {}

-- Size: State Name
bist_borsaistanbul_geniuminet_glimpse_v2_7.state_name.size = 20

-- Display: State Name
bist_borsaistanbul_geniuminet_glimpse_v2_7.state_name.display = function(value)
  return "State Name: "..value
end

-- Dissect: State Name
bist_borsaistanbul_geniuminet_glimpse_v2_7.state_name.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.state_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.state_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.state_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Only applicable for derivative instruments

bist_borsaistanbul_geniuminet_glimpse_v2_7.strike_price = {}

-- Size: Strike Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.strike_price.size = 4

-- Parse: Strike Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.strike_price.parse = TvbRange.int

-- Display: Strike Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.strike_price.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Strike Price: No Value"
  end

  return "Strike Price: "..value
end

-- Dissect: Strike Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.strike_price.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.strike_price.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Security short name

bist_borsaistanbul_geniuminet_glimpse_v2_7.symbol = {}

-- Size: Symbol
bist_borsaistanbul_geniuminet_glimpse_v2_7.symbol.size = 32

-- Display: Symbol
bist_borsaistanbul_geniuminet_glimpse_v2_7.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
bist_borsaistanbul_geniuminet_glimpse_v2_7.symbol.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Size: Tick Size for the given price range

bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size = {}

-- Size: Tick Size
bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size.size = 8

-- Parse: Tick Size
bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size.parse = TvbRange.uint64

-- Display: Tick Size
bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size.display = function(value)
  return "Tick Size: "..value
end

-- Dissect: Tick Size
bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.tick_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Currency

bist_borsaistanbul_geniuminet_glimpse_v2_7.trading_currency = {}

-- Size: Trading Currency
bist_borsaistanbul_geniuminet_glimpse_v2_7.trading_currency.size = 3

-- Display: Trading Currency
bist_borsaistanbul_geniuminet_glimpse_v2_7.trading_currency.display = function(value)
  return "Trading Currency: "..value
end

-- Dissect: Trading Currency
bist_borsaistanbul_geniuminet_glimpse_v2_7.trading_currency.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.trading_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.trading_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.trading_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Order Book Id: Order book ID of underlying instrument. Only applicable for derivative
-- instruments except for combinations

bist_borsaistanbul_geniuminet_glimpse_v2_7.underlying_order_book_id = {}

-- Size: Underlying Order Book Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.underlying_order_book_id.size = 4

-- Parse: Underlying Order Book Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.underlying_order_book_id.parse = TvbRange.uint

-- Display: Underlying Order Book Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.underlying_order_book_id.display = function(value)
  return "Underlying Order Book Id: "..value
end

-- Dissect: Underlying Order Book Id
bist_borsaistanbul_geniuminet_glimpse_v2_7.underlying_order_book_id.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.underlying_order_book_id.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.underlying_order_book_id.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.underlying_order_book_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.underlying_order_book_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_message = {}

-- Display: Unsequenced Message
bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect runtime sized field: Unsequenced Message
bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_message.display(value, packet, parent, size)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.unsequenced_message, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Value identifying unsequenced message type

bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_message_type.display = function(value)
  return "Unsequenced Message Type: "..value
end

-- Dissect: Unsequenced Message Type
bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_message_type.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

bist_borsaistanbul_geniuminet_glimpse_v2_7.username = {}

-- Size: Username
bist_borsaistanbul_geniuminet_glimpse_v2_7.username.size = 6

-- Display: Username
bist_borsaistanbul_geniuminet_glimpse_v2_7.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
bist_borsaistanbul_geniuminet_glimpse_v2_7.username.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp = {}

-- Translate: Timestamp
bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp.translate = function(nanoseconds, stored_second)
  return UInt64.new(stored_second) * 1000000000 + nanoseconds
end

-- Display: Timestamp
bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp.display = function(nanoseconds, stored_second)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_second + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  local format = bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp.composite = function(buffer, offset, stored_second, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:uint()
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp.translate(nanoseconds, stored_second)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp.display(nanoseconds, stored_second, packet)
  parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.timestamp, range, value, display)

  bist_borsaistanbul_geniuminet_glimpse_v2_7.second.generated(stored_second, range, packet, parent)

  display = bist_borsaistanbul_geniuminet_glimpse_v2_7.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp.dissect = function(buffer, offset, packet, parent)
  if bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp_format ~= 0 then
    local stored_second = bist_borsaistanbul_geniuminet_glimpse_v2_7.second.current

    if stored_second ~= nil then
      return bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp.composite(buffer, offset, stored_second, packet, parent)
    end
  end

  return bist_borsaistanbul_geniuminet_glimpse_v2_7.nanoseconds.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Nominal Value

bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_nominal_value = {}

-- Display: Scaled Nominal Value
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_nominal_value.display = function(value)
  return "Scaled Nominal Value: " .. string.format("%.15g", value)
end

-- Display: Scaled Nominal Value with an unrecognised code
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_nominal_value.display_uncoded = function(value)
  return "Scaled Nominal Value: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Nominal Value
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_nominal_value.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.nominal_value.size
  local range = buffer(offset, length)
  local mantissa = range:uint64()

  local value
  local display
  if decimals_in_nominal_value == 0 then
    value = mantissa:tonumber()
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_nominal_value.display(value)
  elseif decimals_in_nominal_value == 1 then
    value = mantissa:tonumber() / (10 ^ 1)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_nominal_value.display(value)
  elseif decimals_in_nominal_value == 2 then
    value = mantissa:tonumber() / (10 ^ 2)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_nominal_value.display(value)
  elseif decimals_in_nominal_value == 3 then
    value = mantissa:tonumber() / (10 ^ 3)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_nominal_value.display(value)
  elseif decimals_in_nominal_value == 4 then
    value = mantissa:tonumber() / (10 ^ 4)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_nominal_value.display(value)
  elseif decimals_in_nominal_value == 5 then
    value = mantissa:tonumber() / (10 ^ 5)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_nominal_value.display(value)
  elseif decimals_in_nominal_value == 6 then
    value = mantissa:tonumber() / (10 ^ 6)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_nominal_value.display(value)
  elseif decimals_in_nominal_value == 7 then
    value = mantissa:tonumber() / (10 ^ 7)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_nominal_value.display(value)
  elseif decimals_in_nominal_value == 8 then
    value = mantissa:tonumber() / (10 ^ 8)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_nominal_value.display(value)
  elseif decimals_in_nominal_value == 9 then
    value = mantissa:tonumber() / (10 ^ 9)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_nominal_value.display(value)
  else
    value = mantissa:tonumber()
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_nominal_value.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.scaled_nominal_value, range, value, display)
  local mantissa_display = bist_borsaistanbul_geniuminet_glimpse_v2_7.nominal_value.display(mantissa)

  tree.add(field_tree, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.nominal_value, range, mantissa, mantissa_display)

  local decimals_in_nominal_value_entry = tree.add(field_tree, "Decimals In Nominal Value: " .. tostring(decimals_in_nominal_value))
  tree.set_generated(decimals_in_nominal_value_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Price

bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price = {}

-- Display: Scaled Price in fractions
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price.display_fraction = function(value)
  local text = string.format("%.8f", value)
  text = text:gsub("0+$", "")
  text = text:gsub("%.$", "")
  return "Scaled Price: " .. text
end

-- Display: Scaled Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price.display = function(value)
  return "Scaled Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price.composite = function(buffer, offset, record, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  if mantissa == -2147483648 then
    local field_tree = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.scaled_price, range, 0/0, "Scaled Price: No Value")
    local mantissa_display = bist_borsaistanbul_geniuminet_glimpse_v2_7.price.display(mantissa)

    tree.add(field_tree, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.price, range, mantissa, mantissa_display)

    return offset + length, 0/0
  end


  local value
  local display
  if record.decimals_in_price == 256 then
    value = mantissa / 256
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price.display_fraction(value)
  else
    value = mantissa / (10 ^ record.decimals_in_price)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price.display(value)
  end

  local field_tree = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.scaled_price, range, value, display)
  local mantissa_display = bist_borsaistanbul_geniuminet_glimpse_v2_7.price.display(mantissa)

  tree.add(field_tree, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.price, range, mantissa, mantissa_display)

  local decimals_in_price_entry = tree.add(field_tree, "Decimals In Price: " .. tostring(record.decimals_in_price))
  tree.set_generated(decimals_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price.dissect = function(buffer, offset, packet, parent)
  if bist_borsaistanbul_geniuminet_glimpse_v2_7.format_decimals then
    local record = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_directory.current
    if record ~= nil and record.decimals_in_price ~= nil then
      return bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return bist_borsaistanbul_geniuminet_glimpse_v2_7.price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Price From

bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price_from = {}

-- Display: Scaled Price From in fractions
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price_from.display_fraction = function(value)
  local text = string.format("%.8f", value)
  text = text:gsub("0+$", "")
  text = text:gsub("%.$", "")
  return "Scaled Price From: " .. text
end

-- Display: Scaled Price From
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price_from.display = function(value)
  return "Scaled Price From: " .. string.format("%.15g", value)
end

-- Composite: Scaled Price From
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price_from.composite = function(buffer, offset, record, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.price_from.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  if mantissa == -2147483648 then
    local field_tree = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.scaled_price_from, range, 0/0, "Scaled Price From: No Value")
    local mantissa_display = bist_borsaistanbul_geniuminet_glimpse_v2_7.price_from.display(mantissa)

    tree.add(field_tree, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.price_from, range, mantissa, mantissa_display)

    return offset + length, 0/0
  end


  local value
  local display
  if record.decimals_in_price == 256 then
    value = mantissa / 256
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price_from.display_fraction(value)
  else
    value = mantissa / (10 ^ record.decimals_in_price)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price_from.display(value)
  end

  local field_tree = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.scaled_price_from, range, value, display)
  local mantissa_display = bist_borsaistanbul_geniuminet_glimpse_v2_7.price_from.display(mantissa)

  tree.add(field_tree, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.price_from, range, mantissa, mantissa_display)

  local decimals_in_price_entry = tree.add(field_tree, "Decimals In Price: " .. tostring(record.decimals_in_price))
  tree.set_generated(decimals_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Price From
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price_from.dissect = function(buffer, offset, packet, parent)
  if bist_borsaistanbul_geniuminet_glimpse_v2_7.format_decimals then
    local record = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_directory.current
    if record ~= nil and record.decimals_in_price ~= nil then
      return bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price_from.composite(buffer, offset, record, packet, parent)
    end
  end

  return bist_borsaistanbul_geniuminet_glimpse_v2_7.price_from.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Price To

bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price_to = {}

-- Display: Scaled Price To in fractions
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price_to.display_fraction = function(value)
  local text = string.format("%.8f", value)
  text = text:gsub("0+$", "")
  text = text:gsub("%.$", "")
  return "Scaled Price To: " .. text
end

-- Display: Scaled Price To
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price_to.display = function(value)
  return "Scaled Price To: " .. string.format("%.15g", value)
end

-- Composite: Scaled Price To
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price_to.composite = function(buffer, offset, record, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.price_to.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  if mantissa == -2147483648 then
    local field_tree = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.scaled_price_to, range, 0/0, "Scaled Price To: No Value")
    local mantissa_display = bist_borsaistanbul_geniuminet_glimpse_v2_7.price_to.display(mantissa)

    tree.add(field_tree, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.price_to, range, mantissa, mantissa_display)

    return offset + length, 0/0
  end

  if mantissa == 0 then
    local field_tree = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.scaled_price_to, range, 0/0, "Scaled Price To: Infinity")
    tree.add(field_tree, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.price_to, range, mantissa, bist_borsaistanbul_geniuminet_glimpse_v2_7.price_to.display(mantissa))

    return offset + length, 0/0
  end


  local value
  local display
  if record.decimals_in_price == 256 then
    value = mantissa / 256
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price_to.display_fraction(value)
  else
    value = mantissa / (10 ^ record.decimals_in_price)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price_to.display(value)
  end

  local field_tree = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.scaled_price_to, range, value, display)
  local mantissa_display = bist_borsaistanbul_geniuminet_glimpse_v2_7.price_to.display(mantissa)

  tree.add(field_tree, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.price_to, range, mantissa, mantissa_display)

  local decimals_in_price_entry = tree.add(field_tree, "Decimals In Price: " .. tostring(record.decimals_in_price))
  tree.set_generated(decimals_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Price To
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price_to.dissect = function(buffer, offset, packet, parent)
  if bist_borsaistanbul_geniuminet_glimpse_v2_7.format_decimals then
    local record = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_directory.current
    if record ~= nil and record.decimals_in_price ~= nil then
      return bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price_to.composite(buffer, offset, record, packet, parent)
    end
  end

  return bist_borsaistanbul_geniuminet_glimpse_v2_7.price_to.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Strike Price

bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_strike_price = {}

-- Display: Scaled Strike Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_strike_price.display = function(value)
  return "Scaled Strike Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Strike Price with an unrecognised code
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_strike_price.display_uncoded = function(value)
  return "Scaled Strike Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Strike Price
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.strike_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()
  local decimals_in_strike_price = buffer(offset + length + bist_borsaistanbul_geniuminet_glimpse_v2_7.expiration_date.size, bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_strike_price.size):uint()

  if mantissa == -2147483648 then
    local field_tree = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.scaled_strike_price, range, 0/0, "Scaled Strike Price: No Value")
    tree.add(field_tree, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.strike_price, range, mantissa, bist_borsaistanbul_geniuminet_glimpse_v2_7.strike_price.display(mantissa))

    return offset + length, 0/0
  end

  local value
  local display
  if decimals_in_strike_price == 0 then
    value = mantissa
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_strike_price.display(value)
  elseif decimals_in_strike_price == 1 then
    value = mantissa / (10 ^ 1)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_strike_price.display(value)
  elseif decimals_in_strike_price == 2 then
    value = mantissa / (10 ^ 2)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_strike_price.display(value)
  elseif decimals_in_strike_price == 3 then
    value = mantissa / (10 ^ 3)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_strike_price.display(value)
  elseif decimals_in_strike_price == 4 then
    value = mantissa / (10 ^ 4)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_strike_price.display(value)
  elseif decimals_in_strike_price == 5 then
    value = mantissa / (10 ^ 5)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_strike_price.display(value)
  elseif decimals_in_strike_price == 6 then
    value = mantissa / (10 ^ 6)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_strike_price.display(value)
  elseif decimals_in_strike_price == 7 then
    value = mantissa / (10 ^ 7)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_strike_price.display(value)
  elseif decimals_in_strike_price == 8 then
    value = mantissa / (10 ^ 8)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_strike_price.display(value)
  elseif decimals_in_strike_price == 9 then
    value = mantissa / (10 ^ 9)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_strike_price.display(value)
  else
    value = mantissa
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_strike_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.scaled_strike_price, range, value, display)
  local mantissa_display = bist_borsaistanbul_geniuminet_glimpse_v2_7.strike_price.display(mantissa)

  tree.add(field_tree, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.strike_price, range, mantissa, mantissa_display)

  local decimals_in_strike_price_entry = tree.add(field_tree, "Decimals In Strike Price: " .. tostring(decimals_in_strike_price))
  tree.set_generated(decimals_in_strike_price_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Tick Size

bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_tick_size = {}

-- Display: Scaled Tick Size in fractions
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_tick_size.display_fraction = function(value)
  local text = string.format("%.8f", value)
  text = text:gsub("0+$", "")
  text = text:gsub("%.$", "")
  return "Scaled Tick Size: " .. text
end

-- Display: Scaled Tick Size
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_tick_size.display = function(value)
  return "Scaled Tick Size: " .. string.format("%.15g", value)
end

-- Composite: Scaled Tick Size
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_tick_size.composite = function(buffer, offset, record, packet, parent)
  local length = bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size.size
  local range = buffer(offset, length)
  local mantissa = range:uint64()

  local value
  local display
  if record.decimals_in_price == 256 then
    value = mantissa:tonumber() / 256
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_tick_size.display_fraction(value)
  else
    value = mantissa:tonumber() / (10 ^ record.decimals_in_price)
    display = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_tick_size.display(value)
  end

  local field_tree = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.scaled_tick_size, range, value, display)
  local mantissa_display = bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size.display(mantissa)

  tree.add(field_tree, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.tick_size, range, mantissa, mantissa_display)

  local decimals_in_price_entry = tree.add(field_tree, "Decimals In Price: " .. tostring(record.decimals_in_price))
  tree.set_generated(decimals_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Tick Size
bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_tick_size.dissect = function(buffer, offset, packet, parent)
  if bist_borsaistanbul_geniuminet_glimpse_v2_7.format_decimals then
    local record = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_directory.current
    if record ~= nil and record.decimals_in_price ~= nil then
      return bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_tick_size.composite(buffer, offset, record, packet, parent)
    end
  end

  return bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Bist BorsaIstanbul GeniumInet Glimpse 2.7
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session: SoupBinTCP server signals end of session; client may now disconnect. Carries no
-- payload

bist_borsaistanbul_geniuminet_glimpse_v2_7.end_of_session = {}

-- Display: End Of Session
bist_borsaistanbul_geniuminet_glimpse_v2_7.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
bist_borsaistanbul_geniuminet_glimpse_v2_7.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

bist_borsaistanbul_geniuminet_glimpse_v2_7.server_heartbeat = {}

-- Display: Server Heartbeat
bist_borsaistanbul_geniuminet_glimpse_v2_7.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
bist_borsaistanbul_geniuminet_glimpse_v2_7.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- End Of Snapshot Message: Returns the current ITCH sequence number to be used when connecting to
-- the ITCH feed. To maintain a real-time order display, firms should begin to process real-time
-- Genium INET ITCH messages beginning with the sequence number stated in this snapshot message.
-- After transmission, the user will be logged out immediately by the system.

bist_borsaistanbul_geniuminet_glimpse_v2_7.end_of_snapshot_message = {}

-- Size: End Of Snapshot Message
bist_borsaistanbul_geniuminet_glimpse_v2_7.end_of_snapshot_message.size =
  bist_borsaistanbul_geniuminet_glimpse_v2_7.sequence_number.size

-- Display: End Of Snapshot Message
bist_borsaistanbul_geniuminet_glimpse_v2_7.end_of_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Snapshot Message
bist_borsaistanbul_geniuminet_glimpse_v2_7.end_of_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: Alpha
  index, sequence_number = bist_borsaistanbul_geniuminet_glimpse_v2_7.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Snapshot Message
bist_borsaistanbul_geniuminet_glimpse_v2_7.end_of_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.end_of_snapshot_message, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_glimpse_v2_7.end_of_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.end_of_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_glimpse_v2_7.end_of_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Attributes: Additional order attributes. Applicable types may be defined by the marketplace

bist_borsaistanbul_geniuminet_glimpse_v2_7.order_attributes = {}

-- Size: Order Attributes
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_attributes.size = 2

-- Parse: Order Attributes
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_attributes.parse = TvbRange.uint

-- Display: Order Attributes
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_attributes.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Bait Implied Order flag set?
  if bit.band(value, 0x2000) ~= 0 then
    flags[#flags + 1] = "Bait Implied Order"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Attributes
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_attributes.bits = function(range, value, packet, parent)

  -- Reserved 13: 13 Bit
  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.reserved_13, range, value)

  -- Bait Implied Order: 1 Bit
  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.bait_implied_order, range, value)

  -- Reserved 2: 2 Bit
  tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.reserved_2, range, value)
end

-- Dissect: Order Attributes
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_attributes.dissect = function(buffer, offset, packet, parent)
  local size = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_attributes.size
  local range = buffer(offset, size)
  local value = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_attributes.parse(range)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_attributes.display(range, value, packet, parent)
  local element = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.order_attributes, range, display)

  if show.structs then
    bist_borsaistanbul_geniuminet_glimpse_v2_7.order_attributes.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Add Order With Mpid Attribution: Note: not applicable for BIST markets. Would be generated for
-- attributed orders and quotations entered into the Genium INET Trading system.

bist_borsaistanbul_geniuminet_glimpse_v2_7.add_order_with_mpid_attribution = {}

-- Size: Add Order With Mpid Attribution
bist_borsaistanbul_geniuminet_glimpse_v2_7.add_order_with_mpid_attribution.size =
  bist_borsaistanbul_geniuminet_glimpse_v2_7.nanoseconds.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.order_id.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.side.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.reserved_4.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.quantity.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.price.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.order_attributes.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.lot_type.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.participant_id.size

-- Display: Add Order With Mpid Attribution
bist_borsaistanbul_geniuminet_glimpse_v2_7.add_order_with_mpid_attribution.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order With Mpid Attribution
bist_borsaistanbul_geniuminet_glimpse_v2_7.add_order_with_mpid_attribution.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric (record lookup)
  index, order_book_id, order_book_id_record = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.lookup(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = bist_borsaistanbul_geniuminet_glimpse_v2_7.side.dissect(buffer, index, packet, parent)

  -- Reserved 4: Reserved
  if show.padding then
    index, reserved_4 = bist_borsaistanbul_geniuminet_glimpse_v2_7.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + bist_borsaistanbul_geniuminet_glimpse_v2_7.reserved_4.size
  end

  -- Quantity: Numeric
  index, quantity = bist_borsaistanbul_geniuminet_glimpse_v2_7.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price.dissect(buffer, index, packet, parent)

  -- Order Attributes: Struct of 3 fields
  index, order_attributes = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_attributes.dissect(buffer, index, packet, parent)

  -- Lot Type: Numeric
  index, lot_type = bist_borsaistanbul_geniuminet_glimpse_v2_7.lot_type.dissect(buffer, index, packet, parent)

  -- Participant Id: Alpha
  index, participant_id = bist_borsaistanbul_geniuminet_glimpse_v2_7.participant_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order With Mpid Attribution
bist_borsaistanbul_geniuminet_glimpse_v2_7.add_order_with_mpid_attribution.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.add_order_with_mpid_attribution, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_glimpse_v2_7.add_order_with_mpid_attribution.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.add_order_with_mpid_attribution.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_glimpse_v2_7.add_order_with_mpid_attribution.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order No Mpid Attribution: Indicates that a new order has been accepted by the Genium INET
-- Trading system and was added to the displayable book. Generated for unattributed orders. The
-- message includes an Order ID that is unique per order book and side.

bist_borsaistanbul_geniuminet_glimpse_v2_7.add_order_no_mpid_attribution = {}

-- Size: Add Order No Mpid Attribution
bist_borsaistanbul_geniuminet_glimpse_v2_7.add_order_no_mpid_attribution.size =
  bist_borsaistanbul_geniuminet_glimpse_v2_7.nanoseconds.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.order_id.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.side.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_sequence_number.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.quantity.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.price.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.order_attributes.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.lot_type.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_time.size

-- Display: Add Order No Mpid Attribution
bist_borsaistanbul_geniuminet_glimpse_v2_7.add_order_no_mpid_attribution.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order No Mpid Attribution
bist_borsaistanbul_geniuminet_glimpse_v2_7.add_order_no_mpid_attribution.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric (record lookup)
  index, order_book_id, order_book_id_record = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.lookup(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = bist_borsaistanbul_geniuminet_glimpse_v2_7.side.dissect(buffer, index, packet, parent)

  -- Ranking Sequence Number: Numeric
  index, ranking_sequence_number = bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_sequence_number.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = bist_borsaistanbul_geniuminet_glimpse_v2_7.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price.dissect(buffer, index, packet, parent)

  -- Order Attributes: Struct of 3 fields
  index, order_attributes = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_attributes.dissect(buffer, index, packet, parent)

  -- Lot Type: Numeric
  index, lot_type = bist_borsaistanbul_geniuminet_glimpse_v2_7.lot_type.dissect(buffer, index, packet, parent)

  -- Ranking Time: Numeric
  index, ranking_time = bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order No Mpid Attribution
bist_borsaistanbul_geniuminet_glimpse_v2_7.add_order_no_mpid_attribution.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.add_order_no_mpid_attribution, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_glimpse_v2_7.add_order_no_mpid_attribution.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.add_order_no_mpid_attribution.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_glimpse_v2_7.add_order_no_mpid_attribution.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book State Message: Relays information on order book state changes.

bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_state_message = {}

-- Size: Order Book State Message
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_state_message.size =
  bist_borsaistanbul_geniuminet_glimpse_v2_7.nanoseconds.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.state_name.size

-- Display: Order Book State Message
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book State Message
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric (record lookup)
  index, order_book_id, order_book_id_record = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.lookup(buffer, index, packet, parent)

  -- State Name: Alpha
  index, state_name = bist_borsaistanbul_geniuminet_glimpse_v2_7.state_name.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book State Message
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.order_book_state_message, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Short Sell Status: Indicates the short sell rules of an order book. Sent for order books which
-- might have short sell allowing prior to the start of system. If an order book is absent from this
-- message, clients should assume that the order book has no short selling rules at the start-of-day
-- reference data messages.

bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sell_status = {}

-- Size: Short Sell Status
bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sell_status.size =
  bist_borsaistanbul_geniuminet_glimpse_v2_7.nanoseconds.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sale_restriction.size

-- Display: Short Sell Status
bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sell_status.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Short Sell Status
bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sell_status.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric (record lookup)
  index, order_book_id, order_book_id_record = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.lookup(buffer, index, packet, parent)

  -- Short Sale Restriction: Numeric
  index, short_sale_restriction = bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sale_restriction.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Short Sell Status
bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sell_status.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.short_sell_status, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sell_status.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sell_status.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sell_status.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tick Size Table Entry: Contains information on a tick size for a price range. Together, all Tick
-- Size messages with the same order book ID form a complete Tick Size Table.

bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size_table_entry = {}

-- Size: Tick Size Table Entry
bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size_table_entry.size =
  bist_borsaistanbul_geniuminet_glimpse_v2_7.nanoseconds.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.price_from.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.price_to.size

-- Display: Tick Size Table Entry
bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size_table_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tick Size Table Entry
bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size_table_entry.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric (record lookup)
  index, order_book_id, order_book_id_record = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.lookup(buffer, index, packet, parent)

  -- Tick Size: Numeric
  index, tick_size = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_tick_size.dissect(buffer, index, packet, parent)

  -- Price From: Price
  index, price_from = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price_from.dissect(buffer, index, packet, parent)

  -- Price To: Price
  index, price_to = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_price_to.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Tick Size Table Entry
bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size_table_entry.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.tick_size_table_entry, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size_table_entry.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size_table_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size_table_entry.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Combination Order Book Leg: A specialized directory message used when Combination order books are
-- traded at the marketplace. It represents both standard combinations defined by the exchange, and
-- tailor-made combinations created by members.

bist_borsaistanbul_geniuminet_glimpse_v2_7.combination_order_book_leg = {}

-- Size: Combination Order Book Leg
bist_borsaistanbul_geniuminet_glimpse_v2_7.combination_order_book_leg.size =
  bist_borsaistanbul_geniuminet_glimpse_v2_7.nanoseconds.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.combination_order_book_id.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_order_book_id.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_side.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_ratio.size

-- Display: Combination Order Book Leg
bist_borsaistanbul_geniuminet_glimpse_v2_7.combination_order_book_leg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Combination Order Book Leg
bist_borsaistanbul_geniuminet_glimpse_v2_7.combination_order_book_leg.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp.dissect(buffer, index, packet, parent)

  -- Combination Order Book Id: Numeric
  index, combination_order_book_id = bist_borsaistanbul_geniuminet_glimpse_v2_7.combination_order_book_id.dissect(buffer, index, packet, parent)

  -- Leg Order Book Id: Numeric
  index, leg_order_book_id = bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_order_book_id.dissect(buffer, index, packet, parent)

  -- Leg Side: Alpha
  index, leg_side = bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Ratio: Numeric
  index, leg_ratio = bist_borsaistanbul_geniuminet_glimpse_v2_7.leg_ratio.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Combination Order Book Leg
bist_borsaistanbul_geniuminet_glimpse_v2_7.combination_order_book_leg.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.combination_order_book_leg, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_glimpse_v2_7.combination_order_book_leg.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.combination_order_book_leg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_glimpse_v2_7.combination_order_book_leg.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book Directory: Order book directory messages are disseminated for all active securities,
-- including halted securities, in the Genium INET Trading system.

bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_directory = {}

-- Size: Order Book Directory
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_directory.size =
  bist_borsaistanbul_geniuminet_glimpse_v2_7.nanoseconds.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.symbol.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.long_name.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.isin.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.financial_product.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.trading_currency.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_price.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_nominal_value.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.odd_lot_size.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.round_lot_size.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.block_lot_size.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.nominal_value.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.number_of_legs.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.underlying_order_book_id.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.strike_price.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.expiration_date.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_strike_price.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.put_or_call.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_type.size

-- Display: Order Book Directory
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_directory.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Directory
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_directory.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = bist_borsaistanbul_geniuminet_glimpse_v2_7.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alpha
  index, symbol = bist_borsaistanbul_geniuminet_glimpse_v2_7.symbol.dissect(buffer, index, packet, parent)

  -- Long Name: Alpha
  index, long_name = bist_borsaistanbul_geniuminet_glimpse_v2_7.long_name.dissect(buffer, index, packet, parent)

  -- Isin: Alpha
  index, isin = bist_borsaistanbul_geniuminet_glimpse_v2_7.isin.dissect(buffer, index, packet, parent)

  -- Financial Product: Numeric
  index, financial_product = bist_borsaistanbul_geniuminet_glimpse_v2_7.financial_product.dissect(buffer, index, packet, parent)

  -- Trading Currency: Alpha
  index, trading_currency = bist_borsaistanbul_geniuminet_glimpse_v2_7.trading_currency.dissect(buffer, index, packet, parent)

  -- Decimals In Price: Numeric
  index, decimals_in_price = bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_price.dissect(buffer, index, packet, parent)

  -- Decimals In Nominal Value: Numeric
  index, decimals_in_nominal_value = bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_nominal_value.dissect(buffer, index, packet, parent)

  -- Odd Lot Size: Numeric
  index, odd_lot_size = bist_borsaistanbul_geniuminet_glimpse_v2_7.odd_lot_size.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Numeric
  index, round_lot_size = bist_borsaistanbul_geniuminet_glimpse_v2_7.round_lot_size.dissect(buffer, index, packet, parent)

  -- Block Lot Size: Numeric
  index, block_lot_size = bist_borsaistanbul_geniuminet_glimpse_v2_7.block_lot_size.dissect(buffer, index, packet, parent)

  -- Nominal Value: Numeric
  index, nominal_value = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_nominal_value.dissect(buffer, index, packet, parent)

  -- Number Of Legs: Numeric
  index, number_of_legs = bist_borsaistanbul_geniuminet_glimpse_v2_7.number_of_legs.dissect(buffer, index, packet, parent)

  -- Underlying Order Book Id: Numeric
  index, underlying_order_book_id = bist_borsaistanbul_geniuminet_glimpse_v2_7.underlying_order_book_id.dissect(buffer, index, packet, parent)

  -- Strike Price: Price
  index, strike_price = bist_borsaistanbul_geniuminet_glimpse_v2_7.scaled_strike_price.dissect(buffer, index, packet, parent)

  -- Expiration Date: Numeric
  index, expiration_date = bist_borsaistanbul_geniuminet_glimpse_v2_7.expiration_date.dissect(buffer, index, packet, parent)

  -- Decimals In Strike Price: Numeric
  index, decimals_in_strike_price = bist_borsaistanbul_geniuminet_glimpse_v2_7.decimals_in_strike_price.dissect(buffer, index, packet, parent)

  -- Put Or Call: Numeric
  index, put_or_call = bist_borsaistanbul_geniuminet_glimpse_v2_7.put_or_call.dissect(buffer, index, packet, parent)

  -- Ranking Type: Numeric
  index, ranking_type = bist_borsaistanbul_geniuminet_glimpse_v2_7.ranking_type.dissect(buffer, index, packet, parent)

  -- Cache Order Book Directory record by order_book_id
  if show.records and not packet.visited then
    bist_borsaistanbul_geniuminet_glimpse_v2_7.conversation.current.order_book_directory[order_book_id] = {
      record_frame = packet.number,
      record_previous = bist_borsaistanbul_geniuminet_glimpse_v2_7.conversation.current.order_book_directory[order_book_id],
      order_book_id = order_book_id,
      decimals_in_price = decimals_in_price,
    }
  end

  return index
end

-- Dissect: Order Book Directory
bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_directory.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.order_book_directory, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_directory.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_directory.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_directory.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Seconds Message: Sent every second for which at least one message is being generated. Contains
-- the number of seconds since the start of 1970-01-01 00:00:00 UTC, also called Unix Time.

bist_borsaistanbul_geniuminet_glimpse_v2_7.seconds_message = {}

-- Size: Seconds Message
bist_borsaistanbul_geniuminet_glimpse_v2_7.seconds_message.size =
  bist_borsaistanbul_geniuminet_glimpse_v2_7.second.size

-- Display: Seconds Message
bist_borsaistanbul_geniuminet_glimpse_v2_7.seconds_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Seconds Message
bist_borsaistanbul_geniuminet_glimpse_v2_7.seconds_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Second: Numeric
  index, second = bist_borsaistanbul_geniuminet_glimpse_v2_7.second.dissect(buffer, index, packet, parent)

  -- Store Second Value
  bist_borsaistanbul_geniuminet_glimpse_v2_7.second.current = second

  if not packet.visited then
    bist_borsaistanbul_geniuminet_glimpse_v2_7.conversation.current.second.last = second
  end

  return index
end

-- Dissect: Seconds Message
bist_borsaistanbul_geniuminet_glimpse_v2_7.seconds_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.seconds_message, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_glimpse_v2_7.seconds_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.seconds_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_glimpse_v2_7.seconds_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_message = {}

-- Dispatch: Sequenced Message
bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_message.dispatch = {
  ["T"] = bist_borsaistanbul_geniuminet_glimpse_v2_7.seconds_message.dissect,
  ["R"] = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_directory.dissect,
  ["M"] = bist_borsaistanbul_geniuminet_glimpse_v2_7.combination_order_book_leg.dissect,
  ["L"] = bist_borsaistanbul_geniuminet_glimpse_v2_7.tick_size_table_entry.dissect,
  ["V"] = bist_borsaistanbul_geniuminet_glimpse_v2_7.short_sell_status.dissect,
  ["O"] = bist_borsaistanbul_geniuminet_glimpse_v2_7.order_book_state_message.dissect,
  ["A"] = bist_borsaistanbul_geniuminet_glimpse_v2_7.add_order_no_mpid_attribution.dissect,
  ["F"] = bist_borsaistanbul_geniuminet_glimpse_v2_7.add_order_with_mpid_attribution.dissect,
  ["G"] = bist_borsaistanbul_geniuminet_glimpse_v2_7.end_of_snapshot_message.dissect,
}

-- Dissect: Sequenced Message
bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = bist_borsaistanbul_geniuminet_glimpse_v2_7.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(bist_borsaistanbul_geniuminet_glimpse_v2_7.accepted_sequence_number.current)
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
          local sequence = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if bist_borsaistanbul_geniuminet_glimpse_v2_7.stream_frame ~= packet.number or bist_borsaistanbul_geniuminet_glimpse_v2_7.stream_occurrence >= #memo then
          bist_borsaistanbul_geniuminet_glimpse_v2_7.stream_frame = packet.number
          bist_borsaistanbul_geniuminet_glimpse_v2_7.stream_occurrence = 0
        end
        bist_borsaistanbul_geniuminet_glimpse_v2_7.stream_occurrence = bist_borsaistanbul_geniuminet_glimpse_v2_7.stream_occurrence + 1
        local value = memo[bist_borsaistanbul_geniuminet_glimpse_v2_7.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 9 values
  index, sequenced_message_type = bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 9 branches
  index = bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.sequenced_data_packet, buffer(offset, 0))
    local current = bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

bist_borsaistanbul_geniuminet_glimpse_v2_7.login_rejected_packet = {}

-- Size: Login Rejected Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.login_rejected_packet.size =
  bist_borsaistanbul_geniuminet_glimpse_v2_7.reject_reason_code.size

-- Display: Login Rejected Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = bist_borsaistanbul_geniuminet_glimpse_v2_7.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.login_rejected_packet, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_glimpse_v2_7.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_glimpse_v2_7.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

bist_borsaistanbul_geniuminet_glimpse_v2_7.login_accepted_packet = {}

-- Size: Login Accepted Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.login_accepted_packet.size =
  bist_borsaistanbul_geniuminet_glimpse_v2_7.accepted_session.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.accepted_sequence_number.size

-- Display: Login Accepted Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = bist_borsaistanbul_geniuminet_glimpse_v2_7.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = bist_borsaistanbul_geniuminet_glimpse_v2_7.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  bist_borsaistanbul_geniuminet_glimpse_v2_7.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    bist_borsaistanbul_geniuminet_glimpse_v2_7.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.login_accepted_packet, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_glimpse_v2_7.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_glimpse_v2_7.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

bist_borsaistanbul_geniuminet_glimpse_v2_7.debug_packet = {}

-- Calculate size of: Debug Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = bist_borsaistanbul_geniuminet_glimpse_v2_7.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.debug_packet, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_glimpse_v2_7.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_glimpse_v2_7.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

bist_borsaistanbul_geniuminet_glimpse_v2_7.server_payload = {}

-- Dispatch: Server Payload
bist_borsaistanbul_geniuminet_glimpse_v2_7.server_payload.dispatch = {
  ["+"] = bist_borsaistanbul_geniuminet_glimpse_v2_7.debug_packet.dissect,
  ["A"] = bist_borsaistanbul_geniuminet_glimpse_v2_7.login_accepted_packet.dissect,
  ["J"] = bist_borsaistanbul_geniuminet_glimpse_v2_7.login_rejected_packet.dissect,
  ["S"] = bist_borsaistanbul_geniuminet_glimpse_v2_7.sequenced_data_packet.dissect,
  ["H"] = bist_borsaistanbul_geniuminet_glimpse_v2_7.server_heartbeat.dissect,
  ["Z"] = bist_borsaistanbul_geniuminet_glimpse_v2_7.end_of_session.dissect,
}

-- Dissect: Server Payload
bist_borsaistanbul_geniuminet_glimpse_v2_7.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = bist_borsaistanbul_geniuminet_glimpse_v2_7.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: Packet header of a packet sent by the server

bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_header = {}

-- Size: Server Packet Header
bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_header.size =
  bist_borsaistanbul_geniuminet_glimpse_v2_7.packet_length.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_type.size

-- Display: Server Packet Header
bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = bist_borsaistanbul_geniuminet_glimpse_v2_7.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.server_packet_header, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

bist_borsaistanbul_geniuminet_glimpse_v2_7.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = bist_borsaistanbul_geniuminet_glimpse_v2_7.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(bist_borsaistanbul_geniuminet_glimpse_v2_7.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(bist_borsaistanbul_geniuminet_glimpse_v2_7.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_header.size then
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

bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet = {}

-- Verify required size of Tcp packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet.requiredsize = function(buffer)
  return buffer:len() >= bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet_header.size
end

-- Dissect Server Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = bist_borsaistanbul_geniuminet_glimpse_v2_7.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
    data.second.frames[packet.number] = data.second.last
  end
  bist_borsaistanbul_geniuminet_glimpse_v2_7.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  bist_borsaistanbul_geniuminet_glimpse_v2_7.second.current = data.second.frames[packet.number]
  bist_borsaistanbul_geniuminet_glimpse_v2_7.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = bist_borsaistanbul_geniuminet_glimpse_v2_7.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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
-- Logout Request: SoupBinTCP client requests session logout; server completes any in-flight
-- messages then closes. Carries no payload

bist_borsaistanbul_geniuminet_glimpse_v2_7.logout_request = {}

-- Display: Logout Request
bist_borsaistanbul_geniuminet_glimpse_v2_7.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
bist_borsaistanbul_geniuminet_glimpse_v2_7.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

bist_borsaistanbul_geniuminet_glimpse_v2_7.client_heartbeat = {}

-- Display: Client Heartbeat
bist_borsaistanbul_geniuminet_glimpse_v2_7.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
bist_borsaistanbul_geniuminet_glimpse_v2_7.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String
  index, unsequenced_message_type = bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Unsequenced Message
  local size_of_unsequenced_message = packet_length - 2

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_message.dissect(buffer, index, packet, parent, size_of_unsequenced_message)

  return index
end

-- Dissect: Unsequenced Data Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

bist_borsaistanbul_geniuminet_glimpse_v2_7.login_request_packet = {}

-- Size: Login Request Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.login_request_packet.size =
  bist_borsaistanbul_geniuminet_glimpse_v2_7.username.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.password.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.requested_session.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.requested_sequence_number.size

-- Display: Login Request Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = bist_borsaistanbul_geniuminet_glimpse_v2_7.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = bist_borsaistanbul_geniuminet_glimpse_v2_7.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = bist_borsaistanbul_geniuminet_glimpse_v2_7.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = bist_borsaistanbul_geniuminet_glimpse_v2_7.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.login_request_packet, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_glimpse_v2_7.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_glimpse_v2_7.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

bist_borsaistanbul_geniuminet_glimpse_v2_7.client_payload = {}

-- Dispatch: Client Payload
bist_borsaistanbul_geniuminet_glimpse_v2_7.client_payload.dispatch = {
  ["+"] = bist_borsaistanbul_geniuminet_glimpse_v2_7.debug_packet.dissect,
  ["L"] = bist_borsaistanbul_geniuminet_glimpse_v2_7.login_request_packet.dissect,
  ["U"] = bist_borsaistanbul_geniuminet_glimpse_v2_7.unsequenced_data_packet.dissect,
  ["R"] = bist_borsaistanbul_geniuminet_glimpse_v2_7.client_heartbeat.dissect,
  ["O"] = bist_borsaistanbul_geniuminet_glimpse_v2_7.logout_request.dissect,
}

-- Dissect: Client Payload
bist_borsaistanbul_geniuminet_glimpse_v2_7.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = bist_borsaistanbul_geniuminet_glimpse_v2_7.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: Packet header of a packet sent by the client

bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_header = {}

-- Size: Client Packet Header
bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_header.size =
  bist_borsaistanbul_geniuminet_glimpse_v2_7.packet_length.size + 
  bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_type.size

-- Display: Client Packet Header
bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = bist_borsaistanbul_geniuminet_glimpse_v2_7.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.client_packet_header, buffer(offset, 0))
    local index = bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

bist_borsaistanbul_geniuminet_glimpse_v2_7.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = bist_borsaistanbul_geniuminet_glimpse_v2_7.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(bist_borsaistanbul_geniuminet_glimpse_v2_7.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = bist_borsaistanbul_geniuminet_glimpse_v2_7.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(bist_borsaistanbul_geniuminet_glimpse_v2_7.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_header.size then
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

bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet = {}

-- Verify required size of Tcp packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet.requiredsize = function(buffer)
  return buffer:len() >= bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet_header.size
end

-- Dissect Client Packet
bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = bist_borsaistanbul_geniuminet_glimpse_v2_7.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.init()
  bist_borsaistanbul_geniuminet_glimpse_v2_7.accepted_sequence_number.current = nil
  bist_borsaistanbul_geniuminet_glimpse_v2_7.second.current = nil
  bist_borsaistanbul_geniuminet_glimpse_v2_7.conversation.current = nil
  bist_borsaistanbul_geniuminet_glimpse_v2_7.conversation.flows = {}
end

-- Connection roles for Bist BorsaIstanbul GeniumInet Glimpse 2.7: Client is the initiator, Server is the acceptor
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
bist_borsaistanbul_geniuminet_glimpse_v2_7.role = function(packet, buffer)
  if omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.acceptor_port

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

    -- A first frame only the acceptor's messages match: the acceptor spoke first
    if buffer ~= nil and not bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet.fingerprint(buffer) and bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.prefs.swap_sides then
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
bist_borsaistanbul_geniuminet_glimpse_v2_7.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Bist BorsaIstanbul GeniumInet Glimpse 2.7
function omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.name

  local role = bist_borsaistanbul_geniuminet_glimpse_v2_7.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7, buffer(), omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.description, "("..buffer:len().." Bytes)")
    return bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_bist_borsaistanbul_geniuminet_glimpse_v2_7, buffer(), omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.description, "("..buffer:len().." Bytes)")
  return bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet.fingerprint = function(buffer)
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

  -- Client Heartbeat
  if client_packet_type == "R" then
    return true
  end

  -- Logout Request
  if client_packet_type == "O" then
    return true
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet.fingerprint = function(buffer)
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

  -- Server Heartbeat
  if server_packet_type == "H" then
    return true
  end

  -- End Of Session
  if server_packet_type == "Z" then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Bist BorsaIstanbul GeniumInet Glimpse 2.7 (Tcp)
local function omi_bist_borsaistanbul_geniuminet_glimpse_v2_7_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not bist_borsaistanbul_geniuminet_glimpse_v2_7.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7
  omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Bist BorsaIstanbul GeniumInet Glimpse 2.7 (Tcp)
local function omi_bist_borsaistanbul_geniuminet_glimpse_v2_7_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not bist_borsaistanbul_geniuminet_glimpse_v2_7.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7
  omi_bist_borsaistanbul_geniuminet_glimpse_v2_7.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Bist BorsaIstanbul GeniumInet Glimpse 2.7 (Tcp): apply the heuristic of the sender's connection role
local function omi_bist_borsaistanbul_geniuminet_glimpse_v2_7_tcp_heuristic(buffer, packet, parent)
  local role = bist_borsaistanbul_geniuminet_glimpse_v2_7.role(packet)
  local initiator = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7_tcp_initiator_heuristic
  local acceptor = omi_bist_borsaistanbul_geniuminet_glimpse_v2_7_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  bist_borsaistanbul_geniuminet_glimpse_v2_7.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  bist_borsaistanbul_geniuminet_glimpse_v2_7.swap(packet)

  return false
end

-- Register Heuristics for Bist BorsaIstanbul GeniumInet Glimpse 2.7
omi_bist_borsaistanbul_geniuminet_glimpse_v2_7:register_heuristic("tcp", omi_bist_borsaistanbul_geniuminet_glimpse_v2_7_tcp_heuristic)

-- Register Bist BorsaIstanbul GeniumInet Glimpse 2.7 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_bist_borsaistanbul_geniuminet_glimpse_v2_7)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Borsa İstanbul A.Ş.
--   Version: 2.7
--   Date: Friday, January 17, 2025
--   Specification: bistech-glimpse-protocol-specification.pdf
--   Specification: soupbintcp-protocol-specification.pdf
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
