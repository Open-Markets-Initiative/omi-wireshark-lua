-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Aquis AquisEquities TcpHeader Atp 2.0 Protocol
local omi_aquis_aquisequities_tcpheader_atp_v2_0 = Proto("Omi.Aquis.AquisEquities.TcpHeader.Atp.v2.0", "Aquis AquisEquities TcpHeader Atp 2.0")

-- Protocol table
local aquis_aquisequities_tcpheader_atp_v2_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Aquis AquisEquities TcpHeader Atp 2.0 Fields
omi_aquis_aquisequities_tcpheader_atp_v2_0.fields.msg_length = ProtoField.new("Msg Length", "aquis.aquisequities.tcpheader.atp.v2.0.msglength", ftypes.UINT16, nil, nil, nil, "Length of message including this header")
omi_aquis_aquisequities_tcpheader_atp_v2_0.fields.msg_seq_no = ProtoField.new("Msg Seq No", "aquis.aquisequities.tcpheader.atp.v2.0.msgseqno", ftypes.UINT32, nil, nil, nil, "Message sequence number, from the user or Aquis")
omi_aquis_aquisequities_tcpheader_atp_v2_0.fields.msg_type = ProtoField.new("Msg Type", "aquis.aquisequities.tcpheader.atp.v2.0.msgtype", ftypes.UINT8, nil, nil, nil, "Atp Message type")
omi_aquis_aquisequities_tcpheader_atp_v2_0.fields.payload = ProtoField.new("Payload", "aquis.aquisequities.tcpheader.atp.v2.0.payload", ftypes.BYTES)

-- Aquis AquisEquities TcpHeader Atp 2.0 Framing
omi_aquis_aquisequities_tcpheader_atp_v2_0.fields.message = ProtoField.new("Message", "aquis.aquisequities.tcpheader.atp.v2.0.message", ftypes.STRING, nil, nil, nil, "Aquis Atp Message")
omi_aquis_aquisequities_tcpheader_atp_v2_0.fields.message_header = ProtoField.new("Message Header", "aquis.aquisequities.tcpheader.atp.v2.0.messageheader", ftypes.STRING, nil, nil, nil, "Aquis Atp message header")
omi_aquis_aquisequities_tcpheader_atp_v2_0.fields.packet = ProtoField.new("Packet", "aquis.aquisequities.tcpheader.atp.v2.0.packet", ftypes.STRING, nil, nil, nil, "Aquis Atp Tcp Message Block")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_aquis_aquisequities_tcpheader_atp_v2_0.experts.undecoded = ProtoExpert.new("aquis.aquisequities.tcpheader.atp.v2.0.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_aquis_aquisequities_tcpheader_atp_v2_0.experts.trailing_bytes = ProtoExpert.new("aquis.aquisequities.tcpheader.atp.v2.0.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_aquis_aquisequities_tcpheader_atp_v2_0.experts.msg_length_too_small = ProtoExpert.new("aquis.aquisequities.tcpheader.atp.v2.0.msglengthtoosmall", "Msg Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Aquis AquisEquities TcpHeader Atp 2.0 Element Dissection Options
show.structs = true
show.headers = true

-- Register Aquis AquisEquities TcpHeader Atp 2.0 Show Options
omi_aquis_aquisequities_tcpheader_atp_v2_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_aquis_aquisequities_tcpheader_atp_v2_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")

-- Handle changed preferences
function omi_aquis_aquisequities_tcpheader_atp_v2_0.prefs_changed()

  -- Check if preferences have changed
  if show.headers ~= omi_aquis_aquisequities_tcpheader_atp_v2_0.prefs.show_headers then
    show.headers = omi_aquis_aquisequities_tcpheader_atp_v2_0.prefs.show_headers
  end
  if show.structs ~= omi_aquis_aquisequities_tcpheader_atp_v2_0.prefs.show_structs then
    show.structs = omi_aquis_aquisequities_tcpheader_atp_v2_0.prefs.show_structs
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
-- Aquis AquisEquities TcpHeader Atp 2.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Msg Length: Length of message including this header

aquis_aquisequities_tcpheader_atp_v2_0.msg_length = {}

-- Size: Msg Length
aquis_aquisequities_tcpheader_atp_v2_0.msg_length.size = 2

-- Parse: Msg Length
aquis_aquisequities_tcpheader_atp_v2_0.msg_length.parse = TvbRange.le_uint

-- Display: Msg Length
aquis_aquisequities_tcpheader_atp_v2_0.msg_length.display = function(value)
  return "Msg Length: "..value
end

-- Dissect: Msg Length
aquis_aquisequities_tcpheader_atp_v2_0.msg_length.dissect = function(buffer, offset, packet, parent)
  local length = aquis_aquisequities_tcpheader_atp_v2_0.msg_length.size
  local range = buffer(offset, length)
  local value = aquis_aquisequities_tcpheader_atp_v2_0.msg_length.parse(range)
  local display = aquis_aquisequities_tcpheader_atp_v2_0.msg_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_aquis_aquisequities_tcpheader_atp_v2_0.fields.msg_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Seq No: Message sequence number, from the user or Aquis

aquis_aquisequities_tcpheader_atp_v2_0.msg_seq_no = {}

-- Size: Msg Seq No
aquis_aquisequities_tcpheader_atp_v2_0.msg_seq_no.size = 4

-- Parse: Msg Seq No
aquis_aquisequities_tcpheader_atp_v2_0.msg_seq_no.parse = TvbRange.le_uint

-- Display: Msg Seq No
aquis_aquisequities_tcpheader_atp_v2_0.msg_seq_no.display = function(value)
  return "Msg Seq No: "..value
end

-- Dissect: Msg Seq No
aquis_aquisequities_tcpheader_atp_v2_0.msg_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = aquis_aquisequities_tcpheader_atp_v2_0.msg_seq_no.size
  local range = buffer(offset, length)
  local value = aquis_aquisequities_tcpheader_atp_v2_0.msg_seq_no.parse(range)
  local display = aquis_aquisequities_tcpheader_atp_v2_0.msg_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_aquis_aquisequities_tcpheader_atp_v2_0.fields.msg_seq_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Type: Atp Message type

aquis_aquisequities_tcpheader_atp_v2_0.msg_type = {}

-- Size: Msg Type
aquis_aquisequities_tcpheader_atp_v2_0.msg_type.size = 1

-- Parse: Msg Type
aquis_aquisequities_tcpheader_atp_v2_0.msg_type.parse = TvbRange.uint

-- Display: Msg Type
aquis_aquisequities_tcpheader_atp_v2_0.msg_type.display = function(value)
  return "Msg Type: "..value
end

-- Dissect: Msg Type
aquis_aquisequities_tcpheader_atp_v2_0.msg_type.dissect = function(buffer, offset, packet, parent)
  local length = aquis_aquisequities_tcpheader_atp_v2_0.msg_type.size
  local range = buffer(offset, length)
  local value = aquis_aquisequities_tcpheader_atp_v2_0.msg_type.parse(range)
  local display = aquis_aquisequities_tcpheader_atp_v2_0.msg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_aquis_aquisequities_tcpheader_atp_v2_0.fields.msg_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Payload

aquis_aquisequities_tcpheader_atp_v2_0.payload = {}

-- Size: Payload
aquis_aquisequities_tcpheader_atp_v2_0.payload.size = 0

-- Parse: Payload
aquis_aquisequities_tcpheader_atp_v2_0.payload.parse = TvbRange.bytes

-- Display: Payload
aquis_aquisequities_tcpheader_atp_v2_0.payload.display = function(value)
  return "Payload: "..value
end

-- Dissect: Payload
aquis_aquisequities_tcpheader_atp_v2_0.payload.dissect = function(buffer, offset, packet, parent)
  local length = aquis_aquisequities_tcpheader_atp_v2_0.payload.size
  local range = buffer(offset, length)
  local value = aquis_aquisequities_tcpheader_atp_v2_0.payload.parse(range):tohex(false, " ")
  local display = aquis_aquisequities_tcpheader_atp_v2_0.payload.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_aquis_aquisequities_tcpheader_atp_v2_0.fields.payload, range, range:raw(), display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Aquis AquisEquities TcpHeader Atp 2.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- Message Header: Aquis Atp message header

aquis_aquisequities_tcpheader_atp_v2_0.message_header = {}

-- Size: Message Header
aquis_aquisequities_tcpheader_atp_v2_0.message_header.size =
  aquis_aquisequities_tcpheader_atp_v2_0.msg_length.size + 
  aquis_aquisequities_tcpheader_atp_v2_0.msg_type.size + 
  aquis_aquisequities_tcpheader_atp_v2_0.msg_seq_no.size

-- Display: Message Header
aquis_aquisequities_tcpheader_atp_v2_0.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
aquis_aquisequities_tcpheader_atp_v2_0.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Length: 2 Byte Unsigned Fixed Width Integer
  index, msg_length = aquis_aquisequities_tcpheader_atp_v2_0.msg_length.dissect(buffer, index, packet, parent)

  -- Msg Type: 1 Byte Unsigned Fixed Width Integer
  index, msg_type = aquis_aquisequities_tcpheader_atp_v2_0.msg_type.dissect(buffer, index, packet, parent)

  -- Msg Seq No: 4 Byte Unsigned Fixed Width Integer
  index, msg_seq_no = aquis_aquisequities_tcpheader_atp_v2_0.msg_seq_no.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
aquis_aquisequities_tcpheader_atp_v2_0.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_aquis_aquisequities_tcpheader_atp_v2_0.fields.message_header, buffer(offset, 0))
    local index = aquis_aquisequities_tcpheader_atp_v2_0.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = aquis_aquisequities_tcpheader_atp_v2_0.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return aquis_aquisequities_tcpheader_atp_v2_0.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Aquis Atp Message

aquis_aquisequities_tcpheader_atp_v2_0.message = {}

-- Display: Message
aquis_aquisequities_tcpheader_atp_v2_0.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
aquis_aquisequities_tcpheader_atp_v2_0.message.fields = function(buffer, offset, packet, parent, size_of_message)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = aquis_aquisequities_tcpheader_atp_v2_0.message_header.dissect(buffer, index, packet, parent)

  -- Payload: 0 Byte
  index, payload = aquis_aquisequities_tcpheader_atp_v2_0.payload.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message
aquis_aquisequities_tcpheader_atp_v2_0.message.dissect = function(buffer, offset, packet, parent, size_of_message)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_aquis_aquisequities_tcpheader_atp_v2_0.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(aquis_aquisequities_tcpheader_atp_v2_0.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_aquis_aquisequities_tcpheader_atp_v2_0.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_aquis_aquisequities_tcpheader_atp_v2_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = aquis_aquisequities_tcpheader_atp_v2_0.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(aquis_aquisequities_tcpheader_atp_v2_0.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_aquis_aquisequities_tcpheader_atp_v2_0.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_aquis_aquisequities_tcpheader_atp_v2_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Message
local message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < aquis_aquisequities_tcpheader_atp_v2_0.message_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):le_uint()

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Packet: Aquis Atp Tcp Message Block

aquis_aquisequities_tcpheader_atp_v2_0.packet = {}

-- Verify required size of Tcp packet
aquis_aquisequities_tcpheader_atp_v2_0.packet.requiredsize = function(buffer)
  return buffer:len() >= aquis_aquisequities_tcpheader_atp_v2_0.message_header.size + aquis_aquisequities_tcpheader_atp_v2_0.payload.size
end

-- Dissect Packet
aquis_aquisequities_tcpheader_atp_v2_0.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_message = message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_message < 7 then
      parent:add_proto_expert_info(omi_aquis_aquisequities_tcpheader_atp_v2_0.experts.msg_length_too_small, "Message of "..size_of_message.." bytes ends inside its Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_message):tvb()
      index = aquis_aquisequities_tcpheader_atp_v2_0.message.dissect(frame, index, packet, parent, size_of_message)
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
function omi_aquis_aquisequities_tcpheader_atp_v2_0.init()
end

-- Dissector for Aquis AquisEquities TcpHeader Atp 2.0
function omi_aquis_aquisequities_tcpheader_atp_v2_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_aquis_aquisequities_tcpheader_atp_v2_0.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_aquis_aquisequities_tcpheader_atp_v2_0, buffer(), omi_aquis_aquisequities_tcpheader_atp_v2_0.description, "("..buffer:len().." Bytes)")
  return aquis_aquisequities_tcpheader_atp_v2_0.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Aquis AquisEquities TcpHeader Atp 2.0 (Tcp)
local function omi_aquis_aquisequities_tcpheader_atp_v2_0_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not aquis_aquisequities_tcpheader_atp_v2_0.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_aquis_aquisequities_tcpheader_atp_v2_0
  omi_aquis_aquisequities_tcpheader_atp_v2_0.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Aquis AquisEquities TcpHeader Atp 2.0
omi_aquis_aquisequities_tcpheader_atp_v2_0:register_heuristic("tcp", omi_aquis_aquisequities_tcpheader_atp_v2_0_tcp_heuristic)

-- Register Aquis AquisEquities TcpHeader Atp 2.0 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_aquis_aquisequities_tcpheader_atp_v2_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Aquis Exchange
--   Version: 2.0
--   Date: Friday, August 1, 2025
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
