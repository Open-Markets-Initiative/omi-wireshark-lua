-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NsmEquities TotalView AsciiItch 2.0.a Protocol
local omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a = Proto("Omi.Nasdaq.NsmEquities.TotalView.AsciiItch.v2.0.a", "Nasdaq NsmEquities TotalView AsciiItch 2.0.a")

-- Protocol table
local nasdaq_nsmequities_totalview_asciiitch_v2_0_a = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NsmEquities TotalView AsciiItch 2.0.a Fields
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.accepted_session = ProtoField.new("Accepted Session", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.canceled_shares = ProtoField.new("Canceled Shares", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.canceledshares", ftypes.UINT24, nil, nil, nil, "The number of shares canceled.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.client_packet_type = ProtoField.new("Client Packet Type", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.display = ProtoField.new("Display", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.display", ftypes.STRING, nil, nil, nil, "Attributable orders will have an extra 4 bytes added to the end of this message, revealing the MMID of the firm that entered this order.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.event_code = ProtoField.new("Event Code", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.eventcode", ftypes.STRING, nil, nil, nil, "See System Event Codes.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.executed_shares = ProtoField.new("Executed Shares", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.executedshares", ftypes.UINT24, nil, nil, nil, "The number of shares executed.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.match_number = ProtoField.new("Match Number", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.matchnumber", ftypes.UINT32, nil, nil, nil, "The NASDAQ generated day-unique Match Number of this execution. The match number is also referenced in the Trade Break Message.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.message_count = ProtoField.new("Message Count", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.message_data = ProtoField.new("Message Data", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.messagedata", ftypes.STRING, nil, nil, nil, "Mold Udp message data")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.message_length = ProtoField.new("Message Length", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.message_type = ProtoField.new("Message Type", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.mmid = ProtoField.new("Mmid", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.mmid", ftypes.STRING, nil, nil, nil, "The MMID of the firm entering the Attributable order. Optional: present only if the Display field is set to \"A\".")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.order_reference_number = ProtoField.new("Order Reference Number", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.orderreferencenumber", ftypes.UINT32, nil, nil, nil, "The unique reference number assigned to this new order. Increasing, but not necessarily sequential.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.password = ProtoField.new("Password", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.price = ProtoField.new("Price", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.price", ftypes.DOUBLE, nil, nil, nil, "The limit price of the order.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.requested_session = ProtoField.new("Requested Session", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.sequencenumber", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.server_packet_type = ProtoField.new("Server Packet Type", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.session = ProtoField.new("Session", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session the payload relates to")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.shares = ProtoField.new("Shares", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.shares", ftypes.UINT24, nil, nil, nil, "Total number of shares being added to the book (may be less than the number of shares entered).")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.side = ProtoField.new("Side", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.side", ftypes.STRING, nil, nil, nil, "\"B\" = buy order. \"S\" = sell order.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.soup_lf = ProtoField.new("Soup Lf", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.souplf", ftypes.UINT8, nil, nil, nil, "Terminating line feed character")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.stock = ProtoField.new("Stock", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.stock", ftypes.STRING, nil, nil, nil, "Stock symbol right padded with spaces.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.stock_halted = ProtoField.new("Stock Halted", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.stockhalted", ftypes.STRING, nil, nil, nil, "Indicates if the stock symbol is halted on NASDAQ system.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.text = ProtoField.new("Text", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.text", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.timestamp", ftypes.UINT32, nil, nil, nil, "Milliseconds past midnight Eastern the message was generated")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "Raw unsequenced message bytes")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.username = ProtoField.new("Username", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.username", ftypes.STRING, nil, nil, nil, "Session username")

-- Nasdaq NsmEquities TotalView AsciiItch 2.0.a Framing
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.client_frame = ProtoField.new("Client Frame", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.clientframe", ftypes.STRING, nil, nil, nil, "One SoupTcp packet sent by the client, closed by a line feed")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.client_packet = ProtoField.new("Client Packet", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.clientpacket", ftypes.STRING, nil, nil, nil, "SoupTcp Packet")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.client_packet_header = ProtoField.new("Client Packet Header", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.clientpacketheader", ftypes.STRING, nil, nil, nil, "SoupTcp Packet Header sent by the client")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.message = ProtoField.new("Message", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.message", ftypes.STRING)
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.message_header = ProtoField.new("Message Header", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.messageheader", ftypes.STRING)
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.packet = ProtoField.new("Packet", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.packet", ftypes.STRING, nil, nil, nil, "Itch Udp Packet")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.packetheader", ftypes.STRING)
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.sequenced_message_header = ProtoField.new("Sequenced Message Header", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.sequencedmessageheader", ftypes.STRING, nil, nil, nil, "Time and type carried ahead of every sequenced Itch message")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.server_frame = ProtoField.new("Server Frame", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.serverframe", ftypes.STRING, nil, nil, nil, "One SoupTcp packet sent by the server, closed by a line feed")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.server_packet = ProtoField.new("Server Packet", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.serverpacket", ftypes.STRING, nil, nil, nil, "SoupTcp Packet")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.server_packet_header = ProtoField.new("Server Packet Header", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.serverpacketheader", ftypes.STRING, nil, nil, nil, "SoupTcp Packet Header sent by the server")

-- Nasdaq NsmEquities TotalView 2.0.a Application Messages
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.add_order_message = ProtoField.new("Add Order Message", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.addordermessage", ftypes.STRING, nil, nil, nil, "An Add Order Message indicates that a new order has been accepted by the NASDAQ system and added onto the displayable book. It includes a day-unique Order Reference Number assigned by NASDAQ to the order. The Add Order message is a variable length message, 42 or 46 bytes: the MMID field is present only if the Display field equals \"A\" (attributed).")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.broken_trade_message = ProtoField.new("Broken Trade Message", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.brokentrademessage", ftypes.STRING, nil, nil, nil, "The Broken Trade message is sent whenever an execution on NASDAQ is broken.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.order_cancel_message = ProtoField.new("Order Cancel Message", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.ordercancelmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order on the book is modified as a result of being canceled in whole or in part.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.order_executed_message = ProtoField.new("Order Executed Message", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order on the book is executed in whole or in part. The execution price is always equal to the limit price of the order as indicated in the Add Order Message.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.stock_halt_status_message = ProtoField.new("Stock Halt Status Message", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.stockhaltstatusmessage", ftypes.STRING, nil, nil, nil, "Prior to the start of system hours, NASDAQ will send out a Stock Halt Status spin. After the start of system hours, NASDAQ will use this message to relay trading status changes for an individual security.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.systemeventmessage", ftypes.STRING, nil, nil, nil, "System Event Messages signal events that affect the entire NASDAQ system.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.trade_message = ProtoField.new("Trade Message", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.trademessage", ftypes.STRING, nil, nil, nil, "The Trade Message provides information about execution events that involve orders not visible on the NASDAQ book. A Trade Message is transmitted each time a hidden order is executed in whole or in part.")

-- Nasdaq NsmEquities TotalView 2.0.a Session Messages
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.debug_packet = ProtoField.new("Debug Packet", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp end of session")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp heartbeat")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupTcp server sends a Login Accepted Packet in response to receiving a valid Login Request from the client.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupTcp server sends this packet in response to an invalid Login Request Packet from the client.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.login_request_packet = ProtoField.new("Login Request Packet", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupTcp client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server.")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server. These messages are not sequenced and may be lost in the event of a socket failure.")

-- Nasdaq NsmEquities TotalView AsciiItch 2.0.a Generated Fields
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.message_index = ProtoField.new("Message Index", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.messageindex", ftypes.UINT16)
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.nsmequities.totalview.asciiitch.v2.0.a.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.message_after_end_of_session = ProtoExpert.new("nasdaq.nsmequities.totalview.asciiitch.v2.0.a.messageafterendofsession", "Message after the end of session, which must be the last block of its packet", expert.group.SEQUENCE, expert.severity.WARN)
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.not_a_number = ProtoExpert.new("nasdaq.nsmequities.totalview.asciiitch.v2.0.a.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.undecoded = ProtoExpert.new("nasdaq.nsmequities.totalview.asciiitch.v2.0.a.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.trailing_bytes = ProtoExpert.new("nasdaq.nsmequities.totalview.asciiitch.v2.0.a.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Nasdaq NsmEquities TotalView AsciiItch 2.0.a Formatting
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
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.timestamp_format = 3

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

-- Nasdaq NsmEquities TotalView AsciiItch 2.0.a Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.indexes = true
show.sequences = true

-- Register Nasdaq NsmEquities TotalView AsciiItch 2.0.a Show Options
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.show_headers then
    show.headers = omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.show_headers
  end
  if show.session_messages ~= omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.show_session_messages then
    show.session_messages = omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.show_session_messages
  end
  if show.structs ~= omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.show_structs then
    show.structs = omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.show_indexes then
    show.indexes = omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.show_sequences then
    show.sequences = omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.show_sequences
  end
  if nasdaq_nsmequities_totalview_asciiitch_v2_0_a.timestamp_format ~= omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.timestamp_format then
    nasdaq_nsmequities_totalview_asciiitch_v2_0_a.timestamp_format = omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.timestamp_format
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

-- trim leading zeros
trim_left_zeros = function(str)
  local start = 1

  while start < str:len() and str:byte(start) == 0x30 do
    start = start + 1
  end

  return str:sub(start)
end

-- is every character a digit
is_digits = function(str)
  if str:len() == 0 then
    return false
  end

  for index = 1, str:len() do
    local byte = str:byte(index)

    if byte < 0x30 or byte > 0x39 then
      return false
    end
  end

  return true
end

-- the number a digit run of implied decimal places spells
format_implied_decimal_text = function(str, places)
  local digits = trim_left_spaces(str)
  local sign = ""
  local first = digits:sub(1, 1)

  if first == "-" or first == "+" then
    sign = first
    digits = digits:sub(2)
  end

  if not is_digits(digits) then
    return nil
  end

  digits = trim_left_zeros(digits)

  while digits:len() <= places do
    digits = "0"..digits
  end

  return sign..digits:sub(1, digits:len() - places).."."..digits:sub(-places)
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
-- Nasdaq NsmEquities TotalView AsciiItch 2.0.a Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.accepted_sequence_number.size = 10

-- Display: Accepted Sequence Number
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.accepted_session = {}

-- Size: Accepted Session
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.accepted_session.size = 10

-- Display: Accepted Session
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Canceled Shares: The number of shares canceled.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.canceled_shares = {}

-- Size: Canceled Shares
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.canceled_shares.size = 6

-- Display: Canceled Shares
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.canceled_shares.display = function(value)
  return "Canceled Shares: "..value
end

-- Dissect: Canceled Shares
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.canceled_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.canceled_shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.canceled_shares, range, value, "Canceled Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.canceled_shares, range, value, "Canceled Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.not_a_number, "Canceled Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.canceled_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.canceled_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_type = {}

-- Size: Client Packet Type
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_type.size = 1

-- Parse: Client Packet Type
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_type.labels = {
  ["+"] = "Client Packet Type: Debug Packet (+)",
  ["L"] = "Client Packet Type: Login Request Packet (L)",
  ["U"] = "Client Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Client Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Client Packet Type: Logout Request Packet (O)",
}

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_type.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_type.labels[value] or "Client Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_type.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display: Attributable orders will have an extra 4 bytes added to the end of this message,
-- revealing the MMID of the firm that entered this order.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.display = {}

-- Size: Display
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.display.size = 1

-- Parse: Display
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.display.parse = TvbRange.string

-- Display: Display
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.display.labels = {
  ["Y"] = "Display: Displayed (Y)",
  ["A"] = "Display: Attributable (A)",
}

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.display.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.display.labels[value] or "Display: Unknown("..value..")"
end

-- Dissect: Display
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.display.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.display.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.display.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.display.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.display, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: See System Event Codes.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.event_code = {}

-- Size: Event Code
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.event_code.size = 1

-- Parse: Event Code
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.event_code.labels = {
  ["S"] = "Event Code: Start Of Day (S)",
  ["E"] = "Event Code: End Of Day (E)",
}

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.event_code.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.event_code.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Shares: The number of shares executed.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.executed_shares = {}

-- Size: Executed Shares
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.executed_shares.size = 6

-- Display: Executed Shares
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.executed_shares.display = function(value)
  return "Executed Shares: "..value
end

-- Dissect: Executed Shares
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.executed_shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.executed_shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.executed_shares, range, value, "Executed Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.executed_shares, range, value, "Executed Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.not_a_number, "Executed Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.executed_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.executed_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: The NASDAQ generated day-unique Match Number of this execution. The match number is
-- also referenced in the Trade Break Message.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.match_number = {}

-- Size: Match Number
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.match_number.size = 9

-- Display: Match Number
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.match_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.match_number.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.match_number, range, value, "Match Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.match_number, range, value, "Match Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.not_a_number, "Match Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_count = {}

-- Size: Message Count
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_count.size = 2

-- Parse: Message Count
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_count.parse = TvbRange.le_uint

-- Display: Message Count
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_count.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_length = {}

-- Size: Message Length
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_length.size = 2

-- Parse: Message Length
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_length.parse = TvbRange.le_uint

-- Display: Message Length
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_length.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_type = {}

-- Size: Message Type
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_type.size = 1

-- Parse: Message Type
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_type.labels = {
  ["S"] = "Message Type: System Event Message (S)",
  ["A"] = "Message Type: Add Order Message (A)",
  ["E"] = "Message Type: Order Executed Message (E)",
  ["X"] = "Message Type: Order Cancel Message (X)",
  ["P"] = "Message Type: Trade Message (P)",
  ["B"] = "Message Type: Broken Trade Message (B)",
  ["H"] = "Message Type: Stock Halt Status Message (H)",
}

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_type.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_type.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mmid: The MMID of the firm entering the Attributable order. Optional: present only if the Display
-- field is set to "A".

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.mmid = {}

-- Size: Mmid
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.mmid.size = 4

-- Display: Mmid
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.mmid.display = function(value)
  return "Mmid: "..value
end

-- Dissect: Mmid
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.mmid.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.mmid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.mmid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.mmid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Reference Number: The unique reference number assigned to this new order. Increasing, but
-- not necessarily sequential.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_reference_number = {}

-- Size: Order Reference Number
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_reference_number.size = 9

-- Display: Order Reference Number
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_reference_number.display = function(value)
  return "Order Reference Number: "..value
end

-- Dissect: Order Reference Number
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_reference_number.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.order_reference_number, range, value, "Order Reference Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.order_reference_number, range, value, "Order Reference Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.not_a_number, "Order Reference Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.order_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.password = {}

-- Size: Password
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.password.size = 10

-- Display: Password
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.password.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: The limit price of the order.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.price = {}

-- Size: Price
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.price.size = 10

-- Display: Price
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.price.display = function(value, buffer, offset, packet, parent)
  local text = format_implied_decimal_text(buffer(offset, nasdaq_nsmequities_totalview_asciiitch_v2_0_a.price.size):string(), 4)

  if text == nil then
    return "Price: "..tostring(value)
  end

  return "Price: "..text
end

-- Dissect: Price
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.price.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.price, range, value, "Price: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.price, range, value, "Price: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.not_a_number, "Price is not a number: '"..range:string().."'")
    return offset + length, value
  end
  value = value/10000

  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.reject_reason_code = {}

-- Size: Reject Reason Code
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.reject_reason_code.size = 1

-- Parse: Reject Reason Code
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.reject_reason_code.display = function(value)
  return "Reject Reason Code: "..value
end

-- Dissect: Reject Reason Code
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.reject_reason_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.reject_reason_code.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.requested_sequence_number = {}

-- Size: Requested Sequence Number
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.requested_sequence_number.size = 10

-- Display: Requested Sequence Number
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.requested_session = {}

-- Size: Requested Session
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.requested_session.size = 10

-- Display: Requested Session
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence Number of the first message to follow this header

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequence_number = {}

-- Size: Sequence Number
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequence_number.size = 4

-- Parse: Sequence Number
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequence_number.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_type = {}

-- Size: Server Packet Type
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_type.size = 1

-- Parse: Server Packet Type
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_type.labels = {
  ["+"] = "Server Packet Type: Debug Packet (+)",
  ["A"] = "Server Packet Type: Login Accepted Packet (A)",
  ["J"] = "Server Packet Type: Login Rejected Packet (J)",
  ["S"] = "Server Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Server Packet Type: Server Heartbeat Packet (H)",
}

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_type.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_type.labels[value] or "Server Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_type.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session the payload relates to

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.session = {}

-- Size: Session
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.session.size = 10

-- Display: Session
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.session.display = function(value)
  return "Session: "..value
end

-- Dissect: Session
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.session.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares: Total number of shares being added to the book (may be less than the number of shares
-- entered).

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.shares = {}

-- Size: Shares
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.shares.size = 6

-- Display: Shares
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.shares.display = function(value)
  return "Shares: "..value
end

-- Dissect: Shares
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.shares.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.shares.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.shares, range, value, "Shares: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.shares, range, value, "Shares: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.not_a_number, "Shares is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: "B" = buy order. "S" = sell order.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.side = {}

-- Size: Side
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.side.size = 1

-- Parse: Side
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.side.parse = TvbRange.string

-- Display: Side
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
}

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.side.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.side.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.side.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Soup Lf: Terminating line feed character

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.soup_lf = {}

-- Size: Soup Lf
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.soup_lf.size = 1

-- Parse: Soup Lf
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.soup_lf.parse = TvbRange.uint

-- Display: Soup Lf
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.soup_lf.display = function(value)
  if value == 10 then
    return "Soup Lf: Line Feed (10)"
  end

  return "Soup Lf: Unknown("..value..")"
end

-- Dissect: Soup Lf
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.soup_lf.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.soup_lf.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.soup_lf.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.soup_lf.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.soup_lf, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock: Stock symbol right padded with spaces.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock = {}

-- Size: Stock
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock.size = 6

-- Display: Stock
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock.display = function(value)
  return "Stock: "..value
end

-- Dissect: Stock
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.stock, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock Halted: Indicates if the stock symbol is halted on NASDAQ system.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halted = {}

-- Size: Stock Halted
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halted.size = 1

-- Parse: Stock Halted
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halted.parse = TvbRange.string

-- Display: Stock Halted
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halted.labels = {
  ["T"] = "Stock Halted: Halted (T)",
  ["F"] = "Stock Halted: Trading (F)",
}

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halted.display = function(value)
  return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halted.labels[value] or "Stock Halted: Unknown("..value..")"
end

-- Dissect: Stock Halted
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halted.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halted.size
  local range = buffer(offset, length)
  local value = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halted.parse(range)
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halted.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.stock_halted, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text: Free form human readable text

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.text = {}

-- Display: Text
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.text.display = function(value)
  return "Text: "..value
end

-- Dissect runtime sized field: Text
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.text.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Timestamp: Milliseconds past midnight Eastern the message was generated

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.timestamp = {}

-- Size: Timestamp
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.timestamp.size = 8

-- Display: Timestamp
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.timestamp.display = function(value, buffer, offset, packet, parent)
  -- A field wide enough for a 64 bit ftype reads as a UInt64 object, a narrow one as a number
  local count = type(value) == "number" and value or tonumber(tostring(value))

  -- Digits no reader could make a number of
  if count == nil then
    return "Timestamp: "..tostring(value)
  end

  if nasdaq_nsmequities_totalview_asciiitch_v2_0_a.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(count / 1000)
  local milliseconds = count % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_nsmequities_totalview_asciiitch_v2_0_a.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_nsmequities_totalview_asciiitch_v2_0_a.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%03d", milliseconds).." America/New York"
      end

      local format = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Timestamp
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.timestamp.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.timestamp, range, value, "Timestamp: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.timestamp, range, value, "Timestamp: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.not_a_number, "Timestamp is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message: Raw unsequenced message bytes

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.unsequenced_message = {}

-- Display: Unsequenced Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect runtime sized field: Unsequenced Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.unsequenced_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.unsequenced_message.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.unsequenced_message, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Username: Session username

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.username = {}

-- Size: Username
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.username.size = 6

-- Display: Username
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.username.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NsmEquities TotalView AsciiItch 2.0.a
-----------------------------------------------------------------------

-- ***********************************************************************
-- Stock Halt Status Message: Prior to the start of system hours, NASDAQ will send out a Stock Halt
-- Status spin. After the start of system hours, NASDAQ will use this message to relay trading
-- status changes for an individual security.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halt_status_message = {}

-- Size: Stock Halt Status Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halt_status_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halted.size

-- Display: Stock Halt Status Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halt_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Halt Status Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halt_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock.dissect(buffer, index, packet, parent)

  -- Stock Halted: Alpha
  index, stock_halted = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halted.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Halt Status Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halt_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.stock_halt_status_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halt_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halt_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halt_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Broken Trade Message: The Broken Trade message is sent whenever an execution on NASDAQ is broken.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.broken_trade_message = {}

-- Size: Broken Trade Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.broken_trade_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.match_number.size

-- Display: Broken Trade Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.broken_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broken Trade Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.broken_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Match Number: Numeric
  index, match_number = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broken Trade Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.broken_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.broken_trade_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.broken_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.broken_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.broken_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message: The Trade Message provides information about execution events that involve orders
-- not visible on the NASDAQ book. A Trade Message is transmitted each time a hidden order is
-- executed in whole or in part.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.trade_message = {}

-- Size: Trade Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.trade_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_reference_number.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.side.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.shares.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.price.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.match_number.size

-- Display: Trade Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference Number: Numeric
  index, order_reference_number = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_reference_number.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.side.dissect(buffer, index, packet, parent)

  -- Shares: Numeric
  index, shares = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.shares.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.price.dissect(buffer, index, packet, parent)

  -- Match Number: Numeric
  index, match_number = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.trade_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancel Message: This message is sent whenever an order on the book is modified as a result
-- of being canceled in whole or in part.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_cancel_message = {}

-- Size: Order Cancel Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_cancel_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_reference_number.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.canceled_shares.size

-- Display: Order Cancel Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference Number: Numeric
  index, order_reference_number = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_reference_number.dissect(buffer, index, packet, parent)

  -- Canceled Shares: Numeric
  index, canceled_shares = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.canceled_shares.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.order_cancel_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: This message is sent whenever an order on the book is executed in whole
-- or in part. The execution price is always equal to the limit price of the order as indicated in
-- the Add Order Message.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_executed_message = {}

-- Size: Order Executed Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_executed_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_reference_number.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.executed_shares.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.match_number.size

-- Display: Order Executed Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference Number: Numeric
  index, order_reference_number = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_reference_number.dissect(buffer, index, packet, parent)

  -- Executed Shares: Numeric
  index, executed_shares = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.executed_shares.dissect(buffer, index, packet, parent)

  -- Match Number: Numeric
  index, match_number = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.order_executed_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Message: An Add Order Message indicates that a new order has been accepted by the
-- NASDAQ system and added onto the displayable book. It includes a day-unique Order Reference
-- Number assigned by NASDAQ to the order. The Add Order message is a variable length message, 42 or
-- 46 bytes: the MMID field is present only if the Display field equals "A" (attributed).

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.add_order_message = {}

-- Size: Add Order Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.add_order_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_reference_number.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.side.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.shares.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.price.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.display.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.mmid.size

-- Display: Add Order Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference Number: Numeric
  index, order_reference_number = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_reference_number.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.side.dissect(buffer, index, packet, parent)

  -- Shares: Numeric
  index, shares = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.shares.dissect(buffer, index, packet, parent)

  -- Stock: Alpha
  index, stock = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.price.dissect(buffer, index, packet, parent)

  -- Display: Alpha
  index, display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.display.dissect(buffer, index, packet, parent)

  -- Mmid: Alpha
  index, mmid = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.mmid.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.add_order_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: System Event Messages signal events that affect the entire NASDAQ system.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.system_event_message = {}

-- Size: System Event Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.system_event_message.size =
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.event_code.size

-- Display: System Event Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Event Code: Alpha
  index, event_code = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.payload = {}

-- Dispatch: Payload
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.payload.dispatch = {
  ["S"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.system_event_message.dissect,
  ["A"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.add_order_message.dissect,
  ["E"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_executed_message.dissect,
  ["X"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_cancel_message.dissect,
  ["P"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.trade_message.dissect,
  ["B"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.broken_trade_message.dissect,
  ["H"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halt_status_message.dissect,
}

-- Dissect: Payload
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_header = {}

-- Size: Message Header
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_header.size =
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.timestamp.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_type.size

-- Display: Message Header
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Ascii String
  index, timestamp = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.timestamp.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 7 values
  index, message_type = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.message_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Data: Mold Udp message data

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_data = {}

-- Calculate size of: Message Data
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_data.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_header.size

  -- Parse runtime size of: Payload
  local message_length = buffer(offset + index - 11, 2):le_uint()
  index = index + message_length - 9

  return index
end

-- Display: Message Data
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Data
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 7 branches
  index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message Data
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.message_data, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_data.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp end of session

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.end_of_session = {}

-- Display: End Of Session
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Message Body: Branch

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_body = {}

-- Dispatch: Message Body
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_body.dispatch = {
  [0] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.end_of_session.dissect,
}

-- Dissect: Message Body
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_body.dissect = function(buffer, offset, packet, parent, message_length)
  local dissect = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_body.dispatch[message_length]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Message Data
  return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_data.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Message

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message = {}

-- Read runtime size of: Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):le_uint()

  return message_length + 2
end

-- Display: Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_nsmequities_totalview_asciiitch_v2_0_a.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.message_sequence_number, UInt64.new(nasdaq_nsmequities_totalview_asciiitch_v2_0_a.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_length.dissect(buffer, index, packet, parent)

  -- Message Body: Runtime Type with 2 branches
  index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_body.dissect(buffer, index, packet, parent, message_length)

  return index
end

-- Dissect: Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.message, buffer(offset, 0))
    local current = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Mold Udp heartbeat

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.heartbeat = {}

-- Display: Heartbeat
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.messages = {}

-- Dispatch: Messages
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.messages.dispatch = {
  [0] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.heartbeat.dissect,
}

-- Dissect: Messages
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 2):le_uint()

    -- Runtime Size Of: Message
    local size_of_message = message_length + 2

    -- Message: Struct of 2 fields
    offset = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)

    -- End Of Session: the session ends here, nothing in the packet may follow it
    if message_length == 0 then
      if offset < buffer:len() then
        parent:add_tvb_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.message_after_end_of_session, buffer(offset), "Message after the end of session: "..(buffer:len() - offset).." bytes follow it")
      elseif message_index < message_count then
        parent:add_proto_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.message_after_end_of_session, "Message after the end of session: count states "..(message_count - message_index).." more")
      end
      break
    end
  end
end

-- ***********************************************************************
-- Packet Header

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.packet_header = {}

-- Size: Packet Header
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.packet_header.size =
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.session.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequence_number.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_count.size

-- Display: Packet Header
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Udp Packet

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.packet = {}

-- Verify required size of Udp packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nsmequities_totalview_asciiitch_v2_0_a.packet_header.size
end

-- Dissect Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):le_uint()

  -- Messages: Runtime Type with 2 branches
  index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end

-- ***********************************************************************
-- Sequenced Message: Branch

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_message = {}

-- Dispatch: Sequenced Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_message.dispatch = {
  ["S"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.system_event_message.dissect,
  ["A"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.add_order_message.dissect,
  ["E"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_executed_message.dissect,
  ["X"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.order_cancel_message.dissect,
  ["P"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.trade_message.dissect,
  ["B"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.broken_trade_message.dissect,
  ["H"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.stock_halt_status_message.dissect,
}

-- Dissect: Sequenced Message
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_message.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_message.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Message Header: Time and type carried ahead of every sequenced Itch message

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_message_header = {}

-- Size: Sequenced Message Header
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_message_header.size =
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.timestamp.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_type.size

-- Display: Sequenced Message Header
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Message Header
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: 8 Byte Ascii String
  index, timestamp = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.timestamp.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 7 values
  index, message_type = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequenced Message Header
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.sequenced_message_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_data_packet = {}

-- Calculate size of: Sequenced Data Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_data_packet.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_message_header.size

  -- Calculate runtime size of Sequenced Message field
  local sequenced_message_offset = offset + index
  local sequenced_message_type = buffer(sequenced_message_offset - 1, 1):string()
  index = index + nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_message.size(buffer, sequenced_message_offset, sequenced_message_type)

  return index
end

-- Display: Sequenced Data Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_data_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequenced Message Header: Struct of 2 fields
  index, sequenced_message_header = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Sequenced Message: Runtime Type with 7 branches
  index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_message.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Sequenced Data Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_data_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.sequenced_data_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_data_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_data_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_data_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupTcp server sends this packet in response to an invalid Login
-- Request Packet from the client.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_rejected_packet = {}

-- Size: Login Rejected Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_rejected_packet.size =
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.reject_reason_code.size

-- Display: Login Rejected Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String
  index, reject_reason_code = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.login_rejected_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupTcp server sends a Login Accepted Packet in response to receiving
-- a valid Login Request from the client.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_accepted_packet = {}

-- Size: Login Accepted Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_accepted_packet.size =
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.accepted_session.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.accepted_sequence_number.size

-- Display: Login Accepted Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 10 Byte Ascii String
  index, accepted_sequence_number = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.accepted_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Accepted Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.login_accepted_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.debug_packet = {}

-- Calculate size of: Debug Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Remaining size of: Text
  index = index + ((buffer:len() - (offset + index)) - 1)

  return index
end

-- Display: Debug Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Runtime Size Of: Text
  local size_of_text = buffer:len() - index - 1

  -- Text: 0 Byte Ascii String
  index, text = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.text.dissect(buffer, index, packet, parent, size_of_text)

  return index
end

-- Dissect: Debug Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.debug_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_payload = {}

-- Dispatch: Server Payload
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_payload.dispatch = {
  ["+"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.debug_packet.dissect,
  ["A"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_accepted_packet.dissect,
  ["J"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_rejected_packet.dissect,
  ["S"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.sequenced_data_packet.dissect,
}

-- Dissect: Server Payload
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: SoupTcp Packet Header sent by the server

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_header = {}

-- Size: Server Packet Header
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_header.size =
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_type.size

-- Display: Server Packet Header
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Server Packet Type: 1 Byte Ascii String Enum with 5 values
  index, server_packet_type = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.server_packet_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Frame: One SoupTcp packet sent by the server, closed by a line feed

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_frame = {}

-- Display: Server Frame
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Frame
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_frame.fields = function(buffer, offset, packet, parent, size_of_server_frame)
  local index = offset

  -- Server Packet Header: Struct of 1 fields
  index, server_packet_header = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 4 branches
  index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  -- Soup Lf: 1 Byte Unsigned Fixed Width Integer Static
  index, soup_lf = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.soup_lf.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Frame
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_frame.dissect = function(buffer, offset, packet, parent, size_of_server_frame)
  local index = offset + size_of_server_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.server_frame, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_frame.fields, bounded, offset, packet, parent, size_of_server_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.undecoded, "Server Frame does not decode within its "..size_of_server_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Frame reads "..(failure - offset).." of its "..size_of_server_frame.." bytes")
    end
    tree.set_len(parent, size_of_server_frame)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_frame.fields, bounded, offset, packet, parent, size_of_server_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.undecoded, "Server Frame does not decode within its "..size_of_server_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Frame reads "..(failure - offset).." of its "..size_of_server_frame.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Frame
local server_frame_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- A message runs to the first terminator byte: scan for it
  local terminator = 10
  local current = 0
  while current < remaining and buffer(index + current, 1):uint() ~= terminator do
    current = current + 1
  end

  -- The terminator is not in the bytes available yet: ask for one more segment
  if current >= remaining then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- The message includes the terminator byte it ends on
  current = current + 1

  return remaining, current
end

-- ***********************************************************************
-- Server Packet: SoupTcp Packet

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet = {}

-- Verify required size of Tcp packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet_header.size
end

-- Dissect Server Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Server Frame
  local end_of_payload = buffer:len()

  -- Server Frame: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_frame = server_frame_bytes_remaining(buffer, index, end_of_payload)

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_frame):tvb()
      index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_frame.dissect(frame, index, packet, parent, size_of_server_frame)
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
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server. These messages are not sequenced and
-- may be lost in the event of a socket failure.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.unsequenced_data_packet = {}

-- Calculate size of: Unsequenced Data Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.unsequenced_data_packet.size = function(buffer, offset)
  local index = 0

  -- Remaining size of: Unsequenced Message
  index = index + ((buffer:len() - (offset + index)) - 1)

  return index
end

-- Display: Unsequenced Data Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.unsequenced_data_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Runtime Size Of: Unsequenced Message
  local size_of_unsequenced_message = buffer:len() - index - 1

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.unsequenced_message.dissect(buffer, index, packet, parent, size_of_unsequenced_message)

  return index
end

-- Dissect: Unsequenced Data Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.unsequenced_data_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.unsequenced_data_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.unsequenced_data_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.unsequenced_data_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupTcp client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server.

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_request_packet = {}

-- Size: Login Request Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_request_packet.size =
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.username.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.password.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.requested_session.size + 
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.requested_sequence_number.size

-- Display: Login Request Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 10 Byte Ascii String
  index, requested_sequence_number = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.login_request_packet, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_payload = {}

-- Dispatch: Client Payload
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_payload.dispatch = {
  ["+"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.debug_packet.dissect,
  ["L"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.login_request_packet.dissect,
  ["U"] = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.unsequenced_data_packet.dissect,
}

-- Dissect: Client Payload
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: SoupTcp Packet Header sent by the client

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_header = {}

-- Size: Client Packet Header
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_header.size =
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_type.size

-- Display: Client Packet Header
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.client_packet_header, buffer(offset, 0))
    local index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Frame: One SoupTcp packet sent by the client, closed by a line feed

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_frame = {}

-- Display: Client Frame
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_frame.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Frame
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_frame.fields = function(buffer, offset, packet, parent, size_of_client_frame)
  local index = offset

  -- Client Packet Header: Struct of 1 fields
  index, client_packet_header = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 3 branches
  index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  -- Soup Lf: 1 Byte Unsigned Fixed Width Integer Static
  index, soup_lf = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.soup_lf.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Frame
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_frame.dissect = function(buffer, offset, packet, parent, size_of_client_frame)
  local index = offset + size_of_client_frame

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.fields.client_frame, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_frame.fields, bounded, offset, packet, parent, size_of_client_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.undecoded, "Client Frame does not decode within its "..size_of_client_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Frame reads "..(failure - offset).." of its "..size_of_client_frame.." bytes")
    end
    tree.set_len(parent, size_of_client_frame)
    local display = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_frame.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_frame.fields, bounded, offset, packet, parent, size_of_client_frame)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.undecoded, "Client Frame does not decode within its "..size_of_client_frame.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Frame reads "..(failure - offset).." of its "..size_of_client_frame.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Frame
local client_frame_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- A message runs to the first terminator byte: scan for it
  local terminator = 10
  local current = 0
  while current < remaining and buffer(index + current, 1):uint() ~= terminator do
    current = current + 1
  end

  -- The terminator is not in the bytes available yet: ask for one more segment
  if current >= remaining then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- The message includes the terminator byte it ends on
  current = current + 1

  return remaining, current
end

-- ***********************************************************************
-- Client Packet: SoupTcp Packet

nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet = {}

-- Verify required size of Tcp packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet_header.size
end

-- Dissect Client Packet
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Frame
  local end_of_payload = buffer:len()

  -- Client Frame: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_frame = client_frame_bytes_remaining(buffer, index, end_of_payload)

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_frame):tvb()
      index = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_frame.dissect(frame, index, packet, parent, size_of_client_frame)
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
function omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.init()
end

-- Connection roles for Nasdaq NsmEquities TotalView AsciiItch 2.0.a: Client is the initiator, Server is the acceptor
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
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.role = function(packet, buffer)
  if omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.acceptor_port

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

  if omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.prefs.swap_sides then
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
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nasdaq NsmEquities TotalView AsciiItch 2.0.a
function omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.name

  if packet.port_type == 2 then
    local role = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.role(packet, buffer)

    if role == "initiator" then
      -- Dissect protocol
      local protocol = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a, buffer(), omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.description, "("..buffer:len().." Bytes)")
      return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet.dissect(buffer, packet, protocol)
    end

    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a, buffer(), omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.description, "("..buffer:len().." Bytes)")
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet.dissect(buffer, packet, protocol)
  end

  if packet.port_type == 3 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a, buffer(), omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.description, "("..buffer:len().." Bytes)")
    return nasdaq_nsmequities_totalview_asciiitch_v2_0_a.packet.dissect(buffer, packet, protocol)
  end
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet.fingerprint = function(buffer)
  if buffer:len() < 1 then
    return false
  end

  local client_packet_type = buffer(0, 1):string()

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

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet.fingerprint = function(buffer)
  if buffer:len() < 1 then
    return false
  end

  local server_packet_type = buffer(0, 1):string()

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

  -- Sequenced Data Packet: carries the application messages, which tell this protocol from others sharing the session framing
  if server_packet_type == "S" then
    if buffer:len() < 10 then
      return false
    end

    local message_type = buffer(9, 1):string()

    -- System Event Message
    if message_type == "S" then
      return true
    end

    -- Add Order Message
    if message_type == "A" then
      return true
    end

    -- Order Executed Message
    if message_type == "E" then
      return true
    end

    -- Order Cancel Message
    if message_type == "X" then
      return true
    end

    -- Trade Message
    if message_type == "P" then
      return true
    end

    -- Broken Trade Message
    if message_type == "B" then
      return true
    end

    -- Stock Halt Status Message
    if message_type == "H" then
      return true
    end

    return false
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NsmEquities TotalView AsciiItch 2.0.a (Tcp)
local function omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nasdaq_nsmequities_totalview_asciiitch_v2_0_a.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a
  omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NsmEquities TotalView AsciiItch 2.0.a (Tcp)
local function omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nasdaq_nsmequities_totalview_asciiitch_v2_0_a.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a
  omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NsmEquities TotalView AsciiItch 2.0.a (Udp)
local function omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nsmequities_totalview_asciiitch_v2_0_a.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a
  omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NsmEquities TotalView AsciiItch 2.0.a (Tcp): apply the heuristic of the sender's connection role
local function omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a_tcp_heuristic(buffer, packet, parent)
  local role = nasdaq_nsmequities_totalview_asciiitch_v2_0_a.role(packet)
  local initiator = omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a_tcp_initiator_heuristic
  local acceptor = omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nasdaq_nsmequities_totalview_asciiitch_v2_0_a.swap(packet)

  return false
end

-- Register Heuristics for Nasdaq NsmEquities TotalView AsciiItch 2.0.a
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a:register_heuristic("tcp", omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a_tcp_heuristic)
omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a:register_heuristic("udp", omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a_udp_heuristic)

-- Register Nasdaq NsmEquities TotalView AsciiItch 2.0.a for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a)

-- Register Nasdaq NsmEquities TotalView AsciiItch 2.0.a for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_nsmequities_totalview_asciiitch_v2_0_a)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 2.0.a
--   Date: Thursday, February 15, 2007
--   Specification: Nasdaq TotalView ITCH.pdf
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
