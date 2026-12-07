-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Odx OdxSecurityToken Pts Itch 1.0 Protocol
local omi_odx_odxsecuritytoken_pts_itch_v1_0 = Proto("Omi.Odx.OdxSecurityToken.Pts.Itch.v1.0", "Odx OdxSecurityToken Pts Itch 1.0")

-- Protocol table
local odx_odxsecuritytoken_pts_itch_v1_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Odx OdxSecurityToken Pts Itch 1.0 Fields
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "odx.odxsecuritytoken.pts.itch.v1.0.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.accepted_session = ProtoField.new("Accepted Session", "odx.odxsecuritytoken.pts.itch.v1.0.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.attention_flag = ProtoField.new("Attention Flag", "odx.odxsecuritytoken.pts.itch.v1.0.attentionflag", ftypes.STRING, nil, nil, nil, "Security under supervision.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.buy_sell_indicator = ProtoField.new("Buy Sell Indicator", "odx.odxsecuritytoken.pts.itch.v1.0.buysellindicator", ftypes.STRING, nil, nil, nil, "Side of the order. Ignore if reference price message.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.client_packet_type = ProtoField.new("Packet Type", "odx.odxsecuritytoken.pts.itch.v1.0.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.debug_text = ProtoField.new("Debug Text", "odx.odxsecuritytoken.pts.itch.v1.0.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.equilibrium_price = ProtoField.new("Equilibrium Price", "odx.odxsecuritytoken.pts.itch.v1.0.equilibriumprice", ftypes.DOUBLE, nil, nil, nil, "Equilibrium Price. 7FFFFFFF hex = no price available.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.exchange_symbol = ProtoField.new("Exchange Symbol", "odx.odxsecuritytoken.pts.itch.v1.0.exchangesymbol", ftypes.STRING, nil, nil, nil, "Exchange Symbol.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.executed_quantity = ProtoField.new("Executed Quantity", "odx.odxsecuritytoken.pts.itch.v1.0.executedquantity", ftypes.UINT32, nil, nil, nil, "Number of shares executed.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.group = ProtoField.new("Group", "odx.odxsecuritytoken.pts.itch.v1.0.group", ftypes.STRING, nil, nil, nil, "Orderbook group identifier. Blank if system wide event.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.lower_price_limit = ProtoField.new("Lower Price Limit", "odx.odxsecuritytoken.pts.itch.v1.0.lowerpricelimit", ftypes.DOUBLE, nil, nil, nil, "Minimum tradable price.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.match_number = ProtoField.new("Match Number", "odx.odxsecuritytoken.pts.itch.v1.0.matchnumber", ftypes.UINT64, nil, nil, nil, "Reference number of the match.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.nanoseconds = ProtoField.new("Nanoseconds", "odx.odxsecuritytoken.pts.itch.v1.0.nanoseconds", ftypes.UINT32, nil, nil, nil, "Number of nanoseconds since last Timestamp Seconds Message.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.new_order_number = ProtoField.new("New Order Number", "odx.odxsecuritytoken.pts.itch.v1.0.newordernumber", ftypes.UINT64, nil, nil, nil, "Reference number of the replaced order.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.occurred_as_cross = ProtoField.new("Occurred As Cross", "odx.odxsecuritytoken.pts.itch.v1.0.occurredascross", ftypes.STRING, nil, nil, nil, "Y = trade occurred at the cross.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.order_number = ProtoField.new("Order Number", "odx.odxsecuritytoken.pts.itch.v1.0.ordernumber", ftypes.UINT64, nil, nil, nil, "Reference number of the accepted order. Zero indicates reference price message.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.orderbook_code = ProtoField.new("Orderbook Code", "odx.odxsecuritytoken.pts.itch.v1.0.orderbookcode", ftypes.STRING, nil, nil, nil, "International Securities Identification Number (ISIN).")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.orderbook_id = ProtoField.new("Orderbook Id", "odx.odxsecuritytoken.pts.itch.v1.0.orderbookid", ftypes.STRING, nil, nil, nil, "Orderbook ID.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.original_order_number = ProtoField.new("Original Order Number", "odx.odxsecuritytoken.pts.itch.v1.0.originalordernumber", ftypes.UINT64, nil, nil, nil, "Reference number of the original order.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.packet_length = ProtoField.new("Packet Length", "odx.odxsecuritytoken.pts.itch.v1.0.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.password = ProtoField.new("Password", "odx.odxsecuritytoken.pts.itch.v1.0.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.price = ProtoField.new("Price", "odx.odxsecuritytoken.pts.itch.v1.0.price", ftypes.DOUBLE, nil, nil, nil, "Price of the order. 7FFFFFFF hex = market order. Reference Price if zero in Order Number.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.price_decimals = ProtoField.new("Price Decimals", "odx.odxsecuritytoken.pts.itch.v1.0.pricedecimals", ftypes.UINT32, nil, nil, nil, "Number of decimal places in price fields. Value is 2.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.price_start = ProtoField.new("Price Start", "odx.odxsecuritytoken.pts.itch.v1.0.pricestart", ftypes.DOUBLE, nil, nil, nil, "Start of price range for this price tick size.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.price_tick_size = ProtoField.new("Price Tick Size", "odx.odxsecuritytoken.pts.itch.v1.0.priceticksize", ftypes.DOUBLE, nil, nil, nil, "Price tick size.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.price_tick_size_table_id = ProtoField.new("Price Tick Size Table Id", "odx.odxsecuritytoken.pts.itch.v1.0.priceticksizetableid", ftypes.UINT32, nil, nil, nil, "Price tick size table identifier.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.quantity = ProtoField.new("Quantity", "odx.odxsecuritytoken.pts.itch.v1.0.quantity", ftypes.UINT32, nil, nil, nil, "Total number of shares added to the book. Ignore if reference price message.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "odx.odxsecuritytoken.pts.itch.v1.0.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "odx.odxsecuritytoken.pts.itch.v1.0.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.requested_session = ProtoField.new("Requested Session", "odx.odxsecuritytoken.pts.itch.v1.0.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.restriction_of_market_order = ProtoField.new("Restriction Of Market Order", "odx.odxsecuritytoken.pts.itch.v1.0.restrictionofmarketorder", ftypes.STRING, nil, nil, nil, "Restriction of Market Order.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.round_lot_size = ProtoField.new("Round Lot Size", "odx.odxsecuritytoken.pts.itch.v1.0.roundlotsize", ftypes.UINT32, nil, nil, nil, "Number of shares that represent a round lot.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.seconds = ProtoField.new("Seconds", "odx.odxsecuritytoken.pts.itch.v1.0.seconds", ftypes.UINT32, nil, nil, nil, "Number of seconds since midnight.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "odx.odxsecuritytoken.pts.itch.v1.0.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.server_packet_type = ProtoField.new("Packet Type", "odx.odxsecuritytoken.pts.itch.v1.0.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.state_name = ProtoField.new("State Name", "odx.odxsecuritytoken.pts.itch.v1.0.statename", ftypes.STRING, nil, nil, nil, "Name of Orderbook State.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.system_event = ProtoField.new("System Event", "odx.odxsecuritytoken.pts.itch.v1.0.systemevent", ftypes.STRING, nil, nil, nil, "System event code.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.termination_flag = ProtoField.new("Termination Flag", "odx.odxsecuritytoken.pts.itch.v1.0.terminationflag", ftypes.STRING, nil, nil, nil, "Security to be delisted.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.trade_price = ProtoField.new("Trade Price", "odx.odxsecuritytoken.pts.itch.v1.0.tradeprice", ftypes.DOUBLE, nil, nil, nil, "Trade Price.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.trading_state = ProtoField.new("Trading State", "odx.odxsecuritytoken.pts.itch.v1.0.tradingstate", ftypes.STRING, nil, nil, nil, "Current trading state.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "odx.odxsecuritytoken.pts.itch.v1.0.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "The unsequenced (client to server) message carried by the packet, opaque bytes unless an application source dispatches it")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "odx.odxsecuritytoken.pts.itch.v1.0.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.upper_price_limit = ProtoField.new("Upper Price Limit", "odx.odxsecuritytoken.pts.itch.v1.0.upperpricelimit", ftypes.DOUBLE, nil, nil, nil, "Maximum tradable price.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.username = ProtoField.new("Username", "odx.odxsecuritytoken.pts.itch.v1.0.username", ftypes.STRING, nil, nil, nil, "Session username")

-- Odx OdxSecurityToken Pts Itch 1.0 Framing
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.client_packet = ProtoField.new("Packet", "odx.odxsecuritytoken.pts.itch.v1.0.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.client_packet_header = ProtoField.new("Packet Header", "odx.odxsecuritytoken.pts.itch.v1.0.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "odx.odxsecuritytoken.pts.itch.v1.0.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.server_packet = ProtoField.new("Packet", "odx.odxsecuritytoken.pts.itch.v1.0.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.server_packet_header = ProtoField.new("Packet Header", "odx.odxsecuritytoken.pts.itch.v1.0.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "odx.odxsecuritytoken.pts.itch.v1.0.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Odx OdxSecurityToken Pts 1.0 Session Messages
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "odx.odxsecuritytoken.pts.itch.v1.0.clientheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.debug_packet = ProtoField.new("Debug Packet", "odx.odxsecuritytoken.pts.itch.v1.0.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.end_of_session = ProtoField.new("End Of Session", "odx.odxsecuritytoken.pts.itch.v1.0.endofsession", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "odx.odxsecuritytoken.pts.itch.v1.0.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "odx.odxsecuritytoken.pts.itch.v1.0.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.login_request_packet = ProtoField.new("Login Request Packet", "odx.odxsecuritytoken.pts.itch.v1.0.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.logout_request = ProtoField.new("Logout Request", "odx.odxsecuritytoken.pts.itch.v1.0.logoutrequest", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "odx.odxsecuritytoken.pts.itch.v1.0.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "odx.odxsecuritytoken.pts.itch.v1.0.serverheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "odx.odxsecuritytoken.pts.itch.v1.0.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Odx OdxSecurityToken Pts 1.0 Application Messages
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.equilibrium_price_update_message = ProtoField.new("Equilibrium Price Update Message", "odx.odxsecuritytoken.pts.itch.v1.0.equilibriumpriceupdatemessage", ftypes.STRING, nil, nil, nil, "The Equilibrium Price Update Message is used to communicate the equilibrium price of an orderbook during an auction period.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.order_added_message = ProtoField.new("Order Added Message", "odx.odxsecuritytoken.pts.itch.v1.0.orderaddedmessage", ftypes.STRING, nil, nil, nil, "An Order Added Message is generated each time a new order is accepted by the ODX PTS execution system.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.order_book_state_message = ProtoField.new("Order Book State Message", "odx.odxsecuritytoken.pts.itch.v1.0.orderbookstatemessage", ftypes.STRING, nil, nil, nil, "The Order Book State Message is used to communicate the state of an orderbook.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.order_deleted_message = ProtoField.new("Order Deleted Message", "odx.odxsecuritytoken.pts.itch.v1.0.orderdeletedmessage", ftypes.STRING, nil, nil, nil, "An Order Deleted Message is sent whenever an order on the book is cancelled.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.order_executed_with_price_message = ProtoField.new("Order Executed With Price Message", "odx.odxsecuritytoken.pts.itch.v1.0.orderexecutedwithpricemessage", ftypes.STRING, nil, nil, nil, "An Order Executed with Price Message is sent whenever an order on the book is executed in whole or in part with a specific trade price.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.order_replaced_message = ProtoField.new("Order Replaced Message", "odx.odxsecuritytoken.pts.itch.v1.0.orderreplacedmessage", ftypes.STRING, nil, nil, nil, "An Order Replaced Message is sent whenever an order on the book is replaced.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.orderbook_directory_message = ProtoField.new("Orderbook Directory Message", "odx.odxsecuritytoken.pts.itch.v1.0.orderbookdirectorymessage", ftypes.STRING, nil, nil, nil, "The Orderbook Directory Message is used to disseminate orderbook information for all active orderbooks.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.price_tick_size_message = ProtoField.new("Price Tick Size Message", "odx.odxsecuritytoken.pts.itch.v1.0.priceticksizemessage", ftypes.STRING, nil, nil, nil, "The Price Tick Size Message is used to communicate tick size information for a given price range.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.seconds_message = ProtoField.new("Seconds Message", "odx.odxsecuritytoken.pts.itch.v1.0.secondsmessage", ftypes.STRING, nil, nil, nil, "Reflects the number of seconds past midnight.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.system_event_message = ProtoField.new("System Event Message", "odx.odxsecuritytoken.pts.itch.v1.0.systemeventmessage", ftypes.STRING, nil, nil, nil, "System Event Messages signal data feed, system and market events.")
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.trading_state_message = ProtoField.new("Trading State Message", "odx.odxsecuritytoken.pts.itch.v1.0.tradingstatemessage", ftypes.STRING, nil, nil, nil, "The Trading State Message is used to indicate the current trading state of an orderbook.")

-- Odx OdxSecurityToken Pts Itch 1.0 Generated Fields
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "odx.odxsecuritytoken.pts.itch.v1.0.sequenceddatapacketsequencenumber", ftypes.UINT64)
omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.timestamp = ProtoField.new("Timestamp", "odx.odxsecuritytoken.pts.itch.v1.0.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_odx_odxsecuritytoken_pts_itch_v1_0.experts.not_a_number = ProtoExpert.new("odx.odxsecuritytoken.pts.itch.v1.0.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_odx_odxsecuritytoken_pts_itch_v1_0.experts.undecoded = ProtoExpert.new("odx.odxsecuritytoken.pts.itch.v1.0.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_odx_odxsecuritytoken_pts_itch_v1_0.experts.trailing_bytes = ProtoExpert.new("odx.odxsecuritytoken.pts.itch.v1.0.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_odx_odxsecuritytoken_pts_itch_v1_0.experts.packet_length_too_small = ProtoExpert.new("odx.odxsecuritytoken.pts.itch.v1.0.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Odx OdxSecurityToken Pts Itch 1.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
odx_odxsecuritytoken_pts_itch_v1_0.timestamp_format = 3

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

-- Odx OdxSecurityToken Pts Itch 1.0 Element Dissection Options
show.structs = true
show.headers = true
show.session_messages = true
show.application_messages = true
show.sequences = true

-- Register Odx OdxSecurityToken Pts Itch 1.0 Show Options
omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.show_application_messages then
    show.application_messages = omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.show_application_messages
  end
  if show.headers ~= omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.show_headers then
    show.headers = omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.show_headers
  end
  if show.session_messages ~= omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.show_session_messages then
    show.session_messages = omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.show_session_messages
  end
  if show.structs ~= omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.show_structs then
    show.structs = omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.show_structs
  end
  if show.sequences ~= omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.show_sequences then
    show.sequences = omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.show_sequences
  end
  if odx_odxsecuritytoken_pts_itch_v1_0.timestamp_format ~= omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.timestamp_format then
    odx_odxsecuritytoken_pts_itch_v1_0.timestamp_format = omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.timestamp_format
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
odx_odxsecuritytoken_pts_itch_v1_0.conversation = {}
odx_odxsecuritytoken_pts_itch_v1_0.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
odx_odxsecuritytoken_pts_itch_v1_0.stream_frame = nil
odx_odxsecuritytoken_pts_itch_v1_0.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
odx_odxsecuritytoken_pts_itch_v1_0.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
odx_odxsecuritytoken_pts_itch_v1_0.conversation.data = function(packet)
  local key = odx_odxsecuritytoken_pts_itch_v1_0.conversation.key(packet)
  local data = odx_odxsecuritytoken_pts_itch_v1_0.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, seconds = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    odx_odxsecuritytoken_pts_itch_v1_0.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
odx_odxsecuritytoken_pts_itch_v1_0.conversation.current = nil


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
-- Odx OdxSecurityToken Pts Itch 1.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

odx_odxsecuritytoken_pts_itch_v1_0.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
odx_odxsecuritytoken_pts_itch_v1_0.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
odx_odxsecuritytoken_pts_itch_v1_0.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
odx_odxsecuritytoken_pts_itch_v1_0.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_odx_odxsecuritytoken_pts_itch_v1_0.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = odx_odxsecuritytoken_pts_itch_v1_0.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

odx_odxsecuritytoken_pts_itch_v1_0.accepted_session = {}

-- Size: Accepted Session
odx_odxsecuritytoken_pts_itch_v1_0.accepted_session.size = 10

-- Display: Accepted Session
odx_odxsecuritytoken_pts_itch_v1_0.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
odx_odxsecuritytoken_pts_itch_v1_0.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = odx_odxsecuritytoken_pts_itch_v1_0.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Attention Flag: Security under supervision.

odx_odxsecuritytoken_pts_itch_v1_0.attention_flag = {}

-- Size: Attention Flag
odx_odxsecuritytoken_pts_itch_v1_0.attention_flag.size = 1

-- Parse: Attention Flag
odx_odxsecuritytoken_pts_itch_v1_0.attention_flag.parse = TvbRange.string

-- Display: Attention Flag
odx_odxsecuritytoken_pts_itch_v1_0.attention_flag.labels = {
  ["Y"] = "Attention Flag: True (Y)",
  ["N"] = "Attention Flag: False (N)",
}

odx_odxsecuritytoken_pts_itch_v1_0.attention_flag.display = function(value)
  return odx_odxsecuritytoken_pts_itch_v1_0.attention_flag.labels[value] or "Attention Flag: Unknown("..value..")"
end

-- Dissect: Attention Flag
odx_odxsecuritytoken_pts_itch_v1_0.attention_flag.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.attention_flag.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.attention_flag.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.attention_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.attention_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Sell Indicator: Side of the order. Ignore if reference price message.

odx_odxsecuritytoken_pts_itch_v1_0.buy_sell_indicator = {}

-- Size: Buy Sell Indicator
odx_odxsecuritytoken_pts_itch_v1_0.buy_sell_indicator.size = 1

-- Parse: Buy Sell Indicator
odx_odxsecuritytoken_pts_itch_v1_0.buy_sell_indicator.parse = TvbRange.string

-- Display: Buy Sell Indicator
odx_odxsecuritytoken_pts_itch_v1_0.buy_sell_indicator.labels = {
  ["B"] = "Buy Sell Indicator: Buy (B)",
  ["S"] = "Buy Sell Indicator: Sell (S)",
}

odx_odxsecuritytoken_pts_itch_v1_0.buy_sell_indicator.display = function(value)
  return odx_odxsecuritytoken_pts_itch_v1_0.buy_sell_indicator.labels[value] or "Buy Sell Indicator: Unknown("..value..")"
end

-- Dissect: Buy Sell Indicator
odx_odxsecuritytoken_pts_itch_v1_0.buy_sell_indicator.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.buy_sell_indicator.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.buy_sell_indicator.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.buy_sell_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.buy_sell_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type sent by the client

odx_odxsecuritytoken_pts_itch_v1_0.client_packet_type = {}

-- Size: Client Packet Type
odx_odxsecuritytoken_pts_itch_v1_0.client_packet_type.size = 1

-- Parse: Client Packet Type
odx_odxsecuritytoken_pts_itch_v1_0.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
odx_odxsecuritytoken_pts_itch_v1_0.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

odx_odxsecuritytoken_pts_itch_v1_0.client_packet_type.display = function(value)
  return odx_odxsecuritytoken_pts_itch_v1_0.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
odx_odxsecuritytoken_pts_itch_v1_0.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.client_packet_type.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.client_packet_type.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debug Text: Free form human readable text

odx_odxsecuritytoken_pts_itch_v1_0.debug_text = {}

-- Display: Debug Text
odx_odxsecuritytoken_pts_itch_v1_0.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
odx_odxsecuritytoken_pts_itch_v1_0.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = odx_odxsecuritytoken_pts_itch_v1_0.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.debug_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Equilibrium Price: Equilibrium Price. 7FFFFFFF hex = no price available.

odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price = {}

-- Size: Equilibrium Price
odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price.size = 4

-- Parse: Equilibrium Price
odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price.parse = TvbRange.uint

-- Display: Equilibrium Price
odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == 2147483647 then
    return "Equilibrium Price: No Price Available"
  end

  return "Equilibrium Price: "..value
end

-- Translate: Equilibrium Price
odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price.translate = function(raw)
  -- Check null sentinel value
  if raw == 2147483647 then
    return 0/0
  end

  return raw/100
end

-- Dissect: Equilibrium Price
odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price.size
  local range = buffer(offset, length)
  local raw = odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price.parse(range)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price.translate(raw)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.equilibrium_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exchange Symbol: Exchange Symbol.

odx_odxsecuritytoken_pts_itch_v1_0.exchange_symbol = {}

-- Size: Exchange Symbol
odx_odxsecuritytoken_pts_itch_v1_0.exchange_symbol.size = 12

-- Display: Exchange Symbol
odx_odxsecuritytoken_pts_itch_v1_0.exchange_symbol.display = function(value)
  return "Exchange Symbol: "..value
end

-- Dissect: Exchange Symbol
odx_odxsecuritytoken_pts_itch_v1_0.exchange_symbol.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.exchange_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = odx_odxsecuritytoken_pts_itch_v1_0.exchange_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.exchange_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Quantity: Number of shares executed.

odx_odxsecuritytoken_pts_itch_v1_0.executed_quantity = {}

-- Size: Executed Quantity
odx_odxsecuritytoken_pts_itch_v1_0.executed_quantity.size = 4

-- Parse: Executed Quantity
odx_odxsecuritytoken_pts_itch_v1_0.executed_quantity.parse = TvbRange.uint

-- Display: Executed Quantity
odx_odxsecuritytoken_pts_itch_v1_0.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
odx_odxsecuritytoken_pts_itch_v1_0.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.executed_quantity.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.executed_quantity.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Group: Orderbook group identifier. Blank if system wide event.

odx_odxsecuritytoken_pts_itch_v1_0.group = {}

-- Size: Group
odx_odxsecuritytoken_pts_itch_v1_0.group.size = 4

-- Display: Group
odx_odxsecuritytoken_pts_itch_v1_0.group.display = function(value)
  return "Group: "..value
end

-- Dissect: Group
odx_odxsecuritytoken_pts_itch_v1_0.group.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.group.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = odx_odxsecuritytoken_pts_itch_v1_0.group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lower Price Limit: Minimum tradable price.

odx_odxsecuritytoken_pts_itch_v1_0.lower_price_limit = {}

-- Size: Lower Price Limit
odx_odxsecuritytoken_pts_itch_v1_0.lower_price_limit.size = 4

-- Parse: Lower Price Limit
odx_odxsecuritytoken_pts_itch_v1_0.lower_price_limit.parse = TvbRange.uint

-- Display: Lower Price Limit
odx_odxsecuritytoken_pts_itch_v1_0.lower_price_limit.display = function(value)
  return "Lower Price Limit: "..value
end

-- Translate: Lower Price Limit
odx_odxsecuritytoken_pts_itch_v1_0.lower_price_limit.translate = function(raw)
  return raw/100
end

-- Dissect: Lower Price Limit
odx_odxsecuritytoken_pts_itch_v1_0.lower_price_limit.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.lower_price_limit.size
  local range = buffer(offset, length)
  local raw = odx_odxsecuritytoken_pts_itch_v1_0.lower_price_limit.parse(range)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.lower_price_limit.translate(raw)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.lower_price_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.lower_price_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: Reference number of the match.

odx_odxsecuritytoken_pts_itch_v1_0.match_number = {}

-- Size: Match Number
odx_odxsecuritytoken_pts_itch_v1_0.match_number.size = 8

-- Parse: Match Number
odx_odxsecuritytoken_pts_itch_v1_0.match_number.parse = TvbRange.uint64

-- Display: Match Number
odx_odxsecuritytoken_pts_itch_v1_0.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
odx_odxsecuritytoken_pts_itch_v1_0.match_number.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.match_number.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.match_number.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Number of nanoseconds since last Timestamp Seconds Message.

odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds = {}

-- Size: Nanoseconds
odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds.size = 4

-- Parse: Nanoseconds
odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Order Number: Reference number of the replaced order.

odx_odxsecuritytoken_pts_itch_v1_0.new_order_number = {}

-- Size: New Order Number
odx_odxsecuritytoken_pts_itch_v1_0.new_order_number.size = 8

-- Parse: New Order Number
odx_odxsecuritytoken_pts_itch_v1_0.new_order_number.parse = TvbRange.uint64

-- Display: New Order Number
odx_odxsecuritytoken_pts_itch_v1_0.new_order_number.display = function(value)
  return "New Order Number: "..value
end

-- Dissect: New Order Number
odx_odxsecuritytoken_pts_itch_v1_0.new_order_number.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.new_order_number.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.new_order_number.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.new_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.new_order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Occurred As Cross: Y = trade occurred at the cross.

odx_odxsecuritytoken_pts_itch_v1_0.occurred_as_cross = {}

-- Size: Occurred As Cross
odx_odxsecuritytoken_pts_itch_v1_0.occurred_as_cross.size = 1

-- Parse: Occurred As Cross
odx_odxsecuritytoken_pts_itch_v1_0.occurred_as_cross.parse = TvbRange.string

-- Display: Occurred As Cross
odx_odxsecuritytoken_pts_itch_v1_0.occurred_as_cross.labels = {
  ["Y"] = "Occurred As Cross: Trade Occurred At The Cross (Y)",
}

odx_odxsecuritytoken_pts_itch_v1_0.occurred_as_cross.display = function(value)
  return odx_odxsecuritytoken_pts_itch_v1_0.occurred_as_cross.labels[value] or "Occurred As Cross: Unknown("..value..")"
end

-- Dissect: Occurred As Cross
odx_odxsecuritytoken_pts_itch_v1_0.occurred_as_cross.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.occurred_as_cross.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.occurred_as_cross.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.occurred_as_cross.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.occurred_as_cross, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Number: Reference number of the accepted order. Zero indicates reference price message.

odx_odxsecuritytoken_pts_itch_v1_0.order_number = {}

-- Size: Order Number
odx_odxsecuritytoken_pts_itch_v1_0.order_number.size = 8

-- Parse: Order Number
odx_odxsecuritytoken_pts_itch_v1_0.order_number.parse = TvbRange.uint64

-- Display: Order Number
odx_odxsecuritytoken_pts_itch_v1_0.order_number.display = function(value)
  return "Order Number: "..value
end

-- Dissect: Order Number
odx_odxsecuritytoken_pts_itch_v1_0.order_number.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.order_number.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.order_number.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orderbook Code: International Securities Identification Number (ISIN).

odx_odxsecuritytoken_pts_itch_v1_0.orderbook_code = {}

-- Size: Orderbook Code
odx_odxsecuritytoken_pts_itch_v1_0.orderbook_code.size = 12

-- Display: Orderbook Code
odx_odxsecuritytoken_pts_itch_v1_0.orderbook_code.display = function(value)
  return "Orderbook Code: "..value
end

-- Dissect: Orderbook Code
odx_odxsecuritytoken_pts_itch_v1_0.orderbook_code.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.orderbook_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = odx_odxsecuritytoken_pts_itch_v1_0.orderbook_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.orderbook_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orderbook Id: Orderbook ID.

odx_odxsecuritytoken_pts_itch_v1_0.orderbook_id = {}

-- Size: Orderbook Id
odx_odxsecuritytoken_pts_itch_v1_0.orderbook_id.size = 4

-- Display: Orderbook Id
odx_odxsecuritytoken_pts_itch_v1_0.orderbook_id.display = function(value)
  return "Orderbook Id: "..value
end

-- Dissect: Orderbook Id
odx_odxsecuritytoken_pts_itch_v1_0.orderbook_id.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.orderbook_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = odx_odxsecuritytoken_pts_itch_v1_0.orderbook_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.orderbook_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Order Number: Reference number of the original order.

odx_odxsecuritytoken_pts_itch_v1_0.original_order_number = {}

-- Size: Original Order Number
odx_odxsecuritytoken_pts_itch_v1_0.original_order_number.size = 8

-- Parse: Original Order Number
odx_odxsecuritytoken_pts_itch_v1_0.original_order_number.parse = TvbRange.uint64

-- Display: Original Order Number
odx_odxsecuritytoken_pts_itch_v1_0.original_order_number.display = function(value)
  return "Original Order Number: "..value
end

-- Dissect: Original Order Number
odx_odxsecuritytoken_pts_itch_v1_0.original_order_number.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.original_order_number.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.original_order_number.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.original_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.original_order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of data message not including this field

odx_odxsecuritytoken_pts_itch_v1_0.packet_length = {}

-- Size: Packet Length
odx_odxsecuritytoken_pts_itch_v1_0.packet_length.size = 2

-- Parse: Packet Length
odx_odxsecuritytoken_pts_itch_v1_0.packet_length.parse = TvbRange.uint

-- Display: Packet Length
odx_odxsecuritytoken_pts_itch_v1_0.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
odx_odxsecuritytoken_pts_itch_v1_0.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.packet_length.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.packet_length.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

odx_odxsecuritytoken_pts_itch_v1_0.password = {}

-- Size: Password
odx_odxsecuritytoken_pts_itch_v1_0.password.size = 10

-- Display: Password
odx_odxsecuritytoken_pts_itch_v1_0.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
odx_odxsecuritytoken_pts_itch_v1_0.password.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = odx_odxsecuritytoken_pts_itch_v1_0.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Price of the order. 7FFFFFFF hex = market order. Reference Price if zero in Order Number.

odx_odxsecuritytoken_pts_itch_v1_0.price = {}

-- Size: Price
odx_odxsecuritytoken_pts_itch_v1_0.price.size = 4

-- Parse: Price
odx_odxsecuritytoken_pts_itch_v1_0.price.parse = TvbRange.uint

-- Display: Price
odx_odxsecuritytoken_pts_itch_v1_0.price.display = function(raw, value)
  -- Check null sentinel value
  if raw == 2147483647 then
    return "Price: Market Order"
  end

  return "Price: "..value
end

-- Translate: Price
odx_odxsecuritytoken_pts_itch_v1_0.price.translate = function(raw)
  -- Check null sentinel value
  if raw == 2147483647 then
    return 0/0
  end

  return raw/100
end

-- Dissect: Price
odx_odxsecuritytoken_pts_itch_v1_0.price.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.price.size
  local range = buffer(offset, length)
  local raw = odx_odxsecuritytoken_pts_itch_v1_0.price.parse(range)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.price.translate(raw)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Decimals: Number of decimal places in price fields. Value is 2.

odx_odxsecuritytoken_pts_itch_v1_0.price_decimals = {}

-- Size: Price Decimals
odx_odxsecuritytoken_pts_itch_v1_0.price_decimals.size = 4

-- Parse: Price Decimals
odx_odxsecuritytoken_pts_itch_v1_0.price_decimals.parse = TvbRange.uint

-- Display: Price Decimals
odx_odxsecuritytoken_pts_itch_v1_0.price_decimals.display = function(value)
  return "Price Decimals: "..value
end

-- Dissect: Price Decimals
odx_odxsecuritytoken_pts_itch_v1_0.price_decimals.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.price_decimals.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.price_decimals.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.price_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.price_decimals, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Start: Start of price range for this price tick size.

odx_odxsecuritytoken_pts_itch_v1_0.price_start = {}

-- Size: Price Start
odx_odxsecuritytoken_pts_itch_v1_0.price_start.size = 4

-- Parse: Price Start
odx_odxsecuritytoken_pts_itch_v1_0.price_start.parse = TvbRange.uint

-- Display: Price Start
odx_odxsecuritytoken_pts_itch_v1_0.price_start.display = function(value)
  return "Price Start: "..value
end

-- Translate: Price Start
odx_odxsecuritytoken_pts_itch_v1_0.price_start.translate = function(raw)
  return raw/100
end

-- Dissect: Price Start
odx_odxsecuritytoken_pts_itch_v1_0.price_start.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.price_start.size
  local range = buffer(offset, length)
  local raw = odx_odxsecuritytoken_pts_itch_v1_0.price_start.parse(range)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.price_start.translate(raw)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.price_start.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.price_start, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Tick Size: Price tick size.

odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size = {}

-- Size: Price Tick Size
odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size.size = 4

-- Parse: Price Tick Size
odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size.parse = TvbRange.uint

-- Display: Price Tick Size
odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size.display = function(value)
  return "Price Tick Size: "..value
end

-- Translate: Price Tick Size
odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size.translate = function(raw)
  return raw/100
end

-- Dissect: Price Tick Size
odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size.size
  local range = buffer(offset, length)
  local raw = odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size.parse(range)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size.translate(raw)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.price_tick_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Tick Size Table Id: Price tick size table identifier.

odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_table_id = {}

-- Size: Price Tick Size Table Id
odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_table_id.size = 4

-- Parse: Price Tick Size Table Id
odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_table_id.parse = TvbRange.uint

-- Display: Price Tick Size Table Id
odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_table_id.display = function(value)
  return "Price Tick Size Table Id: "..value
end

-- Dissect: Price Tick Size Table Id
odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_table_id.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_table_id.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_table_id.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.price_tick_size_table_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Total number of shares added to the book. Ignore if reference price message.

odx_odxsecuritytoken_pts_itch_v1_0.quantity = {}

-- Size: Quantity
odx_odxsecuritytoken_pts_itch_v1_0.quantity.size = 4

-- Parse: Quantity
odx_odxsecuritytoken_pts_itch_v1_0.quantity.parse = TvbRange.uint

-- Display: Quantity
odx_odxsecuritytoken_pts_itch_v1_0.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
odx_odxsecuritytoken_pts_itch_v1_0.quantity.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.quantity.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.quantity.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

odx_odxsecuritytoken_pts_itch_v1_0.reject_reason_code = {}

-- Size: Reject Reason Code
odx_odxsecuritytoken_pts_itch_v1_0.reject_reason_code.size = 1

-- Parse: Reject Reason Code
odx_odxsecuritytoken_pts_itch_v1_0.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
odx_odxsecuritytoken_pts_itch_v1_0.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

odx_odxsecuritytoken_pts_itch_v1_0.reject_reason_code.display = function(value)
  return odx_odxsecuritytoken_pts_itch_v1_0.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
odx_odxsecuritytoken_pts_itch_v1_0.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.reject_reason_code.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.reject_reason_code.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

odx_odxsecuritytoken_pts_itch_v1_0.requested_sequence_number = {}

-- Size: Requested Sequence Number
odx_odxsecuritytoken_pts_itch_v1_0.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
odx_odxsecuritytoken_pts_itch_v1_0.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
odx_odxsecuritytoken_pts_itch_v1_0.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_odx_odxsecuritytoken_pts_itch_v1_0.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = odx_odxsecuritytoken_pts_itch_v1_0.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

odx_odxsecuritytoken_pts_itch_v1_0.requested_session = {}

-- Size: Requested Session
odx_odxsecuritytoken_pts_itch_v1_0.requested_session.size = 10

-- Display: Requested Session
odx_odxsecuritytoken_pts_itch_v1_0.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
odx_odxsecuritytoken_pts_itch_v1_0.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = odx_odxsecuritytoken_pts_itch_v1_0.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Restriction Of Market Order: Restriction of Market Order.

odx_odxsecuritytoken_pts_itch_v1_0.restriction_of_market_order = {}

-- Size: Restriction Of Market Order
odx_odxsecuritytoken_pts_itch_v1_0.restriction_of_market_order.size = 1

-- Parse: Restriction Of Market Order
odx_odxsecuritytoken_pts_itch_v1_0.restriction_of_market_order.parse = TvbRange.string

-- Display: Restriction Of Market Order
odx_odxsecuritytoken_pts_itch_v1_0.restriction_of_market_order.labels = {
  ["Y"] = "Restriction Of Market Order: True (Y)",
  ["N"] = "Restriction Of Market Order: False (N)",
}

odx_odxsecuritytoken_pts_itch_v1_0.restriction_of_market_order.display = function(value)
  return odx_odxsecuritytoken_pts_itch_v1_0.restriction_of_market_order.labels[value] or "Restriction Of Market Order: Unknown("..value..")"
end

-- Dissect: Restriction Of Market Order
odx_odxsecuritytoken_pts_itch_v1_0.restriction_of_market_order.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.restriction_of_market_order.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.restriction_of_market_order.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.restriction_of_market_order.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.restriction_of_market_order, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Number of shares that represent a round lot.

odx_odxsecuritytoken_pts_itch_v1_0.round_lot_size = {}

-- Size: Round Lot Size
odx_odxsecuritytoken_pts_itch_v1_0.round_lot_size.size = 4

-- Parse: Round Lot Size
odx_odxsecuritytoken_pts_itch_v1_0.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
odx_odxsecuritytoken_pts_itch_v1_0.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
odx_odxsecuritytoken_pts_itch_v1_0.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.round_lot_size.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.round_lot_size.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Number of seconds since midnight.

odx_odxsecuritytoken_pts_itch_v1_0.seconds = {}

-- Size: Seconds
odx_odxsecuritytoken_pts_itch_v1_0.seconds.size = 4

-- Parse: Seconds
odx_odxsecuritytoken_pts_itch_v1_0.seconds.parse = TvbRange.uint

-- Store: Seconds
odx_odxsecuritytoken_pts_itch_v1_0.seconds.current = nil

-- Generated: Seconds
odx_odxsecuritytoken_pts_itch_v1_0.seconds.generated = function(value, range, packet, parent)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.seconds.display(value)
  local seconds = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.seconds, range, value, display)
  tree.set_generated(seconds)
end

-- Display: Seconds
odx_odxsecuritytoken_pts_itch_v1_0.seconds.display = function(value)
  return "Seconds: "..value
end

-- Dissect: Seconds
odx_odxsecuritytoken_pts_itch_v1_0.seconds.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.seconds.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.seconds.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.seconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.seconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Value identifying sequenced message type

odx_odxsecuritytoken_pts_itch_v1_0.sequenced_message_type = {}

-- Size: Sequenced Message Type
odx_odxsecuritytoken_pts_itch_v1_0.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
odx_odxsecuritytoken_pts_itch_v1_0.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
odx_odxsecuritytoken_pts_itch_v1_0.sequenced_message_type.labels = {
  ["T"] = "Sequenced Message Type: Seconds Message (T)",
  ["S"] = "Sequenced Message Type: System Event Message (S)",
  ["L"] = "Sequenced Message Type: Price Tick Size Message (L)",
  ["R"] = "Sequenced Message Type: Orderbook Directory Message (R)",
  ["H"] = "Sequenced Message Type: Trading State Message (H)",
  ["A"] = "Sequenced Message Type: Order Added Message (A)",
  ["C"] = "Sequenced Message Type: Order Executed With Price Message (C)",
  ["D"] = "Sequenced Message Type: Order Deleted Message (D)",
  ["U"] = "Sequenced Message Type: Order Replaced Message (U)",
  ["O"] = "Sequenced Message Type: Order Book State Message (O)",
  ["Z"] = "Sequenced Message Type: Equilibrium Price Update Message (Z)",
}

odx_odxsecuritytoken_pts_itch_v1_0.sequenced_message_type.display = function(value)
  return odx_odxsecuritytoken_pts_itch_v1_0.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
odx_odxsecuritytoken_pts_itch_v1_0.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.sequenced_message_type.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type sent by the server

odx_odxsecuritytoken_pts_itch_v1_0.server_packet_type = {}

-- Size: Server Packet Type
odx_odxsecuritytoken_pts_itch_v1_0.server_packet_type.size = 1

-- Parse: Server Packet Type
odx_odxsecuritytoken_pts_itch_v1_0.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
odx_odxsecuritytoken_pts_itch_v1_0.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

odx_odxsecuritytoken_pts_itch_v1_0.server_packet_type.display = function(value)
  return odx_odxsecuritytoken_pts_itch_v1_0.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
odx_odxsecuritytoken_pts_itch_v1_0.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.server_packet_type.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.server_packet_type.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- State Name: Name of Orderbook State.

odx_odxsecuritytoken_pts_itch_v1_0.state_name = {}

-- Size: State Name
odx_odxsecuritytoken_pts_itch_v1_0.state_name.size = 20

-- Display: State Name
odx_odxsecuritytoken_pts_itch_v1_0.state_name.labels = {
  ["PreOpen"] = "State Name: Start Pre Open Period (PreOpen)",
  ["PreOpenNCP"] = "State Name: Start Non Cancel Period For Pre Open (PreOpenNCP)",
  ["OpeningAuction"] = "State Name: Start Opening Auction (OpeningAuction)",
  ["Break"] = "State Name: Start Session Break (Break)",
  ["PreClose"] = "State Name: Start Pre Close Period (PreClose)",
  ["PreCloseNCP"] = "State Name: Start Non Cancel Period For Pre Close (PreCloseNCP)",
  ["ClosingAuction"] = "State Name: Start Closing Auction (ClosingAuction)",
  ["Closed"] = "State Name: Trading Session Is Closed (Closed)",
}

odx_odxsecuritytoken_pts_itch_v1_0.state_name.display = function(value)
  return odx_odxsecuritytoken_pts_itch_v1_0.state_name.labels[value] or "State Name: Unknown("..value..")"
end

-- Dissect: State Name
odx_odxsecuritytoken_pts_itch_v1_0.state_name.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.state_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = odx_odxsecuritytoken_pts_itch_v1_0.state_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.state_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Event: System event code.

odx_odxsecuritytoken_pts_itch_v1_0.system_event = {}

-- Size: System Event
odx_odxsecuritytoken_pts_itch_v1_0.system_event.size = 1

-- Parse: System Event
odx_odxsecuritytoken_pts_itch_v1_0.system_event.parse = TvbRange.string

-- Display: System Event
odx_odxsecuritytoken_pts_itch_v1_0.system_event.labels = {
  ["O"] = "System Event: Start Of Messages (O)",
  ["C"] = "System Event: End Of Messages (C)",
}

odx_odxsecuritytoken_pts_itch_v1_0.system_event.display = function(value)
  return odx_odxsecuritytoken_pts_itch_v1_0.system_event.labels[value] or "System Event: Unknown("..value..")"
end

-- Dissect: System Event
odx_odxsecuritytoken_pts_itch_v1_0.system_event.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.system_event.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.system_event.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.system_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.system_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Termination Flag: Security to be delisted.

odx_odxsecuritytoken_pts_itch_v1_0.termination_flag = {}

-- Size: Termination Flag
odx_odxsecuritytoken_pts_itch_v1_0.termination_flag.size = 1

-- Parse: Termination Flag
odx_odxsecuritytoken_pts_itch_v1_0.termination_flag.parse = TvbRange.string

-- Display: Termination Flag
odx_odxsecuritytoken_pts_itch_v1_0.termination_flag.labels = {
  ["Y"] = "Termination Flag: True (Y)",
  ["N"] = "Termination Flag: False (N)",
}

odx_odxsecuritytoken_pts_itch_v1_0.termination_flag.display = function(value)
  return odx_odxsecuritytoken_pts_itch_v1_0.termination_flag.labels[value] or "Termination Flag: Unknown("..value..")"
end

-- Dissect: Termination Flag
odx_odxsecuritytoken_pts_itch_v1_0.termination_flag.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.termination_flag.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.termination_flag.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.termination_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.termination_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: Trade Price.

odx_odxsecuritytoken_pts_itch_v1_0.trade_price = {}

-- Size: Trade Price
odx_odxsecuritytoken_pts_itch_v1_0.trade_price.size = 4

-- Parse: Trade Price
odx_odxsecuritytoken_pts_itch_v1_0.trade_price.parse = TvbRange.uint

-- Display: Trade Price
odx_odxsecuritytoken_pts_itch_v1_0.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
odx_odxsecuritytoken_pts_itch_v1_0.trade_price.translate = function(raw)
  return raw/100
end

-- Dissect: Trade Price
odx_odxsecuritytoken_pts_itch_v1_0.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.trade_price.size
  local range = buffer(offset, length)
  local raw = odx_odxsecuritytoken_pts_itch_v1_0.trade_price.parse(range)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.trade_price.translate(raw)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading State: Current trading state.

odx_odxsecuritytoken_pts_itch_v1_0.trading_state = {}

-- Size: Trading State
odx_odxsecuritytoken_pts_itch_v1_0.trading_state.size = 1

-- Parse: Trading State
odx_odxsecuritytoken_pts_itch_v1_0.trading_state.parse = TvbRange.string

-- Display: Trading State
odx_odxsecuritytoken_pts_itch_v1_0.trading_state.labels = {
  ["T"] = "Trading State: Trading (T)",
  ["V"] = "Trading State: Suspended (V)",
}

odx_odxsecuritytoken_pts_itch_v1_0.trading_state.display = function(value)
  return odx_odxsecuritytoken_pts_itch_v1_0.trading_state.labels[value] or "Trading State: Unknown("..value..")"
end

-- Dissect: Trading State
odx_odxsecuritytoken_pts_itch_v1_0.trading_state.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.trading_state.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.trading_state.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_message = {}

-- Display: Unsequenced Message
odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect runtime sized field: Unsequenced Message
odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_message.display(value, packet, parent, size)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.unsequenced_message, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Value identifying unsequenced message type

odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_message_type.display = function(value)
  return "Unsequenced Message Type: "..value
end

-- Dissect: Unsequenced Message Type
odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_message_type.parse(range)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Upper Price Limit: Maximum tradable price.

odx_odxsecuritytoken_pts_itch_v1_0.upper_price_limit = {}

-- Size: Upper Price Limit
odx_odxsecuritytoken_pts_itch_v1_0.upper_price_limit.size = 4

-- Parse: Upper Price Limit
odx_odxsecuritytoken_pts_itch_v1_0.upper_price_limit.parse = TvbRange.uint

-- Display: Upper Price Limit
odx_odxsecuritytoken_pts_itch_v1_0.upper_price_limit.display = function(value)
  return "Upper Price Limit: "..value
end

-- Translate: Upper Price Limit
odx_odxsecuritytoken_pts_itch_v1_0.upper_price_limit.translate = function(raw)
  return raw/100
end

-- Dissect: Upper Price Limit
odx_odxsecuritytoken_pts_itch_v1_0.upper_price_limit.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.upper_price_limit.size
  local range = buffer(offset, length)
  local raw = odx_odxsecuritytoken_pts_itch_v1_0.upper_price_limit.parse(range)
  local value = odx_odxsecuritytoken_pts_itch_v1_0.upper_price_limit.translate(raw)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.upper_price_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.upper_price_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

odx_odxsecuritytoken_pts_itch_v1_0.username = {}

-- Size: Username
odx_odxsecuritytoken_pts_itch_v1_0.username.size = 6

-- Display: Username
odx_odxsecuritytoken_pts_itch_v1_0.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
odx_odxsecuritytoken_pts_itch_v1_0.username.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = odx_odxsecuritytoken_pts_itch_v1_0.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

odx_odxsecuritytoken_pts_itch_v1_0.timestamp = {}

-- Translate: Timestamp
odx_odxsecuritytoken_pts_itch_v1_0.timestamp.translate = function(nanoseconds, stored_seconds)
  return UInt64.new(stored_seconds) * 1000000000 + nanoseconds
end

-- Display: Timestamp
odx_odxsecuritytoken_pts_itch_v1_0.timestamp.display = function(nanoseconds, stored_seconds, packet)
  -- Raw display mode
  if odx_odxsecuritytoken_pts_itch_v1_0.timestamp_format == 0 then
    return "Timestamp: "..(stored_seconds * 1000000000 + nanoseconds)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_seconds + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if odx_odxsecuritytoken_pts_itch_v1_0.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = odx_odxsecuritytoken_pts_itch_v1_0.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
odx_odxsecuritytoken_pts_itch_v1_0.timestamp.composite = function(buffer, offset, stored_seconds, packet, parent)
  local length = odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:uint()
  local value = odx_odxsecuritytoken_pts_itch_v1_0.timestamp.translate(nanoseconds, stored_seconds)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.timestamp.display(nanoseconds, stored_seconds, packet)
  parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.timestamp, range, value, display)

  odx_odxsecuritytoken_pts_itch_v1_0.seconds.generated(stored_seconds, range, packet, parent)

  display = odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
odx_odxsecuritytoken_pts_itch_v1_0.timestamp.dissect = function(buffer, offset, packet, parent)
  if odx_odxsecuritytoken_pts_itch_v1_0.timestamp_format ~= 0 then
    local stored_seconds = odx_odxsecuritytoken_pts_itch_v1_0.seconds.current

    if stored_seconds ~= nil then
      return odx_odxsecuritytoken_pts_itch_v1_0.timestamp.composite(buffer, offset, stored_seconds, packet, parent)
    end
  end

  return odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Odx OdxSecurityToken Pts Itch 1.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session: SoupBinTCP server signals end of session; client may now disconnect. Carries no
-- payload

odx_odxsecuritytoken_pts_itch_v1_0.end_of_session = {}

-- Display: End Of Session
odx_odxsecuritytoken_pts_itch_v1_0.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
odx_odxsecuritytoken_pts_itch_v1_0.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

odx_odxsecuritytoken_pts_itch_v1_0.server_heartbeat = {}

-- Display: Server Heartbeat
odx_odxsecuritytoken_pts_itch_v1_0.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
odx_odxsecuritytoken_pts_itch_v1_0.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Equilibrium Price Update Message: The Equilibrium Price Update Message is used to communicate the
-- equilibrium price of an orderbook during an auction period.

odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price_update_message = {}

-- Size: Equilibrium Price Update Message
odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price_update_message.size =
  odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.orderbook_id.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price.size

-- Display: Equilibrium Price Update Message
odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Equilibrium Price Update Message
odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = odx_odxsecuritytoken_pts_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Alpha
  index, orderbook_id = odx_odxsecuritytoken_pts_itch_v1_0.orderbook_id.dissect(buffer, index, packet, parent)

  -- Equilibrium Price: Price
  index, equilibrium_price = odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Equilibrium Price Update Message
odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.equilibrium_price_update_message, buffer(offset, 0))
    local index = odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book State Message: The Order Book State Message is used to communicate the state of an
-- orderbook.

odx_odxsecuritytoken_pts_itch_v1_0.order_book_state_message = {}

-- Size: Order Book State Message
odx_odxsecuritytoken_pts_itch_v1_0.order_book_state_message.size =
  odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.orderbook_id.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.state_name.size

-- Display: Order Book State Message
odx_odxsecuritytoken_pts_itch_v1_0.order_book_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book State Message
odx_odxsecuritytoken_pts_itch_v1_0.order_book_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = odx_odxsecuritytoken_pts_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Alpha
  index, orderbook_id = odx_odxsecuritytoken_pts_itch_v1_0.orderbook_id.dissect(buffer, index, packet, parent)

  -- State Name: Alpha
  index, state_name = odx_odxsecuritytoken_pts_itch_v1_0.state_name.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book State Message
odx_odxsecuritytoken_pts_itch_v1_0.order_book_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.order_book_state_message, buffer(offset, 0))
    local index = odx_odxsecuritytoken_pts_itch_v1_0.order_book_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.order_book_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxsecuritytoken_pts_itch_v1_0.order_book_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Replaced Message: An Order Replaced Message is sent whenever an order on the book is
-- replaced.

odx_odxsecuritytoken_pts_itch_v1_0.order_replaced_message = {}

-- Size: Order Replaced Message
odx_odxsecuritytoken_pts_itch_v1_0.order_replaced_message.size =
  odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.original_order_number.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.new_order_number.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.quantity.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.price.size

-- Display: Order Replaced Message
odx_odxsecuritytoken_pts_itch_v1_0.order_replaced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replaced Message
odx_odxsecuritytoken_pts_itch_v1_0.order_replaced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = odx_odxsecuritytoken_pts_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Original Order Number: Integer
  index, original_order_number = odx_odxsecuritytoken_pts_itch_v1_0.original_order_number.dissect(buffer, index, packet, parent)

  -- New Order Number: Integer
  index, new_order_number = odx_odxsecuritytoken_pts_itch_v1_0.new_order_number.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = odx_odxsecuritytoken_pts_itch_v1_0.quantity.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = odx_odxsecuritytoken_pts_itch_v1_0.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replaced Message
odx_odxsecuritytoken_pts_itch_v1_0.order_replaced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.order_replaced_message, buffer(offset, 0))
    local index = odx_odxsecuritytoken_pts_itch_v1_0.order_replaced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.order_replaced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxsecuritytoken_pts_itch_v1_0.order_replaced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Deleted Message: An Order Deleted Message is sent whenever an order on the book is
-- cancelled.

odx_odxsecuritytoken_pts_itch_v1_0.order_deleted_message = {}

-- Size: Order Deleted Message
odx_odxsecuritytoken_pts_itch_v1_0.order_deleted_message.size =
  odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.order_number.size

-- Display: Order Deleted Message
odx_odxsecuritytoken_pts_itch_v1_0.order_deleted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Deleted Message
odx_odxsecuritytoken_pts_itch_v1_0.order_deleted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = odx_odxsecuritytoken_pts_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = odx_odxsecuritytoken_pts_itch_v1_0.order_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Deleted Message
odx_odxsecuritytoken_pts_itch_v1_0.order_deleted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.order_deleted_message, buffer(offset, 0))
    local index = odx_odxsecuritytoken_pts_itch_v1_0.order_deleted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.order_deleted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxsecuritytoken_pts_itch_v1_0.order_deleted_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed With Price Message: An Order Executed with Price Message is sent whenever an order
-- on the book is executed in whole or in part with a specific trade price.

odx_odxsecuritytoken_pts_itch_v1_0.order_executed_with_price_message = {}

-- Size: Order Executed With Price Message
odx_odxsecuritytoken_pts_itch_v1_0.order_executed_with_price_message.size =
  odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.order_number.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.executed_quantity.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.match_number.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.trade_price.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.occurred_as_cross.size

-- Display: Order Executed With Price Message
odx_odxsecuritytoken_pts_itch_v1_0.order_executed_with_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed With Price Message
odx_odxsecuritytoken_pts_itch_v1_0.order_executed_with_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = odx_odxsecuritytoken_pts_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = odx_odxsecuritytoken_pts_itch_v1_0.order_number.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Integer
  index, executed_quantity = odx_odxsecuritytoken_pts_itch_v1_0.executed_quantity.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = odx_odxsecuritytoken_pts_itch_v1_0.match_number.dissect(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = odx_odxsecuritytoken_pts_itch_v1_0.trade_price.dissect(buffer, index, packet, parent)

  -- Occurred As Cross: Alpha
  index, occurred_as_cross = odx_odxsecuritytoken_pts_itch_v1_0.occurred_as_cross.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed With Price Message
odx_odxsecuritytoken_pts_itch_v1_0.order_executed_with_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.order_executed_with_price_message, buffer(offset, 0))
    local index = odx_odxsecuritytoken_pts_itch_v1_0.order_executed_with_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.order_executed_with_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxsecuritytoken_pts_itch_v1_0.order_executed_with_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Added Message: An Order Added Message is generated each time a new order is accepted by the
-- ODX PTS execution system.

odx_odxsecuritytoken_pts_itch_v1_0.order_added_message = {}

-- Size: Order Added Message
odx_odxsecuritytoken_pts_itch_v1_0.order_added_message.size =
  odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.order_number.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.buy_sell_indicator.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.quantity.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.orderbook_id.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.group.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.price.size

-- Display: Order Added Message
odx_odxsecuritytoken_pts_itch_v1_0.order_added_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Added Message
odx_odxsecuritytoken_pts_itch_v1_0.order_added_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = odx_odxsecuritytoken_pts_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = odx_odxsecuritytoken_pts_itch_v1_0.order_number.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alpha
  index, buy_sell_indicator = odx_odxsecuritytoken_pts_itch_v1_0.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = odx_odxsecuritytoken_pts_itch_v1_0.quantity.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Alpha
  index, orderbook_id = odx_odxsecuritytoken_pts_itch_v1_0.orderbook_id.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = odx_odxsecuritytoken_pts_itch_v1_0.group.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = odx_odxsecuritytoken_pts_itch_v1_0.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Added Message
odx_odxsecuritytoken_pts_itch_v1_0.order_added_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.order_added_message, buffer(offset, 0))
    local index = odx_odxsecuritytoken_pts_itch_v1_0.order_added_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.order_added_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxsecuritytoken_pts_itch_v1_0.order_added_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading State Message: The Trading State Message is used to indicate the current trading state of
-- an orderbook.

odx_odxsecuritytoken_pts_itch_v1_0.trading_state_message = {}

-- Size: Trading State Message
odx_odxsecuritytoken_pts_itch_v1_0.trading_state_message.size =
  odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.orderbook_id.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.group.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.trading_state.size

-- Display: Trading State Message
odx_odxsecuritytoken_pts_itch_v1_0.trading_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading State Message
odx_odxsecuritytoken_pts_itch_v1_0.trading_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = odx_odxsecuritytoken_pts_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Alpha
  index, orderbook_id = odx_odxsecuritytoken_pts_itch_v1_0.orderbook_id.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = odx_odxsecuritytoken_pts_itch_v1_0.group.dissect(buffer, index, packet, parent)

  -- Trading State: Alpha
  index, trading_state = odx_odxsecuritytoken_pts_itch_v1_0.trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading State Message
odx_odxsecuritytoken_pts_itch_v1_0.trading_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.trading_state_message, buffer(offset, 0))
    local index = odx_odxsecuritytoken_pts_itch_v1_0.trading_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.trading_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxsecuritytoken_pts_itch_v1_0.trading_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Orderbook Directory Message: The Orderbook Directory Message is used to disseminate orderbook
-- information for all active orderbooks.

odx_odxsecuritytoken_pts_itch_v1_0.orderbook_directory_message = {}

-- Size: Orderbook Directory Message
odx_odxsecuritytoken_pts_itch_v1_0.orderbook_directory_message.size =
  odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.orderbook_id.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.orderbook_code.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.exchange_symbol.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.group.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.round_lot_size.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_table_id.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.price_decimals.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.upper_price_limit.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.lower_price_limit.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.restriction_of_market_order.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.attention_flag.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.termination_flag.size

-- Display: Orderbook Directory Message
odx_odxsecuritytoken_pts_itch_v1_0.orderbook_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orderbook Directory Message
odx_odxsecuritytoken_pts_itch_v1_0.orderbook_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = odx_odxsecuritytoken_pts_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Alpha
  index, orderbook_id = odx_odxsecuritytoken_pts_itch_v1_0.orderbook_id.dissect(buffer, index, packet, parent)

  -- Orderbook Code: Alpha
  index, orderbook_code = odx_odxsecuritytoken_pts_itch_v1_0.orderbook_code.dissect(buffer, index, packet, parent)

  -- Exchange Symbol: Alpha
  index, exchange_symbol = odx_odxsecuritytoken_pts_itch_v1_0.exchange_symbol.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = odx_odxsecuritytoken_pts_itch_v1_0.group.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Integer
  index, round_lot_size = odx_odxsecuritytoken_pts_itch_v1_0.round_lot_size.dissect(buffer, index, packet, parent)

  -- Price Tick Size Table Id: Integer
  index, price_tick_size_table_id = odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Price Decimals: Integer
  index, price_decimals = odx_odxsecuritytoken_pts_itch_v1_0.price_decimals.dissect(buffer, index, packet, parent)

  -- Upper Price Limit: Integer
  index, upper_price_limit = odx_odxsecuritytoken_pts_itch_v1_0.upper_price_limit.dissect(buffer, index, packet, parent)

  -- Lower Price Limit: Integer
  index, lower_price_limit = odx_odxsecuritytoken_pts_itch_v1_0.lower_price_limit.dissect(buffer, index, packet, parent)

  -- Restriction Of Market Order: Alpha
  index, restriction_of_market_order = odx_odxsecuritytoken_pts_itch_v1_0.restriction_of_market_order.dissect(buffer, index, packet, parent)

  -- Attention Flag: Alpha
  index, attention_flag = odx_odxsecuritytoken_pts_itch_v1_0.attention_flag.dissect(buffer, index, packet, parent)

  -- Termination Flag: Alpha
  index, termination_flag = odx_odxsecuritytoken_pts_itch_v1_0.termination_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Orderbook Directory Message
odx_odxsecuritytoken_pts_itch_v1_0.orderbook_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.orderbook_directory_message, buffer(offset, 0))
    local index = odx_odxsecuritytoken_pts_itch_v1_0.orderbook_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.orderbook_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxsecuritytoken_pts_itch_v1_0.orderbook_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Tick Size Message: The Price Tick Size Message is used to communicate tick size information
-- for a given price range.

odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_message = {}

-- Size: Price Tick Size Message
odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_message.size =
  odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_table_id.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.price_start.size

-- Display: Price Tick Size Message
odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Tick Size Message
odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = odx_odxsecuritytoken_pts_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Price Tick Size Table Id: Integer
  index, price_tick_size_table_id = odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Price Tick Size: Integer
  index, price_tick_size = odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size.dissect(buffer, index, packet, parent)

  -- Price Start: Integer
  index, price_start = odx_odxsecuritytoken_pts_itch_v1_0.price_start.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Tick Size Message
odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.price_tick_size_message, buffer(offset, 0))
    local index = odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: System Event Messages signal data feed, system and market events.

odx_odxsecuritytoken_pts_itch_v1_0.system_event_message = {}

-- Size: System Event Message
odx_odxsecuritytoken_pts_itch_v1_0.system_event_message.size =
  odx_odxsecuritytoken_pts_itch_v1_0.nanoseconds.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.group.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.system_event.size

-- Display: System Event Message
odx_odxsecuritytoken_pts_itch_v1_0.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
odx_odxsecuritytoken_pts_itch_v1_0.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = odx_odxsecuritytoken_pts_itch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = odx_odxsecuritytoken_pts_itch_v1_0.group.dissect(buffer, index, packet, parent)

  -- System Event: Alpha
  index, system_event = odx_odxsecuritytoken_pts_itch_v1_0.system_event.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
odx_odxsecuritytoken_pts_itch_v1_0.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.system_event_message, buffer(offset, 0))
    local index = odx_odxsecuritytoken_pts_itch_v1_0.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxsecuritytoken_pts_itch_v1_0.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Seconds Message: Reflects the number of seconds past midnight.

odx_odxsecuritytoken_pts_itch_v1_0.seconds_message = {}

-- Size: Seconds Message
odx_odxsecuritytoken_pts_itch_v1_0.seconds_message.size =
  odx_odxsecuritytoken_pts_itch_v1_0.seconds.size

-- Display: Seconds Message
odx_odxsecuritytoken_pts_itch_v1_0.seconds_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Seconds Message
odx_odxsecuritytoken_pts_itch_v1_0.seconds_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = odx_odxsecuritytoken_pts_itch_v1_0.seconds.dissect(buffer, index, packet, parent)

  -- Store Seconds Value
  odx_odxsecuritytoken_pts_itch_v1_0.seconds.current = seconds

  if not packet.visited then
    odx_odxsecuritytoken_pts_itch_v1_0.conversation.current.seconds.last = seconds
  end

  return index
end

-- Dissect: Seconds Message
odx_odxsecuritytoken_pts_itch_v1_0.seconds_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.seconds_message, buffer(offset, 0))
    local index = odx_odxsecuritytoken_pts_itch_v1_0.seconds_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.seconds_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxsecuritytoken_pts_itch_v1_0.seconds_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

odx_odxsecuritytoken_pts_itch_v1_0.sequenced_message = {}

-- Dispatch: Sequenced Message
odx_odxsecuritytoken_pts_itch_v1_0.sequenced_message.dispatch = {
  ["T"] = odx_odxsecuritytoken_pts_itch_v1_0.seconds_message.dissect,
  ["S"] = odx_odxsecuritytoken_pts_itch_v1_0.system_event_message.dissect,
  ["L"] = odx_odxsecuritytoken_pts_itch_v1_0.price_tick_size_message.dissect,
  ["R"] = odx_odxsecuritytoken_pts_itch_v1_0.orderbook_directory_message.dissect,
  ["H"] = odx_odxsecuritytoken_pts_itch_v1_0.trading_state_message.dissect,
  ["A"] = odx_odxsecuritytoken_pts_itch_v1_0.order_added_message.dissect,
  ["C"] = odx_odxsecuritytoken_pts_itch_v1_0.order_executed_with_price_message.dissect,
  ["D"] = odx_odxsecuritytoken_pts_itch_v1_0.order_deleted_message.dissect,
  ["U"] = odx_odxsecuritytoken_pts_itch_v1_0.order_replaced_message.dissect,
  ["O"] = odx_odxsecuritytoken_pts_itch_v1_0.order_book_state_message.dissect,
  ["Z"] = odx_odxsecuritytoken_pts_itch_v1_0.equilibrium_price_update_message.dissect,
}

-- Dissect: Sequenced Message
odx_odxsecuritytoken_pts_itch_v1_0.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = odx_odxsecuritytoken_pts_itch_v1_0.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

odx_odxsecuritytoken_pts_itch_v1_0.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
odx_odxsecuritytoken_pts_itch_v1_0.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
odx_odxsecuritytoken_pts_itch_v1_0.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
odx_odxsecuritytoken_pts_itch_v1_0.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = odx_odxsecuritytoken_pts_itch_v1_0.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(odx_odxsecuritytoken_pts_itch_v1_0.accepted_sequence_number.current)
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
          local sequence = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if odx_odxsecuritytoken_pts_itch_v1_0.stream_frame ~= packet.number or odx_odxsecuritytoken_pts_itch_v1_0.stream_occurrence >= #memo then
          odx_odxsecuritytoken_pts_itch_v1_0.stream_frame = packet.number
          odx_odxsecuritytoken_pts_itch_v1_0.stream_occurrence = 0
        end
        odx_odxsecuritytoken_pts_itch_v1_0.stream_occurrence = odx_odxsecuritytoken_pts_itch_v1_0.stream_occurrence + 1
        local value = memo[odx_odxsecuritytoken_pts_itch_v1_0.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 11 values
  index, sequenced_message_type = odx_odxsecuritytoken_pts_itch_v1_0.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 11 branches
  index = odx_odxsecuritytoken_pts_itch_v1_0.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
odx_odxsecuritytoken_pts_itch_v1_0.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = odx_odxsecuritytoken_pts_itch_v1_0.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.sequenced_data_packet, buffer(offset, 0))
    local current = odx_odxsecuritytoken_pts_itch_v1_0.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    odx_odxsecuritytoken_pts_itch_v1_0.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

odx_odxsecuritytoken_pts_itch_v1_0.login_rejected_packet = {}

-- Size: Login Rejected Packet
odx_odxsecuritytoken_pts_itch_v1_0.login_rejected_packet.size =
  odx_odxsecuritytoken_pts_itch_v1_0.reject_reason_code.size

-- Display: Login Rejected Packet
odx_odxsecuritytoken_pts_itch_v1_0.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
odx_odxsecuritytoken_pts_itch_v1_0.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = odx_odxsecuritytoken_pts_itch_v1_0.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
odx_odxsecuritytoken_pts_itch_v1_0.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.login_rejected_packet, buffer(offset, 0))
    local index = odx_odxsecuritytoken_pts_itch_v1_0.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxsecuritytoken_pts_itch_v1_0.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

odx_odxsecuritytoken_pts_itch_v1_0.login_accepted_packet = {}

-- Size: Login Accepted Packet
odx_odxsecuritytoken_pts_itch_v1_0.login_accepted_packet.size =
  odx_odxsecuritytoken_pts_itch_v1_0.accepted_session.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.accepted_sequence_number.size

-- Display: Login Accepted Packet
odx_odxsecuritytoken_pts_itch_v1_0.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
odx_odxsecuritytoken_pts_itch_v1_0.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = odx_odxsecuritytoken_pts_itch_v1_0.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = odx_odxsecuritytoken_pts_itch_v1_0.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  odx_odxsecuritytoken_pts_itch_v1_0.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    odx_odxsecuritytoken_pts_itch_v1_0.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
odx_odxsecuritytoken_pts_itch_v1_0.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.login_accepted_packet, buffer(offset, 0))
    local index = odx_odxsecuritytoken_pts_itch_v1_0.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxsecuritytoken_pts_itch_v1_0.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

odx_odxsecuritytoken_pts_itch_v1_0.debug_packet = {}

-- Calculate size of: Debug Packet
odx_odxsecuritytoken_pts_itch_v1_0.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
odx_odxsecuritytoken_pts_itch_v1_0.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
odx_odxsecuritytoken_pts_itch_v1_0.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = odx_odxsecuritytoken_pts_itch_v1_0.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
odx_odxsecuritytoken_pts_itch_v1_0.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.debug_packet, buffer(offset, 0))
    local index = odx_odxsecuritytoken_pts_itch_v1_0.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxsecuritytoken_pts_itch_v1_0.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

odx_odxsecuritytoken_pts_itch_v1_0.server_payload = {}

-- Dispatch: Server Payload
odx_odxsecuritytoken_pts_itch_v1_0.server_payload.dispatch = {
  ["+"] = odx_odxsecuritytoken_pts_itch_v1_0.debug_packet.dissect,
  ["A"] = odx_odxsecuritytoken_pts_itch_v1_0.login_accepted_packet.dissect,
  ["J"] = odx_odxsecuritytoken_pts_itch_v1_0.login_rejected_packet.dissect,
  ["S"] = odx_odxsecuritytoken_pts_itch_v1_0.sequenced_data_packet.dissect,
  ["H"] = odx_odxsecuritytoken_pts_itch_v1_0.server_heartbeat.dissect,
  ["Z"] = odx_odxsecuritytoken_pts_itch_v1_0.end_of_session.dissect,
}

-- Dissect: Server Payload
odx_odxsecuritytoken_pts_itch_v1_0.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = odx_odxsecuritytoken_pts_itch_v1_0.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: Packet header of a packet sent by the server

odx_odxsecuritytoken_pts_itch_v1_0.server_packet_header = {}

-- Size: Server Packet Header
odx_odxsecuritytoken_pts_itch_v1_0.server_packet_header.size =
  odx_odxsecuritytoken_pts_itch_v1_0.packet_length.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.server_packet_type.size

-- Display: Server Packet Header
odx_odxsecuritytoken_pts_itch_v1_0.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
odx_odxsecuritytoken_pts_itch_v1_0.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = odx_odxsecuritytoken_pts_itch_v1_0.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = odx_odxsecuritytoken_pts_itch_v1_0.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
odx_odxsecuritytoken_pts_itch_v1_0.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.server_packet_header, buffer(offset, 0))
    local index = odx_odxsecuritytoken_pts_itch_v1_0.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxsecuritytoken_pts_itch_v1_0.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

odx_odxsecuritytoken_pts_itch_v1_0.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
odx_odxsecuritytoken_pts_itch_v1_0.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
odx_odxsecuritytoken_pts_itch_v1_0.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = odx_odxsecuritytoken_pts_itch_v1_0.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = odx_odxsecuritytoken_pts_itch_v1_0.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
odx_odxsecuritytoken_pts_itch_v1_0.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(odx_odxsecuritytoken_pts_itch_v1_0.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_odx_odxsecuritytoken_pts_itch_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(odx_odxsecuritytoken_pts_itch_v1_0.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_odx_odxsecuritytoken_pts_itch_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < odx_odxsecuritytoken_pts_itch_v1_0.server_packet_header.size then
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

odx_odxsecuritytoken_pts_itch_v1_0.server_packet = {}

-- Verify required size of Tcp packet
odx_odxsecuritytoken_pts_itch_v1_0.server_packet.requiredsize = function(buffer)
  return buffer:len() >= odx_odxsecuritytoken_pts_itch_v1_0.server_packet_header.size
end

-- Dissect Server Packet
odx_odxsecuritytoken_pts_itch_v1_0.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = odx_odxsecuritytoken_pts_itch_v1_0.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
    data.seconds.frames[packet.number] = data.seconds.last
  end
  odx_odxsecuritytoken_pts_itch_v1_0.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  odx_odxsecuritytoken_pts_itch_v1_0.seconds.current = data.seconds.frames[packet.number]
  odx_odxsecuritytoken_pts_itch_v1_0.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_odx_odxsecuritytoken_pts_itch_v1_0.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = odx_odxsecuritytoken_pts_itch_v1_0.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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

odx_odxsecuritytoken_pts_itch_v1_0.logout_request = {}

-- Display: Logout Request
odx_odxsecuritytoken_pts_itch_v1_0.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
odx_odxsecuritytoken_pts_itch_v1_0.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

odx_odxsecuritytoken_pts_itch_v1_0.client_heartbeat = {}

-- Display: Client Heartbeat
odx_odxsecuritytoken_pts_itch_v1_0.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
odx_odxsecuritytoken_pts_itch_v1_0.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = odx_odxsecuritytoken_pts_itch_v1_0.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String
  index, unsequenced_message_type = odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Unsequenced Message
  local size_of_unsequenced_message = packet_length - 2

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_message.dissect(buffer, index, packet, parent, size_of_unsequenced_message)

  return index
end

-- Dissect: Unsequenced Data Packet
odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

odx_odxsecuritytoken_pts_itch_v1_0.login_request_packet = {}

-- Size: Login Request Packet
odx_odxsecuritytoken_pts_itch_v1_0.login_request_packet.size =
  odx_odxsecuritytoken_pts_itch_v1_0.username.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.password.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.requested_session.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.requested_sequence_number.size

-- Display: Login Request Packet
odx_odxsecuritytoken_pts_itch_v1_0.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
odx_odxsecuritytoken_pts_itch_v1_0.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = odx_odxsecuritytoken_pts_itch_v1_0.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = odx_odxsecuritytoken_pts_itch_v1_0.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = odx_odxsecuritytoken_pts_itch_v1_0.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = odx_odxsecuritytoken_pts_itch_v1_0.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
odx_odxsecuritytoken_pts_itch_v1_0.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.login_request_packet, buffer(offset, 0))
    local index = odx_odxsecuritytoken_pts_itch_v1_0.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxsecuritytoken_pts_itch_v1_0.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

odx_odxsecuritytoken_pts_itch_v1_0.client_payload = {}

-- Dispatch: Client Payload
odx_odxsecuritytoken_pts_itch_v1_0.client_payload.dispatch = {
  ["+"] = odx_odxsecuritytoken_pts_itch_v1_0.debug_packet.dissect,
  ["L"] = odx_odxsecuritytoken_pts_itch_v1_0.login_request_packet.dissect,
  ["U"] = odx_odxsecuritytoken_pts_itch_v1_0.unsequenced_data_packet.dissect,
  ["R"] = odx_odxsecuritytoken_pts_itch_v1_0.client_heartbeat.dissect,
  ["O"] = odx_odxsecuritytoken_pts_itch_v1_0.logout_request.dissect,
}

-- Dissect: Client Payload
odx_odxsecuritytoken_pts_itch_v1_0.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = odx_odxsecuritytoken_pts_itch_v1_0.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: Packet header of a packet sent by the client

odx_odxsecuritytoken_pts_itch_v1_0.client_packet_header = {}

-- Size: Client Packet Header
odx_odxsecuritytoken_pts_itch_v1_0.client_packet_header.size =
  odx_odxsecuritytoken_pts_itch_v1_0.packet_length.size + 
  odx_odxsecuritytoken_pts_itch_v1_0.client_packet_type.size

-- Display: Client Packet Header
odx_odxsecuritytoken_pts_itch_v1_0.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
odx_odxsecuritytoken_pts_itch_v1_0.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = odx_odxsecuritytoken_pts_itch_v1_0.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = odx_odxsecuritytoken_pts_itch_v1_0.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
odx_odxsecuritytoken_pts_itch_v1_0.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.client_packet_header, buffer(offset, 0))
    local index = odx_odxsecuritytoken_pts_itch_v1_0.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxsecuritytoken_pts_itch_v1_0.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

odx_odxsecuritytoken_pts_itch_v1_0.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
odx_odxsecuritytoken_pts_itch_v1_0.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
odx_odxsecuritytoken_pts_itch_v1_0.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = odx_odxsecuritytoken_pts_itch_v1_0.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = odx_odxsecuritytoken_pts_itch_v1_0.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
odx_odxsecuritytoken_pts_itch_v1_0.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(odx_odxsecuritytoken_pts_itch_v1_0.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_odx_odxsecuritytoken_pts_itch_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = odx_odxsecuritytoken_pts_itch_v1_0.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(odx_odxsecuritytoken_pts_itch_v1_0.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_odx_odxsecuritytoken_pts_itch_v1_0.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_odx_odxsecuritytoken_pts_itch_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < odx_odxsecuritytoken_pts_itch_v1_0.client_packet_header.size then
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

odx_odxsecuritytoken_pts_itch_v1_0.client_packet = {}

-- Verify required size of Tcp packet
odx_odxsecuritytoken_pts_itch_v1_0.client_packet.requiredsize = function(buffer)
  return buffer:len() >= odx_odxsecuritytoken_pts_itch_v1_0.client_packet_header.size
end

-- Dissect Client Packet
odx_odxsecuritytoken_pts_itch_v1_0.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_odx_odxsecuritytoken_pts_itch_v1_0.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = odx_odxsecuritytoken_pts_itch_v1_0.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_odx_odxsecuritytoken_pts_itch_v1_0.init()
  odx_odxsecuritytoken_pts_itch_v1_0.accepted_sequence_number.current = nil
  odx_odxsecuritytoken_pts_itch_v1_0.seconds.current = nil
  odx_odxsecuritytoken_pts_itch_v1_0.conversation.current = nil
  odx_odxsecuritytoken_pts_itch_v1_0.conversation.flows = {}
end

-- Connection roles for Odx OdxSecurityToken Pts Itch 1.0: Client is the initiator, Server is the acceptor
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
odx_odxsecuritytoken_pts_itch_v1_0.role = function(packet, buffer)
  if omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.acceptor_port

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
    if buffer ~= nil and not odx_odxsecuritytoken_pts_itch_v1_0.client_packet.fingerprint(buffer) and odx_odxsecuritytoken_pts_itch_v1_0.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_odx_odxsecuritytoken_pts_itch_v1_0.prefs.swap_sides then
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
odx_odxsecuritytoken_pts_itch_v1_0.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Odx OdxSecurityToken Pts Itch 1.0
function omi_odx_odxsecuritytoken_pts_itch_v1_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_odx_odxsecuritytoken_pts_itch_v1_0.name

  local role = odx_odxsecuritytoken_pts_itch_v1_0.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0, buffer(), omi_odx_odxsecuritytoken_pts_itch_v1_0.description, "("..buffer:len().." Bytes)")
    return odx_odxsecuritytoken_pts_itch_v1_0.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_odx_odxsecuritytoken_pts_itch_v1_0, buffer(), omi_odx_odxsecuritytoken_pts_itch_v1_0.description, "("..buffer:len().." Bytes)")
  return odx_odxsecuritytoken_pts_itch_v1_0.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
odx_odxsecuritytoken_pts_itch_v1_0.client_packet.fingerprint = function(buffer)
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
odx_odxsecuritytoken_pts_itch_v1_0.server_packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for Odx OdxSecurityToken Pts Itch 1.0 (Tcp)
local function omi_odx_odxsecuritytoken_pts_itch_v1_0_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not odx_odxsecuritytoken_pts_itch_v1_0.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not odx_odxsecuritytoken_pts_itch_v1_0.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_odx_odxsecuritytoken_pts_itch_v1_0
  omi_odx_odxsecuritytoken_pts_itch_v1_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Odx OdxSecurityToken Pts Itch 1.0 (Tcp)
local function omi_odx_odxsecuritytoken_pts_itch_v1_0_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not odx_odxsecuritytoken_pts_itch_v1_0.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not odx_odxsecuritytoken_pts_itch_v1_0.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_odx_odxsecuritytoken_pts_itch_v1_0
  omi_odx_odxsecuritytoken_pts_itch_v1_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Odx OdxSecurityToken Pts Itch 1.0 (Tcp): apply the heuristic of the sender's connection role
local function omi_odx_odxsecuritytoken_pts_itch_v1_0_tcp_heuristic(buffer, packet, parent)
  local role = odx_odxsecuritytoken_pts_itch_v1_0.role(packet)
  local initiator = omi_odx_odxsecuritytoken_pts_itch_v1_0_tcp_initiator_heuristic
  local acceptor = omi_odx_odxsecuritytoken_pts_itch_v1_0_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  odx_odxsecuritytoken_pts_itch_v1_0.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  odx_odxsecuritytoken_pts_itch_v1_0.swap(packet)

  return false
end

-- Register Heuristics for Odx OdxSecurityToken Pts Itch 1.0
omi_odx_odxsecuritytoken_pts_itch_v1_0:register_heuristic("tcp", omi_odx_odxsecuritytoken_pts_itch_v1_0_tcp_heuristic)

-- Register Odx OdxSecurityToken Pts Itch 1.0 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_odx_odxsecuritytoken_pts_itch_v1_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Osaka Digital Exchange
--   Version: 1.0
--   Date: Wednesday, November 15, 2023
--   Specification: ODX_PTS_ITCH (Security Token)_v1.0.pdf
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
