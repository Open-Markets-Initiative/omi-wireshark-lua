-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Imperative IntelligentCross Snapshot Aspen 1.08 Protocol
local omi_imperative_intelligentcross_snapshot_aspen_v1_08 = Proto("Omi.Imperative.IntelligentCross.Snapshot.Aspen.v1.08", "Imperative IntelligentCross Snapshot Aspen 1.08")

-- Protocol table
local imperative_intelligentcross_snapshot_aspen_v1_08 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Imperative IntelligentCross Snapshot Aspen 1.08 Fields
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.client_message_type = ProtoField.new("Client Message Type", "imperative.intelligentcross.snapshot.aspen.v1.08.clientmessagetype", ftypes.STRING, nil, nil, nil, "Code identifying the TCPOut message sent by the client")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.event = ProtoField.new("Event", "imperative.intelligentcross.snapshot.aspen.v1.08.event", ftypes.STRING, nil, nil, nil, "Event Values")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.execution_id = ProtoField.new("Execution Id", "imperative.intelligentcross.snapshot.aspen.v1.08.executionid", ftypes.UINT64, nil, nil, nil, "Market Issued Unique Execution ID")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.feed_identifier = ProtoField.new("Feed Identifier", "imperative.intelligentcross.snapshot.aspen.v1.08.feedidentifier", ftypes.STRING, nil, nil, nil, "Unique code for feed")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.info = ProtoField.new("Info", "imperative.intelligentcross.snapshot.aspen.v1.08.info", ftypes.STRING, nil, nil, nil, "optional text")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.length = ProtoField.new("Length", "imperative.intelligentcross.snapshot.aspen.v1.08.length", ftypes.UINT16, nil, nil, nil, "Length of the message, this field included")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.listing_market = ProtoField.new("Listing Market", "imperative.intelligentcross.snapshot.aspen.v1.08.listingmarket", ftypes.STRING, nil, nil, nil, "Code identifying the primary listing market")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.login_sequence = ProtoField.new("Login Sequence", "imperative.intelligentcross.snapshot.aspen.v1.08.loginsequence", ftypes.UINT64, nil, nil, nil, "Requested starting sequence, or with Successful Login the sequence number of the next Binary Data message, in ASCII; 0 starts at the latest message and a snapshot connection must specify 1")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.market_day_identifier = ProtoField.new("Market Day Identifier", "imperative.intelligentcross.snapshot.aspen.v1.08.marketdayidentifier", ftypes.UINT32, nil, nil, nil, "Unique identifier for trading day")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.message_type = ProtoField.new("Message Type", "imperative.intelligentcross.snapshot.aspen.v1.08.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying the IQX message the Binary Data message carries")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.order_id = ProtoField.new("Order Id", "imperative.intelligentcross.snapshot.aspen.v1.08.orderid", ftypes.UINT64, nil, nil, nil, "Market Issued Unique Order ID")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.pass = ProtoField.new("Pass", "imperative.intelligentcross.snapshot.aspen.v1.08.pass", ftypes.STRING, nil, nil, nil, "Password")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.price = ProtoField.new("Price", "imperative.intelligentcross.snapshot.aspen.v1.08.price", ftypes.DOUBLE, nil, nil, nil, "Price -6 implied decimals")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.reason_code = ProtoField.new("Reason Code", "imperative.intelligentcross.snapshot.aspen.v1.08.reasoncode", ftypes.STRING, nil, nil, nil, "Reject Reason")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.reserved_1 = ProtoField.new("Reserved 1", "imperative.intelligentcross.snapshot.aspen.v1.08.reserved1", ftypes.STRING, nil, nil, nil, "Reserved for future use")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.reserved_2 = ProtoField.new("Reserved 2", "imperative.intelligentcross.snapshot.aspen.v1.08.reserved2", ftypes.STRING, nil, nil, nil, "Reserved for future use")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.reserved_4 = ProtoField.new("Reserved 4", "imperative.intelligentcross.snapshot.aspen.v1.08.reserved4", ftypes.STRING, nil, nil, nil, "Reserved for future use")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.round_lot_size = ProtoField.new("Round Lot Size", "imperative.intelligentcross.snapshot.aspen.v1.08.roundlotsize", ftypes.UINT32, nil, nil, nil, "size of one round lot")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.sequence = ProtoField.new("Sequence", "imperative.intelligentcross.snapshot.aspen.v1.08.sequence", ftypes.UINT64, nil, nil, nil, "Sequence number of the IQX multicast output feed corresponding to the last message sent, the previous message to this one, where this snapshot ends")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.server_message_type = ProtoField.new("Server Message Type", "imperative.intelligentcross.snapshot.aspen.v1.08.servermessagetype", ftypes.STRING, nil, nil, nil, "Code identifying the TCPOut message sent by the server")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.shares = ProtoField.new("Shares", "imperative.intelligentcross.snapshot.aspen.v1.08.shares", ftypes.UINT32, nil, nil, nil, "Qty")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.shares_canceled = ProtoField.new("Shares Canceled", "imperative.intelligentcross.snapshot.aspen.v1.08.sharescanceled", ftypes.UINT32, nil, nil, nil, "Number of shares cancelled")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.side = ProtoField.new("Side", "imperative.intelligentcross.snapshot.aspen.v1.08.side", ftypes.STRING, nil, nil, nil, "'B'/'S'")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.state = ProtoField.new("State", "imperative.intelligentcross.snapshot.aspen.v1.08.state", ftypes.STRING, nil, nil, nil, "State Values")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.symbol = ProtoField.new("Symbol", "imperative.intelligentcross.snapshot.aspen.v1.08.symbol", ftypes.STRING, nil, nil, nil, "Stock Symbol")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.symbol_id = ProtoField.new("Symbol Id", "imperative.intelligentcross.snapshot.aspen.v1.08.symbolid", ftypes.UINT16, nil, nil, nil, "Symbol Index")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.timestamp_utc = ProtoField.new("Timestamp", "imperative.intelligentcross.snapshot.aspen.v1.08.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Nanoseconds Since Epoch (UTC)")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.timestamp = ProtoField.new("Timestamp", "imperative.intelligentcross.snapshot.aspen.v1.08.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Nanoseconds Since Epoch (UTC)")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.user = ProtoField.new("User", "imperative.intelligentcross.snapshot.aspen.v1.08.user", ftypes.STRING, nil, nil, nil, "Username")

-- Imperative IntelligentCross Snapshot Aspen 1.08 Framing
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.binary_data_message = ProtoField.new("Binary Data Message", "imperative.intelligentcross.snapshot.aspen.v1.08.binarydatamessage", ftypes.STRING, nil, nil, nil, "Carries one IQX feed message, or the End of Snapshot message, after its three byte header")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.client_packet = ProtoField.new("Client Packet", "imperative.intelligentcross.snapshot.aspen.v1.08.clientpacket", ftypes.STRING, nil, nil, nil, "TCPOut message sent by the client")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.client_packet_header = ProtoField.new("Client Packet Header", "imperative.intelligentcross.snapshot.aspen.v1.08.clientpacketheader", ftypes.STRING, nil, nil, nil, "Header of a TCPOut message sent by the client")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.server_packet = ProtoField.new("Server Packet", "imperative.intelligentcross.snapshot.aspen.v1.08.serverpacket", ftypes.STRING, nil, nil, nil, "TCPOut message sent by the server")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.server_packet_header = ProtoField.new("Server Packet Header", "imperative.intelligentcross.snapshot.aspen.v1.08.serverpacketheader", ftypes.STRING, nil, nil, nil, "Header of a TCPOut message sent by the server")

-- Imperative IntelligentCross Snapshot 1.08 Session Messages
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.end_of_snapshot_message = ProtoField.new("End Of Snapshot Message", "imperative.intelligentcross.snapshot.aspen.v1.08.endofsnapshotmessage", ftypes.STRING, nil, nil, nil, "Sent once the snapshot has completed")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.login_message = ProtoField.new("Login Message", "imperative.intelligentcross.snapshot.aspen.v1.08.loginmessage", ftypes.STRING, nil, nil, nil, "The client must login to the server before it will receive data")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.login_reject_message = ProtoField.new("Login Reject Message", "imperative.intelligentcross.snapshot.aspen.v1.08.loginrejectmessage", ftypes.STRING, nil, nil, nil, "Sent by the server when the login is rejected")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.successful_login_message = ProtoField.new("Successful Login Message", "imperative.intelligentcross.snapshot.aspen.v1.08.successfulloginmessage", ftypes.STRING, nil, nil, nil, "Sent by the server when the login succeeds")

-- Imperative IntelligentCross Snapshot 1.08 Application Messages
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.market_event_message = ProtoField.new("Market Event Message", "imperative.intelligentcross.snapshot.aspen.v1.08.marketeventmessage", ftypes.STRING, nil, nil, nil, "This message appears on all quote channels and indicates the beginning of a spin message cycle")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.new_order_add_message = ProtoField.new("New Order Add Message", "imperative.intelligentcross.snapshot.aspen.v1.08.neworderaddmessage", ftypes.STRING, nil, nil, nil, "New Order Add")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.order_cancel_all_message = ProtoField.new("Order Cancel All Message", "imperative.intelligentcross.snapshot.aspen.v1.08.ordercancelallmessage", ftypes.STRING, nil, nil, nil, "Order Cancel All")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.order_executed_message = ProtoField.new("Order Executed Message", "imperative.intelligentcross.snapshot.aspen.v1.08.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "Sent when a visible order is executed")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.order_partial_cancel_message = ProtoField.new("Order Partial Cancel Message", "imperative.intelligentcross.snapshot.aspen.v1.08.orderpartialcancelmessage", ftypes.STRING, nil, nil, nil, "Order Partial Cancel")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.order_updated_message = ProtoField.new("Order Updated Message", "imperative.intelligentcross.snapshot.aspen.v1.08.orderupdatedmessage", ftypes.STRING, nil, nil, nil, "Order Updated")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.symbol_information_message = ProtoField.new("Symbol Information Message", "imperative.intelligentcross.snapshot.aspen.v1.08.symbolinformationmessage", ftypes.STRING, nil, nil, nil, "Symbol Information")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.symbol_state_message = ProtoField.new("Symbol State Message", "imperative.intelligentcross.snapshot.aspen.v1.08.symbolstatemessage", ftypes.STRING, nil, nil, nil, "Symbol State")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_imperative_intelligentcross_snapshot_aspen_v1_08.experts.not_a_number = ProtoExpert.new("imperative.intelligentcross.snapshot.aspen.v1.08.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_imperative_intelligentcross_snapshot_aspen_v1_08.experts.length_too_small = ProtoExpert.new("imperative.intelligentcross.snapshot.aspen.v1.08.lengthtoosmall", "Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Imperative IntelligentCross Snapshot Aspen 1.08 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
imperative_intelligentcross_snapshot_aspen_v1_08.timestamp_format = 3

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

-- Imperative IntelligentCross Snapshot Aspen 1.08 Element Dissection Options
show.structs = true
show.headers = true
show.session_messages = true
show.application_messages = true

-- Register Imperative IntelligentCross Snapshot Aspen 1.08 Show Options
omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")

omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.show_application_messages then
    show.application_messages = omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.show_application_messages
  end
  if show.headers ~= omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.show_headers then
    show.headers = omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.show_headers
  end
  if show.session_messages ~= omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.show_session_messages then
    show.session_messages = omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.show_session_messages
  end
  if show.structs ~= omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.show_structs then
    show.structs = omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.show_structs
  end
  if imperative_intelligentcross_snapshot_aspen_v1_08.timestamp_format ~= omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.timestamp_format then
    imperative_intelligentcross_snapshot_aspen_v1_08.timestamp_format = omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.timestamp_format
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


-----------------------------------------------------------------------
-- Imperative IntelligentCross Snapshot Aspen 1.08 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Client Message Type: Code identifying the TCPOut message sent by the client

imperative_intelligentcross_snapshot_aspen_v1_08.client_message_type = {}

-- Size: Client Message Type
imperative_intelligentcross_snapshot_aspen_v1_08.client_message_type.size = 1

-- Parse: Client Message Type
imperative_intelligentcross_snapshot_aspen_v1_08.client_message_type.parse = TvbRange.string

-- Display: Client Message Type
imperative_intelligentcross_snapshot_aspen_v1_08.client_message_type.labels = {
  ["L"] = "Client Message Type: Login (L)",
  ["R"] = "Client Message Type: Heartbeat (R)",
}

imperative_intelligentcross_snapshot_aspen_v1_08.client_message_type.display = function(value)
  return imperative_intelligentcross_snapshot_aspen_v1_08.client_message_type.labels[value] or "Client Message Type: Unknown("..value..")"
end

-- Dissect: Client Message Type
imperative_intelligentcross_snapshot_aspen_v1_08.client_message_type.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.client_message_type.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_snapshot_aspen_v1_08.client_message_type.parse(range)
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.client_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.client_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event: Event Values

imperative_intelligentcross_snapshot_aspen_v1_08.event = {}

-- Size: Event
imperative_intelligentcross_snapshot_aspen_v1_08.event.size = 1

-- Parse: Event
imperative_intelligentcross_snapshot_aspen_v1_08.event.parse = TvbRange.string

-- Display: Event
imperative_intelligentcross_snapshot_aspen_v1_08.event.labels = {
  ["O"] = "Event: Start Of Session (O)",
  ["S"] = "Event: Market Accepting Orders (S)",
  ["Q"] = "Event: Market Open For Trading (Q)",
  ["E"] = "Event: Market Trading Ended For Day (E)",
  ["C"] = "Event: End Of Session (C)",
}

imperative_intelligentcross_snapshot_aspen_v1_08.event.display = function(value)
  return imperative_intelligentcross_snapshot_aspen_v1_08.event.labels[value] or "Event: Unknown("..value..")"
end

-- Dissect: Event
imperative_intelligentcross_snapshot_aspen_v1_08.event.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.event.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_snapshot_aspen_v1_08.event.parse(range)
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Id: Market Issued Unique Execution ID

imperative_intelligentcross_snapshot_aspen_v1_08.execution_id = {}

-- Size: Execution Id
imperative_intelligentcross_snapshot_aspen_v1_08.execution_id.size = 8

-- Parse: Execution Id
imperative_intelligentcross_snapshot_aspen_v1_08.execution_id.parse = TvbRange.le_uint64

-- Display: Execution Id
imperative_intelligentcross_snapshot_aspen_v1_08.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
imperative_intelligentcross_snapshot_aspen_v1_08.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.execution_id.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_snapshot_aspen_v1_08.execution_id.parse(range)
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Feed Identifier: Unique code for feed

imperative_intelligentcross_snapshot_aspen_v1_08.feed_identifier = {}

-- Size: Feed Identifier
imperative_intelligentcross_snapshot_aspen_v1_08.feed_identifier.size = 1

-- Parse: Feed Identifier
imperative_intelligentcross_snapshot_aspen_v1_08.feed_identifier.parse = TvbRange.string

-- Display: Feed Identifier
imperative_intelligentcross_snapshot_aspen_v1_08.feed_identifier.display = function(value)
  return "Feed Identifier: "..value
end

-- Dissect: Feed Identifier
imperative_intelligentcross_snapshot_aspen_v1_08.feed_identifier.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.feed_identifier.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_snapshot_aspen_v1_08.feed_identifier.parse(range)
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.feed_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.feed_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Info: optional text

imperative_intelligentcross_snapshot_aspen_v1_08.info = {}

-- Size: Info
imperative_intelligentcross_snapshot_aspen_v1_08.info.size = 4

-- Display: Info
imperative_intelligentcross_snapshot_aspen_v1_08.info.display = function(value)
  return "Info: "..value
end

-- Dissect: Info
imperative_intelligentcross_snapshot_aspen_v1_08.info.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.info.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.info.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.info, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of the message, this field included

imperative_intelligentcross_snapshot_aspen_v1_08.length = {}

-- Size: Length
imperative_intelligentcross_snapshot_aspen_v1_08.length.size = 2

-- Parse: Length
imperative_intelligentcross_snapshot_aspen_v1_08.length.parse = TvbRange.le_uint

-- Display: Length
imperative_intelligentcross_snapshot_aspen_v1_08.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
imperative_intelligentcross_snapshot_aspen_v1_08.length.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.length.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_snapshot_aspen_v1_08.length.parse(range)
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Listing Market: Code identifying the primary listing market

imperative_intelligentcross_snapshot_aspen_v1_08.listing_market = {}

-- Size: Listing Market
imperative_intelligentcross_snapshot_aspen_v1_08.listing_market.size = 1

-- Parse: Listing Market
imperative_intelligentcross_snapshot_aspen_v1_08.listing_market.parse = TvbRange.string

-- Display: Listing Market
imperative_intelligentcross_snapshot_aspen_v1_08.listing_market.labels = {
  ["N"] = "Listing Market: Nyse (N)",
  ["Q"] = "Listing Market: Nasdaq (Q)",
  ["P"] = "Listing Market: Arca (P)",
  ["Z"] = "Listing Market: Bats Z (Z)",
  ["A"] = "Listing Market: Amex (A)",
  ["V"] = "Listing Market: Iex (V)",
  ["F"] = "Listing Market: Txse (F)",
  ["M"] = "Listing Market: Xchi (M)",
  ["B"] = "Listing Market: Xbox (B)",
}

imperative_intelligentcross_snapshot_aspen_v1_08.listing_market.display = function(value)
  return imperative_intelligentcross_snapshot_aspen_v1_08.listing_market.labels[value] or "Listing Market: Unknown("..value..")"
end

-- Dissect: Listing Market
imperative_intelligentcross_snapshot_aspen_v1_08.listing_market.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.listing_market.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_snapshot_aspen_v1_08.listing_market.parse(range)
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.listing_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.listing_market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Login Sequence: Requested starting sequence, or with Successful Login the sequence number of the
-- next Binary Data message, in ASCII; 0 starts at the latest message and a snapshot connection must
-- specify 1

imperative_intelligentcross_snapshot_aspen_v1_08.login_sequence = {}

-- Size: Login Sequence
imperative_intelligentcross_snapshot_aspen_v1_08.login_sequence.size = 20

-- Display: Login Sequence
imperative_intelligentcross_snapshot_aspen_v1_08.login_sequence.display = function(value)
  return "Login Sequence: "..value
end

-- Dissect: Login Sequence
imperative_intelligentcross_snapshot_aspen_v1_08.login_sequence.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.login_sequence.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.login_sequence, range, value, "Login Sequence: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.login_sequence, range, value, "Login Sequence: Not Applicable")
    item:add_proto_expert_info(omi_imperative_intelligentcross_snapshot_aspen_v1_08.experts.not_a_number, "Login Sequence is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = imperative_intelligentcross_snapshot_aspen_v1_08.login_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.login_sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Day Identifier: Unique identifier for trading day

imperative_intelligentcross_snapshot_aspen_v1_08.market_day_identifier = {}

-- Size: Market Day Identifier
imperative_intelligentcross_snapshot_aspen_v1_08.market_day_identifier.size = 9

-- Display: Market Day Identifier
imperative_intelligentcross_snapshot_aspen_v1_08.market_day_identifier.display = function(value)
  return "Market Day Identifier: "..value
end

-- Dissect: Market Day Identifier
imperative_intelligentcross_snapshot_aspen_v1_08.market_day_identifier.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.market_day_identifier.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.market_day_identifier, range, value, "Market Day Identifier: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.market_day_identifier, range, value, "Market Day Identifier: Not Applicable")
    item:add_proto_expert_info(omi_imperative_intelligentcross_snapshot_aspen_v1_08.experts.not_a_number, "Market Day Identifier is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = imperative_intelligentcross_snapshot_aspen_v1_08.market_day_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.market_day_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying the IQX message the Binary Data message carries

imperative_intelligentcross_snapshot_aspen_v1_08.message_type = {}

-- Size: Message Type
imperative_intelligentcross_snapshot_aspen_v1_08.message_type.size = 1

-- Parse: Message Type
imperative_intelligentcross_snapshot_aspen_v1_08.message_type.parse = TvbRange.string

-- Display: Message Type
imperative_intelligentcross_snapshot_aspen_v1_08.message_type.labels = {
  ["X"] = "Message Type: End Of Snapshot Message (X)",
  ["A"] = "Message Type: Market Event Message (A)",
  ["B"] = "Message Type: Symbol Information Message (B)",
  ["C"] = "Message Type: Symbol State Message (C)",
  ["D"] = "Message Type: New Order Add Message (D)",
  ["F"] = "Message Type: Order Partial Cancel Message (F)",
  ["G"] = "Message Type: Order Cancel All Message (G)",
  ["H"] = "Message Type: Order Updated Message (H)",
  ["J"] = "Message Type: Order Executed Message (J)",
}

imperative_intelligentcross_snapshot_aspen_v1_08.message_type.display = function(value)
  return imperative_intelligentcross_snapshot_aspen_v1_08.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
imperative_intelligentcross_snapshot_aspen_v1_08.message_type.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.message_type.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_snapshot_aspen_v1_08.message_type.parse(range)
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Market Issued Unique Order ID

imperative_intelligentcross_snapshot_aspen_v1_08.order_id = {}

-- Size: Order Id
imperative_intelligentcross_snapshot_aspen_v1_08.order_id.size = 8

-- Parse: Order Id
imperative_intelligentcross_snapshot_aspen_v1_08.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
imperative_intelligentcross_snapshot_aspen_v1_08.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
imperative_intelligentcross_snapshot_aspen_v1_08.order_id.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.order_id.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_snapshot_aspen_v1_08.order_id.parse(range)
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pass: Password

imperative_intelligentcross_snapshot_aspen_v1_08.pass = {}

-- Size: Pass
imperative_intelligentcross_snapshot_aspen_v1_08.pass.size = 10

-- Display: Pass
imperative_intelligentcross_snapshot_aspen_v1_08.pass.display = function(value)
  return "Pass: "..value
end

-- Dissect: Pass
imperative_intelligentcross_snapshot_aspen_v1_08.pass.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.pass.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.pass.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.pass, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Price -6 implied decimals

imperative_intelligentcross_snapshot_aspen_v1_08.price = {}

-- Size: Price
imperative_intelligentcross_snapshot_aspen_v1_08.price.size = 8

-- Parse: Price
imperative_intelligentcross_snapshot_aspen_v1_08.price.parse = TvbRange.le_int64

-- Display: Price
imperative_intelligentcross_snapshot_aspen_v1_08.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
imperative_intelligentcross_snapshot_aspen_v1_08.price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Price
imperative_intelligentcross_snapshot_aspen_v1_08.price.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.price.size
  local range = buffer(offset, length)
  local raw = imperative_intelligentcross_snapshot_aspen_v1_08.price.parse(range)
  local value = imperative_intelligentcross_snapshot_aspen_v1_08.price.translate(raw)
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reason Code: Reject Reason

imperative_intelligentcross_snapshot_aspen_v1_08.reason_code = {}

-- Size: Reason Code
imperative_intelligentcross_snapshot_aspen_v1_08.reason_code.size = 1

-- Parse: Reason Code
imperative_intelligentcross_snapshot_aspen_v1_08.reason_code.parse = TvbRange.string

-- Display: Reason Code
imperative_intelligentcross_snapshot_aspen_v1_08.reason_code.labels = {
  ["A"] = "Reason Code: Invalid User Password (A)",
  ["B"] = "Reason Code: Invalid Sequence (B)",
  ["S"] = "Reason Code: Invalid Market Day Feed Id (S)",
}

imperative_intelligentcross_snapshot_aspen_v1_08.reason_code.display = function(value)
  return imperative_intelligentcross_snapshot_aspen_v1_08.reason_code.labels[value] or "Reason Code: Unknown("..value..")"
end

-- Dissect: Reason Code
imperative_intelligentcross_snapshot_aspen_v1_08.reason_code.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.reason_code.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_snapshot_aspen_v1_08.reason_code.parse(range)
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved for future use

imperative_intelligentcross_snapshot_aspen_v1_08.reserved_1 = {}

-- Size: Reserved 1
imperative_intelligentcross_snapshot_aspen_v1_08.reserved_1.size = 1

-- Parse: Reserved 1
imperative_intelligentcross_snapshot_aspen_v1_08.reserved_1.parse = TvbRange.string

-- Display: Reserved 1
imperative_intelligentcross_snapshot_aspen_v1_08.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
imperative_intelligentcross_snapshot_aspen_v1_08.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.reserved_1.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_snapshot_aspen_v1_08.reserved_1.parse(range)
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.reserved_1, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 2: Reserved for future use

imperative_intelligentcross_snapshot_aspen_v1_08.reserved_2 = {}

-- Size: Reserved 2
imperative_intelligentcross_snapshot_aspen_v1_08.reserved_2.size = 2

-- Display: Reserved 2
imperative_intelligentcross_snapshot_aspen_v1_08.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
imperative_intelligentcross_snapshot_aspen_v1_08.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.reserved_2.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.reserved_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Reserved for future use

imperative_intelligentcross_snapshot_aspen_v1_08.reserved_4 = {}

-- Size: Reserved 4
imperative_intelligentcross_snapshot_aspen_v1_08.reserved_4.size = 4

-- Display: Reserved 4
imperative_intelligentcross_snapshot_aspen_v1_08.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
imperative_intelligentcross_snapshot_aspen_v1_08.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.reserved_4.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.reserved_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: size of one round lot

imperative_intelligentcross_snapshot_aspen_v1_08.round_lot_size = {}

-- Size: Round Lot Size
imperative_intelligentcross_snapshot_aspen_v1_08.round_lot_size.size = 4

-- Parse: Round Lot Size
imperative_intelligentcross_snapshot_aspen_v1_08.round_lot_size.parse = TvbRange.le_uint

-- Display: Round Lot Size
imperative_intelligentcross_snapshot_aspen_v1_08.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
imperative_intelligentcross_snapshot_aspen_v1_08.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.round_lot_size.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_snapshot_aspen_v1_08.round_lot_size.parse(range)
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Sequence number of the IQX multicast output feed corresponding to the last message
-- sent, the previous message to this one, where this snapshot ends

imperative_intelligentcross_snapshot_aspen_v1_08.sequence = {}

-- Size: Sequence
imperative_intelligentcross_snapshot_aspen_v1_08.sequence.size = 8

-- Parse: Sequence
imperative_intelligentcross_snapshot_aspen_v1_08.sequence.parse = TvbRange.le_uint64

-- Display: Sequence
imperative_intelligentcross_snapshot_aspen_v1_08.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
imperative_intelligentcross_snapshot_aspen_v1_08.sequence.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.sequence.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_snapshot_aspen_v1_08.sequence.parse(range)
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Message Type: Code identifying the TCPOut message sent by the server

imperative_intelligentcross_snapshot_aspen_v1_08.server_message_type = {}

-- Size: Server Message Type
imperative_intelligentcross_snapshot_aspen_v1_08.server_message_type.size = 1

-- Parse: Server Message Type
imperative_intelligentcross_snapshot_aspen_v1_08.server_message_type.parse = TvbRange.string

-- Display: Server Message Type
imperative_intelligentcross_snapshot_aspen_v1_08.server_message_type.labels = {
  ["A"] = "Server Message Type: Successful Login (A)",
  ["J"] = "Server Message Type: Login Reject (J)",
  ["H"] = "Server Message Type: Heartbeat (H)",
  ["S"] = "Server Message Type: Binary Data (S)",
}

imperative_intelligentcross_snapshot_aspen_v1_08.server_message_type.display = function(value)
  return imperative_intelligentcross_snapshot_aspen_v1_08.server_message_type.labels[value] or "Server Message Type: Unknown("..value..")"
end

-- Dissect: Server Message Type
imperative_intelligentcross_snapshot_aspen_v1_08.server_message_type.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.server_message_type.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_snapshot_aspen_v1_08.server_message_type.parse(range)
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.server_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.server_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares: Qty

imperative_intelligentcross_snapshot_aspen_v1_08.shares = {}

-- Size: Shares
imperative_intelligentcross_snapshot_aspen_v1_08.shares.size = 4

-- Parse: Shares
imperative_intelligentcross_snapshot_aspen_v1_08.shares.parse = TvbRange.le_uint

-- Display: Shares
imperative_intelligentcross_snapshot_aspen_v1_08.shares.display = function(value)
  return "Shares: "..value
end

-- Dissect: Shares
imperative_intelligentcross_snapshot_aspen_v1_08.shares.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.shares.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_snapshot_aspen_v1_08.shares.parse(range)
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares Canceled: Number of shares cancelled

imperative_intelligentcross_snapshot_aspen_v1_08.shares_canceled = {}

-- Size: Shares Canceled
imperative_intelligentcross_snapshot_aspen_v1_08.shares_canceled.size = 4

-- Parse: Shares Canceled
imperative_intelligentcross_snapshot_aspen_v1_08.shares_canceled.parse = TvbRange.le_uint

-- Display: Shares Canceled
imperative_intelligentcross_snapshot_aspen_v1_08.shares_canceled.display = function(value)
  return "Shares Canceled: "..value
end

-- Dissect: Shares Canceled
imperative_intelligentcross_snapshot_aspen_v1_08.shares_canceled.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.shares_canceled.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_snapshot_aspen_v1_08.shares_canceled.parse(range)
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.shares_canceled.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.shares_canceled, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: 'B'/'S'

imperative_intelligentcross_snapshot_aspen_v1_08.side = {}

-- Size: Side
imperative_intelligentcross_snapshot_aspen_v1_08.side.size = 1

-- Parse: Side
imperative_intelligentcross_snapshot_aspen_v1_08.side.parse = TvbRange.string

-- Display: Side
imperative_intelligentcross_snapshot_aspen_v1_08.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
}

imperative_intelligentcross_snapshot_aspen_v1_08.side.display = function(value)
  return imperative_intelligentcross_snapshot_aspen_v1_08.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
imperative_intelligentcross_snapshot_aspen_v1_08.side.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.side.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_snapshot_aspen_v1_08.side.parse(range)
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- State: State Values

imperative_intelligentcross_snapshot_aspen_v1_08.state = {}

-- Size: State
imperative_intelligentcross_snapshot_aspen_v1_08.state.size = 1

-- Parse: State
imperative_intelligentcross_snapshot_aspen_v1_08.state.parse = TvbRange.string

-- Display: State
imperative_intelligentcross_snapshot_aspen_v1_08.state.labels = {
  ["I"] = "State: Matching Inactive (I)",
  ["A"] = "State: Matching Active (A)",
  ["D"] = "State: Disabled (D)",
  ["E"] = "State: Enabled (E)",
}

imperative_intelligentcross_snapshot_aspen_v1_08.state.display = function(value)
  return imperative_intelligentcross_snapshot_aspen_v1_08.state.labels[value] or "State: Unknown("..value..")"
end

-- Dissect: State
imperative_intelligentcross_snapshot_aspen_v1_08.state.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.state.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_snapshot_aspen_v1_08.state.parse(range)
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Stock Symbol

imperative_intelligentcross_snapshot_aspen_v1_08.symbol = {}

-- Size: Symbol
imperative_intelligentcross_snapshot_aspen_v1_08.symbol.size = 11

-- Display: Symbol
imperative_intelligentcross_snapshot_aspen_v1_08.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
imperative_intelligentcross_snapshot_aspen_v1_08.symbol.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Id: Symbol Index

imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id = {}

-- Size: Symbol Id
imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.size = 2

-- Parse: Symbol Id
imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.parse = TvbRange.le_uint

-- Display: Symbol Id
imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.display = function(value)
  return "Symbol Id: "..value
end

-- Dissect: Symbol Id
imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.parse(range)
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.symbol_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Nanoseconds Since Epoch (UTC)

imperative_intelligentcross_snapshot_aspen_v1_08.timestamp = {}

-- Size: Timestamp
imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.size = 8

-- Parse: Timestamp
imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.parse = TvbRange.le_uint64

-- Dissect: Timestamp
imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.timestamp
  if imperative_intelligentcross_snapshot_aspen_v1_08.timestamp_format == 3 then field = omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- User: Username

imperative_intelligentcross_snapshot_aspen_v1_08.user = {}

-- Size: User
imperative_intelligentcross_snapshot_aspen_v1_08.user.size = 6

-- Display: User
imperative_intelligentcross_snapshot_aspen_v1_08.user.display = function(value)
  return "User: "..value
end

-- Dissect: User
imperative_intelligentcross_snapshot_aspen_v1_08.user.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_snapshot_aspen_v1_08.user.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = imperative_intelligentcross_snapshot_aspen_v1_08.user.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.user, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Imperative IntelligentCross Snapshot Aspen 1.08
-----------------------------------------------------------------------

-- ***********************************************************************
-- Order Executed Message: Sent when a visible order is executed

imperative_intelligentcross_snapshot_aspen_v1_08.order_executed_message = {}

-- Size: Order Executed Message
imperative_intelligentcross_snapshot_aspen_v1_08.order_executed_message.size =
  imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.order_id.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.shares.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.execution_id.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.reserved_1.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.price.size

-- Display: Order Executed Message
imperative_intelligentcross_snapshot_aspen_v1_08.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
imperative_intelligentcross_snapshot_aspen_v1_08.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Id: Integer
  index, symbol_id = imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Integer
  index, order_id = imperative_intelligentcross_snapshot_aspen_v1_08.order_id.dissect(buffer, index, packet, parent)

  -- Shares: Integer
  index, shares = imperative_intelligentcross_snapshot_aspen_v1_08.shares.dissect(buffer, index, packet, parent)

  -- Execution Id: Integer
  index, execution_id = imperative_intelligentcross_snapshot_aspen_v1_08.execution_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: Alpha
  index, reserved_1 = imperative_intelligentcross_snapshot_aspen_v1_08.reserved_1.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = imperative_intelligentcross_snapshot_aspen_v1_08.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
imperative_intelligentcross_snapshot_aspen_v1_08.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.order_executed_message, buffer(offset, 0))
    local index = imperative_intelligentcross_snapshot_aspen_v1_08.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = imperative_intelligentcross_snapshot_aspen_v1_08.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return imperative_intelligentcross_snapshot_aspen_v1_08.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Updated Message: Order Updated

imperative_intelligentcross_snapshot_aspen_v1_08.order_updated_message = {}

-- Size: Order Updated Message
imperative_intelligentcross_snapshot_aspen_v1_08.order_updated_message.size =
  imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.order_id.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.shares.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.price.size

-- Display: Order Updated Message
imperative_intelligentcross_snapshot_aspen_v1_08.order_updated_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Updated Message
imperative_intelligentcross_snapshot_aspen_v1_08.order_updated_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Id: Integer
  index, symbol_id = imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Integer
  index, order_id = imperative_intelligentcross_snapshot_aspen_v1_08.order_id.dissect(buffer, index, packet, parent)

  -- Shares: Integer
  index, shares = imperative_intelligentcross_snapshot_aspen_v1_08.shares.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = imperative_intelligentcross_snapshot_aspen_v1_08.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Updated Message
imperative_intelligentcross_snapshot_aspen_v1_08.order_updated_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.order_updated_message, buffer(offset, 0))
    local index = imperative_intelligentcross_snapshot_aspen_v1_08.order_updated_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = imperative_intelligentcross_snapshot_aspen_v1_08.order_updated_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return imperative_intelligentcross_snapshot_aspen_v1_08.order_updated_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancel All Message: Order Cancel All

imperative_intelligentcross_snapshot_aspen_v1_08.order_cancel_all_message = {}

-- Size: Order Cancel All Message
imperative_intelligentcross_snapshot_aspen_v1_08.order_cancel_all_message.size =
  imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.order_id.size

-- Display: Order Cancel All Message
imperative_intelligentcross_snapshot_aspen_v1_08.order_cancel_all_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel All Message
imperative_intelligentcross_snapshot_aspen_v1_08.order_cancel_all_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Id: Integer
  index, symbol_id = imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Integer
  index, order_id = imperative_intelligentcross_snapshot_aspen_v1_08.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel All Message
imperative_intelligentcross_snapshot_aspen_v1_08.order_cancel_all_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.order_cancel_all_message, buffer(offset, 0))
    local index = imperative_intelligentcross_snapshot_aspen_v1_08.order_cancel_all_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = imperative_intelligentcross_snapshot_aspen_v1_08.order_cancel_all_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return imperative_intelligentcross_snapshot_aspen_v1_08.order_cancel_all_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Partial Cancel Message: Order Partial Cancel

imperative_intelligentcross_snapshot_aspen_v1_08.order_partial_cancel_message = {}

-- Size: Order Partial Cancel Message
imperative_intelligentcross_snapshot_aspen_v1_08.order_partial_cancel_message.size =
  imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.order_id.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.shares_canceled.size

-- Display: Order Partial Cancel Message
imperative_intelligentcross_snapshot_aspen_v1_08.order_partial_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Partial Cancel Message
imperative_intelligentcross_snapshot_aspen_v1_08.order_partial_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Id: Integer
  index, symbol_id = imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Integer
  index, order_id = imperative_intelligentcross_snapshot_aspen_v1_08.order_id.dissect(buffer, index, packet, parent)

  -- Shares Canceled: Integer
  index, shares_canceled = imperative_intelligentcross_snapshot_aspen_v1_08.shares_canceled.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Partial Cancel Message
imperative_intelligentcross_snapshot_aspen_v1_08.order_partial_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.order_partial_cancel_message, buffer(offset, 0))
    local index = imperative_intelligentcross_snapshot_aspen_v1_08.order_partial_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = imperative_intelligentcross_snapshot_aspen_v1_08.order_partial_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return imperative_intelligentcross_snapshot_aspen_v1_08.order_partial_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Order Add Message: New Order Add

imperative_intelligentcross_snapshot_aspen_v1_08.new_order_add_message = {}

-- Size: New Order Add Message
imperative_intelligentcross_snapshot_aspen_v1_08.new_order_add_message.size =
  imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.order_id.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.side.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.shares.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.symbol.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.price.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.reserved_4.size

-- Display: New Order Add Message
imperative_intelligentcross_snapshot_aspen_v1_08.new_order_add_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Add Message
imperative_intelligentcross_snapshot_aspen_v1_08.new_order_add_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Id: Integer
  index, symbol_id = imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Integer
  index, order_id = imperative_intelligentcross_snapshot_aspen_v1_08.order_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = imperative_intelligentcross_snapshot_aspen_v1_08.side.dissect(buffer, index, packet, parent)

  -- Shares: Integer
  index, shares = imperative_intelligentcross_snapshot_aspen_v1_08.shares.dissect(buffer, index, packet, parent)

  -- Symbol: Alpha
  index, symbol = imperative_intelligentcross_snapshot_aspen_v1_08.symbol.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = imperative_intelligentcross_snapshot_aspen_v1_08.price.dissect(buffer, index, packet, parent)

  -- Reserved 4: Alpha
  index, reserved_4 = imperative_intelligentcross_snapshot_aspen_v1_08.reserved_4.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Add Message
imperative_intelligentcross_snapshot_aspen_v1_08.new_order_add_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.new_order_add_message, buffer(offset, 0))
    local index = imperative_intelligentcross_snapshot_aspen_v1_08.new_order_add_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = imperative_intelligentcross_snapshot_aspen_v1_08.new_order_add_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return imperative_intelligentcross_snapshot_aspen_v1_08.new_order_add_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol State Message: Symbol State

imperative_intelligentcross_snapshot_aspen_v1_08.symbol_state_message = {}

-- Size: Symbol State Message
imperative_intelligentcross_snapshot_aspen_v1_08.symbol_state_message.size =
  imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.symbol.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.state.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.reserved_1.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.info.size

-- Display: Symbol State Message
imperative_intelligentcross_snapshot_aspen_v1_08.symbol_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol State Message
imperative_intelligentcross_snapshot_aspen_v1_08.symbol_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Id: Integer
  index, symbol_id = imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Alpha
  index, symbol = imperative_intelligentcross_snapshot_aspen_v1_08.symbol.dissect(buffer, index, packet, parent)

  -- State: Alpha
  index, state = imperative_intelligentcross_snapshot_aspen_v1_08.state.dissect(buffer, index, packet, parent)

  -- Reserved 1: Alpha
  index, reserved_1 = imperative_intelligentcross_snapshot_aspen_v1_08.reserved_1.dissect(buffer, index, packet, parent)

  -- Info: Alpha
  index, info = imperative_intelligentcross_snapshot_aspen_v1_08.info.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol State Message
imperative_intelligentcross_snapshot_aspen_v1_08.symbol_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.symbol_state_message, buffer(offset, 0))
    local index = imperative_intelligentcross_snapshot_aspen_v1_08.symbol_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = imperative_intelligentcross_snapshot_aspen_v1_08.symbol_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return imperative_intelligentcross_snapshot_aspen_v1_08.symbol_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Information Message: Symbol Information

imperative_intelligentcross_snapshot_aspen_v1_08.symbol_information_message = {}

-- Size: Symbol Information Message
imperative_intelligentcross_snapshot_aspen_v1_08.symbol_information_message.size =
  imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.symbol.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.listing_market.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.reserved_1.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.round_lot_size.size

-- Display: Symbol Information Message
imperative_intelligentcross_snapshot_aspen_v1_08.symbol_information_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Information Message
imperative_intelligentcross_snapshot_aspen_v1_08.symbol_information_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Id: Integer
  index, symbol_id = imperative_intelligentcross_snapshot_aspen_v1_08.symbol_id.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Alpha
  index, symbol = imperative_intelligentcross_snapshot_aspen_v1_08.symbol.dissect(buffer, index, packet, parent)

  -- Listing Market: Alpha
  index, listing_market = imperative_intelligentcross_snapshot_aspen_v1_08.listing_market.dissect(buffer, index, packet, parent)

  -- Reserved 1: Alpha
  index, reserved_1 = imperative_intelligentcross_snapshot_aspen_v1_08.reserved_1.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Integer
  index, round_lot_size = imperative_intelligentcross_snapshot_aspen_v1_08.round_lot_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Information Message
imperative_intelligentcross_snapshot_aspen_v1_08.symbol_information_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.symbol_information_message, buffer(offset, 0))
    local index = imperative_intelligentcross_snapshot_aspen_v1_08.symbol_information_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = imperative_intelligentcross_snapshot_aspen_v1_08.symbol_information_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return imperative_intelligentcross_snapshot_aspen_v1_08.symbol_information_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Event Message: This message appears on all quote channels and indicates the beginning of a
-- spin message cycle

imperative_intelligentcross_snapshot_aspen_v1_08.market_event_message = {}

-- Size: Market Event Message
imperative_intelligentcross_snapshot_aspen_v1_08.market_event_message.size =
  imperative_intelligentcross_snapshot_aspen_v1_08.reserved_2.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.event.size

-- Display: Market Event Message
imperative_intelligentcross_snapshot_aspen_v1_08.market_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Event Message
imperative_intelligentcross_snapshot_aspen_v1_08.market_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 2: Alpha
  index, reserved_2 = imperative_intelligentcross_snapshot_aspen_v1_08.reserved_2.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = imperative_intelligentcross_snapshot_aspen_v1_08.timestamp.dissect(buffer, index, packet, parent)

  -- Event: Alpha
  index, event = imperative_intelligentcross_snapshot_aspen_v1_08.event.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Event Message
imperative_intelligentcross_snapshot_aspen_v1_08.market_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.market_event_message, buffer(offset, 0))
    local index = imperative_intelligentcross_snapshot_aspen_v1_08.market_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = imperative_intelligentcross_snapshot_aspen_v1_08.market_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return imperative_intelligentcross_snapshot_aspen_v1_08.market_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Snapshot Message: Sent once the snapshot has completed

imperative_intelligentcross_snapshot_aspen_v1_08.end_of_snapshot_message = {}

-- Size: End Of Snapshot Message
imperative_intelligentcross_snapshot_aspen_v1_08.end_of_snapshot_message.size =
  imperative_intelligentcross_snapshot_aspen_v1_08.sequence.size

-- Display: End Of Snapshot Message
imperative_intelligentcross_snapshot_aspen_v1_08.end_of_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Snapshot Message
imperative_intelligentcross_snapshot_aspen_v1_08.end_of_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence: Integer
  index, sequence = imperative_intelligentcross_snapshot_aspen_v1_08.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Snapshot Message
imperative_intelligentcross_snapshot_aspen_v1_08.end_of_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.end_of_snapshot_message, buffer(offset, 0))
    local index = imperative_intelligentcross_snapshot_aspen_v1_08.end_of_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = imperative_intelligentcross_snapshot_aspen_v1_08.end_of_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return imperative_intelligentcross_snapshot_aspen_v1_08.end_of_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

imperative_intelligentcross_snapshot_aspen_v1_08.payload = {}

-- Dispatch: Payload
imperative_intelligentcross_snapshot_aspen_v1_08.payload.dispatch = {
  ["X"] = imperative_intelligentcross_snapshot_aspen_v1_08.end_of_snapshot_message.dissect,
  ["A"] = imperative_intelligentcross_snapshot_aspen_v1_08.market_event_message.dissect,
  ["B"] = imperative_intelligentcross_snapshot_aspen_v1_08.symbol_information_message.dissect,
  ["C"] = imperative_intelligentcross_snapshot_aspen_v1_08.symbol_state_message.dissect,
  ["D"] = imperative_intelligentcross_snapshot_aspen_v1_08.new_order_add_message.dissect,
  ["F"] = imperative_intelligentcross_snapshot_aspen_v1_08.order_partial_cancel_message.dissect,
  ["G"] = imperative_intelligentcross_snapshot_aspen_v1_08.order_cancel_all_message.dissect,
  ["H"] = imperative_intelligentcross_snapshot_aspen_v1_08.order_updated_message.dissect,
  ["J"] = imperative_intelligentcross_snapshot_aspen_v1_08.order_executed_message.dissect,
}

-- Dissect: Payload
imperative_intelligentcross_snapshot_aspen_v1_08.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = imperative_intelligentcross_snapshot_aspen_v1_08.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Binary Data Message: Carries one IQX feed message, or the End of Snapshot message, after its
-- three byte header

imperative_intelligentcross_snapshot_aspen_v1_08.binary_data_message = {}

-- Calculate size of: Binary Data Message
imperative_intelligentcross_snapshot_aspen_v1_08.binary_data_message.size = function(buffer, offset)
  local index = 0

  index = index + imperative_intelligentcross_snapshot_aspen_v1_08.message_type.size

  -- Calculate runtime size of Payload field
  local payload_offset = offset + index
  local payload_type = buffer(payload_offset - 1, 1):string()
  index = index + imperative_intelligentcross_snapshot_aspen_v1_08.payload.size(buffer, payload_offset, payload_type)

  return index
end

-- Display: Binary Data Message
imperative_intelligentcross_snapshot_aspen_v1_08.binary_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Binary Data Message
imperative_intelligentcross_snapshot_aspen_v1_08.binary_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: Alpha
  index, message_type = imperative_intelligentcross_snapshot_aspen_v1_08.message_type.dissect(buffer, index, packet, parent)

  -- Payload: Runtime Type with 9 branches
  index = imperative_intelligentcross_snapshot_aspen_v1_08.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Binary Data Message
imperative_intelligentcross_snapshot_aspen_v1_08.binary_data_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.binary_data_message, buffer(offset, 0))
    local index = imperative_intelligentcross_snapshot_aspen_v1_08.binary_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = imperative_intelligentcross_snapshot_aspen_v1_08.binary_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return imperative_intelligentcross_snapshot_aspen_v1_08.binary_data_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Reject Message: Sent by the server when the login is rejected

imperative_intelligentcross_snapshot_aspen_v1_08.login_reject_message = {}

-- Size: Login Reject Message
imperative_intelligentcross_snapshot_aspen_v1_08.login_reject_message.size =
  imperative_intelligentcross_snapshot_aspen_v1_08.reason_code.size

-- Display: Login Reject Message
imperative_intelligentcross_snapshot_aspen_v1_08.login_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Reject Message
imperative_intelligentcross_snapshot_aspen_v1_08.login_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reason Code: Alpha
  index, reason_code = imperative_intelligentcross_snapshot_aspen_v1_08.reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Reject Message
imperative_intelligentcross_snapshot_aspen_v1_08.login_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.login_reject_message, buffer(offset, 0))
    local index = imperative_intelligentcross_snapshot_aspen_v1_08.login_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = imperative_intelligentcross_snapshot_aspen_v1_08.login_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return imperative_intelligentcross_snapshot_aspen_v1_08.login_reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Successful Login Message: Sent by the server when the login succeeds

imperative_intelligentcross_snapshot_aspen_v1_08.successful_login_message = {}

-- Size: Successful Login Message
imperative_intelligentcross_snapshot_aspen_v1_08.successful_login_message.size =
  imperative_intelligentcross_snapshot_aspen_v1_08.market_day_identifier.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.feed_identifier.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.login_sequence.size

-- Display: Successful Login Message
imperative_intelligentcross_snapshot_aspen_v1_08.successful_login_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Successful Login Message
imperative_intelligentcross_snapshot_aspen_v1_08.successful_login_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Day Identifier: Integer
  index, market_day_identifier = imperative_intelligentcross_snapshot_aspen_v1_08.market_day_identifier.dissect(buffer, index, packet, parent)

  -- Feed Identifier: Alpha
  index, feed_identifier = imperative_intelligentcross_snapshot_aspen_v1_08.feed_identifier.dissect(buffer, index, packet, parent)

  -- Login Sequence: Alpha
  index, login_sequence = imperative_intelligentcross_snapshot_aspen_v1_08.login_sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Successful Login Message
imperative_intelligentcross_snapshot_aspen_v1_08.successful_login_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.successful_login_message, buffer(offset, 0))
    local index = imperative_intelligentcross_snapshot_aspen_v1_08.successful_login_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = imperative_intelligentcross_snapshot_aspen_v1_08.successful_login_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return imperative_intelligentcross_snapshot_aspen_v1_08.successful_login_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

imperative_intelligentcross_snapshot_aspen_v1_08.server_payload = {}

-- Dispatch: Server Payload
imperative_intelligentcross_snapshot_aspen_v1_08.server_payload.dispatch = {
  ["A"] = imperative_intelligentcross_snapshot_aspen_v1_08.successful_login_message.dissect,
  ["J"] = imperative_intelligentcross_snapshot_aspen_v1_08.login_reject_message.dissect,
  ["S"] = imperative_intelligentcross_snapshot_aspen_v1_08.binary_data_message.dissect,
}

-- Dissect: Server Payload
imperative_intelligentcross_snapshot_aspen_v1_08.server_payload.dissect = function(buffer, offset, packet, parent, server_message_type)
  local dissect = imperative_intelligentcross_snapshot_aspen_v1_08.server_payload.dispatch[server_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: Header of a TCPOut message sent by the server

imperative_intelligentcross_snapshot_aspen_v1_08.server_packet_header = {}

-- Size: Server Packet Header
imperative_intelligentcross_snapshot_aspen_v1_08.server_packet_header.size =
  imperative_intelligentcross_snapshot_aspen_v1_08.length.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.server_message_type.size

-- Display: Server Packet Header
imperative_intelligentcross_snapshot_aspen_v1_08.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
imperative_intelligentcross_snapshot_aspen_v1_08.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: Integer
  index, length = imperative_intelligentcross_snapshot_aspen_v1_08.length.dissect(buffer, index, packet, parent)

  -- Server Message Type: Alpha
  index, server_message_type = imperative_intelligentcross_snapshot_aspen_v1_08.server_message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
imperative_intelligentcross_snapshot_aspen_v1_08.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.server_packet_header, buffer(offset, 0))
    local index = imperative_intelligentcross_snapshot_aspen_v1_08.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = imperative_intelligentcross_snapshot_aspen_v1_08.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return imperative_intelligentcross_snapshot_aspen_v1_08.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Packet: TCPOut message sent by the server

imperative_intelligentcross_snapshot_aspen_v1_08.server_packet = {}

-- Verify required size of Tcp packet
imperative_intelligentcross_snapshot_aspen_v1_08.server_packet.requiredsize = function(buffer)
  return buffer:len() >= imperative_intelligentcross_snapshot_aspen_v1_08.server_packet_header.size
end

-- Dissect Server Packet
imperative_intelligentcross_snapshot_aspen_v1_08.server_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = imperative_intelligentcross_snapshot_aspen_v1_08.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Message Type
  local server_message_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 3 branches
  index = imperative_intelligentcross_snapshot_aspen_v1_08.server_payload.dissect(buffer, index, packet, parent, server_message_type)

  return index
end

-- ***********************************************************************
-- Login Message: The client must login to the server before it will receive data

imperative_intelligentcross_snapshot_aspen_v1_08.login_message = {}

-- Size: Login Message
imperative_intelligentcross_snapshot_aspen_v1_08.login_message.size =
  imperative_intelligentcross_snapshot_aspen_v1_08.user.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.pass.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.market_day_identifier.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.feed_identifier.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.login_sequence.size

-- Display: Login Message
imperative_intelligentcross_snapshot_aspen_v1_08.login_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Message
imperative_intelligentcross_snapshot_aspen_v1_08.login_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User: Alpha
  index, user = imperative_intelligentcross_snapshot_aspen_v1_08.user.dissect(buffer, index, packet, parent)

  -- Pass: Alpha
  index, pass = imperative_intelligentcross_snapshot_aspen_v1_08.pass.dissect(buffer, index, packet, parent)

  -- Market Day Identifier: Integer
  index, market_day_identifier = imperative_intelligentcross_snapshot_aspen_v1_08.market_day_identifier.dissect(buffer, index, packet, parent)

  -- Feed Identifier: Alpha
  index, feed_identifier = imperative_intelligentcross_snapshot_aspen_v1_08.feed_identifier.dissect(buffer, index, packet, parent)

  -- Login Sequence: Alpha
  index, login_sequence = imperative_intelligentcross_snapshot_aspen_v1_08.login_sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Message
imperative_intelligentcross_snapshot_aspen_v1_08.login_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.login_message, buffer(offset, 0))
    local index = imperative_intelligentcross_snapshot_aspen_v1_08.login_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = imperative_intelligentcross_snapshot_aspen_v1_08.login_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return imperative_intelligentcross_snapshot_aspen_v1_08.login_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

imperative_intelligentcross_snapshot_aspen_v1_08.client_payload = {}

-- Dispatch: Client Payload
imperative_intelligentcross_snapshot_aspen_v1_08.client_payload.dispatch = {
  ["L"] = imperative_intelligentcross_snapshot_aspen_v1_08.login_message.dissect,
}

-- Dissect: Client Payload
imperative_intelligentcross_snapshot_aspen_v1_08.client_payload.dissect = function(buffer, offset, packet, parent, client_message_type)
  local dissect = imperative_intelligentcross_snapshot_aspen_v1_08.client_payload.dispatch[client_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: Header of a TCPOut message sent by the client

imperative_intelligentcross_snapshot_aspen_v1_08.client_packet_header = {}

-- Size: Client Packet Header
imperative_intelligentcross_snapshot_aspen_v1_08.client_packet_header.size =
  imperative_intelligentcross_snapshot_aspen_v1_08.length.size + 
  imperative_intelligentcross_snapshot_aspen_v1_08.client_message_type.size

-- Display: Client Packet Header
imperative_intelligentcross_snapshot_aspen_v1_08.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
imperative_intelligentcross_snapshot_aspen_v1_08.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: Integer
  index, length = imperative_intelligentcross_snapshot_aspen_v1_08.length.dissect(buffer, index, packet, parent)

  -- Client Message Type: Alpha
  index, client_message_type = imperative_intelligentcross_snapshot_aspen_v1_08.client_message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
imperative_intelligentcross_snapshot_aspen_v1_08.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08.fields.client_packet_header, buffer(offset, 0))
    local index = imperative_intelligentcross_snapshot_aspen_v1_08.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = imperative_intelligentcross_snapshot_aspen_v1_08.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return imperative_intelligentcross_snapshot_aspen_v1_08.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Packet: TCPOut message sent by the client

imperative_intelligentcross_snapshot_aspen_v1_08.client_packet = {}

-- Verify required size of Tcp packet
imperative_intelligentcross_snapshot_aspen_v1_08.client_packet.requiredsize = function(buffer)
  return buffer:len() >= imperative_intelligentcross_snapshot_aspen_v1_08.client_packet_header.size
end

-- Dissect Client Packet
imperative_intelligentcross_snapshot_aspen_v1_08.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = imperative_intelligentcross_snapshot_aspen_v1_08.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Message Type
  local client_message_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 1 branches
  index = imperative_intelligentcross_snapshot_aspen_v1_08.client_payload.dissect(buffer, index, packet, parent, client_message_type)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_imperative_intelligentcross_snapshot_aspen_v1_08.init()
end

-- Connection roles for Imperative IntelligentCross Snapshot Aspen 1.08: Client is the initiator, Server is the acceptor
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
imperative_intelligentcross_snapshot_aspen_v1_08.role = function(packet, buffer)
  if omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.acceptor_port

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
    if buffer ~= nil and not imperative_intelligentcross_snapshot_aspen_v1_08.client_packet.fingerprint(buffer) and imperative_intelligentcross_snapshot_aspen_v1_08.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_imperative_intelligentcross_snapshot_aspen_v1_08.prefs.swap_sides then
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
imperative_intelligentcross_snapshot_aspen_v1_08.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Imperative IntelligentCross Snapshot Aspen 1.08
function omi_imperative_intelligentcross_snapshot_aspen_v1_08.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_imperative_intelligentcross_snapshot_aspen_v1_08.name

  local role = imperative_intelligentcross_snapshot_aspen_v1_08.role(packet, buffer)

  if role == "initiator" then
    local length = buffer:len()
    local index = 0

    -- Dissect each message the segment carries
    while index < length do
      local remaining = length - index

      -- The message length lives in the header: wait for the header before reading it
      if remaining < imperative_intelligentcross_snapshot_aspen_v1_08.client_packet_header.size then
        packet.desegment_offset = index
        packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
        return length
      end

      local size = buffer(index, 2):le_uint()
      -- Stop where the size cannot hold what it is read from: no message after it can be found
      if size < 3 then
        parent:add_proto_expert_info(omi_imperative_intelligentcross_snapshot_aspen_v1_08.experts.length_too_small, "Client Packet of "..size.." bytes ends inside its Client Packet Header")
        return length
      end

      -- A message split across segments: ask TCP for exactly the bytes still missing
      if remaining < size then
        packet.desegment_offset = index
        packet.desegment_len = size - remaining
        return length
      end

      local protocol = tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08, buffer(index, size), omi_imperative_intelligentcross_snapshot_aspen_v1_08.description, "("..size.." Bytes)")
      imperative_intelligentcross_snapshot_aspen_v1_08.client_packet.dissect(buffer(index, size):tvb(), packet, protocol)
      tree.set_len(protocol, size)
      index = index + size
    end

    return index
  end

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < imperative_intelligentcross_snapshot_aspen_v1_08.server_packet_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index, 2):le_uint()
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 3 then
      parent:add_proto_expert_info(omi_imperative_intelligentcross_snapshot_aspen_v1_08.experts.length_too_small, "Server Packet of "..size.." bytes ends inside its Server Packet Header")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_imperative_intelligentcross_snapshot_aspen_v1_08, buffer(index, size), omi_imperative_intelligentcross_snapshot_aspen_v1_08.description, "("..size.." Bytes)")
    imperative_intelligentcross_snapshot_aspen_v1_08.server_packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
imperative_intelligentcross_snapshot_aspen_v1_08.client_packet.fingerprint = function(buffer)
  if buffer:len() < 3 then
    return false
  end

  local client_message_type = buffer(2, 1):string()

  -- Login Message
  if client_message_type == "L" then
    return true
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
imperative_intelligentcross_snapshot_aspen_v1_08.server_packet.fingerprint = function(buffer)
  if buffer:len() < 3 then
    return false
  end

  local server_message_type = buffer(2, 1):string()

  -- Successful Login Message
  if server_message_type == "A" then
    return true
  end

  -- Login Reject Message
  if server_message_type == "J" then
    return true
  end

  -- Binary Data Message: carries the application messages, which tell this protocol from others sharing the session framing
  if server_message_type == "S" then
    if buffer:len() < 4 then
      return false
    end

    local message_type = buffer(3, 1):string()

    -- End Of Snapshot Message
    if message_type == "X" then
      return true
    end

    -- Market Event Message
    if message_type == "A" then
      return true
    end

    -- Symbol Information Message
    if message_type == "B" then
      return true
    end

    -- Symbol State Message
    if message_type == "C" then
      return true
    end

    -- New Order Add Message
    if message_type == "D" then
      return true
    end

    -- Order Partial Cancel Message
    if message_type == "F" then
      return true
    end

    -- Order Cancel All Message
    if message_type == "G" then
      return true
    end

    -- Order Updated Message
    if message_type == "H" then
      return true
    end

    -- Order Executed Message
    if message_type == "J" then
      return true
    end

    return false
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Imperative IntelligentCross Snapshot Aspen 1.08 (Tcp)
local function omi_imperative_intelligentcross_snapshot_aspen_v1_08_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not imperative_intelligentcross_snapshot_aspen_v1_08.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not imperative_intelligentcross_snapshot_aspen_v1_08.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_imperative_intelligentcross_snapshot_aspen_v1_08
  omi_imperative_intelligentcross_snapshot_aspen_v1_08.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Imperative IntelligentCross Snapshot Aspen 1.08 (Tcp)
local function omi_imperative_intelligentcross_snapshot_aspen_v1_08_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not imperative_intelligentcross_snapshot_aspen_v1_08.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not imperative_intelligentcross_snapshot_aspen_v1_08.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_imperative_intelligentcross_snapshot_aspen_v1_08
  omi_imperative_intelligentcross_snapshot_aspen_v1_08.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Imperative IntelligentCross Snapshot Aspen 1.08 (Tcp): apply the heuristic of the sender's connection role
local function omi_imperative_intelligentcross_snapshot_aspen_v1_08_tcp_heuristic(buffer, packet, parent)
  local role = imperative_intelligentcross_snapshot_aspen_v1_08.role(packet)
  local initiator = omi_imperative_intelligentcross_snapshot_aspen_v1_08_tcp_initiator_heuristic
  local acceptor = omi_imperative_intelligentcross_snapshot_aspen_v1_08_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  imperative_intelligentcross_snapshot_aspen_v1_08.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  imperative_intelligentcross_snapshot_aspen_v1_08.swap(packet)

  return false
end

-- Register Heuristics for Imperative IntelligentCross Snapshot Aspen 1.08
omi_imperative_intelligentcross_snapshot_aspen_v1_08:register_heuristic("tcp", omi_imperative_intelligentcross_snapshot_aspen_v1_08_tcp_heuristic)

-- Register Imperative IntelligentCross Snapshot Aspen 1.08 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_imperative_intelligentcross_snapshot_aspen_v1_08)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Imperative Execution
--   Version: 1.08
--   Date: Tuesday, December 14, 2021
--   Specification: IntelligentCross IQX Market Data Rerequest Specification v1.08.pdf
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
