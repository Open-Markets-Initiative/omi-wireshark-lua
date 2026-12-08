-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Iex IexEquities IexTpGapFill Tcp 1.26 Protocol
local omi_iex_iexequities_iextpgapfill_tcp_v1_26 = Proto("Omi.Iex.IexEquities.IexTpGapFill.Tcp.v1.26", "Iex IexEquities IexTpGapFill Tcp 1.26")

-- Protocol table
local iex_iexequities_iextpgapfill_tcp_v1_26 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Iex IexEquities IexTpGapFill Tcp 1.26 Fields
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.channel_id = ProtoField.new("Channel Id", "iex.iexequities.iextpgapfill.tcp.v1.26.channelid", ftypes.UINT32, nil, nil, nil, "Identifies the stream of bytes sequenced messages")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.first_message_sequence_number = ProtoField.new("First Message Sequence Number", "iex.iexequities.iextpgapfill.tcp.v1.26.firstmessagesequencenumber", ftypes.INT64, nil, nil, nil, "Sequence of the first message in the segment")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.last_message_sequence_number = ProtoField.new("Last Message Sequence Number", "iex.iexequities.iextpgapfill.tcp.v1.26.lastmessagesequencenumber", ftypes.INT64, nil, nil, nil, "Sequence of the last message requested")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.message_count = ProtoField.new("Message Count", "iex.iexequities.iextpgapfill.tcp.v1.26.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages in the payload")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.message_data = ProtoField.new("Message Data", "iex.iexequities.iextpgapfill.tcp.v1.26.messagedata", ftypes.BYTES, nil, nil, nil, "Raw message bytes")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.message_length = ProtoField.new("Message Length", "iex.iexequities.iextpgapfill.tcp.v1.26.messagelength", ftypes.UINT16, nil, nil, nil, "Length of the message")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.message_protocol_id = ProtoField.new("Message Protocol Id", "iex.iexequities.iextpgapfill.tcp.v1.26.messageprotocolid", ftypes.UINT16, nil, nil, nil, "Unique identifier of the higher layer protocol")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.message_type = ProtoField.new("Message Type", "iex.iexequities.iextpgapfill.tcp.v1.26.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.payload_length = ProtoField.new("Payload Length", "iex.iexequities.iextpgapfill.tcp.v1.26.payloadlength", ftypes.UINT16, nil, nil, nil, "Byte length of the payload")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.request_range = ProtoField.new("Request Range", "iex.iexequities.iextpgapfill.tcp.v1.26.requestrange", ftypes.STRING, nil, nil, nil, "One of the Request Range Blocks the request's Request Range Count says follow its header")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.request_range_block = ProtoField.new("Request Range Block", "iex.iexequities.iextpgapfill.tcp.v1.26.requestrangeblock", ftypes.STRING, nil, nil, nil, "Request Range Block (Sequenced Messages): the run requested, inclusive of both numbers")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.request_range_count = ProtoField.new("Request Range Count", "iex.iexequities.iextpgapfill.tcp.v1.26.requestrangecount", ftypes.UINT32, nil, nil, nil, "Number of ranges requested")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.request_type = ProtoField.new("Request Type", "iex.iexequities.iextpgapfill.tcp.v1.26.requesttype", ftypes.UINT8, nil, nil, nil, "How the Request Range Blocks are specified: 1 Sequenced Messages, 2 Bytestream")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.reserved = ProtoField.new("Reserved", "iex.iexequities.iextpgapfill.tcp.v1.26.reserved", ftypes.BYTES, nil, nil, nil, "Reserved byte")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.send_time_utc = ProtoField.new("Send Time", "iex.iexequities.iextpgapfill.tcp.v1.26.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Send time of segment")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.send_time = ProtoField.new("Send Time", "iex.iexequities.iextpgapfill.tcp.v1.26.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Send time of segment")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.session_id = ProtoField.new("Session Id", "iex.iexequities.iextpgapfill.tcp.v1.26.sessionid", ftypes.UINT32, nil, nil, nil, "Identifies the session")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.stream_offset = ProtoField.new("Stream Offset", "iex.iexequities.iextpgapfill.tcp.v1.26.streamoffset", ftypes.INT64, nil, nil, nil, "Byte offset of the data stream")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.version = ProtoField.new("Version", "iex.iexequities.iextpgapfill.tcp.v1.26.version", ftypes.UINT8, nil, nil, nil, "Version of transport specification")

-- Iex IexEquities IexTpGapFill Tcp 1.26 Framing
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.gap_fill_request_message = ProtoField.new("Gap Fill Request Message", "iex.iexequities.iextpgapfill.tcp.v1.26.gapfillrequestmessage", ftypes.STRING, nil, nil, nil, "\"The Gap Fill Request is sent to request the retransmission of a particular message, a group of messages, or a portion of the bytestream\"")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.iextp_header = ProtoField.new("Iextp Header", "iex.iexequities.iextpgapfill.tcp.v1.26.iextpheader", ftypes.STRING, nil, nil, nil, "IexTp packet header")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.message = ProtoField.new("Message", "iex.iexequities.iextpgapfill.tcp.v1.26.message", ftypes.STRING, nil, nil, nil, "IexTp message")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.message_header = ProtoField.new("Message Header", "iex.iexequities.iextpgapfill.tcp.v1.26.messageheader", ftypes.STRING, nil, nil, nil, "IexTp message header")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.packet = ProtoField.new("Packet", "iex.iexequities.iextpgapfill.tcp.v1.26.packet", ftypes.STRING, nil, nil, nil, "IexTp Udp Packet")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.request_packet = ProtoField.new("Request Packet", "iex.iexequities.iextpgapfill.tcp.v1.26.requestpacket", ftypes.STRING, nil, nil, nil, "A Gap Fill Request: its header, then the Request Range Blocks it counts")

-- Iex IexEquities IexTpGapFill Tcp 1.26 Generated Fields
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.message_index = ProtoField.new("Message Index", "iex.iexequities.iextpgapfill.tcp.v1.26.messageindex", ftypes.UINT16)
omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.request_range_index = ProtoField.new("Request Range Index", "iex.iexequities.iextpgapfill.tcp.v1.26.requestrangeindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Iex IexEquities IexTpGapFill Tcp 1.26 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
iex_iexequities_iextpgapfill_tcp_v1_26.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Iex IexEquities IexTpGapFill Tcp 1.26 Element Dissection Options
show.structs = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Iex IexEquities IexTpGapFill Tcp 1.26 Show Options
omi_iex_iexequities_iextpgapfill_tcp_v1_26.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_iex_iexequities_iextpgapfill_tcp_v1_26.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_iex_iexequities_iextpgapfill_tcp_v1_26.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_iex_iexequities_iextpgapfill_tcp_v1_26.prefs_changed()

  -- Check if preferences have changed
  if show.headers ~= omi_iex_iexequities_iextpgapfill_tcp_v1_26.prefs.show_headers then
    show.headers = omi_iex_iexequities_iextpgapfill_tcp_v1_26.prefs.show_headers
  end
  if show.padding ~= omi_iex_iexequities_iextpgapfill_tcp_v1_26.prefs.show_padding then
    show.padding = omi_iex_iexequities_iextpgapfill_tcp_v1_26.prefs.show_padding
  end
  if show.structs ~= omi_iex_iexequities_iextpgapfill_tcp_v1_26.prefs.show_structs then
    show.structs = omi_iex_iexequities_iextpgapfill_tcp_v1_26.prefs.show_structs
  end
  if show.indexes ~= omi_iex_iexequities_iextpgapfill_tcp_v1_26.prefs.show_indexes then
    show.indexes = omi_iex_iexequities_iextpgapfill_tcp_v1_26.prefs.show_indexes
  end
  if iex_iexequities_iextpgapfill_tcp_v1_26.timestamp_format ~= omi_iex_iexequities_iextpgapfill_tcp_v1_26.prefs.timestamp_format then
    iex_iexequities_iextpgapfill_tcp_v1_26.timestamp_format = omi_iex_iexequities_iextpgapfill_tcp_v1_26.prefs.timestamp_format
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
-- Iex IexEquities IexTpGapFill Tcp 1.26 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Channel Id: Identifies the stream of bytes sequenced messages

iex_iexequities_iextpgapfill_tcp_v1_26.channel_id = {}

-- Size: Channel Id
iex_iexequities_iextpgapfill_tcp_v1_26.channel_id.size = 4

-- Parse: Channel Id
iex_iexequities_iextpgapfill_tcp_v1_26.channel_id.parse = TvbRange.le_uint

-- Display: Channel Id
iex_iexequities_iextpgapfill_tcp_v1_26.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
iex_iexequities_iextpgapfill_tcp_v1_26.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpgapfill_tcp_v1_26.channel_id.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpgapfill_tcp_v1_26.channel_id.parse(range)
  local display = iex_iexequities_iextpgapfill_tcp_v1_26.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.channel_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- First Message Sequence Number: Sequence of the first message in the segment

iex_iexequities_iextpgapfill_tcp_v1_26.first_message_sequence_number = {}

-- Size: First Message Sequence Number
iex_iexequities_iextpgapfill_tcp_v1_26.first_message_sequence_number.size = 8

-- Parse: First Message Sequence Number
iex_iexequities_iextpgapfill_tcp_v1_26.first_message_sequence_number.parse = TvbRange.le_int64

-- Display: First Message Sequence Number
iex_iexequities_iextpgapfill_tcp_v1_26.first_message_sequence_number.display = function(value)
  return "First Message Sequence Number: "..value
end

-- Dissect: First Message Sequence Number
iex_iexequities_iextpgapfill_tcp_v1_26.first_message_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpgapfill_tcp_v1_26.first_message_sequence_number.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpgapfill_tcp_v1_26.first_message_sequence_number.parse(range)
  local display = iex_iexequities_iextpgapfill_tcp_v1_26.first_message_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.first_message_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Message Sequence Number: Sequence of the last message requested

iex_iexequities_iextpgapfill_tcp_v1_26.last_message_sequence_number = {}

-- Size: Last Message Sequence Number
iex_iexequities_iextpgapfill_tcp_v1_26.last_message_sequence_number.size = 8

-- Parse: Last Message Sequence Number
iex_iexequities_iextpgapfill_tcp_v1_26.last_message_sequence_number.parse = TvbRange.le_int64

-- Display: Last Message Sequence Number
iex_iexequities_iextpgapfill_tcp_v1_26.last_message_sequence_number.display = function(value)
  return "Last Message Sequence Number: "..value
end

-- Dissect: Last Message Sequence Number
iex_iexequities_iextpgapfill_tcp_v1_26.last_message_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpgapfill_tcp_v1_26.last_message_sequence_number.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpgapfill_tcp_v1_26.last_message_sequence_number.parse(range)
  local display = iex_iexequities_iextpgapfill_tcp_v1_26.last_message_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.last_message_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Count: Number of messages in the payload

iex_iexequities_iextpgapfill_tcp_v1_26.message_count = {}

-- Size: Message Count
iex_iexequities_iextpgapfill_tcp_v1_26.message_count.size = 2

-- Parse: Message Count
iex_iexequities_iextpgapfill_tcp_v1_26.message_count.parse = TvbRange.le_uint

-- Display: Message Count
iex_iexequities_iextpgapfill_tcp_v1_26.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
iex_iexequities_iextpgapfill_tcp_v1_26.message_count.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpgapfill_tcp_v1_26.message_count.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpgapfill_tcp_v1_26.message_count.parse(range)
  local display = iex_iexequities_iextpgapfill_tcp_v1_26.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Data: Raw message bytes

iex_iexequities_iextpgapfill_tcp_v1_26.message_data = {}

-- Display: Message Data
iex_iexequities_iextpgapfill_tcp_v1_26.message_data.display = function(value)
  return "Message Data: "..value
end

-- Dissect runtime sized field: Message Data
iex_iexequities_iextpgapfill_tcp_v1_26.message_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = iex_iexequities_iextpgapfill_tcp_v1_26.message_data.display(value, packet, parent, size)

  tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.message_data, range, range:raw(), display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Message Length: Length of the message

iex_iexequities_iextpgapfill_tcp_v1_26.message_length = {}

-- Size: Message Length
iex_iexequities_iextpgapfill_tcp_v1_26.message_length.size = 2

-- Parse: Message Length
iex_iexequities_iextpgapfill_tcp_v1_26.message_length.parse = TvbRange.le_uint

-- Display: Message Length
iex_iexequities_iextpgapfill_tcp_v1_26.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
iex_iexequities_iextpgapfill_tcp_v1_26.message_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpgapfill_tcp_v1_26.message_length.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpgapfill_tcp_v1_26.message_length.parse(range)
  local display = iex_iexequities_iextpgapfill_tcp_v1_26.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Protocol Id: Unique identifier of the higher layer protocol

iex_iexequities_iextpgapfill_tcp_v1_26.message_protocol_id = {}

-- Size: Message Protocol Id
iex_iexequities_iextpgapfill_tcp_v1_26.message_protocol_id.size = 2

-- Parse: Message Protocol Id
iex_iexequities_iextpgapfill_tcp_v1_26.message_protocol_id.parse = TvbRange.le_uint

-- Display: Message Protocol Id
iex_iexequities_iextpgapfill_tcp_v1_26.message_protocol_id.display = function(value)
  return "Message Protocol Id: "..value
end

-- Dissect: Message Protocol Id
iex_iexequities_iextpgapfill_tcp_v1_26.message_protocol_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpgapfill_tcp_v1_26.message_protocol_id.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpgapfill_tcp_v1_26.message_protocol_id.parse(range)
  local display = iex_iexequities_iextpgapfill_tcp_v1_26.message_protocol_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.message_protocol_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: Code identifying this message type

iex_iexequities_iextpgapfill_tcp_v1_26.message_type = {}

-- Size: Message Type
iex_iexequities_iextpgapfill_tcp_v1_26.message_type.size = 1

-- Parse: Message Type
iex_iexequities_iextpgapfill_tcp_v1_26.message_type.parse = TvbRange.string

-- Display: Message Type
iex_iexequities_iextpgapfill_tcp_v1_26.message_type.display = function(value)
  return "Message Type: "..value
end

-- Dissect: Message Type
iex_iexequities_iextpgapfill_tcp_v1_26.message_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpgapfill_tcp_v1_26.message_type.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpgapfill_tcp_v1_26.message_type.parse(range)
  local display = iex_iexequities_iextpgapfill_tcp_v1_26.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Payload Length: Byte length of the payload

iex_iexequities_iextpgapfill_tcp_v1_26.payload_length = {}

-- Size: Payload Length
iex_iexequities_iextpgapfill_tcp_v1_26.payload_length.size = 2

-- Parse: Payload Length
iex_iexequities_iextpgapfill_tcp_v1_26.payload_length.parse = TvbRange.le_uint

-- Display: Payload Length
iex_iexequities_iextpgapfill_tcp_v1_26.payload_length.display = function(value)
  return "Payload Length: "..value
end

-- Dissect: Payload Length
iex_iexequities_iextpgapfill_tcp_v1_26.payload_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpgapfill_tcp_v1_26.payload_length.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpgapfill_tcp_v1_26.payload_length.parse(range)
  local display = iex_iexequities_iextpgapfill_tcp_v1_26.payload_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.payload_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request Range Count: Number of ranges requested

iex_iexequities_iextpgapfill_tcp_v1_26.request_range_count = {}

-- Size: Request Range Count
iex_iexequities_iextpgapfill_tcp_v1_26.request_range_count.size = 4

-- Parse: Request Range Count
iex_iexequities_iextpgapfill_tcp_v1_26.request_range_count.parse = TvbRange.le_uint

-- Display: Request Range Count
iex_iexequities_iextpgapfill_tcp_v1_26.request_range_count.display = function(value)
  return "Request Range Count: "..value
end

-- Dissect: Request Range Count
iex_iexequities_iextpgapfill_tcp_v1_26.request_range_count.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpgapfill_tcp_v1_26.request_range_count.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpgapfill_tcp_v1_26.request_range_count.parse(range)
  local display = iex_iexequities_iextpgapfill_tcp_v1_26.request_range_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.request_range_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request Type: How the Request Range Blocks are specified: 1 Sequenced Messages, 2 Bytestream

iex_iexequities_iextpgapfill_tcp_v1_26.request_type = {}

-- Size: Request Type
iex_iexequities_iextpgapfill_tcp_v1_26.request_type.size = 1

-- Parse: Request Type
iex_iexequities_iextpgapfill_tcp_v1_26.request_type.parse = TvbRange.uint

-- Display: Request Type
iex_iexequities_iextpgapfill_tcp_v1_26.request_type.display = function(value)
  return "Request Type: "..value
end

-- Dissect: Request Type
iex_iexequities_iextpgapfill_tcp_v1_26.request_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpgapfill_tcp_v1_26.request_type.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpgapfill_tcp_v1_26.request_type.parse(range)
  local display = iex_iexequities_iextpgapfill_tcp_v1_26.request_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.request_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved: Reserved byte

iex_iexequities_iextpgapfill_tcp_v1_26.reserved = {}

-- Size: Reserved
iex_iexequities_iextpgapfill_tcp_v1_26.reserved.size = 1

-- Parse: Reserved
iex_iexequities_iextpgapfill_tcp_v1_26.reserved.parse = TvbRange.bytes

-- Display: Reserved
iex_iexequities_iextpgapfill_tcp_v1_26.reserved.display = function(value)
  return "Reserved: "..value
end

-- Dissect: Reserved
iex_iexequities_iextpgapfill_tcp_v1_26.reserved.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpgapfill_tcp_v1_26.reserved.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpgapfill_tcp_v1_26.reserved.parse(range):tohex(false, " ")
  local display = iex_iexequities_iextpgapfill_tcp_v1_26.reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.reserved, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Send Time: Send time of segment

iex_iexequities_iextpgapfill_tcp_v1_26.send_time = {}

-- Size: Send Time
iex_iexequities_iextpgapfill_tcp_v1_26.send_time.size = 8

-- Parse: Send Time
iex_iexequities_iextpgapfill_tcp_v1_26.send_time.parse = TvbRange.le_uint64

-- Dissect: Send Time
iex_iexequities_iextpgapfill_tcp_v1_26.send_time.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpgapfill_tcp_v1_26.send_time.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpgapfill_tcp_v1_26.send_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.send_time
  if iex_iexequities_iextpgapfill_tcp_v1_26.timestamp_format == 3 then field = omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.send_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Id: Identifies the session

iex_iexequities_iextpgapfill_tcp_v1_26.session_id = {}

-- Size: Session Id
iex_iexequities_iextpgapfill_tcp_v1_26.session_id.size = 4

-- Parse: Session Id
iex_iexequities_iextpgapfill_tcp_v1_26.session_id.parse = TvbRange.le_uint

-- Display: Session Id
iex_iexequities_iextpgapfill_tcp_v1_26.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
iex_iexequities_iextpgapfill_tcp_v1_26.session_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpgapfill_tcp_v1_26.session_id.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpgapfill_tcp_v1_26.session_id.parse(range)
  local display = iex_iexequities_iextpgapfill_tcp_v1_26.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stream Offset: Byte offset of the data stream

iex_iexequities_iextpgapfill_tcp_v1_26.stream_offset = {}

-- Size: Stream Offset
iex_iexequities_iextpgapfill_tcp_v1_26.stream_offset.size = 8

-- Parse: Stream Offset
iex_iexequities_iextpgapfill_tcp_v1_26.stream_offset.parse = TvbRange.le_int64

-- Display: Stream Offset
iex_iexequities_iextpgapfill_tcp_v1_26.stream_offset.display = function(value)
  return "Stream Offset: "..value
end

-- Dissect: Stream Offset
iex_iexequities_iextpgapfill_tcp_v1_26.stream_offset.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpgapfill_tcp_v1_26.stream_offset.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpgapfill_tcp_v1_26.stream_offset.parse(range)
  local display = iex_iexequities_iextpgapfill_tcp_v1_26.stream_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.stream_offset, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Version: Version of transport specification

iex_iexequities_iextpgapfill_tcp_v1_26.version = {}

-- Size: Version
iex_iexequities_iextpgapfill_tcp_v1_26.version.size = 1

-- Parse: Version
iex_iexequities_iextpgapfill_tcp_v1_26.version.parse = TvbRange.uint

-- Display: Version
iex_iexequities_iextpgapfill_tcp_v1_26.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
iex_iexequities_iextpgapfill_tcp_v1_26.version.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpgapfill_tcp_v1_26.version.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpgapfill_tcp_v1_26.version.parse(range)
  local display = iex_iexequities_iextpgapfill_tcp_v1_26.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Iex IexEquities IexTpGapFill Tcp 1.26
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Request Range Block: Request Range Block (Sequenced Messages): the run requested, inclusive of
-- both numbers

iex_iexequities_iextpgapfill_tcp_v1_26.request_range_block = {}

-- Size: Request Range Block
iex_iexequities_iextpgapfill_tcp_v1_26.request_range_block.size =
  iex_iexequities_iextpgapfill_tcp_v1_26.first_message_sequence_number.size + 
  iex_iexequities_iextpgapfill_tcp_v1_26.last_message_sequence_number.size

-- Display: Request Range Block
iex_iexequities_iextpgapfill_tcp_v1_26.request_range_block.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request Range Block
iex_iexequities_iextpgapfill_tcp_v1_26.request_range_block.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- First Message Sequence Number: 8 Byte Signed Fixed Width Integer
  index, first_message_sequence_number = iex_iexequities_iextpgapfill_tcp_v1_26.first_message_sequence_number.dissect(buffer, index, packet, parent)

  -- Last Message Sequence Number: 8 Byte Signed Fixed Width Integer
  index, last_message_sequence_number = iex_iexequities_iextpgapfill_tcp_v1_26.last_message_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Request Range Block
iex_iexequities_iextpgapfill_tcp_v1_26.request_range_block.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.request_range_block, buffer(offset, 0))
    local index = iex_iexequities_iextpgapfill_tcp_v1_26.request_range_block.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_iextpgapfill_tcp_v1_26.request_range_block.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_iextpgapfill_tcp_v1_26.request_range_block.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Request Range: One of the Request Range Blocks the request's Request Range Count says follow its
-- header

iex_iexequities_iextpgapfill_tcp_v1_26.request_range = {}

-- Size: Request Range
iex_iexequities_iextpgapfill_tcp_v1_26.request_range.size =
  iex_iexequities_iextpgapfill_tcp_v1_26.request_range_block.size

-- Display: Request Range
iex_iexequities_iextpgapfill_tcp_v1_26.request_range.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request Range
iex_iexequities_iextpgapfill_tcp_v1_26.request_range.fields = function(buffer, offset, packet, parent, request_range_index)
  local index = offset

  -- Implicit Request Range Index
  if request_range_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.request_range_index, request_range_index)
    tree.set_generated(iteration)
  end

  -- Request Range Block: Struct of 2 fields
  index, request_range_block = iex_iexequities_iextpgapfill_tcp_v1_26.request_range_block.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Request Range
iex_iexequities_iextpgapfill_tcp_v1_26.request_range.dissect = function(buffer, offset, packet, parent, request_range_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.request_range, buffer(offset, 0))
    local index = iex_iexequities_iextpgapfill_tcp_v1_26.request_range.fields(buffer, offset, packet, parent, request_range_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_iextpgapfill_tcp_v1_26.request_range.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_iextpgapfill_tcp_v1_26.request_range.fields(buffer, offset, packet, parent, request_range_index)
  end
end

-----------------------------------------------------------------------
-- Gap Fill Request Message: "The Gap Fill Request is sent to request the retransmission of a
-- particular message, a group of messages, or a portion of the bytestream"

iex_iexequities_iextpgapfill_tcp_v1_26.gap_fill_request_message = {}

-- Size: Gap Fill Request Message
iex_iexequities_iextpgapfill_tcp_v1_26.gap_fill_request_message.size =
  iex_iexequities_iextpgapfill_tcp_v1_26.version.size + 
  iex_iexequities_iextpgapfill_tcp_v1_26.request_type.size + 
  iex_iexequities_iextpgapfill_tcp_v1_26.message_protocol_id.size + 
  iex_iexequities_iextpgapfill_tcp_v1_26.channel_id.size + 
  iex_iexequities_iextpgapfill_tcp_v1_26.session_id.size + 
  iex_iexequities_iextpgapfill_tcp_v1_26.request_range_count.size

-- Display: Gap Fill Request Message
iex_iexequities_iextpgapfill_tcp_v1_26.gap_fill_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Gap Fill Request Message
iex_iexequities_iextpgapfill_tcp_v1_26.gap_fill_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Version: 1 Byte Unsigned Fixed Width Integer
  index, version = iex_iexequities_iextpgapfill_tcp_v1_26.version.dissect(buffer, index, packet, parent)

  -- Request Type: 1 Byte Unsigned Fixed Width Integer
  index, request_type = iex_iexequities_iextpgapfill_tcp_v1_26.request_type.dissect(buffer, index, packet, parent)

  -- Message Protocol Id: 2 Byte Unsigned Fixed Width Integer
  index, message_protocol_id = iex_iexequities_iextpgapfill_tcp_v1_26.message_protocol_id.dissect(buffer, index, packet, parent)

  -- Channel Id: 4 Byte Unsigned Fixed Width Integer
  index, channel_id = iex_iexequities_iextpgapfill_tcp_v1_26.channel_id.dissect(buffer, index, packet, parent)

  -- Session Id: 4 Byte Unsigned Fixed Width Integer
  index, session_id = iex_iexequities_iextpgapfill_tcp_v1_26.session_id.dissect(buffer, index, packet, parent)

  -- Request Range Count: 4 Byte Unsigned Fixed Width Integer
  index, request_range_count = iex_iexequities_iextpgapfill_tcp_v1_26.request_range_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Gap Fill Request Message
iex_iexequities_iextpgapfill_tcp_v1_26.gap_fill_request_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.gap_fill_request_message, buffer(offset, 0))
    local index = iex_iexequities_iextpgapfill_tcp_v1_26.gap_fill_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_iextpgapfill_tcp_v1_26.gap_fill_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_iextpgapfill_tcp_v1_26.gap_fill_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Request Packet: A Gap Fill Request: its header, then the Request Range Blocks it counts

iex_iexequities_iextpgapfill_tcp_v1_26.request_packet = {}

-- Verify required size of Tcp packet
iex_iexequities_iextpgapfill_tcp_v1_26.request_packet.requiredsize = function(buffer)
  return buffer:len() >= iex_iexequities_iextpgapfill_tcp_v1_26.gap_fill_request_message.size
end

-- Dissect Request Packet
iex_iexequities_iextpgapfill_tcp_v1_26.request_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Gap Fill Request Message: Struct of 6 fields
  index, gap_fill_request_message = iex_iexequities_iextpgapfill_tcp_v1_26.gap_fill_request_message.dissect(buffer, index, packet, parent)

  -- Dependency element: Request Range Count
  local request_range_count = buffer(index - 4, 4):le_uint()

  -- Repeating: Request Range
  for request_range_index = 1, request_range_count do
    index, request_range = iex_iexequities_iextpgapfill_tcp_v1_26.request_range.dissect(buffer, index, packet, parent, request_range_index)
  end

  return index
end

-----------------------------------------------------------------------
-- Message Header: IexTp message header

iex_iexequities_iextpgapfill_tcp_v1_26.message_header = {}

-- Size: Message Header
iex_iexequities_iextpgapfill_tcp_v1_26.message_header.size =
  iex_iexequities_iextpgapfill_tcp_v1_26.message_length.size + 
  iex_iexequities_iextpgapfill_tcp_v1_26.message_type.size

-- Display: Message Header
iex_iexequities_iextpgapfill_tcp_v1_26.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
iex_iexequities_iextpgapfill_tcp_v1_26.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = iex_iexequities_iextpgapfill_tcp_v1_26.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String
  index, message_type = iex_iexequities_iextpgapfill_tcp_v1_26.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
iex_iexequities_iextpgapfill_tcp_v1_26.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.message_header, buffer(offset, 0))
    local index = iex_iexequities_iextpgapfill_tcp_v1_26.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_iextpgapfill_tcp_v1_26.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_iextpgapfill_tcp_v1_26.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message: IexTp message

iex_iexequities_iextpgapfill_tcp_v1_26.message = {}

-- Read runtime size of: Message
iex_iexequities_iextpgapfill_tcp_v1_26.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):le_uint()

  return message_length + 2
end

-- Display: Message
iex_iexequities_iextpgapfill_tcp_v1_26.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
iex_iexequities_iextpgapfill_tcp_v1_26.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = iex_iexequities_iextpgapfill_tcp_v1_26.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Length
  local message_length = buffer(index - 3, 2):le_uint()

  -- Runtime Size Of: Message Data
  local size_of_message_data = message_length - 1

  -- Message Data: 0 Byte
  index, message_data = iex_iexequities_iextpgapfill_tcp_v1_26.message_data.dissect(buffer, index, packet, parent, size_of_message_data)

  return index
end

-- Dissect: Message
iex_iexequities_iextpgapfill_tcp_v1_26.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = iex_iexequities_iextpgapfill_tcp_v1_26.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.message, buffer(offset, 0))
    local current = iex_iexequities_iextpgapfill_tcp_v1_26.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = iex_iexequities_iextpgapfill_tcp_v1_26.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    iex_iexequities_iextpgapfill_tcp_v1_26.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-----------------------------------------------------------------------
-- Heartbeat: IexTp heartbeat packet

iex_iexequities_iextpgapfill_tcp_v1_26.heartbeat = {}

-- Display: Heartbeat
iex_iexequities_iextpgapfill_tcp_v1_26.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
iex_iexequities_iextpgapfill_tcp_v1_26.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = iex_iexequities_iextpgapfill_tcp_v1_26.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Messages: Branch

iex_iexequities_iextpgapfill_tcp_v1_26.messages = {}

-- Dispatch: Messages
iex_iexequities_iextpgapfill_tcp_v1_26.messages.dispatch = {
  [0] = iex_iexequities_iextpgapfill_tcp_v1_26.heartbeat.dissect,
}

-- Dissect: Messages
iex_iexequities_iextpgapfill_tcp_v1_26.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = iex_iexequities_iextpgapfill_tcp_v1_26.messages.dispatch[message_count]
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
    offset = iex_iexequities_iextpgapfill_tcp_v1_26.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-----------------------------------------------------------------------
-- Iextp Header: IexTp packet header

iex_iexequities_iextpgapfill_tcp_v1_26.iextp_header = {}

-- Size: Iextp Header
iex_iexequities_iextpgapfill_tcp_v1_26.iextp_header.size =
  iex_iexequities_iextpgapfill_tcp_v1_26.version.size + 
  iex_iexequities_iextpgapfill_tcp_v1_26.reserved.size + 
  iex_iexequities_iextpgapfill_tcp_v1_26.message_protocol_id.size + 
  iex_iexequities_iextpgapfill_tcp_v1_26.channel_id.size + 
  iex_iexequities_iextpgapfill_tcp_v1_26.session_id.size + 
  iex_iexequities_iextpgapfill_tcp_v1_26.payload_length.size + 
  iex_iexequities_iextpgapfill_tcp_v1_26.message_count.size + 
  iex_iexequities_iextpgapfill_tcp_v1_26.stream_offset.size + 
  iex_iexequities_iextpgapfill_tcp_v1_26.first_message_sequence_number.size + 
  iex_iexequities_iextpgapfill_tcp_v1_26.send_time.size

-- Display: Iextp Header
iex_iexequities_iextpgapfill_tcp_v1_26.iextp_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Iextp Header
iex_iexequities_iextpgapfill_tcp_v1_26.iextp_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Version: 1 Byte Unsigned Fixed Width Integer
  index, version = iex_iexequities_iextpgapfill_tcp_v1_26.version.dissect(buffer, index, packet, parent)

  -- Reserved: 1 Byte
  if show.padding then
    index, reserved = iex_iexequities_iextpgapfill_tcp_v1_26.reserved.dissect(buffer, index, packet, parent)
  else
    index = index + iex_iexequities_iextpgapfill_tcp_v1_26.reserved.size
  end

  -- Message Protocol Id: 2 Byte Unsigned Fixed Width Integer
  index, message_protocol_id = iex_iexequities_iextpgapfill_tcp_v1_26.message_protocol_id.dissect(buffer, index, packet, parent)

  -- Channel Id: 4 Byte Unsigned Fixed Width Integer
  index, channel_id = iex_iexequities_iextpgapfill_tcp_v1_26.channel_id.dissect(buffer, index, packet, parent)

  -- Session Id: 4 Byte Unsigned Fixed Width Integer
  index, session_id = iex_iexequities_iextpgapfill_tcp_v1_26.session_id.dissect(buffer, index, packet, parent)

  -- Payload Length: 2 Byte Unsigned Fixed Width Integer
  index, payload_length = iex_iexequities_iextpgapfill_tcp_v1_26.payload_length.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = iex_iexequities_iextpgapfill_tcp_v1_26.message_count.dissect(buffer, index, packet, parent)

  -- Stream Offset: 8 Byte Signed Fixed Width Integer
  index, stream_offset = iex_iexequities_iextpgapfill_tcp_v1_26.stream_offset.dissect(buffer, index, packet, parent)

  -- First Message Sequence Number: 8 Byte Signed Fixed Width Integer
  index, first_message_sequence_number = iex_iexequities_iextpgapfill_tcp_v1_26.first_message_sequence_number.dissect(buffer, index, packet, parent)

  -- Send Time: 8 Byte Unsigned Fixed Width Integer
  index, send_time = iex_iexequities_iextpgapfill_tcp_v1_26.send_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Iextp Header
iex_iexequities_iextpgapfill_tcp_v1_26.iextp_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26.fields.iextp_header, buffer(offset, 0))
    local index = iex_iexequities_iextpgapfill_tcp_v1_26.iextp_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_iextpgapfill_tcp_v1_26.iextp_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_iextpgapfill_tcp_v1_26.iextp_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: IexTp Udp Packet

iex_iexequities_iextpgapfill_tcp_v1_26.packet = {}

-- Verify required size of Udp packet
iex_iexequities_iextpgapfill_tcp_v1_26.packet.requiredsize = function(buffer)
  return buffer:len() >= iex_iexequities_iextpgapfill_tcp_v1_26.iextp_header.size
end

-- Dissect Packet
iex_iexequities_iextpgapfill_tcp_v1_26.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Iextp Header: Struct of 10 fields
  index, iextp_header = iex_iexequities_iextpgapfill_tcp_v1_26.iextp_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 26, 2):le_uint()

  -- Messages: Runtime Type with 2 branches
  index = iex_iexequities_iextpgapfill_tcp_v1_26.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_iex_iexequities_iextpgapfill_tcp_v1_26.init()
end

-- Dissector for Iex IexEquities IexTpGapFill Tcp 1.26
function omi_iex_iexequities_iextpgapfill_tcp_v1_26.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_iex_iexequities_iextpgapfill_tcp_v1_26.name

  if packet.port_type == 3 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26, buffer(), omi_iex_iexequities_iextpgapfill_tcp_v1_26.description, "("..buffer:len().." Bytes)")
    return iex_iexequities_iextpgapfill_tcp_v1_26.packet.dissect(buffer, packet, protocol)
  end

  if packet.port_type == 2 then
    local length = buffer:len()
    local offset = 0

    -- Dissect each message the segment carries
    while offset < length do
      local protocol = tree.add(parent, omi_iex_iexequities_iextpgapfill_tcp_v1_26, buffer(offset), omi_iex_iexequities_iextpgapfill_tcp_v1_26.description, "("..(length - offset).." Bytes)")
      local consumed = iex_iexequities_iextpgapfill_tcp_v1_26.request_packet.dissect(buffer(offset):tvb(), packet, protocol)

      if consumed == nil or consumed <= 0 then
        return offset
      end

      tree.set_len(protocol, consumed)
      offset = offset + consumed
    end

    return offset
  end
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Iex IexEquities IexTpGapFill Tcp 1.26 (Udp)
local function omi_iex_iexequities_iextpgapfill_tcp_v1_26_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not iex_iexequities_iextpgapfill_tcp_v1_26.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_iex_iexequities_iextpgapfill_tcp_v1_26
  omi_iex_iexequities_iextpgapfill_tcp_v1_26.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Iex IexEquities IexTpGapFill Tcp 1.26 (Tcp)
local function omi_iex_iexequities_iextpgapfill_tcp_v1_26_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not iex_iexequities_iextpgapfill_tcp_v1_26.request_packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_iex_iexequities_iextpgapfill_tcp_v1_26
  omi_iex_iexequities_iextpgapfill_tcp_v1_26.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristics for Iex IexEquities IexTpGapFill Tcp 1.26
omi_iex_iexequities_iextpgapfill_tcp_v1_26:register_heuristic("udp", omi_iex_iexequities_iextpgapfill_tcp_v1_26_udp_heuristic)
omi_iex_iexequities_iextpgapfill_tcp_v1_26:register_heuristic("tcp", omi_iex_iexequities_iextpgapfill_tcp_v1_26_tcp_initiator_heuristic)

-- Register Iex IexEquities IexTpGapFill Tcp 1.26 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_iex_iexequities_iextpgapfill_tcp_v1_26)

-- Register Iex IexEquities IexTpGapFill Tcp 1.26 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_iex_iexequities_iextpgapfill_tcp_v1_26)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Investors Exchange
--   Version: 1.26
--   Date: Tuesday, June 2, 2026
--   Specification: IEX Transport Specification v1.26.pdf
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
