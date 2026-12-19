-----------------------------------------------------------------------
-- NseIndia NseFo ContractMargin Csv v2026.12.17 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: National Stock Exchange of India Ltd
--   Version: 2026.12.17
--   Publication: Thursday, December 17, 2026
--   Model: NseIndia.NseFo.ContractMargin.Csv.v2026.12.17
--
-- Script:
--   Compiler: 2.0
--   License: GPL-2.0-or-later
--   Authors: Omi Developers
--
-- Usage:
--   Its files state nothing to recognise them by: set Preferences > Protocols >
--   NseIndia NseFo ContractMargin Csv 2026.12.17 > Open files, or tshark -o
--   omi.nseindia.nsefo.contractmargin.csv.v2026.12.17.open:TRUE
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

-- NseIndia NseFo ContractMargin Csv 2026.12.17 Protocol
local omi_nseindia_nsefo_contractmargin_csv_v2026_12_17 = Proto("Omi.NseIndia.NseFo.ContractMargin.Csv.v2026.12.17", "NseIndia NseFo ContractMargin Csv 2026.12.17")

-- Protocol table
local nseindia_nsefo_contractmargin_csv_v2026_12_17 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- NseIndia NseFo ContractMargin Csv 2026.12.17 Fields
omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.fields.record_contract_margin = ProtoField.new("Contract Margin", "nseindia.nsefo.contractmargin.csv.v2026.12.17.record.contractmargin", ftypes.STRING, nil, nil)
omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.fields.instrument_name = ProtoField.new("Instrument Name", "nseindia.nsefo.contractmargin.csv.v2026.12.17.instrumentname", ftypes.STRING, nil, nil, nil, "What kind of contract it is")
omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.fields.symbol = ProtoField.new("Symbol", "nseindia.nsefo.contractmargin.csv.v2026.12.17.symbol", ftypes.STRING, nil, nil, nil, "The contract's underlying")
omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.fields.expiry_date = ProtoField.new("Expiry Date", "nseindia.nsefo.contractmargin.csv.v2026.12.17.expirydate", ftypes.STRING, nil, nil, nil, "The day the contract expires")
omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.fields.strike_price = ProtoField.new("Strike Price", "nseindia.nsefo.contractmargin.csv.v2026.12.17.strikeprice", ftypes.DOUBLE, nil, nil, nil, "The option's strike price in rupees; -1 for a future")
omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.fields.option_type = ProtoField.new("Option Type", "nseindia.nsefo.contractmargin.csv.v2026.12.17.optiontype", ftypes.STRING, nil, nil, nil, "Call, put or neither")
omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.fields.ca_level = ProtoField.new("CA Level", "nseindia.nsefo.contractmargin.csv.v2026.12.17.calevel", ftypes.UINT64, nil, nil, nil, "Guess: the contract's corporate action level. 0 on every line read")
omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.fields.total_applicable_elm = ProtoField.new("Total Applicable ELM%", "nseindia.nsefo.contractmargin.csv.v2026.12.17.totalapplicableelm", ftypes.DOUBLE, nil, nil, nil, "Guess: the extreme loss margin the contract bears, in percent")
omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.fields.header_row = ProtoField.new("Header Row", "nseindia.nsefo.contractmargin.csv.v2026.12.17.headerrow", ftypes.STRING, nil, nil, nil, "The line naming a file's columns, which states the layout its lines are read in")
omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.fields.line_outside_layout = ProtoField.new("Line Outside Layout", "nseindia.nsefo.contractmargin.csv.v2026.12.17.lineoutsidelayout", ftypes.STRING, nil, nil, nil, "A line the layout does not read: no header row, and not the record")

-----------------------------------------------------------------------
-- Declare Dissection Experts
-----------------------------------------------------------------------

-- A line the layout does not read
omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.experts.line_outside_layout = ProtoExpert.new("nseindia.nsefo.contractmargin.csv.v2026.12.17.lineoutsidelayout.expert", "Line Outside Layout", expert.group.MALFORMED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Protocol Preferences
-----------------------------------------------------------------------

-- Whether a file is opened as this protocol's: its files state nothing to recognise them by
omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.prefs.open = Pref.bool("Open files", false, "Open a file no other reader recognises as NseIndia NseFo ContractMargin Csv 2026.12.17: its files state nothing to recognise them by")

-----------------------------------------------------------------------
-- Protocol Primitives
-----------------------------------------------------------------------

-- The readings a field calls with its own traits, and the line being dissected
nseindia_nsefo_contractmargin_csv_v2026_12_17.lines = {}

-- A line split at a delimiter, from an offset: where each field starts, and its length
nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.split = function(offset, delimiter)
  local line = nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.current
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
nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.scan = function(offset, delimiter)
  local line = nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.current
  local at = string.find(line, delimiter, offset + 1, true)
  if at == nil then
    return #line - offset, #line + 1
  end
  return at - 1 - offset, at - 1 + #delimiter
end
-- A decimal's text to a count of places, exactly, as the decimal it is (131.05); nil and why where it
-- has more places than zeros, or more digits than 64 bits hold
nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.places = function(text, places)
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
nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.unsigned = function(text)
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
-- Days since 1970-01-01 of a calendar date, or nil for text naming no day: eight digits,
-- or yyyy-mm-dd where the column states its dashes
nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.days = function(text, dashed)
  local year, month, day
  if dashed then
    if #text ~= 10 or string.find(text, "^%d%d%d%d%-%d%d%-%d%d$") == nil then
      return nil
    end
    year = tonumber(string.sub(text, 1, 4))
    month = tonumber(string.sub(text, 6, 7))
    day = tonumber(string.sub(text, 9, 10))
  else
    if #text ~= 8 or string.find(text, "^%d+$") == nil then
      return nil
    end
    year = tonumber(string.sub(text, 1, 4))
    month = tonumber(string.sub(text, 5, 6))
    day = tonumber(string.sub(text, 7, 8))
  end
  local lengths = { 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 }
  if month < 1 or month > 12 or day < 1 then
    return nil
  end
  local length = lengths[month]
  if month == 2 and ((year % 4 == 0 and year % 100 ~= 0) or year % 400 == 0) then
    length = 29
  end
  if day > length then
    return nil
  end
  -- days from the civil calendar, counted in 400 year eras from a year starting in March
  local shifted = year
  if month <= 2 then
    shifted = year - 1
  end
  local era = math.floor(shifted / 400)
  local years = shifted - era * 400
  local days = math.floor((153 * ((month + 9) % 12) + 2) / 5) + day - 1
  local count = years * 365 + math.floor(years / 4) - math.floor(years / 100) + days
  return era * 146097 + count - 719468
end
-- A date naming its month, dd-MMM-yyyy, in capitals (25-JAN-2027) or as a word (17-Dec-2026): yyyy-mm-dd,
-- or nil for text naming no day
nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.named = function(text, capitals)
  local day, name, year = string.match(text, "^(%d%d)%-(%a%a%a)%-(%d%d%d%d)$")
  if day == nil then
    return nil
  end
  local months = { "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" }
  local month = nil
  for index, word in ipairs(months) do
    if capitals then
      word = string.upper(word)
    end
    if name == word then
      month = string.format("%02d", index)
    end
  end
  if month == nil or nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.days(year .. month .. day) == nil then
    return nil
  end
  return year .. "-" .. month .. "-" .. day
end

-----------------------------------------------------------------------
-- Protocol Fields
-----------------------------------------------------------------------

-- Instrument Name
nseindia_nsefo_contractmargin_csv_v2026_12_17.instrument_name = {}

-- Instrument Name ends at ","
nseindia_nsefo_contractmargin_csv_v2026_12_17.instrument_name.delimiter = ","
-- Instrument Name is text in Ascii
nseindia_nsefo_contractmargin_csv_v2026_12_17.instrument_name.encoding = ENC_ASCII

-- Display: Instrument Name
nseindia_nsefo_contractmargin_csv_v2026_12_17.instrument_name.labels = {
  ["FUTIDX"] = "Instrument Name: Index Future (FUTIDX)",
  ["FUTSTK"] = "Instrument Name: Stock Future (FUTSTK)",
  ["OPTIDX"] = "Instrument Name: Index Option (OPTIDX)",
  ["OPTSTK"] = "Instrument Name: Stock Option (OPTSTK)",
}

nseindia_nsefo_contractmargin_csv_v2026_12_17.instrument_name.display = function(value)
  return nseindia_nsefo_contractmargin_csv_v2026_12_17.instrument_name.labels[value] or "Instrument Name: Unknown("..value..")"
end

-- Dissect: Instrument Name
nseindia_nsefo_contractmargin_csv_v2026_12_17.instrument_name.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.current then
    return nil, "the line stops before Instrument Name"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.scan(offset, nseindia_nsefo_contractmargin_csv_v2026_12_17.instrument_name.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.fields.instrument_name, buffer(offset, length), text, nseindia_nsefo_contractmargin_csv_v2026_12_17.instrument_name.display(text))
  end
  return index
end

-- Symbol
nseindia_nsefo_contractmargin_csv_v2026_12_17.symbol = {}

-- Symbol ends at ","
nseindia_nsefo_contractmargin_csv_v2026_12_17.symbol.delimiter = ","
-- Symbol is text in Ascii
nseindia_nsefo_contractmargin_csv_v2026_12_17.symbol.encoding = ENC_ASCII

-- Display: Symbol
nseindia_nsefo_contractmargin_csv_v2026_12_17.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
nseindia_nsefo_contractmargin_csv_v2026_12_17.symbol.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.current then
    return nil, "the line stops before Symbol"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.scan(offset, nseindia_nsefo_contractmargin_csv_v2026_12_17.symbol.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.fields.symbol, buffer(offset, length), text, nseindia_nsefo_contractmargin_csv_v2026_12_17.symbol.display(text))
  end
  return index
end

-- Expiry Date
nseindia_nsefo_contractmargin_csv_v2026_12_17.expiry_date = {}

-- Expiry Date ends at ","
nseindia_nsefo_contractmargin_csv_v2026_12_17.expiry_date.delimiter = ","
-- Expiry Date is a date, dd-MMM-yyyy, shown as yyyy-mm-dd

-- Display: Expiry Date
nseindia_nsefo_contractmargin_csv_v2026_12_17.expiry_date.display = function(value)
  return "Expiry Date: "..value
end

-- Dissect: Expiry Date
nseindia_nsefo_contractmargin_csv_v2026_12_17.expiry_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.current then
    return nil, "the line stops before Expiry Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.scan(offset, nseindia_nsefo_contractmargin_csv_v2026_12_17.expiry_date.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.current, offset + 1, offset + length)
  local value = nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.named(text, true)
  if value == nil then
    return nil, "Expiry Date \"" .. text .. "\" is not a dd-MMM-yyyy date"
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.fields.expiry_date, buffer(offset, length), value, nseindia_nsefo_contractmargin_csv_v2026_12_17.expiry_date.display(value))
  end
  return index
end

-- Strike Price
nseindia_nsefo_contractmargin_csv_v2026_12_17.strike_price = {}

-- Strike Price ends at ","
nseindia_nsefo_contractmargin_csv_v2026_12_17.strike_price.delimiter = ","
-- Strike Price is a decimal of Scale -2: 2 places
nseindia_nsefo_contractmargin_csv_v2026_12_17.strike_price.places = 2

-- Display: Strike Price
nseindia_nsefo_contractmargin_csv_v2026_12_17.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Dissect: Strike Price
nseindia_nsefo_contractmargin_csv_v2026_12_17.strike_price.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.current then
    return nil, "the line stops before Strike Price"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.scan(offset, nseindia_nsefo_contractmargin_csv_v2026_12_17.strike_price.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.current, offset + 1, offset + length)
  local exact, failure = nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.places(text, nseindia_nsefo_contractmargin_csv_v2026_12_17.strike_price.places)
  if exact == nil then
    return nil, "Strike Price \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.fields.strike_price, buffer(offset, length), tonumber(text), nseindia_nsefo_contractmargin_csv_v2026_12_17.strike_price.display(exact))
  end
  return index
end

-- Option Type
nseindia_nsefo_contractmargin_csv_v2026_12_17.option_type = {}

-- Option Type ends at ","
nseindia_nsefo_contractmargin_csv_v2026_12_17.option_type.delimiter = ","
-- Option Type is text in Ascii
nseindia_nsefo_contractmargin_csv_v2026_12_17.option_type.encoding = ENC_ASCII

-- Display: Option Type
nseindia_nsefo_contractmargin_csv_v2026_12_17.option_type.labels = {
  ["CE"] = "Option Type: Call (CE)",
  ["PE"] = "Option Type: Put (PE)",
  ["XX"] = "Option Type: None (XX)",
}

nseindia_nsefo_contractmargin_csv_v2026_12_17.option_type.display = function(value)
  return nseindia_nsefo_contractmargin_csv_v2026_12_17.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
nseindia_nsefo_contractmargin_csv_v2026_12_17.option_type.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.current then
    return nil, "the line stops before Option Type"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.scan(offset, nseindia_nsefo_contractmargin_csv_v2026_12_17.option_type.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.fields.option_type, buffer(offset, length), text, nseindia_nsefo_contractmargin_csv_v2026_12_17.option_type.display(text))
  end
  return index
end

-- CA Level
nseindia_nsefo_contractmargin_csv_v2026_12_17.ca_level = {}

-- CA Level ends at ","
nseindia_nsefo_contractmargin_csv_v2026_12_17.ca_level.delimiter = ","
-- CA Level is an unsigned integer

-- Display: CA Level
nseindia_nsefo_contractmargin_csv_v2026_12_17.ca_level.display = function(value)
  return "CA Level: "..value
end

-- Dissect: CA Level
nseindia_nsefo_contractmargin_csv_v2026_12_17.ca_level.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.current then
    return nil, "the line stops before CA Level"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.scan(offset, nseindia_nsefo_contractmargin_csv_v2026_12_17.ca_level.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.unsigned(text)
  if value == nil then
    return nil, "CA Level \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.fields.ca_level, buffer(offset, length), value, nseindia_nsefo_contractmargin_csv_v2026_12_17.ca_level.display(tostring(value)))
  end
  return index
end

-- Total Applicable ELM%
nseindia_nsefo_contractmargin_csv_v2026_12_17.total_applicable_elm = {}

-- Total Applicable ELM% ends at ","
nseindia_nsefo_contractmargin_csv_v2026_12_17.total_applicable_elm.delimiter = ","
-- Total Applicable ELM% is a decimal of Scale -2: 2 places
nseindia_nsefo_contractmargin_csv_v2026_12_17.total_applicable_elm.places = 2

-- Display: Total Applicable ELM%
nseindia_nsefo_contractmargin_csv_v2026_12_17.total_applicable_elm.display = function(value)
  return "Total Applicable ELM%: "..value
end

-- Dissect: Total Applicable ELM%
nseindia_nsefo_contractmargin_csv_v2026_12_17.total_applicable_elm.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.current then
    return nil, "the line stops before Total Applicable ELM%"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.scan(offset, nseindia_nsefo_contractmargin_csv_v2026_12_17.total_applicable_elm.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.current, offset + 1, offset + length)
  local exact, failure = nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.places(text, nseindia_nsefo_contractmargin_csv_v2026_12_17.total_applicable_elm.places)
  if exact == nil then
    return nil, "Total Applicable ELM% \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.fields.total_applicable_elm, buffer(offset, length), tonumber(text), nseindia_nsefo_contractmargin_csv_v2026_12_17.total_applicable_elm.display(exact))
  end
  return index
end


-----------------------------------------------------------------------
-- Protocol Records
-----------------------------------------------------------------------

-- Contract Margin
nseindia_nsefo_contractmargin_csv_v2026_12_17.record_contract_margin = {}

-- The delimiter every field of Contract Margin ends at, which its line is split at
nseindia_nsefo_contractmargin_csv_v2026_12_17.record_contract_margin.delimiter = ","

-- Dissect Fields: Contract Margin
-- Split: every field of Contract Margin ends at "," and none is quoted, so its line is split once and each field handed its range
nseindia_nsefo_contractmargin_csv_v2026_12_17.record_contract_margin.fields = function(buffer, offset, packet, parent)
  local starts, lengths = nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.split(offset, nseindia_nsefo_contractmargin_csv_v2026_12_17.record_contract_margin.delimiter)
  if #starts > 7 then
    return nil, "Contract Margin: the line has " .. #starts .. " fields, its layout 7"
  end
  local index = nil
  local failure = nil

  -- Instrument Name: field 1
  index, failure = nseindia_nsefo_contractmargin_csv_v2026_12_17.instrument_name.dissect(buffer, starts[1], packet, parent, lengths[1])
  if failure ~= nil then
    return nil, failure
  end

  -- Symbol: field 2
  index, failure = nseindia_nsefo_contractmargin_csv_v2026_12_17.symbol.dissect(buffer, starts[2], packet, parent, lengths[2])
  if failure ~= nil then
    return nil, failure
  end

  -- Expiry Date: field 3
  index, failure = nseindia_nsefo_contractmargin_csv_v2026_12_17.expiry_date.dissect(buffer, starts[3], packet, parent, lengths[3])
  if failure ~= nil then
    return nil, failure
  end

  -- Strike Price: field 4
  index, failure = nseindia_nsefo_contractmargin_csv_v2026_12_17.strike_price.dissect(buffer, starts[4], packet, parent, lengths[4])
  if failure ~= nil then
    return nil, failure
  end

  -- Option Type: field 5
  index, failure = nseindia_nsefo_contractmargin_csv_v2026_12_17.option_type.dissect(buffer, starts[5], packet, parent, lengths[5])
  if failure ~= nil then
    return nil, failure
  end

  -- CA Level: field 6
  index, failure = nseindia_nsefo_contractmargin_csv_v2026_12_17.ca_level.dissect(buffer, starts[6], packet, parent, lengths[6])
  if failure ~= nil then
    return nil, failure
  end

  -- Total Applicable ELM%: field 7
  index, failure = nseindia_nsefo_contractmargin_csv_v2026_12_17.total_applicable_elm.dissect(buffer, starts[7], packet, parent, lengths[7])
  if failure ~= nil then
    return nil, failure
  end

  return #nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.current + 1
end

-- Dissect: Contract Margin
nseindia_nsefo_contractmargin_csv_v2026_12_17.record_contract_margin.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.fields.record_contract_margin, buffer(), "Contract Margin", "Contract Margin")
  return nseindia_nsefo_contractmargin_csv_v2026_12_17.record_contract_margin.fields(buffer, offset, packet, element)
end


-----------------------------------------------------------------------
-- Protocol Lines
-----------------------------------------------------------------------

-- The text between a line's fields, its Packet rule's Delimiter: ","
nseindia_nsefo_contractmargin_csv_v2026_12_17.delimiter = ","

-- The characters ending a line, its Packet rule's Terminator: 13 10
nseindia_nsefo_contractmargin_csv_v2026_12_17.terminator = "\013\010"

-- The layouts a file states in its header, in model order: the header lines each states
nseindia_nsefo_contractmargin_csv_v2026_12_17.variants = {
  {
    name = "",
    headers = {  },
  },
}

-- The layout the file's lines are read by: the one its file handler found, the first where none did
nseindia_nsefo_contractmargin_csv_v2026_12_17.variant = function()
  if nseindia_nsefo_contractmargin_csv_v2026_12_17.file == nil or nseindia_nsefo_contractmargin_csv_v2026_12_17.file.variant == nil then
    return 1
  end
  return nseindia_nsefo_contractmargin_csv_v2026_12_17.file.variant
end

-- A header line: its layout, and its columns
nseindia_nsefo_contractmargin_csv_v2026_12_17.header = function(buffer, packet, parent, variant)
  packet.cols.info = "Header Row"
  local name = nseindia_nsefo_contractmargin_csv_v2026_12_17.variants[variant].name
  local item = parent:add(omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.fields.header_row, buffer(), name, "Header Row: " .. name)
  local starts, lengths = nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.split(0, nseindia_nsefo_contractmargin_csv_v2026_12_17.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Column " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- A line the layout does not read, and why: its fields, as they are
nseindia_nsefo_contractmargin_csv_v2026_12_17.outside = function(buffer, packet, parent, reason)
  packet.cols.info = "Line Outside Layout"
  local item = parent:add(omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.fields.line_outside_layout, buffer(), reason, "Line Outside Layout: " .. reason)
  item:add_proto_expert_info(omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.experts.line_outside_layout, reason)
  local starts, lengths = nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.split(0, nseindia_nsefo_contractmargin_csv_v2026_12_17.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Field " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- Is a line one of the layout's header lines?
nseindia_nsefo_contractmargin_csv_v2026_12_17.headed = function(line, variant)
  for index, header in ipairs(nseindia_nsefo_contractmargin_csv_v2026_12_17.variants[variant].headers) do
    if line == header then
      return true
    end
  end
  return false
end

-- Does a line read as the layout's: a header line, or Contract Margin?
nseindia_nsefo_contractmargin_csv_v2026_12_17.reads = function(buffer, packet, line)
  nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.current = line
  local variant = nseindia_nsefo_contractmargin_csv_v2026_12_17.variant()
  if nseindia_nsefo_contractmargin_csv_v2026_12_17.headed(line, variant) then
    return true
  end
  local index, failure = nseindia_nsefo_contractmargin_csv_v2026_12_17.record_contract_margin.fields(buffer, 0, packet, nil)
  return failure == nil
end

-- Dissect a line: a header line, or Contract Margin, or a line outside the layout
nseindia_nsefo_contractmargin_csv_v2026_12_17.line = function(buffer, packet, parent)
  local line = buffer:raw()
  nseindia_nsefo_contractmargin_csv_v2026_12_17.lines.current = line
  local variant = nseindia_nsefo_contractmargin_csv_v2026_12_17.variant()
  if nseindia_nsefo_contractmargin_csv_v2026_12_17.headed(line, variant) then
    return nseindia_nsefo_contractmargin_csv_v2026_12_17.header(buffer, packet, parent, variant)
  end

  -- read first with no tree, so a line the layout does not read is shown whole
  local index, failure = nseindia_nsefo_contractmargin_csv_v2026_12_17.record_contract_margin.fields(buffer, 0, packet, nil)
  if failure ~= nil then
    return nseindia_nsefo_contractmargin_csv_v2026_12_17.outside(buffer, packet, parent, failure)
  end

  packet.cols.info = "Contract Margin"
  nseindia_nsefo_contractmargin_csv_v2026_12_17.record_contract_margin.dissect(buffer, 0, packet, parent)
end
-- Dissect NseIndia NseFo ContractMargin Csv 2026.12.17
function omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.dissector(buffer, packet, parent)
  packet.cols.protocol = omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.name

  local protocol = parent:add(omi_nseindia_nsefo_contractmargin_csv_v2026_12_17, buffer(), omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.description, "(" .. buffer:len() .. " Bytes)")
  return nseindia_nsefo_contractmargin_csv_v2026_12_17.line(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- File Lines
-----------------------------------------------------------------------

-- A file's line, the one at an offset or with none the next, to the terminator: its offset, its text,
-- and its frame's time. The file is read a block at a time, the block kept in the capture's private
-- table; a line read again reads a block of its own
nseindia_nsefo_contractmargin_csv_v2026_12_17.read = function(file, capture, offset)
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
    local ends = string.find(block.data, nseindia_nsefo_contractmargin_csv_v2026_12_17.terminator, block.at, true)
    if ends ~= nil then
      start = block.offset + block.at - 1
      line = string.sub(block.data, block.at, ends - 1)
      block.at = ends + #nseindia_nsefo_contractmargin_csv_v2026_12_17.terminator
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
-- The layout a file is of where the Open files preference is set; nil for every file where it is not
nseindia_nsefo_contractmargin_csv_v2026_12_17.recognize = function(file)
  if omi_nseindia_nsefo_contractmargin_csv_v2026_12_17.prefs.open then
    return 1
  end
  return nil
end


-----------------------------------------------------------------------
-- File Handler
-----------------------------------------------------------------------

-- File handler state
nseindia_nsefo_contractmargin_csv_v2026_12_17.file = {}

-- Exported pdu tags each frame starts with: the dissector it is for, then the end of the tags
nseindia_nsefo_contractmargin_csv_v2026_12_17.file.prefix = "\000\012\000\052omi.nseindia.nsefo.contractmargin.csv.v2026.12.17\000\000\000\000\000\000\000"

-- The layout a file is of, or nil for a file of no layout
nseindia_nsefo_contractmargin_csv_v2026_12_17.file.layout = nseindia_nsefo_contractmargin_csv_v2026_12_17.recognize

-- A record read into a frame, the one at an offset or with none the next: its offset, nil at the end of the file
nseindia_nsefo_contractmargin_csv_v2026_12_17.file.frame = function(file, capture, frame, offset)
  local at, data, seconds, nanoseconds = nseindia_nsefo_contractmargin_csv_v2026_12_17.read(file, capture, offset)
  if at == nil then
    return nil
  end
  data = nseindia_nsefo_contractmargin_csv_v2026_12_17.file.prefix .. data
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

-- NseIndia NseFo ContractMargin Csv 2026.12.17 (Omi) file handler: a heuristic reader, recognising a file by how its records frame
nseindia_nsefo_contractmargin_csv_v2026_12_17.file.handler = FileHandler.new("NseIndia NseFo ContractMargin Csv 2026.12.17 (Omi)", "omi_nseindia_nsefo_contractmargin_csv_v2026_12_17", "NseIndia NseFo ContractMargin Csv 2026.12.17 (Omi) file", "rh")

-- A file of a layout is this protocol's; read from its start, so its first line is the first frame
nseindia_nsefo_contractmargin_csv_v2026_12_17.file.handler.read_open = function(file, capture)
  local layout = nseindia_nsefo_contractmargin_csv_v2026_12_17.file.layout(file)
  if layout == nil then
    return false
  end
  nseindia_nsefo_contractmargin_csv_v2026_12_17.file.variant = layout
  file:seek("set", 0)
  capture.private_table = {}
  capture.encap = wtap_encaps.WIRESHARK_UPPER_PDU
  capture.time_precision = wtap_tsprecs.NSEC
  return true
end

-- The next record, returning its offset in the file
nseindia_nsefo_contractmargin_csv_v2026_12_17.file.handler.read = function(file, capture, frame)
  local offset = nseindia_nsefo_contractmargin_csv_v2026_12_17.file.frame(file, capture, frame, nil)
  if offset == nil then
    return false
  end
  return offset
end

-- The record at an offset read before
nseindia_nsefo_contractmargin_csv_v2026_12_17.file.handler.seek_read = function(file, capture, frame, offset)
  return nseindia_nsefo_contractmargin_csv_v2026_12_17.file.frame(file, capture, frame, offset) ~= nil
end

-- Nothing is held open beyond the file Wireshark closes
nseindia_nsefo_contractmargin_csv_v2026_12_17.file.handler.read_close = function(file, capture)
  return true
end

nseindia_nsefo_contractmargin_csv_v2026_12_17.file.handler.seq_read_close = function(file, capture)
  return true
end

-- Register NseIndia NseFo ContractMargin Csv 2026.12.17 (Omi) files
register_filehandler(nseindia_nsefo_contractmargin_csv_v2026_12_17.file.handler)
