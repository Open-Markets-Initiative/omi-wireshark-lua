-----------------------------------------------------------------------
-- Aquis AquisEquities SecurityList Csv v2026.12.02 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Aquis Exchange
--   Version: 2026.12.02
--   Publication: Wednesday, December 2, 2026
--   Model: Aquis.AquisEquities.SecurityList.Csv.v2026.12.02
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

-- Aquis AquisEquities SecurityList Csv 2026.12.02 Protocol
local omi_aquis_aquisequities_securitylist_csv_v2026_12_02 = Proto("Omi.Aquis.AquisEquities.SecurityList.Csv.v2026.12.02", "Aquis AquisEquities SecurityList Csv 2026.12.02")

-- Protocol table
local aquis_aquisequities_securitylist_csv_v2026_12_02 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Aquis AquisEquities SecurityList Csv 2026.12.02 Fields
omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.record_security = ProtoField.new("Security", "aquis.aquisequities.securitylist.csv.v2026.12.02.record.security", ftypes.STRING, nil, nil)
omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.company_description = ProtoField.new("company description", "aquis.aquisequities.securitylist.csv.v2026.12.02.companydescription", ftypes.STRING, nil, nil, nil, "The security's name")
omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.security_id = ProtoField.new("security_id", "aquis.aquisequities.securitylist.csv.v2026.12.02.security_id", ftypes.UINT64, nil, nil, nil, "The number the venue knows the security by")
omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.mic = ProtoField.new("mic", "aquis.aquisequities.securitylist.csv.v2026.12.02.mic", ftypes.STRING, nil, nil, nil, "Market Identifier Code of the security's primary market")
omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.isin = ProtoField.new("isin", "aquis.aquisequities.securitylist.csv.v2026.12.02.isin", ftypes.STRING, nil, nil, nil, "International Securities Identification Number")
omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.umtf = ProtoField.new("umtf", "aquis.aquisequities.securitylist.csv.v2026.12.02.umtf", ftypes.STRING, nil, nil, nil, "Uniform symbol")
omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.currency = ProtoField.new("currency", "aquis.aquisequities.securitylist.csv.v2026.12.02.currency", ftypes.STRING, nil, nil, nil, "The currency it trades in")
omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.tick_table = ProtoField.new("tick table", "aquis.aquisequities.securitylist.csv.v2026.12.02.ticktable", ftypes.STRING, nil, nil, nil, "The tick table it trades by")
omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.operating_mic = ProtoField.new("operating_mic", "aquis.aquisequities.securitylist.csv.v2026.12.02.operating_mic", ftypes.STRING, nil, nil, nil, "Market Identifier Code of the venue that trades it: AQXE or AQEU")
omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.header_row = ProtoField.new("Header Row", "aquis.aquisequities.securitylist.csv.v2026.12.02.headerrow", ftypes.STRING, nil, nil, nil, "The line naming a file's columns, which states the layout its lines are read in")
omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.line_outside_layout = ProtoField.new("Line Outside Layout", "aquis.aquisequities.securitylist.csv.v2026.12.02.lineoutsidelayout", ftypes.STRING, nil, nil, nil, "A line the layout does not read: no header row, and not the record")

-----------------------------------------------------------------------
-- Declare Dissection Experts
-----------------------------------------------------------------------

-- A line the layout does not read
omi_aquis_aquisequities_securitylist_csv_v2026_12_02.experts.line_outside_layout = ProtoExpert.new("aquis.aquisequities.securitylist.csv.v2026.12.02.lineoutsidelayout.expert", "Line Outside Layout", expert.group.MALFORMED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Protocol Primitives
-----------------------------------------------------------------------

-- The readings a field calls with its own traits, and the line being dissected
aquis_aquisequities_securitylist_csv_v2026_12_02.lines = {}

-- A line split at a delimiter, from an offset: where each field starts, and its length
aquis_aquisequities_securitylist_csv_v2026_12_02.lines.split = function(offset, delimiter)
  local line = aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current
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
aquis_aquisequities_securitylist_csv_v2026_12_02.lines.scan = function(offset, delimiter)
  local line = aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current
  local at = string.find(line, delimiter, offset + 1, true)
  if at == nil then
    return #line - offset, #line + 1
  end
  return at - 1 - offset, at - 1 + #delimiter
end
-- An unsigned integer's text, exactly, as a UInt64: a Lua number holds 15 digits exactly, and more are
-- held in two parts; nil and why where it is not one
aquis_aquisequities_securitylist_csv_v2026_12_02.lines.unsigned = function(text)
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

-- company description
aquis_aquisequities_securitylist_csv_v2026_12_02.company_description = {}

-- company description ends at ","
aquis_aquisequities_securitylist_csv_v2026_12_02.company_description.delimiter = ","
-- company description is text in Ascii
aquis_aquisequities_securitylist_csv_v2026_12_02.company_description.encoding = ENC_ASCII

-- Display: company description
aquis_aquisequities_securitylist_csv_v2026_12_02.company_description.display = function(value)
  return "company description: "..value
end

-- Dissect: company description
aquis_aquisequities_securitylist_csv_v2026_12_02.company_description.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current then
    return nil, "the line stops before company description"
  end
  local index = nil
  if length == nil then
    length, index = aquis_aquisequities_securitylist_csv_v2026_12_02.lines.scan(offset, aquis_aquisequities_securitylist_csv_v2026_12_02.company_description.delimiter)
  end
  local text = string.sub(aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.company_description, buffer(offset, length), text, aquis_aquisequities_securitylist_csv_v2026_12_02.company_description.display(text))
  end
  return index
end

-- security_id
aquis_aquisequities_securitylist_csv_v2026_12_02.security_id = {}

-- security_id ends at ","
aquis_aquisequities_securitylist_csv_v2026_12_02.security_id.delimiter = ","
-- security_id is an unsigned integer

-- Display: security_id
aquis_aquisequities_securitylist_csv_v2026_12_02.security_id.display = function(value)
  return "security_id: "..value
end

-- Dissect: security_id
aquis_aquisequities_securitylist_csv_v2026_12_02.security_id.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current then
    return nil, "the line stops before security_id"
  end
  local index = nil
  if length == nil then
    length, index = aquis_aquisequities_securitylist_csv_v2026_12_02.lines.scan(offset, aquis_aquisequities_securitylist_csv_v2026_12_02.security_id.delimiter)
  end
  local text = string.sub(aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current, offset + 1, offset + length)
  local value, failure = aquis_aquisequities_securitylist_csv_v2026_12_02.lines.unsigned(text)
  if value == nil then
    return nil, "security_id \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.security_id, buffer(offset, length), value, aquis_aquisequities_securitylist_csv_v2026_12_02.security_id.display(tostring(value)))
  end
  return index
end

-- mic
aquis_aquisequities_securitylist_csv_v2026_12_02.mic = {}

-- mic ends at ","
aquis_aquisequities_securitylist_csv_v2026_12_02.mic.delimiter = ","
-- mic is text in Ascii
aquis_aquisequities_securitylist_csv_v2026_12_02.mic.encoding = ENC_ASCII

-- Display: mic
aquis_aquisequities_securitylist_csv_v2026_12_02.mic.display = function(value)
  return "mic: "..value
end

-- Dissect: mic
aquis_aquisequities_securitylist_csv_v2026_12_02.mic.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current then
    return nil, "the line stops before mic"
  end
  local index = nil
  if length == nil then
    length, index = aquis_aquisequities_securitylist_csv_v2026_12_02.lines.scan(offset, aquis_aquisequities_securitylist_csv_v2026_12_02.mic.delimiter)
  end
  local text = string.sub(aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.mic, buffer(offset, length), text, aquis_aquisequities_securitylist_csv_v2026_12_02.mic.display(text))
  end
  return index
end

-- isin
aquis_aquisequities_securitylist_csv_v2026_12_02.isin = {}

-- isin ends at ","
aquis_aquisequities_securitylist_csv_v2026_12_02.isin.delimiter = ","
-- isin is text in Ascii
aquis_aquisequities_securitylist_csv_v2026_12_02.isin.encoding = ENC_ASCII

-- Display: isin
aquis_aquisequities_securitylist_csv_v2026_12_02.isin.display = function(value)
  return "isin: "..value
end

-- Dissect: isin
aquis_aquisequities_securitylist_csv_v2026_12_02.isin.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current then
    return nil, "the line stops before isin"
  end
  local index = nil
  if length == nil then
    length, index = aquis_aquisequities_securitylist_csv_v2026_12_02.lines.scan(offset, aquis_aquisequities_securitylist_csv_v2026_12_02.isin.delimiter)
  end
  local text = string.sub(aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.isin, buffer(offset, length), text, aquis_aquisequities_securitylist_csv_v2026_12_02.isin.display(text))
  end
  return index
end

-- umtf
aquis_aquisequities_securitylist_csv_v2026_12_02.umtf = {}

-- umtf ends at ","
aquis_aquisequities_securitylist_csv_v2026_12_02.umtf.delimiter = ","
-- umtf is text in Ascii
aquis_aquisequities_securitylist_csv_v2026_12_02.umtf.encoding = ENC_ASCII

-- Display: umtf
aquis_aquisequities_securitylist_csv_v2026_12_02.umtf.display = function(value)
  return "umtf: "..value
end

-- Dissect: umtf
aquis_aquisequities_securitylist_csv_v2026_12_02.umtf.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current then
    return nil, "the line stops before umtf"
  end
  local index = nil
  if length == nil then
    length, index = aquis_aquisequities_securitylist_csv_v2026_12_02.lines.scan(offset, aquis_aquisequities_securitylist_csv_v2026_12_02.umtf.delimiter)
  end
  local text = string.sub(aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.umtf, buffer(offset, length), text, aquis_aquisequities_securitylist_csv_v2026_12_02.umtf.display(text))
  end
  return index
end

-- currency
aquis_aquisequities_securitylist_csv_v2026_12_02.currency = {}

-- currency ends at ","
aquis_aquisequities_securitylist_csv_v2026_12_02.currency.delimiter = ","
-- currency is text in Ascii
aquis_aquisequities_securitylist_csv_v2026_12_02.currency.encoding = ENC_ASCII

-- Display: currency
aquis_aquisequities_securitylist_csv_v2026_12_02.currency.display = function(value)
  return "currency: "..value
end

-- Dissect: currency
aquis_aquisequities_securitylist_csv_v2026_12_02.currency.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current then
    return nil, "the line stops before currency"
  end
  local index = nil
  if length == nil then
    length, index = aquis_aquisequities_securitylist_csv_v2026_12_02.lines.scan(offset, aquis_aquisequities_securitylist_csv_v2026_12_02.currency.delimiter)
  end
  local text = string.sub(aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.currency, buffer(offset, length), text, aquis_aquisequities_securitylist_csv_v2026_12_02.currency.display(text))
  end
  return index
end

-- tick table
aquis_aquisequities_securitylist_csv_v2026_12_02.tick_table = {}

-- tick table ends at ","
aquis_aquisequities_securitylist_csv_v2026_12_02.tick_table.delimiter = ","
-- tick table is text in Ascii
aquis_aquisequities_securitylist_csv_v2026_12_02.tick_table.encoding = ENC_ASCII

-- Display: tick table
aquis_aquisequities_securitylist_csv_v2026_12_02.tick_table.display = function(value)
  return "tick table: "..value
end

-- Dissect: tick table
aquis_aquisequities_securitylist_csv_v2026_12_02.tick_table.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current then
    return nil, "the line stops before tick table"
  end
  local index = nil
  if length == nil then
    length, index = aquis_aquisequities_securitylist_csv_v2026_12_02.lines.scan(offset, aquis_aquisequities_securitylist_csv_v2026_12_02.tick_table.delimiter)
  end
  local text = string.sub(aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.tick_table, buffer(offset, length), text, aquis_aquisequities_securitylist_csv_v2026_12_02.tick_table.display(text))
  end
  return index
end

-- operating_mic
aquis_aquisequities_securitylist_csv_v2026_12_02.operating_mic = {}

-- operating_mic ends at ","
aquis_aquisequities_securitylist_csv_v2026_12_02.operating_mic.delimiter = ","
-- operating_mic is text in Ascii
aquis_aquisequities_securitylist_csv_v2026_12_02.operating_mic.encoding = ENC_ASCII

-- Display: operating_mic
aquis_aquisequities_securitylist_csv_v2026_12_02.operating_mic.display = function(value)
  return "operating_mic: "..value
end

-- Dissect: operating_mic
aquis_aquisequities_securitylist_csv_v2026_12_02.operating_mic.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current then
    return nil, "the line stops before operating_mic"
  end
  local index = nil
  if length == nil then
    length, index = aquis_aquisequities_securitylist_csv_v2026_12_02.lines.scan(offset, aquis_aquisequities_securitylist_csv_v2026_12_02.operating_mic.delimiter)
  end
  local text = string.sub(aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.operating_mic, buffer(offset, length), text, aquis_aquisequities_securitylist_csv_v2026_12_02.operating_mic.display(text))
  end
  return index
end


-----------------------------------------------------------------------
-- Protocol Records
-----------------------------------------------------------------------

-- Security
aquis_aquisequities_securitylist_csv_v2026_12_02.record_security = {}

-- The delimiter every field of Security ends at, which its line is split at
aquis_aquisequities_securitylist_csv_v2026_12_02.record_security.delimiter = ","

-- Dissect Fields: Security
-- Split: every field of Security ends at "," and none is quoted, so its line is split once and each field handed its range
aquis_aquisequities_securitylist_csv_v2026_12_02.record_security.fields = function(buffer, offset, packet, parent)
  local starts, lengths = aquis_aquisequities_securitylist_csv_v2026_12_02.lines.split(offset, aquis_aquisequities_securitylist_csv_v2026_12_02.record_security.delimiter)
  if #starts > 8 then
    return nil, "Security: the line has " .. #starts .. " fields, its layout 8"
  end
  local index = nil
  local failure = nil

  -- company description: field 1
  index, failure = aquis_aquisequities_securitylist_csv_v2026_12_02.company_description.dissect(buffer, starts[1], packet, parent, lengths[1])
  if failure ~= nil then
    return nil, failure
  end

  -- security_id: field 2
  index, failure = aquis_aquisequities_securitylist_csv_v2026_12_02.security_id.dissect(buffer, starts[2], packet, parent, lengths[2])
  if failure ~= nil then
    return nil, failure
  end

  -- mic: field 3
  index, failure = aquis_aquisequities_securitylist_csv_v2026_12_02.mic.dissect(buffer, starts[3], packet, parent, lengths[3])
  if failure ~= nil then
    return nil, failure
  end

  -- isin: field 4
  index, failure = aquis_aquisequities_securitylist_csv_v2026_12_02.isin.dissect(buffer, starts[4], packet, parent, lengths[4])
  if failure ~= nil then
    return nil, failure
  end

  -- umtf: field 5
  index, failure = aquis_aquisequities_securitylist_csv_v2026_12_02.umtf.dissect(buffer, starts[5], packet, parent, lengths[5])
  if failure ~= nil then
    return nil, failure
  end

  -- currency: field 6
  index, failure = aquis_aquisequities_securitylist_csv_v2026_12_02.currency.dissect(buffer, starts[6], packet, parent, lengths[6])
  if failure ~= nil then
    return nil, failure
  end

  -- tick table: field 7
  index, failure = aquis_aquisequities_securitylist_csv_v2026_12_02.tick_table.dissect(buffer, starts[7], packet, parent, lengths[7])
  if failure ~= nil then
    return nil, failure
  end

  -- operating_mic: field 8
  index, failure = aquis_aquisequities_securitylist_csv_v2026_12_02.operating_mic.dissect(buffer, starts[8], packet, parent, lengths[8])
  if failure ~= nil then
    return nil, failure
  end

  return #aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current + 1
end

-- Dissect: Security
aquis_aquisequities_securitylist_csv_v2026_12_02.record_security.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.record_security, buffer(), "Security", "Security")
  return aquis_aquisequities_securitylist_csv_v2026_12_02.record_security.fields(buffer, offset, packet, element)
end


-----------------------------------------------------------------------
-- Protocol Lines
-----------------------------------------------------------------------

-- The text between a line's fields, its Packet rule's Delimiter: ","
aquis_aquisequities_securitylist_csv_v2026_12_02.delimiter = ","

-- The character ending a line, its Packet rule's Terminator: 10
aquis_aquisequities_securitylist_csv_v2026_12_02.terminator = "\010"

-- The layouts a file states in its header, in model order: the header lines each states
aquis_aquisequities_securitylist_csv_v2026_12_02.variants = {
  {
    name = "SecurityList.v2026.12.02",
    headers = { "company description,security_id,mic,isin,umtf,currency,tick table,operating_mic" },
  },
}

-- The layout the file's lines are read by: the one its file handler found, the first where none did
aquis_aquisequities_securitylist_csv_v2026_12_02.variant = function()
  if aquis_aquisequities_securitylist_csv_v2026_12_02.file == nil or aquis_aquisequities_securitylist_csv_v2026_12_02.file.variant == nil then
    return 1
  end
  return aquis_aquisequities_securitylist_csv_v2026_12_02.file.variant
end

-- A header line: its layout, and its columns
aquis_aquisequities_securitylist_csv_v2026_12_02.header = function(buffer, packet, parent, variant)
  packet.cols.info = "Header Row"
  local name = aquis_aquisequities_securitylist_csv_v2026_12_02.variants[variant].name
  local item = parent:add(omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.header_row, buffer(), name, "Header Row: " .. name)
  local starts, lengths = aquis_aquisequities_securitylist_csv_v2026_12_02.lines.split(0, aquis_aquisequities_securitylist_csv_v2026_12_02.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Column " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- A line the layout does not read, and why: its fields, as they are
aquis_aquisequities_securitylist_csv_v2026_12_02.outside = function(buffer, packet, parent, reason)
  packet.cols.info = "Line Outside Layout"
  local item = parent:add(omi_aquis_aquisequities_securitylist_csv_v2026_12_02.fields.line_outside_layout, buffer(), reason, "Line Outside Layout: " .. reason)
  item:add_proto_expert_info(omi_aquis_aquisequities_securitylist_csv_v2026_12_02.experts.line_outside_layout, reason)
  local starts, lengths = aquis_aquisequities_securitylist_csv_v2026_12_02.lines.split(0, aquis_aquisequities_securitylist_csv_v2026_12_02.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Field " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- Is a line one of the layout's header lines?
aquis_aquisequities_securitylist_csv_v2026_12_02.headed = function(line, variant)
  for index, header in ipairs(aquis_aquisequities_securitylist_csv_v2026_12_02.variants[variant].headers) do
    if line == header then
      return true
    end
  end
  return false
end

-- Does a line read as the layout's: a header line, or Security?
aquis_aquisequities_securitylist_csv_v2026_12_02.reads = function(buffer, packet, line)
  aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current = line
  local variant = aquis_aquisequities_securitylist_csv_v2026_12_02.variant()
  if aquis_aquisequities_securitylist_csv_v2026_12_02.headed(line, variant) then
    return true
  end
  local index, failure = aquis_aquisequities_securitylist_csv_v2026_12_02.record_security.fields(buffer, 0, packet, nil)
  return failure == nil
end

-- Dissect a line: a header line, or Security, or a line outside the layout
aquis_aquisequities_securitylist_csv_v2026_12_02.line = function(buffer, packet, parent)
  local line = buffer:raw()
  aquis_aquisequities_securitylist_csv_v2026_12_02.lines.current = line
  local variant = aquis_aquisequities_securitylist_csv_v2026_12_02.variant()
  if aquis_aquisequities_securitylist_csv_v2026_12_02.headed(line, variant) then
    return aquis_aquisequities_securitylist_csv_v2026_12_02.header(buffer, packet, parent, variant)
  end

  -- read first with no tree, so a line the layout does not read is shown whole
  local index, failure = aquis_aquisequities_securitylist_csv_v2026_12_02.record_security.fields(buffer, 0, packet, nil)
  if failure ~= nil then
    return aquis_aquisequities_securitylist_csv_v2026_12_02.outside(buffer, packet, parent, failure)
  end

  packet.cols.info = "Security"
  aquis_aquisequities_securitylist_csv_v2026_12_02.record_security.dissect(buffer, 0, packet, parent)
end
-- Dissect Aquis AquisEquities SecurityList Csv 2026.12.02
function omi_aquis_aquisequities_securitylist_csv_v2026_12_02.dissector(buffer, packet, parent)
  packet.cols.protocol = omi_aquis_aquisequities_securitylist_csv_v2026_12_02.name

  local protocol = parent:add(omi_aquis_aquisequities_securitylist_csv_v2026_12_02, buffer(), omi_aquis_aquisequities_securitylist_csv_v2026_12_02.description, "(" .. buffer:len() .. " Bytes)")
  return aquis_aquisequities_securitylist_csv_v2026_12_02.line(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- File Lines
-----------------------------------------------------------------------

-- A file's line, the one at an offset or with none the next, to the terminator: its offset, its text,
-- and its frame's time. The file is read a block at a time, the block kept in the capture's private
-- table; a line read again reads a block of its own
aquis_aquisequities_securitylist_csv_v2026_12_02.read = function(file, capture, offset)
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
    local ends = string.find(block.data, aquis_aquisequities_securitylist_csv_v2026_12_02.terminator, block.at, true)
    if ends ~= nil then
      start = block.offset + block.at - 1
      line = string.sub(block.data, block.at, ends - 1)
      block.at = ends + #aquis_aquisequities_securitylist_csv_v2026_12_02.terminator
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
aquis_aquisequities_securitylist_csv_v2026_12_02.file = {}

-- Exported pdu tags each frame starts with: the dissector it is for, then the end of the tags
aquis_aquisequities_securitylist_csv_v2026_12_02.file.prefix = "\000\012\000\052omi.aquis.aquisequities.securitylist.csv.v2026.12.02\000\000\000\000"

-- The text a file of each layout starts with
aquis_aquisequities_securitylist_csv_v2026_12_02.file.signatures = {
  "company description,security_id,mic,isin,umtf,currency,tick table,operating_mic\010",
}

-- The layout a file's first bytes are the signature of, or nil for a file of no layout
aquis_aquisequities_securitylist_csv_v2026_12_02.file.layout = function(file)
  local first = file:read(80)
  if first == nil then
    return nil
  end
  for index, signature in ipairs(aquis_aquisequities_securitylist_csv_v2026_12_02.file.signatures) do
    if first:sub(1, #signature) == signature then
      return index
    end
  end
  return nil
end

-- A record read into a frame, the one at an offset or with none the next: its offset, nil at the end of the file
aquis_aquisequities_securitylist_csv_v2026_12_02.file.frame = function(file, capture, frame, offset)
  local at, data, seconds, nanoseconds = aquis_aquisequities_securitylist_csv_v2026_12_02.read(file, capture, offset)
  if at == nil then
    return nil
  end
  data = aquis_aquisequities_securitylist_csv_v2026_12_02.file.prefix .. data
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

-- Aquis AquisEquities SecurityList Csv 2026.12.02 (Omi) file handler: a magic number reader, its signatures the magic
aquis_aquisequities_securitylist_csv_v2026_12_02.file.handler = FileHandler.new("Aquis AquisEquities SecurityList Csv 2026.12.02 (Omi)", "omi_aquis_aquisequities_securitylist_csv_v2026_12_02", "Aquis AquisEquities SecurityList Csv 2026.12.02 (Omi) file", "rm")

-- A file of a layout is this protocol's; read from its start, so its first line is the first frame
aquis_aquisequities_securitylist_csv_v2026_12_02.file.handler.read_open = function(file, capture)
  local layout = aquis_aquisequities_securitylist_csv_v2026_12_02.file.layout(file)
  if layout == nil then
    return false
  end
  aquis_aquisequities_securitylist_csv_v2026_12_02.file.variant = layout
  file:seek("set", 0)
  capture.private_table = {}
  capture.encap = wtap_encaps.WIRESHARK_UPPER_PDU
  capture.time_precision = wtap_tsprecs.NSEC
  return true
end

-- The next record, returning its offset in the file
aquis_aquisequities_securitylist_csv_v2026_12_02.file.handler.read = function(file, capture, frame)
  local offset = aquis_aquisequities_securitylist_csv_v2026_12_02.file.frame(file, capture, frame, nil)
  if offset == nil then
    return false
  end
  return offset
end

-- The record at an offset read before
aquis_aquisequities_securitylist_csv_v2026_12_02.file.handler.seek_read = function(file, capture, frame, offset)
  return aquis_aquisequities_securitylist_csv_v2026_12_02.file.frame(file, capture, frame, offset) ~= nil
end

-- Nothing is held open beyond the file Wireshark closes
aquis_aquisequities_securitylist_csv_v2026_12_02.file.handler.read_close = function(file, capture)
  return true
end

aquis_aquisequities_securitylist_csv_v2026_12_02.file.handler.seq_read_close = function(file, capture)
  return true
end

-- Register Aquis AquisEquities SecurityList Csv 2026.12.02 (Omi) files
register_filehandler(aquis_aquisequities_securitylist_csv_v2026_12_02.file.handler)
