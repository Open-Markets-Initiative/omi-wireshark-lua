-----------------------------------------------------------------------
-- NseIndia NseFo ClientPositionLimit Csv v2026.12.17 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: National Stock Exchange of India Ltd
--   Version: 2026.12.17
--   Publication: Thursday, December 17, 2026
--   Model: NseIndia.NseFo.ClientPositionLimit.Csv.v2026.12.17
--
-- Script:
--   Compiler: 2.0
--   License: GPL-2.0-or-later
--   Authors: Omi Developers
--
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify.
--
-- This dissector code is contributed to The Open Markets Initiative under
-- the license noted above.
--   https://openmarketsinitiative.com
--
-- Copyright (c) 2026 Scaled Sources LLC.
--   https://www.scaledsources.com
--
-----------------------------------------------------------------------

-- NseIndia NseFo ClientPositionLimit Csv 2026.12.17 Protocol
local omi_nseindia_nsefo_clientpositionlimit_csv_v2026_12_17 = Proto("Omi.NseIndia.NseFo.ClientPositionLimit.Csv.v2026.12.17", "NseIndia NseFo ClientPositionLimit Csv 2026.12.17")

-- Protocol table
local nseindia_nsefo_clientpositionlimit_csv_v2026_12_17 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- NseIndia NseFo ClientPositionLimit Csv 2026.12.17 Fields
omi_nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.fields.record_client_position_limit = ProtoField.new("Client Position Limit", "nseindia.nsefo.clientpositionlimit.csv.v2026.12.17.record.clientpositionlimit", ftypes.STRING, nil, nil)
omi_nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.fields.symbol = ProtoField.new("SYMBOL", "nseindia.nsefo.clientpositionlimit.csv.v2026.12.17.symbol", ftypes.STRING, nil, nil, nil, "The stock")
omi_nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.fields.client_limit = ProtoField.new("CLIENT_LIMIT", "nseindia.nsefo.clientpositionlimit.csv.v2026.12.17.client_limit", ftypes.UINT64, nil, nil, nil, "The most a client may hold")
omi_nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.fields.exchange = ProtoField.new("EXCHANGE", "nseindia.nsefo.clientpositionlimit.csv.v2026.12.17.exchange", ftypes.STRING, nil, nil, nil, "The exchange the limit is stated for")
omi_nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.fields.header_row = ProtoField.new("Header Row", "nseindia.nsefo.clientpositionlimit.csv.v2026.12.17.headerrow", ftypes.STRING, nil, nil, nil, "The line naming a file's columns, which states the layout its lines are read in")
omi_nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.fields.line_outside_layout = ProtoField.new("Line Outside Layout", "nseindia.nsefo.clientpositionlimit.csv.v2026.12.17.lineoutsidelayout", ftypes.STRING, nil, nil, nil, "A line the layout does not read: no header row, and not the record")

-----------------------------------------------------------------------
-- Declare Dissection Experts
-----------------------------------------------------------------------

-- A line the layout does not read
omi_nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.experts.line_outside_layout = ProtoExpert.new("nseindia.nsefo.clientpositionlimit.csv.v2026.12.17.lineoutsidelayout.expert", "Line Outside Layout", expert.group.MALFORMED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Protocol Primitives
-----------------------------------------------------------------------

-- The readings a field calls with its own traits, and the line being dissected
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines = {}

-- A line split at a delimiter, from an offset: where each field starts, and its length
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.split = function(offset, delimiter)
  local line = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.current
  local starts = {}
  local lengths = {}
  local start = offset + 1
  while true do
    local at = string.find(line, delimiter, start, true)
    if at == nil then
      starts[#starts + 1] = start - 1
      lengths[#lengths + 1] = #line - start + 1
      return starts, lengths
    end
    starts[#starts + 1] = start - 1
    lengths[#lengths + 1] = at - start
    start = at + #delimiter
  end
end
-- A field's length from an offset to a delimiter, and the offset after it; to the line's end where
-- none follows, the offset then past the line
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.scan = function(offset, delimiter)
  local line = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.current
  local at = string.find(line, delimiter, offset + 1, true)
  if at == nil then
    return #line - offset, #line + 1
  end
  return at - 1 - offset, at - 1 + #delimiter
end
-- An unsigned integer's text, exactly, as a UInt64: a Lua number holds 15 digits exactly, and more are
-- held in two parts; nil and why where it is not one
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.unsigned = function(text)
  if string.find(text, "^%d+$") == nil then
    return nil, "is not an unsigned integer"
  end
  local digits = string.match(text, "^0*(%d.*)$")
  if #digits <= 15 then
    return UInt64(tonumber(digits))
  end
  if #digits > 20 or (#digits == 20 and digits > "18446744073709551615") then
    return nil, "overflows its field"
  end
  return UInt64(tonumber(string.sub(digits, 1, #digits - 9))) * 1000000000 + tonumber(string.sub(digits, #digits - 8))
end

-----------------------------------------------------------------------
-- Protocol Fields
-----------------------------------------------------------------------

-- SYMBOL
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.symbol = {}

-- SYMBOL ends at ","
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.symbol.delimiter = ","
-- SYMBOL is text in Ascii
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.symbol.encoding = ENC_ASCII

-- Display: SYMBOL
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.symbol.display = function(value)
  return "SYMBOL: "..value
end

-- Dissect: SYMBOL
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.symbol.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.current then
    return nil, "the line stops before SYMBOL"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.scan(offset, nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.symbol.delimiter)
  end
  local text = string.sub(nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.fields.symbol, buffer(offset, length), text, nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.symbol.display(text))
  end
  return index
end

-- CLIENT_LIMIT
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.client_limit = {}

-- CLIENT_LIMIT ends at ","
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.client_limit.delimiter = ","
-- CLIENT_LIMIT is an unsigned integer

-- Display: CLIENT_LIMIT
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.client_limit.display = function(value)
  return "CLIENT_LIMIT: "..value
end

-- Dissect: CLIENT_LIMIT
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.client_limit.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.current then
    return nil, "the line stops before CLIENT_LIMIT"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.scan(offset, nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.client_limit.delimiter)
  end
  local text = string.sub(nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.unsigned(text)
  if value == nil then
    return nil, "CLIENT_LIMIT \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.fields.client_limit, buffer(offset, length), value, nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.client_limit.display(tostring(value)))
  end
  return index
end

-- EXCHANGE
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.exchange = {}

-- EXCHANGE ends at ","
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.exchange.delimiter = ","
-- EXCHANGE is text in Ascii
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.exchange.encoding = ENC_ASCII

-- Display: EXCHANGE
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.exchange.labels = {
  ["NSE"] = "EXCHANGE: Nse (NSE)",
  ["BSE"] = "EXCHANGE: Bse (BSE)",
  ["MSEI"] = "EXCHANGE: Msei (MSEI)",
}

nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.exchange.display = function(value)
  return nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.exchange.labels[value] or "EXCHANGE: Unknown("..value..")"
end

-- Dissect: EXCHANGE
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.exchange.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.current then
    return nil, "the line stops before EXCHANGE"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.scan(offset, nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.exchange.delimiter)
  end
  local text = string.sub(nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.fields.exchange, buffer(offset, length), text, nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.exchange.display(text))
  end
  return index
end


-----------------------------------------------------------------------
-- Protocol Records
-----------------------------------------------------------------------

-- Client Position Limit
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.record_client_position_limit = {}

-- The delimiter every field of Client Position Limit ends at, which its line is split at
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.record_client_position_limit.delimiter = ","

-- Dissect Fields: Client Position Limit
-- Split: every field of Client Position Limit ends at "," and none is quoted, so its line is split once and each field handed its range
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.record_client_position_limit.fields = function(buffer, offset, packet, parent)
  local starts, lengths = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.split(offset, nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.record_client_position_limit.delimiter)
  if #starts > 3 then
    return nil, "Client Position Limit: the line has " .. #starts .. " fields, its layout 3"
  end
  local index = nil
  local failure = nil

  -- SYMBOL: field 1
  index, failure = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.symbol.dissect(buffer, starts[1], packet, parent, lengths[1])
  if failure ~= nil then
    return nil, failure
  end

  -- CLIENT_LIMIT: field 2
  index, failure = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.client_limit.dissect(buffer, starts[2], packet, parent, lengths[2])
  if failure ~= nil then
    return nil, failure
  end

  -- EXCHANGE: field 3
  index, failure = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.exchange.dissect(buffer, starts[3], packet, parent, lengths[3])
  if failure ~= nil then
    return nil, failure
  end

  return #nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.current + 1
end

-- Dissect: Client Position Limit
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.record_client_position_limit.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.fields.record_client_position_limit, buffer(), "Client Position Limit", "Client Position Limit")
  return nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.record_client_position_limit.fields(buffer, offset, packet, element)
end


-----------------------------------------------------------------------
-- Protocol Lines
-----------------------------------------------------------------------

-- The text between a line's fields, its Packet rule's Delimiter: ","
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.delimiter = ","

-- The character ending a line, its Packet rule's Terminator: 10
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.terminator = "\010"

-- The layouts a file states in its header, in model order: the header lines each states
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.variants = {
  {
    name = "ClientPositionLimit.v2026.12.17",
    headers = { "SYMBOL,CLIENT_LIMIT,EXCHANGE" },
  },
}

-- The layout the file's lines are read by: the one its file handler found, the first where none did
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.variant = function()
  if nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file == nil or nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file.variant == nil then
    return 1
  end
  return nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file.variant
end

-- A header line: its layout, and its columns
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.header = function(buffer, packet, parent, variant)
  packet.cols.info = "Header Row"
  local name = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.variants[variant].name
  local item = parent:add(omi_nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.fields.header_row, buffer(), name, "Header Row: " .. name)
  local starts, lengths = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.split(0, nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Column " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- A line the layout does not read, and why: its fields, as they are
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.outside = function(buffer, packet, parent, reason)
  packet.cols.info = "Line Outside Layout"
  local item = parent:add(omi_nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.fields.line_outside_layout, buffer(), reason, "Line Outside Layout: " .. reason)
  item:add_proto_expert_info(omi_nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.experts.line_outside_layout, reason)
  local starts, lengths = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.split(0, nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Field " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- Is a line one of the layout's header lines?
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.headed = function(line, variant)
  for index, header in ipairs(nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.variants[variant].headers) do
    if line == header then
      return true
    end
  end
  return false
end

-- Does a line read as the layout's: a header line, or Client Position Limit?
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.reads = function(buffer, packet, line)
  nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.current = line
  local variant = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.variant()
  if nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.headed(line, variant) then
    return true
  end
  local index, failure = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.record_client_position_limit.fields(buffer, 0, packet, nil)
  return failure == nil
end

-- Dissect a line: a header line, or Client Position Limit, or a line outside the layout
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.line = function(buffer, packet, parent)
  local line = buffer:raw()
  nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.lines.current = line
  local variant = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.variant()
  if nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.headed(line, variant) then
    return nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.header(buffer, packet, parent, variant)
  end

  -- read first with no tree, so a line the layout does not read is shown whole
  local index, failure = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.record_client_position_limit.fields(buffer, 0, packet, nil)
  if failure ~= nil then
    return nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.outside(buffer, packet, parent, failure)
  end

  packet.cols.info = "Client Position Limit"
  nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.record_client_position_limit.dissect(buffer, 0, packet, parent)
end
-- Dissect NseIndia NseFo ClientPositionLimit Csv 2026.12.17
function omi_nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.dissector(buffer, packet, parent)
  packet.cols.protocol = omi_nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.name

  local protocol = parent:add(omi_nseindia_nsefo_clientpositionlimit_csv_v2026_12_17, buffer(), omi_nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.description, "(" .. buffer:len() .. " Bytes)")
  return nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.line(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- File Lines
-----------------------------------------------------------------------

-- A file's line, the one at an offset or with none the next, to the terminator: its offset, its text,
-- and its frame's time. The file is read a block at a time, the block kept in the capture's private
-- table; a line read again reads a block of its own
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.read = function(file, capture, offset)
  local block = capture.private_table
  if offset ~= nil then
    file:seek("set", offset)
    block = { data = "", at = 1, offset = offset }
  elseif block.data == nil then
    block.data = ""
    block.at = 1
    block.offset = 0
  end
  local start = nil
  local line = nil
  while line == nil do
    local ends = string.find(block.data, nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.terminator, block.at, true)
    if ends ~= nil then
      start = block.offset + block.at - 1
      line = string.sub(block.data, block.at, ends - 1)
      block.at = ends + #nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.terminator
    else
      local more = file:read(65536)
      if more == nil or #more == 0 then
        if block.at > #block.data then
          return nil
        end
        start = block.offset + block.at - 1
        line = string.sub(block.data, block.at)
        block.at = #block.data + 1
      else
        block.offset = block.offset + block.at - 1
        block.data = string.sub(block.data, block.at) .. more
        block.at = 1
      end
    end
  end
  -- the record states no time a line is split to, so its frame has none
  return start, line
end

-----------------------------------------------------------------------
-- File Handler
-----------------------------------------------------------------------

-- File handler state
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file = {}

-- Exported pdu tags each frame starts with: the dissector it is for, then the end of the tags
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file.prefix = "\000\012\000\056omi.nseindia.nsefo.clientpositionlimit.csv.v2026.12.17\000\000\000\000\000\000"

-- The text a file of each layout starts with
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file.signatures = {
  "SYMBOL,CLIENT_LIMIT,EXCHANGE\010",
}

-- The layout a file's first bytes are the signature of, or nil for a file of no layout
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file.layout = function(file)
  local first = file:read(29)
  if first == nil then
    return nil
  end
  for index, signature in ipairs(nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file.signatures) do
    if first:sub(1, #signature) == signature then
      return index
    end
  end
  return nil
end

-- A record read into a frame, the one at an offset or with none the next: its offset, nil at the end of the file
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file.frame = function(file, capture, frame, offset)
  local at, data, seconds, nanoseconds = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.read(file, capture, offset)
  if at == nil then
    return nil
  end
  data = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file.prefix .. data
  frame.rec_type = wtap_rec_types.PACKET
  frame.captured_length = #data
  frame.original_length = #data
  frame.flags = wtap_presence_flags.CAP_LEN
  if seconds ~= nil then
    frame.time = NSTime(seconds, nanoseconds)
    frame.flags = wtap_presence_flags.TS + wtap_presence_flags.CAP_LEN
  end
  frame.data = data
  return at
end

-- NseIndia NseFo ClientPositionLimit Csv 2026.12.17 (Omi) file handler: a magic number reader, its signatures the magic
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file.handler = FileHandler.new("NseIndia NseFo ClientPositionLimit Csv 2026.12.17 (Omi)", "omi_nseindia_nsefo_clientpositionlimit_csv_v2026_12_17", "NseIndia NseFo ClientPositionLimit Csv 2026.12.17 (Omi) file", "rm")

-- A file of a layout is this protocol's; read from its start, so its first line is the first frame
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file.handler.read_open = function(file, capture)
  local layout = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file.layout(file)
  if layout == nil then
    return false
  end
  nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file.variant = layout
  file:seek("set", 0)
  capture.private_table = {}
  capture.encap = wtap_encaps.WIRESHARK_UPPER_PDU
  capture.time_precision = wtap_tsprecs.NSEC
  return true
end

-- The next record, returning its offset in the file
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file.handler.read = function(file, capture, frame)
  local offset = nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file.frame(file, capture, frame, nil)
  if offset == nil then
    return false
  end
  return offset
end

-- The record at an offset read before
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file.handler.seek_read = function(file, capture, frame, offset)
  return nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file.frame(file, capture, frame, offset) ~= nil
end

-- Nothing is held open beyond the file Wireshark closes
nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file.handler.read_close = function(file, capture)
  return true
end

nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file.handler.seq_read_close = function(file, capture)
  return true
end

-- Register NseIndia NseFo ClientPositionLimit Csv 2026.12.17 (Omi) files
register_filehandler(nseindia_nsefo_clientpositionlimit_csv_v2026_12_17.file.handler)
