-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Jnx JnxEquities Pts Itch 1.7 Protocol
local omi_jnx_jnxequities_pts_itch_v1_7 = Proto("Omi.Jnx.JnxEquities.Pts.Itch.v1.7", "Jnx JnxEquities Pts Itch 1.7")

-- Protocol table
local jnx_jnxequities_pts_itch_v1_7 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Jnx JnxEquities Pts Itch 1.7 Fields
omi_jnx_jnxequities_pts_itch_v1_7.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "jnx.jnxequities.pts.itch.v1.7.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.accepted_session = ProtoField.new("Accepted Session", "jnx.jnxequities.pts.itch.v1.7.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.attribution = ProtoField.new("Attribution", "jnx.jnxequities.pts.itch.v1.7.attribution", ftypes.STRING, nil, nil, nil, "Reserved; always blank.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.buy_sell_indicator = ProtoField.new("Buy Sell Indicator", "jnx.jnxequities.pts.itch.v1.7.buysellindicator", ftypes.STRING, nil, nil, nil, "Side of the order.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.client_packet_type = ProtoField.new("Packet Type", "jnx.jnxequities.pts.itch.v1.7.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_jnx_jnxequities_pts_itch_v1_7.fields.debug_text = ProtoField.new("Debug Text", "jnx.jnxequities.pts.itch.v1.7.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_jnx_jnxequities_pts_itch_v1_7.fields.executed_quantity = ProtoField.new("Executed Quantity", "jnx.jnxequities.pts.itch.v1.7.executedquantity", ftypes.UINT32, nil, nil, nil, "Number of shares executed.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.group = ProtoField.new("Group", "jnx.jnxequities.pts.itch.v1.7.group", ftypes.STRING, nil, nil, nil, "Orderbook group identifier.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.lower_price_limit = ProtoField.new("Lower Price Limit", "jnx.jnxequities.pts.itch.v1.7.lowerpricelimit", ftypes.DOUBLE, nil, nil, nil, "Minimum tradable price.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.match_number = ProtoField.new("Match Number", "jnx.jnxequities.pts.itch.v1.7.matchnumber", ftypes.UINT64, nil, nil, nil, "Reference number of the match.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.message_count = ProtoField.new("Message Count", "jnx.jnxequities.pts.itch.v1.7.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_jnx_jnxequities_pts_itch_v1_7.fields.message_length = ProtoField.new("Message Length", "jnx.jnxequities.pts.itch.v1.7.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_jnx_jnxequities_pts_itch_v1_7.fields.message_type = ProtoField.new("Message Type", "jnx.jnxequities.pts.itch.v1.7.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_jnx_jnxequities_pts_itch_v1_7.fields.nanoseconds = ProtoField.new("Nanoseconds", "jnx.jnxequities.pts.itch.v1.7.nanoseconds", ftypes.UINT32, nil, nil, nil, "Number of nanoseconds since last Timestamp Seconds Message.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.new_order_number = ProtoField.new("New Order Number", "jnx.jnxequities.pts.itch.v1.7.newordernumber", ftypes.UINT64, nil, nil, nil, "Reference number of the replaced order.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.order_number = ProtoField.new("Order Number", "jnx.jnxequities.pts.itch.v1.7.ordernumber", ftypes.UINT64, nil, nil, nil, "Reference number of the accepted order; zero indicates a reference price message.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.order_type = ProtoField.new("Order Type", "jnx.jnxequities.pts.itch.v1.7.ordertype", ftypes.STRING, nil, nil, nil, "Type of the order.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.orderbook_code = ProtoField.new("Orderbook Code", "jnx.jnxequities.pts.itch.v1.7.orderbookcode", ftypes.STRING, nil, nil, nil, "International Securities Identification Number (ISIN).")
omi_jnx_jnxequities_pts_itch_v1_7.fields.orderbook_id = ProtoField.new("Orderbook Id", "jnx.jnxequities.pts.itch.v1.7.orderbookid", ftypes.UINT32, nil, nil, nil, "4 digit Quick code.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.original_order_number = ProtoField.new("Original Order Number", "jnx.jnxequities.pts.itch.v1.7.originalordernumber", ftypes.UINT64, nil, nil, nil, "Reference number of the original order.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.packet_length = ProtoField.new("Packet Length", "jnx.jnxequities.pts.itch.v1.7.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_jnx_jnxequities_pts_itch_v1_7.fields.password = ProtoField.new("Password", "jnx.jnxequities.pts.itch.v1.7.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_jnx_jnxequities_pts_itch_v1_7.fields.price = ProtoField.new("Price", "jnx.jnxequities.pts.itch.v1.7.price", ftypes.DOUBLE, nil, nil, nil, "Price of the order; for a reference price message, a value of 214,748,364.7 (7FFFFFFF hex) denotes no reference price available.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.price_decimals = ProtoField.new("Price Decimals", "jnx.jnxequities.pts.itch.v1.7.pricedecimals", ftypes.UINT32, nil, nil, nil, "Number of decimal places in price fields; value is 1.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.price_start = ProtoField.new("Price Start", "jnx.jnxequities.pts.itch.v1.7.pricestart", ftypes.DOUBLE, nil, nil, nil, "Start of price range for this price tick size.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.price_tick_size = ProtoField.new("Price Tick Size", "jnx.jnxequities.pts.itch.v1.7.priceticksize", ftypes.DOUBLE, nil, nil, nil, "Price tick size.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.price_tick_size_table_id = ProtoField.new("Price Tick Size Table Id", "jnx.jnxequities.pts.itch.v1.7.priceticksizetableid", ftypes.UINT32, nil, nil, nil, "Price tick size table identifier.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.quantity = ProtoField.new("Quantity", "jnx.jnxequities.pts.itch.v1.7.quantity", ftypes.UINT32, nil, nil, nil, "Total number of shares added to the book.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "jnx.jnxequities.pts.itch.v1.7.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_jnx_jnxequities_pts_itch_v1_7.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "jnx.jnxequities.pts.itch.v1.7.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.requested_session = ProtoField.new("Requested Session", "jnx.jnxequities.pts.itch.v1.7.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.round_lot_size = ProtoField.new("Round Lot Size", "jnx.jnxequities.pts.itch.v1.7.roundlotsize", ftypes.UINT32, nil, nil, nil, "Number of shares that represent a round lot.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.seconds = ProtoField.new("Seconds", "jnx.jnxequities.pts.itch.v1.7.seconds", ftypes.UINT32, nil, nil, nil, "Number of seconds since midnight of the day that the trading session started.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.sequence_number = ProtoField.new("Sequence Number", "jnx.jnxequities.pts.itch.v1.7.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_jnx_jnxequities_pts_itch_v1_7.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "jnx.jnxequities.pts.itch.v1.7.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_jnx_jnxequities_pts_itch_v1_7.fields.server_packet_type = ProtoField.new("Packet Type", "jnx.jnxequities.pts.itch.v1.7.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_jnx_jnxequities_pts_itch_v1_7.fields.session = ProtoField.new("Session", "jnx.jnxequities.pts.itch.v1.7.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_jnx_jnxequities_pts_itch_v1_7.fields.short_selling_state = ProtoField.new("Short Selling State", "jnx.jnxequities.pts.itch.v1.7.shortsellingstate", ftypes.STRING, nil, nil, nil, "Current short selling price restriction state; values: 0 = No price restriction, 1 = Price restriction in effect.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.system_event = ProtoField.new("System Event", "jnx.jnxequities.pts.itch.v1.7.systemevent", ftypes.STRING, nil, nil, nil, "Refer to the System Events table below.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.trading_state = ProtoField.new("Trading State", "jnx.jnxequities.pts.itch.v1.7.tradingstate", ftypes.STRING, nil, nil, nil, "Current trading state.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "jnx.jnxequities.pts.itch.v1.7.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "The unsequenced (client to server) message carried by the packet, opaque bytes unless an application source dispatches it")
omi_jnx_jnxequities_pts_itch_v1_7.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "jnx.jnxequities.pts.itch.v1.7.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_jnx_jnxequities_pts_itch_v1_7.fields.upper_price_limit = ProtoField.new("Upper Price Limit", "jnx.jnxequities.pts.itch.v1.7.upperpricelimit", ftypes.DOUBLE, nil, nil, nil, "Maximum tradable price.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.username = ProtoField.new("Username", "jnx.jnxequities.pts.itch.v1.7.username", ftypes.STRING, nil, nil, nil, "Session username")

-- Jnx JnxEquities Pts Itch 1.7 Framing
omi_jnx_jnxequities_pts_itch_v1_7.fields.client_packet = ProtoField.new("Tcp Packet", "jnx.jnxequities.pts.itch.v1.7.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_jnx_jnxequities_pts_itch_v1_7.fields.client_packet_header = ProtoField.new("Tcp Packet Header", "jnx.jnxequities.pts.itch.v1.7.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_jnx_jnxequities_pts_itch_v1_7.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "jnx.jnxequities.pts.itch.v1.7.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_jnx_jnxequities_pts_itch_v1_7.fields.message = ProtoField.new("Message", "jnx.jnxequities.pts.itch.v1.7.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_jnx_jnxequities_pts_itch_v1_7.fields.message_header = ProtoField.new("Message Header", "jnx.jnxequities.pts.itch.v1.7.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_jnx_jnxequities_pts_itch_v1_7.fields.packet = ProtoField.new("Packet", "jnx.jnxequities.pts.itch.v1.7.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_jnx_jnxequities_pts_itch_v1_7.fields.packet_header = ProtoField.new("Packet Header", "jnx.jnxequities.pts.itch.v1.7.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")
omi_jnx_jnxequities_pts_itch_v1_7.fields.server_packet = ProtoField.new("Tcp Packet", "jnx.jnxequities.pts.itch.v1.7.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_jnx_jnxequities_pts_itch_v1_7.fields.server_packet_header = ProtoField.new("Tcp Packet Header", "jnx.jnxequities.pts.itch.v1.7.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_jnx_jnxequities_pts_itch_v1_7.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "jnx.jnxequities.pts.itch.v1.7.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Jnx JnxEquities Pts 1.7 Session Messages
omi_jnx_jnxequities_pts_itch_v1_7.fields.client_heartbeat_packet = ProtoField.new("Client Heartbeat Packet", "jnx.jnxequities.pts.itch.v1.7.clientheartbeatpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_jnx_jnxequities_pts_itch_v1_7.fields.debug_packet = ProtoField.new("Debug Packet", "jnx.jnxequities.pts.itch.v1.7.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_jnx_jnxequities_pts_itch_v1_7.fields.end_of_session = ProtoField.new("End Of Session", "jnx.jnxequities.pts.itch.v1.7.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_jnx_jnxequities_pts_itch_v1_7.fields.end_of_session_packet = ProtoField.new("End Of Session Packet", "jnx.jnxequities.pts.itch.v1.7.endofsessionpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_jnx_jnxequities_pts_itch_v1_7.fields.heartbeat = ProtoField.new("Heartbeat", "jnx.jnxequities.pts.itch.v1.7.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")
omi_jnx_jnxequities_pts_itch_v1_7.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "jnx.jnxequities.pts.itch.v1.7.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_jnx_jnxequities_pts_itch_v1_7.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "jnx.jnxequities.pts.itch.v1.7.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_jnx_jnxequities_pts_itch_v1_7.fields.login_request_packet = ProtoField.new("Login Request Packet", "jnx.jnxequities.pts.itch.v1.7.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_jnx_jnxequities_pts_itch_v1_7.fields.logout_request_packet = ProtoField.new("Logout Request Packet", "jnx.jnxequities.pts.itch.v1.7.logoutrequestpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_jnx_jnxequities_pts_itch_v1_7.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "jnx.jnxequities.pts.itch.v1.7.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_jnx_jnxequities_pts_itch_v1_7.fields.server_heartbeat_packet = ProtoField.new("Server Heartbeat Packet", "jnx.jnxequities.pts.itch.v1.7.serverheartbeatpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_jnx_jnxequities_pts_itch_v1_7.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "jnx.jnxequities.pts.itch.v1.7.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Jnx JnxEquities Pts 1.7 Application Messages
omi_jnx_jnxequities_pts_itch_v1_7.fields.order_added_with_attributes_message = ProtoField.new("Order Added With Attributes Message", "jnx.jnxequities.pts.itch.v1.7.orderaddedwithattributesmessage", ftypes.STRING, nil, nil, nil, "Order Added with Attributes Message will be generated for orders with market specific attributes accepted by the system.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.order_added_without_attributes_message = ProtoField.new("Order Added Without Attributes Message", "jnx.jnxequities.pts.itch.v1.7.orderaddedwithoutattributesmessage", ftypes.STRING, nil, nil, nil, "Order Added Message will be generated for normal orders accepted by the system.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.order_deleted_message = ProtoField.new("Order Deleted Message", "jnx.jnxequities.pts.itch.v1.7.orderdeletedmessage", ftypes.STRING, nil, nil, nil, "Order Deleted Message is sent whenever an order in the book has been canceled.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.order_executed_message = ProtoField.new("Order Executed Message", "jnx.jnxequities.pts.itch.v1.7.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "Order Executed Message is sent whenever an order in the book is executed in whole or part.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.order_replaced_message = ProtoField.new("Order Replaced Message", "jnx.jnxequities.pts.itch.v1.7.orderreplacedmessage", ftypes.STRING, nil, nil, nil, "Order Replaced Message is sent whenever an order in the book has been replaced.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.orderbook_directory_message = ProtoField.new("Orderbook Directory Message", "jnx.jnxequities.pts.itch.v1.7.orderbookdirectorymessage", ftypes.STRING, nil, nil, nil, "Orderbook Directory Messages provide information about orderbooks available in the Japannext PTS execution system.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.price_tick_size_message = ProtoField.new("Price Tick Size Message", "jnx.jnxequities.pts.itch.v1.7.priceticksizemessage", ftypes.STRING, nil, nil, nil, "Price Tick Size Messages define a set of price tick size tables.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.seconds_message = ProtoField.new("Seconds Message", "jnx.jnxequities.pts.itch.v1.7.secondsmessage", ftypes.STRING, nil, nil, nil, "Reflects the number of seconds past midnight that the Timestamp message was generated.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.short_selling_price_restriction_state_message = ProtoField.new("Short Selling Price Restriction State Message", "jnx.jnxequities.pts.itch.v1.7.shortsellingpricerestrictionstatemessage", ftypes.STRING, nil, nil, nil, "Short Selling Price Restriction State Message indicates the current short selling price restriction state of an orderbook.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.system_event_message = ProtoField.new("System Event Message", "jnx.jnxequities.pts.itch.v1.7.systemeventmessage", ftypes.STRING, nil, nil, nil, "System Event Messages signal data feed, system and market events.")
omi_jnx_jnxequities_pts_itch_v1_7.fields.trading_state_message = ProtoField.new("Trading State Message", "jnx.jnxequities.pts.itch.v1.7.tradingstatemessage", ftypes.STRING, nil, nil, nil, "Trading State Message indicates the current trading state of an orderbook.")

-- Jnx JnxEquities Pts Itch 1.7 Generated Fields
omi_jnx_jnxequities_pts_itch_v1_7.fields.message_index = ProtoField.new("Message Index", "jnx.jnxequities.pts.itch.v1.7.messageindex", ftypes.UINT16)
omi_jnx_jnxequities_pts_itch_v1_7.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "jnx.jnxequities.pts.itch.v1.7.messagesequencenumber", ftypes.UINT64)
omi_jnx_jnxequities_pts_itch_v1_7.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "jnx.jnxequities.pts.itch.v1.7.sequenceddatapacketsequencenumber", ftypes.UINT64)
omi_jnx_jnxequities_pts_itch_v1_7.fields.timestamp = ProtoField.new("Timestamp", "jnx.jnxequities.pts.itch.v1.7.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_jnx_jnxequities_pts_itch_v1_7.experts.not_a_number = ProtoExpert.new("jnx.jnxequities.pts.itch.v1.7.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_jnx_jnxequities_pts_itch_v1_7.experts.undecoded = ProtoExpert.new("jnx.jnxequities.pts.itch.v1.7.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_jnx_jnxequities_pts_itch_v1_7.experts.trailing_bytes = ProtoExpert.new("jnx.jnxequities.pts.itch.v1.7.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_jnx_jnxequities_pts_itch_v1_7.experts.packet_length_too_small = ProtoExpert.new("jnx.jnxequities.pts.itch.v1.7.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Jnx JnxEquities Pts Itch 1.7 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
jnx_jnxequities_pts_itch_v1_7.timestamp_format = 3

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

-- Jnx JnxEquities Pts Itch 1.7 Element Dissection Options
show.structs = true
show.headers = true
show.session_messages = true
show.application_messages = true
show.indexes = true
show.sequences = true

-- Register Jnx JnxEquities Pts Itch 1.7 Show Options
omi_jnx_jnxequities_pts_itch_v1_7.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_jnx_jnxequities_pts_itch_v1_7.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_jnx_jnxequities_pts_itch_v1_7.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_jnx_jnxequities_pts_itch_v1_7.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_jnx_jnxequities_pts_itch_v1_7.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_jnx_jnxequities_pts_itch_v1_7.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_jnx_jnxequities_pts_itch_v1_7.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_jnx_jnxequities_pts_itch_v1_7.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_jnx_jnxequities_pts_itch_v1_7.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_jnx_jnxequities_pts_itch_v1_7.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_jnx_jnxequities_pts_itch_v1_7.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_jnx_jnxequities_pts_itch_v1_7.prefs.show_application_messages then
    show.application_messages = omi_jnx_jnxequities_pts_itch_v1_7.prefs.show_application_messages
  end
  if show.headers ~= omi_jnx_jnxequities_pts_itch_v1_7.prefs.show_headers then
    show.headers = omi_jnx_jnxequities_pts_itch_v1_7.prefs.show_headers
  end
  if show.session_messages ~= omi_jnx_jnxequities_pts_itch_v1_7.prefs.show_session_messages then
    show.session_messages = omi_jnx_jnxequities_pts_itch_v1_7.prefs.show_session_messages
  end
  if show.structs ~= omi_jnx_jnxequities_pts_itch_v1_7.prefs.show_structs then
    show.structs = omi_jnx_jnxequities_pts_itch_v1_7.prefs.show_structs
  end
  if show.indexes ~= omi_jnx_jnxequities_pts_itch_v1_7.prefs.show_indexes then
    show.indexes = omi_jnx_jnxequities_pts_itch_v1_7.prefs.show_indexes
  end
  if show.sequences ~= omi_jnx_jnxequities_pts_itch_v1_7.prefs.show_sequences then
    show.sequences = omi_jnx_jnxequities_pts_itch_v1_7.prefs.show_sequences
  end
  if jnx_jnxequities_pts_itch_v1_7.timestamp_format ~= omi_jnx_jnxequities_pts_itch_v1_7.prefs.timestamp_format then
    jnx_jnxequities_pts_itch_v1_7.timestamp_format = omi_jnx_jnxequities_pts_itch_v1_7.prefs.timestamp_format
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
jnx_jnxequities_pts_itch_v1_7.conversation = {}
jnx_jnxequities_pts_itch_v1_7.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
jnx_jnxequities_pts_itch_v1_7.stream_frame = nil
jnx_jnxequities_pts_itch_v1_7.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
jnx_jnxequities_pts_itch_v1_7.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
jnx_jnxequities_pts_itch_v1_7.conversation.data = function(packet)
  local key = jnx_jnxequities_pts_itch_v1_7.conversation.key(packet)
  local data = jnx_jnxequities_pts_itch_v1_7.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, seconds = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    jnx_jnxequities_pts_itch_v1_7.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
jnx_jnxequities_pts_itch_v1_7.conversation.current = nil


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
-- Jnx JnxEquities Pts Itch 1.7 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

jnx_jnxequities_pts_itch_v1_7.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
jnx_jnxequities_pts_itch_v1_7.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
jnx_jnxequities_pts_itch_v1_7.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
jnx_jnxequities_pts_itch_v1_7.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_jnx_jnxequities_pts_itch_v1_7.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = jnx_jnxequities_pts_itch_v1_7.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

jnx_jnxequities_pts_itch_v1_7.accepted_session = {}

-- Size: Accepted Session
jnx_jnxequities_pts_itch_v1_7.accepted_session.size = 10

-- Display: Accepted Session
jnx_jnxequities_pts_itch_v1_7.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
jnx_jnxequities_pts_itch_v1_7.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = jnx_jnxequities_pts_itch_v1_7.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Attribution: Reserved; always blank.

jnx_jnxequities_pts_itch_v1_7.attribution = {}

-- Size: Attribution
jnx_jnxequities_pts_itch_v1_7.attribution.size = 4

-- Display: Attribution
jnx_jnxequities_pts_itch_v1_7.attribution.display = function(value)
  return "Attribution: "..value
end

-- Dissect: Attribution
jnx_jnxequities_pts_itch_v1_7.attribution.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.attribution.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jnx_jnxequities_pts_itch_v1_7.attribution.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.attribution, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Sell Indicator: Side of the order.

jnx_jnxequities_pts_itch_v1_7.buy_sell_indicator = {}

-- Size: Buy Sell Indicator
jnx_jnxequities_pts_itch_v1_7.buy_sell_indicator.size = 1

-- Parse: Buy Sell Indicator
jnx_jnxequities_pts_itch_v1_7.buy_sell_indicator.parse = TvbRange.string

-- Display: Buy Sell Indicator
jnx_jnxequities_pts_itch_v1_7.buy_sell_indicator.labels = {
  ["B"] = "Buy Sell Indicator: Buy (B)",
  ["S"] = "Buy Sell Indicator: Sell (S)",
}

jnx_jnxequities_pts_itch_v1_7.buy_sell_indicator.display = function(value)
  return jnx_jnxequities_pts_itch_v1_7.buy_sell_indicator.labels[value] or "Buy Sell Indicator: Unknown("..value..")"
end

-- Dissect: Buy Sell Indicator
jnx_jnxequities_pts_itch_v1_7.buy_sell_indicator.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.buy_sell_indicator.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.buy_sell_indicator.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.buy_sell_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.buy_sell_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type sent by the client

jnx_jnxequities_pts_itch_v1_7.client_packet_type = {}

-- Size: Client Packet Type
jnx_jnxequities_pts_itch_v1_7.client_packet_type.size = 1

-- Parse: Client Packet Type
jnx_jnxequities_pts_itch_v1_7.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
jnx_jnxequities_pts_itch_v1_7.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

jnx_jnxequities_pts_itch_v1_7.client_packet_type.display = function(value)
  return jnx_jnxequities_pts_itch_v1_7.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
jnx_jnxequities_pts_itch_v1_7.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.client_packet_type.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.client_packet_type.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debug Text: Free form human readable text

jnx_jnxequities_pts_itch_v1_7.debug_text = {}

-- Display: Debug Text
jnx_jnxequities_pts_itch_v1_7.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
jnx_jnxequities_pts_itch_v1_7.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = jnx_jnxequities_pts_itch_v1_7.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.debug_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Executed Quantity: Number of shares executed.

jnx_jnxequities_pts_itch_v1_7.executed_quantity = {}

-- Size: Executed Quantity
jnx_jnxequities_pts_itch_v1_7.executed_quantity.size = 4

-- Parse: Executed Quantity
jnx_jnxequities_pts_itch_v1_7.executed_quantity.parse = TvbRange.uint

-- Display: Executed Quantity
jnx_jnxequities_pts_itch_v1_7.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
jnx_jnxequities_pts_itch_v1_7.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.executed_quantity.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.executed_quantity.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Group: Orderbook group identifier.

jnx_jnxequities_pts_itch_v1_7.group = {}

-- Size: Group
jnx_jnxequities_pts_itch_v1_7.group.size = 4

-- Display: Group
jnx_jnxequities_pts_itch_v1_7.group.labels = {
  ["DAY"] = "Group: Daytime Market (DAY)",
  ["NGHT"] = "Group: Nighttime Market (NGHT)",
  ["DAYX"] = "Group: X Market (DAYX)",
  ["DAYU"] = "Group: U Market (DAYU)",
}

jnx_jnxequities_pts_itch_v1_7.group.display = function(value)
  return jnx_jnxequities_pts_itch_v1_7.group.labels[value] or "Group: Unknown("..value..")"
end

-- Dissect: Group
jnx_jnxequities_pts_itch_v1_7.group.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.group.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jnx_jnxequities_pts_itch_v1_7.group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Price Limit: Minimum tradable price.

jnx_jnxequities_pts_itch_v1_7.lower_price_limit = {}

-- Size: Lower Price Limit
jnx_jnxequities_pts_itch_v1_7.lower_price_limit.size = 4

-- Parse: Lower Price Limit
jnx_jnxequities_pts_itch_v1_7.lower_price_limit.parse = TvbRange.uint

-- Display: Lower Price Limit
jnx_jnxequities_pts_itch_v1_7.lower_price_limit.display = function(value)
  return "Lower Price Limit: "..value
end

-- Translate: Lower Price Limit
jnx_jnxequities_pts_itch_v1_7.lower_price_limit.translate = function(raw)
  return raw/10
end

-- Dissect: Lower Price Limit
jnx_jnxequities_pts_itch_v1_7.lower_price_limit.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.lower_price_limit.size
  local range = buffer(offset, length)
  local raw = jnx_jnxequities_pts_itch_v1_7.lower_price_limit.parse(range)
  local value = jnx_jnxequities_pts_itch_v1_7.lower_price_limit.translate(raw)
  local display = jnx_jnxequities_pts_itch_v1_7.lower_price_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.lower_price_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: Reference number of the match.

jnx_jnxequities_pts_itch_v1_7.match_number = {}

-- Size: Match Number
jnx_jnxequities_pts_itch_v1_7.match_number.size = 8

-- Parse: Match Number
jnx_jnxequities_pts_itch_v1_7.match_number.parse = TvbRange.uint64

-- Display: Match Number
jnx_jnxequities_pts_itch_v1_7.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
jnx_jnxequities_pts_itch_v1_7.match_number.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.match_number.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.match_number.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

jnx_jnxequities_pts_itch_v1_7.message_count = {}

-- Size: Message Count
jnx_jnxequities_pts_itch_v1_7.message_count.size = 2

-- Parse: Message Count
jnx_jnxequities_pts_itch_v1_7.message_count.parse = TvbRange.uint

-- Display: Message Count
jnx_jnxequities_pts_itch_v1_7.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
jnx_jnxequities_pts_itch_v1_7.message_count.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.message_count.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.message_count.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

jnx_jnxequities_pts_itch_v1_7.message_length = {}

-- Size: Message Length
jnx_jnxequities_pts_itch_v1_7.message_length.size = 2

-- Parse: Message Length
jnx_jnxequities_pts_itch_v1_7.message_length.parse = TvbRange.uint

-- Display: Message Length
jnx_jnxequities_pts_itch_v1_7.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
jnx_jnxequities_pts_itch_v1_7.message_length.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.message_length.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.message_length.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

jnx_jnxequities_pts_itch_v1_7.message_type = {}

-- Size: Message Type
jnx_jnxequities_pts_itch_v1_7.message_type.size = 1

-- Parse: Message Type
jnx_jnxequities_pts_itch_v1_7.message_type.parse = TvbRange.string

-- Display: Message Type
jnx_jnxequities_pts_itch_v1_7.message_type.labels = {
  ["T"] = "Message Type: Seconds Message (T)",
  ["S"] = "Message Type: System Event Message (S)",
  ["L"] = "Message Type: Price Tick Size Message (L)",
  ["R"] = "Message Type: Orderbook Directory Message (R)",
  ["H"] = "Message Type: Trading State Message (H)",
  ["Y"] = "Message Type: Short Selling Price Restriction State Message (Y)",
  ["A"] = "Message Type: Order Added Without Attributes Message (A)",
  ["F"] = "Message Type: Order Added With Attributes Message (F)",
  ["E"] = "Message Type: Order Executed Message (E)",
  ["D"] = "Message Type: Order Deleted Message (D)",
  ["U"] = "Message Type: Order Replaced Message (U)",
}

jnx_jnxequities_pts_itch_v1_7.message_type.display = function(value)
  return jnx_jnxequities_pts_itch_v1_7.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
jnx_jnxequities_pts_itch_v1_7.message_type.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.message_type.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.message_type.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Number of nanoseconds since last Timestamp Seconds Message.

jnx_jnxequities_pts_itch_v1_7.nanoseconds = {}

-- Size: Nanoseconds
jnx_jnxequities_pts_itch_v1_7.nanoseconds.size = 4

-- Parse: Nanoseconds
jnx_jnxequities_pts_itch_v1_7.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
jnx_jnxequities_pts_itch_v1_7.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
jnx_jnxequities_pts_itch_v1_7.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.nanoseconds.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.nanoseconds.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Order Number: Reference number of the replaced order.

jnx_jnxequities_pts_itch_v1_7.new_order_number = {}

-- Size: New Order Number
jnx_jnxequities_pts_itch_v1_7.new_order_number.size = 8

-- Parse: New Order Number
jnx_jnxequities_pts_itch_v1_7.new_order_number.parse = TvbRange.uint64

-- Display: New Order Number
jnx_jnxequities_pts_itch_v1_7.new_order_number.display = function(value)
  return "New Order Number: "..value
end

-- Dissect: New Order Number
jnx_jnxequities_pts_itch_v1_7.new_order_number.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.new_order_number.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.new_order_number.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.new_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.new_order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Number: Reference number of the accepted order; zero indicates a reference price message.

jnx_jnxequities_pts_itch_v1_7.order_number = {}

-- Size: Order Number
jnx_jnxequities_pts_itch_v1_7.order_number.size = 8

-- Parse: Order Number
jnx_jnxequities_pts_itch_v1_7.order_number.parse = TvbRange.uint64

-- Display: Order Number
jnx_jnxequities_pts_itch_v1_7.order_number.display = function(value)
  return "Order Number: "..value
end

-- Dissect: Order Number
jnx_jnxequities_pts_itch_v1_7.order_number.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.order_number.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.order_number.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Type: Type of the order.

jnx_jnxequities_pts_itch_v1_7.order_type = {}

-- Size: Order Type
jnx_jnxequities_pts_itch_v1_7.order_type.size = 1

-- Parse: Order Type
jnx_jnxequities_pts_itch_v1_7.order_type.parse = TvbRange.string

-- Display: Order Type
jnx_jnxequities_pts_itch_v1_7.order_type.labels = {
  ["Q"] = "Order Type: Dlp Order (Q)",
}

jnx_jnxequities_pts_itch_v1_7.order_type.display = function(value)
  return jnx_jnxequities_pts_itch_v1_7.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
jnx_jnxequities_pts_itch_v1_7.order_type.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.order_type.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.order_type.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.order_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orderbook Code: International Securities Identification Number (ISIN).

jnx_jnxequities_pts_itch_v1_7.orderbook_code = {}

-- Size: Orderbook Code
jnx_jnxequities_pts_itch_v1_7.orderbook_code.size = 12

-- Display: Orderbook Code
jnx_jnxequities_pts_itch_v1_7.orderbook_code.display = function(value)
  return "Orderbook Code: "..value
end

-- Dissect: Orderbook Code
jnx_jnxequities_pts_itch_v1_7.orderbook_code.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.orderbook_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jnx_jnxequities_pts_itch_v1_7.orderbook_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.orderbook_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orderbook Id: 4 digit Quick code.

jnx_jnxequities_pts_itch_v1_7.orderbook_id = {}

-- Size: Orderbook Id
jnx_jnxequities_pts_itch_v1_7.orderbook_id.size = 4

-- Parse: Orderbook Id
jnx_jnxequities_pts_itch_v1_7.orderbook_id.parse = TvbRange.uint

-- Display: Orderbook Id
jnx_jnxequities_pts_itch_v1_7.orderbook_id.display = function(value)
  return "Orderbook Id: "..value
end

-- Dissect: Orderbook Id
jnx_jnxequities_pts_itch_v1_7.orderbook_id.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.orderbook_id.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.orderbook_id.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.orderbook_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.orderbook_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Order Number: Reference number of the original order.

jnx_jnxequities_pts_itch_v1_7.original_order_number = {}

-- Size: Original Order Number
jnx_jnxequities_pts_itch_v1_7.original_order_number.size = 8

-- Parse: Original Order Number
jnx_jnxequities_pts_itch_v1_7.original_order_number.parse = TvbRange.uint64

-- Display: Original Order Number
jnx_jnxequities_pts_itch_v1_7.original_order_number.display = function(value)
  return "Original Order Number: "..value
end

-- Dissect: Original Order Number
jnx_jnxequities_pts_itch_v1_7.original_order_number.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.original_order_number.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.original_order_number.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.original_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.original_order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of data message not including this field

jnx_jnxequities_pts_itch_v1_7.packet_length = {}

-- Size: Packet Length
jnx_jnxequities_pts_itch_v1_7.packet_length.size = 2

-- Parse: Packet Length
jnx_jnxequities_pts_itch_v1_7.packet_length.parse = TvbRange.uint

-- Display: Packet Length
jnx_jnxequities_pts_itch_v1_7.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
jnx_jnxequities_pts_itch_v1_7.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.packet_length.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.packet_length.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

jnx_jnxequities_pts_itch_v1_7.password = {}

-- Size: Password
jnx_jnxequities_pts_itch_v1_7.password.size = 10

-- Display: Password
jnx_jnxequities_pts_itch_v1_7.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
jnx_jnxequities_pts_itch_v1_7.password.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jnx_jnxequities_pts_itch_v1_7.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Price of the order; for a reference price message, a value of 214,748,364.7 (7FFFFFFF hex)
-- denotes no reference price available.

jnx_jnxequities_pts_itch_v1_7.price = {}

-- Size: Price
jnx_jnxequities_pts_itch_v1_7.price.size = 4

-- Parse: Price
jnx_jnxequities_pts_itch_v1_7.price.parse = TvbRange.uint

-- Display: Price
jnx_jnxequities_pts_itch_v1_7.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
jnx_jnxequities_pts_itch_v1_7.price.translate = function(raw)
  return raw/10
end

-- Dissect: Price
jnx_jnxequities_pts_itch_v1_7.price.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.price.size
  local range = buffer(offset, length)
  local raw = jnx_jnxequities_pts_itch_v1_7.price.parse(range)
  local value = jnx_jnxequities_pts_itch_v1_7.price.translate(raw)
  local display = jnx_jnxequities_pts_itch_v1_7.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Decimals: Number of decimal places in price fields; value is 1.

jnx_jnxequities_pts_itch_v1_7.price_decimals = {}

-- Size: Price Decimals
jnx_jnxequities_pts_itch_v1_7.price_decimals.size = 4

-- Parse: Price Decimals
jnx_jnxequities_pts_itch_v1_7.price_decimals.parse = TvbRange.uint

-- Display: Price Decimals
jnx_jnxequities_pts_itch_v1_7.price_decimals.display = function(value)
  return "Price Decimals: "..value
end

-- Dissect: Price Decimals
jnx_jnxequities_pts_itch_v1_7.price_decimals.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.price_decimals.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.price_decimals.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.price_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.price_decimals, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Start: Start of price range for this price tick size.

jnx_jnxequities_pts_itch_v1_7.price_start = {}

-- Size: Price Start
jnx_jnxequities_pts_itch_v1_7.price_start.size = 4

-- Parse: Price Start
jnx_jnxequities_pts_itch_v1_7.price_start.parse = TvbRange.uint

-- Display: Price Start
jnx_jnxequities_pts_itch_v1_7.price_start.display = function(value)
  return "Price Start: "..value
end

-- Translate: Price Start
jnx_jnxequities_pts_itch_v1_7.price_start.translate = function(raw)
  return raw/10
end

-- Dissect: Price Start
jnx_jnxequities_pts_itch_v1_7.price_start.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.price_start.size
  local range = buffer(offset, length)
  local raw = jnx_jnxequities_pts_itch_v1_7.price_start.parse(range)
  local value = jnx_jnxequities_pts_itch_v1_7.price_start.translate(raw)
  local display = jnx_jnxequities_pts_itch_v1_7.price_start.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.price_start, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Tick Size: Price tick size.

jnx_jnxequities_pts_itch_v1_7.price_tick_size = {}

-- Size: Price Tick Size
jnx_jnxequities_pts_itch_v1_7.price_tick_size.size = 4

-- Parse: Price Tick Size
jnx_jnxequities_pts_itch_v1_7.price_tick_size.parse = TvbRange.uint

-- Display: Price Tick Size
jnx_jnxequities_pts_itch_v1_7.price_tick_size.display = function(value)
  return "Price Tick Size: "..value
end

-- Translate: Price Tick Size
jnx_jnxequities_pts_itch_v1_7.price_tick_size.translate = function(raw)
  return raw/10
end

-- Dissect: Price Tick Size
jnx_jnxequities_pts_itch_v1_7.price_tick_size.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.price_tick_size.size
  local range = buffer(offset, length)
  local raw = jnx_jnxequities_pts_itch_v1_7.price_tick_size.parse(range)
  local value = jnx_jnxequities_pts_itch_v1_7.price_tick_size.translate(raw)
  local display = jnx_jnxequities_pts_itch_v1_7.price_tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.price_tick_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Tick Size Table Id: Price tick size table identifier.

jnx_jnxequities_pts_itch_v1_7.price_tick_size_table_id = {}

-- Size: Price Tick Size Table Id
jnx_jnxequities_pts_itch_v1_7.price_tick_size_table_id.size = 4

-- Parse: Price Tick Size Table Id
jnx_jnxequities_pts_itch_v1_7.price_tick_size_table_id.parse = TvbRange.uint

-- Display: Price Tick Size Table Id
jnx_jnxequities_pts_itch_v1_7.price_tick_size_table_id.display = function(value)
  return "Price Tick Size Table Id: "..value
end

-- Dissect: Price Tick Size Table Id
jnx_jnxequities_pts_itch_v1_7.price_tick_size_table_id.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.price_tick_size_table_id.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.price_tick_size_table_id.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.price_tick_size_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.price_tick_size_table_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Total number of shares added to the book.

jnx_jnxequities_pts_itch_v1_7.quantity = {}

-- Size: Quantity
jnx_jnxequities_pts_itch_v1_7.quantity.size = 4

-- Parse: Quantity
jnx_jnxequities_pts_itch_v1_7.quantity.parse = TvbRange.uint

-- Display: Quantity
jnx_jnxequities_pts_itch_v1_7.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
jnx_jnxequities_pts_itch_v1_7.quantity.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.quantity.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.quantity.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

jnx_jnxequities_pts_itch_v1_7.reject_reason_code = {}

-- Size: Reject Reason Code
jnx_jnxequities_pts_itch_v1_7.reject_reason_code.size = 1

-- Parse: Reject Reason Code
jnx_jnxequities_pts_itch_v1_7.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
jnx_jnxequities_pts_itch_v1_7.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

jnx_jnxequities_pts_itch_v1_7.reject_reason_code.display = function(value)
  return jnx_jnxequities_pts_itch_v1_7.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
jnx_jnxequities_pts_itch_v1_7.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.reject_reason_code.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.reject_reason_code.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

jnx_jnxequities_pts_itch_v1_7.requested_sequence_number = {}

-- Size: Requested Sequence Number
jnx_jnxequities_pts_itch_v1_7.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
jnx_jnxequities_pts_itch_v1_7.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
jnx_jnxequities_pts_itch_v1_7.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_jnx_jnxequities_pts_itch_v1_7.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = jnx_jnxequities_pts_itch_v1_7.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

jnx_jnxequities_pts_itch_v1_7.requested_session = {}

-- Size: Requested Session
jnx_jnxequities_pts_itch_v1_7.requested_session.size = 10

-- Display: Requested Session
jnx_jnxequities_pts_itch_v1_7.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
jnx_jnxequities_pts_itch_v1_7.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = jnx_jnxequities_pts_itch_v1_7.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Number of shares that represent a round lot.

jnx_jnxequities_pts_itch_v1_7.round_lot_size = {}

-- Size: Round Lot Size
jnx_jnxequities_pts_itch_v1_7.round_lot_size.size = 4

-- Parse: Round Lot Size
jnx_jnxequities_pts_itch_v1_7.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
jnx_jnxequities_pts_itch_v1_7.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
jnx_jnxequities_pts_itch_v1_7.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.round_lot_size.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.round_lot_size.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Number of seconds since midnight of the day that the trading session started.

jnx_jnxequities_pts_itch_v1_7.seconds = {}

-- Size: Seconds
jnx_jnxequities_pts_itch_v1_7.seconds.size = 4

-- Parse: Seconds
jnx_jnxequities_pts_itch_v1_7.seconds.parse = TvbRange.uint

-- Store: Seconds
jnx_jnxequities_pts_itch_v1_7.seconds.current = nil

-- Generated: Seconds
jnx_jnxequities_pts_itch_v1_7.seconds.generated = function(value, range, packet, parent)
  local display = jnx_jnxequities_pts_itch_v1_7.seconds.display(value)
  local seconds = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.seconds, range, value, display)
  tree.set_generated(seconds)
end

-- Display: Seconds
jnx_jnxequities_pts_itch_v1_7.seconds.display = function(value)
  return "Seconds: "..value
end

-- Dissect: Seconds
jnx_jnxequities_pts_itch_v1_7.seconds.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.seconds.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.seconds.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.seconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.seconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

jnx_jnxequities_pts_itch_v1_7.sequence_number = {}

-- Size: Sequence Number
jnx_jnxequities_pts_itch_v1_7.sequence_number.size = 8

-- Parse: Sequence Number
jnx_jnxequities_pts_itch_v1_7.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
jnx_jnxequities_pts_itch_v1_7.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
jnx_jnxequities_pts_itch_v1_7.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.sequence_number.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.sequence_number.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Value identifying sequenced message type

jnx_jnxequities_pts_itch_v1_7.sequenced_message_type = {}

-- Size: Sequenced Message Type
jnx_jnxequities_pts_itch_v1_7.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
jnx_jnxequities_pts_itch_v1_7.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
jnx_jnxequities_pts_itch_v1_7.sequenced_message_type.labels = {
  ["T"] = "Sequenced Message Type: Timestamp Seconds Message (T)",
  ["S"] = "Sequenced Message Type: System Event Message (S)",
  ["L"] = "Sequenced Message Type: Price Tick Size Message (L)",
  ["R"] = "Sequenced Message Type: Orderbook Directory Message (R)",
  ["H"] = "Sequenced Message Type: Trading State Message (H)",
  ["Y"] = "Sequenced Message Type: Short Selling Price Restriction State Message (Y)",
  ["A"] = "Sequenced Message Type: Order Added Without Attributes Message (A)",
  ["F"] = "Sequenced Message Type: Order Added With Attributes Message (F)",
  ["E"] = "Sequenced Message Type: Order Executed Message (E)",
  ["D"] = "Sequenced Message Type: Order Deleted Message (D)",
  ["U"] = "Sequenced Message Type: Order Replaced Message (U)",
}

jnx_jnxequities_pts_itch_v1_7.sequenced_message_type.display = function(value)
  return jnx_jnxequities_pts_itch_v1_7.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
jnx_jnxequities_pts_itch_v1_7.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.sequenced_message_type.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type sent by the server

jnx_jnxequities_pts_itch_v1_7.server_packet_type = {}

-- Size: Server Packet Type
jnx_jnxequities_pts_itch_v1_7.server_packet_type.size = 1

-- Parse: Server Packet Type
jnx_jnxequities_pts_itch_v1_7.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
jnx_jnxequities_pts_itch_v1_7.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

jnx_jnxequities_pts_itch_v1_7.server_packet_type.display = function(value)
  return jnx_jnxequities_pts_itch_v1_7.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
jnx_jnxequities_pts_itch_v1_7.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.server_packet_type.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.server_packet_type.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

jnx_jnxequities_pts_itch_v1_7.session = {}

-- Size: Session
jnx_jnxequities_pts_itch_v1_7.session.size = 10

-- Display: Session
jnx_jnxequities_pts_itch_v1_7.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
jnx_jnxequities_pts_itch_v1_7.session.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.session.size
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

  local display = jnx_jnxequities_pts_itch_v1_7.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Selling State: Current short selling price restriction state; values: 0 = No price
-- restriction, 1 = Price restriction in effect.

jnx_jnxequities_pts_itch_v1_7.short_selling_state = {}

-- Size: Short Selling State
jnx_jnxequities_pts_itch_v1_7.short_selling_state.size = 1

-- Parse: Short Selling State
jnx_jnxequities_pts_itch_v1_7.short_selling_state.parse = TvbRange.string

-- Display: Short Selling State
jnx_jnxequities_pts_itch_v1_7.short_selling_state.labels = {
  ["0"] = "Short Selling State: No Price Restriction (0)",
  ["1"] = "Short Selling State: Price Restriction In Effect (1)",
}

jnx_jnxequities_pts_itch_v1_7.short_selling_state.display = function(value)
  return jnx_jnxequities_pts_itch_v1_7.short_selling_state.labels[value] or "Short Selling State: Unknown("..value..")"
end

-- Dissect: Short Selling State
jnx_jnxequities_pts_itch_v1_7.short_selling_state.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.short_selling_state.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.short_selling_state.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.short_selling_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.short_selling_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Event: Refer to the System Events table below.

jnx_jnxequities_pts_itch_v1_7.system_event = {}

-- Size: System Event
jnx_jnxequities_pts_itch_v1_7.system_event.size = 1

-- Parse: System Event
jnx_jnxequities_pts_itch_v1_7.system_event.parse = TvbRange.string

-- Display: System Event
jnx_jnxequities_pts_itch_v1_7.system_event.labels = {
  ["O"] = "System Event: Start Of Messages (O)",
  ["S"] = "System Event: Start Of System Hours (S)",
  ["Q"] = "System Event: Start Of Market Hours (Q)",
  ["M"] = "System Event: End Of Market Hours (M)",
  ["E"] = "System Event: End Of System Hours (E)",
  ["C"] = "System Event: End Of Messages (C)",
}

jnx_jnxequities_pts_itch_v1_7.system_event.display = function(value)
  return jnx_jnxequities_pts_itch_v1_7.system_event.labels[value] or "System Event: Unknown("..value..")"
end

-- Dissect: System Event
jnx_jnxequities_pts_itch_v1_7.system_event.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.system_event.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.system_event.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.system_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.system_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading State: Current trading state.

jnx_jnxequities_pts_itch_v1_7.trading_state = {}

-- Size: Trading State
jnx_jnxequities_pts_itch_v1_7.trading_state.size = 1

-- Parse: Trading State
jnx_jnxequities_pts_itch_v1_7.trading_state.parse = TvbRange.string

-- Display: Trading State
jnx_jnxequities_pts_itch_v1_7.trading_state.labels = {
  ["T"] = "Trading State: Trading (T)",
  ["V"] = "Trading State: Suspended (V)",
}

jnx_jnxequities_pts_itch_v1_7.trading_state.display = function(value)
  return jnx_jnxequities_pts_itch_v1_7.trading_state.labels[value] or "Trading State: Unknown("..value..")"
end

-- Dissect: Trading State
jnx_jnxequities_pts_itch_v1_7.trading_state.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.trading_state.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.trading_state.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

jnx_jnxequities_pts_itch_v1_7.unsequenced_message = {}

-- Display: Unsequenced Message
jnx_jnxequities_pts_itch_v1_7.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect runtime sized field: Unsequenced Message
jnx_jnxequities_pts_itch_v1_7.unsequenced_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = jnx_jnxequities_pts_itch_v1_7.unsequenced_message.display(value, packet, parent, size)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.unsequenced_message, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Value identifying unsequenced message type

jnx_jnxequities_pts_itch_v1_7.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
jnx_jnxequities_pts_itch_v1_7.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
jnx_jnxequities_pts_itch_v1_7.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
jnx_jnxequities_pts_itch_v1_7.unsequenced_message_type.display = function(value)
  return "Unsequenced Message Type: "..value
end

-- Dissect: Unsequenced Message Type
jnx_jnxequities_pts_itch_v1_7.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = jnx_jnxequities_pts_itch_v1_7.unsequenced_message_type.parse(range)
  local display = jnx_jnxequities_pts_itch_v1_7.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper Price Limit: Maximum tradable price.

jnx_jnxequities_pts_itch_v1_7.upper_price_limit = {}

-- Size: Upper Price Limit
jnx_jnxequities_pts_itch_v1_7.upper_price_limit.size = 4

-- Parse: Upper Price Limit
jnx_jnxequities_pts_itch_v1_7.upper_price_limit.parse = TvbRange.uint

-- Display: Upper Price Limit
jnx_jnxequities_pts_itch_v1_7.upper_price_limit.display = function(value)
  return "Upper Price Limit: "..value
end

-- Translate: Upper Price Limit
jnx_jnxequities_pts_itch_v1_7.upper_price_limit.translate = function(raw)
  return raw/10
end

-- Dissect: Upper Price Limit
jnx_jnxequities_pts_itch_v1_7.upper_price_limit.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.upper_price_limit.size
  local range = buffer(offset, length)
  local raw = jnx_jnxequities_pts_itch_v1_7.upper_price_limit.parse(range)
  local value = jnx_jnxequities_pts_itch_v1_7.upper_price_limit.translate(raw)
  local display = jnx_jnxequities_pts_itch_v1_7.upper_price_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.upper_price_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

jnx_jnxequities_pts_itch_v1_7.username = {}

-- Size: Username
jnx_jnxequities_pts_itch_v1_7.username.size = 6

-- Display: Username
jnx_jnxequities_pts_itch_v1_7.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
jnx_jnxequities_pts_itch_v1_7.username.dissect = function(buffer, offset, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jnx_jnxequities_pts_itch_v1_7.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

jnx_jnxequities_pts_itch_v1_7.timestamp = {}

-- Translate: Timestamp
jnx_jnxequities_pts_itch_v1_7.timestamp.translate = function(nanoseconds, stored_seconds)
  return UInt64.new(stored_seconds) * 1000000000 + nanoseconds
end

-- Display: Timestamp
jnx_jnxequities_pts_itch_v1_7.timestamp.display = function(nanoseconds, stored_seconds, packet)
  -- Raw display mode
  if jnx_jnxequities_pts_itch_v1_7.timestamp_format == 0 then
    return "Timestamp: "..(stored_seconds * 1000000000 + nanoseconds)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_seconds + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if jnx_jnxequities_pts_itch_v1_7.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = jnx_jnxequities_pts_itch_v1_7.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
jnx_jnxequities_pts_itch_v1_7.timestamp.composite = function(buffer, offset, stored_seconds, packet, parent)
  local length = jnx_jnxequities_pts_itch_v1_7.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:uint()
  local value = jnx_jnxequities_pts_itch_v1_7.timestamp.translate(nanoseconds, stored_seconds)
  local display = jnx_jnxequities_pts_itch_v1_7.timestamp.display(nanoseconds, stored_seconds, packet)
  parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.timestamp, range, value, display)

  jnx_jnxequities_pts_itch_v1_7.seconds.generated(stored_seconds, range, packet, parent)

  display = jnx_jnxequities_pts_itch_v1_7.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
jnx_jnxequities_pts_itch_v1_7.timestamp.dissect = function(buffer, offset, packet, parent)
  if jnx_jnxequities_pts_itch_v1_7.timestamp_format ~= 0 then
    local stored_seconds = jnx_jnxequities_pts_itch_v1_7.seconds.current

    if stored_seconds ~= nil then
      return jnx_jnxequities_pts_itch_v1_7.timestamp.composite(buffer, offset, stored_seconds, packet, parent)
    end
  end

  return jnx_jnxequities_pts_itch_v1_7.nanoseconds.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Jnx JnxEquities Pts Itch 1.7
-----------------------------------------------------------------------

-- ***********************************************************************
-- Order Replaced Message: Order Replaced Message is sent whenever an order in the book has been
-- replaced.

jnx_jnxequities_pts_itch_v1_7.order_replaced_message = {}

-- Size: Order Replaced Message
jnx_jnxequities_pts_itch_v1_7.order_replaced_message.size =
  jnx_jnxequities_pts_itch_v1_7.nanoseconds.size + 
  jnx_jnxequities_pts_itch_v1_7.original_order_number.size + 
  jnx_jnxequities_pts_itch_v1_7.new_order_number.size + 
  jnx_jnxequities_pts_itch_v1_7.quantity.size + 
  jnx_jnxequities_pts_itch_v1_7.price.size

-- Display: Order Replaced Message
jnx_jnxequities_pts_itch_v1_7.order_replaced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replaced Message
jnx_jnxequities_pts_itch_v1_7.order_replaced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = jnx_jnxequities_pts_itch_v1_7.timestamp.dissect(buffer, index, packet, parent)

  -- Original Order Number: Integer
  index, original_order_number = jnx_jnxequities_pts_itch_v1_7.original_order_number.dissect(buffer, index, packet, parent)

  -- New Order Number: Integer
  index, new_order_number = jnx_jnxequities_pts_itch_v1_7.new_order_number.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = jnx_jnxequities_pts_itch_v1_7.quantity.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = jnx_jnxequities_pts_itch_v1_7.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replaced Message
jnx_jnxequities_pts_itch_v1_7.order_replaced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.order_replaced_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v1_7.order_replaced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v1_7.order_replaced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v1_7.order_replaced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Deleted Message: Order Deleted Message is sent whenever an order in the book has been
-- canceled.

jnx_jnxequities_pts_itch_v1_7.order_deleted_message = {}

-- Size: Order Deleted Message
jnx_jnxequities_pts_itch_v1_7.order_deleted_message.size =
  jnx_jnxequities_pts_itch_v1_7.nanoseconds.size + 
  jnx_jnxequities_pts_itch_v1_7.order_number.size

-- Display: Order Deleted Message
jnx_jnxequities_pts_itch_v1_7.order_deleted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Deleted Message
jnx_jnxequities_pts_itch_v1_7.order_deleted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = jnx_jnxequities_pts_itch_v1_7.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = jnx_jnxequities_pts_itch_v1_7.order_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Deleted Message
jnx_jnxequities_pts_itch_v1_7.order_deleted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.order_deleted_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v1_7.order_deleted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v1_7.order_deleted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v1_7.order_deleted_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: Order Executed Message is sent whenever an order in the book is executed
-- in whole or part.

jnx_jnxequities_pts_itch_v1_7.order_executed_message = {}

-- Size: Order Executed Message
jnx_jnxequities_pts_itch_v1_7.order_executed_message.size =
  jnx_jnxequities_pts_itch_v1_7.nanoseconds.size + 
  jnx_jnxequities_pts_itch_v1_7.order_number.size + 
  jnx_jnxequities_pts_itch_v1_7.executed_quantity.size + 
  jnx_jnxequities_pts_itch_v1_7.match_number.size

-- Display: Order Executed Message
jnx_jnxequities_pts_itch_v1_7.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
jnx_jnxequities_pts_itch_v1_7.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = jnx_jnxequities_pts_itch_v1_7.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = jnx_jnxequities_pts_itch_v1_7.order_number.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Integer
  index, executed_quantity = jnx_jnxequities_pts_itch_v1_7.executed_quantity.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = jnx_jnxequities_pts_itch_v1_7.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
jnx_jnxequities_pts_itch_v1_7.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.order_executed_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v1_7.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v1_7.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v1_7.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Added With Attributes Message: Order Added with Attributes Message will be generated for
-- orders with market specific attributes accepted by the system.

jnx_jnxequities_pts_itch_v1_7.order_added_with_attributes_message = {}

-- Size: Order Added With Attributes Message
jnx_jnxequities_pts_itch_v1_7.order_added_with_attributes_message.size =
  jnx_jnxequities_pts_itch_v1_7.nanoseconds.size + 
  jnx_jnxequities_pts_itch_v1_7.order_number.size + 
  jnx_jnxequities_pts_itch_v1_7.buy_sell_indicator.size + 
  jnx_jnxequities_pts_itch_v1_7.quantity.size + 
  jnx_jnxequities_pts_itch_v1_7.orderbook_id.size + 
  jnx_jnxequities_pts_itch_v1_7.group.size + 
  jnx_jnxequities_pts_itch_v1_7.price.size + 
  jnx_jnxequities_pts_itch_v1_7.attribution.size + 
  jnx_jnxequities_pts_itch_v1_7.order_type.size

-- Display: Order Added With Attributes Message
jnx_jnxequities_pts_itch_v1_7.order_added_with_attributes_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Added With Attributes Message
jnx_jnxequities_pts_itch_v1_7.order_added_with_attributes_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = jnx_jnxequities_pts_itch_v1_7.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = jnx_jnxequities_pts_itch_v1_7.order_number.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alpha
  index, buy_sell_indicator = jnx_jnxequities_pts_itch_v1_7.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = jnx_jnxequities_pts_itch_v1_7.quantity.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Integer
  index, orderbook_id = jnx_jnxequities_pts_itch_v1_7.orderbook_id.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = jnx_jnxequities_pts_itch_v1_7.group.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = jnx_jnxequities_pts_itch_v1_7.price.dissect(buffer, index, packet, parent)

  -- Attribution: Alpha
  index, attribution = jnx_jnxequities_pts_itch_v1_7.attribution.dissect(buffer, index, packet, parent)

  -- Order Type: Alpha
  index, order_type = jnx_jnxequities_pts_itch_v1_7.order_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Added With Attributes Message
jnx_jnxequities_pts_itch_v1_7.order_added_with_attributes_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.order_added_with_attributes_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v1_7.order_added_with_attributes_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v1_7.order_added_with_attributes_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v1_7.order_added_with_attributes_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Added Without Attributes Message: Order Added Message will be generated for normal orders
-- accepted by the system.

jnx_jnxequities_pts_itch_v1_7.order_added_without_attributes_message = {}

-- Size: Order Added Without Attributes Message
jnx_jnxequities_pts_itch_v1_7.order_added_without_attributes_message.size =
  jnx_jnxequities_pts_itch_v1_7.nanoseconds.size + 
  jnx_jnxequities_pts_itch_v1_7.order_number.size + 
  jnx_jnxequities_pts_itch_v1_7.buy_sell_indicator.size + 
  jnx_jnxequities_pts_itch_v1_7.quantity.size + 
  jnx_jnxequities_pts_itch_v1_7.orderbook_id.size + 
  jnx_jnxequities_pts_itch_v1_7.group.size + 
  jnx_jnxequities_pts_itch_v1_7.price.size

-- Display: Order Added Without Attributes Message
jnx_jnxequities_pts_itch_v1_7.order_added_without_attributes_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Added Without Attributes Message
jnx_jnxequities_pts_itch_v1_7.order_added_without_attributes_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = jnx_jnxequities_pts_itch_v1_7.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = jnx_jnxequities_pts_itch_v1_7.order_number.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alpha
  index, buy_sell_indicator = jnx_jnxequities_pts_itch_v1_7.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = jnx_jnxequities_pts_itch_v1_7.quantity.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Integer
  index, orderbook_id = jnx_jnxequities_pts_itch_v1_7.orderbook_id.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = jnx_jnxequities_pts_itch_v1_7.group.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = jnx_jnxequities_pts_itch_v1_7.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Added Without Attributes Message
jnx_jnxequities_pts_itch_v1_7.order_added_without_attributes_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.order_added_without_attributes_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v1_7.order_added_without_attributes_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v1_7.order_added_without_attributes_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v1_7.order_added_without_attributes_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Short Selling Price Restriction State Message: Short Selling Price Restriction State Message
-- indicates the current short selling price restriction state of an orderbook.

jnx_jnxequities_pts_itch_v1_7.short_selling_price_restriction_state_message = {}

-- Size: Short Selling Price Restriction State Message
jnx_jnxequities_pts_itch_v1_7.short_selling_price_restriction_state_message.size =
  jnx_jnxequities_pts_itch_v1_7.nanoseconds.size + 
  jnx_jnxequities_pts_itch_v1_7.orderbook_id.size + 
  jnx_jnxequities_pts_itch_v1_7.group.size + 
  jnx_jnxequities_pts_itch_v1_7.short_selling_state.size

-- Display: Short Selling Price Restriction State Message
jnx_jnxequities_pts_itch_v1_7.short_selling_price_restriction_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Short Selling Price Restriction State Message
jnx_jnxequities_pts_itch_v1_7.short_selling_price_restriction_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = jnx_jnxequities_pts_itch_v1_7.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Integer
  index, orderbook_id = jnx_jnxequities_pts_itch_v1_7.orderbook_id.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = jnx_jnxequities_pts_itch_v1_7.group.dissect(buffer, index, packet, parent)

  -- Short Selling State: Alpha
  index, short_selling_state = jnx_jnxequities_pts_itch_v1_7.short_selling_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Short Selling Price Restriction State Message
jnx_jnxequities_pts_itch_v1_7.short_selling_price_restriction_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.short_selling_price_restriction_state_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v1_7.short_selling_price_restriction_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v1_7.short_selling_price_restriction_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v1_7.short_selling_price_restriction_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading State Message: Trading State Message indicates the current trading state of an orderbook.

jnx_jnxequities_pts_itch_v1_7.trading_state_message = {}

-- Size: Trading State Message
jnx_jnxequities_pts_itch_v1_7.trading_state_message.size =
  jnx_jnxequities_pts_itch_v1_7.nanoseconds.size + 
  jnx_jnxequities_pts_itch_v1_7.orderbook_id.size + 
  jnx_jnxequities_pts_itch_v1_7.group.size + 
  jnx_jnxequities_pts_itch_v1_7.trading_state.size

-- Display: Trading State Message
jnx_jnxequities_pts_itch_v1_7.trading_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading State Message
jnx_jnxequities_pts_itch_v1_7.trading_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = jnx_jnxequities_pts_itch_v1_7.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Integer
  index, orderbook_id = jnx_jnxequities_pts_itch_v1_7.orderbook_id.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = jnx_jnxequities_pts_itch_v1_7.group.dissect(buffer, index, packet, parent)

  -- Trading State: Alpha
  index, trading_state = jnx_jnxequities_pts_itch_v1_7.trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading State Message
jnx_jnxequities_pts_itch_v1_7.trading_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.trading_state_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v1_7.trading_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v1_7.trading_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v1_7.trading_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Orderbook Directory Message: Orderbook Directory Messages provide information about orderbooks
-- available in the Japannext PTS execution system.

jnx_jnxequities_pts_itch_v1_7.orderbook_directory_message = {}

-- Size: Orderbook Directory Message
jnx_jnxequities_pts_itch_v1_7.orderbook_directory_message.size =
  jnx_jnxequities_pts_itch_v1_7.nanoseconds.size + 
  jnx_jnxequities_pts_itch_v1_7.orderbook_id.size + 
  jnx_jnxequities_pts_itch_v1_7.orderbook_code.size + 
  jnx_jnxequities_pts_itch_v1_7.group.size + 
  jnx_jnxequities_pts_itch_v1_7.round_lot_size.size + 
  jnx_jnxequities_pts_itch_v1_7.price_tick_size_table_id.size + 
  jnx_jnxequities_pts_itch_v1_7.price_decimals.size + 
  jnx_jnxequities_pts_itch_v1_7.upper_price_limit.size + 
  jnx_jnxequities_pts_itch_v1_7.lower_price_limit.size

-- Display: Orderbook Directory Message
jnx_jnxequities_pts_itch_v1_7.orderbook_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orderbook Directory Message
jnx_jnxequities_pts_itch_v1_7.orderbook_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = jnx_jnxequities_pts_itch_v1_7.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Integer
  index, orderbook_id = jnx_jnxequities_pts_itch_v1_7.orderbook_id.dissect(buffer, index, packet, parent)

  -- Orderbook Code: Alpha
  index, orderbook_code = jnx_jnxequities_pts_itch_v1_7.orderbook_code.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = jnx_jnxequities_pts_itch_v1_7.group.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Integer
  index, round_lot_size = jnx_jnxequities_pts_itch_v1_7.round_lot_size.dissect(buffer, index, packet, parent)

  -- Price Tick Size Table Id: Integer
  index, price_tick_size_table_id = jnx_jnxequities_pts_itch_v1_7.price_tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Price Decimals: Integer
  index, price_decimals = jnx_jnxequities_pts_itch_v1_7.price_decimals.dissect(buffer, index, packet, parent)

  -- Upper Price Limit: Integer
  index, upper_price_limit = jnx_jnxequities_pts_itch_v1_7.upper_price_limit.dissect(buffer, index, packet, parent)

  -- Lower Price Limit: Integer
  index, lower_price_limit = jnx_jnxequities_pts_itch_v1_7.lower_price_limit.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Orderbook Directory Message
jnx_jnxequities_pts_itch_v1_7.orderbook_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.orderbook_directory_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v1_7.orderbook_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v1_7.orderbook_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v1_7.orderbook_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Tick Size Message: Price Tick Size Messages define a set of price tick size tables.

jnx_jnxequities_pts_itch_v1_7.price_tick_size_message = {}

-- Size: Price Tick Size Message
jnx_jnxequities_pts_itch_v1_7.price_tick_size_message.size =
  jnx_jnxequities_pts_itch_v1_7.nanoseconds.size + 
  jnx_jnxequities_pts_itch_v1_7.price_tick_size_table_id.size + 
  jnx_jnxequities_pts_itch_v1_7.price_tick_size.size + 
  jnx_jnxequities_pts_itch_v1_7.price_start.size

-- Display: Price Tick Size Message
jnx_jnxequities_pts_itch_v1_7.price_tick_size_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Tick Size Message
jnx_jnxequities_pts_itch_v1_7.price_tick_size_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = jnx_jnxequities_pts_itch_v1_7.timestamp.dissect(buffer, index, packet, parent)

  -- Price Tick Size Table Id: Integer
  index, price_tick_size_table_id = jnx_jnxequities_pts_itch_v1_7.price_tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Price Tick Size: Integer
  index, price_tick_size = jnx_jnxequities_pts_itch_v1_7.price_tick_size.dissect(buffer, index, packet, parent)

  -- Price Start: Integer
  index, price_start = jnx_jnxequities_pts_itch_v1_7.price_start.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Tick Size Message
jnx_jnxequities_pts_itch_v1_7.price_tick_size_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.price_tick_size_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v1_7.price_tick_size_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v1_7.price_tick_size_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v1_7.price_tick_size_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: System Event Messages signal data feed, system and market events.

jnx_jnxequities_pts_itch_v1_7.system_event_message = {}

-- Size: System Event Message
jnx_jnxequities_pts_itch_v1_7.system_event_message.size =
  jnx_jnxequities_pts_itch_v1_7.nanoseconds.size + 
  jnx_jnxequities_pts_itch_v1_7.group.size + 
  jnx_jnxequities_pts_itch_v1_7.system_event.size

-- Display: System Event Message
jnx_jnxequities_pts_itch_v1_7.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
jnx_jnxequities_pts_itch_v1_7.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = jnx_jnxequities_pts_itch_v1_7.timestamp.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = jnx_jnxequities_pts_itch_v1_7.group.dissect(buffer, index, packet, parent)

  -- System Event: Alpha
  index, system_event = jnx_jnxequities_pts_itch_v1_7.system_event.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
jnx_jnxequities_pts_itch_v1_7.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.system_event_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v1_7.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v1_7.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v1_7.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Seconds Message: Reflects the number of seconds past midnight that the Timestamp message was
-- generated.

jnx_jnxequities_pts_itch_v1_7.seconds_message = {}

-- Size: Seconds Message
jnx_jnxequities_pts_itch_v1_7.seconds_message.size =
  jnx_jnxequities_pts_itch_v1_7.seconds.size

-- Display: Seconds Message
jnx_jnxequities_pts_itch_v1_7.seconds_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Seconds Message
jnx_jnxequities_pts_itch_v1_7.seconds_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = jnx_jnxequities_pts_itch_v1_7.seconds.dissect(buffer, index, packet, parent)

  -- Store Seconds Value
  jnx_jnxequities_pts_itch_v1_7.seconds.current = seconds

  if not packet.visited then
    jnx_jnxequities_pts_itch_v1_7.conversation.current.seconds.last = seconds
  end

  return index
end

-- Dissect: Seconds Message
jnx_jnxequities_pts_itch_v1_7.seconds_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.seconds_message, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v1_7.seconds_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v1_7.seconds_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v1_7.seconds_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Udp Payload: Branch

jnx_jnxequities_pts_itch_v1_7.udp_payload = {}

-- Dispatch: Udp Payload
jnx_jnxequities_pts_itch_v1_7.udp_payload.dispatch = {
  ["T"] = jnx_jnxequities_pts_itch_v1_7.seconds_message.dissect,
  ["S"] = jnx_jnxequities_pts_itch_v1_7.system_event_message.dissect,
  ["L"] = jnx_jnxequities_pts_itch_v1_7.price_tick_size_message.dissect,
  ["R"] = jnx_jnxequities_pts_itch_v1_7.orderbook_directory_message.dissect,
  ["H"] = jnx_jnxequities_pts_itch_v1_7.trading_state_message.dissect,
  ["Y"] = jnx_jnxequities_pts_itch_v1_7.short_selling_price_restriction_state_message.dissect,
  ["A"] = jnx_jnxequities_pts_itch_v1_7.order_added_without_attributes_message.dissect,
  ["F"] = jnx_jnxequities_pts_itch_v1_7.order_added_with_attributes_message.dissect,
  ["E"] = jnx_jnxequities_pts_itch_v1_7.order_executed_message.dissect,
  ["D"] = jnx_jnxequities_pts_itch_v1_7.order_deleted_message.dissect,
  ["U"] = jnx_jnxequities_pts_itch_v1_7.order_replaced_message.dissect,
}

-- Dissect: Udp Payload
jnx_jnxequities_pts_itch_v1_7.udp_payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = jnx_jnxequities_pts_itch_v1_7.udp_payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

jnx_jnxequities_pts_itch_v1_7.message_header = {}

-- Size: Message Header
jnx_jnxequities_pts_itch_v1_7.message_header.size =
  jnx_jnxequities_pts_itch_v1_7.message_length.size + 
  jnx_jnxequities_pts_itch_v1_7.message_type.size

-- Display: Message Header
jnx_jnxequities_pts_itch_v1_7.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
jnx_jnxequities_pts_itch_v1_7.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = jnx_jnxequities_pts_itch_v1_7.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 11 values
  index, message_type = jnx_jnxequities_pts_itch_v1_7.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
jnx_jnxequities_pts_itch_v1_7.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.message_header, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v1_7.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v1_7.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v1_7.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

jnx_jnxequities_pts_itch_v1_7.message = {}

-- Read runtime size of: Message
jnx_jnxequities_pts_itch_v1_7.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
jnx_jnxequities_pts_itch_v1_7.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
jnx_jnxequities_pts_itch_v1_7.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and jnx_jnxequities_pts_itch_v1_7.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.message_sequence_number, UInt64.new(jnx_jnxequities_pts_itch_v1_7.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = jnx_jnxequities_pts_itch_v1_7.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Udp Payload: Runtime Type with 11 branches
  index = jnx_jnxequities_pts_itch_v1_7.udp_payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
jnx_jnxequities_pts_itch_v1_7.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = jnx_jnxequities_pts_itch_v1_7.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.message, buffer(offset, 0))
    local current = jnx_jnxequities_pts_itch_v1_7.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = jnx_jnxequities_pts_itch_v1_7.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    jnx_jnxequities_pts_itch_v1_7.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

jnx_jnxequities_pts_itch_v1_7.end_of_session = {}

-- Display: End Of Session
jnx_jnxequities_pts_itch_v1_7.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
jnx_jnxequities_pts_itch_v1_7.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = jnx_jnxequities_pts_itch_v1_7.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

jnx_jnxequities_pts_itch_v1_7.heartbeat = {}

-- Display: Heartbeat
jnx_jnxequities_pts_itch_v1_7.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
jnx_jnxequities_pts_itch_v1_7.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = jnx_jnxequities_pts_itch_v1_7.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

jnx_jnxequities_pts_itch_v1_7.messages = {}

-- Dispatch: Messages
jnx_jnxequities_pts_itch_v1_7.messages.dispatch = {
  [0] = jnx_jnxequities_pts_itch_v1_7.heartbeat.dissect,
  [65535] = jnx_jnxequities_pts_itch_v1_7.end_of_session.dissect,
}

-- Dissect: Messages
jnx_jnxequities_pts_itch_v1_7.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = jnx_jnxequities_pts_itch_v1_7.messages.dispatch[message_count]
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
    offset = jnx_jnxequities_pts_itch_v1_7.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

jnx_jnxequities_pts_itch_v1_7.packet_header = {}

-- Size: Packet Header
jnx_jnxequities_pts_itch_v1_7.packet_header.size =
  jnx_jnxequities_pts_itch_v1_7.session.size + 
  jnx_jnxequities_pts_itch_v1_7.sequence_number.size + 
  jnx_jnxequities_pts_itch_v1_7.message_count.size

-- Display: Packet Header
jnx_jnxequities_pts_itch_v1_7.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
jnx_jnxequities_pts_itch_v1_7.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = jnx_jnxequities_pts_itch_v1_7.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = jnx_jnxequities_pts_itch_v1_7.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = jnx_jnxequities_pts_itch_v1_7.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  jnx_jnxequities_pts_itch_v1_7.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
jnx_jnxequities_pts_itch_v1_7.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.packet_header, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v1_7.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v1_7.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v1_7.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

jnx_jnxequities_pts_itch_v1_7.packet = {}

-- Verify required size of Udp packet
jnx_jnxequities_pts_itch_v1_7.packet.requiredsize = function(buffer)
  return buffer:len() >= jnx_jnxequities_pts_itch_v1_7.packet_header.size
end

-- Dissect Packet
jnx_jnxequities_pts_itch_v1_7.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = jnx_jnxequities_pts_itch_v1_7.conversation.data(packet)
  if not packet.visited then
    data.seconds.frames[packet.number] = data.seconds.last
  end
  jnx_jnxequities_pts_itch_v1_7.seconds.current = data.seconds.frames[packet.number]
  jnx_jnxequities_pts_itch_v1_7.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = jnx_jnxequities_pts_itch_v1_7.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = jnx_jnxequities_pts_itch_v1_7.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end

-- ***********************************************************************
-- End Of Session Packet: SoupBinTCP server signals end of session; client may now disconnect.
-- Carries no payload

jnx_jnxequities_pts_itch_v1_7.end_of_session_packet = {}

-- Display: End Of Session Packet
jnx_jnxequities_pts_itch_v1_7.end_of_session_packet.display = function(packet, parent, length)
  return "End Of Session Packet"
end


-- Dissect: End Of Session Packet
jnx_jnxequities_pts_itch_v1_7.end_of_session_packet.dissect = function(buffer, offset, packet, parent)
  local display = jnx_jnxequities_pts_itch_v1_7.end_of_session_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat Packet: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

jnx_jnxequities_pts_itch_v1_7.server_heartbeat_packet = {}

-- Display: Server Heartbeat Packet
jnx_jnxequities_pts_itch_v1_7.server_heartbeat_packet.display = function(packet, parent, length)
  return "Server Heartbeat Packet"
end


-- Dissect: Server Heartbeat Packet
jnx_jnxequities_pts_itch_v1_7.server_heartbeat_packet.dissect = function(buffer, offset, packet, parent)
  local display = jnx_jnxequities_pts_itch_v1_7.server_heartbeat_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

jnx_jnxequities_pts_itch_v1_7.sequenced_message = {}

-- Dispatch: Sequenced Message
jnx_jnxequities_pts_itch_v1_7.sequenced_message.dispatch = {
  ["T"] = jnx_jnxequities_pts_itch_v1_7.seconds_message.dissect,
  ["S"] = jnx_jnxequities_pts_itch_v1_7.system_event_message.dissect,
  ["L"] = jnx_jnxequities_pts_itch_v1_7.price_tick_size_message.dissect,
  ["R"] = jnx_jnxequities_pts_itch_v1_7.orderbook_directory_message.dissect,
  ["H"] = jnx_jnxequities_pts_itch_v1_7.trading_state_message.dissect,
  ["Y"] = jnx_jnxequities_pts_itch_v1_7.short_selling_price_restriction_state_message.dissect,
  ["A"] = jnx_jnxequities_pts_itch_v1_7.order_added_without_attributes_message.dissect,
  ["F"] = jnx_jnxequities_pts_itch_v1_7.order_added_with_attributes_message.dissect,
  ["E"] = jnx_jnxequities_pts_itch_v1_7.order_executed_message.dissect,
  ["D"] = jnx_jnxequities_pts_itch_v1_7.order_deleted_message.dissect,
  ["U"] = jnx_jnxequities_pts_itch_v1_7.order_replaced_message.dissect,
}

-- Dissect: Sequenced Message
jnx_jnxequities_pts_itch_v1_7.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = jnx_jnxequities_pts_itch_v1_7.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

jnx_jnxequities_pts_itch_v1_7.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
jnx_jnxequities_pts_itch_v1_7.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
jnx_jnxequities_pts_itch_v1_7.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
jnx_jnxequities_pts_itch_v1_7.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = jnx_jnxequities_pts_itch_v1_7.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(jnx_jnxequities_pts_itch_v1_7.accepted_sequence_number.current)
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
          local sequence = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if jnx_jnxequities_pts_itch_v1_7.stream_frame ~= packet.number or jnx_jnxequities_pts_itch_v1_7.stream_occurrence >= #memo then
          jnx_jnxequities_pts_itch_v1_7.stream_frame = packet.number
          jnx_jnxequities_pts_itch_v1_7.stream_occurrence = 0
        end
        jnx_jnxequities_pts_itch_v1_7.stream_occurrence = jnx_jnxequities_pts_itch_v1_7.stream_occurrence + 1
        local value = memo[jnx_jnxequities_pts_itch_v1_7.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 11 values
  index, sequenced_message_type = jnx_jnxequities_pts_itch_v1_7.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 11 branches
  index = jnx_jnxequities_pts_itch_v1_7.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
jnx_jnxequities_pts_itch_v1_7.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = jnx_jnxequities_pts_itch_v1_7.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.sequenced_data_packet, buffer(offset, 0))
    local current = jnx_jnxequities_pts_itch_v1_7.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = jnx_jnxequities_pts_itch_v1_7.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    jnx_jnxequities_pts_itch_v1_7.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

jnx_jnxequities_pts_itch_v1_7.login_rejected_packet = {}

-- Size: Login Rejected Packet
jnx_jnxequities_pts_itch_v1_7.login_rejected_packet.size =
  jnx_jnxequities_pts_itch_v1_7.reject_reason_code.size

-- Display: Login Rejected Packet
jnx_jnxequities_pts_itch_v1_7.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
jnx_jnxequities_pts_itch_v1_7.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = jnx_jnxequities_pts_itch_v1_7.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
jnx_jnxequities_pts_itch_v1_7.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.login_rejected_packet, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v1_7.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v1_7.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v1_7.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

jnx_jnxequities_pts_itch_v1_7.login_accepted_packet = {}

-- Size: Login Accepted Packet
jnx_jnxequities_pts_itch_v1_7.login_accepted_packet.size =
  jnx_jnxequities_pts_itch_v1_7.accepted_session.size + 
  jnx_jnxequities_pts_itch_v1_7.accepted_sequence_number.size

-- Display: Login Accepted Packet
jnx_jnxequities_pts_itch_v1_7.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
jnx_jnxequities_pts_itch_v1_7.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = jnx_jnxequities_pts_itch_v1_7.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = jnx_jnxequities_pts_itch_v1_7.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  jnx_jnxequities_pts_itch_v1_7.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    jnx_jnxequities_pts_itch_v1_7.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
jnx_jnxequities_pts_itch_v1_7.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.login_accepted_packet, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v1_7.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v1_7.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v1_7.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

jnx_jnxequities_pts_itch_v1_7.debug_packet = {}

-- Calculate size of: Debug Packet
jnx_jnxequities_pts_itch_v1_7.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
jnx_jnxequities_pts_itch_v1_7.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
jnx_jnxequities_pts_itch_v1_7.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = jnx_jnxequities_pts_itch_v1_7.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
jnx_jnxequities_pts_itch_v1_7.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.debug_packet, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v1_7.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v1_7.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v1_7.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

jnx_jnxequities_pts_itch_v1_7.server_payload = {}

-- Dispatch: Server Payload
jnx_jnxequities_pts_itch_v1_7.server_payload.dispatch = {
  ["+"] = jnx_jnxequities_pts_itch_v1_7.debug_packet.dissect,
  ["A"] = jnx_jnxequities_pts_itch_v1_7.login_accepted_packet.dissect,
  ["J"] = jnx_jnxequities_pts_itch_v1_7.login_rejected_packet.dissect,
  ["S"] = jnx_jnxequities_pts_itch_v1_7.sequenced_data_packet.dissect,
  ["H"] = jnx_jnxequities_pts_itch_v1_7.server_heartbeat_packet.dissect,
  ["Z"] = jnx_jnxequities_pts_itch_v1_7.end_of_session_packet.dissect,
}

-- Dissect: Server Payload
jnx_jnxequities_pts_itch_v1_7.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = jnx_jnxequities_pts_itch_v1_7.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: Packet header of a packet sent by the server

jnx_jnxequities_pts_itch_v1_7.server_packet_header = {}

-- Size: Server Packet Header
jnx_jnxequities_pts_itch_v1_7.server_packet_header.size =
  jnx_jnxequities_pts_itch_v1_7.packet_length.size + 
  jnx_jnxequities_pts_itch_v1_7.server_packet_type.size

-- Display: Server Packet Header
jnx_jnxequities_pts_itch_v1_7.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
jnx_jnxequities_pts_itch_v1_7.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = jnx_jnxequities_pts_itch_v1_7.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = jnx_jnxequities_pts_itch_v1_7.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
jnx_jnxequities_pts_itch_v1_7.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.server_packet_header, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v1_7.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v1_7.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v1_7.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

jnx_jnxequities_pts_itch_v1_7.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
jnx_jnxequities_pts_itch_v1_7.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
jnx_jnxequities_pts_itch_v1_7.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = jnx_jnxequities_pts_itch_v1_7.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = jnx_jnxequities_pts_itch_v1_7.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
jnx_jnxequities_pts_itch_v1_7.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(jnx_jnxequities_pts_itch_v1_7.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_jnx_jnxequities_pts_itch_v1_7.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_jnx_jnxequities_pts_itch_v1_7.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = jnx_jnxequities_pts_itch_v1_7.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(jnx_jnxequities_pts_itch_v1_7.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_jnx_jnxequities_pts_itch_v1_7.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_jnx_jnxequities_pts_itch_v1_7.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < jnx_jnxequities_pts_itch_v1_7.server_packet_header.size then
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

jnx_jnxequities_pts_itch_v1_7.server_packet = {}

-- Verify required size of Tcp packet
jnx_jnxequities_pts_itch_v1_7.server_packet.requiredsize = function(buffer)
  return buffer:len() >= jnx_jnxequities_pts_itch_v1_7.server_packet_header.size
end

-- Dissect Server Packet
jnx_jnxequities_pts_itch_v1_7.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = jnx_jnxequities_pts_itch_v1_7.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
    data.seconds.frames[packet.number] = data.seconds.last
  end
  jnx_jnxequities_pts_itch_v1_7.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  jnx_jnxequities_pts_itch_v1_7.seconds.current = data.seconds.frames[packet.number]
  jnx_jnxequities_pts_itch_v1_7.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_jnx_jnxequities_pts_itch_v1_7.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = jnx_jnxequities_pts_itch_v1_7.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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

jnx_jnxequities_pts_itch_v1_7.logout_request_packet = {}

-- Display: Logout Request Packet
jnx_jnxequities_pts_itch_v1_7.logout_request_packet.display = function(packet, parent, length)
  return "Logout Request Packet"
end


-- Dissect: Logout Request Packet
jnx_jnxequities_pts_itch_v1_7.logout_request_packet.dissect = function(buffer, offset, packet, parent)
  local display = jnx_jnxequities_pts_itch_v1_7.logout_request_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat Packet: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

jnx_jnxequities_pts_itch_v1_7.client_heartbeat_packet = {}

-- Display: Client Heartbeat Packet
jnx_jnxequities_pts_itch_v1_7.client_heartbeat_packet.display = function(packet, parent, length)
  return "Client Heartbeat Packet"
end


-- Dissect: Client Heartbeat Packet
jnx_jnxequities_pts_itch_v1_7.client_heartbeat_packet.dissect = function(buffer, offset, packet, parent)
  local display = jnx_jnxequities_pts_itch_v1_7.client_heartbeat_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

jnx_jnxequities_pts_itch_v1_7.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
jnx_jnxequities_pts_itch_v1_7.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
jnx_jnxequities_pts_itch_v1_7.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
jnx_jnxequities_pts_itch_v1_7.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String
  index, unsequenced_message_type = jnx_jnxequities_pts_itch_v1_7.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Unsequenced Message
  local size_of_unsequenced_message = packet_length - 2

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = jnx_jnxequities_pts_itch_v1_7.unsequenced_message.dissect(buffer, index, packet, parent, size_of_unsequenced_message)

  return index
end

-- Dissect: Unsequenced Data Packet
jnx_jnxequities_pts_itch_v1_7.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = jnx_jnxequities_pts_itch_v1_7.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = jnx_jnxequities_pts_itch_v1_7.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = jnx_jnxequities_pts_itch_v1_7.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    jnx_jnxequities_pts_itch_v1_7.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

jnx_jnxequities_pts_itch_v1_7.login_request_packet = {}

-- Size: Login Request Packet
jnx_jnxequities_pts_itch_v1_7.login_request_packet.size =
  jnx_jnxequities_pts_itch_v1_7.username.size + 
  jnx_jnxequities_pts_itch_v1_7.password.size + 
  jnx_jnxequities_pts_itch_v1_7.requested_session.size + 
  jnx_jnxequities_pts_itch_v1_7.requested_sequence_number.size

-- Display: Login Request Packet
jnx_jnxequities_pts_itch_v1_7.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
jnx_jnxequities_pts_itch_v1_7.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = jnx_jnxequities_pts_itch_v1_7.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = jnx_jnxequities_pts_itch_v1_7.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = jnx_jnxequities_pts_itch_v1_7.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = jnx_jnxequities_pts_itch_v1_7.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
jnx_jnxequities_pts_itch_v1_7.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.login_request_packet, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v1_7.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v1_7.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v1_7.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

jnx_jnxequities_pts_itch_v1_7.client_payload = {}

-- Dispatch: Client Payload
jnx_jnxequities_pts_itch_v1_7.client_payload.dispatch = {
  ["+"] = jnx_jnxequities_pts_itch_v1_7.debug_packet.dissect,
  ["L"] = jnx_jnxequities_pts_itch_v1_7.login_request_packet.dissect,
  ["U"] = jnx_jnxequities_pts_itch_v1_7.unsequenced_data_packet.dissect,
  ["R"] = jnx_jnxequities_pts_itch_v1_7.client_heartbeat_packet.dissect,
  ["O"] = jnx_jnxequities_pts_itch_v1_7.logout_request_packet.dissect,
}

-- Dissect: Client Payload
jnx_jnxequities_pts_itch_v1_7.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = jnx_jnxequities_pts_itch_v1_7.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: Packet header of a packet sent by the client

jnx_jnxequities_pts_itch_v1_7.client_packet_header = {}

-- Size: Client Packet Header
jnx_jnxequities_pts_itch_v1_7.client_packet_header.size =
  jnx_jnxequities_pts_itch_v1_7.packet_length.size + 
  jnx_jnxequities_pts_itch_v1_7.client_packet_type.size

-- Display: Client Packet Header
jnx_jnxequities_pts_itch_v1_7.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
jnx_jnxequities_pts_itch_v1_7.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = jnx_jnxequities_pts_itch_v1_7.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = jnx_jnxequities_pts_itch_v1_7.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
jnx_jnxequities_pts_itch_v1_7.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.client_packet_header, buffer(offset, 0))
    local index = jnx_jnxequities_pts_itch_v1_7.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jnx_jnxequities_pts_itch_v1_7.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jnx_jnxequities_pts_itch_v1_7.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

jnx_jnxequities_pts_itch_v1_7.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
jnx_jnxequities_pts_itch_v1_7.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
jnx_jnxequities_pts_itch_v1_7.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = jnx_jnxequities_pts_itch_v1_7.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = jnx_jnxequities_pts_itch_v1_7.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
jnx_jnxequities_pts_itch_v1_7.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(jnx_jnxequities_pts_itch_v1_7.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_jnx_jnxequities_pts_itch_v1_7.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_jnx_jnxequities_pts_itch_v1_7.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = jnx_jnxequities_pts_itch_v1_7.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(jnx_jnxequities_pts_itch_v1_7.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_jnx_jnxequities_pts_itch_v1_7.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_jnx_jnxequities_pts_itch_v1_7.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < jnx_jnxequities_pts_itch_v1_7.client_packet_header.size then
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

jnx_jnxequities_pts_itch_v1_7.client_packet = {}

-- Verify required size of Tcp packet
jnx_jnxequities_pts_itch_v1_7.client_packet.requiredsize = function(buffer)
  return buffer:len() >= jnx_jnxequities_pts_itch_v1_7.client_packet_header.size
end

-- Dissect Client Packet
jnx_jnxequities_pts_itch_v1_7.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_jnx_jnxequities_pts_itch_v1_7.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = jnx_jnxequities_pts_itch_v1_7.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_jnx_jnxequities_pts_itch_v1_7.init()
  jnx_jnxequities_pts_itch_v1_7.accepted_sequence_number.current = nil
  jnx_jnxequities_pts_itch_v1_7.seconds.current = nil
  jnx_jnxequities_pts_itch_v1_7.conversation.current = nil
  jnx_jnxequities_pts_itch_v1_7.conversation.flows = {}
end

-- Connection roles for Jnx JnxEquities Pts Itch 1.7: Client is the initiator, Server is the acceptor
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
jnx_jnxequities_pts_itch_v1_7.role = function(packet, buffer)
  if omi_jnx_jnxequities_pts_itch_v1_7.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_jnx_jnxequities_pts_itch_v1_7.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_jnx_jnxequities_pts_itch_v1_7.prefs.acceptor_port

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

  if omi_jnx_jnxequities_pts_itch_v1_7.prefs.swap_sides then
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
jnx_jnxequities_pts_itch_v1_7.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Jnx JnxEquities Pts Itch 1.7
function omi_jnx_jnxequities_pts_itch_v1_7.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_jnx_jnxequities_pts_itch_v1_7.name

  if packet.port_type == 2 then
    local role = jnx_jnxequities_pts_itch_v1_7.role(packet, buffer)

    if role == "initiator" then
      -- Dissect protocol
      local protocol = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7, buffer(), omi_jnx_jnxequities_pts_itch_v1_7.description, "("..buffer:len().." Bytes)")
      return jnx_jnxequities_pts_itch_v1_7.client_packet.dissect(buffer, packet, protocol)
    end

    -- Dissect protocol
    local protocol = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7, buffer(), omi_jnx_jnxequities_pts_itch_v1_7.description, "("..buffer:len().." Bytes)")
    return jnx_jnxequities_pts_itch_v1_7.server_packet.dissect(buffer, packet, protocol)
  end

  if packet.port_type == 3 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_jnx_jnxequities_pts_itch_v1_7, buffer(), omi_jnx_jnxequities_pts_itch_v1_7.description, "("..buffer:len().." Bytes)")
    return jnx_jnxequities_pts_itch_v1_7.packet.dissect(buffer, packet, protocol)
  end
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
jnx_jnxequities_pts_itch_v1_7.client_packet.fingerprint = function(buffer)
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
jnx_jnxequities_pts_itch_v1_7.server_packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for Jnx JnxEquities Pts Itch 1.7 (Tcp)
local function omi_jnx_jnxequities_pts_itch_v1_7_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not jnx_jnxequities_pts_itch_v1_7.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not jnx_jnxequities_pts_itch_v1_7.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_jnx_jnxequities_pts_itch_v1_7
  omi_jnx_jnxequities_pts_itch_v1_7.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Jnx JnxEquities Pts Itch 1.7 (Tcp)
local function omi_jnx_jnxequities_pts_itch_v1_7_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not jnx_jnxequities_pts_itch_v1_7.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not jnx_jnxequities_pts_itch_v1_7.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_jnx_jnxequities_pts_itch_v1_7
  omi_jnx_jnxequities_pts_itch_v1_7.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Jnx JnxEquities Pts Itch 1.7 (Udp)
local function omi_jnx_jnxequities_pts_itch_v1_7_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not jnx_jnxequities_pts_itch_v1_7.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_jnx_jnxequities_pts_itch_v1_7
  omi_jnx_jnxequities_pts_itch_v1_7.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Jnx JnxEquities Pts Itch 1.7 (Tcp): apply the heuristic of the sender's connection role
local function omi_jnx_jnxequities_pts_itch_v1_7_tcp_heuristic(buffer, packet, parent)
  local role = jnx_jnxequities_pts_itch_v1_7.role(packet)
  local initiator = omi_jnx_jnxequities_pts_itch_v1_7_tcp_initiator_heuristic
  local acceptor = omi_jnx_jnxequities_pts_itch_v1_7_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  jnx_jnxequities_pts_itch_v1_7.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  jnx_jnxequities_pts_itch_v1_7.swap(packet)

  return false
end

-- Register Heuristics for Jnx JnxEquities Pts Itch 1.7
omi_jnx_jnxequities_pts_itch_v1_7:register_heuristic("tcp", omi_jnx_jnxequities_pts_itch_v1_7_tcp_heuristic)
omi_jnx_jnxequities_pts_itch_v1_7:register_heuristic("udp", omi_jnx_jnxequities_pts_itch_v1_7_udp_heuristic)

-- Register Jnx JnxEquities Pts Itch 1.7 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_jnx_jnxequities_pts_itch_v1_7)

-- Register Jnx JnxEquities Pts Itch 1.7 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_jnx_jnxequities_pts_itch_v1_7)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Japannext Securities
--   Version: 1.7
--   Date: Wednesday, November 1, 2023
--   Specification: Japannext_PTS_ITCH_Equities_v1.7.pdf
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
