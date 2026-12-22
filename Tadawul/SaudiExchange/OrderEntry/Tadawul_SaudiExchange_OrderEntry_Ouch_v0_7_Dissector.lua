-----------------------------------------------------------------------
-- Tadawul SaudiExchange OrderEntry Ouch v0.7 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Saudi Exchange
--   Version: 0.7
--   Publication: Friday, March 6, 2026
--   Model: Tadawul.SaudiExchange.OrderEntry.Ouch.v0.7
--   Specification: Tadawul - X-stream OUCH Specification v0-7.pdf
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

-- Tadawul SaudiExchange OrderEntry Ouch 0.7 Protocol
local omi_tadawul_saudiexchange_orderentry_ouch_v0_7 = Proto("Omi.Tadawul.SaudiExchange.OrderEntry.Ouch.v0.7", "Tadawul SaudiExchange OrderEntry Ouch 0.7")

-- Protocol table
local tadawul_saudiexchange_orderentry_ouch_v0_7 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Tadawul SaudiExchange OrderEntry Ouch 0.7 Fields
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "tadawul.saudiexchange.orderentry.ouch.v0.7.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.accepted_session = ProtoField.new("Accepted Session", "tadawul.saudiexchange.orderentry.ouch.v0.7.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.account = ProtoField.new("Account", "tadawul.saudiexchange.orderentry.ouch.v0.7.account", ftypes.STRING, nil, nil, nil, "Investor account for the order")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.cancelled_reason = ProtoField.new("Cancelled Reason", "tadawul.saudiexchange.orderentry.ouch.v0.7.cancelledreason", ftypes.STRING, nil, nil, nil, "Reason the order was cancelled. See enum for Cancel Order, unsolicited and Replace Order response codes")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.client_id = ProtoField.new("Client Id", "tadawul.saudiexchange.orderentry.ouch.v0.7.clientid", ftypes.UINT32, nil, nil, nil, "Client all-purpose identifier for this order. Not validated by the exchange and simply returned to the client via the Accepted Order [A] sequenced message")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.client_packet_type = ProtoField.new("Packet Type", "tadawul.saudiexchange.orderentry.ouch.v0.7.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.csd_account = ProtoField.new("Csd Account", "tadawul.saudiexchange.orderentry.ouch.v0.7.csdaccount", ftypes.STRING, nil, nil, nil, "Assigned by the Participant. Forwarded to clearing and settlement venues. First 3 characters must be alphanumeric; remaining 8 must be numeric")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.debug_text = ProtoField.new("Debug Text", "tadawul.saudiexchange.orderentry.ouch.v0.7.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.event_code = ProtoField.new("Event Code", "tadawul.saudiexchange.orderentry.ouch.v0.7.eventcode", ftypes.STRING, nil, nil, nil, "S = Start of system hours, E = End of system hours")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.executed_price = ProtoField.new("Executed Price", "tadawul.saudiexchange.orderentry.ouch.v0.7.executedprice", ftypes.DOUBLE, nil, nil, nil, "The executed price at the Executed Quantity")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.executed_quantity = ProtoField.new("Executed Quantity", "tadawul.saudiexchange.orderentry.ouch.v0.7.executedquantity", ftypes.UINT64, nil, nil, nil, "Incremental quantity executed, i.e. the quantity for this execution only")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.existing_order_token = ProtoField.new("Existing Order Token", "tadawul.saudiexchange.orderentry.ouch.v0.7.existingordertoken", ftypes.UINT32, nil, nil, nil, "The token to match exactly with the original Enter Order or Replace Order message")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.liquidity_flag = ProtoField.new("Liquidity Flag", "tadawul.saudiexchange.orderentry.ouch.v0.7.liquidityflag", ftypes.STRING, nil, nil, nil, "Added if the order was the passive (resting) order in the execution. Removed if the order was the aggressor (incoming) order. Uncross for all auction executions")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.match_number = ProtoField.new("Match Number", "tadawul.saudiexchange.orderentry.ouch.v0.7.matchnumber", ftypes.UINT64, nil, nil, nil, "The unique trade identifier generated by the trading system. Same for buy/sell sides. Format is YYYYMMDDnnnnnnnnnn")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.minimum_quantity = ProtoField.new("Minimum Quantity", "tadawul.saudiexchange.orderentry.ouch.v0.7.minimumquantity", ftypes.UINT64, nil, nil, nil, "If Time-in-force is 0, specifies the minimum acceptable quantity to execute. Non-0 values are only supported for immediate orders")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.order_reference_number = ProtoField.new("Order Reference Number", "tadawul.saudiexchange.orderentry.ouch.v0.7.orderreferencenumber", ftypes.UINT64, nil, nil, nil, "The unique order reference number generated by the trading system. Format is YYYYMMDDnnnnnnnnnn")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.order_state = ProtoField.new("Order State", "tadawul.saudiexchange.orderentry.ouch.v0.7.orderstate", ftypes.STRING, nil, nil, nil, "Live or Dead. Order Accepted message is sent with value Dead for an IOC order which is accepted but then fails to execute. No further Cancelled message will be received for such an order")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.order_token = ProtoField.new("Order Token", "tadawul.saudiexchange.orderentry.ouch.v0.7.ordertoken", ftypes.UINT32, nil, nil, nil, "Token must be unique for each OUCH user per trading cycle")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.order_verb = ProtoField.new("Order Verb", "tadawul.saudiexchange.orderentry.ouch.v0.7.orderverb", ftypes.STRING, nil, nil, nil, "B = Buy, S = Sell, T = Short Sell")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.orderbook = ProtoField.new("Orderbook", "tadawul.saudiexchange.orderentry.ouch.v0.7.orderbook", ftypes.UINT32, nil, nil, nil, "Unique orderbook identifier")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.packet_length = ProtoField.new("Packet Length", "tadawul.saudiexchange.orderentry.ouch.v0.7.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.password = ProtoField.new("Password", "tadawul.saudiexchange.orderentry.ouch.v0.7.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.previous_order_token = ProtoField.new("Previous Order Token", "tadawul.saudiexchange.orderentry.ouch.v0.7.previousordertoken", ftypes.UINT32, nil, nil, nil, "The Order Token of the order that was replaced")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.price = ProtoField.new("Price", "tadawul.saudiexchange.orderentry.ouch.v0.7.price", ftypes.DOUBLE, nil, nil, nil, "The price of this order. 2147483647 represents a `market` order")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.quantity = ProtoField.new("Quantity", "tadawul.saudiexchange.orderentry.ouch.v0.7.quantity", ftypes.UINT64, nil, nil, nil, "Total number of shares. Maximum value 9223372036854775807")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "tadawul.saudiexchange.orderentry.ouch.v0.7.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.rejected_reason = ProtoField.new("Rejected Reason", "tadawul.saudiexchange.orderentry.ouch.v0.7.rejectedreason", ftypes.STRING, nil, nil, nil, "The reason the order was rejected. Refer to reason codes enum")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.replacement_order_token = ProtoField.new("Replacement Order Token", "tadawul.saudiexchange.orderentry.ouch.v0.7.replacementordertoken", ftypes.UINT32, nil, nil, nil, "Token must be unique for each OUCH user per trading cycle")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "tadawul.saudiexchange.orderentry.ouch.v0.7.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.requested_session = ProtoField.new("Requested Session", "tadawul.saudiexchange.orderentry.ouch.v0.7.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.self_match_prevention_key = ProtoField.new("Self Match Prevention Key", "tadawul.saudiexchange.orderentry.ouch.v0.7.selfmatchpreventionkey", ftypes.UINT64, nil, nil, nil, "The self-match prevention key of the order (0 .. 4294967295). Echoed back via the Accepted Order [A] sequenced message. If 0 is specified, it will be treated as no SMP key specified in the order. Default value 0 indicates SMP ID is not provided in the request")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "tadawul.saudiexchange.orderentry.ouch.v0.7.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.server_packet_type = ProtoField.new("Packet Type", "tadawul.saudiexchange.orderentry.ouch.v0.7.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.time_in_force = ProtoField.new("Time In Force", "tadawul.saudiexchange.orderentry.ouch.v0.7.timeinforce", ftypes.UINT32, nil, nil, nil, "0 = immediate, 99997 = at the opening (session order), 99998 = market hours (i.e. day). Any other values are not supported and the order will be rejected")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.timestamp = ProtoField.new("Timestamp", "tadawul.saudiexchange.orderentry.ouch.v0.7.timestamp", ftypes.UINT64, nil, nil, nil, "Timestamp reflected as number of nanoseconds past midnight")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "tadawul.saudiexchange.orderentry.ouch.v0.7.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.username = ProtoField.new("Username", "tadawul.saudiexchange.orderentry.ouch.v0.7.username", ftypes.STRING, nil, nil, nil, "Session username")

-- Tadawul SaudiExchange OrderEntry Ouch 0.7 Framing
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.client_packet = ProtoField.new("Packet", "tadawul.saudiexchange.orderentry.ouch.v0.7.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.client_packet_header = ProtoField.new("Packet Header", "tadawul.saudiexchange.orderentry.ouch.v0.7.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "tadawul.saudiexchange.orderentry.ouch.v0.7.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.server_packet = ProtoField.new("Packet", "tadawul.saudiexchange.orderentry.ouch.v0.7.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.server_packet_header = ProtoField.new("Packet Header", "tadawul.saudiexchange.orderentry.ouch.v0.7.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "tadawul.saudiexchange.orderentry.ouch.v0.7.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Tadawul SaudiExchange OrderEntry 0.7 Application Messages
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.accepted_message = ProtoField.new("Accepted Message", "tadawul.saudiexchange.orderentry.ouch.v0.7.acceptedmessage", ftypes.STRING, nil, nil, nil, "Acknowledges the receipt and acceptance of a valid Enter Order Message. A successfully entered order will result in an OUCH Accepted Message being sent by the exchange. For an IOC order that expires immediately without trading, the Accepted message has the state Dead")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.cancel_order_message = ProtoField.new("Cancel Order Message", "tadawul.saudiexchange.orderentry.ouch.v0.7.cancelordermessage", ftypes.STRING, nil, nil, nil, "Client-generated cancel order request")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.cancelled_message = ProtoField.new("Cancelled Message", "tadawul.saudiexchange.orderentry.ouch.v0.7.cancelledmessage", ftypes.STRING, nil, nil, nil, "Sent by the exchange when an order is cancelled or reduced. May be sent in response to a Cancel Order or Replace Order request, or unsolicited")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.enter_order_message = ProtoField.new("Enter Order Message", "tadawul.saudiexchange.orderentry.ouch.v0.7.enterordermessage", ftypes.STRING, nil, nil, nil, "Client-generated enter order request")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.executed_order_message = ProtoField.new("Executed Order Message", "tadawul.saudiexchange.orderentry.ouch.v0.7.executedordermessage", ftypes.STRING, nil, nil, nil, "Sent by the exchange when a portion of an order is executed")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.rejected_order_message = ProtoField.new("Rejected Order Message", "tadawul.saudiexchange.orderentry.ouch.v0.7.rejectedordermessage", ftypes.STRING, nil, nil, nil, "Sent by the exchange when an Enter Order or Replace Order request is rejected")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.replace_order_message = ProtoField.new("Replace Order Message", "tadawul.saudiexchange.orderentry.ouch.v0.7.replaceordermessage", ftypes.STRING, nil, nil, nil, "Client-generated replace order request. New Price and Quantity for the order must be specified in the message (these are the only values that can be amended)")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.replaced_message = ProtoField.new("Replaced Message", "tadawul.saudiexchange.orderentry.ouch.v0.7.replacedmessage", ftypes.STRING, nil, nil, nil, "A successfully replaced order will result in an OUCH Replaced Message being sent by the exchange. For an order replaced with a new quantity equal to the total executed quantity, the replace is accepted and the Replaced message has the state Dead")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.system_event_message = ProtoField.new("System Event Message", "tadawul.saudiexchange.orderentry.ouch.v0.7.systemeventmessage", ftypes.STRING, nil, nil, nil, "Indicates the start and end of OUCH operation. Market events (e.g. pre-open, open) are sent via the ITCH protocol")

-- Tadawul SaudiExchange OrderEntry 0.7 Session Messages
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "tadawul.saudiexchange.orderentry.ouch.v0.7.clientheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.debug_packet = ProtoField.new("Debug Packet", "tadawul.saudiexchange.orderentry.ouch.v0.7.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.end_of_session = ProtoField.new("End Of Session", "tadawul.saudiexchange.orderentry.ouch.v0.7.endofsession", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "tadawul.saudiexchange.orderentry.ouch.v0.7.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "tadawul.saudiexchange.orderentry.ouch.v0.7.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.login_request_packet = ProtoField.new("Login Request Packet", "tadawul.saudiexchange.orderentry.ouch.v0.7.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.logout_request = ProtoField.new("Logout Request", "tadawul.saudiexchange.orderentry.ouch.v0.7.logoutrequest", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "tadawul.saudiexchange.orderentry.ouch.v0.7.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "tadawul.saudiexchange.orderentry.ouch.v0.7.serverheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "tadawul.saudiexchange.orderentry.ouch.v0.7.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Tadawul SaudiExchange OrderEntry Ouch 0.7 Generated Fields
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "tadawul.saudiexchange.orderentry.ouch.v0.7.sequenceddatapacketsequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_tadawul_saudiexchange_orderentry_ouch_v0_7.experts.not_a_number = ProtoExpert.new("tadawul.saudiexchange.orderentry.ouch.v0.7.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.experts.undecoded = ProtoExpert.new("tadawul.saudiexchange.orderentry.ouch.v0.7.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.experts.trailing_bytes = ProtoExpert.new("tadawul.saudiexchange.orderentry.ouch.v0.7.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.experts.packet_length_too_small = ProtoExpert.new("tadawul.saudiexchange.orderentry.ouch.v0.7.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Tadawul SaudiExchange OrderEntry Ouch 0.7 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 },
  { 5, "DateTime Asia/Riyadh", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp_format = 3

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

-- Tadawul SaudiExchange OrderEntry Ouch 0.7 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.sequences = true

-- Register Tadawul SaudiExchange OrderEntry Ouch 0.7 Show Options
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.show_application_messages then
    show.application_messages = omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.show_application_messages
  end
  if show.headers ~= omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.show_headers then
    show.headers = omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.show_headers
  end
  if show.session_messages ~= omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.show_session_messages then
    show.session_messages = omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.show_session_messages
  end
  if show.structs ~= omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.show_structs then
    show.structs = omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.show_structs
  end
  if show.sequences ~= omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.show_sequences then
    show.sequences = omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.show_sequences
  end
  if tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp_format ~= omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.timestamp_format then
    tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp_format = omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.timestamp_format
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
tadawul_saudiexchange_orderentry_ouch_v0_7.conversation = {}
tadawul_saudiexchange_orderentry_ouch_v0_7.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
tadawul_saudiexchange_orderentry_ouch_v0_7.stream_frame = nil
tadawul_saudiexchange_orderentry_ouch_v0_7.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
tadawul_saudiexchange_orderentry_ouch_v0_7.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end

-- Get/create our protocol's data record for the current packet's flow
tadawul_saudiexchange_orderentry_ouch_v0_7.conversation.data = function(packet)
  local key = tadawul_saudiexchange_orderentry_ouch_v0_7.conversation.key(packet)
  local data = tadawul_saudiexchange_orderentry_ouch_v0_7.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    tadawul_saudiexchange_orderentry_ouch_v0_7.conversation.flows[key] = data
  end
  return data
end

-- Handle to the current packet's conversation data
tadawul_saudiexchange_orderentry_ouch_v0_7.conversation.current = nil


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
-- Tadawul SaudiExchange OrderEntry Ouch 0.7 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_tadawul_saudiexchange_orderentry_ouch_v0_7.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_session = {}

-- Size: Accepted Session
tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_session.size = 10

-- Display: Accepted Session
tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.accepted_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Account: Investor account for the order

tadawul_saudiexchange_orderentry_ouch_v0_7.account = {}

-- Size: Account
tadawul_saudiexchange_orderentry_ouch_v0_7.account.size = 12

-- Display: Account
tadawul_saudiexchange_orderentry_ouch_v0_7.account.display = function(value)
  return "Account: "..value
end

-- Dissect: Account
tadawul_saudiexchange_orderentry_ouch_v0_7.account.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.account.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancelled Reason: Reason the order was cancelled. See enum for Cancel Order, unsolicited and
-- Replace Order response codes

tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_reason = {}

-- Size: Cancelled Reason
tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_reason.size = 1

-- Parse: Cancelled Reason
tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_reason.parse = TvbRange.string

-- Display: Cancelled Reason
tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_reason.labels = {
  ["U"] = "Cancelled Reason: User Requested (U)",
  ["L"] = "Cancelled Reason: User Logged Off (L)",
  ["S"] = "Cancelled Reason: Supervisory Cancel By Market Control (S)",
  ["I"] = "Cancelled Reason: Immediate Order Expired (I)",
  ["T"] = "Cancelled Reason: Timeout Order Expired (T)",
  ["R"] = "Cancelled Reason: Order Not Allowed At This Time (R)",
  ["H"] = "Cancelled Reason: Orderbook Is Not Tradeable (H)",
  ["X"] = "Cancelled Reason: Invalid Price (X)",
  ["Z"] = "Cancelled Reason: Invalid Quantity (Z)",
  ["F"] = "Cancelled Reason: Flow Control (F)",
  ["n"] = "Cancelled Reason: No Change In Order (n)",
  ["C"] = "Cancelled Reason: Self Match Prevention (C)",
  ["W"] = "Cancelled Reason: Unknown Contact Support (W)",
}

tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_reason.display = function(value)
  return tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_reason.labels[value] or "Cancelled Reason: Unknown("..value..")"
end

-- Dissect: Cancelled Reason
tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_reason.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_reason.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_reason.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.cancelled_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Id: Client all-purpose identifier for this order. Not validated by the exchange and simply
-- returned to the client via the Accepted Order [A] sequenced message

tadawul_saudiexchange_orderentry_ouch_v0_7.client_id = {}

-- Size: Client Id
tadawul_saudiexchange_orderentry_ouch_v0_7.client_id.size = 4

-- Parse: Client Id
tadawul_saudiexchange_orderentry_ouch_v0_7.client_id.parse = TvbRange.uint

-- Display: Client Id
tadawul_saudiexchange_orderentry_ouch_v0_7.client_id.display = function(value)
  return "Client Id: "..value
end

-- Dissect: Client Id
tadawul_saudiexchange_orderentry_ouch_v0_7.client_id.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.client_id.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.client_id.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.client_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.client_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Packet Type: Code identifying this packet type sent by the client

tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_type = {}

-- Size: Client Packet Type
tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_type.size = 1

-- Parse: Client Packet Type
tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_type.display = function(value)
  return tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_type.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_type.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Csd Account: Assigned by the Participant. Forwarded to clearing and settlement venues. First 3
-- characters must be alphanumeric; remaining 8 must be numeric

tadawul_saudiexchange_orderentry_ouch_v0_7.csd_account = {}

-- Size: Csd Account
tadawul_saudiexchange_orderentry_ouch_v0_7.csd_account.size = 11

-- Display: Csd Account
tadawul_saudiexchange_orderentry_ouch_v0_7.csd_account.display = function(value)
  return "Csd Account: "..value
end

-- Dissect: Csd Account
tadawul_saudiexchange_orderentry_ouch_v0_7.csd_account.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.csd_account.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.csd_account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.csd_account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Debug Text: Free form human readable text

tadawul_saudiexchange_orderentry_ouch_v0_7.debug_text = {}

-- Display: Debug Text
tadawul_saudiexchange_orderentry_ouch_v0_7.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
tadawul_saudiexchange_orderentry_ouch_v0_7.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.debug_text, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Event Code: S = Start of system hours, E = End of system hours

tadawul_saudiexchange_orderentry_ouch_v0_7.event_code = {}

-- Size: Event Code
tadawul_saudiexchange_orderentry_ouch_v0_7.event_code.size = 1

-- Parse: Event Code
tadawul_saudiexchange_orderentry_ouch_v0_7.event_code.parse = TvbRange.string

-- Display: Event Code
tadawul_saudiexchange_orderentry_ouch_v0_7.event_code.labels = {
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["E"] = "Event Code: End Of System Hours (E)",
}

tadawul_saudiexchange_orderentry_ouch_v0_7.event_code.display = function(value)
  return tadawul_saudiexchange_orderentry_ouch_v0_7.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
tadawul_saudiexchange_orderentry_ouch_v0_7.event_code.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.event_code.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.event_code.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.event_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Executed Price: The executed price at the Executed Quantity

tadawul_saudiexchange_orderentry_ouch_v0_7.executed_price = {}

-- Size: Executed Price
tadawul_saudiexchange_orderentry_ouch_v0_7.executed_price.size = 4

-- Parse: Executed Price
tadawul_saudiexchange_orderentry_ouch_v0_7.executed_price.parse = TvbRange.uint

-- Display: Executed Price
tadawul_saudiexchange_orderentry_ouch_v0_7.executed_price.display = function(value)
  return "Executed Price: "..value
end

-- Translate: Executed Price
tadawul_saudiexchange_orderentry_ouch_v0_7.executed_price.translate = function(raw)
  return raw/100
end

-- Dissect: Executed Price
tadawul_saudiexchange_orderentry_ouch_v0_7.executed_price.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.executed_price.size
  local range = buffer(offset, length)
  local raw = tadawul_saudiexchange_orderentry_ouch_v0_7.executed_price.parse(range)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.executed_price.translate(raw)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.executed_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.executed_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Executed Quantity: Incremental quantity executed, i.e. the quantity for this execution only

tadawul_saudiexchange_orderentry_ouch_v0_7.executed_quantity = {}

-- Size: Executed Quantity
tadawul_saudiexchange_orderentry_ouch_v0_7.executed_quantity.size = 8

-- Parse: Executed Quantity
tadawul_saudiexchange_orderentry_ouch_v0_7.executed_quantity.parse = TvbRange.uint64

-- Display: Executed Quantity
tadawul_saudiexchange_orderentry_ouch_v0_7.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
tadawul_saudiexchange_orderentry_ouch_v0_7.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.executed_quantity.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.executed_quantity.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Existing Order Token: The token to match exactly with the original Enter Order or Replace Order
-- message

tadawul_saudiexchange_orderentry_ouch_v0_7.existing_order_token = {}

-- Size: Existing Order Token
tadawul_saudiexchange_orderentry_ouch_v0_7.existing_order_token.size = 4

-- Parse: Existing Order Token
tadawul_saudiexchange_orderentry_ouch_v0_7.existing_order_token.parse = TvbRange.uint

-- Display: Existing Order Token
tadawul_saudiexchange_orderentry_ouch_v0_7.existing_order_token.display = function(value)
  return "Existing Order Token: "..value
end

-- Dissect: Existing Order Token
tadawul_saudiexchange_orderentry_ouch_v0_7.existing_order_token.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.existing_order_token.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.existing_order_token.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.existing_order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.existing_order_token, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidity Flag: Added if the order was the passive (resting) order in the execution. Removed if
-- the order was the aggressor (incoming) order. Uncross for all auction executions

tadawul_saudiexchange_orderentry_ouch_v0_7.liquidity_flag = {}

-- Size: Liquidity Flag
tadawul_saudiexchange_orderentry_ouch_v0_7.liquidity_flag.size = 1

-- Parse: Liquidity Flag
tadawul_saudiexchange_orderentry_ouch_v0_7.liquidity_flag.parse = TvbRange.string

-- Display: Liquidity Flag
tadawul_saudiexchange_orderentry_ouch_v0_7.liquidity_flag.labels = {
  ["A"] = "Liquidity Flag: Added Passive Resting Order In The Execution (A)",
  ["R"] = "Liquidity Flag: Removed Aggressor Incoming Order In The Execution (R)",
  ["U"] = "Liquidity Flag: Uncross For All Auction Executions (U)",
}

tadawul_saudiexchange_orderentry_ouch_v0_7.liquidity_flag.display = function(value)
  return tadawul_saudiexchange_orderentry_ouch_v0_7.liquidity_flag.labels[value] or "Liquidity Flag: Unknown("..value..")"
end

-- Dissect: Liquidity Flag
tadawul_saudiexchange_orderentry_ouch_v0_7.liquidity_flag.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.liquidity_flag.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.liquidity_flag.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.liquidity_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.liquidity_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Match Number: The unique trade identifier generated by the trading system. Same for buy/sell
-- sides. Format is YYYYMMDDnnnnnnnnnn

tadawul_saudiexchange_orderentry_ouch_v0_7.match_number = {}

-- Size: Match Number
tadawul_saudiexchange_orderentry_ouch_v0_7.match_number.size = 8

-- Parse: Match Number
tadawul_saudiexchange_orderentry_ouch_v0_7.match_number.parse = TvbRange.uint64

-- Display: Match Number
tadawul_saudiexchange_orderentry_ouch_v0_7.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
tadawul_saudiexchange_orderentry_ouch_v0_7.match_number.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.match_number.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.match_number.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.match_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Minimum Quantity: If Time-in-force is 0, specifies the minimum acceptable quantity to execute.
-- Non-0 values are only supported for immediate orders

tadawul_saudiexchange_orderentry_ouch_v0_7.minimum_quantity = {}

-- Size: Minimum Quantity
tadawul_saudiexchange_orderentry_ouch_v0_7.minimum_quantity.size = 8

-- Parse: Minimum Quantity
tadawul_saudiexchange_orderentry_ouch_v0_7.minimum_quantity.parse = TvbRange.uint64

-- Display: Minimum Quantity
tadawul_saudiexchange_orderentry_ouch_v0_7.minimum_quantity.display = function(value)
  return "Minimum Quantity: "..value
end

-- Dissect: Minimum Quantity
tadawul_saudiexchange_orderentry_ouch_v0_7.minimum_quantity.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.minimum_quantity.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.minimum_quantity.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.minimum_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.minimum_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Reference Number: The unique order reference number generated by the trading system. Format
-- is YYYYMMDDnnnnnnnnnn

tadawul_saudiexchange_orderentry_ouch_v0_7.order_reference_number = {}

-- Size: Order Reference Number
tadawul_saudiexchange_orderentry_ouch_v0_7.order_reference_number.size = 8

-- Parse: Order Reference Number
tadawul_saudiexchange_orderentry_ouch_v0_7.order_reference_number.parse = TvbRange.uint64

-- Display: Order Reference Number
tadawul_saudiexchange_orderentry_ouch_v0_7.order_reference_number.display = function(value)
  return "Order Reference Number: "..value
end

-- Dissect: Order Reference Number
tadawul_saudiexchange_orderentry_ouch_v0_7.order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.order_reference_number.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.order_reference_number.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.order_reference_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order State: Live or Dead. Order Accepted message is sent with value Dead for an IOC order which
-- is accepted but then fails to execute. No further Cancelled message will be received for such an
-- order

tadawul_saudiexchange_orderentry_ouch_v0_7.order_state = {}

-- Size: Order State
tadawul_saudiexchange_orderentry_ouch_v0_7.order_state.size = 1

-- Parse: Order State
tadawul_saudiexchange_orderentry_ouch_v0_7.order_state.parse = TvbRange.string

-- Display: Order State
tadawul_saudiexchange_orderentry_ouch_v0_7.order_state.labels = {
  ["L"] = "Order State: Live (L)",
  ["D"] = "Order State: Dead (D)",
}

tadawul_saudiexchange_orderentry_ouch_v0_7.order_state.display = function(value)
  return tadawul_saudiexchange_orderentry_ouch_v0_7.order_state.labels[value] or "Order State: Unknown("..value..")"
end

-- Dissect: Order State
tadawul_saudiexchange_orderentry_ouch_v0_7.order_state.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.order_state.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.order_state.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.order_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.order_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Token: Token must be unique for each OUCH user per trading cycle

tadawul_saudiexchange_orderentry_ouch_v0_7.order_token = {}

-- Size: Order Token
tadawul_saudiexchange_orderentry_ouch_v0_7.order_token.size = 4

-- Parse: Order Token
tadawul_saudiexchange_orderentry_ouch_v0_7.order_token.parse = TvbRange.uint

-- Display: Order Token
tadawul_saudiexchange_orderentry_ouch_v0_7.order_token.display = function(value)
  return "Order Token: "..value
end

-- Dissect: Order Token
tadawul_saudiexchange_orderentry_ouch_v0_7.order_token.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.order_token.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.order_token.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.order_token, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Verb: B = Buy, S = Sell, T = Short Sell

tadawul_saudiexchange_orderentry_ouch_v0_7.order_verb = {}

-- Size: Order Verb
tadawul_saudiexchange_orderentry_ouch_v0_7.order_verb.size = 1

-- Parse: Order Verb
tadawul_saudiexchange_orderentry_ouch_v0_7.order_verb.parse = TvbRange.string

-- Display: Order Verb
tadawul_saudiexchange_orderentry_ouch_v0_7.order_verb.labels = {
  ["B"] = "Order Verb: Buy (B)",
  ["S"] = "Order Verb: Sell (S)",
  ["T"] = "Order Verb: Short Sell (T)",
}

tadawul_saudiexchange_orderentry_ouch_v0_7.order_verb.display = function(value)
  return tadawul_saudiexchange_orderentry_ouch_v0_7.order_verb.labels[value] or "Order Verb: Unknown("..value..")"
end

-- Dissect: Order Verb
tadawul_saudiexchange_orderentry_ouch_v0_7.order_verb.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.order_verb.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.order_verb.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.order_verb.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.order_verb, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orderbook: Unique orderbook identifier

tadawul_saudiexchange_orderentry_ouch_v0_7.orderbook = {}

-- Size: Orderbook
tadawul_saudiexchange_orderentry_ouch_v0_7.orderbook.size = 4

-- Parse: Orderbook
tadawul_saudiexchange_orderentry_ouch_v0_7.orderbook.parse = TvbRange.uint

-- Display: Orderbook
tadawul_saudiexchange_orderentry_ouch_v0_7.orderbook.display = function(value)
  return "Orderbook: "..value
end

-- Dissect: Orderbook
tadawul_saudiexchange_orderentry_ouch_v0_7.orderbook.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.orderbook.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.orderbook.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.orderbook.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.orderbook, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Length: Length of data message not including this field

tadawul_saudiexchange_orderentry_ouch_v0_7.packet_length = {}

-- Size: Packet Length
tadawul_saudiexchange_orderentry_ouch_v0_7.packet_length.size = 2

-- Parse: Packet Length
tadawul_saudiexchange_orderentry_ouch_v0_7.packet_length.parse = TvbRange.uint

-- Display: Packet Length
tadawul_saudiexchange_orderentry_ouch_v0_7.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
tadawul_saudiexchange_orderentry_ouch_v0_7.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.packet_length.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.packet_length.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.packet_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Password: Login password

tadawul_saudiexchange_orderentry_ouch_v0_7.password = {}

-- Size: Password
tadawul_saudiexchange_orderentry_ouch_v0_7.password.size = 10

-- Display: Password
tadawul_saudiexchange_orderentry_ouch_v0_7.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
tadawul_saudiexchange_orderentry_ouch_v0_7.password.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.password, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Previous Order Token: The Order Token of the order that was replaced

tadawul_saudiexchange_orderentry_ouch_v0_7.previous_order_token = {}

-- Size: Previous Order Token
tadawul_saudiexchange_orderentry_ouch_v0_7.previous_order_token.size = 4

-- Parse: Previous Order Token
tadawul_saudiexchange_orderentry_ouch_v0_7.previous_order_token.parse = TvbRange.uint

-- Display: Previous Order Token
tadawul_saudiexchange_orderentry_ouch_v0_7.previous_order_token.display = function(value)
  return "Previous Order Token: "..value
end

-- Dissect: Previous Order Token
tadawul_saudiexchange_orderentry_ouch_v0_7.previous_order_token.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.previous_order_token.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.previous_order_token.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.previous_order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.previous_order_token, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: The price of this order. 2147483647 represents a `market` order

tadawul_saudiexchange_orderentry_ouch_v0_7.price = {}

-- Size: Price
tadawul_saudiexchange_orderentry_ouch_v0_7.price.size = 4

-- Parse: Price
tadawul_saudiexchange_orderentry_ouch_v0_7.price.parse = TvbRange.uint

-- Display: Price
tadawul_saudiexchange_orderentry_ouch_v0_7.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
tadawul_saudiexchange_orderentry_ouch_v0_7.price.translate = function(raw)
  return raw/100
end

-- Dissect: Price
tadawul_saudiexchange_orderentry_ouch_v0_7.price.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.price.size
  local range = buffer(offset, length)
  local raw = tadawul_saudiexchange_orderentry_ouch_v0_7.price.parse(range)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.price.translate(raw)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity: Total number of shares. Maximum value 9223372036854775807

tadawul_saudiexchange_orderentry_ouch_v0_7.quantity = {}

-- Size: Quantity
tadawul_saudiexchange_orderentry_ouch_v0_7.quantity.size = 8

-- Parse: Quantity
tadawul_saudiexchange_orderentry_ouch_v0_7.quantity.parse = TvbRange.uint64

-- Display: Quantity
tadawul_saudiexchange_orderentry_ouch_v0_7.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
tadawul_saudiexchange_orderentry_ouch_v0_7.quantity.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.quantity.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.quantity.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reject Reason Code: Login Reject Codes

tadawul_saudiexchange_orderentry_ouch_v0_7.reject_reason_code = {}

-- Size: Reject Reason Code
tadawul_saudiexchange_orderentry_ouch_v0_7.reject_reason_code.size = 1

-- Parse: Reject Reason Code
tadawul_saudiexchange_orderentry_ouch_v0_7.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
tadawul_saudiexchange_orderentry_ouch_v0_7.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

tadawul_saudiexchange_orderentry_ouch_v0_7.reject_reason_code.display = function(value)
  return tadawul_saudiexchange_orderentry_ouch_v0_7.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
tadawul_saudiexchange_orderentry_ouch_v0_7.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.reject_reason_code.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.reject_reason_code.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rejected Reason: The reason the order was rejected. Refer to reason codes enum

tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_reason = {}

-- Size: Rejected Reason
tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_reason.size = 1

-- Parse: Rejected Reason
tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_reason.parse = TvbRange.string

-- Display: Rejected Reason
tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_reason.labels = {
  ["R"] = "Rejected Reason: Order Not Allowed At This Time (R)",
  ["Y"] = "Rejected Reason: Invalid Order Type Eg Bad Time In Force (Y)",
  ["a"] = "Rejected Reason: Invalid Account (a)",
  ["c"] = "Rejected Reason: Invalid Csd Account (c)",
  ["H"] = "Rejected Reason: Orderbook Is Not Tradeable (H)",
  ["S"] = "Rejected Reason: Invalid Orderbook Identifier (S)",
  ["N"] = "Rejected Reason: Invalid Minimum Quantity (N)",
  ["X"] = "Rejected Reason: Invalid Price (X)",
  ["Z"] = "Rejected Reason: Invalid Quantity (Z)",
  ["F"] = "Rejected Reason: Flow Control Throttled (F)",
  ["s"] = "Rejected Reason: Invalid Self Match Prevention Id (s)",
  ["M"] = "Rejected Reason: Market Maker Restriction (M)",
  ["W"] = "Rejected Reason: Unknown (W)",
}

tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_reason.display = function(value)
  return tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_reason.labels[value] or "Rejected Reason: Unknown("..value..")"
end

-- Dissect: Rejected Reason
tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_reason.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_reason.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_reason.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.rejected_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replacement Order Token: Token must be unique for each OUCH user per trading cycle

tadawul_saudiexchange_orderentry_ouch_v0_7.replacement_order_token = {}

-- Size: Replacement Order Token
tadawul_saudiexchange_orderentry_ouch_v0_7.replacement_order_token.size = 4

-- Parse: Replacement Order Token
tadawul_saudiexchange_orderentry_ouch_v0_7.replacement_order_token.parse = TvbRange.uint

-- Display: Replacement Order Token
tadawul_saudiexchange_orderentry_ouch_v0_7.replacement_order_token.display = function(value)
  return "Replacement Order Token: "..value
end

-- Dissect: Replacement Order Token
tadawul_saudiexchange_orderentry_ouch_v0_7.replacement_order_token.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.replacement_order_token.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.replacement_order_token.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.replacement_order_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.replacement_order_token, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

tadawul_saudiexchange_orderentry_ouch_v0_7.requested_sequence_number = {}

-- Size: Requested Sequence Number
tadawul_saudiexchange_orderentry_ouch_v0_7.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
tadawul_saudiexchange_orderentry_ouch_v0_7.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
tadawul_saudiexchange_orderentry_ouch_v0_7.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_tadawul_saudiexchange_orderentry_ouch_v0_7.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

tadawul_saudiexchange_orderentry_ouch_v0_7.requested_session = {}

-- Size: Requested Session
tadawul_saudiexchange_orderentry_ouch_v0_7.requested_session.size = 10

-- Display: Requested Session
tadawul_saudiexchange_orderentry_ouch_v0_7.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
tadawul_saudiexchange_orderentry_ouch_v0_7.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.requested_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Self Match Prevention Key: The self-match prevention key of the order (0 .. 4294967295). Echoed
-- back via the Accepted Order [A] sequenced message. If 0 is specified, it will be treated as no
-- SMP key specified in the order. Default value 0 indicates SMP ID is not provided in the request

tadawul_saudiexchange_orderentry_ouch_v0_7.self_match_prevention_key = {}

-- Size: Self Match Prevention Key
tadawul_saudiexchange_orderentry_ouch_v0_7.self_match_prevention_key.size = 8

-- Parse: Self Match Prevention Key
tadawul_saudiexchange_orderentry_ouch_v0_7.self_match_prevention_key.parse = TvbRange.uint64

-- Display: Self Match Prevention Key
tadawul_saudiexchange_orderentry_ouch_v0_7.self_match_prevention_key.display = function(value)
  return "Self Match Prevention Key: "..value
end

-- Dissect: Self Match Prevention Key
tadawul_saudiexchange_orderentry_ouch_v0_7.self_match_prevention_key.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.self_match_prevention_key.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.self_match_prevention_key.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.self_match_prevention_key.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.self_match_prevention_key, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequenced Message Type: Value identifying sequenced message type

tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_message_type = {}

-- Size: Sequenced Message Type
tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_message_type.labels = {
  ["S"] = "Sequenced Message Type: System Event Message (S)",
  ["A"] = "Sequenced Message Type: Accepted Message (A)",
  ["U"] = "Sequenced Message Type: Replaced Message (U)",
  ["C"] = "Sequenced Message Type: Cancelled Message (C)",
  ["E"] = "Sequenced Message Type: Executed Order Message (E)",
  ["J"] = "Sequenced Message Type: Rejected Order Message (J)",
}

tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_message_type.display = function(value)
  return tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_message_type.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Server Packet Type: Code identifying this packet type sent by the server

tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_type = {}

-- Size: Server Packet Type
tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_type.size = 1

-- Parse: Server Packet Type
tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_type.display = function(value)
  return tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_type.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_type.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time In Force: 0 = immediate, 99997 = at the opening (session order), 99998 = market hours (i.e.
-- day). Any other values are not supported and the order will be rejected

tadawul_saudiexchange_orderentry_ouch_v0_7.time_in_force = {}

-- Size: Time In Force
tadawul_saudiexchange_orderentry_ouch_v0_7.time_in_force.size = 4

-- Parse: Time In Force
tadawul_saudiexchange_orderentry_ouch_v0_7.time_in_force.parse = TvbRange.uint

-- Display: Time In Force
tadawul_saudiexchange_orderentry_ouch_v0_7.time_in_force.labels = {
  [0] = "Time In Force: Immediate (0)",
  [99997] = "Time In Force: At The Opening Session Order (99997)",
  [99998] = "Time In Force: Market Hours Ie Day (99998)",
}

tadawul_saudiexchange_orderentry_ouch_v0_7.time_in_force.display = function(value)
  return tadawul_saudiexchange_orderentry_ouch_v0_7.time_in_force.labels[value] or "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
tadawul_saudiexchange_orderentry_ouch_v0_7.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.time_in_force.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.time_in_force.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.time_in_force, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp: Timestamp reflected as number of nanoseconds past midnight

tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp = {}

-- Size: Timestamp
tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp.size = 8

-- Parse: Timestamp
tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." Asia/Riyadh"
      end

      local format = tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.timestamp, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unsequenced Message Type: Value identifying unsequenced message type

tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_message_type.labels = {
  ["O"] = "Unsequenced Message Type: Enter Order Message (O)",
  ["U"] = "Unsequenced Message Type: Replace Order Message (U)",
  ["X"] = "Unsequenced Message Type: Cancel Order Message (X)",
}

tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_message_type.display = function(value)
  return tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_message_type.labels[value] or "Unsequenced Message Type: Unknown("..value..")"
end

-- Dissect: Unsequenced Message Type
tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_message_type.parse(range)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Username: Session username

tadawul_saudiexchange_orderentry_ouch_v0_7.username = {}

-- Size: Username
tadawul_saudiexchange_orderentry_ouch_v0_7.username.size = 6

-- Display: Username
tadawul_saudiexchange_orderentry_ouch_v0_7.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
tadawul_saudiexchange_orderentry_ouch_v0_7.username.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_orderentry_ouch_v0_7.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Tadawul SaudiExchange OrderEntry Ouch 0.7
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- End Of Session: SoupBinTCP server signals end of session; client may now disconnect. Carries no
-- payload

tadawul_saudiexchange_orderentry_ouch_v0_7.end_of_session = {}

-- Display: End Of Session
tadawul_saudiexchange_orderentry_ouch_v0_7.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
tadawul_saudiexchange_orderentry_ouch_v0_7.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Server Heartbeat: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

tadawul_saudiexchange_orderentry_ouch_v0_7.server_heartbeat = {}

-- Display: Server Heartbeat
tadawul_saudiexchange_orderentry_ouch_v0_7.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
tadawul_saudiexchange_orderentry_ouch_v0_7.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Rejected Order Message: Sent by the exchange when an Enter Order or Replace Order request is
-- rejected

tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_order_message = {}

-- Size: Rejected Order Message
tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_order_message.size =
  tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.order_token.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_reason.size

-- Display: Rejected Order Message
tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rejected Order Message
tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: Token
  index, order_token = tadawul_saudiexchange_orderentry_ouch_v0_7.order_token.dissect(buffer, index, packet, parent)

  -- Rejected Reason: Alpha
  index, rejected_reason = tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Rejected Order Message
tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.rejected_order_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Executed Order Message: Sent by the exchange when a portion of an order is executed

tadawul_saudiexchange_orderentry_ouch_v0_7.executed_order_message = {}

-- Size: Executed Order Message
tadawul_saudiexchange_orderentry_ouch_v0_7.executed_order_message.size =
  tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.order_token.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.executed_quantity.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.executed_price.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.liquidity_flag.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.match_number.size

-- Display: Executed Order Message
tadawul_saudiexchange_orderentry_ouch_v0_7.executed_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Executed Order Message
tadawul_saudiexchange_orderentry_ouch_v0_7.executed_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: Token
  index, order_token = tadawul_saudiexchange_orderentry_ouch_v0_7.order_token.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Integer
  index, executed_quantity = tadawul_saudiexchange_orderentry_ouch_v0_7.executed_quantity.dissect(buffer, index, packet, parent)

  -- Executed Price: Integer
  index, executed_price = tadawul_saudiexchange_orderentry_ouch_v0_7.executed_price.dissect(buffer, index, packet, parent)

  -- Liquidity Flag: Alpha
  index, liquidity_flag = tadawul_saudiexchange_orderentry_ouch_v0_7.liquidity_flag.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = tadawul_saudiexchange_orderentry_ouch_v0_7.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Executed Order Message
tadawul_saudiexchange_orderentry_ouch_v0_7.executed_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.executed_order_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_orderentry_ouch_v0_7.executed_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_orderentry_ouch_v0_7.executed_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_orderentry_ouch_v0_7.executed_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancelled Message: Sent by the exchange when an order is cancelled or reduced. May be sent in
-- response to a Cancel Order or Replace Order request, or unsolicited

tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_message = {}

-- Size: Cancelled Message
tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_message.size =
  tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.order_token.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.quantity.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_reason.size

-- Display: Cancelled Message
tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancelled Message
tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: Token
  index, order_token = tadawul_saudiexchange_orderentry_ouch_v0_7.order_token.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = tadawul_saudiexchange_orderentry_ouch_v0_7.quantity.dissect(buffer, index, packet, parent)

  -- Cancelled Reason: Alpha
  index, cancelled_reason = tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancelled Message
tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.cancelled_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replaced Message: A successfully replaced order will result in an OUCH Replaced Message being
-- sent by the exchange. For an order replaced with a new quantity equal to the total executed
-- quantity, the replace is accepted and the Replaced message has the state Dead

tadawul_saudiexchange_orderentry_ouch_v0_7.replaced_message = {}

-- Size: Replaced Message
tadawul_saudiexchange_orderentry_ouch_v0_7.replaced_message.size =
  tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.replacement_order_token.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.order_verb.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.quantity.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.orderbook.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.price.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.order_reference_number.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.order_state.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.previous_order_token.size

-- Display: Replaced Message
tadawul_saudiexchange_orderentry_ouch_v0_7.replaced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replaced Message
tadawul_saudiexchange_orderentry_ouch_v0_7.replaced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp.dissect(buffer, index, packet, parent)

  -- Replacement Order Token: Token
  index, replacement_order_token = tadawul_saudiexchange_orderentry_ouch_v0_7.replacement_order_token.dissect(buffer, index, packet, parent)

  -- Order Verb: Alpha
  index, order_verb = tadawul_saudiexchange_orderentry_ouch_v0_7.order_verb.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = tadawul_saudiexchange_orderentry_ouch_v0_7.quantity.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer
  index, orderbook = tadawul_saudiexchange_orderentry_ouch_v0_7.orderbook.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = tadawul_saudiexchange_orderentry_ouch_v0_7.price.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = tadawul_saudiexchange_orderentry_ouch_v0_7.order_reference_number.dissect(buffer, index, packet, parent)

  -- Order State: Alpha
  index, order_state = tadawul_saudiexchange_orderentry_ouch_v0_7.order_state.dissect(buffer, index, packet, parent)

  -- Previous Order Token: Token
  index, previous_order_token = tadawul_saudiexchange_orderentry_ouch_v0_7.previous_order_token.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replaced Message
tadawul_saudiexchange_orderentry_ouch_v0_7.replaced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.replaced_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_orderentry_ouch_v0_7.replaced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_orderentry_ouch_v0_7.replaced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_orderentry_ouch_v0_7.replaced_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Accepted Message: Acknowledges the receipt and acceptance of a valid Enter Order Message. A
-- successfully entered order will result in an OUCH Accepted Message being sent by the exchange.
-- For an IOC order that expires immediately without trading, the Accepted message has the state
-- Dead

tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_message = {}

-- Size: Accepted Message
tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_message.size =
  tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.order_token.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.account.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.csd_account.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.order_verb.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.quantity.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.orderbook.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.price.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.time_in_force.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.client_id.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.order_reference_number.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.minimum_quantity.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.order_state.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.self_match_prevention_key.size

-- Display: Accepted Message
tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Accepted Message
tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp.dissect(buffer, index, packet, parent)

  -- Order Token: Token
  index, order_token = tadawul_saudiexchange_orderentry_ouch_v0_7.order_token.dissect(buffer, index, packet, parent)

  -- Account: Alpha
  index, account = tadawul_saudiexchange_orderentry_ouch_v0_7.account.dissect(buffer, index, packet, parent)

  -- Csd Account: Alpha
  index, csd_account = tadawul_saudiexchange_orderentry_ouch_v0_7.csd_account.dissect(buffer, index, packet, parent)

  -- Order Verb: Alpha
  index, order_verb = tadawul_saudiexchange_orderentry_ouch_v0_7.order_verb.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = tadawul_saudiexchange_orderentry_ouch_v0_7.quantity.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer
  index, orderbook = tadawul_saudiexchange_orderentry_ouch_v0_7.orderbook.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = tadawul_saudiexchange_orderentry_ouch_v0_7.price.dissect(buffer, index, packet, parent)

  -- Time In Force: Integer
  index, time_in_force = tadawul_saudiexchange_orderentry_ouch_v0_7.time_in_force.dissect(buffer, index, packet, parent)

  -- Client Id: Integer
  index, client_id = tadawul_saudiexchange_orderentry_ouch_v0_7.client_id.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = tadawul_saudiexchange_orderentry_ouch_v0_7.order_reference_number.dissect(buffer, index, packet, parent)

  -- Minimum Quantity: Integer
  index, minimum_quantity = tadawul_saudiexchange_orderentry_ouch_v0_7.minimum_quantity.dissect(buffer, index, packet, parent)

  -- Order State: Alpha
  index, order_state = tadawul_saudiexchange_orderentry_ouch_v0_7.order_state.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Key: Integer
  index, self_match_prevention_key = tadawul_saudiexchange_orderentry_ouch_v0_7.self_match_prevention_key.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Accepted Message
tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.accepted_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- System Event Message: Indicates the start and end of OUCH operation. Market events (e.g.
-- pre-open, open) are sent via the ITCH protocol

tadawul_saudiexchange_orderentry_ouch_v0_7.system_event_message = {}

-- Size: System Event Message
tadawul_saudiexchange_orderentry_ouch_v0_7.system_event_message.size =
  tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.event_code.size

-- Display: System Event Message
tadawul_saudiexchange_orderentry_ouch_v0_7.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
tadawul_saudiexchange_orderentry_ouch_v0_7.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = tadawul_saudiexchange_orderentry_ouch_v0_7.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = tadawul_saudiexchange_orderentry_ouch_v0_7.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
tadawul_saudiexchange_orderentry_ouch_v0_7.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.system_event_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_orderentry_ouch_v0_7.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_orderentry_ouch_v0_7.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_orderentry_ouch_v0_7.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_message = {}

-- Dispatch: Sequenced Message
tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_message.dispatch = {
  ["S"] = tadawul_saudiexchange_orderentry_ouch_v0_7.system_event_message.dissect,
  ["A"] = tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_message.dissect,
  ["U"] = tadawul_saudiexchange_orderentry_ouch_v0_7.replaced_message.dissect,
  ["C"] = tadawul_saudiexchange_orderentry_ouch_v0_7.cancelled_message.dissect,
  ["E"] = tadawul_saudiexchange_orderentry_ouch_v0_7.executed_order_message.dissect,
  ["J"] = tadawul_saudiexchange_orderentry_ouch_v0_7.rejected_order_message.dissect,
}

-- Dissect: Sequenced Message
tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = tadawul_saudiexchange_orderentry_ouch_v0_7.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_sequence_number.current)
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
          local sequence = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if tadawul_saudiexchange_orderentry_ouch_v0_7.stream_frame ~= packet.number or tadawul_saudiexchange_orderentry_ouch_v0_7.stream_occurrence >= #memo then
          tadawul_saudiexchange_orderentry_ouch_v0_7.stream_frame = packet.number
          tadawul_saudiexchange_orderentry_ouch_v0_7.stream_occurrence = 0
        end
        tadawul_saudiexchange_orderentry_ouch_v0_7.stream_occurrence = tadawul_saudiexchange_orderentry_ouch_v0_7.stream_occurrence + 1
        local value = memo[tadawul_saudiexchange_orderentry_ouch_v0_7.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 6 values
  index, sequenced_message_type = tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 6 branches
  index = tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.sequenced_data_packet, buffer(offset, 0))
    local current = tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-----------------------------------------------------------------------
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

tadawul_saudiexchange_orderentry_ouch_v0_7.login_rejected_packet = {}

-- Size: Login Rejected Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.login_rejected_packet.size =
  tadawul_saudiexchange_orderentry_ouch_v0_7.reject_reason_code.size

-- Display: Login Rejected Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = tadawul_saudiexchange_orderentry_ouch_v0_7.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.login_rejected_packet, buffer(offset, 0))
    local index = tadawul_saudiexchange_orderentry_ouch_v0_7.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_orderentry_ouch_v0_7.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_orderentry_ouch_v0_7.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

tadawul_saudiexchange_orderentry_ouch_v0_7.login_accepted_packet = {}

-- Size: Login Accepted Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.login_accepted_packet.size =
  tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_session.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_sequence_number.size

-- Display: Login Accepted Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    tadawul_saudiexchange_orderentry_ouch_v0_7.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.login_accepted_packet, buffer(offset, 0))
    local index = tadawul_saudiexchange_orderentry_ouch_v0_7.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_orderentry_ouch_v0_7.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_orderentry_ouch_v0_7.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

tadawul_saudiexchange_orderentry_ouch_v0_7.debug_packet = {}

-- Calculate size of: Debug Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = tadawul_saudiexchange_orderentry_ouch_v0_7.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.debug_packet, buffer(offset, 0))
    local index = tadawul_saudiexchange_orderentry_ouch_v0_7.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_orderentry_ouch_v0_7.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_orderentry_ouch_v0_7.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Payload: Branch

tadawul_saudiexchange_orderentry_ouch_v0_7.server_payload = {}

-- Dispatch: Server Payload
tadawul_saudiexchange_orderentry_ouch_v0_7.server_payload.dispatch = {
  ["+"] = tadawul_saudiexchange_orderentry_ouch_v0_7.debug_packet.dissect,
  ["A"] = tadawul_saudiexchange_orderentry_ouch_v0_7.login_accepted_packet.dissect,
  ["J"] = tadawul_saudiexchange_orderentry_ouch_v0_7.login_rejected_packet.dissect,
  ["S"] = tadawul_saudiexchange_orderentry_ouch_v0_7.sequenced_data_packet.dissect,
  ["H"] = tadawul_saudiexchange_orderentry_ouch_v0_7.server_heartbeat.dissect,
  ["Z"] = tadawul_saudiexchange_orderentry_ouch_v0_7.end_of_session.dissect,
}

-- Dissect: Server Payload
tadawul_saudiexchange_orderentry_ouch_v0_7.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = tadawul_saudiexchange_orderentry_ouch_v0_7.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Server Packet Header: Packet header of a packet sent by the server

tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_header = {}

-- Size: Server Packet Header
tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_header.size =
  tadawul_saudiexchange_orderentry_ouch_v0_7.packet_length.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_type.size

-- Display: Server Packet Header
tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = tadawul_saudiexchange_orderentry_ouch_v0_7.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.server_packet_header, buffer(offset, 0))
    local index = tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

tadawul_saudiexchange_orderentry_ouch_v0_7.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = tadawul_saudiexchange_orderentry_ouch_v0_7.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(tadawul_saudiexchange_orderentry_ouch_v0_7.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tadawul_saudiexchange_orderentry_ouch_v0_7.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = tadawul_saudiexchange_orderentry_ouch_v0_7.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(tadawul_saudiexchange_orderentry_ouch_v0_7.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tadawul_saudiexchange_orderentry_ouch_v0_7.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_header.size then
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

-----------------------------------------------------------------------
-- Server Packet: SoupBinTCP Packet sent by the server

tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet = {}

-- Verify required size of Tcp packet
tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet.requiredsize = function(buffer)
  return buffer:len() >= tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet_header.size
end

-- Dissect Server Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = tadawul_saudiexchange_orderentry_ouch_v0_7.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
  end
  tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  tadawul_saudiexchange_orderentry_ouch_v0_7.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_tadawul_saudiexchange_orderentry_ouch_v0_7.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = tadawul_saudiexchange_orderentry_ouch_v0_7.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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
-- Logout Request: SoupBinTCP client requests session logout; server completes any in-flight
-- messages then closes. Carries no payload

tadawul_saudiexchange_orderentry_ouch_v0_7.logout_request = {}

-- Display: Logout Request
tadawul_saudiexchange_orderentry_ouch_v0_7.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
tadawul_saudiexchange_orderentry_ouch_v0_7.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Client Heartbeat: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

tadawul_saudiexchange_orderentry_ouch_v0_7.client_heartbeat = {}

-- Display: Client Heartbeat
tadawul_saudiexchange_orderentry_ouch_v0_7.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
tadawul_saudiexchange_orderentry_ouch_v0_7.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = tadawul_saudiexchange_orderentry_ouch_v0_7.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Cancel Order Message: Client-generated cancel order request

tadawul_saudiexchange_orderentry_ouch_v0_7.cancel_order_message = {}

-- Size: Cancel Order Message
tadawul_saudiexchange_orderentry_ouch_v0_7.cancel_order_message.size =
  tadawul_saudiexchange_orderentry_ouch_v0_7.order_token.size

-- Display: Cancel Order Message
tadawul_saudiexchange_orderentry_ouch_v0_7.cancel_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order Message
tadawul_saudiexchange_orderentry_ouch_v0_7.cancel_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token: Token
  index, order_token = tadawul_saudiexchange_orderentry_ouch_v0_7.order_token.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Order Message
tadawul_saudiexchange_orderentry_ouch_v0_7.cancel_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.cancel_order_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_orderentry_ouch_v0_7.cancel_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_orderentry_ouch_v0_7.cancel_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_orderentry_ouch_v0_7.cancel_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replace Order Message: Client-generated replace order request. New Price and Quantity for the
-- order must be specified in the message (these are the only values that can be amended)

tadawul_saudiexchange_orderentry_ouch_v0_7.replace_order_message = {}

-- Size: Replace Order Message
tadawul_saudiexchange_orderentry_ouch_v0_7.replace_order_message.size =
  tadawul_saudiexchange_orderentry_ouch_v0_7.existing_order_token.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.replacement_order_token.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.quantity.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.price.size

-- Display: Replace Order Message
tadawul_saudiexchange_orderentry_ouch_v0_7.replace_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replace Order Message
tadawul_saudiexchange_orderentry_ouch_v0_7.replace_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Existing Order Token: Integer
  index, existing_order_token = tadawul_saudiexchange_orderentry_ouch_v0_7.existing_order_token.dissect(buffer, index, packet, parent)

  -- Replacement Order Token: Token
  index, replacement_order_token = tadawul_saudiexchange_orderentry_ouch_v0_7.replacement_order_token.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = tadawul_saudiexchange_orderentry_ouch_v0_7.quantity.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = tadawul_saudiexchange_orderentry_ouch_v0_7.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replace Order Message
tadawul_saudiexchange_orderentry_ouch_v0_7.replace_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.replace_order_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_orderentry_ouch_v0_7.replace_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_orderentry_ouch_v0_7.replace_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_orderentry_ouch_v0_7.replace_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Enter Order Message: Client-generated enter order request

tadawul_saudiexchange_orderentry_ouch_v0_7.enter_order_message = {}

-- Size: Enter Order Message
tadawul_saudiexchange_orderentry_ouch_v0_7.enter_order_message.size =
  tadawul_saudiexchange_orderentry_ouch_v0_7.order_token.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.account.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.csd_account.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.order_verb.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.quantity.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.orderbook.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.price.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.time_in_force.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.client_id.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.minimum_quantity.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.self_match_prevention_key.size

-- Display: Enter Order Message
tadawul_saudiexchange_orderentry_ouch_v0_7.enter_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enter Order Message
tadawul_saudiexchange_orderentry_ouch_v0_7.enter_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Token: Token
  index, order_token = tadawul_saudiexchange_orderentry_ouch_v0_7.order_token.dissect(buffer, index, packet, parent)

  -- Account: Alpha
  index, account = tadawul_saudiexchange_orderentry_ouch_v0_7.account.dissect(buffer, index, packet, parent)

  -- Csd Account: Alpha
  index, csd_account = tadawul_saudiexchange_orderentry_ouch_v0_7.csd_account.dissect(buffer, index, packet, parent)

  -- Order Verb: Alpha
  index, order_verb = tadawul_saudiexchange_orderentry_ouch_v0_7.order_verb.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = tadawul_saudiexchange_orderentry_ouch_v0_7.quantity.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer
  index, orderbook = tadawul_saudiexchange_orderentry_ouch_v0_7.orderbook.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = tadawul_saudiexchange_orderentry_ouch_v0_7.price.dissect(buffer, index, packet, parent)

  -- Time In Force: Integer
  index, time_in_force = tadawul_saudiexchange_orderentry_ouch_v0_7.time_in_force.dissect(buffer, index, packet, parent)

  -- Client Id: Integer
  index, client_id = tadawul_saudiexchange_orderentry_ouch_v0_7.client_id.dissect(buffer, index, packet, parent)

  -- Minimum Quantity: Integer
  index, minimum_quantity = tadawul_saudiexchange_orderentry_ouch_v0_7.minimum_quantity.dissect(buffer, index, packet, parent)

  -- Self Match Prevention Key: Integer
  index, self_match_prevention_key = tadawul_saudiexchange_orderentry_ouch_v0_7.self_match_prevention_key.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Enter Order Message
tadawul_saudiexchange_orderentry_ouch_v0_7.enter_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.enter_order_message, buffer(offset, 0))
    local index = tadawul_saudiexchange_orderentry_ouch_v0_7.enter_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_orderentry_ouch_v0_7.enter_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_orderentry_ouch_v0_7.enter_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_message = {}

-- Dispatch: Unsequenced Message
tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_message.dispatch = {
  ["O"] = tadawul_saudiexchange_orderentry_ouch_v0_7.enter_order_message.dissect,
  ["U"] = tadawul_saudiexchange_orderentry_ouch_v0_7.replace_order_message.dissect,
  ["X"] = tadawul_saudiexchange_orderentry_ouch_v0_7.cancel_order_message.dissect,
}

-- Dissect: Unsequenced Message
tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_message.dissect = function(buffer, offset, packet, parent, unsequenced_message_type)
  local dissect = tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_message.dispatch[unsequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String Enum with 3 values
  index, unsequenced_message_type = tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Unsequenced Message: Runtime Type with 3 branches
  index = tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_message.dissect(buffer, index, packet, parent, unsequenced_message_type)

  return index
end

-- Dissect: Unsequenced Data Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-----------------------------------------------------------------------
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

tadawul_saudiexchange_orderentry_ouch_v0_7.login_request_packet = {}

-- Size: Login Request Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.login_request_packet.size =
  tadawul_saudiexchange_orderentry_ouch_v0_7.username.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.password.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.requested_session.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.requested_sequence_number.size

-- Display: Login Request Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = tadawul_saudiexchange_orderentry_ouch_v0_7.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = tadawul_saudiexchange_orderentry_ouch_v0_7.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = tadawul_saudiexchange_orderentry_ouch_v0_7.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = tadawul_saudiexchange_orderentry_ouch_v0_7.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.login_request_packet, buffer(offset, 0))
    local index = tadawul_saudiexchange_orderentry_ouch_v0_7.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_orderentry_ouch_v0_7.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_orderentry_ouch_v0_7.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Payload: Branch

tadawul_saudiexchange_orderentry_ouch_v0_7.client_payload = {}

-- Dispatch: Client Payload
tadawul_saudiexchange_orderentry_ouch_v0_7.client_payload.dispatch = {
  ["+"] = tadawul_saudiexchange_orderentry_ouch_v0_7.debug_packet.dissect,
  ["L"] = tadawul_saudiexchange_orderentry_ouch_v0_7.login_request_packet.dissect,
  ["U"] = tadawul_saudiexchange_orderentry_ouch_v0_7.unsequenced_data_packet.dissect,
  ["R"] = tadawul_saudiexchange_orderentry_ouch_v0_7.client_heartbeat.dissect,
  ["O"] = tadawul_saudiexchange_orderentry_ouch_v0_7.logout_request.dissect,
}

-- Dissect: Client Payload
tadawul_saudiexchange_orderentry_ouch_v0_7.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = tadawul_saudiexchange_orderentry_ouch_v0_7.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Client Packet Header: Packet header of a packet sent by the client

tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_header = {}

-- Size: Client Packet Header
tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_header.size =
  tadawul_saudiexchange_orderentry_ouch_v0_7.packet_length.size + 
  tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_type.size

-- Display: Client Packet Header
tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = tadawul_saudiexchange_orderentry_ouch_v0_7.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.client_packet_header, buffer(offset, 0))
    local index = tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

tadawul_saudiexchange_orderentry_ouch_v0_7.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = tadawul_saudiexchange_orderentry_ouch_v0_7.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(tadawul_saudiexchange_orderentry_ouch_v0_7.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tadawul_saudiexchange_orderentry_ouch_v0_7.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = tadawul_saudiexchange_orderentry_ouch_v0_7.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(tadawul_saudiexchange_orderentry_ouch_v0_7.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tadawul_saudiexchange_orderentry_ouch_v0_7.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_header.size then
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

-----------------------------------------------------------------------
-- Client Packet: SoupBinTCP Packet sent by the client

tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet = {}

-- Verify required size of Tcp packet
tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet.requiredsize = function(buffer)
  return buffer:len() >= tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet_header.size
end

-- Dissect Client Packet
tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_tadawul_saudiexchange_orderentry_ouch_v0_7.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = tadawul_saudiexchange_orderentry_ouch_v0_7.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_tadawul_saudiexchange_orderentry_ouch_v0_7.init()
  tadawul_saudiexchange_orderentry_ouch_v0_7.accepted_sequence_number.current = nil
  tadawul_saudiexchange_orderentry_ouch_v0_7.conversation.current = nil
  tadawul_saudiexchange_orderentry_ouch_v0_7.conversation.flows = {}
end

-- Connection roles for Tadawul SaudiExchange OrderEntry Ouch 0.7: Client is the initiator, Server is the acceptor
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
tadawul_saudiexchange_orderentry_ouch_v0_7.role = function(packet, buffer)
  if omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.acceptor_port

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
    if buffer ~= nil and not tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet.fingerprint(buffer) and tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_tadawul_saudiexchange_orderentry_ouch_v0_7.prefs.swap_sides then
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
tadawul_saudiexchange_orderentry_ouch_v0_7.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Tadawul SaudiExchange OrderEntry Ouch 0.7
function omi_tadawul_saudiexchange_orderentry_ouch_v0_7.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_tadawul_saudiexchange_orderentry_ouch_v0_7.name

  local role = tadawul_saudiexchange_orderentry_ouch_v0_7.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7, buffer(), omi_tadawul_saudiexchange_orderentry_ouch_v0_7.description, "("..buffer:len().." Bytes)")
    return tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_tadawul_saudiexchange_orderentry_ouch_v0_7, buffer(), omi_tadawul_saudiexchange_orderentry_ouch_v0_7.description, "("..buffer:len().." Bytes)")
  return tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet.fingerprint = function(buffer)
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
tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for Tadawul SaudiExchange OrderEntry Ouch 0.7 (Tcp)
local function omi_tadawul_saudiexchange_orderentry_ouch_v0_7_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not tadawul_saudiexchange_orderentry_ouch_v0_7.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_tadawul_saudiexchange_orderentry_ouch_v0_7
  omi_tadawul_saudiexchange_orderentry_ouch_v0_7.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Tadawul SaudiExchange OrderEntry Ouch 0.7 (Tcp)
local function omi_tadawul_saudiexchange_orderentry_ouch_v0_7_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not tadawul_saudiexchange_orderentry_ouch_v0_7.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_tadawul_saudiexchange_orderentry_ouch_v0_7
  omi_tadawul_saudiexchange_orderentry_ouch_v0_7.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Tadawul SaudiExchange OrderEntry Ouch 0.7 (Tcp): apply the heuristic of the sender's connection role
local function omi_tadawul_saudiexchange_orderentry_ouch_v0_7_tcp_heuristic(buffer, packet, parent)
  local role = tadawul_saudiexchange_orderentry_ouch_v0_7.role(packet)
  local initiator = omi_tadawul_saudiexchange_orderentry_ouch_v0_7_tcp_initiator_heuristic
  local acceptor = omi_tadawul_saudiexchange_orderentry_ouch_v0_7_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  tadawul_saudiexchange_orderentry_ouch_v0_7.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  tadawul_saudiexchange_orderentry_ouch_v0_7.swap(packet)

  return false
end

-- Register Heuristics for Tadawul SaudiExchange OrderEntry Ouch 0.7
omi_tadawul_saudiexchange_orderentry_ouch_v0_7:register_heuristic("tcp", omi_tadawul_saudiexchange_orderentry_ouch_v0_7_tcp_heuristic)

-- Register Tadawul SaudiExchange OrderEntry Ouch 0.7 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_tadawul_saudiexchange_orderentry_ouch_v0_7)
