-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- NseIndia NseCom Snapshot Tbt 7.1 Protocol
local omi_nseindia_nsecom_snapshot_tbt_v7_1 = Proto("Omi.NseIndia.NseCom.Snapshot.Tbt.v7.1", "NseIndia NseCom Snapshot Tbt 7.1")

-- Protocol table
local nseindia_nsecom_snapshot_tbt_v7_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- NseIndia NseCom Snapshot Tbt 7.1 Fields
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.client_message_type = ProtoField.new("Client Message Type", "nseindia.nsecom.snapshot.tbt.v7.1.clientmessagetype", ftypes.STRING, nil, nil, nil, "cMsgType. Code identifying message type [1, Char]")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.end_sequence_number = ProtoField.new("End Sequence Number", "nseindia.nsecom.snapshot.tbt.v7.1.endsequencenumber", ftypes.UINT32, nil, nil, nil, "The value of this field should be zero")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.last_sequence_number = ProtoField.new("Last Sequence Number", "nseindia.nsecom.snapshot.tbt.v7.1.lastsequencenumber", ftypes.UINT32, nil, nil, nil, "Last sequence number of tick received on Mtbt till which this snapshot is published. For Equity Derivative (FO) segment, this field is unsigned int [4, Uint]")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.message_length = ProtoField.new("Message Length", "nseindia.nsecom.snapshot.tbt.v7.1.messagelength", ftypes.INT16, nil, nil, nil, "Total size of the packet including Stream Header and Stream Data [2, Short]")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.message_type = ProtoField.new("Message Type", "nseindia.nsecom.snapshot.tbt.v7.1.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying message type [1, Char]")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.number_of_records = ProtoField.new("Number Of Records", "nseindia.nsecom.snapshot.tbt.v7.1.numberofrecords", ftypes.INT32, nil, nil, nil, "Number of orders in the current message [4, Int]")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.order_id = ProtoField.new("Order Id", "nseindia.nsecom.snapshot.tbt.v7.1.orderid", ftypes.DOUBLE, nil, nil, nil, "Day Unique Order Reference Number")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.order_type = ProtoField.new("Order Type", "nseindia.nsecom.snapshot.tbt.v7.1.ordertype", ftypes.STRING, nil, nil, nil, "Order Type Values")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.price = ProtoField.new("Price", "nseindia.nsecom.snapshot.tbt.v7.1.price", ftypes.DOUBLE, nil, nil, nil, "Price of the order (In Paise)")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.quantity = ProtoField.new("Quantity", "nseindia.nsecom.snapshot.tbt.v7.1.quantity", ftypes.INT32, nil, nil, nil, "Quantity of the order")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.request_status = ProtoField.new("Request Status", "nseindia.nsecom.snapshot.tbt.v7.1.requeststatus", ftypes.STRING)
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.response_message_type = ProtoField.new("Response Message Type", "nseindia.nsecom.snapshot.tbt.v7.1.responsemessagetype", ftypes.STRING, nil, nil, nil, "cMsgType. Code identifying message type [1, Char]")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.sequence_number = ProtoField.new("Sequence Number", "nseindia.nsecom.snapshot.tbt.v7.1.sequencenumber", ftypes.UINT32, nil, nil, nil, "Sequence number of the packet for this Stream Id, zero on a snapshot recovery response [4, Uint]")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.size = ProtoField.new("Size", "nseindia.nsecom.snapshot.tbt.v7.1.size", ftypes.INT32, nil, nil, nil, "Total size of the message, including snapshot header [4, Int]")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.start_sequence_number = ProtoField.new("Start Sequence Number", "nseindia.nsecom.snapshot.tbt.v7.1.startsequencenumber", ftypes.UINT32, nil, nil, nil, "The value of this field should be zero")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.stream_id = ProtoField.new("Stream Id", "nseindia.nsecom.snapshot.tbt.v7.1.streamid", ftypes.INT16, nil, nil, nil, "Unique Stream Reference")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.timestamp_utc = ProtoField.new("Timestamp", "nseindia.nsecom.snapshot.tbt.v7.1.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time in nanoseconds from 01-Jan-1980 00:00:00")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.timestamp = ProtoField.new("Timestamp", "nseindia.nsecom.snapshot.tbt.v7.1.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time in nanoseconds from 01-Jan-1980 00:00:00")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.token = ProtoField.new("Token", "nseindia.nsecom.snapshot.tbt.v7.1.token", ftypes.INT32, nil, nil, nil, "Unique Contract Identifier")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.trans_code = ProtoField.new("Trans Code", "nseindia.nsecom.snapshot.tbt.v7.1.transcode", ftypes.INT16, nil, nil, nil, "Transcode of the message [2, Short]")

-- NseIndia NseCom Snapshot Tbt 7.1 Framing
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.client_message = ProtoField.new("Client Message", "nseindia.nsecom.snapshot.tbt.v7.1.clientmessage", ftypes.STRING, nil, nil, nil, "Client request. First field is always Message Type and must be read/interpreted first.")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.client_packet = ProtoField.new("Client Packet", "nseindia.nsecom.snapshot.tbt.v7.1.clientpacket", ftypes.STRING, nil, nil, nil, "Snapshot recovery request sent by the client. Carries no header.")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.message = ProtoField.new("Message", "nseindia.nsecom.snapshot.tbt.v7.1.message", ftypes.STRING, nil, nil, nil, "Order Book message. First field is always Message Type and must be read/interpreted first.")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.packet = ProtoField.new("Packet", "nseindia.nsecom.snapshot.tbt.v7.1.packet", ftypes.STRING, nil, nil, nil, "Single buffer containing the Snapshot Header followed by all Order Book messages.")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.response_message = ProtoField.new("Response Message", "nseindia.nsecom.snapshot.tbt.v7.1.responsemessage", ftypes.STRING, nil, nil, nil, "STREAM_DATA. First field is always Message Type and must be read/interpreted first.")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.response_packet = ProtoField.new("Response Packet", "nseindia.nsecom.snapshot.tbt.v7.1.responsepacket", ftypes.STRING, nil, nil, nil, "Snapshot recovery status answered before the snapshot buffer, behind the Stream Header of the multicast feed.")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.snapshot_header = ProtoField.new("Snapshot Header", "nseindia.nsecom.snapshot.tbt.v7.1.snapshotheader", ftypes.STRING, nil, nil, nil, "Snapshot header has a size of 16 bytes")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.stream_header = ProtoField.new("Stream Header", "nseindia.nsecom.snapshot.tbt.v7.1.streamheader", ftypes.STRING, nil, nil, nil, "STREAM_HEADER. For this message the sequence number will have the value 0.")

-- NseIndia NseCom Snapshot 7.1 Application Messages
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.new_order_message = ProtoField.new("New Order Message", "nseindia.nsecom.snapshot.tbt.v7.1.newordermessage", ftypes.STRING, nil, nil, nil, "Outstanding normal order in the order book at the last snapshot refresh.")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.new_spread_order_message = ProtoField.new("New Spread Order Message", "nseindia.nsecom.snapshot.tbt.v7.1.newspreadordermessage", ftypes.STRING, nil, nil, nil, "Outstanding spread order in the order book at the last snapshot refresh.")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.order_book_snapshot_recovery_request_message = ProtoField.new("Order Book Snapshot Recovery Request Message", "nseindia.nsecom.snapshot.tbt.v7.1.orderbooksnapshotrecoveryrequestmessage", ftypes.STRING, nil, nil, nil, "Sent to the Orderbook Snapshot Recovery Server to request the order book snapshot.")
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.order_book_snapshot_recovery_response_message = ProtoField.new("Order Book Snapshot Recovery Response Message", "nseindia.nsecom.snapshot.tbt.v7.1.orderbooksnapshotrecoveryresponsemessage", ftypes.STRING, nil, nil, nil, "Sent by the Orderbook Snapshot Recovery Server to indicate whether the request was processed successfully.")

-- NseIndia NseCom Snapshot Tbt 7.1 Generated Fields
omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.message_index = ProtoField.new("Message Index", "nseindia.nsecom.snapshot.tbt.v7.1.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nseindia_nsecom_snapshot_tbt_v7_1.experts.size_too_small = ProtoExpert.new("nseindia.nsecom.snapshot.tbt.v7.1.sizetoosmall", "Size too small to reach the end of its Snapshot Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_nseindia_nsecom_snapshot_tbt_v7_1.experts.message_length_too_small = ProtoExpert.new("nseindia.nsecom.snapshot.tbt.v7.1.messagelengthtoosmall", "Message Length too small to reach the end of its Stream Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_nseindia_nsecom_snapshot_tbt_v7_1.experts.client_message_type_unknown = ProtoExpert.new("nseindia.nsecom.snapshot.tbt.v7.1.clientmessagetypeunknown", "Client Message Type names nothing Client Payload dissects", expert.group.UNDECODED, expert.severity.WARN)
omi_nseindia_nsecom_snapshot_tbt_v7_1.experts.response_message_type_unknown = ProtoExpert.new("nseindia.nsecom.snapshot.tbt.v7.1.responsemessagetypeunknown", "Response Message Type names nothing Response Payload dissects", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- NseIndia NseCom Snapshot Tbt 7.1 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 },
  { 3, "DateTime Asia/Kolkata", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nseindia_nsecom_snapshot_tbt_v7_1.timestamp_format = 3

-- Offset of the source's zone from utc in seconds, as the reader states it
nseindia_nsecom_snapshot_tbt_v7_1.zone_offset = 0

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

-- NseIndia NseCom Snapshot Tbt 7.1 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.indexes = true

-- Register NseIndia NseCom Snapshot Tbt 7.1 Show Options
omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)
omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.zone_offset = Pref.string("Asia/Kolkata Utc Offset", "", "Offset of Asia/Kolkata from Utc, as +HH:MM. This protocol names that zone and not its offset: stated here, a time kept on its clock reads as an instant, and an instant reads on its clock")

-- Handle changed preferences
function omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.show_application_messages then
    show.application_messages = omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.show_application_messages
  end
  if show.headers ~= omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.show_headers then
    show.headers = omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.show_headers
  end
  if show.structs ~= omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.show_structs then
    show.structs = omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.show_structs
  end
  if show.indexes ~= omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.show_indexes then
    show.indexes = omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.show_indexes
  end
  if nseindia_nsecom_snapshot_tbt_v7_1.timestamp_format ~= omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.timestamp_format then
    nseindia_nsecom_snapshot_tbt_v7_1.timestamp_format = omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.timestamp_format
  end
  local sign, hours, minutes = string.match(omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.zone_offset, "^%s*([+-]?)(%d%d?):?(%d?%d?)%s*$")

  nseindia_nsecom_snapshot_tbt_v7_1.zone_offset = 0

  if hours then
    nseindia_nsecom_snapshot_tbt_v7_1.zone_offset = tonumber(hours) * 3600 + (tonumber(minutes) or 0) * 60
  end

  if sign == "-" then
    nseindia_nsecom_snapshot_tbt_v7_1.zone_offset = -nseindia_nsecom_snapshot_tbt_v7_1.zone_offset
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
-- NseIndia NseCom Snapshot Tbt 7.1 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Client Message Type: cMsgType. Code identifying message type [1, Char]

nseindia_nsecom_snapshot_tbt_v7_1.client_message_type = {}

-- Size: Client Message Type
nseindia_nsecom_snapshot_tbt_v7_1.client_message_type.size = 1

-- Parse: Client Message Type
nseindia_nsecom_snapshot_tbt_v7_1.client_message_type.parse = TvbRange.string

-- Display: Client Message Type
nseindia_nsecom_snapshot_tbt_v7_1.client_message_type.labels = {
  ["O"] = "Client Message Type: Order Book Snapshot Recovery Request Message (O)",
}

nseindia_nsecom_snapshot_tbt_v7_1.client_message_type.display = function(value)
  return nseindia_nsecom_snapshot_tbt_v7_1.client_message_type.labels[value] or "Client Message Type: Unknown("..value..")"
end

-- Dissect: Client Message Type
nseindia_nsecom_snapshot_tbt_v7_1.client_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v7_1.client_message_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v7_1.client_message_type.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v7_1.client_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.client_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Sequence Number: The value of this field should be zero

nseindia_nsecom_snapshot_tbt_v7_1.end_sequence_number = {}

-- Size: End Sequence Number
nseindia_nsecom_snapshot_tbt_v7_1.end_sequence_number.size = 4

-- Parse: End Sequence Number
nseindia_nsecom_snapshot_tbt_v7_1.end_sequence_number.parse = TvbRange.le_uint

-- Display: End Sequence Number
nseindia_nsecom_snapshot_tbt_v7_1.end_sequence_number.display = function(value)
  return "End Sequence Number: "..value
end

-- Dissect: End Sequence Number
nseindia_nsecom_snapshot_tbt_v7_1.end_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v7_1.end_sequence_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v7_1.end_sequence_number.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v7_1.end_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.end_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Sequence Number: Last sequence number of tick received on Mtbt till which this snapshot is
-- published. For Equity Derivative (FO) segment, this field is unsigned int [4, Uint]

nseindia_nsecom_snapshot_tbt_v7_1.last_sequence_number = {}

-- Size: Last Sequence Number
nseindia_nsecom_snapshot_tbt_v7_1.last_sequence_number.size = 4

-- Parse: Last Sequence Number
nseindia_nsecom_snapshot_tbt_v7_1.last_sequence_number.parse = TvbRange.le_uint

-- Display: Last Sequence Number
nseindia_nsecom_snapshot_tbt_v7_1.last_sequence_number.display = function(value)
  return "Last Sequence Number: "..value
end

-- Dissect: Last Sequence Number
nseindia_nsecom_snapshot_tbt_v7_1.last_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v7_1.last_sequence_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v7_1.last_sequence_number.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v7_1.last_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.last_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Total size of the packet including Stream Header and Stream Data [2, Short]

nseindia_nsecom_snapshot_tbt_v7_1.message_length = {}

-- Size: Message Length
nseindia_nsecom_snapshot_tbt_v7_1.message_length.size = 2

-- Parse: Message Length
nseindia_nsecom_snapshot_tbt_v7_1.message_length.parse = TvbRange.le_int

-- Display: Message Length
nseindia_nsecom_snapshot_tbt_v7_1.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nseindia_nsecom_snapshot_tbt_v7_1.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v7_1.message_length.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v7_1.message_length.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v7_1.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: Code identifying message type [1, Char]

nseindia_nsecom_snapshot_tbt_v7_1.message_type = {}

-- Size: Message Type
nseindia_nsecom_snapshot_tbt_v7_1.message_type.size = 1

-- Parse: Message Type
nseindia_nsecom_snapshot_tbt_v7_1.message_type.parse = TvbRange.string

-- Display: Message Type
nseindia_nsecom_snapshot_tbt_v7_1.message_type.labels = {
  ["N"] = "Message Type: New Order Message (N)",
  ["G"] = "Message Type: New Spread Order Message (G)",
}

nseindia_nsecom_snapshot_tbt_v7_1.message_type.display = function(value)
  return nseindia_nsecom_snapshot_tbt_v7_1.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nseindia_nsecom_snapshot_tbt_v7_1.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v7_1.message_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v7_1.message_type.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v7_1.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Records: Number of orders in the current message [4, Int]

nseindia_nsecom_snapshot_tbt_v7_1.number_of_records = {}

-- Size: Number Of Records
nseindia_nsecom_snapshot_tbt_v7_1.number_of_records.size = 4

-- Parse: Number Of Records
nseindia_nsecom_snapshot_tbt_v7_1.number_of_records.parse = TvbRange.le_int

-- Display: Number Of Records
nseindia_nsecom_snapshot_tbt_v7_1.number_of_records.display = function(value)
  return "Number Of Records: "..value
end

-- Dissect: Number Of Records
nseindia_nsecom_snapshot_tbt_v7_1.number_of_records.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v7_1.number_of_records.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v7_1.number_of_records.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v7_1.number_of_records.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.number_of_records, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: Day Unique Order Reference Number

nseindia_nsecom_snapshot_tbt_v7_1.order_id = {}

-- Size: Order Id
nseindia_nsecom_snapshot_tbt_v7_1.order_id.size = 8

-- Parse: Order Id
nseindia_nsecom_snapshot_tbt_v7_1.order_id.parse = TvbRange.le_float

-- Display: Order Id
nseindia_nsecom_snapshot_tbt_v7_1.order_id.display = function(value)
  return "Order Id: "..string.format("%.0f", value)
end

-- Dissect: Order Id
nseindia_nsecom_snapshot_tbt_v7_1.order_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v7_1.order_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v7_1.order_id.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v7_1.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Type: Order Type Values

nseindia_nsecom_snapshot_tbt_v7_1.order_type = {}

-- Size: Order Type
nseindia_nsecom_snapshot_tbt_v7_1.order_type.size = 1

-- Parse: Order Type
nseindia_nsecom_snapshot_tbt_v7_1.order_type.parse = TvbRange.string

-- Display: Order Type
nseindia_nsecom_snapshot_tbt_v7_1.order_type.labels = {
  ["B"] = "Order Type: Buy Order (B)",
  ["S"] = "Order Type: Sell Order (S)",
}

nseindia_nsecom_snapshot_tbt_v7_1.order_type.display = function(value)
  return nseindia_nsecom_snapshot_tbt_v7_1.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
nseindia_nsecom_snapshot_tbt_v7_1.order_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v7_1.order_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v7_1.order_type.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v7_1.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.order_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Price of the order (In Paise)

nseindia_nsecom_snapshot_tbt_v7_1.price = {}

-- Size: Price
nseindia_nsecom_snapshot_tbt_v7_1.price.size = 4

-- Parse: Price
nseindia_nsecom_snapshot_tbt_v7_1.price.parse = TvbRange.le_int

-- Display: Price
nseindia_nsecom_snapshot_tbt_v7_1.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nseindia_nsecom_snapshot_tbt_v7_1.price.translate = function(raw)
  return raw/100
end

-- Dissect: Price
nseindia_nsecom_snapshot_tbt_v7_1.price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v7_1.price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsecom_snapshot_tbt_v7_1.price.parse(range)
  local value = nseindia_nsecom_snapshot_tbt_v7_1.price.translate(raw)
  local display = nseindia_nsecom_snapshot_tbt_v7_1.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity: Quantity of the order

nseindia_nsecom_snapshot_tbt_v7_1.quantity = {}

-- Size: Quantity
nseindia_nsecom_snapshot_tbt_v7_1.quantity.size = 4

-- Parse: Quantity
nseindia_nsecom_snapshot_tbt_v7_1.quantity.parse = TvbRange.le_int

-- Display: Quantity
nseindia_nsecom_snapshot_tbt_v7_1.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
nseindia_nsecom_snapshot_tbt_v7_1.quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v7_1.quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v7_1.quantity.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v7_1.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request Status

nseindia_nsecom_snapshot_tbt_v7_1.request_status = {}

-- Size: Request Status
nseindia_nsecom_snapshot_tbt_v7_1.request_status.size = 1

-- Parse: Request Status
nseindia_nsecom_snapshot_tbt_v7_1.request_status.parse = TvbRange.string

-- Display: Request Status
nseindia_nsecom_snapshot_tbt_v7_1.request_status.labels = {
  ["S"] = "Request Status: Success (S)",
  ["E"] = "Request Status: Error (E)",
}

nseindia_nsecom_snapshot_tbt_v7_1.request_status.display = function(value)
  return nseindia_nsecom_snapshot_tbt_v7_1.request_status.labels[value] or "Request Status: Unknown("..value..")"
end

-- Dissect: Request Status
nseindia_nsecom_snapshot_tbt_v7_1.request_status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v7_1.request_status.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v7_1.request_status.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v7_1.request_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.request_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Response Message Type: cMsgType. Code identifying message type [1, Char]

nseindia_nsecom_snapshot_tbt_v7_1.response_message_type = {}

-- Size: Response Message Type
nseindia_nsecom_snapshot_tbt_v7_1.response_message_type.size = 1

-- Parse: Response Message Type
nseindia_nsecom_snapshot_tbt_v7_1.response_message_type.parse = TvbRange.string

-- Display: Response Message Type
nseindia_nsecom_snapshot_tbt_v7_1.response_message_type.labels = {
  ["B"] = "Response Message Type: Order Book Snapshot Recovery Response Message (B)",
}

nseindia_nsecom_snapshot_tbt_v7_1.response_message_type.display = function(value)
  return nseindia_nsecom_snapshot_tbt_v7_1.response_message_type.labels[value] or "Response Message Type: Unknown("..value..")"
end

-- Dissect: Response Message Type
nseindia_nsecom_snapshot_tbt_v7_1.response_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v7_1.response_message_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v7_1.response_message_type.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v7_1.response_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.response_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: Sequence number of the packet for this Stream Id, zero on a snapshot recovery
-- response [4, Uint]

nseindia_nsecom_snapshot_tbt_v7_1.sequence_number = {}

-- Size: Sequence Number
nseindia_nsecom_snapshot_tbt_v7_1.sequence_number.size = 4

-- Parse: Sequence Number
nseindia_nsecom_snapshot_tbt_v7_1.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
nseindia_nsecom_snapshot_tbt_v7_1.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nseindia_nsecom_snapshot_tbt_v7_1.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v7_1.sequence_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v7_1.sequence_number.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v7_1.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Size: Total size of the message, including snapshot header [4, Int]

nseindia_nsecom_snapshot_tbt_v7_1.size = {}

-- Size: Size
nseindia_nsecom_snapshot_tbt_v7_1.size.size = 4

-- Parse: Size
nseindia_nsecom_snapshot_tbt_v7_1.size.parse = TvbRange.le_int

-- Display: Size
nseindia_nsecom_snapshot_tbt_v7_1.size.display = function(value)
  return "Size: "..value
end

-- Dissect: Size
nseindia_nsecom_snapshot_tbt_v7_1.size.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v7_1.size.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v7_1.size.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v7_1.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Start Sequence Number: The value of this field should be zero

nseindia_nsecom_snapshot_tbt_v7_1.start_sequence_number = {}

-- Size: Start Sequence Number
nseindia_nsecom_snapshot_tbt_v7_1.start_sequence_number.size = 4

-- Parse: Start Sequence Number
nseindia_nsecom_snapshot_tbt_v7_1.start_sequence_number.parse = TvbRange.le_uint

-- Display: Start Sequence Number
nseindia_nsecom_snapshot_tbt_v7_1.start_sequence_number.display = function(value)
  return "Start Sequence Number: "..value
end

-- Dissect: Start Sequence Number
nseindia_nsecom_snapshot_tbt_v7_1.start_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v7_1.start_sequence_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v7_1.start_sequence_number.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v7_1.start_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.start_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stream Id: Unique Stream Reference

nseindia_nsecom_snapshot_tbt_v7_1.stream_id = {}

-- Size: Stream Id
nseindia_nsecom_snapshot_tbt_v7_1.stream_id.size = 2

-- Parse: Stream Id
nseindia_nsecom_snapshot_tbt_v7_1.stream_id.parse = TvbRange.le_int

-- Display: Stream Id
nseindia_nsecom_snapshot_tbt_v7_1.stream_id.display = function(value)
  return "Stream Id: "..value
end

-- Dissect: Stream Id
nseindia_nsecom_snapshot_tbt_v7_1.stream_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v7_1.stream_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v7_1.stream_id.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v7_1.stream_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.stream_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp: Time in nanoseconds from 01-Jan-1980 00:00:00

nseindia_nsecom_snapshot_tbt_v7_1.timestamp = {}

-- Size: Timestamp
nseindia_nsecom_snapshot_tbt_v7_1.timestamp.size = 8

-- Parse: Timestamp
nseindia_nsecom_snapshot_tbt_v7_1.timestamp.parse = TvbRange.le_int64

-- Dissect: Timestamp
nseindia_nsecom_snapshot_tbt_v7_1.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v7_1.timestamp.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v7_1.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.timestamp
  if nseindia_nsecom_snapshot_tbt_v7_1.timestamp_format == 3 then field = omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.timestamp_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = (value / UInt64(1000000000)):tonumber() + 315532800
  local nanos = (value % UInt64(1000000000)):tonumber()

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsecom_snapshot_tbt_v7_1.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, nanos))
    item:set_text("Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", seconds)..string.format("%09d", nanos).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsecom_snapshot_tbt_v7_1.zone_offset, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Token: Unique Contract Identifier

nseindia_nsecom_snapshot_tbt_v7_1.token = {}

-- Size: Token
nseindia_nsecom_snapshot_tbt_v7_1.token.size = 4

-- Parse: Token
nseindia_nsecom_snapshot_tbt_v7_1.token.parse = TvbRange.le_int

-- Display: Token
nseindia_nsecom_snapshot_tbt_v7_1.token.display = function(value)
  return "Token: "..value
end

-- Dissect: Token
nseindia_nsecom_snapshot_tbt_v7_1.token.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v7_1.token.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v7_1.token.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v7_1.token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.token, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trans Code: Transcode of the message [2, Short]

nseindia_nsecom_snapshot_tbt_v7_1.trans_code = {}

-- Size: Trans Code
nseindia_nsecom_snapshot_tbt_v7_1.trans_code.size = 2

-- Parse: Trans Code
nseindia_nsecom_snapshot_tbt_v7_1.trans_code.parse = TvbRange.le_int

-- Display: Trans Code
nseindia_nsecom_snapshot_tbt_v7_1.trans_code.display = function(value)
  if value == 10501 then
    return "Trans Code: Order Book Snapshot (10501)"
  end

  return "Trans Code: Unknown("..value..")"
end

-- Dissect: Trans Code
nseindia_nsecom_snapshot_tbt_v7_1.trans_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsecom_snapshot_tbt_v7_1.trans_code.size
  local range = buffer(offset, length)
  local value = nseindia_nsecom_snapshot_tbt_v7_1.trans_code.parse(range)
  local display = nseindia_nsecom_snapshot_tbt_v7_1.trans_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.trans_code, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect NseIndia NseCom Snapshot Tbt 7.1
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Order Book Snapshot Recovery Response Message: Sent by the Orderbook Snapshot Recovery Server to
-- indicate whether the request was processed successfully.

nseindia_nsecom_snapshot_tbt_v7_1.order_book_snapshot_recovery_response_message = {}

-- Size: Order Book Snapshot Recovery Response Message
nseindia_nsecom_snapshot_tbt_v7_1.order_book_snapshot_recovery_response_message.size =
  nseindia_nsecom_snapshot_tbt_v7_1.request_status.size

-- Display: Order Book Snapshot Recovery Response Message
nseindia_nsecom_snapshot_tbt_v7_1.order_book_snapshot_recovery_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Snapshot Recovery Response Message
nseindia_nsecom_snapshot_tbt_v7_1.order_book_snapshot_recovery_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Status: CHAR
  index, request_status = nseindia_nsecom_snapshot_tbt_v7_1.request_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book Snapshot Recovery Response Message
nseindia_nsecom_snapshot_tbt_v7_1.order_book_snapshot_recovery_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.order_book_snapshot_recovery_response_message, buffer(offset, 0))
    local index = nseindia_nsecom_snapshot_tbt_v7_1.order_book_snapshot_recovery_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_snapshot_tbt_v7_1.order_book_snapshot_recovery_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_snapshot_tbt_v7_1.order_book_snapshot_recovery_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Response Payload: Branch

nseindia_nsecom_snapshot_tbt_v7_1.response_payload = {}

-- Dispatch: Response Payload
nseindia_nsecom_snapshot_tbt_v7_1.response_payload.dispatch = {
  ["B"] = nseindia_nsecom_snapshot_tbt_v7_1.order_book_snapshot_recovery_response_message.dissect,
}

-- Dissect: Response Payload
nseindia_nsecom_snapshot_tbt_v7_1.response_payload.dissect = function(buffer, offset, packet, parent, response_message_type)
  local dissect = nseindia_nsecom_snapshot_tbt_v7_1.response_payload.dispatch[response_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Response Message: STREAM_DATA. First field is always Message Type and must be read/interpreted
-- first.

nseindia_nsecom_snapshot_tbt_v7_1.response_message = {}

-- Size: Response Message
nseindia_nsecom_snapshot_tbt_v7_1.response_message.size = function(buffer, offset)
  local index = 0

  return buffer:len() - (offset + index)
end

-- Display: Response Message
nseindia_nsecom_snapshot_tbt_v7_1.response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Response Message
nseindia_nsecom_snapshot_tbt_v7_1.response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Response Message Type: Char
  index, response_message_type = nseindia_nsecom_snapshot_tbt_v7_1.response_message_type.dissect(buffer, index, packet, parent)

  -- Dependency for Response Payload
  local end_of_payload = buffer:len()

  -- Response Payload: Runtime Type with 1 branches
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Response Payload: Runtime Type with 1 branches
    index = nseindia_nsecom_snapshot_tbt_v7_1.response_payload.dissect(buffer, index, packet, parent, response_message_type)

    -- Stop where the entry's dispatch names nothing it dissects
    if index <= start_of_entry then
      parent:add_proto_expert_info(omi_nseindia_nsecom_snapshot_tbt_v7_1.experts.response_message_type_unknown, "Response Message Type "..tostring(response_message_type).." names nothing Response Payload dissects")
      break
    end
  end

  return index
end

-- Dissect: Response Message
nseindia_nsecom_snapshot_tbt_v7_1.response_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.response_message, buffer(offset, 0))
    local index = nseindia_nsecom_snapshot_tbt_v7_1.response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_snapshot_tbt_v7_1.response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_snapshot_tbt_v7_1.response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Stream Header: STREAM_HEADER. For this message the sequence number will have the value 0.

nseindia_nsecom_snapshot_tbt_v7_1.stream_header = {}

-- Size: Stream Header
nseindia_nsecom_snapshot_tbt_v7_1.stream_header.size =
  nseindia_nsecom_snapshot_tbt_v7_1.message_length.size + 
  nseindia_nsecom_snapshot_tbt_v7_1.stream_id.size + 
  nseindia_nsecom_snapshot_tbt_v7_1.sequence_number.size

-- Display: Stream Header
nseindia_nsecom_snapshot_tbt_v7_1.stream_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stream Header
nseindia_nsecom_snapshot_tbt_v7_1.stream_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: Short
  index, message_length = nseindia_nsecom_snapshot_tbt_v7_1.message_length.dissect(buffer, index, packet, parent)

  -- Stream Id: SHORT
  index, stream_id = nseindia_nsecom_snapshot_tbt_v7_1.stream_id.dissect(buffer, index, packet, parent)

  -- Sequence Number: Uint
  index, sequence_number = nseindia_nsecom_snapshot_tbt_v7_1.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stream Header
nseindia_nsecom_snapshot_tbt_v7_1.stream_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.stream_header, buffer(offset, 0))
    local index = nseindia_nsecom_snapshot_tbt_v7_1.stream_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_snapshot_tbt_v7_1.stream_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_snapshot_tbt_v7_1.stream_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Response Packet: Snapshot recovery status answered before the snapshot buffer, behind the Stream
-- Header of the multicast feed.

nseindia_nsecom_snapshot_tbt_v7_1.response_packet = {}

-- Verify required size of Tcp packet
nseindia_nsecom_snapshot_tbt_v7_1.response_packet.requiredsize = function(buffer)
  return buffer:len() >= nseindia_nsecom_snapshot_tbt_v7_1.stream_header.size + nseindia_nsecom_snapshot_tbt_v7_1.response_message_type.size
end

-- Dissect Response Packet
nseindia_nsecom_snapshot_tbt_v7_1.response_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Stream Header: Struct of 3 fields
  index, stream_header = nseindia_nsecom_snapshot_tbt_v7_1.stream_header.dissect(buffer, index, packet, parent)

  -- Response Message: Struct of 2 fields
  index, response_message = nseindia_nsecom_snapshot_tbt_v7_1.response_message.dissect(buffer, index, packet, parent)

  return index
end

-----------------------------------------------------------------------
-- Order Book Snapshot Recovery Request Message: Sent to the Orderbook Snapshot Recovery Server to
-- request the order book snapshot.

nseindia_nsecom_snapshot_tbt_v7_1.order_book_snapshot_recovery_request_message = {}

-- Size: Order Book Snapshot Recovery Request Message
nseindia_nsecom_snapshot_tbt_v7_1.order_book_snapshot_recovery_request_message.size =
  nseindia_nsecom_snapshot_tbt_v7_1.stream_id.size + 
  nseindia_nsecom_snapshot_tbt_v7_1.start_sequence_number.size + 
  nseindia_nsecom_snapshot_tbt_v7_1.end_sequence_number.size

-- Display: Order Book Snapshot Recovery Request Message
nseindia_nsecom_snapshot_tbt_v7_1.order_book_snapshot_recovery_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Snapshot Recovery Request Message
nseindia_nsecom_snapshot_tbt_v7_1.order_book_snapshot_recovery_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stream Id: SHORT
  index, stream_id = nseindia_nsecom_snapshot_tbt_v7_1.stream_id.dissect(buffer, index, packet, parent)

  -- Start Sequence Number: UINT
  index, start_sequence_number = nseindia_nsecom_snapshot_tbt_v7_1.start_sequence_number.dissect(buffer, index, packet, parent)

  -- End Sequence Number: UINT
  index, end_sequence_number = nseindia_nsecom_snapshot_tbt_v7_1.end_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book Snapshot Recovery Request Message
nseindia_nsecom_snapshot_tbt_v7_1.order_book_snapshot_recovery_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.order_book_snapshot_recovery_request_message, buffer(offset, 0))
    local index = nseindia_nsecom_snapshot_tbt_v7_1.order_book_snapshot_recovery_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_snapshot_tbt_v7_1.order_book_snapshot_recovery_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_snapshot_tbt_v7_1.order_book_snapshot_recovery_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Payload: Branch

nseindia_nsecom_snapshot_tbt_v7_1.client_payload = {}

-- Dispatch: Client Payload
nseindia_nsecom_snapshot_tbt_v7_1.client_payload.dispatch = {
  ["O"] = nseindia_nsecom_snapshot_tbt_v7_1.order_book_snapshot_recovery_request_message.dissect,
}

-- Dissect: Client Payload
nseindia_nsecom_snapshot_tbt_v7_1.client_payload.dissect = function(buffer, offset, packet, parent, client_message_type)
  local dissect = nseindia_nsecom_snapshot_tbt_v7_1.client_payload.dispatch[client_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Client Message: Client request. First field is always Message Type and must be read/interpreted
-- first.

nseindia_nsecom_snapshot_tbt_v7_1.client_message = {}

-- Size: Client Message
nseindia_nsecom_snapshot_tbt_v7_1.client_message.size = function(buffer, offset)
  local index = 0

  return buffer:len() - (offset + index)
end

-- Display: Client Message
nseindia_nsecom_snapshot_tbt_v7_1.client_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Message
nseindia_nsecom_snapshot_tbt_v7_1.client_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Message Type: Char
  index, client_message_type = nseindia_nsecom_snapshot_tbt_v7_1.client_message_type.dissect(buffer, index, packet, parent)

  -- Dependency for Client Payload
  local end_of_payload = buffer:len()

  -- Client Payload: Runtime Type with 1 branches
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Client Payload: Runtime Type with 1 branches
    index = nseindia_nsecom_snapshot_tbt_v7_1.client_payload.dissect(buffer, index, packet, parent, client_message_type)

    -- Stop where the entry's dispatch names nothing it dissects
    if index <= start_of_entry then
      parent:add_proto_expert_info(omi_nseindia_nsecom_snapshot_tbt_v7_1.experts.client_message_type_unknown, "Client Message Type "..tostring(client_message_type).." names nothing Client Payload dissects")
      break
    end
  end

  return index
end

-- Dissect: Client Message
nseindia_nsecom_snapshot_tbt_v7_1.client_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.client_message, buffer(offset, 0))
    local index = nseindia_nsecom_snapshot_tbt_v7_1.client_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_snapshot_tbt_v7_1.client_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_snapshot_tbt_v7_1.client_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Packet: Snapshot recovery request sent by the client. Carries no header.

nseindia_nsecom_snapshot_tbt_v7_1.client_packet = {}

-- Verify required size of Tcp packet
nseindia_nsecom_snapshot_tbt_v7_1.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nseindia_nsecom_snapshot_tbt_v7_1.client_message_type.size
end

-- Dissect Client Packet
nseindia_nsecom_snapshot_tbt_v7_1.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Client Message: Struct of 2 fields
  index, client_message = nseindia_nsecom_snapshot_tbt_v7_1.client_message.dissect(buffer, index, packet, parent)

  return index
end

-----------------------------------------------------------------------
-- New Spread Order Message: Outstanding spread order in the order book at the last snapshot
-- refresh.

nseindia_nsecom_snapshot_tbt_v7_1.new_spread_order_message = {}

-- Size: New Spread Order Message
nseindia_nsecom_snapshot_tbt_v7_1.new_spread_order_message.size =
  nseindia_nsecom_snapshot_tbt_v7_1.timestamp.size + 
  nseindia_nsecom_snapshot_tbt_v7_1.order_id.size + 
  nseindia_nsecom_snapshot_tbt_v7_1.token.size + 
  nseindia_nsecom_snapshot_tbt_v7_1.order_type.size + 
  nseindia_nsecom_snapshot_tbt_v7_1.price.size + 
  nseindia_nsecom_snapshot_tbt_v7_1.quantity.size

-- Display: New Spread Order Message
nseindia_nsecom_snapshot_tbt_v7_1.new_spread_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Spread Order Message
nseindia_nsecom_snapshot_tbt_v7_1.new_spread_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: LONG
  index, timestamp = nseindia_nsecom_snapshot_tbt_v7_1.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: DOUBLE
  index, order_id = nseindia_nsecom_snapshot_tbt_v7_1.order_id.dissect(buffer, index, packet, parent)

  -- Token: INT
  index, token = nseindia_nsecom_snapshot_tbt_v7_1.token.dissect(buffer, index, packet, parent)

  -- Order Type: CHAR
  index, order_type = nseindia_nsecom_snapshot_tbt_v7_1.order_type.dissect(buffer, index, packet, parent)

  -- Price: INT
  index, price = nseindia_nsecom_snapshot_tbt_v7_1.price.dissect(buffer, index, packet, parent)

  -- Quantity: INT
  index, quantity = nseindia_nsecom_snapshot_tbt_v7_1.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Spread Order Message
nseindia_nsecom_snapshot_tbt_v7_1.new_spread_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.new_spread_order_message, buffer(offset, 0))
    local index = nseindia_nsecom_snapshot_tbt_v7_1.new_spread_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_snapshot_tbt_v7_1.new_spread_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_snapshot_tbt_v7_1.new_spread_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Order Message: Outstanding normal order in the order book at the last snapshot refresh.

nseindia_nsecom_snapshot_tbt_v7_1.new_order_message = {}

-- Size: New Order Message
nseindia_nsecom_snapshot_tbt_v7_1.new_order_message.size =
  nseindia_nsecom_snapshot_tbt_v7_1.timestamp.size + 
  nseindia_nsecom_snapshot_tbt_v7_1.order_id.size + 
  nseindia_nsecom_snapshot_tbt_v7_1.token.size + 
  nseindia_nsecom_snapshot_tbt_v7_1.order_type.size + 
  nseindia_nsecom_snapshot_tbt_v7_1.price.size + 
  nseindia_nsecom_snapshot_tbt_v7_1.quantity.size

-- Display: New Order Message
nseindia_nsecom_snapshot_tbt_v7_1.new_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Message
nseindia_nsecom_snapshot_tbt_v7_1.new_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: LONG
  index, timestamp = nseindia_nsecom_snapshot_tbt_v7_1.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: DOUBLE
  index, order_id = nseindia_nsecom_snapshot_tbt_v7_1.order_id.dissect(buffer, index, packet, parent)

  -- Token: INT
  index, token = nseindia_nsecom_snapshot_tbt_v7_1.token.dissect(buffer, index, packet, parent)

  -- Order Type: CHAR
  index, order_type = nseindia_nsecom_snapshot_tbt_v7_1.order_type.dissect(buffer, index, packet, parent)

  -- Price: INT
  index, price = nseindia_nsecom_snapshot_tbt_v7_1.price.dissect(buffer, index, packet, parent)

  -- Quantity: INT
  index, quantity = nseindia_nsecom_snapshot_tbt_v7_1.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Message
nseindia_nsecom_snapshot_tbt_v7_1.new_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.new_order_message, buffer(offset, 0))
    local index = nseindia_nsecom_snapshot_tbt_v7_1.new_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_snapshot_tbt_v7_1.new_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_snapshot_tbt_v7_1.new_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

nseindia_nsecom_snapshot_tbt_v7_1.payload = {}

-- Dispatch: Payload
nseindia_nsecom_snapshot_tbt_v7_1.payload.dispatch = {
  ["N"] = nseindia_nsecom_snapshot_tbt_v7_1.new_order_message.dissect,
  ["G"] = nseindia_nsecom_snapshot_tbt_v7_1.new_spread_order_message.dissect,
}

-- Dissect: Payload
nseindia_nsecom_snapshot_tbt_v7_1.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nseindia_nsecom_snapshot_tbt_v7_1.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message: Order Book message. First field is always Message Type and must be read/interpreted
-- first.

nseindia_nsecom_snapshot_tbt_v7_1.message = {}

-- Calculate size of: Message
nseindia_nsecom_snapshot_tbt_v7_1.message.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nsecom_snapshot_tbt_v7_1.message_type.size

  -- Calculate runtime size of Payload field
  local payload_offset = offset + index
  local payload_type = buffer(payload_offset - 1, 1):string()
  index = index + nseindia_nsecom_snapshot_tbt_v7_1.payload.size(buffer, payload_offset, payload_type)

  return index
end

-- Display: Message
nseindia_nsecom_snapshot_tbt_v7_1.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nseindia_nsecom_snapshot_tbt_v7_1.message.fields = function(buffer, offset, packet, parent, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Type: Char
  index, message_type = nseindia_nsecom_snapshot_tbt_v7_1.message_type.dissect(buffer, index, packet, parent)

  -- Payload: Runtime Type with 2 branches
  index = nseindia_nsecom_snapshot_tbt_v7_1.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nseindia_nsecom_snapshot_tbt_v7_1.message.dissect = function(buffer, offset, packet, parent, message_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.message, buffer(offset, 0))
    local index = nseindia_nsecom_snapshot_tbt_v7_1.message.fields(buffer, offset, packet, parent, message_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_snapshot_tbt_v7_1.message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_snapshot_tbt_v7_1.message.fields(buffer, offset, packet, parent, message_index)
  end
end

-----------------------------------------------------------------------
-- Snapshot Header: Snapshot header has a size of 16 bytes

nseindia_nsecom_snapshot_tbt_v7_1.snapshot_header = {}

-- Size: Snapshot Header
nseindia_nsecom_snapshot_tbt_v7_1.snapshot_header.size =
  nseindia_nsecom_snapshot_tbt_v7_1.trans_code.size + 
  nseindia_nsecom_snapshot_tbt_v7_1.size.size + 
  nseindia_nsecom_snapshot_tbt_v7_1.number_of_records.size + 
  nseindia_nsecom_snapshot_tbt_v7_1.last_sequence_number.size + 
  nseindia_nsecom_snapshot_tbt_v7_1.stream_id.size

-- Display: Snapshot Header
nseindia_nsecom_snapshot_tbt_v7_1.snapshot_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Header
nseindia_nsecom_snapshot_tbt_v7_1.snapshot_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trans Code: Short
  index, trans_code = nseindia_nsecom_snapshot_tbt_v7_1.trans_code.dissect(buffer, index, packet, parent)

  -- Size: Int
  index, size = nseindia_nsecom_snapshot_tbt_v7_1.size.dissect(buffer, index, packet, parent)

  -- Number Of Records: Int
  index, number_of_records = nseindia_nsecom_snapshot_tbt_v7_1.number_of_records.dissect(buffer, index, packet, parent)

  -- Last Sequence Number: Uint
  index, last_sequence_number = nseindia_nsecom_snapshot_tbt_v7_1.last_sequence_number.dissect(buffer, index, packet, parent)

  -- Stream Id: SHORT
  index, stream_id = nseindia_nsecom_snapshot_tbt_v7_1.stream_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Header
nseindia_nsecom_snapshot_tbt_v7_1.snapshot_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1.fields.snapshot_header, buffer(offset, 0))
    local index = nseindia_nsecom_snapshot_tbt_v7_1.snapshot_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsecom_snapshot_tbt_v7_1.snapshot_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsecom_snapshot_tbt_v7_1.snapshot_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: Single buffer containing the Snapshot Header followed by all Order Book messages.

nseindia_nsecom_snapshot_tbt_v7_1.packet = {}

-- Verify required size of Tcp packet
nseindia_nsecom_snapshot_tbt_v7_1.packet.requiredsize = function(buffer)
  return buffer:len() >= nseindia_nsecom_snapshot_tbt_v7_1.snapshot_header.size
end

-- Dissect Packet
nseindia_nsecom_snapshot_tbt_v7_1.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Snapshot Header: Struct of 5 fields
  index, snapshot_header = nseindia_nsecom_snapshot_tbt_v7_1.snapshot_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Number Of Records
  local number_of_records = buffer(index - 10, 4):le_int()

  -- Repeating: Message
  for message_index = 1, number_of_records do
    index, message = nseindia_nsecom_snapshot_tbt_v7_1.message.dissect(buffer, index, packet, parent, message_index)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nseindia_nsecom_snapshot_tbt_v7_1.init()
end

-- Connection roles for NseIndia NseCom Snapshot Tbt 7.1: Client is the initiator, Server is the acceptor, Server is the acceptor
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
nseindia_nsecom_snapshot_tbt_v7_1.role = function(packet, buffer)
  if omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.acceptor_port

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
    if buffer ~= nil and not nseindia_nsecom_snapshot_tbt_v7_1.client_packet.fingerprint(buffer) and (nseindia_nsecom_snapshot_tbt_v7_1.packet.fingerprint(buffer) or nseindia_nsecom_snapshot_tbt_v7_1.response_packet.fingerprint(buffer)) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_nseindia_nsecom_snapshot_tbt_v7_1.prefs.swap_sides then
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
nseindia_nsecom_snapshot_tbt_v7_1.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for NseIndia NseCom Snapshot Tbt 7.1
function omi_nseindia_nsecom_snapshot_tbt_v7_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nseindia_nsecom_snapshot_tbt_v7_1.name

  local role = nseindia_nsecom_snapshot_tbt_v7_1.role(packet, buffer)

  if role == "initiator" then
    local length = buffer:len()
    local offset = 0

    -- Dissect each message the segment carries
    while offset < length do
      local protocol = tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1, buffer(offset), omi_nseindia_nsecom_snapshot_tbt_v7_1.description, "("..(length - offset).." Bytes)")
      local consumed = nseindia_nsecom_snapshot_tbt_v7_1.client_packet.dissect(buffer(offset):tvb(), packet, protocol)

      if consumed == nil or consumed <= 0 then
        return offset
      end

      tree.set_len(protocol, consumed)
      offset = offset + consumed
    end

    return offset
  end

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries with the tree it matches
  while index < length do
    local entry = buffer(index):tvb()

    if nseindia_nsecom_snapshot_tbt_v7_1.packet.recognized(entry) then
      -- Packet: framed by its own length
      local remaining = length - index

      -- The message length lives in the header: wait for the header before reading it
      if remaining < nseindia_nsecom_snapshot_tbt_v7_1.snapshot_header.size then
        packet.desegment_offset = index
        packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
        return length
      end

      local size = buffer(index + 2, 4):le_int()
      -- Stop where the size cannot hold what it is read from: no message after it can be found
      if size < 16 then
        parent:add_proto_expert_info(omi_nseindia_nsecom_snapshot_tbt_v7_1.experts.size_too_small, "Packet of "..size.." bytes ends inside its Snapshot Header")
        return length
      end

      -- A message split across segments: ask TCP for exactly the bytes still missing
      if remaining < size then
        packet.desegment_offset = index
        packet.desegment_len = size - remaining
        return length
      end

      local protocol = tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1, buffer(index, size), omi_nseindia_nsecom_snapshot_tbt_v7_1.description, "("..size.." Bytes)")
      nseindia_nsecom_snapshot_tbt_v7_1.packet.dissect(buffer(index, size):tvb(), packet, protocol)
      tree.set_len(protocol, size)
      index = index + size
    elseif nseindia_nsecom_snapshot_tbt_v7_1.response_packet.recognized(entry) then
      -- Response Packet: framed by its own length
      local remaining = length - index

      -- The message length lives in the header: wait for the header before reading it
      if remaining < nseindia_nsecom_snapshot_tbt_v7_1.stream_header.size then
        packet.desegment_offset = index
        packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
        return length
      end

      local size = buffer(index, 2):le_int()
      -- Stop where the size cannot hold what it is read from: no message after it can be found
      if size < 8 then
        parent:add_proto_expert_info(omi_nseindia_nsecom_snapshot_tbt_v7_1.experts.message_length_too_small, "Response Packet of "..size.." bytes ends inside its Stream Header")
        return length
      end

      -- A message split across segments: ask TCP for exactly the bytes still missing
      if remaining < size then
        packet.desegment_offset = index
        packet.desegment_len = size - remaining
        return length
      end

      local protocol = tree.add(parent, omi_nseindia_nsecom_snapshot_tbt_v7_1, buffer(index, size), omi_nseindia_nsecom_snapshot_tbt_v7_1.description, "("..size.." Bytes)")
      nseindia_nsecom_snapshot_tbt_v7_1.response_packet.dissect(buffer(index, size):tvb(), packet, protocol)
      tree.set_len(protocol, size)
      index = index + size
    else
      -- No tree matches yet: wait while the tail is too short to tell, else stop
      if length - index < math.max(nseindia_nsecom_snapshot_tbt_v7_1.snapshot_header.size, nseindia_nsecom_snapshot_tbt_v7_1.stream_header.size + nseindia_nsecom_snapshot_tbt_v7_1.response_message_type.size) then
        packet.desegment_offset = index
        packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
        return length
      end

      return index
    end
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
nseindia_nsecom_snapshot_tbt_v7_1.packet.fingerprint = function(buffer)
  if buffer:len() < 17 then
    return false
  end

  local message_type = buffer(16, 1):string()

  -- New Order Message
  if message_type == "N" then
    return true
  end

  -- New Spread Order Message
  if message_type == "G" then
    return true
  end

  return false
end

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nseindia_nsecom_snapshot_tbt_v7_1.client_packet.fingerprint = function(buffer)
  if buffer:len() < 1 then
    return false
  end

  local client_message_type = buffer(0, 1):string()

  -- Order Book Snapshot Recovery Request Message
  if client_message_type == "O" then
    return true
  end

  return false
end

-- Fingerprint of Response Packet: would its message dispatch accept this frame?
nseindia_nsecom_snapshot_tbt_v7_1.response_packet.fingerprint = function(buffer)
  if buffer:len() < 9 then
    return false
  end

  local response_message_type = buffer(8, 1):string()

  -- Order Book Snapshot Recovery Response Message
  if response_message_type == "B" then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Trans Code Field
nseindia_nsecom_snapshot_tbt_v7_1.trans_code.packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 0 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(0, 2):le_int()

  if value == 10501 then
    return true
  end

  return false
end

-- Recognize NseIndia NseCom Snapshot Tbt 7.1: does the frame pass every check of its heuristic?
nseindia_nsecom_snapshot_tbt_v7_1.packet.recognized = function(buffer)
  -- Verify packet length
  if not nseindia_nsecom_snapshot_tbt_v7_1.packet.requiredsize(buffer) then return false end

  -- Verify Trans Code
  if not nseindia_nsecom_snapshot_tbt_v7_1.trans_code.packet_verify(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not nseindia_nsecom_snapshot_tbt_v7_1.packet.fingerprint(buffer) then return false end

  return true
end


-- Recognize NseIndia NseCom Snapshot Tbt 7.1: does the frame pass every check of its heuristic?
nseindia_nsecom_snapshot_tbt_v7_1.response_packet.recognized = function(buffer)
  -- Verify packet length
  if not nseindia_nsecom_snapshot_tbt_v7_1.response_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp response packet message dispatch
  if not nseindia_nsecom_snapshot_tbt_v7_1.response_packet.fingerprint(buffer) then return false end

  return true
end


-- Dissector Heuristic for NseIndia NseCom Snapshot Tbt 7.1 (Tcp): claim a frame any of Packet, Response Packet recognises
local function omi_nseindia_nsecom_snapshot_tbt_v7_1_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify the frame is one the side sends
  if not (nseindia_nsecom_snapshot_tbt_v7_1.packet.recognized(buffer) or nseindia_nsecom_snapshot_tbt_v7_1.response_packet.recognized(buffer)) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nseindia_nsecom_snapshot_tbt_v7_1
  omi_nseindia_nsecom_snapshot_tbt_v7_1.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for NseIndia NseCom Snapshot Tbt 7.1 (Tcp)
local function omi_nseindia_nsecom_snapshot_tbt_v7_1_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nseindia_nsecom_snapshot_tbt_v7_1.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nseindia_nsecom_snapshot_tbt_v7_1.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nseindia_nsecom_snapshot_tbt_v7_1
  omi_nseindia_nsecom_snapshot_tbt_v7_1.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for NseIndia NseCom Snapshot Tbt 7.1 (Tcp): apply the heuristic of the sender's connection role
local function omi_nseindia_nsecom_snapshot_tbt_v7_1_tcp_heuristic(buffer, packet, parent)
  local role = nseindia_nsecom_snapshot_tbt_v7_1.role(packet)
  local initiator = omi_nseindia_nsecom_snapshot_tbt_v7_1_tcp_initiator_heuristic
  local acceptor = omi_nseindia_nsecom_snapshot_tbt_v7_1_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nseindia_nsecom_snapshot_tbt_v7_1.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nseindia_nsecom_snapshot_tbt_v7_1.swap(packet)

  return false
end

-- Register Heuristics for NseIndia NseCom Snapshot Tbt 7.1
omi_nseindia_nsecom_snapshot_tbt_v7_1:register_heuristic("tcp", omi_nseindia_nsecom_snapshot_tbt_v7_1_tcp_heuristic)

-- Register NseIndia NseCom Snapshot Tbt 7.1 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nseindia_nsecom_snapshot_tbt_v7_1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Stock Exchange of India Ltd
--   Version: 7.1
--   Date: Tuesday, September 1, 2026
--   Specification: MTBT_FO_NNF_PROTOCOL_7.1_20260902170959.pdf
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
