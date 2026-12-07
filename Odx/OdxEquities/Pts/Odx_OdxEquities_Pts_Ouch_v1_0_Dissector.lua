-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Odx OdxEquities Pts Ouch 1.0 Protocol
local omi_odx_odxequities_pts_ouch_v1_0 = Proto("Omi.Odx.OdxEquities.Pts.Ouch.v1.0", "Odx OdxEquities Pts Ouch 1.0")

-- Protocol table
local odx_odxequities_pts_ouch_v1_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Odx OdxEquities Pts Ouch 1.0 Fields
omi_odx_odxequities_pts_ouch_v1_0.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "odx.odxequities.pts.ouch.v1.0.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_odx_odxequities_pts_ouch_v1_0.fields.accepted_session = ProtoField.new("Accepted Session", "odx.odxequities.pts.ouch.v1.0.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_odx_odxequities_pts_ouch_v1_0.fields.buy_sell_indicator = ProtoField.new("Buy Sell Indicator", "odx.odxequities.pts.ouch.v1.0.buysellindicator", ftypes.STRING, nil, nil, nil, "Side of order")
omi_odx_odxequities_pts_ouch_v1_0.fields.capacity = ProtoField.new("Capacity", "odx.odxequities.pts.ouch.v1.0.capacity", ftypes.STRING, nil, nil, nil, "Designates the capacity of the firm placing the order")
omi_odx_odxequities_pts_ouch_v1_0.fields.cash_margin_type = ProtoField.new("Cash Margin Type", "odx.odxequities.pts.ouch.v1.0.cashmargintype", ftypes.STRING, nil, nil, nil, "Cash margin type of the order")
omi_odx_odxequities_pts_ouch_v1_0.fields.client_packet_type = ProtoField.new("Packet Type", "odx.odxequities.pts.ouch.v1.0.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_odx_odxequities_pts_ouch_v1_0.fields.client_reference = ProtoField.new("Client Reference", "odx.odxequities.pts.ouch.v1.0.clientreference", ftypes.STRING, nil, nil, nil, "Assigned by the client")
omi_odx_odxequities_pts_ouch_v1_0.fields.debug_text = ProtoField.new("Debug Text", "odx.odxequities.pts.ouch.v1.0.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_odx_odxequities_pts_ouch_v1_0.fields.decrement_quantity = ProtoField.new("Decrement Quantity", "odx.odxequities.pts.ouch.v1.0.decrementquantity", ftypes.UINT32, nil, nil, nil, "Number of shares decremented from the order")
omi_odx_odxequities_pts_ouch_v1_0.fields.display = ProtoField.new("Display", "odx.odxequities.pts.ouch.v1.0.display", ftypes.STRING, nil, nil, nil, "Instructions for order handling")
omi_odx_odxequities_pts_ouch_v1_0.fields.executed_quantity = ProtoField.new("Executed Quantity", "odx.odxequities.pts.ouch.v1.0.executedquantity", ftypes.UINT32, nil, nil, nil, "Incremental number of shares executed")
omi_odx_odxequities_pts_ouch_v1_0.fields.execution_price = ProtoField.new("Execution Price", "odx.odxequities.pts.ouch.v1.0.executionprice", ftypes.DOUBLE, nil, nil, nil, "Price at which the trade would have occurred")
omi_odx_odxequities_pts_ouch_v1_0.fields.existing_order_token = ProtoField.new("Existing Order Token", "odx.odxequities.pts.ouch.v1.0.existingordertoken", ftypes.UINT32, nil, nil, nil, "Must match exactly with that of the current live order")
omi_odx_odxequities_pts_ouch_v1_0.fields.firm_id = ProtoField.new("Firm Id", "odx.odxequities.pts.ouch.v1.0.firmid", ftypes.UINT32, nil, nil, nil, "Identifier for the order entry firm")
omi_odx_odxequities_pts_ouch_v1_0.fields.group = ProtoField.new("Group", "odx.odxequities.pts.ouch.v1.0.group", ftypes.STRING, nil, nil, nil, "Orderbook group identifier")
omi_odx_odxequities_pts_ouch_v1_0.fields.liquidity_indicator = ProtoField.new("Liquidity Indicator", "odx.odxequities.pts.ouch.v1.0.liquidityindicator", ftypes.STRING, nil, nil, nil, "Identifies whether this would-be trade was a result of a liquidity provider providing or liquidity taker taking the liquidity")
omi_odx_odxequities_pts_ouch_v1_0.fields.match_number = ProtoField.new("Match Number", "odx.odxequities.pts.ouch.v1.0.matchnumber", ftypes.UINT64, nil, nil, nil, "Day unique reference number of the match")
omi_odx_odxequities_pts_ouch_v1_0.fields.minimum_quantity = ProtoField.new("Minimum Quantity", "odx.odxequities.pts.ouch.v1.0.minimumquantity", ftypes.UINT32, nil, nil, nil, "Specifies the minimum acceptable quantity to execute")
omi_odx_odxequities_pts_ouch_v1_0.fields.order_canceled_reason = ProtoField.new("Order Canceled Reason", "odx.odxequities.pts.ouch.v1.0.ordercanceledreason", ftypes.STRING, nil, nil, nil, "Reason the order was reduced or canceled")
omi_odx_odxequities_pts_ouch_v1_0.fields.order_classification = ProtoField.new("Order Classification", "odx.odxequities.pts.ouch.v1.0.orderclassification", ftypes.STRING, nil, nil, nil, "High Frequency Trading order classification")
omi_odx_odxequities_pts_ouch_v1_0.fields.order_number = ProtoField.new("Order Number", "odx.odxequities.pts.ouch.v1.0.ordernumber", ftypes.UINT64, nil, nil, nil, "Day unique reference number of the order")
omi_odx_odxequities_pts_ouch_v1_0.fields.order_rejected_reason = ProtoField.new("Order Rejected Reason", "odx.odxequities.pts.ouch.v1.0.orderrejectedreason", ftypes.STRING, nil, nil, nil, "Reason the order was rejected")
omi_odx_odxequities_pts_ouch_v1_0.fields.order_state = ProtoField.new("Order State", "odx.odxequities.pts.ouch.v1.0.orderstate", ftypes.STRING, nil, nil, nil, "Order state upon acceptance")
omi_odx_odxequities_pts_ouch_v1_0.fields.order_token = ProtoField.new("Order Token", "odx.odxequities.pts.ouch.v1.0.ordertoken", ftypes.UINT32, nil, nil, nil, "Must be unique per Ouch account within a trading day and increasing")
omi_odx_odxequities_pts_ouch_v1_0.fields.orderbook_id = ProtoField.new("Orderbook Id", "odx.odxequities.pts.ouch.v1.0.orderbookid", ftypes.UINT32, nil, nil, nil, "4 digit Quick code")
omi_odx_odxequities_pts_ouch_v1_0.fields.packet_length = ProtoField.new("Packet Length", "odx.odxequities.pts.ouch.v1.0.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_odx_odxequities_pts_ouch_v1_0.fields.password = ProtoField.new("Password", "odx.odxequities.pts.ouch.v1.0.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_odx_odxequities_pts_ouch_v1_0.fields.previous_order_token = ProtoField.new("Previous Order Token", "odx.odxequities.pts.ouch.v1.0.previousordertoken", ftypes.UINT32, nil, nil, nil, "Order token of the replaced order")
omi_odx_odxequities_pts_ouch_v1_0.fields.price = ProtoField.new("Price", "odx.odxequities.pts.ouch.v1.0.price", ftypes.DOUBLE, nil, nil, nil, "Price of the order")
omi_odx_odxequities_pts_ouch_v1_0.fields.quantity = ProtoField.new("Quantity", "odx.odxequities.pts.ouch.v1.0.quantity", ftypes.UINT32, nil, nil, nil, "Number of shares")
omi_odx_odxequities_pts_ouch_v1_0.fields.quantity_prevented_from_trading = ProtoField.new("Quantity Prevented From Trading", "odx.odxequities.pts.ouch.v1.0.quantitypreventedfromtrading", ftypes.UINT32, nil, nil, nil, "Number of shares that would have executed if the trade had occurred")
omi_odx_odxequities_pts_ouch_v1_0.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "odx.odxequities.pts.ouch.v1.0.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_odx_odxequities_pts_ouch_v1_0.fields.replacement_order_token = ProtoField.new("Replacement Order Token", "odx.odxequities.pts.ouch.v1.0.replacementordertoken", ftypes.UINT32, nil, nil, nil, "Must be unique per Ouch account within a trading day and increasing")
omi_odx_odxequities_pts_ouch_v1_0.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "odx.odxequities.pts.ouch.v1.0.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_odx_odxequities_pts_ouch_v1_0.fields.requested_session = ProtoField.new("Requested Session", "odx.odxequities.pts.ouch.v1.0.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_odx_odxequities_pts_ouch_v1_0.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "odx.odxequities.pts.ouch.v1.0.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_odx_odxequities_pts_ouch_v1_0.fields.server_packet_type = ProtoField.new("Packet Type", "odx.odxequities.pts.ouch.v1.0.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_odx_odxequities_pts_ouch_v1_0.fields.system_event = ProtoField.new("System Event", "odx.odxequities.pts.ouch.v1.0.systemevent", ftypes.STRING, nil, nil, nil, "System event code")
omi_odx_odxequities_pts_ouch_v1_0.fields.time_in_force = ProtoField.new("Time In Force", "odx.odxequities.pts.ouch.v1.0.timeinforce", ftypes.UINT32, nil, nil, nil, "Specifies how long the order remains in effect")
omi_odx_odxequities_pts_ouch_v1_0.fields.timestamp = ProtoField.new("Timestamp", "odx.odxequities.pts.ouch.v1.0.timestamp", ftypes.UINT64, nil, nil, nil, "Number of nanoseconds past midnight")
omi_odx_odxequities_pts_ouch_v1_0.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "odx.odxequities.pts.ouch.v1.0.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_odx_odxequities_pts_ouch_v1_0.fields.username = ProtoField.new("Username", "odx.odxequities.pts.ouch.v1.0.username", ftypes.STRING, nil, nil, nil, "Session username")

-- Odx OdxEquities Pts Ouch 1.0 Framing
omi_odx_odxequities_pts_ouch_v1_0.fields.client_packet = ProtoField.new("Packet", "odx.odxequities.pts.ouch.v1.0.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_odx_odxequities_pts_ouch_v1_0.fields.client_packet_header = ProtoField.new("Packet Header", "odx.odxequities.pts.ouch.v1.0.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_odx_odxequities_pts_ouch_v1_0.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "odx.odxequities.pts.ouch.v1.0.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_odx_odxequities_pts_ouch_v1_0.fields.server_packet = ProtoField.new("Packet", "odx.odxequities.pts.ouch.v1.0.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_odx_odxequities_pts_ouch_v1_0.fields.server_packet_header = ProtoField.new("Packet Header", "odx.odxequities.pts.ouch.v1.0.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_odx_odxequities_pts_ouch_v1_0.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "odx.odxequities.pts.ouch.v1.0.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Odx OdxEquities Pts 1.0 Application Messages
omi_odx_odxequities_pts_ouch_v1_0.fields.cancel_order_message = ProtoField.new("Cancel Order Message", "odx.odxequities.pts.ouch.v1.0.cancelordermessage", ftypes.STRING, nil, nil, nil, "A Cancel Order Message is used to request that an order be canceled")
omi_odx_odxequities_pts_ouch_v1_0.fields.enter_order_message = ProtoField.new("Enter Order Message", "odx.odxequities.pts.ouch.v1.0.enterordermessage", ftypes.STRING, nil, nil, nil, "An Enter Order Message is used to enter a new order into the ODX PTS execution system")
omi_odx_odxequities_pts_ouch_v1_0.fields.order_accepted_message = ProtoField.new("Order Accepted Message", "odx.odxequities.pts.ouch.v1.0.orderacceptedmessage", ftypes.STRING, nil, nil, nil, "An Order Accepted Message acknowledges the receipt and acceptance of a valid Enter Order Message")
omi_odx_odxequities_pts_ouch_v1_0.fields.order_aiq_canceled_message = ProtoField.new("Order Aiq Canceled Message", "odx.odxequities.pts.ouch.v1.0.orderaiqcanceledmessage", ftypes.STRING, nil, nil, nil, "An Order AIQ Canceled Message informs that an order has been canceled by the ODX PTS trading system to prevent a self-trade")
omi_odx_odxequities_pts_ouch_v1_0.fields.order_canceled_message = ProtoField.new("Order Canceled Message", "odx.odxequities.pts.ouch.v1.0.ordercanceledmessage", ftypes.STRING, nil, nil, nil, "An Order Canceled Message informs that an order has been canceled")
omi_odx_odxequities_pts_ouch_v1_0.fields.order_executed_message = ProtoField.new("Order Executed Message", "odx.odxequities.pts.ouch.v1.0.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "An Order Executed Message informs that all or part of an order has been executed")
omi_odx_odxequities_pts_ouch_v1_0.fields.order_rejected_message = ProtoField.new("Order Rejected Message", "odx.odxequities.pts.ouch.v1.0.orderrejectedmessage", ftypes.STRING, nil, nil, nil, "An Order Rejected Message may be sent in response to an Enter Order Message if the order cannot be accepted")
omi_odx_odxequities_pts_ouch_v1_0.fields.order_replaced_message = ProtoField.new("Order Replaced Message", "odx.odxequities.pts.ouch.v1.0.orderreplacedmessage", ftypes.STRING, nil, nil, nil, "An Order Replaced Message acknowledges the receipt and acceptance of a valid Replace Order Message")
omi_odx_odxequities_pts_ouch_v1_0.fields.replace_order_message = ProtoField.new("Replace Order Message", "odx.odxequities.pts.ouch.v1.0.replaceordermessage", ftypes.STRING, nil, nil, nil, "A Replace Order Message is used to modify an existing order")
omi_odx_odxequities_pts_ouch_v1_0.fields.system_event_message = ProtoField.new("System Event Message", "odx.odxequities.pts.ouch.v1.0.systemeventmessage", ftypes.STRING, nil, nil, nil, "A System Event Message signals a ODX PTS system wide event")

-- Odx OdxEquities Pts 1.0 Session Messages
omi_odx_odxequities_pts_ouch_v1_0.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "odx.odxequities.pts.ouch.v1.0.clientheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_odx_odxequities_pts_ouch_v1_0.fields.debug_packet = ProtoField.new("Debug Packet", "odx.odxequities.pts.ouch.v1.0.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_odx_odxequities_pts_ouch_v1_0.fields.end_of_session = ProtoField.new("End Of Session", "odx.odxequities.pts.ouch.v1.0.endofsession", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_odx_odxequities_pts_ouch_v1_0.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "odx.odxequities.pts.ouch.v1.0.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_odx_odxequities_pts_ouch_v1_0.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "odx.odxequities.pts.ouch.v1.0.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_odx_odxequities_pts_ouch_v1_0.fields.login_request_packet = ProtoField.new("Login Request Packet", "odx.odxequities.pts.ouch.v1.0.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_odx_odxequities_pts_ouch_v1_0.fields.logout_request = ProtoField.new("Logout Request", "odx.odxequities.pts.ouch.v1.0.logoutrequest", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_odx_odxequities_pts_ouch_v1_0.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "odx.odxequities.pts.ouch.v1.0.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_odx_odxequities_pts_ouch_v1_0.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "odx.odxequities.pts.ouch.v1.0.serverheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_odx_odxequities_pts_ouch_v1_0.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "odx.odxequities.pts.ouch.v1.0.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Odx OdxEquities Pts Ouch 1.0 Generated Fields
omi_odx_odxequities_pts_ouch_v1_0.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "odx.odxequities.pts.ouch.v1.0.sequenceddatapacketsequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_odx_odxequities_pts_ouch_v1_0.experts.not_a_number = ProtoExpert.new("odx.odxequities.pts.ouch.v1.0.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_odx_odxequities_pts_ouch_v1_0.experts.undecoded = ProtoExpert.new("odx.odxequities.pts.ouch.v1.0.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_odx_odxequities_pts_ouch_v1_0.experts.trailing_bytes = ProtoExpert.new("odx.odxequities.pts.ouch.v1.0.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_odx_odxequities_pts_ouch_v1_0.experts.packet_length_too_small = ProtoExpert.new("odx.odxequities.pts.ouch.v1.0.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Odx OdxEquities Pts Ouch 1.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 },
  { 5, "DateTime Asia/Tokyo", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
odx_odxequities_pts_ouch_v1_0.timestamp_format = 3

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

-- Odx OdxEquities Pts Ouch 1.0 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.sequences = true

-- Register Odx OdxEquities Pts Ouch 1.0 Show Options
omi_odx_odxequities_pts_ouch_v1_0.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_odx_odxequities_pts_ouch_v1_0.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_odx_odxequities_pts_ouch_v1_0.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_odx_odxequities_pts_ouch_v1_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_odx_odxequities_pts_ouch_v1_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_odx_odxequities_pts_ouch_v1_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_odx_odxequities_pts_ouch_v1_0.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_odx_odxequities_pts_ouch_v1_0.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_odx_odxequities_pts_ouch_v1_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_odx_odxequities_pts_ouch_v1_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_odx_odxequities_pts_ouch_v1_0.prefs.show_application_messages then
    show.application_messages = omi_odx_odxequities_pts_ouch_v1_0.prefs.show_application_messages
  end
  if show.headers ~= omi_odx_odxequities_pts_ouch_v1_0.prefs.show_headers then
    show.headers = omi_odx_odxequities_pts_ouch_v1_0.prefs.show_headers
  end
  if show.session_messages ~= omi_odx_odxequities_pts_ouch_v1_0.prefs.show_session_messages then
    show.session_messages = omi_odx_odxequities_pts_ouch_v1_0.prefs.show_session_messages
  end
  if show.structs ~= omi_odx_odxequities_pts_ouch_v1_0.prefs.show_structs then
    show.structs = omi_odx_odxequities_pts_ouch_v1_0.prefs.show_structs
  end
  if show.sequences ~= omi_odx_odxequities_pts_ouch_v1_0.prefs.show_sequences then
    show.sequences = omi_odx_odxequities_pts_ouch_v1_0.prefs.show_sequences
  end
  if odx_odxequities_pts_ouch_v1_0.timestamp_format ~= omi_odx_odxequities_pts_ouch_v1_0.prefs.timestamp_format then
    odx_odxequities_pts_ouch_v1_0.timestamp_format = omi_odx_odxequities_pts_ouch_v1_0.prefs.timestamp_format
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
odx_odxequities_pts_ouch_v1_0.conversation = {}
odx_odxequities_pts_ouch_v1_0.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
odx_odxequities_pts_ouch_v1_0.stream_frame = nil
odx_odxequities_pts_ouch_v1_0.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
odx_odxequities_pts_ouch_v1_0.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
odx_odxequities_pts_ouch_v1_0.conversation.data = function(packet)
  local key = odx_odxequities_pts_ouch_v1_0.conversation.key(packet)
  local data = odx_odxequities_pts_ouch_v1_0.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    odx_odxequities_pts_ouch_v1_0.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
odx_odxequities_pts_ouch_v1_0.conversation.current = nil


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
-- Odx OdxEquities Pts Ouch 1.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

odx_odxequities_pts_ouch_v1_0.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
odx_odxequities_pts_ouch_v1_0.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
odx_odxequities_pts_ouch_v1_0.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
odx_odxequities_pts_ouch_v1_0.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_odx_odxequities_pts_ouch_v1_0.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = odx_odxequities_pts_ouch_v1_0.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

odx_odxequities_pts_ouch_v1_0.accepted_session = {}

-- Size: Accepted Session
odx_odxequities_pts_ouch_v1_0.accepted_session.size = 10

-- Display: Accepted Session
odx_odxequities_pts_ouch_v1_0.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
odx_odxequities_pts_ouch_v1_0.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = odx_odxequities_pts_ouch_v1_0.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Sell Indicator: Side of order

odx_odxequities_pts_ouch_v1_0.buy_sell_indicator = {}

-- Size: Buy Sell Indicator
odx_odxequities_pts_ouch_v1_0.buy_sell_indicator.size = 1

-- Parse: Buy Sell Indicator
odx_odxequities_pts_ouch_v1_0.buy_sell_indicator.parse = TvbRange.string

-- Display: Buy Sell Indicator
odx_odxequities_pts_ouch_v1_0.buy_sell_indicator.labels = {
  ["B"] = "Buy Sell Indicator: Buy (B)",
  ["S"] = "Buy Sell Indicator: Sell (S)",
  ["T"] = "Buy Sell Indicator: Short Sell (T)",
  ["E"] = "Buy Sell Indicator: Short Sell Exempt (E)",
}

odx_odxequities_pts_ouch_v1_0.buy_sell_indicator.display = function(value)
  return odx_odxequities_pts_ouch_v1_0.buy_sell_indicator.labels[value] or "Buy Sell Indicator: Unknown("..value..")"
end

-- Dissect: Buy Sell Indicator
odx_odxequities_pts_ouch_v1_0.buy_sell_indicator.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.buy_sell_indicator.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.buy_sell_indicator.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.buy_sell_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.buy_sell_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Capacity: Designates the capacity of the firm placing the order

odx_odxequities_pts_ouch_v1_0.capacity = {}

-- Size: Capacity
odx_odxequities_pts_ouch_v1_0.capacity.size = 1

-- Parse: Capacity
odx_odxequities_pts_ouch_v1_0.capacity.parse = TvbRange.string

-- Display: Capacity
odx_odxequities_pts_ouch_v1_0.capacity.labels = {
  ["A"] = "Capacity: Agency (A)",
  ["P"] = "Capacity: Principal (P)",
}

odx_odxequities_pts_ouch_v1_0.capacity.display = function(value)
  return odx_odxequities_pts_ouch_v1_0.capacity.labels[value] or "Capacity: Unknown("..value..")"
end

-- Dissect: Capacity
odx_odxequities_pts_ouch_v1_0.capacity.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.capacity.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.capacity.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cash Margin Type: Cash margin type of the order

odx_odxequities_pts_ouch_v1_0.cash_margin_type = {}

-- Size: Cash Margin Type
odx_odxequities_pts_ouch_v1_0.cash_margin_type.size = 1

-- Parse: Cash Margin Type
odx_odxequities_pts_ouch_v1_0.cash_margin_type.parse = TvbRange.string

-- Display: Cash Margin Type
odx_odxequities_pts_ouch_v1_0.cash_margin_type.labels = {
  ["1"] = "Cash Margin Type: Cash (1)",
  ["2"] = "Cash Margin Type: Margin Open Negotiable (2)",
  ["3"] = "Cash Margin Type: Margin Close Negotiable (3)",
  ["4"] = "Cash Margin Type: Margin Open Standardized (4)",
  ["5"] = "Cash Margin Type: Margin Close Standardized (5)",
}

odx_odxequities_pts_ouch_v1_0.cash_margin_type.display = function(value)
  return odx_odxequities_pts_ouch_v1_0.cash_margin_type.labels[value] or "Cash Margin Type: Unknown("..value..")"
end

-- Dissect: Cash Margin Type
odx_odxequities_pts_ouch_v1_0.cash_margin_type.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.cash_margin_type.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.cash_margin_type.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.cash_margin_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.cash_margin_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type sent by the client

odx_odxequities_pts_ouch_v1_0.client_packet_type = {}

-- Size: Client Packet Type
odx_odxequities_pts_ouch_v1_0.client_packet_type.size = 1

-- Parse: Client Packet Type
odx_odxequities_pts_ouch_v1_0.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
odx_odxequities_pts_ouch_v1_0.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

odx_odxequities_pts_ouch_v1_0.client_packet_type.display = function(value)
  return odx_odxequities_pts_ouch_v1_0.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
odx_odxequities_pts_ouch_v1_0.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.client_packet_type.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.client_packet_type.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Reference: Assigned by the client

odx_odxequities_pts_ouch_v1_0.client_reference = {}

-- Size: Client Reference
odx_odxequities_pts_ouch_v1_0.client_reference.size = 10

-- Display: Client Reference
odx_odxequities_pts_ouch_v1_0.client_reference.display = function(value)
  return "Client Reference: "..value
end

-- Dissect: Client Reference
odx_odxequities_pts_ouch_v1_0.client_reference.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.client_reference.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = odx_odxequities_pts_ouch_v1_0.client_reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.client_reference, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debug Text: Free form human readable text

odx_odxequities_pts_ouch_v1_0.debug_text = {}

-- Display: Debug Text
odx_odxequities_pts_ouch_v1_0.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
odx_odxequities_pts_ouch_v1_0.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = odx_odxequities_pts_ouch_v1_0.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.debug_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Decrement Quantity: Number of shares decremented from the order

odx_odxequities_pts_ouch_v1_0.decrement_quantity = {}

-- Size: Decrement Quantity
odx_odxequities_pts_ouch_v1_0.decrement_quantity.size = 4

-- Parse: Decrement Quantity
odx_odxequities_pts_ouch_v1_0.decrement_quantity.parse = TvbRange.uint

-- Display: Decrement Quantity
odx_odxequities_pts_ouch_v1_0.decrement_quantity.display = function(value)
  return "Decrement Quantity: "..value
end

-- Dissect: Decrement Quantity
odx_odxequities_pts_ouch_v1_0.decrement_quantity.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.decrement_quantity.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.decrement_quantity.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.decrement_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.decrement_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display: Instructions for order handling

odx_odxequities_pts_ouch_v1_0.display = {}

-- Size: Display
odx_odxequities_pts_ouch_v1_0.display.size = 1

-- Parse: Display
odx_odxequities_pts_ouch_v1_0.display.parse = TvbRange.string

-- Display: Display
odx_odxequities_pts_ouch_v1_0.display.labels = {
  ["P"] = "Display: Post Only (P)",
}

odx_odxequities_pts_ouch_v1_0.display.display = function(value)
  return odx_odxequities_pts_ouch_v1_0.display.labels[value] or "Display: Unknown("..value..")"
end

-- Dissect: Display
odx_odxequities_pts_ouch_v1_0.display.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.display.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.display.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.display.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.display, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Quantity: Incremental number of shares executed

odx_odxequities_pts_ouch_v1_0.executed_quantity = {}

-- Size: Executed Quantity
odx_odxequities_pts_ouch_v1_0.executed_quantity.size = 4

-- Parse: Executed Quantity
odx_odxequities_pts_ouch_v1_0.executed_quantity.parse = TvbRange.uint

-- Display: Executed Quantity
odx_odxequities_pts_ouch_v1_0.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
odx_odxequities_pts_ouch_v1_0.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.executed_quantity.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.executed_quantity.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Price: Price at which the trade would have occurred

odx_odxequities_pts_ouch_v1_0.execution_price = {}

-- Size: Execution Price
odx_odxequities_pts_ouch_v1_0.execution_price.size = 4

-- Parse: Execution Price
odx_odxequities_pts_ouch_v1_0.execution_price.parse = TvbRange.uint

-- Display: Execution Price
odx_odxequities_pts_ouch_v1_0.execution_price.display = function(value)
  return "Execution Price: "..value
end

-- Translate: Execution Price
odx_odxequities_pts_ouch_v1_0.execution_price.translate = function(raw)
  return raw/10
end

-- Dissect: Execution Price
odx_odxequities_pts_ouch_v1_0.execution_price.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.execution_price.size
  local range = buffer(offset, length)
  local raw = odx_odxequities_pts_ouch_v1_0.execution_price.parse(range)
  local value = odx_odxequities_pts_ouch_v1_0.execution_price.translate(raw)
  local display = odx_odxequities_pts_ouch_v1_0.execution_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.execution_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Existing Order Token: Must match exactly with that of the current live order

odx_odxequities_pts_ouch_v1_0.existing_order_token = {}

-- Size: Existing Order Token
odx_odxequities_pts_ouch_v1_0.existing_order_token.size = 4

-- Parse: Existing Order Token
odx_odxequities_pts_ouch_v1_0.existing_order_token.parse = TvbRange.uint

-- Display: Existing Order Token
odx_odxequities_pts_ouch_v1_0.existing_order_token.display = function(value)
  return "Existing Order Token: "..value
end

-- Dissect: Existing Order Token
odx_odxequities_pts_ouch_v1_0.existing_order_token.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.existing_order_token.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.existing_order_token.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.existing_order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.existing_order_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Firm Id: Identifier for the order entry firm

odx_odxequities_pts_ouch_v1_0.firm_id = {}

-- Size: Firm Id
odx_odxequities_pts_ouch_v1_0.firm_id.size = 4

-- Parse: Firm Id
odx_odxequities_pts_ouch_v1_0.firm_id.parse = TvbRange.uint

-- Display: Firm Id
odx_odxequities_pts_ouch_v1_0.firm_id.display = function(value)
  return "Firm Id: "..value
end

-- Dissect: Firm Id
odx_odxequities_pts_ouch_v1_0.firm_id.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.firm_id.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.firm_id.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.firm_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.firm_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Group: Orderbook group identifier

odx_odxequities_pts_ouch_v1_0.group = {}

-- Size: Group
odx_odxequities_pts_ouch_v1_0.group.size = 4

-- Display: Group
odx_odxequities_pts_ouch_v1_0.group.display = function(value)
  return "Group: "..value
end

-- Dissect: Group
odx_odxequities_pts_ouch_v1_0.group.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.group.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = odx_odxequities_pts_ouch_v1_0.group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity Indicator: Identifies whether this would-be trade was a result of a liquidity provider
-- providing or liquidity taker taking the liquidity

odx_odxequities_pts_ouch_v1_0.liquidity_indicator = {}

-- Size: Liquidity Indicator
odx_odxequities_pts_ouch_v1_0.liquidity_indicator.size = 1

-- Parse: Liquidity Indicator
odx_odxequities_pts_ouch_v1_0.liquidity_indicator.parse = TvbRange.string

-- Display: Liquidity Indicator
odx_odxequities_pts_ouch_v1_0.liquidity_indicator.labels = {
  ["A"] = "Liquidity Indicator: Added (A)",
  ["R"] = "Liquidity Indicator: Removed (R)",
}

odx_odxequities_pts_ouch_v1_0.liquidity_indicator.display = function(value)
  return odx_odxequities_pts_ouch_v1_0.liquidity_indicator.labels[value] or "Liquidity Indicator: Unknown("..value..")"
end

-- Dissect: Liquidity Indicator
odx_odxequities_pts_ouch_v1_0.liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.liquidity_indicator.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.liquidity_indicator.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.liquidity_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.liquidity_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: Day unique reference number of the match

odx_odxequities_pts_ouch_v1_0.match_number = {}

-- Size: Match Number
odx_odxequities_pts_ouch_v1_0.match_number.size = 8

-- Parse: Match Number
odx_odxequities_pts_ouch_v1_0.match_number.parse = TvbRange.uint64

-- Display: Match Number
odx_odxequities_pts_ouch_v1_0.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
odx_odxequities_pts_ouch_v1_0.match_number.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.match_number.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.match_number.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Quantity: Specifies the minimum acceptable quantity to execute

odx_odxequities_pts_ouch_v1_0.minimum_quantity = {}

-- Size: Minimum Quantity
odx_odxequities_pts_ouch_v1_0.minimum_quantity.size = 4

-- Parse: Minimum Quantity
odx_odxequities_pts_ouch_v1_0.minimum_quantity.parse = TvbRange.uint

-- Display: Minimum Quantity
odx_odxequities_pts_ouch_v1_0.minimum_quantity.display = function(value)
  return "Minimum Quantity: "..value
end

-- Dissect: Minimum Quantity
odx_odxequities_pts_ouch_v1_0.minimum_quantity.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.minimum_quantity.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.minimum_quantity.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.minimum_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.minimum_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Canceled Reason: Reason the order was reduced or canceled

odx_odxequities_pts_ouch_v1_0.order_canceled_reason = {}

-- Size: Order Canceled Reason
odx_odxequities_pts_ouch_v1_0.order_canceled_reason.size = 1

-- Parse: Order Canceled Reason
odx_odxequities_pts_ouch_v1_0.order_canceled_reason.parse = TvbRange.string

-- Display: Order Canceled Reason
odx_odxequities_pts_ouch_v1_0.order_canceled_reason.labels = {
  ["U"] = "Order Canceled Reason: User Requested Cancel (U)",
  ["L"] = "Order Canceled Reason: User Logged Off (L)",
  ["S"] = "Order Canceled Reason: Canceled By Supervisory Terminal (S)",
  ["I"] = "Order Canceled Reason: Immediate Order Remaining Quantity Canceled (I)",
  ["M"] = "Order Canceled Reason: Order Expired During Match (M)",
  ["X"] = "Order Canceled Reason: Invalid Price (X)",
  ["Z"] = "Order Canceled Reason: Invalid Quantity (Z)",
  ["N"] = "Order Canceled Reason: Invalid Minimum Quantity (N)",
  ["Y"] = "Order Canceled Reason: Invalid Order Type (Y)",
  ["D"] = "Order Canceled Reason: Invalid Display Type (D)",
  ["V"] = "Order Canceled Reason: Exceeded Order Value Limit (V)",
  ["i"] = "Order Canceled Reason: Short Sell Order Restriction (i)",
  ["R"] = "Order Canceled Reason: Order Not Allowed At This Time (R)",
  ["F"] = "Order Canceled Reason: Flow Control Throttled (F)",
  ["G"] = "Order Canceled Reason: Margin Order Canceled Due To Margin Restriction (G)",
  ["O"] = "Order Canceled Reason: Other (O)",
}

odx_odxequities_pts_ouch_v1_0.order_canceled_reason.display = function(value)
  return odx_odxequities_pts_ouch_v1_0.order_canceled_reason.labels[value] or "Order Canceled Reason: Unknown("..value..")"
end

-- Dissect: Order Canceled Reason
odx_odxequities_pts_ouch_v1_0.order_canceled_reason.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.order_canceled_reason.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.order_canceled_reason.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.order_canceled_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.order_canceled_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Classification: High Frequency Trading order classification

odx_odxequities_pts_ouch_v1_0.order_classification = {}

-- Size: Order Classification
odx_odxequities_pts_ouch_v1_0.order_classification.size = 1

-- Parse: Order Classification
odx_odxequities_pts_ouch_v1_0.order_classification.parse = TvbRange.string

-- Display: Order Classification
odx_odxequities_pts_ouch_v1_0.order_classification.labels = {
  ["1"] = "Order Classification: Non Hft (1)",
  ["3"] = "Order Classification: Hft Market Making Strategy (3)",
  ["4"] = "Order Classification: Hft Arbitrage Strategy (4)",
  ["5"] = "Order Classification: Hft Directional Strategy (5)",
  ["6"] = "Order Classification: Hft Other Strategy (6)",
}

odx_odxequities_pts_ouch_v1_0.order_classification.display = function(value)
  return odx_odxequities_pts_ouch_v1_0.order_classification.labels[value] or "Order Classification: Unknown("..value..")"
end

-- Dissect: Order Classification
odx_odxequities_pts_ouch_v1_0.order_classification.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.order_classification.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.order_classification.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.order_classification.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.order_classification, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Number: Day unique reference number of the order

odx_odxequities_pts_ouch_v1_0.order_number = {}

-- Size: Order Number
odx_odxequities_pts_ouch_v1_0.order_number.size = 8

-- Parse: Order Number
odx_odxequities_pts_ouch_v1_0.order_number.parse = TvbRange.uint64

-- Display: Order Number
odx_odxequities_pts_ouch_v1_0.order_number.display = function(value)
  return "Order Number: "..value
end

-- Dissect: Order Number
odx_odxequities_pts_ouch_v1_0.order_number.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.order_number.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.order_number.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Rejected Reason: Reason the order was rejected

odx_odxequities_pts_ouch_v1_0.order_rejected_reason = {}

-- Size: Order Rejected Reason
odx_odxequities_pts_ouch_v1_0.order_rejected_reason.size = 1

-- Parse: Order Rejected Reason
odx_odxequities_pts_ouch_v1_0.order_rejected_reason.parse = TvbRange.string

-- Display: Order Rejected Reason
odx_odxequities_pts_ouch_v1_0.order_rejected_reason.labels = {
  ["H"] = "Order Rejected Reason: Trading Halt (H)",
  ["S"] = "Order Rejected Reason: Invalid Orderbook Identifier (S)",
  ["X"] = "Order Rejected Reason: Invalid Price (X)",
  ["Z"] = "Order Rejected Reason: Invalid Quantity (Z)",
  ["N"] = "Order Rejected Reason: Invalid Minimum Quantity (N)",
  ["Y"] = "Order Rejected Reason: Invalid Order Type (Y)",
  ["D"] = "Order Rejected Reason: Invalid Display Type (D)",
  ["V"] = "Order Rejected Reason: Exceeded Order Value Limit (V)",
  ["i"] = "Order Rejected Reason: Short Sell Order Restriction (i)",
  ["R"] = "Order Rejected Reason: Order Not Allowed At This Time (R)",
  ["F"] = "Order Rejected Reason: Flow Control Throttled (F)",
  ["G"] = "Order Rejected Reason: Invalid Margin Specification (G)",
  ["L"] = "Order Rejected Reason: Mpid Not Allowed For This Port (L)",
  ["c"] = "Order Rejected Reason: No Permission To Enter Order On Given Board (c)",
  ["O"] = "Order Rejected Reason: Other (O)",
}

odx_odxequities_pts_ouch_v1_0.order_rejected_reason.display = function(value)
  return odx_odxequities_pts_ouch_v1_0.order_rejected_reason.labels[value] or "Order Rejected Reason: Unknown("..value..")"
end

-- Dissect: Order Rejected Reason
odx_odxequities_pts_ouch_v1_0.order_rejected_reason.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.order_rejected_reason.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.order_rejected_reason.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.order_rejected_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.order_rejected_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order State: Order state upon acceptance

odx_odxequities_pts_ouch_v1_0.order_state = {}

-- Size: Order State
odx_odxequities_pts_ouch_v1_0.order_state.size = 1

-- Parse: Order State
odx_odxequities_pts_ouch_v1_0.order_state.parse = TvbRange.string

-- Display: Order State
odx_odxequities_pts_ouch_v1_0.order_state.labels = {
  ["L"] = "Order State: Live (L)",
  ["D"] = "Order State: Dead (D)",
}

odx_odxequities_pts_ouch_v1_0.order_state.display = function(value)
  return odx_odxequities_pts_ouch_v1_0.order_state.labels[value] or "Order State: Unknown("..value..")"
end

-- Dissect: Order State
odx_odxequities_pts_ouch_v1_0.order_state.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.order_state.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.order_state.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.order_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.order_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Token: Must be unique per Ouch account within a trading day and increasing

odx_odxequities_pts_ouch_v1_0.order_token = {}

-- Size: Order Token
odx_odxequities_pts_ouch_v1_0.order_token.size = 4

-- Parse: Order Token
odx_odxequities_pts_ouch_v1_0.order_token.parse = TvbRange.uint

-- Display: Order Token
odx_odxequities_pts_ouch_v1_0.order_token.display = function(value)
  return "Order Token: "..value
end

-- Dissect: Order Token
odx_odxequities_pts_ouch_v1_0.order_token.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.order_token.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.order_token.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.order_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orderbook Id: 4 digit Quick code

odx_odxequities_pts_ouch_v1_0.orderbook_id = {}

-- Size: Orderbook Id
odx_odxequities_pts_ouch_v1_0.orderbook_id.size = 4

-- Parse: Orderbook Id
odx_odxequities_pts_ouch_v1_0.orderbook_id.parse = TvbRange.uint

-- Display: Orderbook Id
odx_odxequities_pts_ouch_v1_0.orderbook_id.display = function(value)
  return "Orderbook Id: "..value
end

-- Dissect: Orderbook Id
odx_odxequities_pts_ouch_v1_0.orderbook_id.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.orderbook_id.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.orderbook_id.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.orderbook_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.orderbook_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of data message not including this field

odx_odxequities_pts_ouch_v1_0.packet_length = {}

-- Size: Packet Length
odx_odxequities_pts_ouch_v1_0.packet_length.size = 2

-- Parse: Packet Length
odx_odxequities_pts_ouch_v1_0.packet_length.parse = TvbRange.uint

-- Display: Packet Length
odx_odxequities_pts_ouch_v1_0.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
odx_odxequities_pts_ouch_v1_0.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.packet_length.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.packet_length.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

odx_odxequities_pts_ouch_v1_0.password = {}

-- Size: Password
odx_odxequities_pts_ouch_v1_0.password.size = 10

-- Display: Password
odx_odxequities_pts_ouch_v1_0.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
odx_odxequities_pts_ouch_v1_0.password.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = odx_odxequities_pts_ouch_v1_0.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Order Token: Order token of the replaced order

odx_odxequities_pts_ouch_v1_0.previous_order_token = {}

-- Size: Previous Order Token
odx_odxequities_pts_ouch_v1_0.previous_order_token.size = 4

-- Parse: Previous Order Token
odx_odxequities_pts_ouch_v1_0.previous_order_token.parse = TvbRange.uint

-- Display: Previous Order Token
odx_odxequities_pts_ouch_v1_0.previous_order_token.display = function(value)
  return "Previous Order Token: "..value
end

-- Dissect: Previous Order Token
odx_odxequities_pts_ouch_v1_0.previous_order_token.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.previous_order_token.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.previous_order_token.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.previous_order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.previous_order_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Price of the order

odx_odxequities_pts_ouch_v1_0.price = {}

-- Size: Price
odx_odxequities_pts_ouch_v1_0.price.size = 4

-- Parse: Price
odx_odxequities_pts_ouch_v1_0.price.parse = TvbRange.uint

-- Display: Price
odx_odxequities_pts_ouch_v1_0.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
odx_odxequities_pts_ouch_v1_0.price.translate = function(raw)
  return raw/10
end

-- Dissect: Price
odx_odxequities_pts_ouch_v1_0.price.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.price.size
  local range = buffer(offset, length)
  local raw = odx_odxequities_pts_ouch_v1_0.price.parse(range)
  local value = odx_odxequities_pts_ouch_v1_0.price.translate(raw)
  local display = odx_odxequities_pts_ouch_v1_0.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Number of shares

odx_odxequities_pts_ouch_v1_0.quantity = {}

-- Size: Quantity
odx_odxequities_pts_ouch_v1_0.quantity.size = 4

-- Parse: Quantity
odx_odxequities_pts_ouch_v1_0.quantity.parse = TvbRange.uint

-- Display: Quantity
odx_odxequities_pts_ouch_v1_0.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
odx_odxequities_pts_ouch_v1_0.quantity.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.quantity.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.quantity.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Prevented From Trading: Number of shares that would have executed if the trade had
-- occurred

odx_odxequities_pts_ouch_v1_0.quantity_prevented_from_trading = {}

-- Size: Quantity Prevented From Trading
odx_odxequities_pts_ouch_v1_0.quantity_prevented_from_trading.size = 4

-- Parse: Quantity Prevented From Trading
odx_odxequities_pts_ouch_v1_0.quantity_prevented_from_trading.parse = TvbRange.uint

-- Display: Quantity Prevented From Trading
odx_odxequities_pts_ouch_v1_0.quantity_prevented_from_trading.display = function(value)
  return "Quantity Prevented From Trading: "..value
end

-- Dissect: Quantity Prevented From Trading
odx_odxequities_pts_ouch_v1_0.quantity_prevented_from_trading.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.quantity_prevented_from_trading.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.quantity_prevented_from_trading.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.quantity_prevented_from_trading.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.quantity_prevented_from_trading, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

odx_odxequities_pts_ouch_v1_0.reject_reason_code = {}

-- Size: Reject Reason Code
odx_odxequities_pts_ouch_v1_0.reject_reason_code.size = 1

-- Parse: Reject Reason Code
odx_odxequities_pts_ouch_v1_0.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
odx_odxequities_pts_ouch_v1_0.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

odx_odxequities_pts_ouch_v1_0.reject_reason_code.display = function(value)
  return odx_odxequities_pts_ouch_v1_0.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
odx_odxequities_pts_ouch_v1_0.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.reject_reason_code.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.reject_reason_code.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Replacement Order Token: Must be unique per Ouch account within a trading day and increasing

odx_odxequities_pts_ouch_v1_0.replacement_order_token = {}

-- Size: Replacement Order Token
odx_odxequities_pts_ouch_v1_0.replacement_order_token.size = 4

-- Parse: Replacement Order Token
odx_odxequities_pts_ouch_v1_0.replacement_order_token.parse = TvbRange.uint

-- Display: Replacement Order Token
odx_odxequities_pts_ouch_v1_0.replacement_order_token.display = function(value)
  return "Replacement Order Token: "..value
end

-- Dissect: Replacement Order Token
odx_odxequities_pts_ouch_v1_0.replacement_order_token.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.replacement_order_token.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.replacement_order_token.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.replacement_order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.replacement_order_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

odx_odxequities_pts_ouch_v1_0.requested_sequence_number = {}

-- Size: Requested Sequence Number
odx_odxequities_pts_ouch_v1_0.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
odx_odxequities_pts_ouch_v1_0.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
odx_odxequities_pts_ouch_v1_0.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_odx_odxequities_pts_ouch_v1_0.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = odx_odxequities_pts_ouch_v1_0.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

odx_odxequities_pts_ouch_v1_0.requested_session = {}

-- Size: Requested Session
odx_odxequities_pts_ouch_v1_0.requested_session.size = 10

-- Display: Requested Session
odx_odxequities_pts_ouch_v1_0.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
odx_odxequities_pts_ouch_v1_0.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = odx_odxequities_pts_ouch_v1_0.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Value identifying sequenced message type

odx_odxequities_pts_ouch_v1_0.sequenced_message_type = {}

-- Size: Sequenced Message Type
odx_odxequities_pts_ouch_v1_0.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
odx_odxequities_pts_ouch_v1_0.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
odx_odxequities_pts_ouch_v1_0.sequenced_message_type.labels = {
  ["S"] = "Sequenced Message Type: System Event Message (S)",
  ["A"] = "Sequenced Message Type: Order Accepted Message (A)",
  ["U"] = "Sequenced Message Type: Order Replaced Message (U)",
  ["C"] = "Sequenced Message Type: Order Canceled Message (C)",
  ["D"] = "Sequenced Message Type: Order Aiq Canceled Message (D)",
  ["E"] = "Sequenced Message Type: Order Executed Message (E)",
  ["J"] = "Sequenced Message Type: Order Rejected Message (J)",
}

odx_odxequities_pts_ouch_v1_0.sequenced_message_type.display = function(value)
  return odx_odxequities_pts_ouch_v1_0.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
odx_odxequities_pts_ouch_v1_0.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.sequenced_message_type.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type sent by the server

odx_odxequities_pts_ouch_v1_0.server_packet_type = {}

-- Size: Server Packet Type
odx_odxequities_pts_ouch_v1_0.server_packet_type.size = 1

-- Parse: Server Packet Type
odx_odxequities_pts_ouch_v1_0.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
odx_odxequities_pts_ouch_v1_0.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

odx_odxequities_pts_ouch_v1_0.server_packet_type.display = function(value)
  return odx_odxequities_pts_ouch_v1_0.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
odx_odxequities_pts_ouch_v1_0.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.server_packet_type.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.server_packet_type.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- System Event: System event code

odx_odxequities_pts_ouch_v1_0.system_event = {}

-- Size: System Event
odx_odxequities_pts_ouch_v1_0.system_event.size = 1

-- Parse: System Event
odx_odxequities_pts_ouch_v1_0.system_event.parse = TvbRange.string

-- Display: System Event
odx_odxequities_pts_ouch_v1_0.system_event.labels = {
  ["S"] = "System Event: Start Of Day (S)",
  ["E"] = "System Event: End Of Day (E)",
}

odx_odxequities_pts_ouch_v1_0.system_event.display = function(value)
  return odx_odxequities_pts_ouch_v1_0.system_event.labels[value] or "System Event: Unknown("..value..")"
end

-- Dissect: System Event
odx_odxequities_pts_ouch_v1_0.system_event.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.system_event.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.system_event.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.system_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.system_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time In Force: Specifies how long the order remains in effect

odx_odxequities_pts_ouch_v1_0.time_in_force = {}

-- Size: Time In Force
odx_odxequities_pts_ouch_v1_0.time_in_force.size = 4

-- Parse: Time In Force
odx_odxequities_pts_ouch_v1_0.time_in_force.parse = TvbRange.uint

-- Display: Time In Force
odx_odxequities_pts_ouch_v1_0.time_in_force.labels = {
  [0] = "Time In Force: Immediate (0)",
  [99999] = "Time In Force: Day (99999)",
}

odx_odxequities_pts_ouch_v1_0.time_in_force.display = function(value)
  return odx_odxequities_pts_ouch_v1_0.time_in_force.labels[value] or "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
odx_odxequities_pts_ouch_v1_0.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.time_in_force.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.time_in_force.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.time_in_force, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Number of nanoseconds past midnight

odx_odxequities_pts_ouch_v1_0.timestamp = {}

-- Size: Timestamp
odx_odxequities_pts_ouch_v1_0.timestamp.size = 8

-- Parse: Timestamp
odx_odxequities_pts_ouch_v1_0.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
odx_odxequities_pts_ouch_v1_0.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if odx_odxequities_pts_ouch_v1_0.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if odx_odxequities_pts_ouch_v1_0.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if odx_odxequities_pts_ouch_v1_0.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." Asia/Tokyo"
      end

      local format = odx_odxequities_pts_ouch_v1_0.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
odx_odxequities_pts_ouch_v1_0.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.timestamp.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.timestamp.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Value identifying unsequenced message type

odx_odxequities_pts_ouch_v1_0.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
odx_odxequities_pts_ouch_v1_0.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
odx_odxequities_pts_ouch_v1_0.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
odx_odxequities_pts_ouch_v1_0.unsequenced_message_type.labels = {
  ["O"] = "Unsequenced Message Type: Enter Order Message (O)",
  ["U"] = "Unsequenced Message Type: Replace Order Message (U)",
  ["X"] = "Unsequenced Message Type: Cancel Order Message (X)",
}

odx_odxequities_pts_ouch_v1_0.unsequenced_message_type.display = function(value)
  return odx_odxequities_pts_ouch_v1_0.unsequenced_message_type.labels[value] or "Unsequenced Message Type: Unknown("..value..")"
end

-- Dissect: Unsequenced Message Type
odx_odxequities_pts_ouch_v1_0.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = odx_odxequities_pts_ouch_v1_0.unsequenced_message_type.parse(range)
  local display = odx_odxequities_pts_ouch_v1_0.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

odx_odxequities_pts_ouch_v1_0.username = {}

-- Size: Username
odx_odxequities_pts_ouch_v1_0.username.size = 6

-- Display: Username
odx_odxequities_pts_ouch_v1_0.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
odx_odxequities_pts_ouch_v1_0.username.dissect = function(buffer, offset, packet, parent)
  local length = odx_odxequities_pts_ouch_v1_0.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = odx_odxequities_pts_ouch_v1_0.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Odx OdxEquities Pts Ouch 1.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session: SoupBinTCP server signals end of session; client may now disconnect. Carries no
-- payload

odx_odxequities_pts_ouch_v1_0.end_of_session = {}

-- Display: End Of Session
odx_odxequities_pts_ouch_v1_0.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
odx_odxequities_pts_ouch_v1_0.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = odx_odxequities_pts_ouch_v1_0.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

odx_odxequities_pts_ouch_v1_0.server_heartbeat = {}

-- Display: Server Heartbeat
odx_odxequities_pts_ouch_v1_0.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
odx_odxequities_pts_ouch_v1_0.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = odx_odxequities_pts_ouch_v1_0.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Order Rejected Message: An Order Rejected Message may be sent in response to an Enter Order
-- Message if the order cannot be accepted

odx_odxequities_pts_ouch_v1_0.order_rejected_message = {}

-- Size: Order Rejected Message
odx_odxequities_pts_ouch_v1_0.order_rejected_message.size =
  odx_odxequities_pts_ouch_v1_0.timestamp.size + 
  odx_odxequities_pts_ouch_v1_0.order_token.size + 
  odx_odxequities_pts_ouch_v1_0.order_rejected_reason.size

-- Display: Order Rejected Message
odx_odxequities_pts_ouch_v1_0.order_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Rejected Message
odx_odxequities_pts_ouch_v1_0.order_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = odx_odxequities_pts_ouch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: Token
  index, order_token = odx_odxequities_pts_ouch_v1_0.order_token.dissect(buffer, index, packet, parent)

  -- Order Rejected Reason: Alpha
  index, order_rejected_reason = odx_odxequities_pts_ouch_v1_0.order_rejected_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Rejected Message
odx_odxequities_pts_ouch_v1_0.order_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.order_rejected_message, buffer(offset, 0))
    local index = odx_odxequities_pts_ouch_v1_0.order_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_ouch_v1_0.order_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_ouch_v1_0.order_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: An Order Executed Message informs that all or part of an order has been
-- executed

odx_odxequities_pts_ouch_v1_0.order_executed_message = {}

-- Size: Order Executed Message
odx_odxequities_pts_ouch_v1_0.order_executed_message.size =
  odx_odxequities_pts_ouch_v1_0.timestamp.size + 
  odx_odxequities_pts_ouch_v1_0.order_token.size + 
  odx_odxequities_pts_ouch_v1_0.executed_quantity.size + 
  odx_odxequities_pts_ouch_v1_0.execution_price.size + 
  odx_odxequities_pts_ouch_v1_0.liquidity_indicator.size + 
  odx_odxequities_pts_ouch_v1_0.match_number.size

-- Display: Order Executed Message
odx_odxequities_pts_ouch_v1_0.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
odx_odxequities_pts_ouch_v1_0.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = odx_odxequities_pts_ouch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: Token
  index, order_token = odx_odxequities_pts_ouch_v1_0.order_token.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Integer
  index, executed_quantity = odx_odxequities_pts_ouch_v1_0.executed_quantity.dissect(buffer, index, packet, parent)

  -- Execution Price: Integer
  index, execution_price = odx_odxequities_pts_ouch_v1_0.execution_price.dissect(buffer, index, packet, parent)

  -- Liquidity Indicator: Alpha
  index, liquidity_indicator = odx_odxequities_pts_ouch_v1_0.liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = odx_odxequities_pts_ouch_v1_0.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
odx_odxequities_pts_ouch_v1_0.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.order_executed_message, buffer(offset, 0))
    local index = odx_odxequities_pts_ouch_v1_0.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_ouch_v1_0.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_ouch_v1_0.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Aiq Canceled Message: An Order AIQ Canceled Message informs that an order has been canceled
-- by the ODX PTS trading system to prevent a self-trade

odx_odxequities_pts_ouch_v1_0.order_aiq_canceled_message = {}

-- Size: Order Aiq Canceled Message
odx_odxequities_pts_ouch_v1_0.order_aiq_canceled_message.size =
  odx_odxequities_pts_ouch_v1_0.timestamp.size + 
  odx_odxequities_pts_ouch_v1_0.order_token.size + 
  odx_odxequities_pts_ouch_v1_0.decrement_quantity.size + 
  odx_odxequities_pts_ouch_v1_0.order_canceled_reason.size + 
  odx_odxequities_pts_ouch_v1_0.quantity_prevented_from_trading.size + 
  odx_odxequities_pts_ouch_v1_0.execution_price.size + 
  odx_odxequities_pts_ouch_v1_0.liquidity_indicator.size

-- Display: Order Aiq Canceled Message
odx_odxequities_pts_ouch_v1_0.order_aiq_canceled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Aiq Canceled Message
odx_odxequities_pts_ouch_v1_0.order_aiq_canceled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = odx_odxequities_pts_ouch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: Token
  index, order_token = odx_odxequities_pts_ouch_v1_0.order_token.dissect(buffer, index, packet, parent)

  -- Decrement Quantity: Integer
  index, decrement_quantity = odx_odxequities_pts_ouch_v1_0.decrement_quantity.dissect(buffer, index, packet, parent)

  -- Order Canceled Reason: Alpha
  index, order_canceled_reason = odx_odxequities_pts_ouch_v1_0.order_canceled_reason.dissect(buffer, index, packet, parent)

  -- Quantity Prevented From Trading: Integer
  index, quantity_prevented_from_trading = odx_odxequities_pts_ouch_v1_0.quantity_prevented_from_trading.dissect(buffer, index, packet, parent)

  -- Execution Price: Integer
  index, execution_price = odx_odxequities_pts_ouch_v1_0.execution_price.dissect(buffer, index, packet, parent)

  -- Liquidity Indicator: Alpha
  index, liquidity_indicator = odx_odxequities_pts_ouch_v1_0.liquidity_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Aiq Canceled Message
odx_odxequities_pts_ouch_v1_0.order_aiq_canceled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.order_aiq_canceled_message, buffer(offset, 0))
    local index = odx_odxequities_pts_ouch_v1_0.order_aiq_canceled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_ouch_v1_0.order_aiq_canceled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_ouch_v1_0.order_aiq_canceled_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Canceled Message: An Order Canceled Message informs that an order has been canceled

odx_odxequities_pts_ouch_v1_0.order_canceled_message = {}

-- Size: Order Canceled Message
odx_odxequities_pts_ouch_v1_0.order_canceled_message.size =
  odx_odxequities_pts_ouch_v1_0.timestamp.size + 
  odx_odxequities_pts_ouch_v1_0.order_token.size + 
  odx_odxequities_pts_ouch_v1_0.decrement_quantity.size + 
  odx_odxequities_pts_ouch_v1_0.order_canceled_reason.size

-- Display: Order Canceled Message
odx_odxequities_pts_ouch_v1_0.order_canceled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Canceled Message
odx_odxequities_pts_ouch_v1_0.order_canceled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = odx_odxequities_pts_ouch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: Token
  index, order_token = odx_odxequities_pts_ouch_v1_0.order_token.dissect(buffer, index, packet, parent)

  -- Decrement Quantity: Integer
  index, decrement_quantity = odx_odxequities_pts_ouch_v1_0.decrement_quantity.dissect(buffer, index, packet, parent)

  -- Order Canceled Reason: Alpha
  index, order_canceled_reason = odx_odxequities_pts_ouch_v1_0.order_canceled_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Canceled Message
odx_odxequities_pts_ouch_v1_0.order_canceled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.order_canceled_message, buffer(offset, 0))
    local index = odx_odxequities_pts_ouch_v1_0.order_canceled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_ouch_v1_0.order_canceled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_ouch_v1_0.order_canceled_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Replaced Message: An Order Replaced Message acknowledges the receipt and acceptance of a
-- valid Replace Order Message

odx_odxequities_pts_ouch_v1_0.order_replaced_message = {}

-- Size: Order Replaced Message
odx_odxequities_pts_ouch_v1_0.order_replaced_message.size =
  odx_odxequities_pts_ouch_v1_0.timestamp.size + 
  odx_odxequities_pts_ouch_v1_0.replacement_order_token.size + 
  odx_odxequities_pts_ouch_v1_0.buy_sell_indicator.size + 
  odx_odxequities_pts_ouch_v1_0.quantity.size + 
  odx_odxequities_pts_ouch_v1_0.orderbook_id.size + 
  odx_odxequities_pts_ouch_v1_0.group.size + 
  odx_odxequities_pts_ouch_v1_0.price.size + 
  odx_odxequities_pts_ouch_v1_0.time_in_force.size + 
  odx_odxequities_pts_ouch_v1_0.display.size + 
  odx_odxequities_pts_ouch_v1_0.order_number.size + 
  odx_odxequities_pts_ouch_v1_0.minimum_quantity.size + 
  odx_odxequities_pts_ouch_v1_0.order_state.size + 
  odx_odxequities_pts_ouch_v1_0.previous_order_token.size

-- Display: Order Replaced Message
odx_odxequities_pts_ouch_v1_0.order_replaced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replaced Message
odx_odxequities_pts_ouch_v1_0.order_replaced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = odx_odxequities_pts_ouch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Replacement Order Token: Token
  index, replacement_order_token = odx_odxequities_pts_ouch_v1_0.replacement_order_token.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alpha
  index, buy_sell_indicator = odx_odxequities_pts_ouch_v1_0.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = odx_odxequities_pts_ouch_v1_0.quantity.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Integer
  index, orderbook_id = odx_odxequities_pts_ouch_v1_0.orderbook_id.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = odx_odxequities_pts_ouch_v1_0.group.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = odx_odxequities_pts_ouch_v1_0.price.dissect(buffer, index, packet, parent)

  -- Time In Force: Integer
  index, time_in_force = odx_odxequities_pts_ouch_v1_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Display: Alpha
  index, display = odx_odxequities_pts_ouch_v1_0.display.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = odx_odxequities_pts_ouch_v1_0.order_number.dissect(buffer, index, packet, parent)

  -- Minimum Quantity: Integer
  index, minimum_quantity = odx_odxequities_pts_ouch_v1_0.minimum_quantity.dissect(buffer, index, packet, parent)

  -- Order State: Alpha
  index, order_state = odx_odxequities_pts_ouch_v1_0.order_state.dissect(buffer, index, packet, parent)

  -- Previous Order Token: Token
  index, previous_order_token = odx_odxequities_pts_ouch_v1_0.previous_order_token.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replaced Message
odx_odxequities_pts_ouch_v1_0.order_replaced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.order_replaced_message, buffer(offset, 0))
    local index = odx_odxequities_pts_ouch_v1_0.order_replaced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_ouch_v1_0.order_replaced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_ouch_v1_0.order_replaced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Accepted Message: An Order Accepted Message acknowledges the receipt and acceptance of a
-- valid Enter Order Message

odx_odxequities_pts_ouch_v1_0.order_accepted_message = {}

-- Size: Order Accepted Message
odx_odxequities_pts_ouch_v1_0.order_accepted_message.size =
  odx_odxequities_pts_ouch_v1_0.timestamp.size + 
  odx_odxequities_pts_ouch_v1_0.order_token.size + 
  odx_odxequities_pts_ouch_v1_0.client_reference.size + 
  odx_odxequities_pts_ouch_v1_0.buy_sell_indicator.size + 
  odx_odxequities_pts_ouch_v1_0.quantity.size + 
  odx_odxequities_pts_ouch_v1_0.orderbook_id.size + 
  odx_odxequities_pts_ouch_v1_0.group.size + 
  odx_odxequities_pts_ouch_v1_0.price.size + 
  odx_odxequities_pts_ouch_v1_0.time_in_force.size + 
  odx_odxequities_pts_ouch_v1_0.firm_id.size + 
  odx_odxequities_pts_ouch_v1_0.display.size + 
  odx_odxequities_pts_ouch_v1_0.capacity.size + 
  odx_odxequities_pts_ouch_v1_0.order_number.size + 
  odx_odxequities_pts_ouch_v1_0.minimum_quantity.size + 
  odx_odxequities_pts_ouch_v1_0.order_state.size + 
  odx_odxequities_pts_ouch_v1_0.order_classification.size + 
  odx_odxequities_pts_ouch_v1_0.cash_margin_type.size

-- Display: Order Accepted Message
odx_odxequities_pts_ouch_v1_0.order_accepted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Accepted Message
odx_odxequities_pts_ouch_v1_0.order_accepted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = odx_odxequities_pts_ouch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: Token
  index, order_token = odx_odxequities_pts_ouch_v1_0.order_token.dissect(buffer, index, packet, parent)

  -- Client Reference: Alpha
  index, client_reference = odx_odxequities_pts_ouch_v1_0.client_reference.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alpha
  index, buy_sell_indicator = odx_odxequities_pts_ouch_v1_0.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = odx_odxequities_pts_ouch_v1_0.quantity.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Integer
  index, orderbook_id = odx_odxequities_pts_ouch_v1_0.orderbook_id.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = odx_odxequities_pts_ouch_v1_0.group.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = odx_odxequities_pts_ouch_v1_0.price.dissect(buffer, index, packet, parent)

  -- Time In Force: Integer
  index, time_in_force = odx_odxequities_pts_ouch_v1_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Firm Id: Integer
  index, firm_id = odx_odxequities_pts_ouch_v1_0.firm_id.dissect(buffer, index, packet, parent)

  -- Display: Alpha
  index, display = odx_odxequities_pts_ouch_v1_0.display.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = odx_odxequities_pts_ouch_v1_0.capacity.dissect(buffer, index, packet, parent)

  -- Order Number: Integer
  index, order_number = odx_odxequities_pts_ouch_v1_0.order_number.dissect(buffer, index, packet, parent)

  -- Minimum Quantity: Integer
  index, minimum_quantity = odx_odxequities_pts_ouch_v1_0.minimum_quantity.dissect(buffer, index, packet, parent)

  -- Order State: Alpha
  index, order_state = odx_odxequities_pts_ouch_v1_0.order_state.dissect(buffer, index, packet, parent)

  -- Order Classification: Alpha
  index, order_classification = odx_odxequities_pts_ouch_v1_0.order_classification.dissect(buffer, index, packet, parent)

  -- Cash Margin Type: Alpha
  index, cash_margin_type = odx_odxequities_pts_ouch_v1_0.cash_margin_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Accepted Message
odx_odxequities_pts_ouch_v1_0.order_accepted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.order_accepted_message, buffer(offset, 0))
    local index = odx_odxequities_pts_ouch_v1_0.order_accepted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_ouch_v1_0.order_accepted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_ouch_v1_0.order_accepted_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: A System Event Message signals a ODX PTS system wide event

odx_odxequities_pts_ouch_v1_0.system_event_message = {}

-- Size: System Event Message
odx_odxequities_pts_ouch_v1_0.system_event_message.size =
  odx_odxequities_pts_ouch_v1_0.timestamp.size + 
  odx_odxequities_pts_ouch_v1_0.system_event.size

-- Display: System Event Message
odx_odxequities_pts_ouch_v1_0.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
odx_odxequities_pts_ouch_v1_0.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = odx_odxequities_pts_ouch_v1_0.timestamp.dissect(buffer, index, packet, parent)

  -- System Event: Alpha
  index, system_event = odx_odxequities_pts_ouch_v1_0.system_event.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
odx_odxequities_pts_ouch_v1_0.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.system_event_message, buffer(offset, 0))
    local index = odx_odxequities_pts_ouch_v1_0.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_ouch_v1_0.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_ouch_v1_0.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

odx_odxequities_pts_ouch_v1_0.sequenced_message = {}

-- Dispatch: Sequenced Message
odx_odxequities_pts_ouch_v1_0.sequenced_message.dispatch = {
  ["S"] = odx_odxequities_pts_ouch_v1_0.system_event_message.dissect,
  ["A"] = odx_odxequities_pts_ouch_v1_0.order_accepted_message.dissect,
  ["U"] = odx_odxequities_pts_ouch_v1_0.order_replaced_message.dissect,
  ["C"] = odx_odxequities_pts_ouch_v1_0.order_canceled_message.dissect,
  ["D"] = odx_odxequities_pts_ouch_v1_0.order_aiq_canceled_message.dissect,
  ["E"] = odx_odxequities_pts_ouch_v1_0.order_executed_message.dissect,
  ["J"] = odx_odxequities_pts_ouch_v1_0.order_rejected_message.dissect,
}

-- Dissect: Sequenced Message
odx_odxequities_pts_ouch_v1_0.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = odx_odxequities_pts_ouch_v1_0.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

odx_odxequities_pts_ouch_v1_0.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
odx_odxequities_pts_ouch_v1_0.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
odx_odxequities_pts_ouch_v1_0.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
odx_odxequities_pts_ouch_v1_0.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = odx_odxequities_pts_ouch_v1_0.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(odx_odxequities_pts_ouch_v1_0.accepted_sequence_number.current)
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
          local sequence = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if odx_odxequities_pts_ouch_v1_0.stream_frame ~= packet.number or odx_odxequities_pts_ouch_v1_0.stream_occurrence >= #memo then
          odx_odxequities_pts_ouch_v1_0.stream_frame = packet.number
          odx_odxequities_pts_ouch_v1_0.stream_occurrence = 0
        end
        odx_odxequities_pts_ouch_v1_0.stream_occurrence = odx_odxequities_pts_ouch_v1_0.stream_occurrence + 1
        local value = memo[odx_odxequities_pts_ouch_v1_0.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 7 values
  index, sequenced_message_type = odx_odxequities_pts_ouch_v1_0.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 7 branches
  index = odx_odxequities_pts_ouch_v1_0.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
odx_odxequities_pts_ouch_v1_0.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = odx_odxequities_pts_ouch_v1_0.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.sequenced_data_packet, buffer(offset, 0))
    local current = odx_odxequities_pts_ouch_v1_0.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = odx_odxequities_pts_ouch_v1_0.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    odx_odxequities_pts_ouch_v1_0.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

odx_odxequities_pts_ouch_v1_0.login_rejected_packet = {}

-- Size: Login Rejected Packet
odx_odxequities_pts_ouch_v1_0.login_rejected_packet.size =
  odx_odxequities_pts_ouch_v1_0.reject_reason_code.size

-- Display: Login Rejected Packet
odx_odxequities_pts_ouch_v1_0.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
odx_odxequities_pts_ouch_v1_0.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = odx_odxequities_pts_ouch_v1_0.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
odx_odxequities_pts_ouch_v1_0.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.login_rejected_packet, buffer(offset, 0))
    local index = odx_odxequities_pts_ouch_v1_0.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_ouch_v1_0.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_ouch_v1_0.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

odx_odxequities_pts_ouch_v1_0.login_accepted_packet = {}

-- Size: Login Accepted Packet
odx_odxequities_pts_ouch_v1_0.login_accepted_packet.size =
  odx_odxequities_pts_ouch_v1_0.accepted_session.size + 
  odx_odxequities_pts_ouch_v1_0.accepted_sequence_number.size

-- Display: Login Accepted Packet
odx_odxequities_pts_ouch_v1_0.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
odx_odxequities_pts_ouch_v1_0.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = odx_odxequities_pts_ouch_v1_0.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = odx_odxequities_pts_ouch_v1_0.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  odx_odxequities_pts_ouch_v1_0.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    odx_odxequities_pts_ouch_v1_0.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
odx_odxequities_pts_ouch_v1_0.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.login_accepted_packet, buffer(offset, 0))
    local index = odx_odxequities_pts_ouch_v1_0.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_ouch_v1_0.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_ouch_v1_0.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

odx_odxequities_pts_ouch_v1_0.debug_packet = {}

-- Calculate size of: Debug Packet
odx_odxequities_pts_ouch_v1_0.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
odx_odxequities_pts_ouch_v1_0.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
odx_odxequities_pts_ouch_v1_0.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = odx_odxequities_pts_ouch_v1_0.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
odx_odxequities_pts_ouch_v1_0.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.debug_packet, buffer(offset, 0))
    local index = odx_odxequities_pts_ouch_v1_0.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_ouch_v1_0.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_ouch_v1_0.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

odx_odxequities_pts_ouch_v1_0.server_payload = {}

-- Dispatch: Server Payload
odx_odxequities_pts_ouch_v1_0.server_payload.dispatch = {
  ["+"] = odx_odxequities_pts_ouch_v1_0.debug_packet.dissect,
  ["A"] = odx_odxequities_pts_ouch_v1_0.login_accepted_packet.dissect,
  ["J"] = odx_odxequities_pts_ouch_v1_0.login_rejected_packet.dissect,
  ["S"] = odx_odxequities_pts_ouch_v1_0.sequenced_data_packet.dissect,
  ["H"] = odx_odxequities_pts_ouch_v1_0.server_heartbeat.dissect,
  ["Z"] = odx_odxequities_pts_ouch_v1_0.end_of_session.dissect,
}

-- Dissect: Server Payload
odx_odxequities_pts_ouch_v1_0.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = odx_odxequities_pts_ouch_v1_0.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: Packet header of a packet sent by the server

odx_odxequities_pts_ouch_v1_0.server_packet_header = {}

-- Size: Server Packet Header
odx_odxequities_pts_ouch_v1_0.server_packet_header.size =
  odx_odxequities_pts_ouch_v1_0.packet_length.size + 
  odx_odxequities_pts_ouch_v1_0.server_packet_type.size

-- Display: Server Packet Header
odx_odxequities_pts_ouch_v1_0.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
odx_odxequities_pts_ouch_v1_0.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = odx_odxequities_pts_ouch_v1_0.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = odx_odxequities_pts_ouch_v1_0.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
odx_odxequities_pts_ouch_v1_0.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.server_packet_header, buffer(offset, 0))
    local index = odx_odxequities_pts_ouch_v1_0.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_ouch_v1_0.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_ouch_v1_0.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

odx_odxequities_pts_ouch_v1_0.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
odx_odxequities_pts_ouch_v1_0.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
odx_odxequities_pts_ouch_v1_0.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = odx_odxequities_pts_ouch_v1_0.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = odx_odxequities_pts_ouch_v1_0.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
odx_odxequities_pts_ouch_v1_0.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(odx_odxequities_pts_ouch_v1_0.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_odx_odxequities_pts_ouch_v1_0.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_odx_odxequities_pts_ouch_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = odx_odxequities_pts_ouch_v1_0.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(odx_odxequities_pts_ouch_v1_0.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_odx_odxequities_pts_ouch_v1_0.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_odx_odxequities_pts_ouch_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < odx_odxequities_pts_ouch_v1_0.server_packet_header.size then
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

odx_odxequities_pts_ouch_v1_0.server_packet = {}

-- Verify required size of Tcp packet
odx_odxequities_pts_ouch_v1_0.server_packet.requiredsize = function(buffer)
  return buffer:len() >= odx_odxequities_pts_ouch_v1_0.server_packet_header.size
end

-- Dissect Server Packet
odx_odxequities_pts_ouch_v1_0.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = odx_odxequities_pts_ouch_v1_0.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
  end
  odx_odxequities_pts_ouch_v1_0.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  odx_odxequities_pts_ouch_v1_0.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_odx_odxequities_pts_ouch_v1_0.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = odx_odxequities_pts_ouch_v1_0.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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

odx_odxequities_pts_ouch_v1_0.logout_request = {}

-- Display: Logout Request
odx_odxequities_pts_ouch_v1_0.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
odx_odxequities_pts_ouch_v1_0.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = odx_odxequities_pts_ouch_v1_0.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

odx_odxequities_pts_ouch_v1_0.client_heartbeat = {}

-- Display: Client Heartbeat
odx_odxequities_pts_ouch_v1_0.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
odx_odxequities_pts_ouch_v1_0.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = odx_odxequities_pts_ouch_v1_0.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Cancel Order Message: A Cancel Order Message is used to request that an order be canceled

odx_odxequities_pts_ouch_v1_0.cancel_order_message = {}

-- Size: Cancel Order Message
odx_odxequities_pts_ouch_v1_0.cancel_order_message.size =
  odx_odxequities_pts_ouch_v1_0.order_token.size + 
  odx_odxequities_pts_ouch_v1_0.quantity.size

-- Display: Cancel Order Message
odx_odxequities_pts_ouch_v1_0.cancel_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order Message
odx_odxequities_pts_ouch_v1_0.cancel_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token: Token
  index, order_token = odx_odxequities_pts_ouch_v1_0.order_token.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = odx_odxequities_pts_ouch_v1_0.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Order Message
odx_odxequities_pts_ouch_v1_0.cancel_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.cancel_order_message, buffer(offset, 0))
    local index = odx_odxequities_pts_ouch_v1_0.cancel_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_ouch_v1_0.cancel_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_ouch_v1_0.cancel_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Replace Order Message: A Replace Order Message is used to modify an existing order

odx_odxequities_pts_ouch_v1_0.replace_order_message = {}

-- Size: Replace Order Message
odx_odxequities_pts_ouch_v1_0.replace_order_message.size =
  odx_odxequities_pts_ouch_v1_0.existing_order_token.size + 
  odx_odxequities_pts_ouch_v1_0.replacement_order_token.size + 
  odx_odxequities_pts_ouch_v1_0.quantity.size + 
  odx_odxequities_pts_ouch_v1_0.price.size + 
  odx_odxequities_pts_ouch_v1_0.time_in_force.size + 
  odx_odxequities_pts_ouch_v1_0.display.size + 
  odx_odxequities_pts_ouch_v1_0.minimum_quantity.size

-- Display: Replace Order Message
odx_odxequities_pts_ouch_v1_0.replace_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replace Order Message
odx_odxequities_pts_ouch_v1_0.replace_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Existing Order Token: Token
  index, existing_order_token = odx_odxequities_pts_ouch_v1_0.existing_order_token.dissect(buffer, index, packet, parent)

  -- Replacement Order Token: Token
  index, replacement_order_token = odx_odxequities_pts_ouch_v1_0.replacement_order_token.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = odx_odxequities_pts_ouch_v1_0.quantity.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = odx_odxequities_pts_ouch_v1_0.price.dissect(buffer, index, packet, parent)

  -- Time In Force: Integer
  index, time_in_force = odx_odxequities_pts_ouch_v1_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Display: Alpha
  index, display = odx_odxequities_pts_ouch_v1_0.display.dissect(buffer, index, packet, parent)

  -- Minimum Quantity: Integer
  index, minimum_quantity = odx_odxequities_pts_ouch_v1_0.minimum_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replace Order Message
odx_odxequities_pts_ouch_v1_0.replace_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.replace_order_message, buffer(offset, 0))
    local index = odx_odxequities_pts_ouch_v1_0.replace_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_ouch_v1_0.replace_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_ouch_v1_0.replace_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Enter Order Message: An Enter Order Message is used to enter a new order into the ODX PTS
-- execution system

odx_odxequities_pts_ouch_v1_0.enter_order_message = {}

-- Size: Enter Order Message
odx_odxequities_pts_ouch_v1_0.enter_order_message.size =
  odx_odxequities_pts_ouch_v1_0.order_token.size + 
  odx_odxequities_pts_ouch_v1_0.client_reference.size + 
  odx_odxequities_pts_ouch_v1_0.buy_sell_indicator.size + 
  odx_odxequities_pts_ouch_v1_0.quantity.size + 
  odx_odxequities_pts_ouch_v1_0.orderbook_id.size + 
  odx_odxequities_pts_ouch_v1_0.group.size + 
  odx_odxequities_pts_ouch_v1_0.price.size + 
  odx_odxequities_pts_ouch_v1_0.time_in_force.size + 
  odx_odxequities_pts_ouch_v1_0.firm_id.size + 
  odx_odxequities_pts_ouch_v1_0.display.size + 
  odx_odxequities_pts_ouch_v1_0.capacity.size + 
  odx_odxequities_pts_ouch_v1_0.minimum_quantity.size + 
  odx_odxequities_pts_ouch_v1_0.order_classification.size + 
  odx_odxequities_pts_ouch_v1_0.cash_margin_type.size

-- Display: Enter Order Message
odx_odxequities_pts_ouch_v1_0.enter_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enter Order Message
odx_odxequities_pts_ouch_v1_0.enter_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token: Token
  index, order_token = odx_odxequities_pts_ouch_v1_0.order_token.dissect(buffer, index, packet, parent)

  -- Client Reference: Alpha
  index, client_reference = odx_odxequities_pts_ouch_v1_0.client_reference.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alpha
  index, buy_sell_indicator = odx_odxequities_pts_ouch_v1_0.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = odx_odxequities_pts_ouch_v1_0.quantity.dissect(buffer, index, packet, parent)

  -- Orderbook Id: Integer
  index, orderbook_id = odx_odxequities_pts_ouch_v1_0.orderbook_id.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = odx_odxequities_pts_ouch_v1_0.group.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = odx_odxequities_pts_ouch_v1_0.price.dissect(buffer, index, packet, parent)

  -- Time In Force: Integer
  index, time_in_force = odx_odxequities_pts_ouch_v1_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Firm Id: Integer
  index, firm_id = odx_odxequities_pts_ouch_v1_0.firm_id.dissect(buffer, index, packet, parent)

  -- Display: Alpha
  index, display = odx_odxequities_pts_ouch_v1_0.display.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = odx_odxequities_pts_ouch_v1_0.capacity.dissect(buffer, index, packet, parent)

  -- Minimum Quantity: Integer
  index, minimum_quantity = odx_odxequities_pts_ouch_v1_0.minimum_quantity.dissect(buffer, index, packet, parent)

  -- Order Classification: Alpha
  index, order_classification = odx_odxequities_pts_ouch_v1_0.order_classification.dissect(buffer, index, packet, parent)

  -- Cash Margin Type: Alpha
  index, cash_margin_type = odx_odxequities_pts_ouch_v1_0.cash_margin_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Enter Order Message
odx_odxequities_pts_ouch_v1_0.enter_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.enter_order_message, buffer(offset, 0))
    local index = odx_odxequities_pts_ouch_v1_0.enter_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_ouch_v1_0.enter_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_ouch_v1_0.enter_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

odx_odxequities_pts_ouch_v1_0.unsequenced_message = {}

-- Dispatch: Unsequenced Message
odx_odxequities_pts_ouch_v1_0.unsequenced_message.dispatch = {
  ["O"] = odx_odxequities_pts_ouch_v1_0.enter_order_message.dissect,
  ["U"] = odx_odxequities_pts_ouch_v1_0.replace_order_message.dissect,
  ["X"] = odx_odxequities_pts_ouch_v1_0.cancel_order_message.dissect,
}

-- Dissect: Unsequenced Message
odx_odxequities_pts_ouch_v1_0.unsequenced_message.dissect = function(buffer, offset, packet, parent, unsequenced_message_type)
  local dissect = odx_odxequities_pts_ouch_v1_0.unsequenced_message.dispatch[unsequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

odx_odxequities_pts_ouch_v1_0.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
odx_odxequities_pts_ouch_v1_0.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
odx_odxequities_pts_ouch_v1_0.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
odx_odxequities_pts_ouch_v1_0.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String Enum with 3 values
  index, unsequenced_message_type = odx_odxequities_pts_ouch_v1_0.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Unsequenced Message: Runtime Type with 3 branches
  index = odx_odxequities_pts_ouch_v1_0.unsequenced_message.dissect(buffer, index, packet, parent, unsequenced_message_type)

  return index
end

-- Dissect: Unsequenced Data Packet
odx_odxequities_pts_ouch_v1_0.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = odx_odxequities_pts_ouch_v1_0.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = odx_odxequities_pts_ouch_v1_0.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = odx_odxequities_pts_ouch_v1_0.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    odx_odxequities_pts_ouch_v1_0.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

odx_odxequities_pts_ouch_v1_0.login_request_packet = {}

-- Size: Login Request Packet
odx_odxequities_pts_ouch_v1_0.login_request_packet.size =
  odx_odxequities_pts_ouch_v1_0.username.size + 
  odx_odxequities_pts_ouch_v1_0.password.size + 
  odx_odxequities_pts_ouch_v1_0.requested_session.size + 
  odx_odxequities_pts_ouch_v1_0.requested_sequence_number.size

-- Display: Login Request Packet
odx_odxequities_pts_ouch_v1_0.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
odx_odxequities_pts_ouch_v1_0.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = odx_odxequities_pts_ouch_v1_0.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = odx_odxequities_pts_ouch_v1_0.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = odx_odxequities_pts_ouch_v1_0.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = odx_odxequities_pts_ouch_v1_0.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
odx_odxequities_pts_ouch_v1_0.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.login_request_packet, buffer(offset, 0))
    local index = odx_odxequities_pts_ouch_v1_0.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_ouch_v1_0.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_ouch_v1_0.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

odx_odxequities_pts_ouch_v1_0.client_payload = {}

-- Dispatch: Client Payload
odx_odxequities_pts_ouch_v1_0.client_payload.dispatch = {
  ["+"] = odx_odxequities_pts_ouch_v1_0.debug_packet.dissect,
  ["L"] = odx_odxequities_pts_ouch_v1_0.login_request_packet.dissect,
  ["U"] = odx_odxequities_pts_ouch_v1_0.unsequenced_data_packet.dissect,
  ["R"] = odx_odxequities_pts_ouch_v1_0.client_heartbeat.dissect,
  ["O"] = odx_odxequities_pts_ouch_v1_0.logout_request.dissect,
}

-- Dissect: Client Payload
odx_odxequities_pts_ouch_v1_0.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = odx_odxequities_pts_ouch_v1_0.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: Packet header of a packet sent by the client

odx_odxequities_pts_ouch_v1_0.client_packet_header = {}

-- Size: Client Packet Header
odx_odxequities_pts_ouch_v1_0.client_packet_header.size =
  odx_odxequities_pts_ouch_v1_0.packet_length.size + 
  odx_odxequities_pts_ouch_v1_0.client_packet_type.size

-- Display: Client Packet Header
odx_odxequities_pts_ouch_v1_0.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
odx_odxequities_pts_ouch_v1_0.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = odx_odxequities_pts_ouch_v1_0.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = odx_odxequities_pts_ouch_v1_0.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
odx_odxequities_pts_ouch_v1_0.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.client_packet_header, buffer(offset, 0))
    local index = odx_odxequities_pts_ouch_v1_0.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = odx_odxequities_pts_ouch_v1_0.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return odx_odxequities_pts_ouch_v1_0.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

odx_odxequities_pts_ouch_v1_0.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
odx_odxequities_pts_ouch_v1_0.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
odx_odxequities_pts_ouch_v1_0.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = odx_odxequities_pts_ouch_v1_0.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = odx_odxequities_pts_ouch_v1_0.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
odx_odxequities_pts_ouch_v1_0.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(odx_odxequities_pts_ouch_v1_0.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_odx_odxequities_pts_ouch_v1_0.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_odx_odxequities_pts_ouch_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = odx_odxequities_pts_ouch_v1_0.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(odx_odxequities_pts_ouch_v1_0.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_odx_odxequities_pts_ouch_v1_0.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_odx_odxequities_pts_ouch_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < odx_odxequities_pts_ouch_v1_0.client_packet_header.size then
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

odx_odxequities_pts_ouch_v1_0.client_packet = {}

-- Verify required size of Tcp packet
odx_odxequities_pts_ouch_v1_0.client_packet.requiredsize = function(buffer)
  return buffer:len() >= odx_odxequities_pts_ouch_v1_0.client_packet_header.size
end

-- Dissect Client Packet
odx_odxequities_pts_ouch_v1_0.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_odx_odxequities_pts_ouch_v1_0.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = odx_odxequities_pts_ouch_v1_0.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_odx_odxequities_pts_ouch_v1_0.init()
  odx_odxequities_pts_ouch_v1_0.accepted_sequence_number.current = nil
  odx_odxequities_pts_ouch_v1_0.conversation.current = nil
  odx_odxequities_pts_ouch_v1_0.conversation.flows = {}
end

-- Connection roles for Odx OdxEquities Pts Ouch 1.0: Client is the initiator, Server is the acceptor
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
odx_odxequities_pts_ouch_v1_0.role = function(packet, buffer)
  if omi_odx_odxequities_pts_ouch_v1_0.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_odx_odxequities_pts_ouch_v1_0.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_odx_odxequities_pts_ouch_v1_0.prefs.acceptor_port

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
    if buffer ~= nil and not odx_odxequities_pts_ouch_v1_0.client_packet.fingerprint(buffer) and odx_odxequities_pts_ouch_v1_0.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_odx_odxequities_pts_ouch_v1_0.prefs.swap_sides then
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
odx_odxequities_pts_ouch_v1_0.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Odx OdxEquities Pts Ouch 1.0
function omi_odx_odxequities_pts_ouch_v1_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_odx_odxequities_pts_ouch_v1_0.name

  local role = odx_odxequities_pts_ouch_v1_0.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0, buffer(), omi_odx_odxequities_pts_ouch_v1_0.description, "("..buffer:len().." Bytes)")
    return odx_odxequities_pts_ouch_v1_0.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_odx_odxequities_pts_ouch_v1_0, buffer(), omi_odx_odxequities_pts_ouch_v1_0.description, "("..buffer:len().." Bytes)")
  return odx_odxequities_pts_ouch_v1_0.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
odx_odxequities_pts_ouch_v1_0.client_packet.fingerprint = function(buffer)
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
odx_odxequities_pts_ouch_v1_0.server_packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for Odx OdxEquities Pts Ouch 1.0 (Tcp)
local function omi_odx_odxequities_pts_ouch_v1_0_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not odx_odxequities_pts_ouch_v1_0.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not odx_odxequities_pts_ouch_v1_0.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_odx_odxequities_pts_ouch_v1_0
  omi_odx_odxequities_pts_ouch_v1_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Odx OdxEquities Pts Ouch 1.0 (Tcp)
local function omi_odx_odxequities_pts_ouch_v1_0_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not odx_odxequities_pts_ouch_v1_0.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not odx_odxequities_pts_ouch_v1_0.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_odx_odxequities_pts_ouch_v1_0
  omi_odx_odxequities_pts_ouch_v1_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Odx OdxEquities Pts Ouch 1.0 (Tcp): apply the heuristic of the sender's connection role
local function omi_odx_odxequities_pts_ouch_v1_0_tcp_heuristic(buffer, packet, parent)
  local role = odx_odxequities_pts_ouch_v1_0.role(packet)
  local initiator = omi_odx_odxequities_pts_ouch_v1_0_tcp_initiator_heuristic
  local acceptor = omi_odx_odxequities_pts_ouch_v1_0_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  odx_odxequities_pts_ouch_v1_0.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  odx_odxequities_pts_ouch_v1_0.swap(packet)

  return false
end

-- Register Heuristics for Odx OdxEquities Pts Ouch 1.0
omi_odx_odxequities_pts_ouch_v1_0:register_heuristic("tcp", omi_odx_odxequities_pts_ouch_v1_0_tcp_heuristic)

-- Register Odx OdxEquities Pts Ouch 1.0 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_odx_odxequities_pts_ouch_v1_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Osaka Digital Exchange
--   Version: 1.0
--   Date: Monday, May 2, 2022
--   Specification: ODX PTS OUCH Equities.pdf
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
