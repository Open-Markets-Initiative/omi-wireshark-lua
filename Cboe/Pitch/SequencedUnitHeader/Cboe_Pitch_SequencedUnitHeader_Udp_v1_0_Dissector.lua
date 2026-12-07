-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe Pitch SequencedUnitHeader Udp 1.0 Protocol
local omi_cboe_pitch_sequencedunitheader_udp_v1_0 = Proto("Omi.Cboe.Pitch.SequencedUnitHeader.Udp.v1.0", "Cboe Pitch SequencedUnitHeader Udp 1.0")

-- Protocol table
local cboe_pitch_sequencedunitheader_udp_v1_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe Pitch SequencedUnitHeader Udp 1.0 Fields
omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.length = ProtoField.new("Length", "cboe.pitch.sequencedunitheader.udp.v1.0.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.message_count = ProtoField.new("Message Count", "cboe.pitch.sequencedunitheader.udp.v1.0.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.message_length = ProtoField.new("Message Length", "cboe.pitch.sequencedunitheader.udp.v1.0.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.message_type = ProtoField.new("Message Type", "cboe.pitch.sequencedunitheader.udp.v1.0.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.payload = ProtoField.new("Payload", "cboe.pitch.sequencedunitheader.udp.v1.0.payload", ftypes.BYTES, nil, nil, nil, "Raw message bytes")
omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.sequence = ProtoField.new("Sequence", "cboe.pitch.sequencedunitheader.udp.v1.0.sequence", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.unit = ProtoField.new("Unit", "cboe.pitch.sequencedunitheader.udp.v1.0.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")

-- Cboe Pitch SequencedUnitHeader Udp 1.0 Framing
omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.message = ProtoField.new("Message", "cboe.pitch.sequencedunitheader.udp.v1.0.message", ftypes.STRING)
omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.message_header = ProtoField.new("Message Header", "cboe.pitch.sequencedunitheader.udp.v1.0.messageheader", ftypes.STRING)
omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.packet = ProtoField.new("Packet", "cboe.pitch.sequencedunitheader.udp.v1.0.packet", ftypes.STRING, nil, nil, nil, "Pitch Udp Packet")
omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.packet_header = ProtoField.new("Packet Header", "cboe.pitch.sequencedunitheader.udp.v1.0.packetheader", ftypes.STRING)

-- Cboe Pitch SequencedUnitHeader Udp 1.0 Generated Fields
omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.message_index = ProtoField.new("Message Index", "cboe.pitch.sequencedunitheader.udp.v1.0.messageindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe Pitch SequencedUnitHeader Udp 1.0 Element Dissection Options
show.structs = true
show.headers = true
show.indexes = true

-- Register Cboe Pitch SequencedUnitHeader Udp 1.0 Show Options
omi_cboe_pitch_sequencedunitheader_udp_v1_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_pitch_sequencedunitheader_udp_v1_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_pitch_sequencedunitheader_udp_v1_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

-- Handle changed preferences
function omi_cboe_pitch_sequencedunitheader_udp_v1_0.prefs_changed()

  -- Check if preferences have changed
  if show.headers ~= omi_cboe_pitch_sequencedunitheader_udp_v1_0.prefs.show_headers then
    show.headers = omi_cboe_pitch_sequencedunitheader_udp_v1_0.prefs.show_headers
  end
  if show.structs ~= omi_cboe_pitch_sequencedunitheader_udp_v1_0.prefs.show_structs then
    show.structs = omi_cboe_pitch_sequencedunitheader_udp_v1_0.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_pitch_sequencedunitheader_udp_v1_0.prefs.show_indexes then
    show.indexes = omi_cboe_pitch_sequencedunitheader_udp_v1_0.prefs.show_indexes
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
-- Cboe Pitch SequencedUnitHeader Udp 1.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_pitch_sequencedunitheader_udp_v1_0.length = {}

-- Size: Length
cboe_pitch_sequencedunitheader_udp_v1_0.length.size = 2

-- Parse: Length
cboe_pitch_sequencedunitheader_udp_v1_0.length.parse = TvbRange.le_uint

-- Display: Length
cboe_pitch_sequencedunitheader_udp_v1_0.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_pitch_sequencedunitheader_udp_v1_0.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_pitch_sequencedunitheader_udp_v1_0.length.size
  local range = buffer(offset, length)
  local value = cboe_pitch_sequencedunitheader_udp_v1_0.length.parse(range)
  local display = cboe_pitch_sequencedunitheader_udp_v1_0.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_pitch_sequencedunitheader_udp_v1_0.message_count = {}

-- Size: Message Count
cboe_pitch_sequencedunitheader_udp_v1_0.message_count.size = 1

-- Parse: Message Count
cboe_pitch_sequencedunitheader_udp_v1_0.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_pitch_sequencedunitheader_udp_v1_0.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_pitch_sequencedunitheader_udp_v1_0.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_pitch_sequencedunitheader_udp_v1_0.message_count.size
  local range = buffer(offset, length)
  local value = cboe_pitch_sequencedunitheader_udp_v1_0.message_count.parse(range)
  local display = cboe_pitch_sequencedunitheader_udp_v1_0.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_pitch_sequencedunitheader_udp_v1_0.message_length = {}

-- Size: Message Length
cboe_pitch_sequencedunitheader_udp_v1_0.message_length.size = 1

-- Parse: Message Length
cboe_pitch_sequencedunitheader_udp_v1_0.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_pitch_sequencedunitheader_udp_v1_0.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_pitch_sequencedunitheader_udp_v1_0.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_pitch_sequencedunitheader_udp_v1_0.message_length.size
  local range = buffer(offset, length)
  local value = cboe_pitch_sequencedunitheader_udp_v1_0.message_length.parse(range)
  local display = cboe_pitch_sequencedunitheader_udp_v1_0.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_pitch_sequencedunitheader_udp_v1_0.message_type = {}

-- Size: Message Type
cboe_pitch_sequencedunitheader_udp_v1_0.message_type.size = 1

-- Parse: Message Type
cboe_pitch_sequencedunitheader_udp_v1_0.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_pitch_sequencedunitheader_udp_v1_0.message_type.display = function(value)
  return "Message Type: "..value
end

-- Dissect: Message Type
cboe_pitch_sequencedunitheader_udp_v1_0.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_pitch_sequencedunitheader_udp_v1_0.message_type.size
  local range = buffer(offset, length)
  local value = cboe_pitch_sequencedunitheader_udp_v1_0.message_type.parse(range)
  local display = cboe_pitch_sequencedunitheader_udp_v1_0.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Payload: Raw message bytes

cboe_pitch_sequencedunitheader_udp_v1_0.payload = {}

-- Display: Payload
cboe_pitch_sequencedunitheader_udp_v1_0.payload.display = function(value)
  return "Payload: "..value
end

-- Dissect runtime sized field: Payload
cboe_pitch_sequencedunitheader_udp_v1_0.payload.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = cboe_pitch_sequencedunitheader_udp_v1_0.payload.display(value, packet, parent, size)

  tree.add(parent, omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.payload, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Sequence: Sequence Number of the first message to follow this header

cboe_pitch_sequencedunitheader_udp_v1_0.sequence = {}

-- Size: Sequence
cboe_pitch_sequencedunitheader_udp_v1_0.sequence.size = 4

-- Parse: Sequence
cboe_pitch_sequencedunitheader_udp_v1_0.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_pitch_sequencedunitheader_udp_v1_0.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_pitch_sequencedunitheader_udp_v1_0.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_pitch_sequencedunitheader_udp_v1_0.sequence.size
  local range = buffer(offset, length)
  local value = cboe_pitch_sequencedunitheader_udp_v1_0.sequence.parse(range)
  local display = cboe_pitch_sequencedunitheader_udp_v1_0.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_pitch_sequencedunitheader_udp_v1_0.unit = {}

-- Size: Unit
cboe_pitch_sequencedunitheader_udp_v1_0.unit.size = 1

-- Parse: Unit
cboe_pitch_sequencedunitheader_udp_v1_0.unit.parse = TvbRange.uint

-- Display: Unit
cboe_pitch_sequencedunitheader_udp_v1_0.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_pitch_sequencedunitheader_udp_v1_0.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_pitch_sequencedunitheader_udp_v1_0.unit.size
  local range = buffer(offset, length)
  local value = cboe_pitch_sequencedunitheader_udp_v1_0.unit.parse(range)
  local display = cboe_pitch_sequencedunitheader_udp_v1_0.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.unit, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cboe Pitch SequencedUnitHeader Udp 1.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- Message Header

cboe_pitch_sequencedunitheader_udp_v1_0.message_header = {}

-- Size: Message Header
cboe_pitch_sequencedunitheader_udp_v1_0.message_header.size =
  cboe_pitch_sequencedunitheader_udp_v1_0.message_length.size + 
  cboe_pitch_sequencedunitheader_udp_v1_0.message_type.size

-- Display: Message Header
cboe_pitch_sequencedunitheader_udp_v1_0.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_pitch_sequencedunitheader_udp_v1_0.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_pitch_sequencedunitheader_udp_v1_0.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer
  index, message_type = cboe_pitch_sequencedunitheader_udp_v1_0.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_pitch_sequencedunitheader_udp_v1_0.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.message_header, buffer(offset, 0))
    local index = cboe_pitch_sequencedunitheader_udp_v1_0.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_pitch_sequencedunitheader_udp_v1_0.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_pitch_sequencedunitheader_udp_v1_0.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_pitch_sequencedunitheader_udp_v1_0.message = {}

-- Read runtime size of: Message
cboe_pitch_sequencedunitheader_udp_v1_0.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_pitch_sequencedunitheader_udp_v1_0.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_pitch_sequencedunitheader_udp_v1_0.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_pitch_sequencedunitheader_udp_v1_0.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Length
  local message_length = buffer(index - 2, 1):uint()

  -- Runtime Size Of: Payload
  local size_of_payload = message_length - 2

  -- Payload: 0 Byte
  index, payload = cboe_pitch_sequencedunitheader_udp_v1_0.payload.dissect(buffer, index, packet, parent, size_of_payload)

  return index
end

-- Dissect: Message
cboe_pitch_sequencedunitheader_udp_v1_0.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_pitch_sequencedunitheader_udp_v1_0.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.message, buffer(offset, 0))
    local current = cboe_pitch_sequencedunitheader_udp_v1_0.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_pitch_sequencedunitheader_udp_v1_0.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_pitch_sequencedunitheader_udp_v1_0.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_pitch_sequencedunitheader_udp_v1_0.heartbeat = {}

-- Display: Heartbeat
cboe_pitch_sequencedunitheader_udp_v1_0.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_pitch_sequencedunitheader_udp_v1_0.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_pitch_sequencedunitheader_udp_v1_0.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_pitch_sequencedunitheader_udp_v1_0.messages = {}

-- Dispatch: Messages
cboe_pitch_sequencedunitheader_udp_v1_0.messages.dispatch = {
  [0] = cboe_pitch_sequencedunitheader_udp_v1_0.heartbeat.dissect,
}

-- Dissect: Messages
cboe_pitch_sequencedunitheader_udp_v1_0.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_pitch_sequencedunitheader_udp_v1_0.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_pitch_sequencedunitheader_udp_v1_0.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_pitch_sequencedunitheader_udp_v1_0.packet_header = {}

-- Size: Packet Header
cboe_pitch_sequencedunitheader_udp_v1_0.packet_header.size =
  cboe_pitch_sequencedunitheader_udp_v1_0.length.size + 
  cboe_pitch_sequencedunitheader_udp_v1_0.message_count.size + 
  cboe_pitch_sequencedunitheader_udp_v1_0.unit.size + 
  cboe_pitch_sequencedunitheader_udp_v1_0.sequence.size

-- Display: Packet Header
cboe_pitch_sequencedunitheader_udp_v1_0.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_pitch_sequencedunitheader_udp_v1_0.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_pitch_sequencedunitheader_udp_v1_0.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_pitch_sequencedunitheader_udp_v1_0.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_pitch_sequencedunitheader_udp_v1_0.unit.dissect(buffer, index, packet, parent)

  -- Sequence: 4 Byte Unsigned Fixed Width Integer
  index, sequence = cboe_pitch_sequencedunitheader_udp_v1_0.sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
cboe_pitch_sequencedunitheader_udp_v1_0.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_pitch_sequencedunitheader_udp_v1_0.fields.packet_header, buffer(offset, 0))
    local index = cboe_pitch_sequencedunitheader_udp_v1_0.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_pitch_sequencedunitheader_udp_v1_0.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_pitch_sequencedunitheader_udp_v1_0.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Udp Packet

cboe_pitch_sequencedunitheader_udp_v1_0.packet = {}

-- Verify required size of Udp packet
cboe_pitch_sequencedunitheader_udp_v1_0.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_pitch_sequencedunitheader_udp_v1_0.packet_header.size
end

-- Dissect Packet
cboe_pitch_sequencedunitheader_udp_v1_0.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_pitch_sequencedunitheader_udp_v1_0.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_pitch_sequencedunitheader_udp_v1_0.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_pitch_sequencedunitheader_udp_v1_0.init()
end

-- Dissector for Cboe Pitch SequencedUnitHeader Udp 1.0
function omi_cboe_pitch_sequencedunitheader_udp_v1_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_pitch_sequencedunitheader_udp_v1_0.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_pitch_sequencedunitheader_udp_v1_0, buffer(), omi_cboe_pitch_sequencedunitheader_udp_v1_0.description, "("..buffer:len().." Bytes)")
  return cboe_pitch_sequencedunitheader_udp_v1_0.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe Pitch SequencedUnitHeader Udp 1.0 (Udp)
local function omi_cboe_pitch_sequencedunitheader_udp_v1_0_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_pitch_sequencedunitheader_udp_v1_0.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_pitch_sequencedunitheader_udp_v1_0
  omi_cboe_pitch_sequencedunitheader_udp_v1_0.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe Pitch SequencedUnitHeader Udp 1.0
omi_cboe_pitch_sequencedunitheader_udp_v1_0:register_heuristic("udp", omi_cboe_pitch_sequencedunitheader_udp_v1_0_udp_heuristic)

-- Register Cboe Pitch SequencedUnitHeader Udp 1.0 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cboe_pitch_sequencedunitheader_udp_v1_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.0
--   Date: Sunday, September 20, 2015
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
