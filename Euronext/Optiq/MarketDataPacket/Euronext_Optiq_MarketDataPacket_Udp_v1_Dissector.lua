-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Euronext Optiq MarketDataPacket Udp 1 Protocol
local omi_euronext_optiq_marketdatapacket_udp_v1 = Proto("Omi.Euronext.Optiq.MarketDataPacket.Udp.v1", "Euronext Optiq MarketDataPacket Udp 1")

-- Protocol table
local euronext_optiq_marketdatapacket_udp_v1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Euronext Optiq MarketDataPacket Udp 1 Fields
omi_euronext_optiq_marketdatapacket_udp_v1.fields.block_length = ProtoField.new("Block Length", "euronext.optiq.marketdatapacket.udp.v1.blocklength", ftypes.UINT16, nil, nil, nil, "Length of the root of the message contained before repeating groups or variable-length fields")
omi_euronext_optiq_marketdatapacket_udp_v1.fields.channel_id = ProtoField.new("Channel Id", "euronext.optiq.marketdatapacket.udp.v1.channelid", ftypes.UINT16, nil, nil, nil, "Identifies the channel")
omi_euronext_optiq_marketdatapacket_udp_v1.fields.compression = ProtoField.new("Compression", "euronext.optiq.marketdatapacket.udp.v1.compression", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "body of the packet is compressed")
omi_euronext_optiq_marketdatapacket_udp_v1.fields.frame = ProtoField.new("Frame", "euronext.optiq.marketdatapacket.udp.v1.frame", ftypes.UINT16, nil, nil, nil, "Total bytes of packet including this header")
omi_euronext_optiq_marketdatapacket_udp_v1.fields.has_end_of_day_snapshot = ProtoField.new("Has End Of Day Snapshot", "euronext.optiq.marketdatapacket.udp.v1.hasendofdaysnapshot", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "Packet contains End Of Day Snapshot")
omi_euronext_optiq_marketdatapacket_udp_v1.fields.has_start_of_day_snapshot = ProtoField.new("Has Start Of Day Snapshot", "euronext.optiq.marketdatapacket.udp.v1.hasstartofdaysnapshot", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "Packet contains Start Of Day Snapshot")
omi_euronext_optiq_marketdatapacket_udp_v1.fields.has_status_message = ProtoField.new("Has Status Message", "euronext.optiq.marketdatapacket.udp.v1.hasstatusmessage", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "Packet contains a Health Status (1103) message, Start Of Day (1101) message or End Of Day (1102) message")
omi_euronext_optiq_marketdatapacket_udp_v1.fields.mdg_restart_count = ProtoField.new("Mdg Restart Count", "euronext.optiq.marketdatapacket.udp.v1.mdgrestartcount", ftypes.UINT16, nil, base.DEC, 0x000E, "Will be set to 0 every morning and incremented for each restart of MDG in the same day")
omi_euronext_optiq_marketdatapacket_udp_v1.fields.packet_flags = ProtoField.new("Packet Flags", "euronext.optiq.marketdatapacket.udp.v1.packetflags", ftypes.STRING)
omi_euronext_optiq_marketdatapacket_udp_v1.fields.packet_sequence_number = ProtoField.new("Packet Sequence Number", "euronext.optiq.marketdatapacket.udp.v1.packetsequencenumber", ftypes.UINT32, nil, nil, nil, "Each channel has its own PSN sequence")
omi_euronext_optiq_marketdatapacket_udp_v1.fields.packet_time_utc = ProtoField.new("Packet Time", "euronext.optiq.marketdatapacket.udp.v1.packettime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time when the packet is pushed to the clients")
omi_euronext_optiq_marketdatapacket_udp_v1.fields.packet_time = ProtoField.new("Packet Time", "euronext.optiq.marketdatapacket.udp.v1.packettime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time when the packet is pushed to the clients")
omi_euronext_optiq_marketdatapacket_udp_v1.fields.payload = ProtoField.new("Payload", "euronext.optiq.marketdatapacket.udp.v1.payload", ftypes.BYTES, nil, nil, nil, "Raw message bytes")
omi_euronext_optiq_marketdatapacket_udp_v1.fields.psn_high_weight = ProtoField.new("Psn High Weight", "euronext.optiq.marketdatapacket.udp.v1.psnhighweight", ftypes.UINT16, nil, base.DEC, 0x0070, "Packet Sequence Number goes over (2^32)-1. They are PSN high weight bits")
omi_euronext_optiq_marketdatapacket_udp_v1.fields.reserved_bits = ProtoField.new("Reserved Bits", "euronext.optiq.marketdatapacket.udp.v1.reservedbits", ftypes.UINT16, nil, base.DEC, 0xFC00, "Bits Reserved for future use")
omi_euronext_optiq_marketdatapacket_udp_v1.fields.schema_id = ProtoField.new("Schema Id", "euronext.optiq.marketdatapacket.udp.v1.schemaid", ftypes.UINT16, nil, nil, nil, "Identifier of the schema publishing the message")
omi_euronext_optiq_marketdatapacket_udp_v1.fields.template_id = ProtoField.new("Template Id", "euronext.optiq.marketdatapacket.udp.v1.templateid", ftypes.UINT16, nil, nil, nil, "Template ID used to encode the message")
omi_euronext_optiq_marketdatapacket_udp_v1.fields.version = ProtoField.new("Version", "euronext.optiq.marketdatapacket.udp.v1.version", ftypes.UINT16, nil, nil, nil, "Schema version")

-- Euronext Optiq MarketDataPacket Udp 1 Framing
omi_euronext_optiq_marketdatapacket_udp_v1.fields.market_data_packet_header = ProtoField.new("Market Data Packet Header", "euronext.optiq.marketdatapacket.udp.v1.marketdatapacketheader", ftypes.STRING, nil, nil, nil, "Optiq Udp Market Data Packet Header")
omi_euronext_optiq_marketdatapacket_udp_v1.fields.message_header = ProtoField.new("Message Header", "euronext.optiq.marketdatapacket.udp.v1.messageheader", ftypes.STRING, nil, nil, nil, "Optiq Sbe message header — message identifiers and length of message root")
omi_euronext_optiq_marketdatapacket_udp_v1.fields.optiq_message = ProtoField.new("Optiq Message", "euronext.optiq.marketdatapacket.udp.v1.optiqmessage", ftypes.STRING, nil, nil, nil, "Optiq Udp Message")
omi_euronext_optiq_marketdatapacket_udp_v1.fields.packet = ProtoField.new("Packet", "euronext.optiq.marketdatapacket.udp.v1.packet", ftypes.STRING, nil, nil, nil, "Optiq Udp Packet")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_euronext_optiq_marketdatapacket_udp_v1.experts.undecoded = ProtoExpert.new("euronext.optiq.marketdatapacket.udp.v1.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_euronext_optiq_marketdatapacket_udp_v1.experts.trailing_bytes = ProtoExpert.new("euronext.optiq.marketdatapacket.udp.v1.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_euronext_optiq_marketdatapacket_udp_v1.experts.frame_too_small = ProtoExpert.new("euronext.optiq.marketdatapacket.udp.v1.frametoosmall", "Frame too small to cover itself", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Euronext Optiq MarketDataPacket Udp 1 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
euronext_optiq_marketdatapacket_udp_v1.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Euronext Optiq MarketDataPacket Udp 1 Element Dissection Options
show.headers = true
show.structs = true

-- Register Euronext Optiq MarketDataPacket Udp 1 Show Options
omi_euronext_optiq_marketdatapacket_udp_v1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_euronext_optiq_marketdatapacket_udp_v1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")

omi_euronext_optiq_marketdatapacket_udp_v1.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_euronext_optiq_marketdatapacket_udp_v1.prefs_changed()

  -- Check if preferences have changed
  if show.headers ~= omi_euronext_optiq_marketdatapacket_udp_v1.prefs.show_headers then
    show.headers = omi_euronext_optiq_marketdatapacket_udp_v1.prefs.show_headers
  end
  if show.structs ~= omi_euronext_optiq_marketdatapacket_udp_v1.prefs.show_structs then
    show.structs = omi_euronext_optiq_marketdatapacket_udp_v1.prefs.show_structs
  end
  if euronext_optiq_marketdatapacket_udp_v1.timestamp_format ~= omi_euronext_optiq_marketdatapacket_udp_v1.prefs.timestamp_format then
    euronext_optiq_marketdatapacket_udp_v1.timestamp_format = omi_euronext_optiq_marketdatapacket_udp_v1.prefs.timestamp_format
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


-- LZ4 decompression
local function lz4_decompress(input, decompressed_size)
  local compressed_size = input:len()

  local compressed_position = 0
  local decompressed_position = 0

  local output = ByteArray.new()
  output:set_size(decompressed_size)

  while compressed_position < compressed_size do
    -- Read token
    local token = input:get_index(compressed_position)
    compressed_position = compressed_position + 1

    -- Literal length (high nibble)
    local literal_length = bit.rshift(token, 4)
    if literal_length == 15 then
      local extra
      repeat
        if compressed_position >= compressed_size then break end
        extra = input:get_index(compressed_position)
        compressed_position = compressed_position + 1
        literal_length = literal_length + extra
      until extra ~= 255
    end

    -- Cdecompressed_positiony literals
    for i = 0, literal_length - 1 do
      if compressed_position >= compressed_size then break end
      output:set_index(decompressed_position, input:get_index(compressed_position))
      decompressed_position = decompressed_position + 1
      compressed_position = compressed_position + 1
    end

    -- Check if we reached the end of input
    if compressed_position + 1 >= compressed_size then
      break
    end

    -- Match offset (2 bytes, little-endian)
    local match_offset = input:get_index(compressed_position) + input:get_index(compressed_position + 1) * 256
    compressed_position = compressed_position + 2

    -- Match length (low nibble + 4 minimum match)
    local match_length = bit.band(token, 0x0F) + 4
    if bit.band(token, 0x0F) == 15 then
      local extra
      repeat
        if compressed_position >= compressed_size then break end
        extra = input:get_index(compressed_position)
        compressed_position = compressed_position + 1
        match_length = match_length + extra
      until extra ~= 255
    end

    -- Cdecompressed_positiony match (byte-by-byte to handle overlapping cdecompressed_positionies)
    local match_pos = decompressed_position - match_offset
    for i = 0, match_length - 1 do
      output:set_index(decompressed_position, output:get_index(match_pos))
      decompressed_position = decompressed_position + 1
      match_pos = match_pos + 1
    end
  end

  output:set_size(decompressed_position)
  return output
end
-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Euronext Optiq MarketDataPacket Udp 1 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Block Length: Length of the root of the message contained before repeating groups or
-- variable-length fields

euronext_optiq_marketdatapacket_udp_v1.block_length = {}

-- Size: Block Length
euronext_optiq_marketdatapacket_udp_v1.block_length.size = 2

-- Parse: Block Length
euronext_optiq_marketdatapacket_udp_v1.block_length.parse = TvbRange.le_uint

-- Display: Block Length
euronext_optiq_marketdatapacket_udp_v1.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
euronext_optiq_marketdatapacket_udp_v1.block_length.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatapacket_udp_v1.block_length.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatapacket_udp_v1.block_length.parse(range)
  local display = euronext_optiq_marketdatapacket_udp_v1.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatapacket_udp_v1.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Channel Id: Identifies the channel

euronext_optiq_marketdatapacket_udp_v1.channel_id = {}

-- Size: Channel Id
euronext_optiq_marketdatapacket_udp_v1.channel_id.size = 2

-- Parse: Channel Id
euronext_optiq_marketdatapacket_udp_v1.channel_id.parse = TvbRange.le_uint

-- Display: Channel Id
euronext_optiq_marketdatapacket_udp_v1.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
euronext_optiq_marketdatapacket_udp_v1.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatapacket_udp_v1.channel_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatapacket_udp_v1.channel_id.parse(range)
  local display = euronext_optiq_marketdatapacket_udp_v1.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatapacket_udp_v1.fields.channel_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Frame: Total bytes of packet including this header

euronext_optiq_marketdatapacket_udp_v1.frame = {}

-- Size: Frame
euronext_optiq_marketdatapacket_udp_v1.frame.size = 2

-- Parse: Frame
euronext_optiq_marketdatapacket_udp_v1.frame.parse = TvbRange.le_uint

-- Display: Frame
euronext_optiq_marketdatapacket_udp_v1.frame.display = function(value)
  return "Frame: "..value
end

-- Dissect: Frame
euronext_optiq_marketdatapacket_udp_v1.frame.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatapacket_udp_v1.frame.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatapacket_udp_v1.frame.parse(range)
  local display = euronext_optiq_marketdatapacket_udp_v1.frame.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatapacket_udp_v1.fields.frame, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Sequence Number: Each channel has its own PSN sequence

euronext_optiq_marketdatapacket_udp_v1.packet_sequence_number = {}

-- Size: Packet Sequence Number
euronext_optiq_marketdatapacket_udp_v1.packet_sequence_number.size = 4

-- Parse: Packet Sequence Number
euronext_optiq_marketdatapacket_udp_v1.packet_sequence_number.parse = TvbRange.le_uint

-- Display: Packet Sequence Number
euronext_optiq_marketdatapacket_udp_v1.packet_sequence_number.display = function(value)
  return "Packet Sequence Number: "..value
end

-- Dissect: Packet Sequence Number
euronext_optiq_marketdatapacket_udp_v1.packet_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatapacket_udp_v1.packet_sequence_number.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatapacket_udp_v1.packet_sequence_number.parse(range)
  local display = euronext_optiq_marketdatapacket_udp_v1.packet_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatapacket_udp_v1.fields.packet_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Time: Time when the packet is pushed to the clients

euronext_optiq_marketdatapacket_udp_v1.packet_time = {}

-- Size: Packet Time
euronext_optiq_marketdatapacket_udp_v1.packet_time.size = 8

-- Parse: Packet Time
euronext_optiq_marketdatapacket_udp_v1.packet_time.parse = TvbRange.le_uint64

-- Dissect: Packet Time
euronext_optiq_marketdatapacket_udp_v1.packet_time.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatapacket_udp_v1.packet_time.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatapacket_udp_v1.packet_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_euronext_optiq_marketdatapacket_udp_v1.fields.packet_time
  if euronext_optiq_marketdatapacket_udp_v1.timestamp_format == 3 then field = omi_euronext_optiq_marketdatapacket_udp_v1.fields.packet_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Payload: Raw message bytes

euronext_optiq_marketdatapacket_udp_v1.payload = {}

-- Display: Payload
euronext_optiq_marketdatapacket_udp_v1.payload.display = function(value)
  return "Payload: "..value
end

-- Dissect runtime sized field: Payload
euronext_optiq_marketdatapacket_udp_v1.payload.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = euronext_optiq_marketdatapacket_udp_v1.payload.display(value, packet, parent, size)

  tree.add(parent, omi_euronext_optiq_marketdatapacket_udp_v1.fields.payload, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Schema Id: Identifier of the schema publishing the message

euronext_optiq_marketdatapacket_udp_v1.schema_id = {}

-- Size: Schema Id
euronext_optiq_marketdatapacket_udp_v1.schema_id.size = 2

-- Parse: Schema Id
euronext_optiq_marketdatapacket_udp_v1.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
euronext_optiq_marketdatapacket_udp_v1.schema_id.display = function(value)
  return "Schema Id: "..value
end

-- Dissect: Schema Id
euronext_optiq_marketdatapacket_udp_v1.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatapacket_udp_v1.schema_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatapacket_udp_v1.schema_id.parse(range)
  local display = euronext_optiq_marketdatapacket_udp_v1.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatapacket_udp_v1.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id: Template ID used to encode the message

euronext_optiq_marketdatapacket_udp_v1.template_id = {}

-- Size: Template Id
euronext_optiq_marketdatapacket_udp_v1.template_id.size = 2

-- Parse: Template Id
euronext_optiq_marketdatapacket_udp_v1.template_id.parse = TvbRange.le_uint

-- Display: Template Id
euronext_optiq_marketdatapacket_udp_v1.template_id.labels = {
  [1103] = "Template Id: Health Status Message (1103)",
}

euronext_optiq_marketdatapacket_udp_v1.template_id.display = function(value)
  return euronext_optiq_marketdatapacket_udp_v1.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
euronext_optiq_marketdatapacket_udp_v1.template_id.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatapacket_udp_v1.template_id.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatapacket_udp_v1.template_id.parse(range)
  local display = euronext_optiq_marketdatapacket_udp_v1.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatapacket_udp_v1.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Schema version

euronext_optiq_marketdatapacket_udp_v1.version = {}

-- Size: Version
euronext_optiq_marketdatapacket_udp_v1.version.size = 2

-- Parse: Version
euronext_optiq_marketdatapacket_udp_v1.version.parse = TvbRange.le_uint

-- Display: Version
euronext_optiq_marketdatapacket_udp_v1.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
euronext_optiq_marketdatapacket_udp_v1.version.dissect = function(buffer, offset, packet, parent)
  local length = euronext_optiq_marketdatapacket_udp_v1.version.size
  local range = buffer(offset, length)
  local value = euronext_optiq_marketdatapacket_udp_v1.version.parse(range)
  local display = euronext_optiq_marketdatapacket_udp_v1.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_euronext_optiq_marketdatapacket_udp_v1.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Euronext Optiq MarketDataPacket Udp 1
-----------------------------------------------------------------------

-- ***********************************************************************
-- Message Header: Optiq Sbe message header — message identifiers and length of message root

euronext_optiq_marketdatapacket_udp_v1.message_header = {}

-- Size: Message Header
euronext_optiq_marketdatapacket_udp_v1.message_header.size =
  euronext_optiq_marketdatapacket_udp_v1.block_length.size + 
  euronext_optiq_marketdatapacket_udp_v1.template_id.size + 
  euronext_optiq_marketdatapacket_udp_v1.schema_id.size + 
  euronext_optiq_marketdatapacket_udp_v1.version.size

-- Display: Message Header
euronext_optiq_marketdatapacket_udp_v1.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
euronext_optiq_marketdatapacket_udp_v1.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = euronext_optiq_marketdatapacket_udp_v1.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = euronext_optiq_marketdatapacket_udp_v1.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: uint16
  index, schema_id = euronext_optiq_marketdatapacket_udp_v1.schema_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = euronext_optiq_marketdatapacket_udp_v1.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
euronext_optiq_marketdatapacket_udp_v1.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatapacket_udp_v1.fields.message_header, buffer(offset, 0))
    local index = euronext_optiq_marketdatapacket_udp_v1.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatapacket_udp_v1.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatapacket_udp_v1.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Optiq Message: Optiq Udp Message

euronext_optiq_marketdatapacket_udp_v1.optiq_message = {}

-- Display: Optiq Message
euronext_optiq_marketdatapacket_udp_v1.optiq_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Optiq Message
euronext_optiq_marketdatapacket_udp_v1.optiq_message.fields = function(buffer, offset, packet, parent, size_of_optiq_message)
  local index = offset

  -- Frame: 2 Byte Unsigned Fixed Width Integer
  index, frame = euronext_optiq_marketdatapacket_udp_v1.frame.dissect(buffer, index, packet, parent)

  -- Message Header: Struct of 4 fields
  index, message_header = euronext_optiq_marketdatapacket_udp_v1.message_header.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Payload
  local size_of_payload = frame - 10

  -- Payload: 0 Byte
  index, payload = euronext_optiq_marketdatapacket_udp_v1.payload.dissect(buffer, index, packet, parent, size_of_payload)

  return index
end

-- Dissect: Optiq Message
euronext_optiq_marketdatapacket_udp_v1.optiq_message.dissect = function(buffer, offset, packet, parent, size_of_optiq_message)
  local index = offset + size_of_optiq_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_euronext_optiq_marketdatapacket_udp_v1.fields.optiq_message, buffer(offset, 0))
    local decoded, failure = pcall(euronext_optiq_marketdatapacket_udp_v1.optiq_message.fields, bounded, offset, packet, parent, size_of_optiq_message)
    if not decoded then
      undecoded(failure, parent, omi_euronext_optiq_marketdatapacket_udp_v1.experts.undecoded, "Optiq Message does not decode within its "..size_of_optiq_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_euronext_optiq_marketdatapacket_udp_v1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Optiq Message reads "..(failure - offset).." of its "..size_of_optiq_message.." bytes")
    end
    tree.set_len(parent, size_of_optiq_message)
    local display = euronext_optiq_marketdatapacket_udp_v1.optiq_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(euronext_optiq_marketdatapacket_udp_v1.optiq_message.fields, bounded, offset, packet, parent, size_of_optiq_message)
    if not decoded then
      undecoded(failure, parent, omi_euronext_optiq_marketdatapacket_udp_v1.experts.undecoded, "Optiq Message does not decode within its "..size_of_optiq_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_euronext_optiq_marketdatapacket_udp_v1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Optiq Message reads "..(failure - offset).." of its "..size_of_optiq_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Packet Flags

euronext_optiq_marketdatapacket_udp_v1.packet_flags = {}

-- Size: Packet Flags
euronext_optiq_marketdatapacket_udp_v1.packet_flags.size = 2

-- Parse: Packet Flags
euronext_optiq_marketdatapacket_udp_v1.packet_flags.parse = TvbRange.le_uint

-- Display: Packet Flags
euronext_optiq_marketdatapacket_udp_v1.packet_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Compression flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Compression"
  end
  -- Is Has Start Of Day Snapshot flag set?
  if bit.band(value, 0x0080) ~= 0 then
    flags[#flags + 1] = "Has Start Of Day Snapshot"
  end
  -- Is Has End Of Day Snapshot flag set?
  if bit.band(value, 0x0100) ~= 0 then
    flags[#flags + 1] = "Has End Of Day Snapshot"
  end
  -- Is Has Status Message flag set?
  if bit.band(value, 0x0200) ~= 0 then
    flags[#flags + 1] = "Has Status Message"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Packet Flags
euronext_optiq_marketdatapacket_udp_v1.packet_flags.bits = function(range, value, packet, parent)

  -- Compression: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatapacket_udp_v1.fields.compression, range, value)

  -- Mdg Restart Count: 3 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_euronext_optiq_marketdatapacket_udp_v1.fields.mdg_restart_count, range, value)

  -- Psn High Weight: 3 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_euronext_optiq_marketdatapacket_udp_v1.fields.psn_high_weight, range, value)

  -- Has Start Of Day Snapshot: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatapacket_udp_v1.fields.has_start_of_day_snapshot, range, value)

  -- Has End Of Day Snapshot: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatapacket_udp_v1.fields.has_end_of_day_snapshot, range, value)

  -- Has Status Message: 1 Bit
  tree.add(parent, omi_euronext_optiq_marketdatapacket_udp_v1.fields.has_status_message, range, value)

  -- Reserved Bits: 6 Bit
  tree.add(parent, omi_euronext_optiq_marketdatapacket_udp_v1.fields.reserved_bits, range, value)
end

-- Dissect: Packet Flags
euronext_optiq_marketdatapacket_udp_v1.packet_flags.dissect = function(buffer, offset, packet, parent)
  local size = euronext_optiq_marketdatapacket_udp_v1.packet_flags.size
  local range = buffer(offset, size)
  local value = euronext_optiq_marketdatapacket_udp_v1.packet_flags.parse(range)
  local display = euronext_optiq_marketdatapacket_udp_v1.packet_flags.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_euronext_optiq_marketdatapacket_udp_v1.fields.packet_flags, range, display)

  if show.structs then
    euronext_optiq_marketdatapacket_udp_v1.packet_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Market Data Packet Header: Optiq Udp Market Data Packet Header

euronext_optiq_marketdatapacket_udp_v1.market_data_packet_header = {}

-- Size: Market Data Packet Header
euronext_optiq_marketdatapacket_udp_v1.market_data_packet_header.size =
  euronext_optiq_marketdatapacket_udp_v1.packet_time.size + 
  euronext_optiq_marketdatapacket_udp_v1.packet_sequence_number.size + 
  euronext_optiq_marketdatapacket_udp_v1.packet_flags.size + 
  euronext_optiq_marketdatapacket_udp_v1.channel_id.size

-- Display: Market Data Packet Header
euronext_optiq_marketdatapacket_udp_v1.market_data_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Data Packet Header
euronext_optiq_marketdatapacket_udp_v1.market_data_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Time: 8 Byte Unsigned Fixed Width Integer
  index, packet_time = euronext_optiq_marketdatapacket_udp_v1.packet_time.dissect(buffer, index, packet, parent)

  -- Packet Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, packet_sequence_number = euronext_optiq_marketdatapacket_udp_v1.packet_sequence_number.dissect(buffer, index, packet, parent)

  -- Packet Flags: Struct of 7 fields
  index, packet_flags = euronext_optiq_marketdatapacket_udp_v1.packet_flags.dissect(buffer, index, packet, parent)

  -- Channel Id: 2 Byte Unsigned Fixed Width Integer
  index, channel_id = euronext_optiq_marketdatapacket_udp_v1.channel_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Data Packet Header
euronext_optiq_marketdatapacket_udp_v1.market_data_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_euronext_optiq_marketdatapacket_udp_v1.fields.market_data_packet_header, buffer(offset, 0))
    local index = euronext_optiq_marketdatapacket_udp_v1.market_data_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = euronext_optiq_marketdatapacket_udp_v1.market_data_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return euronext_optiq_marketdatapacket_udp_v1.market_data_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Optiq Udp Packet

euronext_optiq_marketdatapacket_udp_v1.packet = {}

-- Verify required size of Udp packet
euronext_optiq_marketdatapacket_udp_v1.packet.requiredsize = function(buffer)
  return buffer:len() >= euronext_optiq_marketdatapacket_udp_v1.market_data_packet_header.size + euronext_optiq_marketdatapacket_udp_v1.frame.size + euronext_optiq_marketdatapacket_udp_v1.message_header.size
end

-- Dissect Packet
euronext_optiq_marketdatapacket_udp_v1.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Market Data Packet Header: Struct of 4 fields
  index, market_data_packet_header = euronext_optiq_marketdatapacket_udp_v1.market_data_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Flags
  local packet_flags = buffer(index - 4, 2):le_uint()

  local optiq_message_conversion = bit.band(packet_flags, 0x0001) == 1

  local optiq_message_source_buffer = buffer
  local optiq_message_source_index = index
  if optiq_message_conversion then
    local compressed = buffer(index, buffer:len() - index):bytes()
    buffer = lz4_decompress(compressed, 8192):tvb("Decompressed")
    index = 0
  end

  -- Dependency for Optiq Message
  local end_of_payload = buffer:len()

  -- Optiq Message: Struct of 3 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_euronext_optiq_marketdatapacket_udp_v1.experts.undecoded, "Frame runs past the end of the payload")
      break
    end

    -- Dependency element: Frame
    local frame = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if frame < 2 then
      parent:add_proto_expert_info(omi_euronext_optiq_marketdatapacket_udp_v1.experts.frame_too_small, "Optiq Message of "..frame.." bytes ends inside its Frame")
      break
    end

    -- Runtime Size Of: Optiq Message
    index, optiq_message = euronext_optiq_marketdatapacket_udp_v1.optiq_message.dissect(buffer, index, packet, parent, frame)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Resume the original buffer after the converted Optiq Message
  if optiq_message_conversion then
    buffer = optiq_message_source_buffer
    index = optiq_message_source_buffer:len()
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_euronext_optiq_marketdatapacket_udp_v1.init()
end

-- Dissector for Euronext Optiq MarketDataPacket Udp 1
function omi_euronext_optiq_marketdatapacket_udp_v1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_euronext_optiq_marketdatapacket_udp_v1.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_euronext_optiq_marketdatapacket_udp_v1, buffer(), omi_euronext_optiq_marketdatapacket_udp_v1.description, "("..buffer:len().." Bytes)")
  return euronext_optiq_marketdatapacket_udp_v1.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Euronext Optiq MarketDataPacket Udp 1 (Udp)
local function omi_euronext_optiq_marketdatapacket_udp_v1_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not euronext_optiq_marketdatapacket_udp_v1.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_euronext_optiq_marketdatapacket_udp_v1
  omi_euronext_optiq_marketdatapacket_udp_v1.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Euronext Optiq MarketDataPacket Udp 1
omi_euronext_optiq_marketdatapacket_udp_v1:register_heuristic("udp", omi_euronext_optiq_marketdatapacket_udp_v1_udp_heuristic)

-- Register Euronext Optiq MarketDataPacket Udp 1 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_euronext_optiq_marketdatapacket_udp_v1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Euronext
--   Version: 1
--   Date: Tuesday, May 16, 2023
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
