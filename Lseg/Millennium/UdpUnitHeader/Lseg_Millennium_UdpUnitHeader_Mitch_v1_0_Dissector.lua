-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Lseg Millennium UdpUnitHeader Mitch 1.0 Protocol
local omi_lseg_millennium_udpunitheader_mitch_v1_0 = Proto("Omi.Lseg.Millennium.UdpUnitHeader.Mitch.v1.0", "Lseg Millennium UdpUnitHeader Mitch 1.0")

-- Protocol table
local lseg_millennium_udpunitheader_mitch_v1_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Lseg Millennium UdpUnitHeader Mitch 1.0 Fields
omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.length = ProtoField.new("Length", "lseg.millennium.udpunitheader.mitch.v1.0.length", ftypes.UINT16, nil, nil, nil, "Length of the message block including the header and all payload messages")
omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.market_data_group = ProtoField.new("Market Data Group", "lseg.millennium.udpunitheader.mitch.v1.0.marketdatagroup", ftypes.STRING, nil, nil, nil, "Identity of the market data group the payload messages relate to")
omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.message_count = ProtoField.new("Message Count", "lseg.millennium.udpunitheader.mitch.v1.0.messagecount", ftypes.UINT8, nil, nil, nil, "Number of payload messages that will follow the header")
omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.message_length = ProtoField.new("Message Length", "lseg.millennium.udpunitheader.mitch.v1.0.messagelength", ftypes.UINT8, nil, nil, nil, "Length of message including this field")
omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.message_type = ProtoField.new("Message Type", "lseg.millennium.udpunitheader.mitch.v1.0.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.payload = ProtoField.new("Payload", "lseg.millennium.udpunitheader.mitch.v1.0.payload", ftypes.BYTES, nil, nil, nil, "Raw bytes")
omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.sequence_number = ProtoField.new("Sequence Number", "lseg.millennium.udpunitheader.mitch.v1.0.sequencenumber", ftypes.UINT32, nil, nil, nil, "Sequence number of the first payload message")

-- Lseg Millennium UdpUnitHeader Mitch 1.0 Framing
omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.message = ProtoField.new("Message", "lseg.millennium.udpunitheader.mitch.v1.0.message", ftypes.STRING)
omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.message_header = ProtoField.new("Message Header", "lseg.millennium.udpunitheader.mitch.v1.0.messageheader", ftypes.STRING, nil, nil, nil, "Mitch Udp Message Header")
omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.packet = ProtoField.new("Packet", "lseg.millennium.udpunitheader.mitch.v1.0.packet", ftypes.STRING, nil, nil, nil, "Mitch Udp Packet")
omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.unit_header = ProtoField.new("Unit Header", "lseg.millennium.udpunitheader.mitch.v1.0.unitheader", ftypes.STRING)

-- Lseg Millennium UdpUnitHeader Mitch 1.0 Generated Fields
omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.message_index = ProtoField.new("Message Index", "lseg.millennium.udpunitheader.mitch.v1.0.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_lseg_millennium_udpunitheader_mitch_v1_0.experts.undecoded = ProtoExpert.new("lseg.millennium.udpunitheader.mitch.v1.0.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_millennium_udpunitheader_mitch_v1_0.experts.trailing_bytes = ProtoExpert.new("lseg.millennium.udpunitheader.mitch.v1.0.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_lseg_millennium_udpunitheader_mitch_v1_0.experts.message_length_too_small = ProtoExpert.new("lseg.millennium.udpunitheader.mitch.v1.0.messagelengthtoosmall", "Message Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_millennium_udpunitheader_mitch_v1_0.experts.uncounted = ProtoExpert.new("lseg.millennium.udpunitheader.mitch.v1.0.uncounted", "Bytes remain past the entries the count states", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Lseg Millennium UdpUnitHeader Mitch 1.0 Element Dissection Options
show.structs = true
show.headers = true
show.indexes = true

-- Register Lseg Millennium UdpUnitHeader Mitch 1.0 Show Options
omi_lseg_millennium_udpunitheader_mitch_v1_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_lseg_millennium_udpunitheader_mitch_v1_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_lseg_millennium_udpunitheader_mitch_v1_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

-- Handle changed preferences
function omi_lseg_millennium_udpunitheader_mitch_v1_0.prefs_changed()

  -- Check if preferences have changed
  if show.headers ~= omi_lseg_millennium_udpunitheader_mitch_v1_0.prefs.show_headers then
    show.headers = omi_lseg_millennium_udpunitheader_mitch_v1_0.prefs.show_headers
  end
  if show.structs ~= omi_lseg_millennium_udpunitheader_mitch_v1_0.prefs.show_structs then
    show.structs = omi_lseg_millennium_udpunitheader_mitch_v1_0.prefs.show_structs
  end
  if show.indexes ~= omi_lseg_millennium_udpunitheader_mitch_v1_0.prefs.show_indexes then
    show.indexes = omi_lseg_millennium_udpunitheader_mitch_v1_0.prefs.show_indexes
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


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Lseg Millennium UdpUnitHeader Mitch 1.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Length: Length of the message block including the header and all payload messages

lseg_millennium_udpunitheader_mitch_v1_0.length = {}

-- Size: Length
lseg_millennium_udpunitheader_mitch_v1_0.length.size = 2

-- Parse: Length
lseg_millennium_udpunitheader_mitch_v1_0.length.parse = TvbRange.le_uint

-- Display: Length
lseg_millennium_udpunitheader_mitch_v1_0.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
lseg_millennium_udpunitheader_mitch_v1_0.length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_udpunitheader_mitch_v1_0.length.size
  local range = buffer(offset, length)
  local value = lseg_millennium_udpunitheader_mitch_v1_0.length.parse(range)
  local display = lseg_millennium_udpunitheader_mitch_v1_0.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Data Group: Identity of the market data group the payload messages relate to

lseg_millennium_udpunitheader_mitch_v1_0.market_data_group = {}

-- Size: Market Data Group
lseg_millennium_udpunitheader_mitch_v1_0.market_data_group.size = 1

-- Parse: Market Data Group
lseg_millennium_udpunitheader_mitch_v1_0.market_data_group.parse = TvbRange.string

-- Display: Market Data Group
lseg_millennium_udpunitheader_mitch_v1_0.market_data_group.display = function(value)
  return "Market Data Group: "..value
end

-- Dissect: Market Data Group
lseg_millennium_udpunitheader_mitch_v1_0.market_data_group.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_udpunitheader_mitch_v1_0.market_data_group.size
  local range = buffer(offset, length)
  local value = lseg_millennium_udpunitheader_mitch_v1_0.market_data_group.parse(range)
  local display = lseg_millennium_udpunitheader_mitch_v1_0.market_data_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.market_data_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of payload messages that will follow the header

lseg_millennium_udpunitheader_mitch_v1_0.message_count = {}

-- Size: Message Count
lseg_millennium_udpunitheader_mitch_v1_0.message_count.size = 1

-- Parse: Message Count
lseg_millennium_udpunitheader_mitch_v1_0.message_count.parse = TvbRange.uint

-- Display: Message Count
lseg_millennium_udpunitheader_mitch_v1_0.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
lseg_millennium_udpunitheader_mitch_v1_0.message_count.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_udpunitheader_mitch_v1_0.message_count.size
  local range = buffer(offset, length)
  local value = lseg_millennium_udpunitheader_mitch_v1_0.message_count.parse(range)
  local display = lseg_millennium_udpunitheader_mitch_v1_0.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of message including this field

lseg_millennium_udpunitheader_mitch_v1_0.message_length = {}

-- Size: Message Length
lseg_millennium_udpunitheader_mitch_v1_0.message_length.size = 1

-- Parse: Message Length
lseg_millennium_udpunitheader_mitch_v1_0.message_length.parse = TvbRange.uint

-- Display: Message Length
lseg_millennium_udpunitheader_mitch_v1_0.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
lseg_millennium_udpunitheader_mitch_v1_0.message_length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_udpunitheader_mitch_v1_0.message_length.size
  local range = buffer(offset, length)
  local value = lseg_millennium_udpunitheader_mitch_v1_0.message_length.parse(range)
  local display = lseg_millennium_udpunitheader_mitch_v1_0.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

lseg_millennium_udpunitheader_mitch_v1_0.message_type = {}

-- Size: Message Type
lseg_millennium_udpunitheader_mitch_v1_0.message_type.size = 1

-- Parse: Message Type
lseg_millennium_udpunitheader_mitch_v1_0.message_type.parse = TvbRange.uint

-- Display: Message Type
lseg_millennium_udpunitheader_mitch_v1_0.message_type.display = function(value)
  return "Message Type: "..value
end

-- Dissect: Message Type
lseg_millennium_udpunitheader_mitch_v1_0.message_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_udpunitheader_mitch_v1_0.message_type.size
  local range = buffer(offset, length)
  local value = lseg_millennium_udpunitheader_mitch_v1_0.message_type.parse(range)
  local display = lseg_millennium_udpunitheader_mitch_v1_0.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Payload: Raw bytes

lseg_millennium_udpunitheader_mitch_v1_0.payload = {}

-- Display: Payload
lseg_millennium_udpunitheader_mitch_v1_0.payload.display = function(value)
  return "Payload: "..value
end

-- Dissect runtime sized field: Payload
lseg_millennium_udpunitheader_mitch_v1_0.payload.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = lseg_millennium_udpunitheader_mitch_v1_0.payload.display(value, packet, parent, size)

  tree.add(parent, omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.payload, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first payload message

lseg_millennium_udpunitheader_mitch_v1_0.sequence_number = {}

-- Size: Sequence Number
lseg_millennium_udpunitheader_mitch_v1_0.sequence_number.size = 4

-- Parse: Sequence Number
lseg_millennium_udpunitheader_mitch_v1_0.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
lseg_millennium_udpunitheader_mitch_v1_0.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
lseg_millennium_udpunitheader_mitch_v1_0.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_udpunitheader_mitch_v1_0.sequence_number.size
  local range = buffer(offset, length)
  local value = lseg_millennium_udpunitheader_mitch_v1_0.sequence_number.parse(range)
  local display = lseg_millennium_udpunitheader_mitch_v1_0.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.sequence_number, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Lseg Millennium UdpUnitHeader Mitch 1.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- Message Header: Mitch Udp Message Header

lseg_millennium_udpunitheader_mitch_v1_0.message_header = {}

-- Size: Message Header
lseg_millennium_udpunitheader_mitch_v1_0.message_header.size =
  lseg_millennium_udpunitheader_mitch_v1_0.message_length.size + 
  lseg_millennium_udpunitheader_mitch_v1_0.message_type.size

-- Display: Message Header
lseg_millennium_udpunitheader_mitch_v1_0.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
lseg_millennium_udpunitheader_mitch_v1_0.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = lseg_millennium_udpunitheader_mitch_v1_0.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer
  index, message_type = lseg_millennium_udpunitheader_mitch_v1_0.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
lseg_millennium_udpunitheader_mitch_v1_0.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.message_header, buffer(offset, 0))
    local index = lseg_millennium_udpunitheader_mitch_v1_0.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_udpunitheader_mitch_v1_0.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_udpunitheader_mitch_v1_0.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

lseg_millennium_udpunitheader_mitch_v1_0.message = {}

-- Display: Message
lseg_millennium_udpunitheader_mitch_v1_0.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
lseg_millennium_udpunitheader_mitch_v1_0.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = lseg_millennium_udpunitheader_mitch_v1_0.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Length
  local message_length = buffer(index - 2, 1):uint()

  -- Runtime Size Of: Payload
  local size_of_payload = message_length - 2

  -- Payload: 0 Byte
  index, payload = lseg_millennium_udpunitheader_mitch_v1_0.payload.dissect(buffer, index, packet, parent, size_of_payload)

  return index
end

-- Dissect: Message
lseg_millennium_udpunitheader_mitch_v1_0.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(lseg_millennium_udpunitheader_mitch_v1_0.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_lseg_millennium_udpunitheader_mitch_v1_0.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_millennium_udpunitheader_mitch_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = lseg_millennium_udpunitheader_mitch_v1_0.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(lseg_millennium_udpunitheader_mitch_v1_0.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_lseg_millennium_udpunitheader_mitch_v1_0.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_millennium_udpunitheader_mitch_v1_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Unit Header

lseg_millennium_udpunitheader_mitch_v1_0.unit_header = {}

-- Size: Unit Header
lseg_millennium_udpunitheader_mitch_v1_0.unit_header.size =
  lseg_millennium_udpunitheader_mitch_v1_0.length.size + 
  lseg_millennium_udpunitheader_mitch_v1_0.message_count.size + 
  lseg_millennium_udpunitheader_mitch_v1_0.market_data_group.size + 
  lseg_millennium_udpunitheader_mitch_v1_0.sequence_number.size

-- Display: Unit Header
lseg_millennium_udpunitheader_mitch_v1_0.unit_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Header
lseg_millennium_udpunitheader_mitch_v1_0.unit_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = lseg_millennium_udpunitheader_mitch_v1_0.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = lseg_millennium_udpunitheader_mitch_v1_0.message_count.dissect(buffer, index, packet, parent)

  -- Market Data Group: 1 Byte Ascii String
  index, market_data_group = lseg_millennium_udpunitheader_mitch_v1_0.market_data_group.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = lseg_millennium_udpunitheader_mitch_v1_0.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Header
lseg_millennium_udpunitheader_mitch_v1_0.unit_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_udpunitheader_mitch_v1_0.fields.unit_header, buffer(offset, 0))
    local index = lseg_millennium_udpunitheader_mitch_v1_0.unit_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_udpunitheader_mitch_v1_0.unit_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_udpunitheader_mitch_v1_0.unit_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Mitch Udp Packet

lseg_millennium_udpunitheader_mitch_v1_0.packet = {}

-- Verify required size of Udp packet
lseg_millennium_udpunitheader_mitch_v1_0.packet.requiredsize = function(buffer)
  return buffer:len() >= lseg_millennium_udpunitheader_mitch_v1_0.unit_header.size
end

-- Dissect Packet
lseg_millennium_udpunitheader_mitch_v1_0.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Unit Header: Struct of 4 fields
  index, unit_header = lseg_millennium_udpunitheader_mitch_v1_0.unit_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload and message_index < message_count do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 1 > end_of_payload then
      parent:add_proto_expert_info(omi_lseg_millennium_udpunitheader_mitch_v1_0.experts.undecoded, "Message Length runs past the end of the payload")
      break
    end

    -- Dependency element: Message Length
    local message_length = buffer(index, 1):uint()

    -- Stop where the size cannot hold what it is read from
    if message_length < 2 then
      parent:add_proto_expert_info(omi_lseg_millennium_udpunitheader_mitch_v1_0.experts.message_length_too_small, "Message of "..message_length.." bytes ends inside its Message Header")
      break
    end

    -- Runtime Size Of: Message
    index, message = lseg_millennium_udpunitheader_mitch_v1_0.message.dissect(buffer, index, packet, parent, message_length, message_index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Bytes the count leaves are no entry it states
  if message_index >= message_count and index < end_of_payload then
    parent:add_proto_expert_info(omi_lseg_millennium_udpunitheader_mitch_v1_0.experts.uncounted, "Bytes remain past the "..message_count.." Message the count states")
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_lseg_millennium_udpunitheader_mitch_v1_0.init()
end

-- Dissector for Lseg Millennium UdpUnitHeader Mitch 1.0
function omi_lseg_millennium_udpunitheader_mitch_v1_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_lseg_millennium_udpunitheader_mitch_v1_0.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_lseg_millennium_udpunitheader_mitch_v1_0, buffer(), omi_lseg_millennium_udpunitheader_mitch_v1_0.description, "("..buffer:len().." Bytes)")
  return lseg_millennium_udpunitheader_mitch_v1_0.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Lseg Millennium UdpUnitHeader Mitch 1.0 (Udp)
local function omi_lseg_millennium_udpunitheader_mitch_v1_0_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not lseg_millennium_udpunitheader_mitch_v1_0.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_lseg_millennium_udpunitheader_mitch_v1_0
  omi_lseg_millennium_udpunitheader_mitch_v1_0.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Lseg Millennium UdpUnitHeader Mitch 1.0
omi_lseg_millennium_udpunitheader_mitch_v1_0:register_heuristic("udp", omi_lseg_millennium_udpunitheader_mitch_v1_0_udp_heuristic)

-- Register Lseg Millennium UdpUnitHeader Mitch 1.0 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_lseg_millennium_udpunitheader_mitch_v1_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: London Stock Exchange
--   Version: 1.0
--   Date: Monday, January 1, 2018
--   Specification: mit303issue119.pdf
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
