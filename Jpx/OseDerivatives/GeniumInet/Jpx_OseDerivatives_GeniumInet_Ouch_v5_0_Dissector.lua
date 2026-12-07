-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Jpx OseDerivatives GeniumInet Ouch 5.0 Protocol
local omi_jpx_osederivatives_geniuminet_ouch_v5_0 = Proto("Omi.Jpx.OseDerivatives.GeniumInet.Ouch.v5.0", "Jpx OseDerivatives GeniumInet Ouch 5.0")

-- Protocol table
local jpx_osederivatives_geniuminet_ouch_v5_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Jpx OseDerivatives GeniumInet Ouch 5.0 Fields
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "jpx.osederivatives.geniuminet.ouch.v5.0.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.accepted_session = ProtoField.new("Accepted Session", "jpx.osederivatives.geniuminet.ouch.v5.0.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.cancel_reason = ProtoField.new("Cancel Reason", "jpx.osederivatives.geniuminet.ouch.v5.0.cancelreason", ftypes.UINT8, nil, nil, nil, "System-defined reason code for the cancellation.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.client_account = ProtoField.new("Client Account", "jpx.osederivatives.geniuminet.ouch.v5.0.clientaccount", ftypes.STRING, nil, nil, nil, "Pass-through client/account field")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.client_packet_type = ProtoField.new("Packet Type", "jpx.osederivatives.geniuminet.ouch.v5.0.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.combo_group_id = ProtoField.new("Combo Group Id", "jpx.osederivatives.geniuminet.ouch.v5.0.combogroupid", ftypes.UINT32, nil, nil, nil, "Identifier for combination trading executions. Zero for trades not related to combination trading.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.customer_info = ProtoField.new("Customer Info", "jpx.osederivatives.geniuminet.ouch.v5.0.customerinfo", ftypes.STRING, nil, nil, nil, "Pass-through customer information")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.deal_source = ProtoField.new("Deal Source", "jpx.osederivatives.geniuminet.ouch.v5.0.dealsource", ftypes.UINT8, nil, nil, nil, "Deal source code equivalent to the OMNet deal_source indicating how the execution occurred.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.debug_text = ProtoField.new("Debug Text", "jpx.osederivatives.geniuminet.ouch.v5.0.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.exchange_info = ProtoField.new("Exchange Info", "jpx.osederivatives.geniuminet.ouch.v5.0.exchangeinfo", ftypes.STRING, nil, nil, nil, "The Exchange info field is formatted and validated")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.existing_order_token = ProtoField.new("Existing Order Token", "jpx.osederivatives.geniuminet.ouch.v5.0.existingordertoken", ftypes.STRING, nil, nil, nil, "References the order to be replaced. Must be the original order token or the most recent successful replacement order token.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.match_id = ProtoField.new("Match Id", "jpx.osederivatives.geniuminet.ouch.v5.0.matchid", ftypes.UINT64, nil, nil, nil, "Backend-generated match identifier. May not be unique; quantities with the same MatchID should be aggregated.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.open_close = ProtoField.new("Open Close", "jpx.osederivatives.geniuminet.ouch.v5.0.openclose", ftypes.UINT8, nil, nil, nil, "Position update indicator")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.order_book_id = ProtoField.new("Order Book Id", "jpx.osederivatives.geniuminet.ouch.v5.0.orderbookid", ftypes.INT32, nil, nil, nil, "Order book identifier. The Order Book ID can be obtained via ITCH.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.order_id = ProtoField.new("Order Id", "jpx.osederivatives.geniuminet.ouch.v5.0.orderid", ftypes.UINT64, nil, nil, nil, "Identifier assigned to the order by the system.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.order_state = ProtoField.new("Order State", "jpx.osederivatives.geniuminet.ouch.v5.0.orderstate", ftypes.UINT8)
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.order_token = ProtoField.new("Order Token", "jpx.osederivatives.geniuminet.ouch.v5.0.ordertoken", ftypes.STRING, nil, nil, nil, "Client-generated unique order identifier.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.packet_length = ProtoField.new("Packet Length", "jpx.osederivatives.geniuminet.ouch.v5.0.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.password = ProtoField.new("Password", "jpx.osederivatives.geniuminet.ouch.v5.0.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.previous_order_token = ProtoField.new("Previous Order Token", "jpx.osederivatives.geniuminet.ouch.v5.0.previousordertoken", ftypes.STRING, nil, nil, nil, "Order token of the order that was replaced.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.price = ProtoField.new("Price", "jpx.osederivatives.geniuminet.ouch.v5.0.price", ftypes.INT32, nil, nil, nil, "Signed integer price.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.quantity = ProtoField.new("Quantity", "jpx.osederivatives.geniuminet.ouch.v5.0.quantity", ftypes.UINT64, nil, nil, nil, "Order quantity.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.reject_code = ProtoField.new("Reject Code", "jpx.osederivatives.geniuminet.ouch.v5.0.rejectcode", ftypes.INT32, nil, nil, nil, "Backend error code. See System Error Messages Reference for more information.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "jpx.osederivatives.geniuminet.ouch.v5.0.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.replacement_order_token = ProtoField.new("Replacement Order Token", "jpx.osederivatives.geniuminet.ouch.v5.0.replacementordertoken", ftypes.STRING, nil, nil, nil, "Client-generated replacement order identifier.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "jpx.osederivatives.geniuminet.ouch.v5.0.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.requested_session = ProtoField.new("Requested Session", "jpx.osederivatives.geniuminet.ouch.v5.0.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.scope = ProtoField.new("Scope", "jpx.osederivatives.geniuminet.ouch.v5.0.scope", ftypes.UINT8, nil, nil, nil, "Cancellation scope")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "jpx.osederivatives.geniuminet.ouch.v5.0.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.server_packet_type = ProtoField.new("Packet Type", "jpx.osederivatives.geniuminet.ouch.v5.0.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.side = ProtoField.new("Side", "jpx.osederivatives.geniuminet.ouch.v5.0.side", ftypes.STRING, nil, nil, nil, "Order side")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.status = ProtoField.new("Status", "jpx.osederivatives.geniuminet.ouch.v5.0.status", ftypes.UINT32, nil, nil, nil, "Status of the mass cancel indicating the number of cancelled orders.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.time_in_force = ProtoField.new("Time In Force", "jpx.osederivatives.geniuminet.ouch.v5.0.timeinforce", ftypes.UINT8)
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.timestamp_nanoseconds_utc = ProtoField.new("Timestamp Nanoseconds", "jpx.osederivatives.geniuminet.ouch.v5.0.timestampnanoseconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "UNIX timestamp in nanoseconds since 1970-01-01 00:00:00 UTC.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.timestamp_nanoseconds = ProtoField.new("Timestamp Nanoseconds", "jpx.osederivatives.geniuminet.ouch.v5.0.timestampnanoseconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "UNIX timestamp in nanoseconds since 1970-01-01 00:00:00 UTC.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.trade_price = ProtoField.new("Trade Price", "jpx.osederivatives.geniuminet.ouch.v5.0.tradeprice", ftypes.INT32, nil, nil, nil, "Signed integer trade price. Number of decimals is defined by the Order Book Directory message in ITCH.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.traded_quantity = ProtoField.new("Traded Quantity", "jpx.osederivatives.geniuminet.ouch.v5.0.tradedquantity", ftypes.UINT64, nil, nil, nil, "Quantity executed in this trade.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.underlying_id = ProtoField.new("Underlying Id", "jpx.osederivatives.geniuminet.ouch.v5.0.underlyingid", ftypes.UINT32, nil, nil, nil, "Underlying instrument identifier. Required when canceling orders for the underlying instrument.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "jpx.osederivatives.geniuminet.ouch.v5.0.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.username = ProtoField.new("Username", "jpx.osederivatives.geniuminet.ouch.v5.0.username", ftypes.STRING, nil, nil, nil, "Session username")

-- Jpx OseDerivatives GeniumInet Ouch 5.0 Framing
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.client_packet = ProtoField.new("Packet", "jpx.osederivatives.geniuminet.ouch.v5.0.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.client_packet_header = ProtoField.new("Packet Header", "jpx.osederivatives.geniuminet.ouch.v5.0.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "jpx.osederivatives.geniuminet.ouch.v5.0.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.server_packet = ProtoField.new("Packet", "jpx.osederivatives.geniuminet.ouch.v5.0.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.server_packet_header = ProtoField.new("Packet Header", "jpx.osederivatives.geniuminet.ouch.v5.0.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "jpx.osederivatives.geniuminet.ouch.v5.0.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Jpx OseDerivatives GeniumInet 5.0 Application Messages
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.cancel_by_order_id = ProtoField.new("Cancel By Order Id", "jpx.osederivatives.geniuminet.ouch.v5.0.cancelbyorderid", ftypes.STRING, nil, nil, nil, "Client-generated request to cancel an order by system-assigned order ID.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.cancel_order = ProtoField.new("Cancel Order", "jpx.osederivatives.geniuminet.ouch.v5.0.cancelorder", ftypes.STRING, nil, nil, nil, "Client-generated cancel order request.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.enter_mm_order = ProtoField.new("Enter Mm Order", "jpx.osederivatives.geniuminet.ouch.v5.0.entermmorder", ftypes.STRING, nil, nil, nil, "Client-generated enter market maker order request.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.enter_order = ProtoField.new("Enter Order", "jpx.osederivatives.geniuminet.ouch.v5.0.enterorder", ftypes.STRING, nil, nil, nil, "Client-generated enter order request.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.mass_cancel = ProtoField.new("Mass Cancel", "jpx.osederivatives.geniuminet.ouch.v5.0.masscancel", ftypes.STRING, nil, nil, nil, "Client-generated request to cancel multiple orders.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.mass_cancel_accepted = ProtoField.new("Mass Cancel Accepted", "jpx.osederivatives.geniuminet.ouch.v5.0.masscancelaccepted", ftypes.STRING, nil, nil, nil, "System notification indicating acceptance of a mass cancel request.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.order_accepted = ProtoField.new("Order Accepted", "jpx.osederivatives.geniuminet.ouch.v5.0.orderaccepted", ftypes.STRING, nil, nil, nil, "Acknowledges the receipt and acceptance of a valid Enter Order Message")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.order_canceled = ProtoField.new("Order Canceled", "jpx.osederivatives.geniuminet.ouch.v5.0.ordercanceled", ftypes.STRING, nil, nil, nil, "System notification indicating that an order has been canceled.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.order_executed = ProtoField.new("Order Executed", "jpx.osederivatives.geniuminet.ouch.v5.0.orderexecuted", ftypes.STRING, nil, nil, nil, "System notification indicating that an order (or order leg) has been executed.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.order_rejected = ProtoField.new("Order Rejected", "jpx.osederivatives.geniuminet.ouch.v5.0.orderrejected", ftypes.STRING, nil, nil, nil, "System notification indicating that an order has been rejected.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.order_replaced = ProtoField.new("Order Replaced", "jpx.osederivatives.geniuminet.ouch.v5.0.orderreplaced", ftypes.STRING, nil, nil, nil, "System notification indicating that an order has been successfully replaced.")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.replace_order = ProtoField.new("Replace Order", "jpx.osederivatives.geniuminet.ouch.v5.0.replaceorder", ftypes.STRING, nil, nil, nil, "Client-generated replace order request.")

-- Jpx OseDerivatives GeniumInet 5.0 Session Messages
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "jpx.osederivatives.geniuminet.ouch.v5.0.clientheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.debug_packet = ProtoField.new("Debug Packet", "jpx.osederivatives.geniuminet.ouch.v5.0.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.end_of_session = ProtoField.new("End Of Session", "jpx.osederivatives.geniuminet.ouch.v5.0.endofsession", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "jpx.osederivatives.geniuminet.ouch.v5.0.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "jpx.osederivatives.geniuminet.ouch.v5.0.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.login_request_packet = ProtoField.new("Login Request Packet", "jpx.osederivatives.geniuminet.ouch.v5.0.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.logout_request = ProtoField.new("Logout Request", "jpx.osederivatives.geniuminet.ouch.v5.0.logoutrequest", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "jpx.osederivatives.geniuminet.ouch.v5.0.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "jpx.osederivatives.geniuminet.ouch.v5.0.serverheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "jpx.osederivatives.geniuminet.ouch.v5.0.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Jpx OseDerivatives GeniumInet Ouch 5.0 Generated Fields
omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "jpx.osederivatives.geniuminet.ouch.v5.0.sequenceddatapacketsequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_jpx_osederivatives_geniuminet_ouch_v5_0.experts.not_a_number = ProtoExpert.new("jpx.osederivatives.geniuminet.ouch.v5.0.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_jpx_osederivatives_geniuminet_ouch_v5_0.experts.undecoded = ProtoExpert.new("jpx.osederivatives.geniuminet.ouch.v5.0.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_jpx_osederivatives_geniuminet_ouch_v5_0.experts.trailing_bytes = ProtoExpert.new("jpx.osederivatives.geniuminet.ouch.v5.0.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_jpx_osederivatives_geniuminet_ouch_v5_0.experts.packet_length_too_small = ProtoExpert.new("jpx.osederivatives.geniuminet.ouch.v5.0.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Jpx OseDerivatives GeniumInet Ouch 5.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_format = 3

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

-- Jpx OseDerivatives GeniumInet Ouch 5.0 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.sequences = true

-- Register Jpx OseDerivatives GeniumInet Ouch 5.0 Show Options
omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.show_application_messages then
    show.application_messages = omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.show_application_messages
  end
  if show.headers ~= omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.show_headers then
    show.headers = omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.show_headers
  end
  if show.session_messages ~= omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.show_session_messages then
    show.session_messages = omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.show_session_messages
  end
  if show.structs ~= omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.show_structs then
    show.structs = omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.show_structs
  end
  if show.sequences ~= omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.show_sequences then
    show.sequences = omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.show_sequences
  end
  if jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_format ~= omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.timestamp_format then
    jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_format = omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.timestamp_format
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
jpx_osederivatives_geniuminet_ouch_v5_0.conversation = {}
jpx_osederivatives_geniuminet_ouch_v5_0.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
jpx_osederivatives_geniuminet_ouch_v5_0.stream_frame = nil
jpx_osederivatives_geniuminet_ouch_v5_0.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
jpx_osederivatives_geniuminet_ouch_v5_0.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
jpx_osederivatives_geniuminet_ouch_v5_0.conversation.data = function(packet)
  local key = jpx_osederivatives_geniuminet_ouch_v5_0.conversation.key(packet)
  local data = jpx_osederivatives_geniuminet_ouch_v5_0.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    jpx_osederivatives_geniuminet_ouch_v5_0.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
jpx_osederivatives_geniuminet_ouch_v5_0.conversation.current = nil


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
-- Jpx OseDerivatives GeniumInet Ouch 5.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

jpx_osederivatives_geniuminet_ouch_v5_0.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
jpx_osederivatives_geniuminet_ouch_v5_0.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
jpx_osederivatives_geniuminet_ouch_v5_0.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
jpx_osederivatives_geniuminet_ouch_v5_0.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_jpx_osederivatives_geniuminet_ouch_v5_0.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = jpx_osederivatives_geniuminet_ouch_v5_0.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

jpx_osederivatives_geniuminet_ouch_v5_0.accepted_session = {}

-- Size: Accepted Session
jpx_osederivatives_geniuminet_ouch_v5_0.accepted_session.size = 10

-- Display: Accepted Session
jpx_osederivatives_geniuminet_ouch_v5_0.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
jpx_osederivatives_geniuminet_ouch_v5_0.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Reason: System-defined reason code for the cancellation.

jpx_osederivatives_geniuminet_ouch_v5_0.cancel_reason = {}

-- Size: Cancel Reason
jpx_osederivatives_geniuminet_ouch_v5_0.cancel_reason.size = 1

-- Parse: Cancel Reason
jpx_osederivatives_geniuminet_ouch_v5_0.cancel_reason.parse = TvbRange.uint

-- Display: Cancel Reason
jpx_osederivatives_geniuminet_ouch_v5_0.cancel_reason.labels = {
  [1] = "Cancel Reason: Canceled By User (1)",
  [4] = "Cancel Reason: Order Inactivated (4)",
  [9] = "Cancel Reason: Canceled By System (9)",
  [10] = "Cancel Reason: Canceled By Proxy (10)",
  [15] = "Cancel Reason: Canceled By System Limit Change (15)",
  [19] = "Cancel Reason: Deleted By Time Validity Expiration (19)",
  [20] = "Cancel Reason: Canceled Due To Iss (20)",
  [21] = "Cancel Reason: Inactivated Due To Iss (21)",
  [34] = "Cancel Reason: Canceled After Auction (34)",
  [41] = "Cancel Reason: Canceled By System Delta Protection (41)",
  [42] = "Cancel Reason: Canceled By System Quantity Protection (42)",
  [43] = "Cancel Reason: Self Trade Prevention (43)",
}

jpx_osederivatives_geniuminet_ouch_v5_0.cancel_reason.display = function(value)
  return jpx_osederivatives_geniuminet_ouch_v5_0.cancel_reason.labels[value] or "Cancel Reason: Unknown("..value..")"
end

-- Dissect: Cancel Reason
jpx_osederivatives_geniuminet_ouch_v5_0.cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.cancel_reason.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.cancel_reason.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.cancel_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.cancel_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Account: Pass-through client/account field

jpx_osederivatives_geniuminet_ouch_v5_0.client_account = {}

-- Size: Client Account
jpx_osederivatives_geniuminet_ouch_v5_0.client_account.size = 16

-- Display: Client Account
jpx_osederivatives_geniuminet_ouch_v5_0.client_account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Client Account: No Value"
  end

  return "Client Account: "..value
end

-- Dissect: Client Account
jpx_osederivatives_geniuminet_ouch_v5_0.client_account.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.client_account.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.client_account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Client Account: No Value"
  end

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.client_account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type sent by the client

jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_type = {}

-- Size: Client Packet Type
jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_type.size = 1

-- Parse: Client Packet Type
jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_type.display = function(value)
  return jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_type.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_type.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Combo Group Id: Identifier for combination trading executions. Zero for trades not related to
-- combination trading.

jpx_osederivatives_geniuminet_ouch_v5_0.combo_group_id = {}

-- Size: Combo Group Id
jpx_osederivatives_geniuminet_ouch_v5_0.combo_group_id.size = 4

-- Parse: Combo Group Id
jpx_osederivatives_geniuminet_ouch_v5_0.combo_group_id.parse = TvbRange.uint

-- Display: Combo Group Id
jpx_osederivatives_geniuminet_ouch_v5_0.combo_group_id.display = function(value)
  return "Combo Group Id: "..value
end

-- Dissect: Combo Group Id
jpx_osederivatives_geniuminet_ouch_v5_0.combo_group_id.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.combo_group_id.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.combo_group_id.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.combo_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.combo_group_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Info: Pass-through customer information

jpx_osederivatives_geniuminet_ouch_v5_0.customer_info = {}

-- Size: Customer Info
jpx_osederivatives_geniuminet_ouch_v5_0.customer_info.size = 15

-- Display: Customer Info
jpx_osederivatives_geniuminet_ouch_v5_0.customer_info.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Customer Info: No Value"
  end

  return "Customer Info: "..value
end

-- Dissect: Customer Info
jpx_osederivatives_geniuminet_ouch_v5_0.customer_info.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.customer_info.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.customer_info.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Customer Info: No Value"
  end

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.customer_info, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Deal Source: Deal source code equivalent to the OMNet deal_source indicating how the execution
-- occurred.

jpx_osederivatives_geniuminet_ouch_v5_0.deal_source = {}

-- Size: Deal Source
jpx_osederivatives_geniuminet_ouch_v5_0.deal_source.size = 1

-- Parse: Deal Source
jpx_osederivatives_geniuminet_ouch_v5_0.deal_source.parse = TvbRange.uint

-- Display: Deal Source
jpx_osederivatives_geniuminet_ouch_v5_0.deal_source.labels = {
  [1] = "Deal Source: System Matched (1)",
  [7] = "Deal Source: Combination Matched (7)",
  [20] = "Deal Source: Auction End Deal (20)",
}

jpx_osederivatives_geniuminet_ouch_v5_0.deal_source.display = function(value)
  return jpx_osederivatives_geniuminet_ouch_v5_0.deal_source.labels[value] or "Deal Source: Unknown("..value..")"
end

-- Dissect: Deal Source
jpx_osederivatives_geniuminet_ouch_v5_0.deal_source.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.deal_source.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.deal_source.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.deal_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.deal_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debug Text: Free form human readable text

jpx_osederivatives_geniuminet_ouch_v5_0.debug_text = {}

-- Display: Debug Text
jpx_osederivatives_geniuminet_ouch_v5_0.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
jpx_osederivatives_geniuminet_ouch_v5_0.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.debug_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Exchange Info: The Exchange info field is formatted and validated

jpx_osederivatives_geniuminet_ouch_v5_0.exchange_info = {}

-- Size: Exchange Info
jpx_osederivatives_geniuminet_ouch_v5_0.exchange_info.size = 32

-- Display: Exchange Info
jpx_osederivatives_geniuminet_ouch_v5_0.exchange_info.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Exchange Info: No Value"
  end

  return "Exchange Info: "..value
end

-- Dissect: Exchange Info
jpx_osederivatives_geniuminet_ouch_v5_0.exchange_info.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.exchange_info.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.exchange_info.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Exchange Info: No Value"
  end

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.exchange_info, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Existing Order Token: References the order to be replaced. Must be the original order token or
-- the most recent successful replacement order token.

jpx_osederivatives_geniuminet_ouch_v5_0.existing_order_token = {}

-- Size: Existing Order Token
jpx_osederivatives_geniuminet_ouch_v5_0.existing_order_token.size = 14

-- Display: Existing Order Token
jpx_osederivatives_geniuminet_ouch_v5_0.existing_order_token.display = function(value)
  return "Existing Order Token: "..value
end

-- Dissect: Existing Order Token
jpx_osederivatives_geniuminet_ouch_v5_0.existing_order_token.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.existing_order_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.existing_order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.existing_order_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Id: Backend-generated match identifier. May not be unique; quantities with the same MatchID
-- should be aggregated.

jpx_osederivatives_geniuminet_ouch_v5_0.match_id = {}

-- Size: Match Id
jpx_osederivatives_geniuminet_ouch_v5_0.match_id.size = 8

-- Parse: Match Id
jpx_osederivatives_geniuminet_ouch_v5_0.match_id.parse = TvbRange.uint64

-- Display: Match Id
jpx_osederivatives_geniuminet_ouch_v5_0.match_id.display = function(value)
  return "Match Id: "..value
end

-- Dissect: Match Id
jpx_osederivatives_geniuminet_ouch_v5_0.match_id.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.match_id.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.match_id.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.match_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Close: Position update indicator

jpx_osederivatives_geniuminet_ouch_v5_0.open_close = {}

-- Size: Open Close
jpx_osederivatives_geniuminet_ouch_v5_0.open_close.size = 1

-- Parse: Open Close
jpx_osederivatives_geniuminet_ouch_v5_0.open_close.parse = TvbRange.uint

-- Display: Open Close
jpx_osederivatives_geniuminet_ouch_v5_0.open_close.labels = {
  [0] = "Open Close: No Change (0)",
  [1] = "Open Close: Open (1)",
  [2] = "Open Close: Close Net (2)",
  [3] = "Open Close: Mandatory Close (3)",
  [4] = "Open Close: Default (4)",
}

jpx_osederivatives_geniuminet_ouch_v5_0.open_close.display = function(value)
  return jpx_osederivatives_geniuminet_ouch_v5_0.open_close.labels[value] or "Open Close: Unknown("..value..")"
end

-- Dissect: Open Close
jpx_osederivatives_geniuminet_ouch_v5_0.open_close.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.open_close.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.open_close.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.open_close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.open_close, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Book Id: Order book identifier. The Order Book ID can be obtained via ITCH.

jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id = {}

-- Size: Order Book Id
jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.size = 4

-- Parse: Order Book Id
jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.parse = TvbRange.int

-- Display: Order Book Id
jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.display = function(value)
  return "Order Book Id: "..value
end

-- Dissect: Order Book Id
jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.order_book_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Identifier assigned to the order by the system.

jpx_osederivatives_geniuminet_ouch_v5_0.order_id = {}

-- Size: Order Id
jpx_osederivatives_geniuminet_ouch_v5_0.order_id.size = 8

-- Parse: Order Id
jpx_osederivatives_geniuminet_ouch_v5_0.order_id.parse = TvbRange.uint64

-- Display: Order Id
jpx_osederivatives_geniuminet_ouch_v5_0.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
jpx_osederivatives_geniuminet_ouch_v5_0.order_id.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.order_id.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.order_id.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order State

jpx_osederivatives_geniuminet_ouch_v5_0.order_state = {}

-- Size: Order State
jpx_osederivatives_geniuminet_ouch_v5_0.order_state.size = 1

-- Parse: Order State
jpx_osederivatives_geniuminet_ouch_v5_0.order_state.parse = TvbRange.uint

-- Display: Order State
jpx_osederivatives_geniuminet_ouch_v5_0.order_state.labels = {
  [1] = "Order State: On Book (1)",
  [2] = "Order State: Not On Book (2)",
}

jpx_osederivatives_geniuminet_ouch_v5_0.order_state.display = function(value)
  return jpx_osederivatives_geniuminet_ouch_v5_0.order_state.labels[value] or "Order State: Unknown("..value..")"
end

-- Dissect: Order State
jpx_osederivatives_geniuminet_ouch_v5_0.order_state.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.order_state.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.order_state.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.order_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.order_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Token: Client-generated unique order identifier.

jpx_osederivatives_geniuminet_ouch_v5_0.order_token = {}

-- Size: Order Token
jpx_osederivatives_geniuminet_ouch_v5_0.order_token.size = 14

-- Display: Order Token
jpx_osederivatives_geniuminet_ouch_v5_0.order_token.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Order Token: No Value"
  end

  return "Order Token: "..value
end

-- Dissect: Order Token
jpx_osederivatives_geniuminet_ouch_v5_0.order_token.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.order_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.order_token.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Order Token: No Value"
  end

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.order_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of data message not including this field

jpx_osederivatives_geniuminet_ouch_v5_0.packet_length = {}

-- Size: Packet Length
jpx_osederivatives_geniuminet_ouch_v5_0.packet_length.size = 2

-- Parse: Packet Length
jpx_osederivatives_geniuminet_ouch_v5_0.packet_length.parse = TvbRange.uint

-- Display: Packet Length
jpx_osederivatives_geniuminet_ouch_v5_0.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
jpx_osederivatives_geniuminet_ouch_v5_0.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.packet_length.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.packet_length.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

jpx_osederivatives_geniuminet_ouch_v5_0.password = {}

-- Size: Password
jpx_osederivatives_geniuminet_ouch_v5_0.password.size = 10

-- Display: Password
jpx_osederivatives_geniuminet_ouch_v5_0.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
jpx_osederivatives_geniuminet_ouch_v5_0.password.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Order Token: Order token of the order that was replaced.

jpx_osederivatives_geniuminet_ouch_v5_0.previous_order_token = {}

-- Size: Previous Order Token
jpx_osederivatives_geniuminet_ouch_v5_0.previous_order_token.size = 14

-- Display: Previous Order Token
jpx_osederivatives_geniuminet_ouch_v5_0.previous_order_token.display = function(value)
  return "Previous Order Token: "..value
end

-- Dissect: Previous Order Token
jpx_osederivatives_geniuminet_ouch_v5_0.previous_order_token.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.previous_order_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.previous_order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.previous_order_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Signed integer price.

jpx_osederivatives_geniuminet_ouch_v5_0.price = {}

-- Size: Price
jpx_osederivatives_geniuminet_ouch_v5_0.price.size = 4

-- Parse: Price
jpx_osederivatives_geniuminet_ouch_v5_0.price.parse = TvbRange.int

-- Display: Price
jpx_osederivatives_geniuminet_ouch_v5_0.price.display = function(value)
  return "Price: "..value
end

-- Dissect: Price
jpx_osederivatives_geniuminet_ouch_v5_0.price.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.price.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.price.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Order quantity.

jpx_osederivatives_geniuminet_ouch_v5_0.quantity = {}

-- Size: Quantity
jpx_osederivatives_geniuminet_ouch_v5_0.quantity.size = 8

-- Parse: Quantity
jpx_osederivatives_geniuminet_ouch_v5_0.quantity.parse = TvbRange.uint64

-- Display: Quantity
jpx_osederivatives_geniuminet_ouch_v5_0.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
jpx_osederivatives_geniuminet_ouch_v5_0.quantity.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.quantity.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.quantity.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Code: Backend error code. See System Error Messages Reference for more information.

jpx_osederivatives_geniuminet_ouch_v5_0.reject_code = {}

-- Size: Reject Code
jpx_osederivatives_geniuminet_ouch_v5_0.reject_code.size = 4

-- Parse: Reject Code
jpx_osederivatives_geniuminet_ouch_v5_0.reject_code.parse = TvbRange.int

-- Display: Reject Code
jpx_osederivatives_geniuminet_ouch_v5_0.reject_code.labels = {
  [-800014] = "Reject Code: De Can Not Cancel (-800014)",
  [-800002] = "Reject Code: De Duplicate Token (-800002)",
  [-800016] = "Reject Code: De Invalid Mass Cancel Scope (-800016)",
  [-800006] = "Reject Code: De Invalid Orderbook (-800006)",
  [-800012] = "Reject Code: De Invalid Order Number (-800012)",
  [-800008] = "Reject Code: De Invalid Side (-800008)",
  [-800010] = "Reject Code: De Invalid Tif (-800010)",
  [-800018] = "Reject Code: De Invalid Underlying (-800018)",
  [-800015] = "Reject Code: De Throttling (-800015)",
  [-800004] = "Reject Code: De Unknown Token (-800004)",
  [-110210] = "Reject Code: Gen Cdc Aex Full (-110210)",
  [-110244] = "Reject Code: Gen Cdc Asc Full (-110244)",
  [-110262] = "Reject Code: Gen Cdc Cac Full (-110262)",
  [-110235] = "Reject Code: Gen Cdc Cbs Not Ready (-110235)",
  [-110196] = "Reject Code: Gen Cdc Cbx Full (-110196)",
  [-110204] = "Reject Code: Gen Cdc Ccr Full (-110204)",
  [-110186] = "Reject Code: Gen Cdc Cib Full (-110186)",
  [-110019] = "Reject Code: Gen Cdc Cli Notfou (-110019)",
  [-110118] = "Reject Code: Gen Cdc Cog Full (-110118)",
  [-110242] = "Reject Code: Gen Cdc Cpa Full (-110242)",
  [-110194] = "Reject Code: Gen Cdc Crf Full (-110194)",
  [-110202] = "Reject Code: Gen Cdc Cro Full (-110202)",
  [-110274] = "Reject Code: Gen Cdc Crp Full (-110274)",
  [-110165] = "Reject Code: Gen Cdc Crsclose (-110165)",
  [-110212] = "Reject Code: Gen Cdc Csa Full (-110212)",
  [-110282] = "Reject Code: Gen Cdc Cse Full (-110282)",
  [-110081] = "Reject Code: Gen Cdc Cst Susp (-110081)",
  [-110218] = "Reject Code: Gen Cdc Cup Full (-110218)",
  [-110264] = "Reject Code: Gen Cdc Cur Full (-110264)",
  [-110136] = "Reject Code: Gen Cdc Des Full (-110136)",
  [-110146] = "Reject Code: Gen Cdc Dgr Full (-110146)",
  [-110148] = "Reject Code: Gen Cdc Dhb Full (-110148)",
  [-110268] = "Reject Code: Gen Cdc Dio Full (-110268)",
  [-110232] = "Reject Code: Gen Cdc Ecb Full (-110232)",
  [-110126] = "Reject Code: Gen Cdc Edg Full (-110126)",
  [-110222] = "Reject Code: Gen Cdc Edl Full (-110222)",
  [-110138] = "Reject Code: Gen Cdc Eid Full (-110138)",
  [-110142] = "Reject Code: Gen Cdc Exc Full (-110142)",
  [-110120] = "Reject Code: Gen Cdc Fml Full (-110120)",
  [-110132] = "Reject Code: Gen Cdc Fov Full (-110132)",
  [-110284] = "Reject Code: Gen Cdc Hse Full (-110284)",
  [-110061] = "Reject Code: Gen Cdc Ill Commodity (-110061)",
  [-110220] = "Reject Code: Gen Cdc Ing Full (-110220)",
  [-110023] = "Reject Code: Gen Cdc Int Closed (-110023)",
  [-110167] = "Reject Code: Gen Cdc Invopenclose (-110167)",
  [-110171] = "Reject Code: Gen Cdc Invuser (-110171)",
  [-110157] = "Reject Code: Gen Cdc Inv Block (-110157)",
  [-110163] = "Reject Code: Gen Cdc Inv Open Close Req (-110163)",
  [-110161] = "Reject Code: Gen Cdc Inv Premium (-110161)",
  [-110159] = "Reject Code: Gen Cdc Inv Quantity (-110159)",
  [-110206] = "Reject Code: Gen Cdc Ixv Full (-110206)",
  [-110011] = "Reject Code: Gen Cdc Liu Notfou (-110011)",
  [-110013] = "Reject Code: Gen Cdc Ltt Notfou (-110013)",
  [-110169] = "Reject Code: Gen Cdc Match Validity (-110169)",
  [-110201] = "Reject Code: Gen Cdc Max Mem Quantity (-110201)",
  [-110173] = "Reject Code: Gen Cdc Max Quantity (-110173)",
  [-110002] = "Reject Code: Gen Cdc Mem Full (-110002)",
  [-110175] = "Reject Code: Gen Cdc Min Of Sil (-110175)",
  [-110278] = "Reject Code: Gen Cdc Mpm Full (-110278)",
  [-110276] = "Reject Code: Gen Cdc Mpr Full (-110276)",
  [-110116] = "Reject Code: Gen Cdc Msu Full (-110116)",
  [-110247] = "Reject Code: Gen Cdc Not Traded (-110247)",
  [-110193] = "Reject Code: Gen Cdc No Hedge Price (-110193)",
  [-110190] = "Reject Code: Gen Cdc Ntd Full (-110190)",
  [-110236] = "Reject Code: Gen Cdc Oat Full (-110236)",
  [-110122] = "Reject Code: Gen Cdc Obk Full (-110122)",
  [-110114] = "Reject Code: Gen Cdc Obl Full (-110114)",
  [-110115] = "Reject Code: Gen Cdc Obl Notfou (-110115)",
  [-110255] = "Reject Code: Gen Cdc Only In Eq Cbo (-110255)",
  [-110266] = "Reject Code: Gen Cdc Opp Full (-110266)",
  [-110130] = "Reject Code: Gen Cdc Pdp Full (-110130)",
  [-110252] = "Reject Code: Gen Cdc Pid Full (-110252)",
  [-110216] = "Reject Code: Gen Cdc Pod Full (-110216)",
  [-110152] = "Reject Code: Gen Cdc Prl Full (-110152)",
  [-110270] = "Reject Code: Gen Cdc Rpt Full (-110270)",
  [-110272] = "Reject Code: Gen Cdc Rtm Full (-110272)",
  [-110214] = "Reject Code: Gen Cdc Sec Full (-110214)",
  [-110155] = "Reject Code: Gen Cdc Series Stopped (-110155)",
  [-110188] = "Reject Code: Gen Cdc Sid Full (-110188)",
  [-110128] = "Reject Code: Gen Cdc Spg Full (-110128)",
  [-110224] = "Reject Code: Gen Cdc Spl Full (-110224)",
  [-110230] = "Reject Code: Gen Cdc Sss Full (-110230)",
  [-110150] = "Reject Code: Gen Cdc Sst Full (-110150)",
  [-110257] = "Reject Code: Gen Cdc Trc Ins Notfound (-110257)",
  [-110259] = "Reject Code: Gen Cdc Trc Sst Notfound (-110259)",
  [-110261] = "Reject Code: Gen Cdc Trc Ust Notfound (-110261)",
  [-110134] = "Reject Code: Gen Cdc Tse Full (-110134)",
  [-110124] = "Reject Code: Gen Cdc Tsr Full (-110124)",
  [-110077] = "Reject Code: Gen Cdc Usr Susp (-110077)",
  [-110140] = "Reject Code: Gen Cdc Ust Full (-110140)",
  [-110208] = "Reject Code: Gen Cdc Vbs Full (-110208)",
  [-110144] = "Reject Code: Gen Cdc Vds Full (-110144)",
  [-110226] = "Reject Code: Gen Cdc Vsp Full (-110226)",
  [-110198] = "Reject Code: Gen Cdc Wkp Full (-110198)",
  [-197004] = "Reject Code: Gen Shr Dvpcancellednocancel (-197004)",
  [-197000] = "Reject Code: Gen Shr Dvpcompletednocancel (-197000)",
  [-197002] = "Reject Code: Gen Shr Dvprecallednocancel (-197002)",
  [-197014] = "Reject Code: Gen Shr Fixedincomepricetype (-197014)",
  [-197012] = "Reject Code: Gen Shr Fixedincomeproduct (-197012)",
  [-197008] = "Reject Code: Gen Shr Illegalargument (-197008)",
  [-197022] = "Reject Code: Gen Shr Interror (-197022)",
  [-197006] = "Reject Code: Gen Shr Invfixedincometype (-197006)",
  [-197026] = "Reject Code: Gen Shr Invinsid (-197026)",
  [-197010] = "Reject Code: Gen Shr Invpremiumunit (-197010)",
  [-197016] = "Reject Code: Gen Shr Invseries (-197016)",
  [-197020] = "Reject Code: Gen Shr Nottmseries (-197020)",
  [-197018] = "Reject Code: Gen Shr Nottmtemplate (-197018)",
  [-197024] = "Reject Code: Gen Shr Seriesmismatch (-197024)",
  [-140001] = "Reject Code: Oc Brx Not All (-140001)",
  [-140006] = "Reject Code: Oc Error (-140006)",
  [-140008] = "Reject Code: Oc Fatal (-140008)",
  [-140010] = "Reject Code: Oc Invargs (-140010)",
  [-140012] = "Reject Code: Oc Invchn Type (-140012)",
  [-140074] = "Reject Code: Oc Tx Notsamclu (-140074)",
  [-140076] = "Reject Code: Oc Tx Notsamnod (-140076)",
  [-140070] = "Reject Code: Oc Tx Not Open (-140070)",
  [-140078] = "Reject Code: Oc Tx Nrsegsdif (-140078)",
  [-140080] = "Reject Code: Oc Tx Outst Evtsdwn (-140080)",
  [-140082] = "Reject Code: Oc Tx Reqabort (-140082)",
  [-140084] = "Reject Code: Oc Tx Reqcallun (-140084)",
  [-140085] = "Reject Code: Oc Tx Shutcall (-140085)",
  [-140087] = "Reject Code: Oc Tx Shutdown (-140087)",
  [-140092] = "Reject Code: Oc Tx Toomansha (-140092)",
  [-140094] = "Reject Code: Oc Tx Truncate (-140094)",
  [-140098] = "Reject Code: Oc Tx Uppleslow (-140098)",
  [-510192] = "Reject Code: Info Abortnomatch (-510192)",
  [-510190] = "Reject Code: Info Abortstateready (-510190)",
  [-510228] = "Reject Code: Info Abortstateundo (-510228)",
  [-510080] = "Reject Code: Info Badseg (-510080)",
  [-510270] = "Reject Code: Info Bdcsem (-510270)",
  [-510268] = "Reject Code: Info Bdcsyn (-510268)",
  [-510224] = "Reject Code: Info Calcrulenotaplund (-510224)",
  [-510206] = "Reject Code: Info Colfailnosource (-510206)",
  [-510194] = "Reject Code: Info Datalckbysignal (-510194)",
  [-510214] = "Reject Code: Info Dirtyfuture (-510214)",
  [-510218] = "Reject Code: Info Dirtymoney (-510218)",
  [-510216] = "Reject Code: Info Dirtywi (-510216)",
  [-510348] = "Reject Code: Info Emergsplocked (-510348)",
  [-510272] = "Reject Code: Info Errorcode (-510272)",
  [-510186] = "Reject Code: Info Funcnotsup (-510186)",
  [-510284] = "Reject Code: Info Hisdatenotalwd (-510284)",
  [-510308] = "Reject Code: Info Indexcalcfail (-510308)",
  [-510312] = "Reject Code: Info Indexindiceslogfail (-510312)",
  [-510310] = "Reject Code: Info Indexjournalfail (-510310)",
  [-510300] = "Reject Code: Info Indexvalidfail (-510300)",
  [-510220] = "Reject Code: Info Indicativepricetype (-510220)",
  [-510280] = "Reject Code: Info Insnotallowed (-510280)",
  [-510332] = "Reject Code: Info Spgenericerror (-510332)",
  [-510326] = "Reject Code: Info Spinvalgo (-510326)",
  [-510328] = "Reject Code: Info Spinvalgoforprod (-510328)",
  [-510346] = "Reject Code: Info Spinvalgoparam (-510346)",
  [-510330] = "Reject Code: Info Spinvaslocked (-510330)",
  [-510340] = "Reject Code: Info Spinvclearingdate (-510340)",
  [-510322] = "Reject Code: Info Spinvforalg (-510322)",
  [-510320] = "Reject Code: Info Spinvfortheoalg (-510320)",
  [-510334] = "Reject Code: Info Spinvmanuallyflag (-510334)",
  [-510350] = "Reject Code: Info Spinvsource (-510350)",
  [-510352] = "Reject Code: Info Spmixderupp (-510352)",
  [-510336] = "Reject Code: Info Spmixfutopt (-510336)",
  [-510338] = "Reject Code: Info Spnotallopt (-510338)",
  [-510354] = "Reject Code: Info Spnoupperlp (-510354)",
  [-510344] = "Reject Code: Info Spoptexpandmaxlimit (-510344)",
  [-510342] = "Reject Code: Info Spruleoutofrange (-510342)",
  [-510358] = "Reject Code: Info Spsavecalcinprog (-510358)",
  [-510360] = "Reject Code: Info Spsavelck (-510360)",
  [-510362] = "Reject Code: Info Spsavenewcday (-510362)",
  [-510324] = "Reject Code: Info Sptomanymatches (-510324)",
  [-510317] = "Reject Code: Info Strtruncated (-510317)",
  [-510234] = "Reject Code: Info Subitemdropped (-510234)",
  [-510079] = "Reject Code: Info Todaynotavail (-510079)",
  [-510370] = "Reject Code: Info Txdupitem (-510370)",
  [-510144] = "Reject Code: Info Unknownoper (-510144)",
  [-510368] = "Reject Code: Info Wrongchildstate (-510368)",
}

jpx_osederivatives_geniuminet_ouch_v5_0.reject_code.display = function(value)
  return jpx_osederivatives_geniuminet_ouch_v5_0.reject_code.labels[value] or "Reject Code: Unknown("..value..")"
end

-- Dissect: Reject Code
jpx_osederivatives_geniuminet_ouch_v5_0.reject_code.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.reject_code.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.reject_code.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.reject_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

jpx_osederivatives_geniuminet_ouch_v5_0.reject_reason_code = {}

-- Size: Reject Reason Code
jpx_osederivatives_geniuminet_ouch_v5_0.reject_reason_code.size = 1

-- Parse: Reject Reason Code
jpx_osederivatives_geniuminet_ouch_v5_0.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
jpx_osederivatives_geniuminet_ouch_v5_0.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

jpx_osederivatives_geniuminet_ouch_v5_0.reject_reason_code.display = function(value)
  return jpx_osederivatives_geniuminet_ouch_v5_0.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
jpx_osederivatives_geniuminet_ouch_v5_0.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.reject_reason_code.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.reject_reason_code.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Replacement Order Token: Client-generated replacement order identifier.

jpx_osederivatives_geniuminet_ouch_v5_0.replacement_order_token = {}

-- Size: Replacement Order Token
jpx_osederivatives_geniuminet_ouch_v5_0.replacement_order_token.size = 14

-- Display: Replacement Order Token
jpx_osederivatives_geniuminet_ouch_v5_0.replacement_order_token.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Replacement Order Token: No Value"
  end

  return "Replacement Order Token: "..value
end

-- Dissect: Replacement Order Token
jpx_osederivatives_geniuminet_ouch_v5_0.replacement_order_token.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.replacement_order_token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.replacement_order_token.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Replacement Order Token: No Value"
  end

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.replacement_order_token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

jpx_osederivatives_geniuminet_ouch_v5_0.requested_sequence_number = {}

-- Size: Requested Sequence Number
jpx_osederivatives_geniuminet_ouch_v5_0.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
jpx_osederivatives_geniuminet_ouch_v5_0.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
jpx_osederivatives_geniuminet_ouch_v5_0.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_jpx_osederivatives_geniuminet_ouch_v5_0.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = jpx_osederivatives_geniuminet_ouch_v5_0.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

jpx_osederivatives_geniuminet_ouch_v5_0.requested_session = {}

-- Size: Requested Session
jpx_osederivatives_geniuminet_ouch_v5_0.requested_session.size = 10

-- Display: Requested Session
jpx_osederivatives_geniuminet_ouch_v5_0.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
jpx_osederivatives_geniuminet_ouch_v5_0.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Scope: Cancellation scope

jpx_osederivatives_geniuminet_ouch_v5_0.scope = {}

-- Size: Scope
jpx_osederivatives_geniuminet_ouch_v5_0.scope.size = 1

-- Parse: Scope
jpx_osederivatives_geniuminet_ouch_v5_0.scope.parse = TvbRange.uint

-- Display: Scope
jpx_osederivatives_geniuminet_ouch_v5_0.scope.labels = {
  [1] = "Scope: Participant (1)",
}

jpx_osederivatives_geniuminet_ouch_v5_0.scope.display = function(value)
  return jpx_osederivatives_geniuminet_ouch_v5_0.scope.labels[value] or "Scope: Unknown("..value..")"
end

-- Dissect: Scope
jpx_osederivatives_geniuminet_ouch_v5_0.scope.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.scope.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.scope.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.scope, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Value identifying sequenced message type

jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_message_type = {}

-- Size: Sequenced Message Type
jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_message_type.labels = {
  ["A"] = "Sequenced Message Type: Order Accepted (A)",
  ["M"] = "Sequenced Message Type: Mass Cancel Accepted (M)",
  ["J"] = "Sequenced Message Type: Order Rejected (J)",
  ["U"] = "Sequenced Message Type: Order Replaced (U)",
  ["C"] = "Sequenced Message Type: Order Canceled (C)",
  ["E"] = "Sequenced Message Type: Order Executed (E)",
}

jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_message_type.display = function(value)
  return jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_message_type.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type sent by the server

jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_type = {}

-- Size: Server Packet Type
jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_type.size = 1

-- Parse: Server Packet Type
jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_type.display = function(value)
  return jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_type.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_type.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Order side

jpx_osederivatives_geniuminet_ouch_v5_0.side = {}

-- Size: Side
jpx_osederivatives_geniuminet_ouch_v5_0.side.size = 1

-- Parse: Side
jpx_osederivatives_geniuminet_ouch_v5_0.side.parse = TvbRange.string

-- Display: Side
jpx_osederivatives_geniuminet_ouch_v5_0.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
}

jpx_osederivatives_geniuminet_ouch_v5_0.side.display = function(value)
  return jpx_osederivatives_geniuminet_ouch_v5_0.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
jpx_osederivatives_geniuminet_ouch_v5_0.side.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.side.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.side.parse(range, ENC_ISO_8859_1)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status: Status of the mass cancel indicating the number of cancelled orders.

jpx_osederivatives_geniuminet_ouch_v5_0.status = {}

-- Size: Status
jpx_osederivatives_geniuminet_ouch_v5_0.status.size = 4

-- Parse: Status
jpx_osederivatives_geniuminet_ouch_v5_0.status.parse = TvbRange.uint

-- Display: Status
jpx_osederivatives_geniuminet_ouch_v5_0.status.display = function(value)
  return "Status: "..value
end

-- Dissect: Status
jpx_osederivatives_geniuminet_ouch_v5_0.status.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.status.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.status.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time In Force

jpx_osederivatives_geniuminet_ouch_v5_0.time_in_force = {}

-- Size: Time In Force
jpx_osederivatives_geniuminet_ouch_v5_0.time_in_force.size = 1

-- Parse: Time In Force
jpx_osederivatives_geniuminet_ouch_v5_0.time_in_force.parse = TvbRange.uint

-- Display: Time In Force
jpx_osederivatives_geniuminet_ouch_v5_0.time_in_force.labels = {
  [0] = "Time In Force: Day (0)",
  [3] = "Time In Force: Immediate Or Cancel (3)",
  [4] = "Time In Force: Fill Or Kill (4)",
}

jpx_osederivatives_geniuminet_ouch_v5_0.time_in_force.display = function(value)
  return jpx_osederivatives_geniuminet_ouch_v5_0.time_in_force.labels[value] or "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
jpx_osederivatives_geniuminet_ouch_v5_0.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.time_in_force.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.time_in_force.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.time_in_force, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp Nanoseconds: UNIX timestamp in nanoseconds since 1970-01-01 00:00:00 UTC.

jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_nanoseconds = {}

-- Size: Timestamp Nanoseconds
jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_nanoseconds.size = 8

-- Parse: Timestamp Nanoseconds
jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_nanoseconds.parse = TvbRange.uint64

-- Dissect: Timestamp Nanoseconds
jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_nanoseconds.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_nanoseconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.timestamp_nanoseconds
  if jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_format == 3 then field = omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.timestamp_nanoseconds_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: Signed integer trade price. Number of decimals is defined by the Order Book
-- Directory message in ITCH.

jpx_osederivatives_geniuminet_ouch_v5_0.trade_price = {}

-- Size: Trade Price
jpx_osederivatives_geniuminet_ouch_v5_0.trade_price.size = 4

-- Parse: Trade Price
jpx_osederivatives_geniuminet_ouch_v5_0.trade_price.parse = TvbRange.int

-- Display: Trade Price
jpx_osederivatives_geniuminet_ouch_v5_0.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Dissect: Trade Price
jpx_osederivatives_geniuminet_ouch_v5_0.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.trade_price.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.trade_price.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Traded Quantity: Quantity executed in this trade.

jpx_osederivatives_geniuminet_ouch_v5_0.traded_quantity = {}

-- Size: Traded Quantity
jpx_osederivatives_geniuminet_ouch_v5_0.traded_quantity.size = 8

-- Parse: Traded Quantity
jpx_osederivatives_geniuminet_ouch_v5_0.traded_quantity.parse = TvbRange.uint64

-- Display: Traded Quantity
jpx_osederivatives_geniuminet_ouch_v5_0.traded_quantity.display = function(value)
  return "Traded Quantity: "..value
end

-- Dissect: Traded Quantity
jpx_osederivatives_geniuminet_ouch_v5_0.traded_quantity.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.traded_quantity.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.traded_quantity.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.traded_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.traded_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Id: Underlying instrument identifier. Required when canceling orders for the
-- underlying instrument.

jpx_osederivatives_geniuminet_ouch_v5_0.underlying_id = {}

-- Size: Underlying Id
jpx_osederivatives_geniuminet_ouch_v5_0.underlying_id.size = 4

-- Parse: Underlying Id
jpx_osederivatives_geniuminet_ouch_v5_0.underlying_id.parse = TvbRange.uint

-- Display: Underlying Id
jpx_osederivatives_geniuminet_ouch_v5_0.underlying_id.display = function(value)
  return "Underlying Id: "..value
end

-- Dissect: Underlying Id
jpx_osederivatives_geniuminet_ouch_v5_0.underlying_id.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.underlying_id.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.underlying_id.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.underlying_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.underlying_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Value identifying unsequenced message type

jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_message_type.labels = {
  ["O"] = "Unsequenced Message Type: Enter Order (O)",
  ["P"] = "Unsequenced Message Type: Enter Mm Order (P)",
  ["U"] = "Unsequenced Message Type: Replace Order (U)",
  ["X"] = "Unsequenced Message Type: Cancel Order (X)",
  ["Y"] = "Unsequenced Message Type: Cancel By Order Id (Y)",
  ["M"] = "Unsequenced Message Type: Mass Cancel (M)",
}

jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_message_type.display = function(value)
  return jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_message_type.labels[value] or "Unsequenced Message Type: Unknown("..value..")"
end

-- Dissect: Unsequenced Message Type
jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_message_type.parse(range)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

jpx_osederivatives_geniuminet_ouch_v5_0.username = {}

-- Size: Username
jpx_osederivatives_geniuminet_ouch_v5_0.username.size = 6

-- Display: Username
jpx_osederivatives_geniuminet_ouch_v5_0.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
jpx_osederivatives_geniuminet_ouch_v5_0.username.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_ouch_v5_0.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Jpx OseDerivatives GeniumInet Ouch 5.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session: SoupBinTCP server signals end of session; client may now disconnect. Carries no
-- payload

jpx_osederivatives_geniuminet_ouch_v5_0.end_of_session = {}

-- Display: End Of Session
jpx_osederivatives_geniuminet_ouch_v5_0.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
jpx_osederivatives_geniuminet_ouch_v5_0.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

jpx_osederivatives_geniuminet_ouch_v5_0.server_heartbeat = {}

-- Display: Server Heartbeat
jpx_osederivatives_geniuminet_ouch_v5_0.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
jpx_osederivatives_geniuminet_ouch_v5_0.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Order Executed: System notification indicating that an order (or order leg) has been executed.

jpx_osederivatives_geniuminet_ouch_v5_0.order_executed = {}

-- Size: Order Executed
jpx_osederivatives_geniuminet_ouch_v5_0.order_executed.size =
  jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_nanoseconds.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.order_token.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.traded_quantity.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.trade_price.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.match_id.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.combo_group_id.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.deal_source.size

-- Display: Order Executed
jpx_osederivatives_geniuminet_ouch_v5_0.order_executed.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed
jpx_osederivatives_geniuminet_ouch_v5_0.order_executed.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp Nanoseconds: Timestamp
  index, timestamp_nanoseconds = jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_nanoseconds.dissect(buffer, index, packet, parent)

  -- Order Token: Alpha
  index, order_token = jpx_osederivatives_geniuminet_ouch_v5_0.order_token.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric signed
  index, order_book_id = jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Traded Quantity: Numeric unsigned
  index, traded_quantity = jpx_osederivatives_geniuminet_ouch_v5_0.traded_quantity.dissect(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = jpx_osederivatives_geniuminet_ouch_v5_0.trade_price.dissect(buffer, index, packet, parent)

  -- Match Id: Numeric unsigned
  index, match_id = jpx_osederivatives_geniuminet_ouch_v5_0.match_id.dissect(buffer, index, packet, parent)

  -- Combo Group Id: Numeric unsigned
  index, combo_group_id = jpx_osederivatives_geniuminet_ouch_v5_0.combo_group_id.dissect(buffer, index, packet, parent)

  -- Deal Source: Numeric unsigned
  index, deal_source = jpx_osederivatives_geniuminet_ouch_v5_0.deal_source.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed
jpx_osederivatives_geniuminet_ouch_v5_0.order_executed.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.order_executed, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_ouch_v5_0.order_executed.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.order_executed.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_ouch_v5_0.order_executed.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Canceled: System notification indicating that an order has been canceled.

jpx_osederivatives_geniuminet_ouch_v5_0.order_canceled = {}

-- Size: Order Canceled
jpx_osederivatives_geniuminet_ouch_v5_0.order_canceled.size =
  jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_nanoseconds.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.order_token.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.side.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.order_id.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.cancel_reason.size

-- Display: Order Canceled
jpx_osederivatives_geniuminet_ouch_v5_0.order_canceled.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Canceled
jpx_osederivatives_geniuminet_ouch_v5_0.order_canceled.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp Nanoseconds: Timestamp
  index, timestamp_nanoseconds = jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_nanoseconds.dissect(buffer, index, packet, parent)

  -- Order Token: Alpha
  index, order_token = jpx_osederivatives_geniuminet_ouch_v5_0.order_token.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric signed
  index, order_book_id = jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = jpx_osederivatives_geniuminet_ouch_v5_0.side.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric unsigned
  index, order_id = jpx_osederivatives_geniuminet_ouch_v5_0.order_id.dissect(buffer, index, packet, parent)

  -- Cancel Reason: Numeric unsigned
  index, cancel_reason = jpx_osederivatives_geniuminet_ouch_v5_0.cancel_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Canceled
jpx_osederivatives_geniuminet_ouch_v5_0.order_canceled.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.order_canceled, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_ouch_v5_0.order_canceled.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.order_canceled.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_ouch_v5_0.order_canceled.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Replaced: System notification indicating that an order has been successfully replaced.

jpx_osederivatives_geniuminet_ouch_v5_0.order_replaced = {}

-- Size: Order Replaced
jpx_osederivatives_geniuminet_ouch_v5_0.order_replaced.size =
  jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_nanoseconds.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.replacement_order_token.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.previous_order_token.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.side.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.order_id.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.quantity.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.price.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.time_in_force.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.open_close.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.client_account.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.order_state.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.customer_info.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.exchange_info.size

-- Display: Order Replaced
jpx_osederivatives_geniuminet_ouch_v5_0.order_replaced.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replaced
jpx_osederivatives_geniuminet_ouch_v5_0.order_replaced.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp Nanoseconds: Timestamp
  index, timestamp_nanoseconds = jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_nanoseconds.dissect(buffer, index, packet, parent)

  -- Replacement Order Token: Alpha
  index, replacement_order_token = jpx_osederivatives_geniuminet_ouch_v5_0.replacement_order_token.dissect(buffer, index, packet, parent)

  -- Previous Order Token: Alpha
  index, previous_order_token = jpx_osederivatives_geniuminet_ouch_v5_0.previous_order_token.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric signed
  index, order_book_id = jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = jpx_osederivatives_geniuminet_ouch_v5_0.side.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric unsigned
  index, order_id = jpx_osederivatives_geniuminet_ouch_v5_0.order_id.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric unsigned
  index, quantity = jpx_osederivatives_geniuminet_ouch_v5_0.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = jpx_osederivatives_geniuminet_ouch_v5_0.price.dissect(buffer, index, packet, parent)

  -- Time In Force: Numeric unsigned
  index, time_in_force = jpx_osederivatives_geniuminet_ouch_v5_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Open Close: Numeric unsigned
  index, open_close = jpx_osederivatives_geniuminet_ouch_v5_0.open_close.dissect(buffer, index, packet, parent)

  -- Client Account: Alpha
  index, client_account = jpx_osederivatives_geniuminet_ouch_v5_0.client_account.dissect(buffer, index, packet, parent)

  -- Order State: Numeric unsigned
  index, order_state = jpx_osederivatives_geniuminet_ouch_v5_0.order_state.dissect(buffer, index, packet, parent)

  -- Customer Info: Alpha
  index, customer_info = jpx_osederivatives_geniuminet_ouch_v5_0.customer_info.dissect(buffer, index, packet, parent)

  -- Exchange Info: Alpha
  index, exchange_info = jpx_osederivatives_geniuminet_ouch_v5_0.exchange_info.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replaced
jpx_osederivatives_geniuminet_ouch_v5_0.order_replaced.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.order_replaced, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_ouch_v5_0.order_replaced.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.order_replaced.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_ouch_v5_0.order_replaced.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Rejected: System notification indicating that an order has been rejected.

jpx_osederivatives_geniuminet_ouch_v5_0.order_rejected = {}

-- Size: Order Rejected
jpx_osederivatives_geniuminet_ouch_v5_0.order_rejected.size =
  jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_nanoseconds.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.order_token.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.reject_code.size

-- Display: Order Rejected
jpx_osederivatives_geniuminet_ouch_v5_0.order_rejected.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Rejected
jpx_osederivatives_geniuminet_ouch_v5_0.order_rejected.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp Nanoseconds: Timestamp
  index, timestamp_nanoseconds = jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_nanoseconds.dissect(buffer, index, packet, parent)

  -- Order Token: Alpha
  index, order_token = jpx_osederivatives_geniuminet_ouch_v5_0.order_token.dissect(buffer, index, packet, parent)

  -- Reject Code: Numeric signed
  index, reject_code = jpx_osederivatives_geniuminet_ouch_v5_0.reject_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Rejected
jpx_osederivatives_geniuminet_ouch_v5_0.order_rejected.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.order_rejected, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_ouch_v5_0.order_rejected.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.order_rejected.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_ouch_v5_0.order_rejected.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Cancel Accepted: System notification indicating acceptance of a mass cancel request.

jpx_osederivatives_geniuminet_ouch_v5_0.mass_cancel_accepted = {}

-- Size: Mass Cancel Accepted
jpx_osederivatives_geniuminet_ouch_v5_0.mass_cancel_accepted.size =
  jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_nanoseconds.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.order_token.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.status.size

-- Display: Mass Cancel Accepted
jpx_osederivatives_geniuminet_ouch_v5_0.mass_cancel_accepted.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Accepted
jpx_osederivatives_geniuminet_ouch_v5_0.mass_cancel_accepted.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp Nanoseconds: Timestamp
  index, timestamp_nanoseconds = jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_nanoseconds.dissect(buffer, index, packet, parent)

  -- Order Token: Alpha
  index, order_token = jpx_osederivatives_geniuminet_ouch_v5_0.order_token.dissect(buffer, index, packet, parent)

  -- Status: Numeric unsigned
  index, status = jpx_osederivatives_geniuminet_ouch_v5_0.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Accepted
jpx_osederivatives_geniuminet_ouch_v5_0.mass_cancel_accepted.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.mass_cancel_accepted, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_ouch_v5_0.mass_cancel_accepted.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.mass_cancel_accepted.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_ouch_v5_0.mass_cancel_accepted.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Accepted: Acknowledges the receipt and acceptance of a valid Enter Order Message

jpx_osederivatives_geniuminet_ouch_v5_0.order_accepted = {}

-- Size: Order Accepted
jpx_osederivatives_geniuminet_ouch_v5_0.order_accepted.size =
  jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_nanoseconds.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.order_token.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.side.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.order_id.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.quantity.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.price.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.time_in_force.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.open_close.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.client_account.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.order_state.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.customer_info.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.exchange_info.size

-- Display: Order Accepted
jpx_osederivatives_geniuminet_ouch_v5_0.order_accepted.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Accepted
jpx_osederivatives_geniuminet_ouch_v5_0.order_accepted.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp Nanoseconds: Timestamp
  index, timestamp_nanoseconds = jpx_osederivatives_geniuminet_ouch_v5_0.timestamp_nanoseconds.dissect(buffer, index, packet, parent)

  -- Order Token: Alpha
  index, order_token = jpx_osederivatives_geniuminet_ouch_v5_0.order_token.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric signed
  index, order_book_id = jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = jpx_osederivatives_geniuminet_ouch_v5_0.side.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric unsigned
  index, order_id = jpx_osederivatives_geniuminet_ouch_v5_0.order_id.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric unsigned
  index, quantity = jpx_osederivatives_geniuminet_ouch_v5_0.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = jpx_osederivatives_geniuminet_ouch_v5_0.price.dissect(buffer, index, packet, parent)

  -- Time In Force: Numeric unsigned
  index, time_in_force = jpx_osederivatives_geniuminet_ouch_v5_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Open Close: Numeric unsigned
  index, open_close = jpx_osederivatives_geniuminet_ouch_v5_0.open_close.dissect(buffer, index, packet, parent)

  -- Client Account: Alpha
  index, client_account = jpx_osederivatives_geniuminet_ouch_v5_0.client_account.dissect(buffer, index, packet, parent)

  -- Order State: Numeric unsigned
  index, order_state = jpx_osederivatives_geniuminet_ouch_v5_0.order_state.dissect(buffer, index, packet, parent)

  -- Customer Info: Alpha
  index, customer_info = jpx_osederivatives_geniuminet_ouch_v5_0.customer_info.dissect(buffer, index, packet, parent)

  -- Exchange Info: Alpha
  index, exchange_info = jpx_osederivatives_geniuminet_ouch_v5_0.exchange_info.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Accepted
jpx_osederivatives_geniuminet_ouch_v5_0.order_accepted.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.order_accepted, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_ouch_v5_0.order_accepted.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.order_accepted.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_ouch_v5_0.order_accepted.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_message = {}

-- Dispatch: Sequenced Message
jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_message.dispatch = {
  ["A"] = jpx_osederivatives_geniuminet_ouch_v5_0.order_accepted.dissect,
  ["M"] = jpx_osederivatives_geniuminet_ouch_v5_0.mass_cancel_accepted.dissect,
  ["J"] = jpx_osederivatives_geniuminet_ouch_v5_0.order_rejected.dissect,
  ["U"] = jpx_osederivatives_geniuminet_ouch_v5_0.order_replaced.dissect,
  ["C"] = jpx_osederivatives_geniuminet_ouch_v5_0.order_canceled.dissect,
  ["E"] = jpx_osederivatives_geniuminet_ouch_v5_0.order_executed.dissect,
}

-- Dissect: Sequenced Message
jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = jpx_osederivatives_geniuminet_ouch_v5_0.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(jpx_osederivatives_geniuminet_ouch_v5_0.accepted_sequence_number.current)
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
          local sequence = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if jpx_osederivatives_geniuminet_ouch_v5_0.stream_frame ~= packet.number or jpx_osederivatives_geniuminet_ouch_v5_0.stream_occurrence >= #memo then
          jpx_osederivatives_geniuminet_ouch_v5_0.stream_frame = packet.number
          jpx_osederivatives_geniuminet_ouch_v5_0.stream_occurrence = 0
        end
        jpx_osederivatives_geniuminet_ouch_v5_0.stream_occurrence = jpx_osederivatives_geniuminet_ouch_v5_0.stream_occurrence + 1
        local value = memo[jpx_osederivatives_geniuminet_ouch_v5_0.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 6 values
  index, sequenced_message_type = jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 6 branches
  index = jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.sequenced_data_packet, buffer(offset, 0))
    local current = jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

jpx_osederivatives_geniuminet_ouch_v5_0.login_rejected_packet = {}

-- Size: Login Rejected Packet
jpx_osederivatives_geniuminet_ouch_v5_0.login_rejected_packet.size =
  jpx_osederivatives_geniuminet_ouch_v5_0.reject_reason_code.size

-- Display: Login Rejected Packet
jpx_osederivatives_geniuminet_ouch_v5_0.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
jpx_osederivatives_geniuminet_ouch_v5_0.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = jpx_osederivatives_geniuminet_ouch_v5_0.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
jpx_osederivatives_geniuminet_ouch_v5_0.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.login_rejected_packet, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_ouch_v5_0.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_ouch_v5_0.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

jpx_osederivatives_geniuminet_ouch_v5_0.login_accepted_packet = {}

-- Size: Login Accepted Packet
jpx_osederivatives_geniuminet_ouch_v5_0.login_accepted_packet.size =
  jpx_osederivatives_geniuminet_ouch_v5_0.accepted_session.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.accepted_sequence_number.size

-- Display: Login Accepted Packet
jpx_osederivatives_geniuminet_ouch_v5_0.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
jpx_osederivatives_geniuminet_ouch_v5_0.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = jpx_osederivatives_geniuminet_ouch_v5_0.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = jpx_osederivatives_geniuminet_ouch_v5_0.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  jpx_osederivatives_geniuminet_ouch_v5_0.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    jpx_osederivatives_geniuminet_ouch_v5_0.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
jpx_osederivatives_geniuminet_ouch_v5_0.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.login_accepted_packet, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_ouch_v5_0.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_ouch_v5_0.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

jpx_osederivatives_geniuminet_ouch_v5_0.debug_packet = {}

-- Calculate size of: Debug Packet
jpx_osederivatives_geniuminet_ouch_v5_0.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
jpx_osederivatives_geniuminet_ouch_v5_0.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
jpx_osederivatives_geniuminet_ouch_v5_0.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = jpx_osederivatives_geniuminet_ouch_v5_0.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
jpx_osederivatives_geniuminet_ouch_v5_0.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.debug_packet, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_ouch_v5_0.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_ouch_v5_0.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

jpx_osederivatives_geniuminet_ouch_v5_0.server_payload = {}

-- Dispatch: Server Payload
jpx_osederivatives_geniuminet_ouch_v5_0.server_payload.dispatch = {
  ["+"] = jpx_osederivatives_geniuminet_ouch_v5_0.debug_packet.dissect,
  ["A"] = jpx_osederivatives_geniuminet_ouch_v5_0.login_accepted_packet.dissect,
  ["J"] = jpx_osederivatives_geniuminet_ouch_v5_0.login_rejected_packet.dissect,
  ["S"] = jpx_osederivatives_geniuminet_ouch_v5_0.sequenced_data_packet.dissect,
  ["H"] = jpx_osederivatives_geniuminet_ouch_v5_0.server_heartbeat.dissect,
  ["Z"] = jpx_osederivatives_geniuminet_ouch_v5_0.end_of_session.dissect,
}

-- Dissect: Server Payload
jpx_osederivatives_geniuminet_ouch_v5_0.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = jpx_osederivatives_geniuminet_ouch_v5_0.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: Packet header of a packet sent by the server

jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_header = {}

-- Size: Server Packet Header
jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_header.size =
  jpx_osederivatives_geniuminet_ouch_v5_0.packet_length.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_type.size

-- Display: Server Packet Header
jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = jpx_osederivatives_geniuminet_ouch_v5_0.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.server_packet_header, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

jpx_osederivatives_geniuminet_ouch_v5_0.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
jpx_osederivatives_geniuminet_ouch_v5_0.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
jpx_osederivatives_geniuminet_ouch_v5_0.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = jpx_osederivatives_geniuminet_ouch_v5_0.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
jpx_osederivatives_geniuminet_ouch_v5_0.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(jpx_osederivatives_geniuminet_ouch_v5_0.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_jpx_osederivatives_geniuminet_ouch_v5_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(jpx_osederivatives_geniuminet_ouch_v5_0.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_jpx_osederivatives_geniuminet_ouch_v5_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_header.size then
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

jpx_osederivatives_geniuminet_ouch_v5_0.server_packet = {}

-- Verify required size of Tcp packet
jpx_osederivatives_geniuminet_ouch_v5_0.server_packet.requiredsize = function(buffer)
  return buffer:len() >= jpx_osederivatives_geniuminet_ouch_v5_0.server_packet_header.size
end

-- Dissect Server Packet
jpx_osederivatives_geniuminet_ouch_v5_0.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = jpx_osederivatives_geniuminet_ouch_v5_0.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
  end
  jpx_osederivatives_geniuminet_ouch_v5_0.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  jpx_osederivatives_geniuminet_ouch_v5_0.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_jpx_osederivatives_geniuminet_ouch_v5_0.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = jpx_osederivatives_geniuminet_ouch_v5_0.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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

jpx_osederivatives_geniuminet_ouch_v5_0.logout_request = {}

-- Display: Logout Request
jpx_osederivatives_geniuminet_ouch_v5_0.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
jpx_osederivatives_geniuminet_ouch_v5_0.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

jpx_osederivatives_geniuminet_ouch_v5_0.client_heartbeat = {}

-- Display: Client Heartbeat
jpx_osederivatives_geniuminet_ouch_v5_0.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
jpx_osederivatives_geniuminet_ouch_v5_0.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = jpx_osederivatives_geniuminet_ouch_v5_0.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Mass Cancel: Client-generated request to cancel multiple orders.

jpx_osederivatives_geniuminet_ouch_v5_0.mass_cancel = {}

-- Size: Mass Cancel
jpx_osederivatives_geniuminet_ouch_v5_0.mass_cancel.size =
  jpx_osederivatives_geniuminet_ouch_v5_0.order_token.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.underlying_id.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.scope.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.client_account.size

-- Display: Mass Cancel
jpx_osederivatives_geniuminet_ouch_v5_0.mass_cancel.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel
jpx_osederivatives_geniuminet_ouch_v5_0.mass_cancel.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token: Alpha
  index, order_token = jpx_osederivatives_geniuminet_ouch_v5_0.order_token.dissect(buffer, index, packet, parent)

  -- Underlying Id: Numeric unsigned
  index, underlying_id = jpx_osederivatives_geniuminet_ouch_v5_0.underlying_id.dissect(buffer, index, packet, parent)

  -- Scope: Numeric unsigned
  index, scope = jpx_osederivatives_geniuminet_ouch_v5_0.scope.dissect(buffer, index, packet, parent)

  -- Client Account: Alpha
  index, client_account = jpx_osederivatives_geniuminet_ouch_v5_0.client_account.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel
jpx_osederivatives_geniuminet_ouch_v5_0.mass_cancel.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.mass_cancel, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_ouch_v5_0.mass_cancel.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.mass_cancel.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_ouch_v5_0.mass_cancel.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cancel By Order Id: Client-generated request to cancel an order by system-assigned order ID.

jpx_osederivatives_geniuminet_ouch_v5_0.cancel_by_order_id = {}

-- Size: Cancel By Order Id
jpx_osederivatives_geniuminet_ouch_v5_0.cancel_by_order_id.size =
  jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.side.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.order_id.size

-- Display: Cancel By Order Id
jpx_osederivatives_geniuminet_ouch_v5_0.cancel_by_order_id.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel By Order Id
jpx_osederivatives_geniuminet_ouch_v5_0.cancel_by_order_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Book Id: Numeric signed
  index, order_book_id = jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = jpx_osederivatives_geniuminet_ouch_v5_0.side.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric unsigned
  index, order_id = jpx_osederivatives_geniuminet_ouch_v5_0.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel By Order Id
jpx_osederivatives_geniuminet_ouch_v5_0.cancel_by_order_id.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.cancel_by_order_id, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_ouch_v5_0.cancel_by_order_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.cancel_by_order_id.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_ouch_v5_0.cancel_by_order_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cancel Order: Client-generated cancel order request.

jpx_osederivatives_geniuminet_ouch_v5_0.cancel_order = {}

-- Size: Cancel Order
jpx_osederivatives_geniuminet_ouch_v5_0.cancel_order.size =
  jpx_osederivatives_geniuminet_ouch_v5_0.order_token.size

-- Display: Cancel Order
jpx_osederivatives_geniuminet_ouch_v5_0.cancel_order.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order
jpx_osederivatives_geniuminet_ouch_v5_0.cancel_order.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token: Alpha
  index, order_token = jpx_osederivatives_geniuminet_ouch_v5_0.order_token.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Order
jpx_osederivatives_geniuminet_ouch_v5_0.cancel_order.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.cancel_order, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_ouch_v5_0.cancel_order.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.cancel_order.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_ouch_v5_0.cancel_order.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Replace Order: Client-generated replace order request.

jpx_osederivatives_geniuminet_ouch_v5_0.replace_order = {}

-- Size: Replace Order
jpx_osederivatives_geniuminet_ouch_v5_0.replace_order.size =
  jpx_osederivatives_geniuminet_ouch_v5_0.existing_order_token.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.replacement_order_token.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.quantity.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.price.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.open_close.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.client_account.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.customer_info.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.exchange_info.size

-- Display: Replace Order
jpx_osederivatives_geniuminet_ouch_v5_0.replace_order.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replace Order
jpx_osederivatives_geniuminet_ouch_v5_0.replace_order.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Existing Order Token: Alpha
  index, existing_order_token = jpx_osederivatives_geniuminet_ouch_v5_0.existing_order_token.dissect(buffer, index, packet, parent)

  -- Replacement Order Token: Alpha
  index, replacement_order_token = jpx_osederivatives_geniuminet_ouch_v5_0.replacement_order_token.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric unsigned
  index, quantity = jpx_osederivatives_geniuminet_ouch_v5_0.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = jpx_osederivatives_geniuminet_ouch_v5_0.price.dissect(buffer, index, packet, parent)

  -- Open Close: Numeric unsigned
  index, open_close = jpx_osederivatives_geniuminet_ouch_v5_0.open_close.dissect(buffer, index, packet, parent)

  -- Client Account: Alpha
  index, client_account = jpx_osederivatives_geniuminet_ouch_v5_0.client_account.dissect(buffer, index, packet, parent)

  -- Customer Info: Alpha
  index, customer_info = jpx_osederivatives_geniuminet_ouch_v5_0.customer_info.dissect(buffer, index, packet, parent)

  -- Exchange Info: Alpha
  index, exchange_info = jpx_osederivatives_geniuminet_ouch_v5_0.exchange_info.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replace Order
jpx_osederivatives_geniuminet_ouch_v5_0.replace_order.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.replace_order, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_ouch_v5_0.replace_order.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.replace_order.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_ouch_v5_0.replace_order.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Enter Mm Order: Client-generated enter market maker order request.

jpx_osederivatives_geniuminet_ouch_v5_0.enter_mm_order = {}

-- Size: Enter Mm Order
jpx_osederivatives_geniuminet_ouch_v5_0.enter_mm_order.size =
  jpx_osederivatives_geniuminet_ouch_v5_0.order_token.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.side.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.quantity.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.price.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.client_account.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.exchange_info.size

-- Display: Enter Mm Order
jpx_osederivatives_geniuminet_ouch_v5_0.enter_mm_order.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enter Mm Order
jpx_osederivatives_geniuminet_ouch_v5_0.enter_mm_order.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token: Alpha
  index, order_token = jpx_osederivatives_geniuminet_ouch_v5_0.order_token.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric signed
  index, order_book_id = jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = jpx_osederivatives_geniuminet_ouch_v5_0.side.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric unsigned
  index, quantity = jpx_osederivatives_geniuminet_ouch_v5_0.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = jpx_osederivatives_geniuminet_ouch_v5_0.price.dissect(buffer, index, packet, parent)

  -- Client Account: Alpha
  index, client_account = jpx_osederivatives_geniuminet_ouch_v5_0.client_account.dissect(buffer, index, packet, parent)

  -- Exchange Info: Alpha
  index, exchange_info = jpx_osederivatives_geniuminet_ouch_v5_0.exchange_info.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Enter Mm Order
jpx_osederivatives_geniuminet_ouch_v5_0.enter_mm_order.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.enter_mm_order, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_ouch_v5_0.enter_mm_order.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.enter_mm_order.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_ouch_v5_0.enter_mm_order.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Enter Order: Client-generated enter order request.

jpx_osederivatives_geniuminet_ouch_v5_0.enter_order = {}

-- Size: Enter Order
jpx_osederivatives_geniuminet_ouch_v5_0.enter_order.size =
  jpx_osederivatives_geniuminet_ouch_v5_0.order_token.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.side.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.quantity.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.price.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.time_in_force.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.open_close.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.client_account.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.customer_info.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.exchange_info.size

-- Display: Enter Order
jpx_osederivatives_geniuminet_ouch_v5_0.enter_order.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enter Order
jpx_osederivatives_geniuminet_ouch_v5_0.enter_order.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token: Alpha
  index, order_token = jpx_osederivatives_geniuminet_ouch_v5_0.order_token.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric signed
  index, order_book_id = jpx_osederivatives_geniuminet_ouch_v5_0.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = jpx_osederivatives_geniuminet_ouch_v5_0.side.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric unsigned
  index, quantity = jpx_osederivatives_geniuminet_ouch_v5_0.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = jpx_osederivatives_geniuminet_ouch_v5_0.price.dissect(buffer, index, packet, parent)

  -- Time In Force: Numeric unsigned
  index, time_in_force = jpx_osederivatives_geniuminet_ouch_v5_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Open Close: Numeric unsigned
  index, open_close = jpx_osederivatives_geniuminet_ouch_v5_0.open_close.dissect(buffer, index, packet, parent)

  -- Client Account: Alpha
  index, client_account = jpx_osederivatives_geniuminet_ouch_v5_0.client_account.dissect(buffer, index, packet, parent)

  -- Customer Info: Alpha
  index, customer_info = jpx_osederivatives_geniuminet_ouch_v5_0.customer_info.dissect(buffer, index, packet, parent)

  -- Exchange Info: Alpha
  index, exchange_info = jpx_osederivatives_geniuminet_ouch_v5_0.exchange_info.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Enter Order
jpx_osederivatives_geniuminet_ouch_v5_0.enter_order.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.enter_order, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_ouch_v5_0.enter_order.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.enter_order.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_ouch_v5_0.enter_order.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_message = {}

-- Dispatch: Unsequenced Message
jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_message.dispatch = {
  ["O"] = jpx_osederivatives_geniuminet_ouch_v5_0.enter_order.dissect,
  ["P"] = jpx_osederivatives_geniuminet_ouch_v5_0.enter_mm_order.dissect,
  ["U"] = jpx_osederivatives_geniuminet_ouch_v5_0.replace_order.dissect,
  ["X"] = jpx_osederivatives_geniuminet_ouch_v5_0.cancel_order.dissect,
  ["Y"] = jpx_osederivatives_geniuminet_ouch_v5_0.cancel_by_order_id.dissect,
  ["M"] = jpx_osederivatives_geniuminet_ouch_v5_0.mass_cancel.dissect,
}

-- Dissect: Unsequenced Message
jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_message.dissect = function(buffer, offset, packet, parent, unsequenced_message_type)
  local dissect = jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_message.dispatch[unsequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String Enum with 6 values
  index, unsequenced_message_type = jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Unsequenced Message: Runtime Type with 6 branches
  index = jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_message.dissect(buffer, index, packet, parent, unsequenced_message_type)

  return index
end

-- Dissect: Unsequenced Data Packet
jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

jpx_osederivatives_geniuminet_ouch_v5_0.login_request_packet = {}

-- Size: Login Request Packet
jpx_osederivatives_geniuminet_ouch_v5_0.login_request_packet.size =
  jpx_osederivatives_geniuminet_ouch_v5_0.username.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.password.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.requested_session.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.requested_sequence_number.size

-- Display: Login Request Packet
jpx_osederivatives_geniuminet_ouch_v5_0.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
jpx_osederivatives_geniuminet_ouch_v5_0.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = jpx_osederivatives_geniuminet_ouch_v5_0.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = jpx_osederivatives_geniuminet_ouch_v5_0.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = jpx_osederivatives_geniuminet_ouch_v5_0.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = jpx_osederivatives_geniuminet_ouch_v5_0.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
jpx_osederivatives_geniuminet_ouch_v5_0.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.login_request_packet, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_ouch_v5_0.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_ouch_v5_0.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

jpx_osederivatives_geniuminet_ouch_v5_0.client_payload = {}

-- Dispatch: Client Payload
jpx_osederivatives_geniuminet_ouch_v5_0.client_payload.dispatch = {
  ["+"] = jpx_osederivatives_geniuminet_ouch_v5_0.debug_packet.dissect,
  ["L"] = jpx_osederivatives_geniuminet_ouch_v5_0.login_request_packet.dissect,
  ["U"] = jpx_osederivatives_geniuminet_ouch_v5_0.unsequenced_data_packet.dissect,
  ["R"] = jpx_osederivatives_geniuminet_ouch_v5_0.client_heartbeat.dissect,
  ["O"] = jpx_osederivatives_geniuminet_ouch_v5_0.logout_request.dissect,
}

-- Dissect: Client Payload
jpx_osederivatives_geniuminet_ouch_v5_0.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = jpx_osederivatives_geniuminet_ouch_v5_0.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: Packet header of a packet sent by the client

jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_header = {}

-- Size: Client Packet Header
jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_header.size =
  jpx_osederivatives_geniuminet_ouch_v5_0.packet_length.size + 
  jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_type.size

-- Display: Client Packet Header
jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = jpx_osederivatives_geniuminet_ouch_v5_0.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.client_packet_header, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

jpx_osederivatives_geniuminet_ouch_v5_0.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
jpx_osederivatives_geniuminet_ouch_v5_0.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
jpx_osederivatives_geniuminet_ouch_v5_0.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = jpx_osederivatives_geniuminet_ouch_v5_0.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
jpx_osederivatives_geniuminet_ouch_v5_0.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(jpx_osederivatives_geniuminet_ouch_v5_0.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_jpx_osederivatives_geniuminet_ouch_v5_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = jpx_osederivatives_geniuminet_ouch_v5_0.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(jpx_osederivatives_geniuminet_ouch_v5_0.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_jpx_osederivatives_geniuminet_ouch_v5_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_header.size then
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

jpx_osederivatives_geniuminet_ouch_v5_0.client_packet = {}

-- Verify required size of Tcp packet
jpx_osederivatives_geniuminet_ouch_v5_0.client_packet.requiredsize = function(buffer)
  return buffer:len() >= jpx_osederivatives_geniuminet_ouch_v5_0.client_packet_header.size
end

-- Dissect Client Packet
jpx_osederivatives_geniuminet_ouch_v5_0.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_jpx_osederivatives_geniuminet_ouch_v5_0.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = jpx_osederivatives_geniuminet_ouch_v5_0.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_jpx_osederivatives_geniuminet_ouch_v5_0.init()
  jpx_osederivatives_geniuminet_ouch_v5_0.accepted_sequence_number.current = nil
  jpx_osederivatives_geniuminet_ouch_v5_0.conversation.current = nil
  jpx_osederivatives_geniuminet_ouch_v5_0.conversation.flows = {}
end

-- Connection roles for Jpx OseDerivatives GeniumInet Ouch 5.0: Client is the initiator, Server is the acceptor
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
jpx_osederivatives_geniuminet_ouch_v5_0.role = function(packet, buffer)
  if omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.acceptor_port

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
    if buffer ~= nil and not jpx_osederivatives_geniuminet_ouch_v5_0.client_packet.fingerprint(buffer) and jpx_osederivatives_geniuminet_ouch_v5_0.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_jpx_osederivatives_geniuminet_ouch_v5_0.prefs.swap_sides then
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
jpx_osederivatives_geniuminet_ouch_v5_0.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Jpx OseDerivatives GeniumInet Ouch 5.0
function omi_jpx_osederivatives_geniuminet_ouch_v5_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_jpx_osederivatives_geniuminet_ouch_v5_0.name

  local role = jpx_osederivatives_geniuminet_ouch_v5_0.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0, buffer(), omi_jpx_osederivatives_geniuminet_ouch_v5_0.description, "("..buffer:len().." Bytes)")
    return jpx_osederivatives_geniuminet_ouch_v5_0.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_jpx_osederivatives_geniuminet_ouch_v5_0, buffer(), omi_jpx_osederivatives_geniuminet_ouch_v5_0.description, "("..buffer:len().." Bytes)")
  return jpx_osederivatives_geniuminet_ouch_v5_0.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
jpx_osederivatives_geniuminet_ouch_v5_0.client_packet.fingerprint = function(buffer)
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
jpx_osederivatives_geniuminet_ouch_v5_0.server_packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for Jpx OseDerivatives GeniumInet Ouch 5.0 (Tcp)
local function omi_jpx_osederivatives_geniuminet_ouch_v5_0_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not jpx_osederivatives_geniuminet_ouch_v5_0.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not jpx_osederivatives_geniuminet_ouch_v5_0.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_jpx_osederivatives_geniuminet_ouch_v5_0
  omi_jpx_osederivatives_geniuminet_ouch_v5_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Jpx OseDerivatives GeniumInet Ouch 5.0 (Tcp)
local function omi_jpx_osederivatives_geniuminet_ouch_v5_0_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not jpx_osederivatives_geniuminet_ouch_v5_0.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not jpx_osederivatives_geniuminet_ouch_v5_0.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_jpx_osederivatives_geniuminet_ouch_v5_0
  omi_jpx_osederivatives_geniuminet_ouch_v5_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Jpx OseDerivatives GeniumInet Ouch 5.0 (Tcp): apply the heuristic of the sender's connection role
local function omi_jpx_osederivatives_geniuminet_ouch_v5_0_tcp_heuristic(buffer, packet, parent)
  local role = jpx_osederivatives_geniuminet_ouch_v5_0.role(packet)
  local initiator = omi_jpx_osederivatives_geniuminet_ouch_v5_0_tcp_initiator_heuristic
  local acceptor = omi_jpx_osederivatives_geniuminet_ouch_v5_0_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  jpx_osederivatives_geniuminet_ouch_v5_0.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  jpx_osederivatives_geniuminet_ouch_v5_0.swap(packet)

  return false
end

-- Register Heuristics for Jpx OseDerivatives GeniumInet Ouch 5.0
omi_jpx_osederivatives_geniuminet_ouch_v5_0:register_heuristic("tcp", omi_jpx_osederivatives_geniuminet_ouch_v5_0_tcp_heuristic)

-- Register Jpx OseDerivatives GeniumInet Ouch 5.0 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_jpx_osederivatives_geniuminet_ouch_v5_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Japan Exchange Group
--   Version: 5.0
--   Date: Wednesday, September 16, 2020
--   Specification: OUCH_ProtSpec_OSE_va2656.pdf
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
