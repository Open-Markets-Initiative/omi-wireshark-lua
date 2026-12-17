-----------------------------------------------------------------------
-- Aquis AquisStockExchange TickComma Csv v3.2 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Aquis Exchange
--   Version: 3.2
--   Publication: Tuesday, July 1, 2025
--   Model: Aquis.AquisStockExchange.TickComma.Csv.v3.2
--   Specification: Aquis Stock Exchange Reference Data Specification v3.2.pdf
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

-- Aquis AquisStockExchange TickComma Csv 3.2 Protocol
local omi_aquis_aquisstockexchange_tickcomma_csv_v3_2 = Proto("Omi.Aquis.AquisStockExchange.TickComma.Csv.v3.2", "Aquis AquisStockExchange TickComma Csv 3.2")

-- Protocol table
local aquis_aquisstockexchange_tickcomma_csv_v3_2 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Aquis AquisStockExchange TickComma Csv 3.2 Fields
omi_aquis_aquisstockexchange_tickcomma_csv_v3_2.fields.record_tick = ProtoField.new("Tick", "aquis.aquisstockexchange.tickcomma.csv.v3.2.record.tick", ftypes.STRING, nil, nil)
omi_aquis_aquisstockexchange_tickcomma_csv_v3_2.fields.table_id = ProtoField.new("table_id", "aquis.aquisstockexchange.tickcomma.csv.v3.2.table_id", ftypes.UINT64, nil, nil, nil, "Unique table ID")
omi_aquis_aquisstockexchange_tickcomma_csv_v3_2.fields.name = ProtoField.new("name", "aquis.aquisstockexchange.tickcomma.csv.v3.2.name", ftypes.STRING, nil, nil, nil, "Unique table name")
omi_aquis_aquisstockexchange_tickcomma_csv_v3_2.fields.price = ProtoField.new("price", "aquis.aquisstockexchange.tickcomma.csv.v3.2.price", ftypes.DOUBLE, nil, nil, nil, "Minimum price for tick")
omi_aquis_aquisstockexchange_tickcomma_csv_v3_2.fields.tick = ProtoField.new("tick", "aquis.aquisstockexchange.tickcomma.csv.v3.2.tick", ftypes.DOUBLE, nil, nil, nil, "Tick interval")
omi_aquis_aquisstockexchange_tickcomma_csv_v3_2.fields.header_row = ProtoField.new("Header Row", "aquis.aquisstockexchange.tickcomma.csv.v3.2.headerrow", ftypes.STRING, nil, nil, nil, "The line naming a file's columns, which states the layout its lines are read in")
omi_aquis_aquisstockexchange_tickcomma_csv_v3_2.fields.line_outside_layout = ProtoField.new("Line Outside Layout", "aquis.aquisstockexchange.tickcomma.csv.v3.2.lineoutsidelayout", ftypes.STRING, nil, nil, nil, "A line the layout does not read: no header row, and not the record")

-----------------------------------------------------------------------
-- Declare Dissection Experts
-----------------------------------------------------------------------

-- A line the layout does not read
omi_aquis_aquisstockexchange_tickcomma_csv_v3_2.experts.line_outside_layout = ProtoExpert.new("aquis.aquisstockexchange.tickcomma.csv.v3.2.lineoutsidelayout.expert", "Line Outside Layout", expert.group.MALFORMED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Protocol Primitives
-----------------------------------------------------------------------

-- The readings a field calls with its own traits, and the line being dissected
aquis_aquisstockexchange_tickcomma_csv_v3_2.lines = {}

-- A line split at a delimiter, from an offset: where each field starts, and its length
aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.split = function(offset, delimiter)
  local line = aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.current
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
aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.scan = function(offset, delimiter)
  local line = aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.current
  local at = string.find(line, delimiter, offset + 1, true)
  if at == nil then
    return #line - offset, #line + 1
  end
  return at - 1 - offset, at - 1 + #delimiter
end
-- A decimal's text to a count of places, exactly, as the decimal it is (131.05); nil and why where it
-- has more places than zeros, or more digits than 64 bits hold
aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.places = function(text, places)
  local sign, whole, fraction = string.match(text, "^(%-?)(%d*)%.?(%d*)$")
  if sign == nil or (whole == "" and fraction == "") then
    return nil, "is not a decimal"
  end
  fraction = string.match(fraction, "^(.-)0*$")
  if #fraction > places then
    return nil, "has " .. #fraction .. " decimal places, its field " .. places
  end
  whole = string.match(whole, "^0*(.*)$")
  local digits = string.match(whole .. fraction .. string.rep("0", places - #fraction), "^0*(.*)$")
  if #digits > 19 or (#digits == 19 and digits > "9223372036854775807") then
    return nil, "overflows its field"
  end
  if whole == "" then
    whole = "0"
  end
  local exact = whole
  if fraction ~= "" then
    exact = whole .. "." .. fraction
  end
  if sign == "-" and digits ~= "" then
    exact = "-" .. exact
  end
  return exact
end
-- An unsigned integer's text, exactly, as a UInt64: a Lua number holds 15 digits exactly, and more are
-- held in two parts; nil and why where it is not one
aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.unsigned = function(text)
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

-- table_id
aquis_aquisstockexchange_tickcomma_csv_v3_2.table_id = {}

-- table_id ends at ","
aquis_aquisstockexchange_tickcomma_csv_v3_2.table_id.delimiter = ","
-- table_id is an unsigned integer

-- Display: table_id
aquis_aquisstockexchange_tickcomma_csv_v3_2.table_id.display = function(value)
  return "table_id: "..value
end

-- Dissect: table_id
aquis_aquisstockexchange_tickcomma_csv_v3_2.table_id.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.current then
    return nil, "the line stops before table_id"
  end
  local index = nil
  if length == nil then
    length, index = aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.scan(offset, aquis_aquisstockexchange_tickcomma_csv_v3_2.table_id.delimiter)
  end
  local text = string.sub(aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.current, offset + 1, offset + length)
  local value, failure = aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.unsigned(text)
  if value == nil then
    return nil, "table_id \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_aquis_aquisstockexchange_tickcomma_csv_v3_2.fields.table_id, buffer(offset, length), value, aquis_aquisstockexchange_tickcomma_csv_v3_2.table_id.display(tostring(value)))
  end
  return index
end

-- name
aquis_aquisstockexchange_tickcomma_csv_v3_2.name = {}

-- name ends at ","
aquis_aquisstockexchange_tickcomma_csv_v3_2.name.delimiter = ","
-- name is text in Ascii
aquis_aquisstockexchange_tickcomma_csv_v3_2.name.encoding = ENC_ASCII

-- Display: name
aquis_aquisstockexchange_tickcomma_csv_v3_2.name.display = function(value)
  return "name: "..value
end

-- Dissect: name
aquis_aquisstockexchange_tickcomma_csv_v3_2.name.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.current then
    return nil, "the line stops before name"
  end
  local index = nil
  if length == nil then
    length, index = aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.scan(offset, aquis_aquisstockexchange_tickcomma_csv_v3_2.name.delimiter)
  end
  local text = string.sub(aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_aquis_aquisstockexchange_tickcomma_csv_v3_2.fields.name, buffer(offset, length), text, aquis_aquisstockexchange_tickcomma_csv_v3_2.name.display(text))
  end
  return index
end

-- price
aquis_aquisstockexchange_tickcomma_csv_v3_2.price = {}

-- price ends at ","
aquis_aquisstockexchange_tickcomma_csv_v3_2.price.delimiter = ","
-- price is a decimal of Scale -5: 5 places
aquis_aquisstockexchange_tickcomma_csv_v3_2.price.places = 5

-- Display: price
aquis_aquisstockexchange_tickcomma_csv_v3_2.price.display = function(value)
  return "price: "..value
end

-- Dissect: price
aquis_aquisstockexchange_tickcomma_csv_v3_2.price.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.current then
    return nil, "the line stops before price"
  end
  local index = nil
  if length == nil then
    length, index = aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.scan(offset, aquis_aquisstockexchange_tickcomma_csv_v3_2.price.delimiter)
  end
  local text = string.sub(aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.current, offset + 1, offset + length)
  local exact, failure = aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.places(text, aquis_aquisstockexchange_tickcomma_csv_v3_2.price.places)
  if exact == nil then
    return nil, "price \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_aquis_aquisstockexchange_tickcomma_csv_v3_2.fields.price, buffer(offset, length), tonumber(text), aquis_aquisstockexchange_tickcomma_csv_v3_2.price.display(exact))
  end
  return index
end

-- tick
aquis_aquisstockexchange_tickcomma_csv_v3_2.tick = {}

-- tick ends at ","
aquis_aquisstockexchange_tickcomma_csv_v3_2.tick.delimiter = ","
-- tick is a decimal of Scale -5: 5 places
aquis_aquisstockexchange_tickcomma_csv_v3_2.tick.places = 5

-- Display: tick
aquis_aquisstockexchange_tickcomma_csv_v3_2.tick.display = function(value)
  return "tick: "..value
end

-- Dissect: tick
aquis_aquisstockexchange_tickcomma_csv_v3_2.tick.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.current then
    return nil, "the line stops before tick"
  end
  local index = nil
  if length == nil then
    length, index = aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.scan(offset, aquis_aquisstockexchange_tickcomma_csv_v3_2.tick.delimiter)
  end
  local text = string.sub(aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.current, offset + 1, offset + length)
  local exact, failure = aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.places(text, aquis_aquisstockexchange_tickcomma_csv_v3_2.tick.places)
  if exact == nil then
    return nil, "tick \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_aquis_aquisstockexchange_tickcomma_csv_v3_2.fields.tick, buffer(offset, length), tonumber(text), aquis_aquisstockexchange_tickcomma_csv_v3_2.tick.display(exact))
  end
  return index
end


-----------------------------------------------------------------------
-- Protocol Records
-----------------------------------------------------------------------

-- Tick
aquis_aquisstockexchange_tickcomma_csv_v3_2.record_tick = {}

-- The delimiter every field of Tick ends at, which its line is split at
aquis_aquisstockexchange_tickcomma_csv_v3_2.record_tick.delimiter = ","

-- Dissect Fields: Tick
-- Split: every field of Tick ends at "," and none is quoted, so its line is split once and each field handed its range
aquis_aquisstockexchange_tickcomma_csv_v3_2.record_tick.fields = function(buffer, offset, packet, parent)
  local starts, lengths = aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.split(offset, aquis_aquisstockexchange_tickcomma_csv_v3_2.record_tick.delimiter)
  if #starts > 4 then
    return nil, "Tick: the line has " .. #starts .. " fields, its layout 4"
  end
  local index = nil
  local failure = nil

  -- table_id: field 1
  index, failure = aquis_aquisstockexchange_tickcomma_csv_v3_2.table_id.dissect(buffer, starts[1], packet, parent, lengths[1])
  if failure ~= nil then
    return nil, failure
  end

  -- name: field 2
  index, failure = aquis_aquisstockexchange_tickcomma_csv_v3_2.name.dissect(buffer, starts[2], packet, parent, lengths[2])
  if failure ~= nil then
    return nil, failure
  end

  -- price: field 3
  index, failure = aquis_aquisstockexchange_tickcomma_csv_v3_2.price.dissect(buffer, starts[3], packet, parent, lengths[3])
  if failure ~= nil then
    return nil, failure
  end

  -- tick: field 4
  index, failure = aquis_aquisstockexchange_tickcomma_csv_v3_2.tick.dissect(buffer, starts[4], packet, parent, lengths[4])
  if failure ~= nil then
    return nil, failure
  end

  return #aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.current + 1
end

-- Dissect: Tick
aquis_aquisstockexchange_tickcomma_csv_v3_2.record_tick.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_aquis_aquisstockexchange_tickcomma_csv_v3_2.fields.record_tick, buffer(), "Tick", "Tick")
  return aquis_aquisstockexchange_tickcomma_csv_v3_2.record_tick.fields(buffer, offset, packet, element)
end


-----------------------------------------------------------------------
-- Protocol Lines
-----------------------------------------------------------------------

-- The text between a line's fields, its Packet rule's Delimiter: ","
aquis_aquisstockexchange_tickcomma_csv_v3_2.delimiter = ","

-- The character ending a line, its Packet rule's Terminator: 10
aquis_aquisstockexchange_tickcomma_csv_v3_2.terminator = "\010"

-- The layouts a file states in its header, in model order: the header lines each states
aquis_aquisstockexchange_tickcomma_csv_v3_2.variants = {
  {
    name = "TickComma.v3.2",
    headers = { "table_id,name,price,tick" },
  },
}

-- The layout the file's lines are read by: the one its file handler found, the first where none did
aquis_aquisstockexchange_tickcomma_csv_v3_2.variant = function()
  if aquis_aquisstockexchange_tickcomma_csv_v3_2.file == nil or aquis_aquisstockexchange_tickcomma_csv_v3_2.file.variant == nil then
    return 1
  end
  return aquis_aquisstockexchange_tickcomma_csv_v3_2.file.variant
end

-- A header line: its layout, and its columns
aquis_aquisstockexchange_tickcomma_csv_v3_2.header = function(buffer, packet, parent, variant)
  packet.cols.info = "Header Row"
  local name = aquis_aquisstockexchange_tickcomma_csv_v3_2.variants[variant].name
  local item = parent:add(omi_aquis_aquisstockexchange_tickcomma_csv_v3_2.fields.header_row, buffer(), name, "Header Row: " .. name)
  local starts, lengths = aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.split(0, aquis_aquisstockexchange_tickcomma_csv_v3_2.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Column " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- A line the layout does not read, and why: its fields, as they are
aquis_aquisstockexchange_tickcomma_csv_v3_2.outside = function(buffer, packet, parent, reason)
  packet.cols.info = "Line Outside Layout"
  local item = parent:add(omi_aquis_aquisstockexchange_tickcomma_csv_v3_2.fields.line_outside_layout, buffer(), reason, "Line Outside Layout: " .. reason)
  item:add_proto_expert_info(omi_aquis_aquisstockexchange_tickcomma_csv_v3_2.experts.line_outside_layout, reason)
  local starts, lengths = aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.split(0, aquis_aquisstockexchange_tickcomma_csv_v3_2.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Field " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- Is a line one of the layout's header lines?
aquis_aquisstockexchange_tickcomma_csv_v3_2.headed = function(line, variant)
  for index, header in ipairs(aquis_aquisstockexchange_tickcomma_csv_v3_2.variants[variant].headers) do
    if line == header then
      return true
    end
  end
  return false
end

-- Does a line read as the layout's: a header line, or Tick?
aquis_aquisstockexchange_tickcomma_csv_v3_2.reads = function(buffer, packet, line)
  aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.current = line
  local variant = aquis_aquisstockexchange_tickcomma_csv_v3_2.variant()
  if aquis_aquisstockexchange_tickcomma_csv_v3_2.headed(line, variant) then
    return true
  end
  local index, failure = aquis_aquisstockexchange_tickcomma_csv_v3_2.record_tick.fields(buffer, 0, packet, nil)
  return failure == nil
end

-- Dissect a line: a header line, or Tick, or a line outside the layout
aquis_aquisstockexchange_tickcomma_csv_v3_2.line = function(buffer, packet, parent)
  local line = buffer:raw()
  aquis_aquisstockexchange_tickcomma_csv_v3_2.lines.current = line
  local variant = aquis_aquisstockexchange_tickcomma_csv_v3_2.variant()
  if aquis_aquisstockexchange_tickcomma_csv_v3_2.headed(line, variant) then
    return aquis_aquisstockexchange_tickcomma_csv_v3_2.header(buffer, packet, parent, variant)
  end

  -- read first with no tree, so a line the layout does not read is shown whole
  local index, failure = aquis_aquisstockexchange_tickcomma_csv_v3_2.record_tick.fields(buffer, 0, packet, nil)
  if failure ~= nil then
    return aquis_aquisstockexchange_tickcomma_csv_v3_2.outside(buffer, packet, parent, failure)
  end

  packet.cols.info = "Tick"
  aquis_aquisstockexchange_tickcomma_csv_v3_2.record_tick.dissect(buffer, 0, packet, parent)
end
-- Dissect Aquis AquisStockExchange TickComma Csv 3.2
function omi_aquis_aquisstockexchange_tickcomma_csv_v3_2.dissector(buffer, packet, parent)
  packet.cols.protocol = omi_aquis_aquisstockexchange_tickcomma_csv_v3_2.name

  local protocol = parent:add(omi_aquis_aquisstockexchange_tickcomma_csv_v3_2, buffer(), omi_aquis_aquisstockexchange_tickcomma_csv_v3_2.description, "(" .. buffer:len() .. " Bytes)")
  return aquis_aquisstockexchange_tickcomma_csv_v3_2.line(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- File Lines
-----------------------------------------------------------------------

-- A file's line, the one at an offset or with none the next, to the terminator: its offset, its text,
-- and its frame's time. The file is read a block at a time, the block kept in the capture's private
-- table; a line read again reads a block of its own
aquis_aquisstockexchange_tickcomma_csv_v3_2.read = function(file, capture, offset)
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
    local ends = string.find(block.data, aquis_aquisstockexchange_tickcomma_csv_v3_2.terminator, block.at, true)
    if ends ~= nil then
      start = block.offset + block.at - 1
      line = string.sub(block.data, block.at, ends - 1)
      block.at = ends + #aquis_aquisstockexchange_tickcomma_csv_v3_2.terminator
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
aquis_aquisstockexchange_tickcomma_csv_v3_2.file = {}

-- Exported pdu tags each frame starts with: the dissector it is for, then the end of the tags
aquis_aquisstockexchange_tickcomma_csv_v3_2.file.prefix = "\000\012\000\048omi.aquis.aquisstockexchange.tickcomma.csv.v3.2\000\000\000\000\000"

-- The text a file of each layout starts with
aquis_aquisstockexchange_tickcomma_csv_v3_2.file.signatures = {
  "table_id,name,price,tick\010",
}

-- The layout a file's first bytes are the signature of, or nil for a file of no layout
aquis_aquisstockexchange_tickcomma_csv_v3_2.file.layout = function(file)
  local first = file:read(25)
  if first == nil then
    return nil
  end
  for index, signature in ipairs(aquis_aquisstockexchange_tickcomma_csv_v3_2.file.signatures) do
    if first:sub(1, #signature) == signature then
      return index
    end
  end
  return nil
end

-- A record read into a frame, the one at an offset or with none the next: its offset, nil at the end of the file
aquis_aquisstockexchange_tickcomma_csv_v3_2.file.frame = function(file, capture, frame, offset)
  local at, data, seconds, nanoseconds = aquis_aquisstockexchange_tickcomma_csv_v3_2.read(file, capture, offset)
  if at == nil then
    return nil
  end
  data = aquis_aquisstockexchange_tickcomma_csv_v3_2.file.prefix .. data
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

-- Aquis AquisStockExchange TickComma Csv 3.2 (Omi) file handler: a magic number reader, its signatures the magic
aquis_aquisstockexchange_tickcomma_csv_v3_2.file.handler = FileHandler.new("Aquis AquisStockExchange TickComma Csv 3.2 (Omi)", "omi_aquis_aquisstockexchange_tickcomma_csv_v3_2", "Aquis AquisStockExchange TickComma Csv 3.2 (Omi) file", "rm")

-- A file of a layout is this protocol's; read from its start, so its first line is the first frame
aquis_aquisstockexchange_tickcomma_csv_v3_2.file.handler.read_open = function(file, capture)
  local layout = aquis_aquisstockexchange_tickcomma_csv_v3_2.file.layout(file)
  if layout == nil then
    return false
  end
  aquis_aquisstockexchange_tickcomma_csv_v3_2.file.variant = layout
  file:seek("set", 0)
  capture.private_table = {}
  capture.encap = wtap_encaps.WIRESHARK_UPPER_PDU
  capture.time_precision = wtap_tsprecs.NSEC
  return true
end

-- The next record, returning its offset in the file
aquis_aquisstockexchange_tickcomma_csv_v3_2.file.handler.read = function(file, capture, frame)
  local offset = aquis_aquisstockexchange_tickcomma_csv_v3_2.file.frame(file, capture, frame, nil)
  if offset == nil then
    return false
  end
  return offset
end

-- The record at an offset read before
aquis_aquisstockexchange_tickcomma_csv_v3_2.file.handler.seek_read = function(file, capture, frame, offset)
  return aquis_aquisstockexchange_tickcomma_csv_v3_2.file.frame(file, capture, frame, offset) ~= nil
end

-- Nothing is held open beyond the file Wireshark closes
aquis_aquisstockexchange_tickcomma_csv_v3_2.file.handler.read_close = function(file, capture)
  return true
end

aquis_aquisstockexchange_tickcomma_csv_v3_2.file.handler.seq_read_close = function(file, capture)
  return true
end

-- Register Aquis AquisStockExchange TickComma Csv 3.2 (Omi) files
register_filehandler(aquis_aquisstockexchange_tickcomma_csv_v3_2.file.handler)
