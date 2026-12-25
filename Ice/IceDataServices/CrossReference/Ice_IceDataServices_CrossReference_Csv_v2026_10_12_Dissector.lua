-----------------------------------------------------------------------
-- Ice IceDataServices CrossReference Csv v2026.10.12 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Intercontinental Exchange
--   Version: 2026.10.12
--   Publication: Monday, October 12, 2026
--   Model: Ice.IceDataServices.CrossReference.Csv.v2026.10.12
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

-- Ice IceDataServices CrossReference Csv 2026.10.12 Protocol
local omi_ice_icedataservices_crossreference_csv_v2026_10_12 = Proto("Omi.Ice.IceDataServices.CrossReference.Csv.v2026.10.12", "Ice IceDataServices CrossReference Csv 2026.10.12")

-- Protocol table
local ice_icedataservices_crossreference_csv_v2026_10_12 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Ice IceDataServices CrossReference Csv 2026.10.12 Fields
omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.record_cross_reference = ProtoField.new("Cross Reference", "ice.icedataservices.crossreference.csv.v2026.10.12.record.crossreference", ftypes.STRING, nil, nil)
omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.enum_src_id = ProtoField.new("ENUM_SRC_ID", "ice.icedataservices.crossreference.csv.v2026.10.12.enum_src_id", ftypes.INT64, nil, nil, nil, "The Consolidated Feed source id the row's instrument is reported on")
omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.id_code_type1 = ProtoField.new("ID_CODE_TYPE1", "ice.icedataservices.crossreference.csv.v2026.10.12.id_code_type1", ftypes.STRING, nil, nil, nil, "The kind of VALUE1, as a Consolidated Feed token name (SYMBOL.TICKER)")
omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.value1 = ProtoField.new("VALUE1", "ice.icedataservices.crossreference.csv.v2026.10.12.value1", ftypes.STRING, nil, nil, nil, "The first identifier, of the kind ID_CODE_TYPE1 names")
omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.id_code_type2 = ProtoField.new("ID_CODE_TYPE2", "ice.icedataservices.crossreference.csv.v2026.10.12.id_code_type2", ftypes.STRING, nil, nil, nil, "The kind of VALUE2, as a Consolidated Feed token name (ISIN, SYMBOL.EXCH.TICKER, SOURCE.INSTRUMENT.CODE, ...)")
omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.value2 = ProtoField.new("VALUE2", "ice.icedataservices.crossreference.csv.v2026.10.12.value2", ftypes.STRING, nil, nil, nil, "The second identifier, of the kind ID_CODE_TYPE2 names")
omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.seg_mic = ProtoField.new("SEG_MIC", "ice.icedataservices.crossreference.csv.v2026.10.12.seg_mic", ftypes.STRING, nil, nil, nil, "The segment market identifier code (ISO 10383) of the instrument")
omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.cur = ProtoField.new("CUR", "ice.icedataservices.crossreference.csv.v2026.10.12.cur", ftypes.STRING, nil, nil, nil, "The instrument's currency code")
omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.rts_sub_market_type = ProtoField.new("RTS_SUB_MARKET_TYPE", "ice.icedataservices.crossreference.csv.v2026.10.12.rts_sub_market_type", ftypes.STRING, nil, nil, nil, "The instrument's sub-market type code, which no document describes")
omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.header_row = ProtoField.new("Header Row", "ice.icedataservices.crossreference.csv.v2026.10.12.headerrow", ftypes.STRING, nil, nil, nil, "The line naming a file's columns, which states the layout its lines are read in")
omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.line_outside_layout = ProtoField.new("Line Outside Layout", "ice.icedataservices.crossreference.csv.v2026.10.12.lineoutsidelayout", ftypes.STRING, nil, nil, nil, "A line the layout does not read: no header row, and not the record")

-----------------------------------------------------------------------
-- Declare Dissection Experts
-----------------------------------------------------------------------

-- A line the layout does not read
omi_ice_icedataservices_crossreference_csv_v2026_10_12.experts.line_outside_layout = ProtoExpert.new("ice.icedataservices.crossreference.csv.v2026.10.12.lineoutsidelayout.expert", "Line Outside Layout", expert.group.MALFORMED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Protocol Primitives
-----------------------------------------------------------------------

-- The readings a field calls with its own traits, and the line being dissected
ice_icedataservices_crossreference_csv_v2026_10_12.lines = {}

-- A line split at a delimiter, from an offset: where each field starts, and its length
ice_icedataservices_crossreference_csv_v2026_10_12.lines.split = function(offset, delimiter)
  local line = ice_icedataservices_crossreference_csv_v2026_10_12.lines.current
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
-- A quoted field's length from an offset, its quotes included, and the offset after the delimiter
-- after it: a doubled quote inside quotes is one quote; nil and why where its quote is not closed
ice_icedataservices_crossreference_csv_v2026_10_12.lines.quoted = function(offset, delimiter, quote)
  local line = ice_icedataservices_crossreference_csv_v2026_10_12.lines.current
  if string.sub(line, offset + 1, offset + #quote) ~= quote then
    local at = string.find(line, delimiter, offset + 1, true)
    if at == nil then
      return #line - offset, #line + 1
    end
    return at - 1 - offset, at - 1 + #delimiter
  end
  local at = offset + #quote + 1
  while true do
    local close = string.find(line, quote, at, true)
    if close == nil then
      return nil, "opens a quote it does not close"
    end
    if string.sub(line, close + #quote, close + 2 * #quote - 1) == quote then
      at = close + 2 * #quote
    else
      local after = close + #quote
      if after > #line then
        return after - 1 - offset, #line + 1
      end
      if string.sub(line, after, after + #delimiter - 1) ~= delimiter then
        return nil, "has text after its closing quote"
      end
      return after - 1 - offset, after - 1 + #delimiter
    end
  end
end

-- A quoted field's text: its quotes removed, a doubled quote one quote
ice_icedataservices_crossreference_csv_v2026_10_12.lines.unquote = function(text, quote)
  if #text < 2 * #quote or string.sub(text, 1, #quote) ~= quote then
    return text
  end
  local inner = string.sub(text, #quote + 1, #text - #quote)
  return (string.gsub(inner, quote .. quote, quote))
end
-- A signed integer's text, exactly, as an Int64: a minus sign first where it is negative; nil and why
-- where it is not one
ice_icedataservices_crossreference_csv_v2026_10_12.lines.signed = function(text)
  local sign, digits = string.match(text, "^(%-?)(%d+)$")
  if sign == nil then
    return nil, "is not an integer"
  end
  digits = string.match(digits, "^0*(%d.*)$")
  if #digits > 19 or (#digits == 19 and digits > "9223372036854775807") then
    return nil, "overflows its field"
  end
  local value = nil
  if #digits <= 15 then
    value = Int64(tonumber(digits))
  else
    value = Int64(tonumber(string.sub(digits, 1, #digits - 9))) * 1000000000 + tonumber(string.sub(digits, #digits - 8))
  end
  if sign == "-" then
    return -value
  end
  return value
end

-----------------------------------------------------------------------
-- Protocol Fields
-----------------------------------------------------------------------

-- ENUM_SRC_ID
ice_icedataservices_crossreference_csv_v2026_10_12.enum_src_id = {}

-- ENUM_SRC_ID ends at "|"
ice_icedataservices_crossreference_csv_v2026_10_12.enum_src_id.delimiter = "|"
-- ENUM_SRC_ID is quoted by """ where it holds its delimiter
ice_icedataservices_crossreference_csv_v2026_10_12.enum_src_id.quote = "\""
-- ENUM_SRC_ID is a signed integer

-- Display: ENUM_SRC_ID
ice_icedataservices_crossreference_csv_v2026_10_12.enum_src_id.display = function(value)
  return "ENUM_SRC_ID: "..value
end

-- Dissect: ENUM_SRC_ID
ice_icedataservices_crossreference_csv_v2026_10_12.enum_src_id.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_crossreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ENUM_SRC_ID"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_crossreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_crossreference_csv_v2026_10_12.enum_src_id.delimiter, ice_icedataservices_crossreference_csv_v2026_10_12.enum_src_id.quote)
    if length == nil then
      return nil, "ENUM_SRC_ID " .. index
    end
  end
  local text = ice_icedataservices_crossreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_crossreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_crossreference_csv_v2026_10_12.enum_src_id.quote)
  local value, failure = ice_icedataservices_crossreference_csv_v2026_10_12.lines.signed(text)
  if value == nil then
    return nil, "ENUM_SRC_ID \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.enum_src_id, buffer(offset, length), value, ice_icedataservices_crossreference_csv_v2026_10_12.enum_src_id.display(tostring(value)))
  end
  return index
end

-- ID_CODE_TYPE1
ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type1 = {}

-- ID_CODE_TYPE1 ends at "|"
ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type1.delimiter = "|"
-- ID_CODE_TYPE1 is quoted by """ where it holds its delimiter
ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type1.quote = "\""
-- ID_CODE_TYPE1 is text in Ascii
ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type1.encoding = ENC_ASCII

-- Display: ID_CODE_TYPE1
ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type1.display = function(value)
  return "ID_CODE_TYPE1: "..value
end

-- Dissect: ID_CODE_TYPE1
ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type1.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_crossreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ID_CODE_TYPE1"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_crossreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type1.delimiter, ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type1.quote)
    if length == nil then
      return nil, "ID_CODE_TYPE1 " .. index
    end
  end
  local text = ice_icedataservices_crossreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_crossreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type1.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.id_code_type1, buffer(offset, length), text, ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type1.display(text))
  end
  return index
end

-- VALUE1
ice_icedataservices_crossreference_csv_v2026_10_12.value1 = {}

-- VALUE1 ends at "|"
ice_icedataservices_crossreference_csv_v2026_10_12.value1.delimiter = "|"
-- VALUE1 is quoted by """ where it holds its delimiter
ice_icedataservices_crossreference_csv_v2026_10_12.value1.quote = "\""
-- VALUE1 is text in Ascii
ice_icedataservices_crossreference_csv_v2026_10_12.value1.encoding = ENC_ASCII

-- Display: VALUE1
ice_icedataservices_crossreference_csv_v2026_10_12.value1.display = function(value)
  return "VALUE1: "..value
end

-- Dissect: VALUE1
ice_icedataservices_crossreference_csv_v2026_10_12.value1.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_crossreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before VALUE1"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_crossreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_crossreference_csv_v2026_10_12.value1.delimiter, ice_icedataservices_crossreference_csv_v2026_10_12.value1.quote)
    if length == nil then
      return nil, "VALUE1 " .. index
    end
  end
  local text = ice_icedataservices_crossreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_crossreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_crossreference_csv_v2026_10_12.value1.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.value1, buffer(offset, length), text, ice_icedataservices_crossreference_csv_v2026_10_12.value1.display(text))
  end
  return index
end

-- ID_CODE_TYPE2
ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type2 = {}

-- ID_CODE_TYPE2 ends at "|"
ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type2.delimiter = "|"
-- ID_CODE_TYPE2 is quoted by """ where it holds its delimiter
ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type2.quote = "\""
-- ID_CODE_TYPE2 is text in Ascii
ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type2.encoding = ENC_ASCII

-- Display: ID_CODE_TYPE2
ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type2.display = function(value)
  return "ID_CODE_TYPE2: "..value
end

-- Dissect: ID_CODE_TYPE2
ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_crossreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before ID_CODE_TYPE2"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_crossreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type2.delimiter, ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type2.quote)
    if length == nil then
      return nil, "ID_CODE_TYPE2 " .. index
    end
  end
  local text = ice_icedataservices_crossreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_crossreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type2.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.id_code_type2, buffer(offset, length), text, ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type2.display(text))
  end
  return index
end

-- VALUE2
ice_icedataservices_crossreference_csv_v2026_10_12.value2 = {}

-- VALUE2 ends at "|"
ice_icedataservices_crossreference_csv_v2026_10_12.value2.delimiter = "|"
-- VALUE2 is quoted by """ where it holds its delimiter
ice_icedataservices_crossreference_csv_v2026_10_12.value2.quote = "\""
-- VALUE2 is text in Ascii
ice_icedataservices_crossreference_csv_v2026_10_12.value2.encoding = ENC_ASCII

-- Display: VALUE2
ice_icedataservices_crossreference_csv_v2026_10_12.value2.display = function(value)
  return "VALUE2: "..value
end

-- Dissect: VALUE2
ice_icedataservices_crossreference_csv_v2026_10_12.value2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_crossreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before VALUE2"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_crossreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_crossreference_csv_v2026_10_12.value2.delimiter, ice_icedataservices_crossreference_csv_v2026_10_12.value2.quote)
    if length == nil then
      return nil, "VALUE2 " .. index
    end
  end
  local text = ice_icedataservices_crossreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_crossreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_crossreference_csv_v2026_10_12.value2.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.value2, buffer(offset, length), text, ice_icedataservices_crossreference_csv_v2026_10_12.value2.display(text))
  end
  return index
end

-- SEG_MIC
ice_icedataservices_crossreference_csv_v2026_10_12.seg_mic = {}

-- SEG_MIC ends at "|"
ice_icedataservices_crossreference_csv_v2026_10_12.seg_mic.delimiter = "|"
-- SEG_MIC is quoted by """ where it holds its delimiter
ice_icedataservices_crossreference_csv_v2026_10_12.seg_mic.quote = "\""
-- SEG_MIC is text in Ascii
ice_icedataservices_crossreference_csv_v2026_10_12.seg_mic.encoding = ENC_ASCII

-- Display: SEG_MIC
ice_icedataservices_crossreference_csv_v2026_10_12.seg_mic.display = function(value)
  return "SEG_MIC: "..value
end

-- Dissect: SEG_MIC
ice_icedataservices_crossreference_csv_v2026_10_12.seg_mic.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_crossreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before SEG_MIC"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_crossreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_crossreference_csv_v2026_10_12.seg_mic.delimiter, ice_icedataservices_crossreference_csv_v2026_10_12.seg_mic.quote)
    if length == nil then
      return nil, "SEG_MIC " .. index
    end
  end
  local text = ice_icedataservices_crossreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_crossreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_crossreference_csv_v2026_10_12.seg_mic.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.seg_mic, buffer(offset, length), text, ice_icedataservices_crossreference_csv_v2026_10_12.seg_mic.display(text))
  end
  return index
end

-- CUR
ice_icedataservices_crossreference_csv_v2026_10_12.cur = {}

-- CUR ends at "|"
ice_icedataservices_crossreference_csv_v2026_10_12.cur.delimiter = "|"
-- CUR is quoted by """ where it holds its delimiter
ice_icedataservices_crossreference_csv_v2026_10_12.cur.quote = "\""
-- CUR is text in Ascii
ice_icedataservices_crossreference_csv_v2026_10_12.cur.encoding = ENC_ASCII

-- Display: CUR
ice_icedataservices_crossreference_csv_v2026_10_12.cur.display = function(value)
  return "CUR: "..value
end

-- Dissect: CUR
ice_icedataservices_crossreference_csv_v2026_10_12.cur.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_crossreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before CUR"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_crossreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_crossreference_csv_v2026_10_12.cur.delimiter, ice_icedataservices_crossreference_csv_v2026_10_12.cur.quote)
    if length == nil then
      return nil, "CUR " .. index
    end
  end
  local text = ice_icedataservices_crossreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_crossreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_crossreference_csv_v2026_10_12.cur.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.cur, buffer(offset, length), text, ice_icedataservices_crossreference_csv_v2026_10_12.cur.display(text))
  end
  return index
end

-- RTS_SUB_MARKET_TYPE
ice_icedataservices_crossreference_csv_v2026_10_12.rts_sub_market_type = {}

-- RTS_SUB_MARKET_TYPE ends at "|"
ice_icedataservices_crossreference_csv_v2026_10_12.rts_sub_market_type.delimiter = "|"
-- RTS_SUB_MARKET_TYPE is quoted by """ where it holds its delimiter
ice_icedataservices_crossreference_csv_v2026_10_12.rts_sub_market_type.quote = "\""
-- RTS_SUB_MARKET_TYPE is text in Ascii
ice_icedataservices_crossreference_csv_v2026_10_12.rts_sub_market_type.encoding = ENC_ASCII

-- Display: RTS_SUB_MARKET_TYPE
ice_icedataservices_crossreference_csv_v2026_10_12.rts_sub_market_type.display = function(value)
  return "RTS_SUB_MARKET_TYPE: "..value
end

-- Dissect: RTS_SUB_MARKET_TYPE
ice_icedataservices_crossreference_csv_v2026_10_12.rts_sub_market_type.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #ice_icedataservices_crossreference_csv_v2026_10_12.lines.current then
    return nil, "the line stops before RTS_SUB_MARKET_TYPE"
  end
  local index = nil
  if length == nil then
    length, index = ice_icedataservices_crossreference_csv_v2026_10_12.lines.quoted(offset, ice_icedataservices_crossreference_csv_v2026_10_12.rts_sub_market_type.delimiter, ice_icedataservices_crossreference_csv_v2026_10_12.rts_sub_market_type.quote)
    if length == nil then
      return nil, "RTS_SUB_MARKET_TYPE " .. index
    end
  end
  local text = ice_icedataservices_crossreference_csv_v2026_10_12.lines.unquote(string.sub(ice_icedataservices_crossreference_csv_v2026_10_12.lines.current, offset + 1, offset + length), ice_icedataservices_crossreference_csv_v2026_10_12.rts_sub_market_type.quote)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.rts_sub_market_type, buffer(offset, length), text, ice_icedataservices_crossreference_csv_v2026_10_12.rts_sub_market_type.display(text))
  end
  return index
end


-----------------------------------------------------------------------
-- Protocol Records
-----------------------------------------------------------------------

-- Cross Reference
ice_icedataservices_crossreference_csv_v2026_10_12.record_cross_reference = {}

-- Dissect Fields: Cross Reference
-- Readers: the fields of Cross Reference end at their own delimiters ("|") or are quoted, so each reads from where the last ended
ice_icedataservices_crossreference_csv_v2026_10_12.record_cross_reference.fields = function(buffer, offset, packet, parent)
  local index = offset
  local failure = nil

  -- ENUM_SRC_ID: field 1
  index, failure = ice_icedataservices_crossreference_csv_v2026_10_12.enum_src_id.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ID_CODE_TYPE1: field 2
  index, failure = ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type1.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- VALUE1: field 3
  index, failure = ice_icedataservices_crossreference_csv_v2026_10_12.value1.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- ID_CODE_TYPE2: field 4
  index, failure = ice_icedataservices_crossreference_csv_v2026_10_12.id_code_type2.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- VALUE2: field 5
  index, failure = ice_icedataservices_crossreference_csv_v2026_10_12.value2.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- SEG_MIC: field 6
  index, failure = ice_icedataservices_crossreference_csv_v2026_10_12.seg_mic.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- CUR: field 7
  index, failure = ice_icedataservices_crossreference_csv_v2026_10_12.cur.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- RTS_SUB_MARKET_TYPE: field 8
  index, failure = ice_icedataservices_crossreference_csv_v2026_10_12.rts_sub_market_type.dissect(buffer, index, packet, parent, nil)
  if failure ~= nil then
    return nil, failure
  end

  -- nothing follows its last field
  if index ~= nil and index <= #ice_icedataservices_crossreference_csv_v2026_10_12.lines.current then
    return nil, "Cross Reference: the line has more fields than its layout's 8"
  end
  return index
end

-- Dissect: Cross Reference
ice_icedataservices_crossreference_csv_v2026_10_12.record_cross_reference.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.record_cross_reference, buffer(), "Cross Reference", "Cross Reference")
  return ice_icedataservices_crossreference_csv_v2026_10_12.record_cross_reference.fields(buffer, offset, packet, element)
end


-----------------------------------------------------------------------
-- Protocol Lines
-----------------------------------------------------------------------

-- The text between a line's fields, its Packet rule's Delimiter: "|"
ice_icedataservices_crossreference_csv_v2026_10_12.delimiter = "|"

-- The character ending a line, its Packet rule's Terminator: 10
ice_icedataservices_crossreference_csv_v2026_10_12.terminator = "\010"

-- The layouts a file states in its header, in model order: the header lines each states
ice_icedataservices_crossreference_csv_v2026_10_12.variants = {
  {
    name = "CrossReference.v2026.10.12",
    headers = { "ENUM_SRC_ID|ID_CODE_TYPE1|VALUE1|ID_CODE_TYPE2|VALUE2|SEG_MIC|CUR|RTS_SUB_MARKET_TYPE" },
  },
}

-- The layout the file's lines are read by: the one its file handler found, the first where none did
ice_icedataservices_crossreference_csv_v2026_10_12.variant = function()
  if ice_icedataservices_crossreference_csv_v2026_10_12.file == nil or ice_icedataservices_crossreference_csv_v2026_10_12.file.variant == nil then
    return 1
  end
  return ice_icedataservices_crossreference_csv_v2026_10_12.file.variant
end

-- A header line: its layout, and its columns
ice_icedataservices_crossreference_csv_v2026_10_12.header = function(buffer, packet, parent, variant)
  packet.cols.info = "Header Row"
  local name = ice_icedataservices_crossreference_csv_v2026_10_12.variants[variant].name
  local item = parent:add(omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.header_row, buffer(), name, "Header Row: " .. name)
  local starts, lengths = ice_icedataservices_crossreference_csv_v2026_10_12.lines.split(0, ice_icedataservices_crossreference_csv_v2026_10_12.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Column " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- A line the layout does not read, and why: its fields, as they are
ice_icedataservices_crossreference_csv_v2026_10_12.outside = function(buffer, packet, parent, reason)
  packet.cols.info = "Line Outside Layout"
  local item = parent:add(omi_ice_icedataservices_crossreference_csv_v2026_10_12.fields.line_outside_layout, buffer(), reason, "Line Outside Layout: " .. reason)
  item:add_proto_expert_info(omi_ice_icedataservices_crossreference_csv_v2026_10_12.experts.line_outside_layout, reason)
  local starts, lengths = ice_icedataservices_crossreference_csv_v2026_10_12.lines.split(0, ice_icedataservices_crossreference_csv_v2026_10_12.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Field " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- Is a line one of the layout's header lines?
ice_icedataservices_crossreference_csv_v2026_10_12.headed = function(line, variant)
  for index, header in ipairs(ice_icedataservices_crossreference_csv_v2026_10_12.variants[variant].headers) do
    if line == header then
      return true
    end
  end
  return false
end

-- Does a line read as the layout's: a header line, or Cross Reference?
ice_icedataservices_crossreference_csv_v2026_10_12.reads = function(buffer, packet, line)
  ice_icedataservices_crossreference_csv_v2026_10_12.lines.current = line
  local variant = ice_icedataservices_crossreference_csv_v2026_10_12.variant()
  if ice_icedataservices_crossreference_csv_v2026_10_12.headed(line, variant) then
    return true
  end
  local index, failure = ice_icedataservices_crossreference_csv_v2026_10_12.record_cross_reference.fields(buffer, 0, packet, nil)
  return failure == nil
end

-- Dissect a line: a header line, or Cross Reference, or a line outside the layout
ice_icedataservices_crossreference_csv_v2026_10_12.line = function(buffer, packet, parent)
  local line = buffer:raw()
  ice_icedataservices_crossreference_csv_v2026_10_12.lines.current = line
  local variant = ice_icedataservices_crossreference_csv_v2026_10_12.variant()
  if ice_icedataservices_crossreference_csv_v2026_10_12.headed(line, variant) then
    return ice_icedataservices_crossreference_csv_v2026_10_12.header(buffer, packet, parent, variant)
  end

  -- read first with no tree, so a line the layout does not read is shown whole
  local index, failure = ice_icedataservices_crossreference_csv_v2026_10_12.record_cross_reference.fields(buffer, 0, packet, nil)
  if failure ~= nil then
    return ice_icedataservices_crossreference_csv_v2026_10_12.outside(buffer, packet, parent, failure)
  end

  packet.cols.info = "Cross Reference"
  ice_icedataservices_crossreference_csv_v2026_10_12.record_cross_reference.dissect(buffer, 0, packet, parent)
end
-- Dissect Ice IceDataServices CrossReference Csv 2026.10.12
function omi_ice_icedataservices_crossreference_csv_v2026_10_12.dissector(buffer, packet, parent)
  packet.cols.protocol = omi_ice_icedataservices_crossreference_csv_v2026_10_12.name

  local protocol = parent:add(omi_ice_icedataservices_crossreference_csv_v2026_10_12, buffer(), omi_ice_icedataservices_crossreference_csv_v2026_10_12.description, "(" .. buffer:len() .. " Bytes)")
  return ice_icedataservices_crossreference_csv_v2026_10_12.line(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- File Lines
-----------------------------------------------------------------------

-- A file's line, the one at an offset or with none the next, to the terminator: its offset, its text,
-- and its frame's time. The file is read a block at a time, the block kept in the capture's private
-- table; a line read again reads a block of its own
ice_icedataservices_crossreference_csv_v2026_10_12.read = function(file, capture, offset)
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
    local ends = string.find(block.data, ice_icedataservices_crossreference_csv_v2026_10_12.terminator, block.at, true)
    if ends ~= nil then
      start = block.offset + block.at - 1
      line = string.sub(block.data, block.at, ends - 1)
      block.at = ends + #ice_icedataservices_crossreference_csv_v2026_10_12.terminator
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
ice_icedataservices_crossreference_csv_v2026_10_12.file = {}

-- Exported pdu tags each frame starts with: the dissector it is for, then the end of the tags
ice_icedataservices_crossreference_csv_v2026_10_12.file.prefix = "\000\012\000\056omi.ice.icedataservices.crossreference.csv.v2026.10.12\000\000\000\000\000\000"

-- The text a file of each layout starts with
ice_icedataservices_crossreference_csv_v2026_10_12.file.signatures = {
  "ENUM_SRC_ID|ID_CODE_TYPE1|VALUE1|ID_CODE_TYPE2|VALUE2|SEG_MIC|CUR|RTS_SUB_MARKET_TYPE\010",
}

-- The layout a file's first bytes are the signature of, or nil for a file of no layout
ice_icedataservices_crossreference_csv_v2026_10_12.file.layout = function(file)
  local first = file:read(86)
  if first == nil then
    return nil
  end
  for index, signature in ipairs(ice_icedataservices_crossreference_csv_v2026_10_12.file.signatures) do
    if first:sub(1, #signature) == signature then
      return index
    end
  end
  return nil
end

-- A record read into a frame, the one at an offset or with none the next: its offset, nil at the end of the file
ice_icedataservices_crossreference_csv_v2026_10_12.file.frame = function(file, capture, frame, offset)
  local at, data, seconds, nanoseconds = ice_icedataservices_crossreference_csv_v2026_10_12.read(file, capture, offset)
  if at == nil then
    return nil
  end
  data = ice_icedataservices_crossreference_csv_v2026_10_12.file.prefix .. data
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

-- Ice IceDataServices CrossReference Csv 2026.10.12 (Omi) file handler: a magic number reader, its signatures the magic
ice_icedataservices_crossreference_csv_v2026_10_12.file.handler = FileHandler.new("Ice IceDataServices CrossReference Csv 2026.10.12 (Omi)", "omi_ice_icedataservices_crossreference_csv_v2026_10_12", "Ice IceDataServices CrossReference Csv 2026.10.12 (Omi) file", "rm")

-- A file of a layout is this protocol's; read from its start, so its first line is the first frame
ice_icedataservices_crossreference_csv_v2026_10_12.file.handler.read_open = function(file, capture)
  local layout = ice_icedataservices_crossreference_csv_v2026_10_12.file.layout(file)
  if layout == nil then
    return false
  end
  ice_icedataservices_crossreference_csv_v2026_10_12.file.variant = layout
  file:seek("set", 0)
  capture.private_table = {}
  capture.encap = wtap_encaps.WIRESHARK_UPPER_PDU
  capture.time_precision = wtap_tsprecs.NSEC
  return true
end

-- The next record, returning its offset in the file
ice_icedataservices_crossreference_csv_v2026_10_12.file.handler.read = function(file, capture, frame)
  local offset = ice_icedataservices_crossreference_csv_v2026_10_12.file.frame(file, capture, frame, nil)
  if offset == nil then
    return false
  end
  return offset
end

-- The record at an offset read before
ice_icedataservices_crossreference_csv_v2026_10_12.file.handler.seek_read = function(file, capture, frame, offset)
  return ice_icedataservices_crossreference_csv_v2026_10_12.file.frame(file, capture, frame, offset) ~= nil
end

-- Nothing is held open beyond the file Wireshark closes
ice_icedataservices_crossreference_csv_v2026_10_12.file.handler.read_close = function(file, capture)
  return true
end

ice_icedataservices_crossreference_csv_v2026_10_12.file.handler.seq_read_close = function(file, capture)
  return true
end

-- Register Ice IceDataServices CrossReference Csv 2026.10.12 (Omi) files
register_filehandler(ice_icedataservices_crossreference_csv_v2026_10_12.file.handler)
