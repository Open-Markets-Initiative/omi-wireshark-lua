-----------------------------------------------------------------------
-- NseIndia NseFo SymbolMargin Csv v2026.12.17 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: National Stock Exchange of India Ltd
--   Version: 2026.12.17
--   Publication: Thursday, December 17, 2026
--   Model: NseIndia.NseFo.SymbolMargin.Csv.v2026.12.17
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

-- NseIndia NseFo SymbolMargin Csv 2026.12.17 Protocol
local omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17 = Proto("Omi.NseIndia.NseFo.SymbolMargin.Csv.v2026.12.17", "NseIndia NseFo SymbolMargin Csv 2026.12.17")

-- Protocol table
local nseindia_nsefo_symbolmargin_csv_v2026_12_17 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- NseIndia NseFo SymbolMargin Csv 2026.12.17 Fields
omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.fields.record_symbol_margin = ProtoField.new("Symbol Margin", "nseindia.nsefo.symbolmargin.csv.v2026.12.17.record.symbolmargin", ftypes.STRING, nil, nil)
omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.fields.sr_no = ProtoField.new("Sr No.", "nseindia.nsefo.symbolmargin.csv.v2026.12.17.srno", ftypes.UINT64, nil, nil, nil, "The line's number, from 1")
omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.fields.symbol = ProtoField.new("Symbol", "nseindia.nsefo.symbolmargin.csv.v2026.12.17.symbol", ftypes.STRING, nil, nil, nil, "The stock")
omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.fields.instrument_type = ProtoField.new("Instrument Type", "nseindia.nsefo.symbolmargin.csv.v2026.12.17.instrumenttype", ftypes.STRING, nil, nil, nil, "Which contracts of the stock the line is for")
omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.fields.normal_elm_margin = ProtoField.new("Normal ELM Margin%", "nseindia.nsefo.symbolmargin.csv.v2026.12.17.normalelmmargin", ftypes.DOUBLE, nil, nil, nil, "The normal extreme loss margin, in percent")
omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.fields.additional_elm_for_trade_date = ProtoField.new("Additional ELM% for Trade Date", "nseindia.nsefo.symbolmargin.csv.v2026.12.17.additionalelmfortradedate", ftypes.DOUBLE, nil, nil, nil, "The extreme loss margin added for the trade date, in percent")
omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.fields.total_applicable_elm = ProtoField.new("Total applicable ELM%", "nseindia.nsefo.symbolmargin.csv.v2026.12.17.totalapplicableelm", ftypes.DOUBLE, nil, nil, nil, "The normal and the additional margin together, in percent")
omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.fields.header_row = ProtoField.new("Header Row", "nseindia.nsefo.symbolmargin.csv.v2026.12.17.headerrow", ftypes.STRING, nil, nil, nil, "The line naming a file's columns, which states the layout its lines are read in")
omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.fields.line_outside_layout = ProtoField.new("Line Outside Layout", "nseindia.nsefo.symbolmargin.csv.v2026.12.17.lineoutsidelayout", ftypes.STRING, nil, nil, nil, "A line the layout does not read: no header row, and not the record")

-----------------------------------------------------------------------
-- Declare Dissection Experts
-----------------------------------------------------------------------

-- A line the layout does not read
omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.experts.line_outside_layout = ProtoExpert.new("nseindia.nsefo.symbolmargin.csv.v2026.12.17.lineoutsidelayout.expert", "Line Outside Layout", expert.group.MALFORMED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Protocol Primitives
-----------------------------------------------------------------------

-- The readings a field calls with its own traits, and the line being dissected
nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines = {}

-- A line split at a delimiter, from an offset: where each field starts, and its length
nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.split = function(offset, delimiter)
  local line = nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.current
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
nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.scan = function(offset, delimiter)
  local line = nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.current
  local at = string.find(line, delimiter, offset + 1, true)
  if at == nil then
    return #line - offset, #line + 1
  end
  return at - 1 - offset, at - 1 + #delimiter
end
-- A decimal's text to a count of places, exactly, as the decimal it is (131.05); nil and why where it
-- has more places than zeros, or more digits than 64 bits hold
nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.places = function(text, places)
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
nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.unsigned = function(text)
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

-- Sr No.
nseindia_nsefo_symbolmargin_csv_v2026_12_17.sr_no = {}

-- Sr No. ends at ","
nseindia_nsefo_symbolmargin_csv_v2026_12_17.sr_no.delimiter = ","
-- Sr No. is an unsigned integer

-- Display: Sr No.
nseindia_nsefo_symbolmargin_csv_v2026_12_17.sr_no.display = function(value)
  return "Sr No.: "..value
end

-- Dissect: Sr No.
nseindia_nsefo_symbolmargin_csv_v2026_12_17.sr_no.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.current then
    return nil, "the line stops before Sr No."
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.scan(offset, nseindia_nsefo_symbolmargin_csv_v2026_12_17.sr_no.delimiter)
  end
  local text = string.sub(nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.unsigned(text)
  if value == nil then
    return nil, "Sr No. \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.fields.sr_no, buffer(offset, length), value, nseindia_nsefo_symbolmargin_csv_v2026_12_17.sr_no.display(tostring(value)))
  end
  return index
end

-- Symbol
nseindia_nsefo_symbolmargin_csv_v2026_12_17.symbol = {}

-- Symbol ends at ","
nseindia_nsefo_symbolmargin_csv_v2026_12_17.symbol.delimiter = ","
-- Symbol is text in Ascii
nseindia_nsefo_symbolmargin_csv_v2026_12_17.symbol.encoding = ENC_ASCII

-- Display: Symbol
nseindia_nsefo_symbolmargin_csv_v2026_12_17.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
nseindia_nsefo_symbolmargin_csv_v2026_12_17.symbol.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.current then
    return nil, "the line stops before Symbol"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.scan(offset, nseindia_nsefo_symbolmargin_csv_v2026_12_17.symbol.delimiter)
  end
  local text = string.sub(nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.fields.symbol, buffer(offset, length), text, nseindia_nsefo_symbolmargin_csv_v2026_12_17.symbol.display(text))
  end
  return index
end

-- Instrument Type
nseindia_nsefo_symbolmargin_csv_v2026_12_17.instrument_type = {}

-- Instrument Type ends at ","
nseindia_nsefo_symbolmargin_csv_v2026_12_17.instrument_type.delimiter = ","
-- Instrument Type is text in Ascii
nseindia_nsefo_symbolmargin_csv_v2026_12_17.instrument_type.encoding = ENC_ASCII

-- Display: Instrument Type
nseindia_nsefo_symbolmargin_csv_v2026_12_17.instrument_type.labels = {
  ["OTM"] = "Instrument Type: Out Of The Money (OTM)",
  ["OTH"] = "Instrument Type: Other (OTH)",
}

nseindia_nsefo_symbolmargin_csv_v2026_12_17.instrument_type.display = function(value)
  return nseindia_nsefo_symbolmargin_csv_v2026_12_17.instrument_type.labels[value] or "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
nseindia_nsefo_symbolmargin_csv_v2026_12_17.instrument_type.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.current then
    return nil, "the line stops before Instrument Type"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.scan(offset, nseindia_nsefo_symbolmargin_csv_v2026_12_17.instrument_type.delimiter)
  end
  local text = string.sub(nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.fields.instrument_type, buffer(offset, length), text, nseindia_nsefo_symbolmargin_csv_v2026_12_17.instrument_type.display(text))
  end
  return index
end

-- Normal ELM Margin%
nseindia_nsefo_symbolmargin_csv_v2026_12_17.normal_elm_margin = {}

-- Normal ELM Margin% ends at ","
nseindia_nsefo_symbolmargin_csv_v2026_12_17.normal_elm_margin.delimiter = ","
-- Normal ELM Margin% is a decimal of Scale -2: 2 places
nseindia_nsefo_symbolmargin_csv_v2026_12_17.normal_elm_margin.places = 2

-- Display: Normal ELM Margin%
nseindia_nsefo_symbolmargin_csv_v2026_12_17.normal_elm_margin.display = function(value)
  return "Normal ELM Margin%: "..value
end

-- Dissect: Normal ELM Margin%
nseindia_nsefo_symbolmargin_csv_v2026_12_17.normal_elm_margin.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.current then
    return nil, "the line stops before Normal ELM Margin%"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.scan(offset, nseindia_nsefo_symbolmargin_csv_v2026_12_17.normal_elm_margin.delimiter)
  end
  local text = string.sub(nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.current, offset + 1, offset + length)
  local exact, failure = nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.places(text, nseindia_nsefo_symbolmargin_csv_v2026_12_17.normal_elm_margin.places)
  if exact == nil then
    return nil, "Normal ELM Margin% \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.fields.normal_elm_margin, buffer(offset, length), tonumber(text), nseindia_nsefo_symbolmargin_csv_v2026_12_17.normal_elm_margin.display(exact))
  end
  return index
end

-- Additional ELM% for Trade Date
nseindia_nsefo_symbolmargin_csv_v2026_12_17.additional_elm_for_trade_date = {}

-- Additional ELM% for Trade Date ends at ","
nseindia_nsefo_symbolmargin_csv_v2026_12_17.additional_elm_for_trade_date.delimiter = ","
-- Additional ELM% for Trade Date is a decimal of Scale -2: 2 places
nseindia_nsefo_symbolmargin_csv_v2026_12_17.additional_elm_for_trade_date.places = 2

-- Display: Additional ELM% for Trade Date
nseindia_nsefo_symbolmargin_csv_v2026_12_17.additional_elm_for_trade_date.display = function(value)
  return "Additional ELM% for Trade Date: "..value
end

-- Dissect: Additional ELM% for Trade Date
nseindia_nsefo_symbolmargin_csv_v2026_12_17.additional_elm_for_trade_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.current then
    return nil, "the line stops before Additional ELM% for Trade Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.scan(offset, nseindia_nsefo_symbolmargin_csv_v2026_12_17.additional_elm_for_trade_date.delimiter)
  end
  local text = string.sub(nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.current, offset + 1, offset + length)
  local exact, failure = nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.places(text, nseindia_nsefo_symbolmargin_csv_v2026_12_17.additional_elm_for_trade_date.places)
  if exact == nil then
    return nil, "Additional ELM% for Trade Date \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.fields.additional_elm_for_trade_date, buffer(offset, length), tonumber(text), nseindia_nsefo_symbolmargin_csv_v2026_12_17.additional_elm_for_trade_date.display(exact))
  end
  return index
end

-- Total applicable ELM%
nseindia_nsefo_symbolmargin_csv_v2026_12_17.total_applicable_elm = {}

-- Total applicable ELM% ends at ","
nseindia_nsefo_symbolmargin_csv_v2026_12_17.total_applicable_elm.delimiter = ","
-- Total applicable ELM% is a decimal of Scale -2: 2 places
nseindia_nsefo_symbolmargin_csv_v2026_12_17.total_applicable_elm.places = 2

-- Display: Total applicable ELM%
nseindia_nsefo_symbolmargin_csv_v2026_12_17.total_applicable_elm.display = function(value)
  return "Total applicable ELM%: "..value
end

-- Dissect: Total applicable ELM%
nseindia_nsefo_symbolmargin_csv_v2026_12_17.total_applicable_elm.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.current then
    return nil, "the line stops before Total applicable ELM%"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.scan(offset, nseindia_nsefo_symbolmargin_csv_v2026_12_17.total_applicable_elm.delimiter)
  end
  local text = string.sub(nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.current, offset + 1, offset + length)
  local exact, failure = nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.places(text, nseindia_nsefo_symbolmargin_csv_v2026_12_17.total_applicable_elm.places)
  if exact == nil then
    return nil, "Total applicable ELM% \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.fields.total_applicable_elm, buffer(offset, length), tonumber(text), nseindia_nsefo_symbolmargin_csv_v2026_12_17.total_applicable_elm.display(exact))
  end
  return index
end


-----------------------------------------------------------------------
-- Protocol Records
-----------------------------------------------------------------------

-- Symbol Margin
nseindia_nsefo_symbolmargin_csv_v2026_12_17.record_symbol_margin = {}

-- The delimiter every field of Symbol Margin ends at, which its line is split at
nseindia_nsefo_symbolmargin_csv_v2026_12_17.record_symbol_margin.delimiter = ","

-- Dissect Fields: Symbol Margin
-- Split: every field of Symbol Margin ends at "," and none is quoted, so its line is split once and each field handed its range
nseindia_nsefo_symbolmargin_csv_v2026_12_17.record_symbol_margin.fields = function(buffer, offset, packet, parent)
  local starts, lengths = nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.split(offset, nseindia_nsefo_symbolmargin_csv_v2026_12_17.record_symbol_margin.delimiter)
  if #starts > 6 then
    return nil, "Symbol Margin: the line has " .. #starts .. " fields, its layout 6"
  end
  local index = nil
  local failure = nil

  -- Sr No.: field 1
  index, failure = nseindia_nsefo_symbolmargin_csv_v2026_12_17.sr_no.dissect(buffer, starts[1], packet, parent, lengths[1])
  if failure ~= nil then
    return nil, failure
  end

  -- Symbol: field 2
  index, failure = nseindia_nsefo_symbolmargin_csv_v2026_12_17.symbol.dissect(buffer, starts[2], packet, parent, lengths[2])
  if failure ~= nil then
    return nil, failure
  end

  -- Instrument Type: field 3
  index, failure = nseindia_nsefo_symbolmargin_csv_v2026_12_17.instrument_type.dissect(buffer, starts[3], packet, parent, lengths[3])
  if failure ~= nil then
    return nil, failure
  end

  -- Normal ELM Margin%: field 4
  index, failure = nseindia_nsefo_symbolmargin_csv_v2026_12_17.normal_elm_margin.dissect(buffer, starts[4], packet, parent, lengths[4])
  if failure ~= nil then
    return nil, failure
  end

  -- Additional ELM% for Trade Date: field 5
  index, failure = nseindia_nsefo_symbolmargin_csv_v2026_12_17.additional_elm_for_trade_date.dissect(buffer, starts[5], packet, parent, lengths[5])
  if failure ~= nil then
    return nil, failure
  end

  -- Total applicable ELM%: field 6
  index, failure = nseindia_nsefo_symbolmargin_csv_v2026_12_17.total_applicable_elm.dissect(buffer, starts[6], packet, parent, lengths[6])
  if failure ~= nil then
    return nil, failure
  end

  return #nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.current + 1
end

-- Dissect: Symbol Margin
nseindia_nsefo_symbolmargin_csv_v2026_12_17.record_symbol_margin.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.fields.record_symbol_margin, buffer(), "Symbol Margin", "Symbol Margin")
  return nseindia_nsefo_symbolmargin_csv_v2026_12_17.record_symbol_margin.fields(buffer, offset, packet, element)
end


-----------------------------------------------------------------------
-- Protocol Lines
-----------------------------------------------------------------------

-- The text between a line's fields, its Packet rule's Delimiter: ","
nseindia_nsefo_symbolmargin_csv_v2026_12_17.delimiter = ","

-- The character ending a line, its Packet rule's Terminator: 10
nseindia_nsefo_symbolmargin_csv_v2026_12_17.terminator = "\010"

-- The layouts a file states in its header, in model order: the header lines each states
-- A header line states a date, so each is the pattern of its text
nseindia_nsefo_symbolmargin_csv_v2026_12_17.variants = {
  {
    name = "SymbolMargin.v2026.12.17",
    headers = { "^Sr No%.%,Symbol%,Instrument Type%,Normal ELM Margin%%%,Additional ELM%% for Trade Date %d%d%-%u%l%l%-%d%d%d%d%,Total applicable ELM%%$" },
  },
}

-- The layout the file's lines are read by: the one its file handler found, the first where none did
nseindia_nsefo_symbolmargin_csv_v2026_12_17.variant = function()
  if nseindia_nsefo_symbolmargin_csv_v2026_12_17.file == nil or nseindia_nsefo_symbolmargin_csv_v2026_12_17.file.variant == nil then
    return 1
  end
  return nseindia_nsefo_symbolmargin_csv_v2026_12_17.file.variant
end

-- A header line: its layout, and its columns
nseindia_nsefo_symbolmargin_csv_v2026_12_17.header = function(buffer, packet, parent, variant)
  packet.cols.info = "Header Row"
  local name = nseindia_nsefo_symbolmargin_csv_v2026_12_17.variants[variant].name
  local item = parent:add(omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.fields.header_row, buffer(), name, "Header Row: " .. name)
  local starts, lengths = nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.split(0, nseindia_nsefo_symbolmargin_csv_v2026_12_17.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Column " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- A line the layout does not read, and why: its fields, as they are
nseindia_nsefo_symbolmargin_csv_v2026_12_17.outside = function(buffer, packet, parent, reason)
  packet.cols.info = "Line Outside Layout"
  local item = parent:add(omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.fields.line_outside_layout, buffer(), reason, "Line Outside Layout: " .. reason)
  item:add_proto_expert_info(omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.experts.line_outside_layout, reason)
  local starts, lengths = nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.split(0, nseindia_nsefo_symbolmargin_csv_v2026_12_17.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Field " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- Is a line one of the layout's header lines?
nseindia_nsefo_symbolmargin_csv_v2026_12_17.headed = function(line, variant)
  for index, header in ipairs(nseindia_nsefo_symbolmargin_csv_v2026_12_17.variants[variant].headers) do
    if string.find(line, header) ~= nil then
      return true
    end
  end
  return false
end

-- Does a line read as the layout's: a header line, or Symbol Margin?
nseindia_nsefo_symbolmargin_csv_v2026_12_17.reads = function(buffer, packet, line)
  nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.current = line
  local variant = nseindia_nsefo_symbolmargin_csv_v2026_12_17.variant()
  if nseindia_nsefo_symbolmargin_csv_v2026_12_17.headed(line, variant) then
    return true
  end
  local index, failure = nseindia_nsefo_symbolmargin_csv_v2026_12_17.record_symbol_margin.fields(buffer, 0, packet, nil)
  return failure == nil
end

-- Dissect a line: a header line, or Symbol Margin, or a line outside the layout
nseindia_nsefo_symbolmargin_csv_v2026_12_17.line = function(buffer, packet, parent)
  local line = buffer:raw()
  nseindia_nsefo_symbolmargin_csv_v2026_12_17.lines.current = line
  local variant = nseindia_nsefo_symbolmargin_csv_v2026_12_17.variant()
  if nseindia_nsefo_symbolmargin_csv_v2026_12_17.headed(line, variant) then
    return nseindia_nsefo_symbolmargin_csv_v2026_12_17.header(buffer, packet, parent, variant)
  end

  -- read first with no tree, so a line the layout does not read is shown whole
  local index, failure = nseindia_nsefo_symbolmargin_csv_v2026_12_17.record_symbol_margin.fields(buffer, 0, packet, nil)
  if failure ~= nil then
    return nseindia_nsefo_symbolmargin_csv_v2026_12_17.outside(buffer, packet, parent, failure)
  end

  packet.cols.info = "Symbol Margin"
  nseindia_nsefo_symbolmargin_csv_v2026_12_17.record_symbol_margin.dissect(buffer, 0, packet, parent)
end
-- Dissect NseIndia NseFo SymbolMargin Csv 2026.12.17
function omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.dissector(buffer, packet, parent)
  packet.cols.protocol = omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.name

  local protocol = parent:add(omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17, buffer(), omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17.description, "(" .. buffer:len() .. " Bytes)")
  return nseindia_nsefo_symbolmargin_csv_v2026_12_17.line(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- File Lines
-----------------------------------------------------------------------

-- A file's line, the one at an offset or with none the next, to the terminator: its offset, its text,
-- and its frame's time. The file is read a block at a time, the block kept in the capture's private
-- table; a line read again reads a block of its own
nseindia_nsefo_symbolmargin_csv_v2026_12_17.read = function(file, capture, offset)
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
    local ends = string.find(block.data, nseindia_nsefo_symbolmargin_csv_v2026_12_17.terminator, block.at, true)
    if ends ~= nil then
      start = block.offset + block.at - 1
      line = string.sub(block.data, block.at, ends - 1)
      block.at = ends + #nseindia_nsefo_symbolmargin_csv_v2026_12_17.terminator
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
-- The layout a file's first bytes are the header of, which states a date, or nil for a file of no layout
nseindia_nsefo_symbolmargin_csv_v2026_12_17.recognize = function(file)
  local first = file:read(114)
  if first == nil then
    return nil
  end
  local signatures = { "^Sr No%.%,Symbol%,Instrument Type%,Normal ELM Margin%%%,Additional ELM%% for Trade Date %d%d%-%u%l%l%-%d%d%d%d%,Total applicable ELM%%\010" }
  for index, signature in ipairs(signatures) do
    if string.find(first, signature) ~= nil then
      return index
    end
  end
  return nil
end


-----------------------------------------------------------------------
-- File Handler
-----------------------------------------------------------------------

-- File handler state
nseindia_nsefo_symbolmargin_csv_v2026_12_17.file = {}

-- Exported pdu tags each frame starts with: the dissector it is for, then the end of the tags
nseindia_nsefo_symbolmargin_csv_v2026_12_17.file.prefix = "\000\012\000\048omi.nseindia.nsefo.symbolmargin.csv.v2026.12.17\000\000\000\000\000"

-- The layout a file is of, or nil for a file of no layout
nseindia_nsefo_symbolmargin_csv_v2026_12_17.file.layout = nseindia_nsefo_symbolmargin_csv_v2026_12_17.recognize

-- A record read into a frame, the one at an offset or with none the next: its offset, nil at the end of the file
nseindia_nsefo_symbolmargin_csv_v2026_12_17.file.frame = function(file, capture, frame, offset)
  local at, data, seconds, nanoseconds = nseindia_nsefo_symbolmargin_csv_v2026_12_17.read(file, capture, offset)
  if at == nil then
    return nil
  end
  data = nseindia_nsefo_symbolmargin_csv_v2026_12_17.file.prefix .. data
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

-- NseIndia NseFo SymbolMargin Csv 2026.12.17 (Omi) file handler: a magic number reader, its signatures the magic
nseindia_nsefo_symbolmargin_csv_v2026_12_17.file.handler = FileHandler.new("NseIndia NseFo SymbolMargin Csv 2026.12.17 (Omi)", "omi_nseindia_nsefo_symbolmargin_csv_v2026_12_17", "NseIndia NseFo SymbolMargin Csv 2026.12.17 (Omi) file", "rm")

-- A file of a layout is this protocol's; read from its start, so its first line is the first frame
nseindia_nsefo_symbolmargin_csv_v2026_12_17.file.handler.read_open = function(file, capture)
  local layout = nseindia_nsefo_symbolmargin_csv_v2026_12_17.file.layout(file)
  if layout == nil then
    return false
  end
  nseindia_nsefo_symbolmargin_csv_v2026_12_17.file.variant = layout
  file:seek("set", 0)
  capture.private_table = {}
  capture.encap = wtap_encaps.WIRESHARK_UPPER_PDU
  capture.time_precision = wtap_tsprecs.NSEC
  return true
end

-- The next record, returning its offset in the file
nseindia_nsefo_symbolmargin_csv_v2026_12_17.file.handler.read = function(file, capture, frame)
  local offset = nseindia_nsefo_symbolmargin_csv_v2026_12_17.file.frame(file, capture, frame, nil)
  if offset == nil then
    return false
  end
  return offset
end

-- The record at an offset read before
nseindia_nsefo_symbolmargin_csv_v2026_12_17.file.handler.seek_read = function(file, capture, frame, offset)
  return nseindia_nsefo_symbolmargin_csv_v2026_12_17.file.frame(file, capture, frame, offset) ~= nil
end

-- Nothing is held open beyond the file Wireshark closes
nseindia_nsefo_symbolmargin_csv_v2026_12_17.file.handler.read_close = function(file, capture)
  return true
end

nseindia_nsefo_symbolmargin_csv_v2026_12_17.file.handler.seq_read_close = function(file, capture)
  return true
end

-- Register NseIndia NseFo SymbolMargin Csv 2026.12.17 (Omi) files
register_filehandler(nseindia_nsefo_symbolmargin_csv_v2026_12_17.file.handler)
