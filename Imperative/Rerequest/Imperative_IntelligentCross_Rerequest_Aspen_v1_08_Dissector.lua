-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Imperative IntelligentCross Rerequest Aspen 1.08 Protocol
local omi_imperative_intelligentcross_rerequest_aspen_v1_08 = Proto("Omi.Imperative.IntelligentCross.Rerequest.Aspen.v1.08", "Imperative IntelligentCross Rerequest Aspen 1.08")

-- Protocol table
local imperative_intelligentcross_rerequest_aspen_v1_08 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Imperative IntelligentCross Rerequest Aspen 1.08 Fields
omi_imperative_intelligentcross_rerequest_aspen_v1_08.fields.count = ProtoField.new("Count", "imperative.intelligentcross.rerequest.aspen.v1.08.count", ftypes.UINT16, nil, nil, nil, "Number of messages requested")
omi_imperative_intelligentcross_rerequest_aspen_v1_08.fields.feed_identifier = ProtoField.new("Feed Identifier", "imperative.intelligentcross.rerequest.aspen.v1.08.feedidentifier", ftypes.STRING, nil, nil, nil, "Must match Feed Identifier of rerequest server")
omi_imperative_intelligentcross_rerequest_aspen_v1_08.fields.market_day_identifier = ProtoField.new("Market Day Identifier", "imperative.intelligentcross.rerequest.aspen.v1.08.marketdayidentifier", ftypes.UINT32, nil, nil, nil, "Must match current Market Day Identifier")
omi_imperative_intelligentcross_rerequest_aspen_v1_08.fields.sequence = ProtoField.new("Sequence", "imperative.intelligentcross.rerequest.aspen.v1.08.sequence", ftypes.UINT64, nil, nil, nil, "Sequence number for the first requested message")

-- Imperative IntelligentCross Rerequest Aspen 1.08 Framing
omi_imperative_intelligentcross_rerequest_aspen_v1_08.fields.rerequest_packet = ProtoField.new("Rerequest Packet", "imperative.intelligentcross.rerequest.aspen.v1.08.rerequestpacket", ftypes.STRING, nil, nil, nil, "Udp rerequest for missed IQX messages")

-- Imperative IntelligentCross Rerequest 1.08 Session Messages
omi_imperative_intelligentcross_rerequest_aspen_v1_08.fields.rerequest_packet = ProtoField.new("Rerequest Packet", "imperative.intelligentcross.rerequest.aspen.v1.08.rerequestpacket", ftypes.STRING, nil, nil, nil, "Udp rerequest for missed IQX messages")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_imperative_intelligentcross_rerequest_aspen_v1_08.experts.not_a_number = ProtoExpert.new("imperative.intelligentcross.rerequest.aspen.v1.08.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Imperative IntelligentCross Rerequest Aspen 1.08 Element Dissection Options
show.session_messages = true

-- Register Imperative IntelligentCross Rerequest Aspen 1.08 Show Options
omi_imperative_intelligentcross_rerequest_aspen_v1_08.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")

-- Handle changed preferences
function omi_imperative_intelligentcross_rerequest_aspen_v1_08.prefs_changed()

  -- Check if preferences have changed
  if show.session_messages ~= omi_imperative_intelligentcross_rerequest_aspen_v1_08.prefs.show_session_messages then
    show.session_messages = omi_imperative_intelligentcross_rerequest_aspen_v1_08.prefs.show_session_messages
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
-- Imperative IntelligentCross Rerequest Aspen 1.08 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Count: Number of messages requested

imperative_intelligentcross_rerequest_aspen_v1_08.count = {}

-- Size: Count
imperative_intelligentcross_rerequest_aspen_v1_08.count.size = 2

-- Parse: Count
imperative_intelligentcross_rerequest_aspen_v1_08.count.parse = TvbRange.le_uint

-- Display: Count
imperative_intelligentcross_rerequest_aspen_v1_08.count.display = function(value)
  return "Count: "..value
end

-- Dissect: Count
imperative_intelligentcross_rerequest_aspen_v1_08.count.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_rerequest_aspen_v1_08.count.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_rerequest_aspen_v1_08.count.parse(range)
  local display = imperative_intelligentcross_rerequest_aspen_v1_08.count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_rerequest_aspen_v1_08.fields.count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Feed Identifier: Must match Feed Identifier of rerequest server

imperative_intelligentcross_rerequest_aspen_v1_08.feed_identifier = {}

-- Size: Feed Identifier
imperative_intelligentcross_rerequest_aspen_v1_08.feed_identifier.size = 1

-- Parse: Feed Identifier
imperative_intelligentcross_rerequest_aspen_v1_08.feed_identifier.parse = TvbRange.string

-- Display: Feed Identifier
imperative_intelligentcross_rerequest_aspen_v1_08.feed_identifier.display = function(value)
  return "Feed Identifier: "..value
end

-- Dissect: Feed Identifier
imperative_intelligentcross_rerequest_aspen_v1_08.feed_identifier.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_rerequest_aspen_v1_08.feed_identifier.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_rerequest_aspen_v1_08.feed_identifier.parse(range)
  local display = imperative_intelligentcross_rerequest_aspen_v1_08.feed_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_rerequest_aspen_v1_08.fields.feed_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Day Identifier: Must match current Market Day Identifier

imperative_intelligentcross_rerequest_aspen_v1_08.market_day_identifier = {}

-- Size: Market Day Identifier
imperative_intelligentcross_rerequest_aspen_v1_08.market_day_identifier.size = 9

-- Display: Market Day Identifier
imperative_intelligentcross_rerequest_aspen_v1_08.market_day_identifier.display = function(value)
  return "Market Day Identifier: "..value
end

-- Dissect: Market Day Identifier
imperative_intelligentcross_rerequest_aspen_v1_08.market_day_identifier.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_rerequest_aspen_v1_08.market_day_identifier.size
  local range = buffer(offset, length)
  local value = tonumber(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = 0
    tree.add(parent, omi_imperative_intelligentcross_rerequest_aspen_v1_08.fields.market_day_identifier, range, value, "Market Day Identifier: No Value")
    return offset + length, value
  end

  if value == nil then
    value = 0
    local item = tree.add(parent, omi_imperative_intelligentcross_rerequest_aspen_v1_08.fields.market_day_identifier, range, value, "Market Day Identifier: Not Applicable")
    item:add_proto_expert_info(omi_imperative_intelligentcross_rerequest_aspen_v1_08.experts.not_a_number, "Market Day Identifier is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = imperative_intelligentcross_rerequest_aspen_v1_08.market_day_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_rerequest_aspen_v1_08.fields.market_day_identifier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Sequence number for the first requested message

imperative_intelligentcross_rerequest_aspen_v1_08.sequence = {}

-- Size: Sequence
imperative_intelligentcross_rerequest_aspen_v1_08.sequence.size = 8

-- Parse: Sequence
imperative_intelligentcross_rerequest_aspen_v1_08.sequence.parse = TvbRange.le_uint64

-- Display: Sequence
imperative_intelligentcross_rerequest_aspen_v1_08.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
imperative_intelligentcross_rerequest_aspen_v1_08.sequence.dissect = function(buffer, offset, packet, parent)
  local length = imperative_intelligentcross_rerequest_aspen_v1_08.sequence.size
  local range = buffer(offset, length)
  local value = imperative_intelligentcross_rerequest_aspen_v1_08.sequence.parse(range)
  local display = imperative_intelligentcross_rerequest_aspen_v1_08.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_imperative_intelligentcross_rerequest_aspen_v1_08.fields.sequence, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Imperative IntelligentCross Rerequest Aspen 1.08
-----------------------------------------------------------------------

-- ***********************************************************************
-- Rerequest Packet: Udp rerequest for missed IQX messages

imperative_intelligentcross_rerequest_aspen_v1_08.rerequest_packet = {}

-- Verify required size of Udp packet
imperative_intelligentcross_rerequest_aspen_v1_08.rerequest_packet.requiredsize = function(buffer)
  return buffer:len() >= imperative_intelligentcross_rerequest_aspen_v1_08.market_day_identifier.size + imperative_intelligentcross_rerequest_aspen_v1_08.feed_identifier.size + imperative_intelligentcross_rerequest_aspen_v1_08.sequence.size + imperative_intelligentcross_rerequest_aspen_v1_08.count.size
end

-- Dissect Rerequest Packet
imperative_intelligentcross_rerequest_aspen_v1_08.rerequest_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Market Day Identifier: Number
  index, market_day_identifier = imperative_intelligentcross_rerequest_aspen_v1_08.market_day_identifier.dissect(buffer, index, packet, parent)

  -- Feed Identifier: Alpha
  index, feed_identifier = imperative_intelligentcross_rerequest_aspen_v1_08.feed_identifier.dissect(buffer, index, packet, parent)

  -- Sequence: Integer
  index, sequence = imperative_intelligentcross_rerequest_aspen_v1_08.sequence.dissect(buffer, index, packet, parent)

  -- Count: Integer
  index, count = imperative_intelligentcross_rerequest_aspen_v1_08.count.dissect(buffer, index, packet, parent)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_imperative_intelligentcross_rerequest_aspen_v1_08.init()
end

-- Dissector for Imperative IntelligentCross Rerequest Aspen 1.08
function omi_imperative_intelligentcross_rerequest_aspen_v1_08.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_imperative_intelligentcross_rerequest_aspen_v1_08.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_imperative_intelligentcross_rerequest_aspen_v1_08, buffer(), omi_imperative_intelligentcross_rerequest_aspen_v1_08.description, "("..buffer:len().." Bytes)")
  return imperative_intelligentcross_rerequest_aspen_v1_08.rerequest_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Imperative IntelligentCross Rerequest Aspen 1.08 (Udp)
local function omi_imperative_intelligentcross_rerequest_aspen_v1_08_udp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not imperative_intelligentcross_rerequest_aspen_v1_08.rerequest_packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_imperative_intelligentcross_rerequest_aspen_v1_08
  omi_imperative_intelligentcross_rerequest_aspen_v1_08.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Imperative IntelligentCross Rerequest Aspen 1.08
omi_imperative_intelligentcross_rerequest_aspen_v1_08:register_heuristic("udp", omi_imperative_intelligentcross_rerequest_aspen_v1_08_udp_initiator_heuristic)

-- Register Imperative IntelligentCross Rerequest Aspen 1.08 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_imperative_intelligentcross_rerequest_aspen_v1_08)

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
