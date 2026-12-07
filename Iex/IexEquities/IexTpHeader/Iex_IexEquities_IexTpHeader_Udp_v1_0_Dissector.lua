-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Iex IexEquities IexTpHeader Udp 1.0 Protocol
local omi_iex_iexequities_iextpheader_udp_v1_0 = Proto("Omi.Iex.IexEquities.IexTpHeader.Udp.v1.0", "Iex IexEquities IexTpHeader Udp 1.0")

-- Protocol table
local iex_iexequities_iextpheader_udp_v1_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Iex IexEquities IexTpHeader Udp 1.0 Fields
omi_iex_iexequities_iextpheader_udp_v1_0.fields.channel_id = ProtoField.new("Channel Id", "iex.iexequities.iextpheader.udp.v1.0.channelid", ftypes.UINT32, nil, nil, nil, "Identifies the stream of bytes sequenced messages")
omi_iex_iexequities_iextpheader_udp_v1_0.fields.first_message_sequence_number = ProtoField.new("First Message Sequence Number", "iex.iexequities.iextpheader.udp.v1.0.firstmessagesequencenumber", ftypes.INT64, nil, nil, nil, "Sequence of the first message in the segment")
omi_iex_iexequities_iextpheader_udp_v1_0.fields.message_count = ProtoField.new("Message Count", "iex.iexequities.iextpheader.udp.v1.0.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages in the payload")
omi_iex_iexequities_iextpheader_udp_v1_0.fields.message_data = ProtoField.new("Message Data", "iex.iexequities.iextpheader.udp.v1.0.messagedata", ftypes.BYTES, nil, nil, nil, "Raw message bytes")
omi_iex_iexequities_iextpheader_udp_v1_0.fields.message_length = ProtoField.new("Message Length", "iex.iexequities.iextpheader.udp.v1.0.messagelength", ftypes.UINT16, nil, nil, nil, "Length of the message")
omi_iex_iexequities_iextpheader_udp_v1_0.fields.message_protocol_id = ProtoField.new("Message Protocol Id", "iex.iexequities.iextpheader.udp.v1.0.messageprotocolid", ftypes.UINT16, nil, nil, nil, "Unique identifier of the higher layer protocol")
omi_iex_iexequities_iextpheader_udp_v1_0.fields.message_type = ProtoField.new("Message Type", "iex.iexequities.iextpheader.udp.v1.0.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_iex_iexequities_iextpheader_udp_v1_0.fields.payload_length = ProtoField.new("Payload Length", "iex.iexequities.iextpheader.udp.v1.0.payloadlength", ftypes.UINT16, nil, nil, nil, "Byte length of the payload")
omi_iex_iexequities_iextpheader_udp_v1_0.fields.reserved = ProtoField.new("Reserved", "iex.iexequities.iextpheader.udp.v1.0.reserved", ftypes.BYTES, nil, nil, nil, "Reserved byte")
omi_iex_iexequities_iextpheader_udp_v1_0.fields.send_time_utc = ProtoField.new("Send Time", "iex.iexequities.iextpheader.udp.v1.0.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Send time of segment")
omi_iex_iexequities_iextpheader_udp_v1_0.fields.send_time = ProtoField.new("Send Time", "iex.iexequities.iextpheader.udp.v1.0.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Send time of segment")
omi_iex_iexequities_iextpheader_udp_v1_0.fields.session_id = ProtoField.new("Session Id", "iex.iexequities.iextpheader.udp.v1.0.sessionid", ftypes.UINT32, nil, nil, nil, "Identifies the session")
omi_iex_iexequities_iextpheader_udp_v1_0.fields.stream_offset = ProtoField.new("Stream Offset", "iex.iexequities.iextpheader.udp.v1.0.streamoffset", ftypes.INT64, nil, nil, nil, "Byte offset of the data stream")
omi_iex_iexequities_iextpheader_udp_v1_0.fields.version = ProtoField.new("Version", "iex.iexequities.iextpheader.udp.v1.0.version", ftypes.UINT8, nil, nil, nil, "Version of transport specification")

-- Iex IexEquities IexTpHeader Udp 1.0 Framing
omi_iex_iexequities_iextpheader_udp_v1_0.fields.iextp_header = ProtoField.new("Iextp Header", "iex.iexequities.iextpheader.udp.v1.0.iextpheader", ftypes.STRING, nil, nil, nil, "IexTp packet header")
omi_iex_iexequities_iextpheader_udp_v1_0.fields.message = ProtoField.new("Message", "iex.iexequities.iextpheader.udp.v1.0.message", ftypes.STRING, nil, nil, nil, "IexTp message")
omi_iex_iexequities_iextpheader_udp_v1_0.fields.message_header = ProtoField.new("Message Header", "iex.iexequities.iextpheader.udp.v1.0.messageheader", ftypes.STRING, nil, nil, nil, "IexTp message header")
omi_iex_iexequities_iextpheader_udp_v1_0.fields.packet = ProtoField.new("Packet", "iex.iexequities.iextpheader.udp.v1.0.packet", ftypes.STRING, nil, nil, nil, "IexTp Udp Packet")

-- Iex IexEquities IexTpHeader Udp 1.0 Generated Fields
omi_iex_iexequities_iextpheader_udp_v1_0.fields.message_index = ProtoField.new("Message Index", "iex.iexequities.iextpheader.udp.v1.0.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Iex IexEquities IexTpHeader Udp 1.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
iex_iexequities_iextpheader_udp_v1_0.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Iex IexEquities IexTpHeader Udp 1.0 Element Dissection Options
show.headers = true
show.structs = true
show.padding = false
show.indexes = true

-- Register Iex IexEquities IexTpHeader Udp 1.0 Show Options
omi_iex_iexequities_iextpheader_udp_v1_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_iex_iexequities_iextpheader_udp_v1_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_iex_iexequities_iextpheader_udp_v1_0.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_iex_iexequities_iextpheader_udp_v1_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_iex_iexequities_iextpheader_udp_v1_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_iex_iexequities_iextpheader_udp_v1_0.prefs_changed()

  -- Check if preferences have changed
  if show.headers ~= omi_iex_iexequities_iextpheader_udp_v1_0.prefs.show_headers then
    show.headers = omi_iex_iexequities_iextpheader_udp_v1_0.prefs.show_headers
  end
  if show.padding ~= omi_iex_iexequities_iextpheader_udp_v1_0.prefs.show_padding then
    show.padding = omi_iex_iexequities_iextpheader_udp_v1_0.prefs.show_padding
  end
  if show.structs ~= omi_iex_iexequities_iextpheader_udp_v1_0.prefs.show_structs then
    show.structs = omi_iex_iexequities_iextpheader_udp_v1_0.prefs.show_structs
  end
  if show.indexes ~= omi_iex_iexequities_iextpheader_udp_v1_0.prefs.show_indexes then
    show.indexes = omi_iex_iexequities_iextpheader_udp_v1_0.prefs.show_indexes
  end
  if iex_iexequities_iextpheader_udp_v1_0.timestamp_format ~= omi_iex_iexequities_iextpheader_udp_v1_0.prefs.timestamp_format then
    iex_iexequities_iextpheader_udp_v1_0.timestamp_format = omi_iex_iexequities_iextpheader_udp_v1_0.prefs.timestamp_format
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
-- Iex IexEquities IexTpHeader Udp 1.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Channel Id: Identifies the stream of bytes sequenced messages

iex_iexequities_iextpheader_udp_v1_0.channel_id = {}

-- Size: Channel Id
iex_iexequities_iextpheader_udp_v1_0.channel_id.size = 4

-- Parse: Channel Id
iex_iexequities_iextpheader_udp_v1_0.channel_id.parse = TvbRange.le_uint

-- Display: Channel Id
iex_iexequities_iextpheader_udp_v1_0.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
iex_iexequities_iextpheader_udp_v1_0.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpheader_udp_v1_0.channel_id.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpheader_udp_v1_0.channel_id.parse(range)
  local display = iex_iexequities_iextpheader_udp_v1_0.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpheader_udp_v1_0.fields.channel_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First Message Sequence Number: Sequence of the first message in the segment

iex_iexequities_iextpheader_udp_v1_0.first_message_sequence_number = {}

-- Size: First Message Sequence Number
iex_iexequities_iextpheader_udp_v1_0.first_message_sequence_number.size = 8

-- Parse: First Message Sequence Number
iex_iexequities_iextpheader_udp_v1_0.first_message_sequence_number.parse = TvbRange.le_int64

-- Display: First Message Sequence Number
iex_iexequities_iextpheader_udp_v1_0.first_message_sequence_number.display = function(value)
  return "First Message Sequence Number: "..value
end

-- Dissect: First Message Sequence Number
iex_iexequities_iextpheader_udp_v1_0.first_message_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpheader_udp_v1_0.first_message_sequence_number.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpheader_udp_v1_0.first_message_sequence_number.parse(range)
  local display = iex_iexequities_iextpheader_udp_v1_0.first_message_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpheader_udp_v1_0.fields.first_message_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages in the payload

iex_iexequities_iextpheader_udp_v1_0.message_count = {}

-- Size: Message Count
iex_iexequities_iextpheader_udp_v1_0.message_count.size = 2

-- Parse: Message Count
iex_iexequities_iextpheader_udp_v1_0.message_count.parse = TvbRange.le_uint

-- Display: Message Count
iex_iexequities_iextpheader_udp_v1_0.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
iex_iexequities_iextpheader_udp_v1_0.message_count.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpheader_udp_v1_0.message_count.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpheader_udp_v1_0.message_count.parse(range)
  local display = iex_iexequities_iextpheader_udp_v1_0.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpheader_udp_v1_0.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Data: Raw message bytes

iex_iexequities_iextpheader_udp_v1_0.message_data = {}

-- Display: Message Data
iex_iexequities_iextpheader_udp_v1_0.message_data.display = function(value)
  return "Message Data: "..value
end

-- Dissect runtime sized field: Message Data
iex_iexequities_iextpheader_udp_v1_0.message_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = iex_iexequities_iextpheader_udp_v1_0.message_data.display(value, packet, parent, size)

  tree.add(parent, omi_iex_iexequities_iextpheader_udp_v1_0.fields.message_data, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Message Length: Length of the message

iex_iexequities_iextpheader_udp_v1_0.message_length = {}

-- Size: Message Length
iex_iexequities_iextpheader_udp_v1_0.message_length.size = 2

-- Parse: Message Length
iex_iexequities_iextpheader_udp_v1_0.message_length.parse = TvbRange.le_uint

-- Display: Message Length
iex_iexequities_iextpheader_udp_v1_0.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
iex_iexequities_iextpheader_udp_v1_0.message_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpheader_udp_v1_0.message_length.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpheader_udp_v1_0.message_length.parse(range)
  local display = iex_iexequities_iextpheader_udp_v1_0.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpheader_udp_v1_0.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Protocol Id: Unique identifier of the higher layer protocol

iex_iexequities_iextpheader_udp_v1_0.message_protocol_id = {}

-- Size: Message Protocol Id
iex_iexequities_iextpheader_udp_v1_0.message_protocol_id.size = 2

-- Parse: Message Protocol Id
iex_iexequities_iextpheader_udp_v1_0.message_protocol_id.parse = TvbRange.le_uint

-- Display: Message Protocol Id
iex_iexequities_iextpheader_udp_v1_0.message_protocol_id.display = function(value)
  return "Message Protocol Id: "..value
end

-- Dissect: Message Protocol Id
iex_iexequities_iextpheader_udp_v1_0.message_protocol_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpheader_udp_v1_0.message_protocol_id.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpheader_udp_v1_0.message_protocol_id.parse(range)
  local display = iex_iexequities_iextpheader_udp_v1_0.message_protocol_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpheader_udp_v1_0.fields.message_protocol_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

iex_iexequities_iextpheader_udp_v1_0.message_type = {}

-- Size: Message Type
iex_iexequities_iextpheader_udp_v1_0.message_type.size = 1

-- Parse: Message Type
iex_iexequities_iextpheader_udp_v1_0.message_type.parse = TvbRange.string

-- Display: Message Type
iex_iexequities_iextpheader_udp_v1_0.message_type.display = function(value)
  return "Message Type: "..value
end

-- Dissect: Message Type
iex_iexequities_iextpheader_udp_v1_0.message_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpheader_udp_v1_0.message_type.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpheader_udp_v1_0.message_type.parse(range)
  local display = iex_iexequities_iextpheader_udp_v1_0.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpheader_udp_v1_0.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Payload Length: Byte length of the payload

iex_iexequities_iextpheader_udp_v1_0.payload_length = {}

-- Size: Payload Length
iex_iexequities_iextpheader_udp_v1_0.payload_length.size = 2

-- Parse: Payload Length
iex_iexequities_iextpheader_udp_v1_0.payload_length.parse = TvbRange.le_uint

-- Display: Payload Length
iex_iexequities_iextpheader_udp_v1_0.payload_length.display = function(value)
  return "Payload Length: "..value
end

-- Dissect: Payload Length
iex_iexequities_iextpheader_udp_v1_0.payload_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpheader_udp_v1_0.payload_length.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpheader_udp_v1_0.payload_length.parse(range)
  local display = iex_iexequities_iextpheader_udp_v1_0.payload_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpheader_udp_v1_0.fields.payload_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved: Reserved byte

iex_iexequities_iextpheader_udp_v1_0.reserved = {}

-- Size: Reserved
iex_iexequities_iextpheader_udp_v1_0.reserved.size = 1

-- Parse: Reserved
iex_iexequities_iextpheader_udp_v1_0.reserved.parse = TvbRange.bytes

-- Display: Reserved
iex_iexequities_iextpheader_udp_v1_0.reserved.display = function(value)
  return "Reserved: "..value
end

-- Dissect: Reserved
iex_iexequities_iextpheader_udp_v1_0.reserved.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpheader_udp_v1_0.reserved.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpheader_udp_v1_0.reserved.parse(range):tohex(false, " ")
  local display = iex_iexequities_iextpheader_udp_v1_0.reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpheader_udp_v1_0.fields.reserved, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Send Time: Send time of segment

iex_iexequities_iextpheader_udp_v1_0.send_time = {}

-- Size: Send Time
iex_iexequities_iextpheader_udp_v1_0.send_time.size = 8

-- Parse: Send Time
iex_iexequities_iextpheader_udp_v1_0.send_time.parse = TvbRange.le_uint64

-- Dissect: Send Time
iex_iexequities_iextpheader_udp_v1_0.send_time.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpheader_udp_v1_0.send_time.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpheader_udp_v1_0.send_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_iex_iexequities_iextpheader_udp_v1_0.fields.send_time
  if iex_iexequities_iextpheader_udp_v1_0.timestamp_format == 3 then field = omi_iex_iexequities_iextpheader_udp_v1_0.fields.send_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Session Id: Identifies the session

iex_iexequities_iextpheader_udp_v1_0.session_id = {}

-- Size: Session Id
iex_iexequities_iextpheader_udp_v1_0.session_id.size = 4

-- Parse: Session Id
iex_iexequities_iextpheader_udp_v1_0.session_id.parse = TvbRange.le_uint

-- Display: Session Id
iex_iexequities_iextpheader_udp_v1_0.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
iex_iexequities_iextpheader_udp_v1_0.session_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpheader_udp_v1_0.session_id.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpheader_udp_v1_0.session_id.parse(range)
  local display = iex_iexequities_iextpheader_udp_v1_0.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpheader_udp_v1_0.fields.session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stream Offset: Byte offset of the data stream

iex_iexequities_iextpheader_udp_v1_0.stream_offset = {}

-- Size: Stream Offset
iex_iexequities_iextpheader_udp_v1_0.stream_offset.size = 8

-- Parse: Stream Offset
iex_iexequities_iextpheader_udp_v1_0.stream_offset.parse = TvbRange.le_int64

-- Display: Stream Offset
iex_iexequities_iextpheader_udp_v1_0.stream_offset.display = function(value)
  return "Stream Offset: "..value
end

-- Dissect: Stream Offset
iex_iexequities_iextpheader_udp_v1_0.stream_offset.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpheader_udp_v1_0.stream_offset.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpheader_udp_v1_0.stream_offset.parse(range)
  local display = iex_iexequities_iextpheader_udp_v1_0.stream_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpheader_udp_v1_0.fields.stream_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Version of transport specification

iex_iexequities_iextpheader_udp_v1_0.version = {}

-- Size: Version
iex_iexequities_iextpheader_udp_v1_0.version.size = 1

-- Parse: Version
iex_iexequities_iextpheader_udp_v1_0.version.parse = TvbRange.uint

-- Display: Version
iex_iexequities_iextpheader_udp_v1_0.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
iex_iexequities_iextpheader_udp_v1_0.version.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexequities_iextpheader_udp_v1_0.version.size
  local range = buffer(offset, length)
  local value = iex_iexequities_iextpheader_udp_v1_0.version.parse(range)
  local display = iex_iexequities_iextpheader_udp_v1_0.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexequities_iextpheader_udp_v1_0.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Iex IexEquities IexTpHeader Udp 1.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- Message Header: IexTp message header

iex_iexequities_iextpheader_udp_v1_0.message_header = {}

-- Size: Message Header
iex_iexequities_iextpheader_udp_v1_0.message_header.size =
  iex_iexequities_iextpheader_udp_v1_0.message_length.size + 
  iex_iexequities_iextpheader_udp_v1_0.message_type.size

-- Display: Message Header
iex_iexequities_iextpheader_udp_v1_0.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
iex_iexequities_iextpheader_udp_v1_0.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = iex_iexequities_iextpheader_udp_v1_0.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String
  index, message_type = iex_iexequities_iextpheader_udp_v1_0.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
iex_iexequities_iextpheader_udp_v1_0.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_iextpheader_udp_v1_0.fields.message_header, buffer(offset, 0))
    local index = iex_iexequities_iextpheader_udp_v1_0.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_iextpheader_udp_v1_0.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_iextpheader_udp_v1_0.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: IexTp message

iex_iexequities_iextpheader_udp_v1_0.message = {}

-- Read runtime size of: Message
iex_iexequities_iextpheader_udp_v1_0.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):le_uint()

  return message_length + 2
end

-- Display: Message
iex_iexequities_iextpheader_udp_v1_0.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
iex_iexequities_iextpheader_udp_v1_0.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_iex_iexequities_iextpheader_udp_v1_0.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = iex_iexequities_iextpheader_udp_v1_0.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Length
  local message_length = buffer(index - 3, 2):le_uint()

  -- Runtime Size Of: Message Data
  local size_of_message_data = message_length - 1

  -- Message Data: 0 Byte
  index, message_data = iex_iexequities_iextpheader_udp_v1_0.message_data.dissect(buffer, index, packet, parent, size_of_message_data)

  return index
end

-- Dissect: Message
iex_iexequities_iextpheader_udp_v1_0.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = iex_iexequities_iextpheader_udp_v1_0.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_iex_iexequities_iextpheader_udp_v1_0.fields.message, buffer(offset, 0))
    local current = iex_iexequities_iextpheader_udp_v1_0.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = iex_iexequities_iextpheader_udp_v1_0.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    iex_iexequities_iextpheader_udp_v1_0.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: IexTp heartbeat packet

iex_iexequities_iextpheader_udp_v1_0.heartbeat = {}

-- Display: Heartbeat
iex_iexequities_iextpheader_udp_v1_0.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
iex_iexequities_iextpheader_udp_v1_0.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = iex_iexequities_iextpheader_udp_v1_0.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

iex_iexequities_iextpheader_udp_v1_0.messages = {}

-- Dispatch: Messages
iex_iexequities_iextpheader_udp_v1_0.messages.dispatch = {
  [0] = iex_iexequities_iextpheader_udp_v1_0.heartbeat.dissect,
}

-- Dissect: Messages
iex_iexequities_iextpheader_udp_v1_0.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = iex_iexequities_iextpheader_udp_v1_0.messages.dispatch[message_count]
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
    offset = iex_iexequities_iextpheader_udp_v1_0.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Iextp Header: IexTp packet header

iex_iexequities_iextpheader_udp_v1_0.iextp_header = {}

-- Size: Iextp Header
iex_iexequities_iextpheader_udp_v1_0.iextp_header.size =
  iex_iexequities_iextpheader_udp_v1_0.version.size + 
  iex_iexequities_iextpheader_udp_v1_0.reserved.size + 
  iex_iexequities_iextpheader_udp_v1_0.message_protocol_id.size + 
  iex_iexequities_iextpheader_udp_v1_0.channel_id.size + 
  iex_iexequities_iextpheader_udp_v1_0.session_id.size + 
  iex_iexequities_iextpheader_udp_v1_0.payload_length.size + 
  iex_iexequities_iextpheader_udp_v1_0.message_count.size + 
  iex_iexequities_iextpheader_udp_v1_0.stream_offset.size + 
  iex_iexequities_iextpheader_udp_v1_0.first_message_sequence_number.size + 
  iex_iexequities_iextpheader_udp_v1_0.send_time.size

-- Display: Iextp Header
iex_iexequities_iextpheader_udp_v1_0.iextp_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Iextp Header
iex_iexequities_iextpheader_udp_v1_0.iextp_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Version: 1 Byte Unsigned Fixed Width Integer
  index, version = iex_iexequities_iextpheader_udp_v1_0.version.dissect(buffer, index, packet, parent)

  -- Reserved: 1 Byte
  if show.padding then
    index, reserved = iex_iexequities_iextpheader_udp_v1_0.reserved.dissect(buffer, index, packet, parent)
  else
    index = index + iex_iexequities_iextpheader_udp_v1_0.reserved.size
  end

  -- Message Protocol Id: 2 Byte Unsigned Fixed Width Integer
  index, message_protocol_id = iex_iexequities_iextpheader_udp_v1_0.message_protocol_id.dissect(buffer, index, packet, parent)

  -- Channel Id: 4 Byte Unsigned Fixed Width Integer
  index, channel_id = iex_iexequities_iextpheader_udp_v1_0.channel_id.dissect(buffer, index, packet, parent)

  -- Session Id: 4 Byte Unsigned Fixed Width Integer
  index, session_id = iex_iexequities_iextpheader_udp_v1_0.session_id.dissect(buffer, index, packet, parent)

  -- Payload Length: 2 Byte Unsigned Fixed Width Integer
  index, payload_length = iex_iexequities_iextpheader_udp_v1_0.payload_length.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = iex_iexequities_iextpheader_udp_v1_0.message_count.dissect(buffer, index, packet, parent)

  -- Stream Offset: 8 Byte Signed Fixed Width Integer
  index, stream_offset = iex_iexequities_iextpheader_udp_v1_0.stream_offset.dissect(buffer, index, packet, parent)

  -- First Message Sequence Number: 8 Byte Signed Fixed Width Integer
  index, first_message_sequence_number = iex_iexequities_iextpheader_udp_v1_0.first_message_sequence_number.dissect(buffer, index, packet, parent)

  -- Send Time: 8 Byte Unsigned Fixed Width Integer
  index, send_time = iex_iexequities_iextpheader_udp_v1_0.send_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Iextp Header
iex_iexequities_iextpheader_udp_v1_0.iextp_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexequities_iextpheader_udp_v1_0.fields.iextp_header, buffer(offset, 0))
    local index = iex_iexequities_iextpheader_udp_v1_0.iextp_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexequities_iextpheader_udp_v1_0.iextp_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexequities_iextpheader_udp_v1_0.iextp_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: IexTp Udp Packet

iex_iexequities_iextpheader_udp_v1_0.packet = {}

-- Verify required size of Udp packet
iex_iexequities_iextpheader_udp_v1_0.packet.requiredsize = function(buffer)
  return buffer:len() >= iex_iexequities_iextpheader_udp_v1_0.iextp_header.size
end

-- Dissect Packet
iex_iexequities_iextpheader_udp_v1_0.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Iextp Header: Struct of 10 fields
  index, iextp_header = iex_iexequities_iextpheader_udp_v1_0.iextp_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 26, 2):le_uint()

  -- Messages: Runtime Type with 2 branches
  index = iex_iexequities_iextpheader_udp_v1_0.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_iex_iexequities_iextpheader_udp_v1_0.init()
end

-- Dissector for Iex IexEquities IexTpHeader Udp 1.0
function omi_iex_iexequities_iextpheader_udp_v1_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_iex_iexequities_iextpheader_udp_v1_0.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_iex_iexequities_iextpheader_udp_v1_0, buffer(), omi_iex_iexequities_iextpheader_udp_v1_0.description, "("..buffer:len().." Bytes)")
  return iex_iexequities_iextpheader_udp_v1_0.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Iex IexEquities IexTpHeader Udp 1.0 (Udp)
local function omi_iex_iexequities_iextpheader_udp_v1_0_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not iex_iexequities_iextpheader_udp_v1_0.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_iex_iexequities_iextpheader_udp_v1_0
  omi_iex_iexequities_iextpheader_udp_v1_0.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Iex IexEquities IexTpHeader Udp 1.0
omi_iex_iexequities_iextpheader_udp_v1_0:register_heuristic("udp", omi_iex_iexequities_iextpheader_udp_v1_0_udp_heuristic)

-- Register Iex IexEquities IexTpHeader Udp 1.0 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_iex_iexequities_iextpheader_udp_v1_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Investors Exchange
--   Version: 1.0
--   Date: Sunday, September 20, 2015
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
