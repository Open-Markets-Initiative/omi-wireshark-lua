-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Lseg FxMatching MarketData Sbe 1.12 Protocol
local omi_lseg_fxmatching_marketdata_sbe_v1_12 = Proto("Omi.Lseg.FxMatching.MarketData.Sbe.v1.12", "Lseg FxMatching MarketData Sbe 1.12")

-- Protocol table
local lseg_fxmatching_marketdata_sbe_v1_12 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Lseg FxMatching MarketData Sbe 1.12 Fields
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.block_length = ProtoField.new("Block Length", "lseg.fxmatching.marketdata.sbe.v1.12.blocklength", ftypes.UINT16, nil, nil, nil, "Length of root of the message")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.hdr_len = ProtoField.new("Hdr Len", "lseg.fxmatching.marketdata.sbe.v1.12.hdrlen", ftypes.UINT8, nil, nil, nil, "Length of the binary packet header, 20")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.hdr_ver = ProtoField.new("Hdr Ver", "lseg.fxmatching.marketdata.sbe.v1.12.hdrver", ftypes.UINT8, nil, nil, nil, "Version of the binary packet header, 1")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.msg_seq_num = ProtoField.new("Msg Seq Num", "lseg.fxmatching.marketdata.sbe.v1.12.msgseqnum", ftypes.UINT64, nil, nil, nil, "Packet sequence number, unique per channel for packets carrying a business message and reset weekly")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.packet_len = ProtoField.new("Packet Len", "lseg.fxmatching.marketdata.sbe.v1.12.packetlen", ftypes.UINT16, nil, nil, nil, "Length of the packet")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.schema_id = ProtoField.new("Schema Id", "lseg.fxmatching.marketdata.sbe.v1.12.schemaid", ftypes.UINT16, nil, nil, nil, "ID of the system publishing the message")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.sending_time_utc = ProtoField.new("Sending Time", "lseg.fxmatching.marketdata.sbe.v1.12.sendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Packet sending time")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.sending_time = ProtoField.new("Sending Time", "lseg.fxmatching.marketdata.sbe.v1.12.sendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Packet sending time")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.template_id = ProtoField.new("Template Id", "lseg.fxmatching.marketdata.sbe.v1.12.templateid", ftypes.UINT16, nil, nil, nil, "Template ID used to encode the message")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.version = ProtoField.new("Version", "lseg.fxmatching.marketdata.sbe.v1.12.version", ftypes.UINT16, nil, nil, nil, "Schema version")

-- Lseg FxMatching MarketData Sbe 1.12 Framing
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.binary_packet_header = ProtoField.new("Binary Packet Header", "lseg.fxmatching.marketdata.sbe.v1.12.binarypacketheader", ftypes.STRING, nil, nil, nil, "Standard technical header included in all packets sent")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.message = ProtoField.new("Message", "lseg.fxmatching.marketdata.sbe.v1.12.message", ftypes.STRING, nil, nil, nil, "Lseg FX Matching Sbe Message")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.packet = ProtoField.new("Packet", "lseg.fxmatching.marketdata.sbe.v1.12.packet", ftypes.STRING, nil, nil, nil, "Lseg FX Matching Sbe Udp Packet")
omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.sbe_header = ProtoField.new("Sbe Header", "lseg.fxmatching.marketdata.sbe.v1.12.sbeheader", ftypes.STRING, nil, nil, nil, "Simple Binary Encoding Header")

-----------------------------------------------------------------------
-- Lseg FxMatching MarketData Sbe 1.12 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
lseg_fxmatching_marketdata_sbe_v1_12.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Lseg FxMatching MarketData Sbe 1.12 Element Dissection Options
show.headers = true
show.structs = true

-- Register Lseg FxMatching MarketData Sbe 1.12 Show Options
omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")

omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs_changed()

  -- Check if preferences have changed
  if show.headers ~= omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_headers then
    show.headers = omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_headers
  end
  if show.structs ~= omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_structs then
    show.structs = omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.show_structs
  end
  if lseg_fxmatching_marketdata_sbe_v1_12.timestamp_format ~= omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.timestamp_format then
    lseg_fxmatching_marketdata_sbe_v1_12.timestamp_format = omi_lseg_fxmatching_marketdata_sbe_v1_12.prefs.timestamp_format
  end
end


-----------------------------------------------------------------------
-- Lseg FxMatching MarketData Sbe 1.12 Fields
-----------------------------------------------------------------------

-- Block Length
lseg_fxmatching_marketdata_sbe_v1_12.block_length = {}

-- Size: Block Length
lseg_fxmatching_marketdata_sbe_v1_12.block_length.size = 2

-- Display: Block Length
lseg_fxmatching_marketdata_sbe_v1_12.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
lseg_fxmatching_marketdata_sbe_v1_12.block_length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.block_length.size
  local range = buffer(offset, length)
  local value = range:le_uint()
  local display = lseg_fxmatching_marketdata_sbe_v1_12.block_length.display(value, buffer, offset, packet, parent)

  parent:add(omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.block_length, range, value, display)

  return offset + length, value
end

-- Hdr Len
lseg_fxmatching_marketdata_sbe_v1_12.hdr_len = {}

-- Size: Hdr Len
lseg_fxmatching_marketdata_sbe_v1_12.hdr_len.size = 1

-- Display: Hdr Len
lseg_fxmatching_marketdata_sbe_v1_12.hdr_len.display = function(value)
  return "Hdr Len: "..value
end

-- Dissect: Hdr Len
lseg_fxmatching_marketdata_sbe_v1_12.hdr_len.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.hdr_len.size
  local range = buffer(offset, length)
  local value = range:le_uint()
  local display = lseg_fxmatching_marketdata_sbe_v1_12.hdr_len.display(value, buffer, offset, packet, parent)

  parent:add(omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.hdr_len, range, value, display)

  return offset + length, value
end

-- Hdr Ver
lseg_fxmatching_marketdata_sbe_v1_12.hdr_ver = {}

-- Size: Hdr Ver
lseg_fxmatching_marketdata_sbe_v1_12.hdr_ver.size = 1

-- Display: Hdr Ver
lseg_fxmatching_marketdata_sbe_v1_12.hdr_ver.display = function(value)
  return "Hdr Ver: "..value
end

-- Dissect: Hdr Ver
lseg_fxmatching_marketdata_sbe_v1_12.hdr_ver.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.hdr_ver.size
  local range = buffer(offset, length)
  local value = range:le_uint()
  local display = lseg_fxmatching_marketdata_sbe_v1_12.hdr_ver.display(value, buffer, offset, packet, parent)

  parent:add(omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.hdr_ver, range, value, display)

  return offset + length, value
end

-- Msg Seq Num
lseg_fxmatching_marketdata_sbe_v1_12.msg_seq_num = {}

-- Size: Msg Seq Num
lseg_fxmatching_marketdata_sbe_v1_12.msg_seq_num.size = 8

-- Display: Msg Seq Num
lseg_fxmatching_marketdata_sbe_v1_12.msg_seq_num.display = function(value)
  return "Msg Seq Num: "..value
end

-- Dissect: Msg Seq Num
lseg_fxmatching_marketdata_sbe_v1_12.msg_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.msg_seq_num.size
  local range = buffer(offset, length)
  local value = range:le_uint64()
  local display = lseg_fxmatching_marketdata_sbe_v1_12.msg_seq_num.display(value, buffer, offset, packet, parent)

  parent:add(omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.msg_seq_num, range, value, display)

  return offset + length, value
end

-- Packet Len
lseg_fxmatching_marketdata_sbe_v1_12.packet_len = {}

-- Size: Packet Len
lseg_fxmatching_marketdata_sbe_v1_12.packet_len.size = 2

-- Display: Packet Len
lseg_fxmatching_marketdata_sbe_v1_12.packet_len.display = function(value)
  return "Packet Len: "..value
end

-- Dissect: Packet Len
lseg_fxmatching_marketdata_sbe_v1_12.packet_len.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.packet_len.size
  local range = buffer(offset, length)
  local value = range:le_uint()
  local display = lseg_fxmatching_marketdata_sbe_v1_12.packet_len.display(value, buffer, offset, packet, parent)

  parent:add(omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.packet_len, range, value, display)

  return offset + length, value
end

-- Schema Id
lseg_fxmatching_marketdata_sbe_v1_12.schema_id = {}

-- Size: Schema Id
lseg_fxmatching_marketdata_sbe_v1_12.schema_id.size = 2

-- Display: Schema Id
lseg_fxmatching_marketdata_sbe_v1_12.schema_id.display = function(value)
  return "Schema Id: "..value
end

-- Dissect: Schema Id
lseg_fxmatching_marketdata_sbe_v1_12.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.schema_id.size
  local range = buffer(offset, length)
  local value = range:le_uint()
  local display = lseg_fxmatching_marketdata_sbe_v1_12.schema_id.display(value, buffer, offset, packet, parent)

  parent:add(omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.schema_id, range, value, display)

  return offset + length, value
end

-- Sending Time
lseg_fxmatching_marketdata_sbe_v1_12.sending_time = {}

-- Size: Sending Time
lseg_fxmatching_marketdata_sbe_v1_12.sending_time.size = 8

-- Dissect: Sending Time
lseg_fxmatching_marketdata_sbe_v1_12.sending_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.sending_time.size
  local range = buffer(offset, length)
  local value = range:le_uint64()

  -- A field's absolute time base is fixed when it is declared, so the
  -- protocol declares one per base and the preference picks between them
  local field = omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.sending_time
  if lseg_fxmatching_marketdata_sbe_v1_12.timestamp_format == 3 then field = omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.sending_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  parent:add(field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- Template Id
lseg_fxmatching_marketdata_sbe_v1_12.template_id = {}

-- Size: Template Id
lseg_fxmatching_marketdata_sbe_v1_12.template_id.size = 2

-- Display: Template Id
lseg_fxmatching_marketdata_sbe_v1_12.template_id.display = function(value)
  return "Template Id: "..value
end

-- Dissect: Template Id
lseg_fxmatching_marketdata_sbe_v1_12.template_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.template_id.size
  local range = buffer(offset, length)
  local value = range:le_uint()
  local display = lseg_fxmatching_marketdata_sbe_v1_12.template_id.display(value, buffer, offset, packet, parent)

  parent:add(omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.template_id, range, value, display)

  return offset + length, value
end

-- Version
lseg_fxmatching_marketdata_sbe_v1_12.version = {}

-- Size: Version
lseg_fxmatching_marketdata_sbe_v1_12.version.size = 2

-- Display: Version
lseg_fxmatching_marketdata_sbe_v1_12.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
lseg_fxmatching_marketdata_sbe_v1_12.version.dissect = function(buffer, offset, packet, parent)
  local length = lseg_fxmatching_marketdata_sbe_v1_12.version.size
  local range = buffer(offset, length)
  local value = range:le_uint()
  local display = lseg_fxmatching_marketdata_sbe_v1_12.version.display(value, buffer, offset, packet, parent)

  parent:add(omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Lseg FxMatching MarketData Sbe 1.12
-----------------------------------------------------------------------

-- Sbe Header
lseg_fxmatching_marketdata_sbe_v1_12.sbe_header = {}

-- Size: Sbe Header
lseg_fxmatching_marketdata_sbe_v1_12.sbe_header.size =
  lseg_fxmatching_marketdata_sbe_v1_12.block_length.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.template_id.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.schema_id.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.version.size

-- Display: Sbe Header
lseg_fxmatching_marketdata_sbe_v1_12.sbe_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Header
lseg_fxmatching_marketdata_sbe_v1_12.sbe_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: 2 Byte Unsigned Fixed Width Integer
  index, block_length = lseg_fxmatching_marketdata_sbe_v1_12.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: 2 Byte Unsigned Fixed Width Integer
  index, template_id = lseg_fxmatching_marketdata_sbe_v1_12.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: 2 Byte Unsigned Fixed Width Integer
  index, schema_id = lseg_fxmatching_marketdata_sbe_v1_12.schema_id.dissect(buffer, index, packet, parent)

  -- Version: 2 Byte Unsigned Fixed Width Integer
  index, version = lseg_fxmatching_marketdata_sbe_v1_12.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sbe Header
lseg_fxmatching_marketdata_sbe_v1_12.sbe_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.sbe_header, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.sbe_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.sbe_header.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.sbe_header.fields(buffer, offset, packet, parent)
  end
end

-- Message
lseg_fxmatching_marketdata_sbe_v1_12.message = {}

-- Size: Message
lseg_fxmatching_marketdata_sbe_v1_12.message.size =
  lseg_fxmatching_marketdata_sbe_v1_12.sbe_header.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.payload.size

-- Display: Message
lseg_fxmatching_marketdata_sbe_v1_12.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
lseg_fxmatching_marketdata_sbe_v1_12.message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sbe Header: Struct of 4 fields
  index, sbe_header = lseg_fxmatching_marketdata_sbe_v1_12.sbe_header.dissect(buffer, index, packet, parent)

  -- Payload
  index, payload = lseg_fxmatching_marketdata_sbe_v1_12.payload.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message
lseg_fxmatching_marketdata_sbe_v1_12.message.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.message, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.message.fields(buffer, offset, packet, parent)
  end
end

-- Binary Packet Header
lseg_fxmatching_marketdata_sbe_v1_12.binary_packet_header = {}

-- Size: Binary Packet Header
lseg_fxmatching_marketdata_sbe_v1_12.binary_packet_header.size =
  lseg_fxmatching_marketdata_sbe_v1_12.msg_seq_num.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.sending_time.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.hdr_len.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.hdr_ver.size + 
  lseg_fxmatching_marketdata_sbe_v1_12.packet_len.size

-- Display: Binary Packet Header
lseg_fxmatching_marketdata_sbe_v1_12.binary_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Binary Packet Header
lseg_fxmatching_marketdata_sbe_v1_12.binary_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: 8 Byte Unsigned Fixed Width Integer
  index, msg_seq_num = lseg_fxmatching_marketdata_sbe_v1_12.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Sending Time: 8 Byte Unsigned Fixed Width Integer
  index, sending_time = lseg_fxmatching_marketdata_sbe_v1_12.sending_time.dissect(buffer, index, packet, parent)

  -- Hdr Len: 1 Byte Unsigned Fixed Width Integer
  index, hdr_len = lseg_fxmatching_marketdata_sbe_v1_12.hdr_len.dissect(buffer, index, packet, parent)

  -- Hdr Ver: 1 Byte Unsigned Fixed Width Integer
  index, hdr_ver = lseg_fxmatching_marketdata_sbe_v1_12.hdr_ver.dissect(buffer, index, packet, parent)

  -- Packet Len: 2 Byte Unsigned Fixed Width Integer
  index, packet_len = lseg_fxmatching_marketdata_sbe_v1_12.packet_len.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Binary Packet Header
lseg_fxmatching_marketdata_sbe_v1_12.binary_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_lseg_fxmatching_marketdata_sbe_v1_12.fields.binary_packet_header, buffer(offset, 0))
    local index = lseg_fxmatching_marketdata_sbe_v1_12.binary_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = lseg_fxmatching_marketdata_sbe_v1_12.binary_packet_header.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_fxmatching_marketdata_sbe_v1_12.binary_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- Packet
lseg_fxmatching_marketdata_sbe_v1_12.packet = {}

-- Verify required size of Udp packet
lseg_fxmatching_marketdata_sbe_v1_12.packet.requiredsize = function(buffer)
  return buffer:len() >= lseg_fxmatching_marketdata_sbe_v1_12.binary_packet_header.size + lseg_fxmatching_marketdata_sbe_v1_12.sbe_header.size + lseg_fxmatching_marketdata_sbe_v1_12.payload.size
end

-- Dissect Packet
lseg_fxmatching_marketdata_sbe_v1_12.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Binary Packet Header: Struct of 5 fields
  index, binary_packet_header = lseg_fxmatching_marketdata_sbe_v1_12.binary_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    index, message = lseg_fxmatching_marketdata_sbe_v1_12.message.dissect(buffer, index, packet, parent)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_lseg_fxmatching_marketdata_sbe_v1_12.init()
end

-- Dissector for Lseg FxMatching MarketData Sbe 1.12
function omi_lseg_fxmatching_marketdata_sbe_v1_12.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_lseg_fxmatching_marketdata_sbe_v1_12.name

  -- Dissect protocol
  local protocol = parent:add(omi_lseg_fxmatching_marketdata_sbe_v1_12, buffer(), omi_lseg_fxmatching_marketdata_sbe_v1_12.description, "("..buffer:len().." Bytes)")
  return lseg_fxmatching_marketdata_sbe_v1_12.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Lseg FxMatching MarketData Sbe 1.12 (Udp)
local function omi_lseg_fxmatching_marketdata_sbe_v1_12_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not lseg_fxmatching_marketdata_sbe_v1_12.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_lseg_fxmatching_marketdata_sbe_v1_12
  omi_lseg_fxmatching_marketdata_sbe_v1_12.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Lseg FxMatching MarketData Sbe 1.12
omi_lseg_fxmatching_marketdata_sbe_v1_12:register_heuristic("udp", omi_lseg_fxmatching_marketdata_sbe_v1_12_udp_heuristic)

-- Register Lseg FxMatching MarketData Sbe 1.12 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_lseg_fxmatching_marketdata_sbe_v1_12)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: London Stock Exchange
--   Version: 1.12
--   Date: Tuesday, June 30, 2026
--   Specification: LSEG SBE Market Data Interface Spec 1.12.pdf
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
