-----------------------------------------------------------------------
-- NseIndia NseFo ContractStream Csv v7.1 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: National Stock Exchange of India Ltd
--   Version: 7.1
--   Publication: Tuesday, September 1, 2026
--   Model: NseIndia.NseFo.ContractStream.Csv.v7.1
--   Specification: MTBT_FO_NNF_PROTOCOL_7.1_20260902170959.pdf
--
-- Script:
--   Compiler: 2.0
--   License: GPL-2.0-or-later
--   Authors: Omi Developers
--
-- Usage:
--   Its files state nothing to recognise them by: set Preferences > Protocols >
--   NseIndia NseFo ContractStream Csv 7.1 > Open files, or tshark -o
--   omi.nseindia.nsefo.contractstream.csv.v7.1.open:TRUE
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

-- NseIndia NseFo ContractStream Csv 7.1 Protocol
local omi_nseindia_nsefo_contractstream_csv_v7_1 = Proto("Omi.NseIndia.NseFo.ContractStream.Csv.v7.1", "NseIndia NseFo ContractStream Csv 7.1")

-- Protocol table
local nseindia_nsefo_contractstream_csv_v7_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- NseIndia NseFo ContractStream Csv 7.1 Fields
omi_nseindia_nsefo_contractstream_csv_v7_1.fields.record_stream_file_header = ProtoField.new("Stream File Header", "nseindia.nsefo.contractstream.csv.v7.1.record.streamfileheader", ftypes.STRING, nil, nil, nil, "The file's first line, which holds values of its own")
omi_nseindia_nsefo_contractstream_csv_v7_1.fields.record_contract_stream = ProtoField.new("Contract Stream", "nseindia.nsefo.contractstream.csv.v7.1.record.contractstream", ftypes.STRING, nil, nil)
omi_nseindia_nsefo_contractstream_csv_v7_1.fields.date = ProtoField.new("Date", "nseindia.nsefo.contractstream.csv.v7.1.date", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "When the file was made")
omi_nseindia_nsefo_contractstream_csv_v7_1.fields.contract_count = ProtoField.new("Contract Count", "nseindia.nsefo.contractstream.csv.v7.1.contractcount", ftypes.UINT64, nil, nil, nil, "How many lines follow")
omi_nseindia_nsefo_contractstream_csv_v7_1.fields.message_type = ProtoField.new("Message Type", "nseindia.nsefo.contractstream.csv.v7.1.messagetype", ftypes.STRING, nil, nil, nil, "What the line is")
omi_nseindia_nsefo_contractstream_csv_v7_1.fields.stream_id = ProtoField.new("Stream Id", "nseindia.nsefo.contractstream.csv.v7.1.streamid", ftypes.UINT64, nil, nil, nil, "The stream the contract is on")
omi_nseindia_nsefo_contractstream_csv_v7_1.fields.token_number = ProtoField.new("Token Number", "nseindia.nsefo.contractstream.csv.v7.1.tokennumber", ftypes.UINT64, nil, nil, nil, "The contract's token")
omi_nseindia_nsefo_contractstream_csv_v7_1.fields.instrument = ProtoField.new("Instrument", "nseindia.nsefo.contractstream.csv.v7.1.instrument", ftypes.STRING, nil, nil, nil, "What kind of contract it is")
omi_nseindia_nsefo_contractstream_csv_v7_1.fields.symbol = ProtoField.new("Symbol", "nseindia.nsefo.contractstream.csv.v7.1.symbol", ftypes.STRING, nil, nil, nil, "The contract's underlying")
omi_nseindia_nsefo_contractstream_csv_v7_1.fields.expiry_date = ProtoField.new("Expiry Date", "nseindia.nsefo.contractstream.csv.v7.1.expirydate", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "When the contract expires")
omi_nseindia_nsefo_contractstream_csv_v7_1.fields.strike_price = ProtoField.new("Strike Price", "nseindia.nsefo.contractstream.csv.v7.1.strikeprice", ftypes.INT64, nil, nil, nil, "The strike price, in paise; 0 for a future")
omi_nseindia_nsefo_contractstream_csv_v7_1.fields.option_type = ProtoField.new("Option Type", "nseindia.nsefo.contractstream.csv.v7.1.optiontype", ftypes.STRING, nil, nil, nil, "Call, put or neither")
omi_nseindia_nsefo_contractstream_csv_v7_1.fields.header_row = ProtoField.new("Header Row", "nseindia.nsefo.contractstream.csv.v7.1.headerrow", ftypes.STRING, nil, nil, nil, "The line naming a file's columns, which states the layout its lines are read in")
omi_nseindia_nsefo_contractstream_csv_v7_1.fields.line_outside_layout = ProtoField.new("Line Outside Layout", "nseindia.nsefo.contractstream.csv.v7.1.lineoutsidelayout", ftypes.STRING, nil, nil, nil, "A line the layout does not read: no header row, and not the record")

-----------------------------------------------------------------------
-- Declare Dissection Experts
-----------------------------------------------------------------------

-- A line the layout does not read
omi_nseindia_nsefo_contractstream_csv_v7_1.experts.line_outside_layout = ProtoExpert.new("nseindia.nsefo.contractstream.csv.v7.1.lineoutsidelayout.expert", "Line Outside Layout", expert.group.MALFORMED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Protocol Preferences
-----------------------------------------------------------------------

-- Whether a file is opened as this protocol's: its files state nothing to recognise them by
omi_nseindia_nsefo_contractstream_csv_v7_1.prefs.open = Pref.bool("Open files", false, "Open a file no other reader recognises as NseIndia NseFo ContractStream Csv 7.1: its files state nothing to recognise them by")

-----------------------------------------------------------------------
-- Protocol Primitives
-----------------------------------------------------------------------

-- The readings a field calls with its own traits, and the line being dissected
nseindia_nsefo_contractstream_csv_v7_1.lines = {}

-- A line split at a delimiter, from an offset: where each field starts, and its length
nseindia_nsefo_contractstream_csv_v7_1.lines.split = function(offset, delimiter)
  local line = nseindia_nsefo_contractstream_csv_v7_1.lines.current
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
nseindia_nsefo_contractstream_csv_v7_1.lines.scan = function(offset, delimiter)
  local line = nseindia_nsefo_contractstream_csv_v7_1.lines.current
  local at = string.find(line, delimiter, offset + 1, true)
  if at == nil then
    return #line - offset, #line + 1
  end
  return at - 1 - offset, at - 1 + #delimiter
end
-- A Unix timestamp's text, a count of its unit with up to a count of digits of a fraction of it after a
-- point (seconds to the nanosecond: 9): its seconds and nanoseconds since 1970-01-01 UTC, exactly, the
-- count read as digits so no double rounds it; nil and why where it is not one
nseindia_nsefo_contractstream_csv_v7_1.lines.unix = function(text, digits)
  local whole, fraction = string.match(text, "^(%d+)%.?(%d*)$")
  if whole == nil then
    return nil, "is not a timestamp"
  end
  fraction = string.match(fraction, "^(.-)0*$")
  if #fraction > digits then
    return nil, "has " .. #fraction .. " digits of a fraction, its unit " .. digits
  end
  -- nanoseconds since the epoch, as digits: the whole count of the unit, then its fraction to the nanosecond
  local count = whole .. fraction .. string.rep("0", digits - #fraction)
  count = string.rep("0", 10 - #count) .. count
  if #count > 19 then
    return nil, "overflows a timestamp"
  end
  return tonumber(string.sub(count, 1, #count - 9)), tonumber(string.sub(count, #count - 8))
end
-- An unsigned integer's text, exactly, as a UInt64: a Lua number holds 15 digits exactly, and more are
-- held in two parts; nil and why where it is not one
nseindia_nsefo_contractstream_csv_v7_1.lines.unsigned = function(text)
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
-- A signed integer's text, exactly, as an Int64: a minus sign first where it is negative; nil and why
-- where it is not one
nseindia_nsefo_contractstream_csv_v7_1.lines.signed = function(text)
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
-- A zone's clock around a day: the offset in force before it and, where the zone changes offset near
-- the day, the change (UTC seconds) and the offset after it; no zone changes twice in days
nseindia_nsefo_contractstream_csv_v7_1.lines.reading = function(zone, days)
  local reading = { before = zone.first }
  local from = (days - 2) * 86400
  local to = (days + 3) * 86400
  for index, change in ipairs(zone.changes) do
    if change[1] <= from then
      reading.before = change[2]
    elseif change[1] < to and reading.change == nil then
      reading.change = change[1]
      reading.after = change[2]
    end
  end
  return reading
end

-- The UTC seconds of a wall clock reading (seconds since 1970-01-01 on the zone's clock)
nseindia_nsefo_contractstream_csv_v7_1.lines.utc = function(reading, wall)
  if reading.change == nil then
    return wall - reading.before
  end
  if wall - reading.before < reading.change or wall - reading.after < reading.change then
    return wall - reading.before
  end
  return wall - reading.after
end

-- A count from the Dos epoch, 1980-01-01 00:00:00 on its zone's clock, a minus first where it is signed and
-- before it: the zone's clock reading it is, as seconds and nanoseconds since 1970-01-01; nil and why where
-- it is not one
nseindia_nsefo_contractstream_csv_v7_1.lines.dos = function(text, digits, signed)
  local negative = false
  if signed and string.sub(text, 1, 1) == "-" then
    negative = true
    text = string.sub(text, 2)
  end
  local seconds, nanoseconds = nseindia_nsefo_contractstream_csv_v7_1.lines.unix(text, digits)
  if seconds == nil then
    return nil, nanoseconds
  end
  if negative then
    seconds = -seconds
    if nanoseconds > 0 then
      seconds = seconds - 1
      nanoseconds = 1000000000 - nanoseconds
    end
  end
  return seconds + 315532800, nanoseconds
end

-- The UTC seconds of a zone's clock reading; nil outside the years the zone's changes are written for
nseindia_nsefo_contractstream_csv_v7_1.lines.instant = function(zone, wall)
  if wall < zone.from or wall >= zone.to then
    return nil
  end
  return nseindia_nsefo_contractstream_csv_v7_1.lines.utc(nseindia_nsefo_contractstream_csv_v7_1.lines.reading(zone, math.floor(wall / 86400)), wall)
end

-----------------------------------------------------------------------
-- Protocol Zones
-----------------------------------------------------------------------

-- The zones Dos counts are read in: seconds east of UTC from 1990, then each change (its UTC second, the offset after it), to 2100
nseindia_nsefo_contractstream_csv_v7_1.zones = {}

-- Asia/Kolkata
nseindia_nsefo_contractstream_csv_v7_1.zones["Asia/Kolkata"] = {
  from = 631152000,
  to = 4102444800,
  first = 19800,
  changes = {
  },
}

-----------------------------------------------------------------------
-- Protocol Fields
-----------------------------------------------------------------------

-- Date
nseindia_nsefo_contractstream_csv_v7_1.date = {}

-- Date ends at ","
nseindia_nsefo_contractstream_csv_v7_1.date.delimiter = ","
-- Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsefo_contractstream_csv_v7_1.date.digits = 9
nseindia_nsefo_contractstream_csv_v7_1.date.signed = true
nseindia_nsefo_contractstream_csv_v7_1.date.zone = nseindia_nsefo_contractstream_csv_v7_1.zones["Asia/Kolkata"]

-- Display: Date
nseindia_nsefo_contractstream_csv_v7_1.date.display = function(value)
  return "Date: "..value
end

-- Dissect: Date
nseindia_nsefo_contractstream_csv_v7_1.date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contractstream_csv_v7_1.lines.current then
    return nil, "the line stops before Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contractstream_csv_v7_1.lines.scan(offset, nseindia_nsefo_contractstream_csv_v7_1.date.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contractstream_csv_v7_1.lines.current, offset + 1, offset + length)
  local wall, nanoseconds = nseindia_nsefo_contractstream_csv_v7_1.lines.dos(text, nseindia_nsefo_contractstream_csv_v7_1.date.digits, nseindia_nsefo_contractstream_csv_v7_1.date.signed)
  if wall == nil then
    return nil, "Date \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsefo_contractstream_csv_v7_1.lines.instant(nseindia_nsefo_contractstream_csv_v7_1.date.zone, wall)
    if utc == nil then
      parent:add(range, "Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsefo_contractstream_csv_v7_1.fields.date, range, NSTime(utc, nanoseconds), nseindia_nsefo_contractstream_csv_v7_1.date.display(value))
    end
  end
  return index
end

-- Contract Count
nseindia_nsefo_contractstream_csv_v7_1.contract_count = {}

-- Contract Count ends at ","
nseindia_nsefo_contractstream_csv_v7_1.contract_count.delimiter = ","
-- Contract Count is an unsigned integer

-- Display: Contract Count
nseindia_nsefo_contractstream_csv_v7_1.contract_count.display = function(value)
  return "Contract Count: "..value
end

-- Dissect: Contract Count
nseindia_nsefo_contractstream_csv_v7_1.contract_count.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contractstream_csv_v7_1.lines.current then
    return nil, "the line stops before Contract Count"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contractstream_csv_v7_1.lines.scan(offset, nseindia_nsefo_contractstream_csv_v7_1.contract_count.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contractstream_csv_v7_1.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contractstream_csv_v7_1.lines.unsigned(text)
  if value == nil then
    return nil, "Contract Count \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contractstream_csv_v7_1.fields.contract_count, buffer(offset, length), value, nseindia_nsefo_contractstream_csv_v7_1.contract_count.display(tostring(value)))
  end
  return index
end

-- Message Type
nseindia_nsefo_contractstream_csv_v7_1.message_type = {}

-- Message Type ends at ","
nseindia_nsefo_contractstream_csv_v7_1.message_type.delimiter = ","
-- Message Type is text in Ascii
nseindia_nsefo_contractstream_csv_v7_1.message_type.encoding = ENC_ASCII

-- Display: Message Type
nseindia_nsefo_contractstream_csv_v7_1.message_type.display = function(value)
  return "Message Type: "..value
end

-- Dissect: Message Type
nseindia_nsefo_contractstream_csv_v7_1.message_type.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contractstream_csv_v7_1.lines.current then
    return nil, "the line stops before Message Type"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contractstream_csv_v7_1.lines.scan(offset, nseindia_nsefo_contractstream_csv_v7_1.message_type.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contractstream_csv_v7_1.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contractstream_csv_v7_1.fields.message_type, buffer(offset, length), text, nseindia_nsefo_contractstream_csv_v7_1.message_type.display(text))
  end
  return index
end

-- Stream Id
nseindia_nsefo_contractstream_csv_v7_1.stream_id = {}

-- Stream Id ends at ","
nseindia_nsefo_contractstream_csv_v7_1.stream_id.delimiter = ","
-- Stream Id is an unsigned integer

-- Display: Stream Id
nseindia_nsefo_contractstream_csv_v7_1.stream_id.display = function(value)
  return "Stream Id: "..value
end

-- Dissect: Stream Id
nseindia_nsefo_contractstream_csv_v7_1.stream_id.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contractstream_csv_v7_1.lines.current then
    return nil, "the line stops before Stream Id"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contractstream_csv_v7_1.lines.scan(offset, nseindia_nsefo_contractstream_csv_v7_1.stream_id.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contractstream_csv_v7_1.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contractstream_csv_v7_1.lines.unsigned(text)
  if value == nil then
    return nil, "Stream Id \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contractstream_csv_v7_1.fields.stream_id, buffer(offset, length), value, nseindia_nsefo_contractstream_csv_v7_1.stream_id.display(tostring(value)))
  end
  return index
end

-- Token Number
nseindia_nsefo_contractstream_csv_v7_1.token_number = {}

-- Token Number ends at ","
nseindia_nsefo_contractstream_csv_v7_1.token_number.delimiter = ","
-- Token Number is an unsigned integer

-- Display: Token Number
nseindia_nsefo_contractstream_csv_v7_1.token_number.display = function(value)
  return "Token Number: "..value
end

-- Dissect: Token Number
nseindia_nsefo_contractstream_csv_v7_1.token_number.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contractstream_csv_v7_1.lines.current then
    return nil, "the line stops before Token Number"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contractstream_csv_v7_1.lines.scan(offset, nseindia_nsefo_contractstream_csv_v7_1.token_number.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contractstream_csv_v7_1.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contractstream_csv_v7_1.lines.unsigned(text)
  if value == nil then
    return nil, "Token Number \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contractstream_csv_v7_1.fields.token_number, buffer(offset, length), value, nseindia_nsefo_contractstream_csv_v7_1.token_number.display(tostring(value)))
  end
  return index
end

-- Instrument
nseindia_nsefo_contractstream_csv_v7_1.instrument = {}

-- Instrument ends at ","
nseindia_nsefo_contractstream_csv_v7_1.instrument.delimiter = ","
-- Instrument is text in Ascii
nseindia_nsefo_contractstream_csv_v7_1.instrument.encoding = ENC_ASCII

-- Display: Instrument
nseindia_nsefo_contractstream_csv_v7_1.instrument.display = function(value)
  return "Instrument: "..value
end

-- Dissect: Instrument
nseindia_nsefo_contractstream_csv_v7_1.instrument.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contractstream_csv_v7_1.lines.current then
    return nil, "the line stops before Instrument"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contractstream_csv_v7_1.lines.scan(offset, nseindia_nsefo_contractstream_csv_v7_1.instrument.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contractstream_csv_v7_1.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contractstream_csv_v7_1.fields.instrument, buffer(offset, length), text, nseindia_nsefo_contractstream_csv_v7_1.instrument.display(text))
  end
  return index
end

-- Symbol
nseindia_nsefo_contractstream_csv_v7_1.symbol = {}

-- Symbol ends at ","
nseindia_nsefo_contractstream_csv_v7_1.symbol.delimiter = ","
-- Symbol is text in Ascii
nseindia_nsefo_contractstream_csv_v7_1.symbol.encoding = ENC_ASCII

-- Display: Symbol
nseindia_nsefo_contractstream_csv_v7_1.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
nseindia_nsefo_contractstream_csv_v7_1.symbol.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contractstream_csv_v7_1.lines.current then
    return nil, "the line stops before Symbol"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contractstream_csv_v7_1.lines.scan(offset, nseindia_nsefo_contractstream_csv_v7_1.symbol.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contractstream_csv_v7_1.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contractstream_csv_v7_1.fields.symbol, buffer(offset, length), text, nseindia_nsefo_contractstream_csv_v7_1.symbol.display(text))
  end
  return index
end

-- Expiry Date
nseindia_nsefo_contractstream_csv_v7_1.expiry_date = {}

-- Expiry Date ends at ","
nseindia_nsefo_contractstream_csv_v7_1.expiry_date.delimiter = ","
-- Expiry Date is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsefo_contractstream_csv_v7_1.expiry_date.digits = 9
nseindia_nsefo_contractstream_csv_v7_1.expiry_date.signed = true
nseindia_nsefo_contractstream_csv_v7_1.expiry_date.zone = nseindia_nsefo_contractstream_csv_v7_1.zones["Asia/Kolkata"]

-- Display: Expiry Date
nseindia_nsefo_contractstream_csv_v7_1.expiry_date.display = function(value)
  return "Expiry Date: "..value
end

-- Dissect: Expiry Date
nseindia_nsefo_contractstream_csv_v7_1.expiry_date.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contractstream_csv_v7_1.lines.current then
    return nil, "the line stops before Expiry Date"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contractstream_csv_v7_1.lines.scan(offset, nseindia_nsefo_contractstream_csv_v7_1.expiry_date.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contractstream_csv_v7_1.lines.current, offset + 1, offset + length)
  local wall, nanoseconds = nseindia_nsefo_contractstream_csv_v7_1.lines.dos(text, nseindia_nsefo_contractstream_csv_v7_1.expiry_date.digits, nseindia_nsefo_contractstream_csv_v7_1.expiry_date.signed)
  if wall == nil then
    return nil, "Expiry Date \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsefo_contractstream_csv_v7_1.lines.instant(nseindia_nsefo_contractstream_csv_v7_1.expiry_date.zone, wall)
    if utc == nil then
      parent:add(range, "Expiry Date: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsefo_contractstream_csv_v7_1.fields.expiry_date, range, NSTime(utc, nanoseconds), nseindia_nsefo_contractstream_csv_v7_1.expiry_date.display(value))
    end
  end
  return index
end

-- Strike Price
nseindia_nsefo_contractstream_csv_v7_1.strike_price = {}

-- Strike Price ends at ","
nseindia_nsefo_contractstream_csv_v7_1.strike_price.delimiter = ","
-- Strike Price is a signed integer

-- Display: Strike Price
nseindia_nsefo_contractstream_csv_v7_1.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Dissect: Strike Price
nseindia_nsefo_contractstream_csv_v7_1.strike_price.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contractstream_csv_v7_1.lines.current then
    return nil, "the line stops before Strike Price"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contractstream_csv_v7_1.lines.scan(offset, nseindia_nsefo_contractstream_csv_v7_1.strike_price.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contractstream_csv_v7_1.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsefo_contractstream_csv_v7_1.lines.signed(text)
  if value == nil then
    return nil, "Strike Price \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsefo_contractstream_csv_v7_1.fields.strike_price, buffer(offset, length), value, nseindia_nsefo_contractstream_csv_v7_1.strike_price.display(tostring(value)))
  end
  return index
end

-- Option Type
nseindia_nsefo_contractstream_csv_v7_1.option_type = {}

-- Option Type ends at ","
nseindia_nsefo_contractstream_csv_v7_1.option_type.delimiter = ","
-- Option Type is text in Ascii
nseindia_nsefo_contractstream_csv_v7_1.option_type.encoding = ENC_ASCII

-- Display: Option Type
nseindia_nsefo_contractstream_csv_v7_1.option_type.labels = {
  ["CE"] = "Option Type: Call (CE)",
  ["PE"] = "Option Type: Put (PE)",
  ["XX"] = "Option Type: None (XX)",
}

nseindia_nsefo_contractstream_csv_v7_1.option_type.display = function(value)
  return nseindia_nsefo_contractstream_csv_v7_1.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
nseindia_nsefo_contractstream_csv_v7_1.option_type.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsefo_contractstream_csv_v7_1.lines.current then
    return nil, "the line stops before Option Type"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsefo_contractstream_csv_v7_1.lines.scan(offset, nseindia_nsefo_contractstream_csv_v7_1.option_type.delimiter)
  end
  local text = string.sub(nseindia_nsefo_contractstream_csv_v7_1.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsefo_contractstream_csv_v7_1.fields.option_type, buffer(offset, length), text, nseindia_nsefo_contractstream_csv_v7_1.option_type.display(text))
  end
  return index
end


-----------------------------------------------------------------------
-- Protocol Records
-----------------------------------------------------------------------

-- Stream File Header
nseindia_nsefo_contractstream_csv_v7_1.record_stream_file_header = {}

-- The delimiter every field of Stream File Header ends at, which its line is split at
nseindia_nsefo_contractstream_csv_v7_1.record_stream_file_header.delimiter = ","

-- Dissect Fields: Stream File Header
-- Split: every field of Stream File Header ends at "," and none is quoted, so its line is split once and each field handed its range
nseindia_nsefo_contractstream_csv_v7_1.record_stream_file_header.fields = function(buffer, offset, packet, parent)
  local starts, lengths = nseindia_nsefo_contractstream_csv_v7_1.lines.split(offset, nseindia_nsefo_contractstream_csv_v7_1.record_stream_file_header.delimiter)
  -- its line ends with a delimiter after its last field, which splits off an empty field 3
  if #starts ~= 3 or lengths[3] ~= 0 then
    return nil, "Stream File Header: the line has " .. #starts .. " fields, its layout 2 and a delimiter"
  end
  local index = nil
  local failure = nil

  -- Date: field 1
  index, failure = nseindia_nsefo_contractstream_csv_v7_1.date.dissect(buffer, starts[1], packet, parent, lengths[1])
  if failure ~= nil then
    return nil, failure
  end

  -- Contract Count: field 2
  index, failure = nseindia_nsefo_contractstream_csv_v7_1.contract_count.dissect(buffer, starts[2], packet, parent, lengths[2])
  if failure ~= nil then
    return nil, failure
  end

  return #nseindia_nsefo_contractstream_csv_v7_1.lines.current + 1
end

-- Dissect: Stream File Header
nseindia_nsefo_contractstream_csv_v7_1.record_stream_file_header.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_nseindia_nsefo_contractstream_csv_v7_1.fields.record_stream_file_header, buffer(), "Stream File Header", "Stream File Header")
  return nseindia_nsefo_contractstream_csv_v7_1.record_stream_file_header.fields(buffer, offset, packet, element)
end

-- Contract Stream
nseindia_nsefo_contractstream_csv_v7_1.record_contract_stream = {}

-- The delimiter every field of Contract Stream ends at, which its line is split at
nseindia_nsefo_contractstream_csv_v7_1.record_contract_stream.delimiter = ","

-- Dissect Fields: Contract Stream
-- Split: every field of Contract Stream ends at "," and none is quoted, so its line is split once and each field handed its range
nseindia_nsefo_contractstream_csv_v7_1.record_contract_stream.fields = function(buffer, offset, packet, parent)
  local starts, lengths = nseindia_nsefo_contractstream_csv_v7_1.lines.split(offset, nseindia_nsefo_contractstream_csv_v7_1.record_contract_stream.delimiter)
  if #starts > 8 then
    return nil, "Contract Stream: the line has " .. #starts .. " fields, its layout 8"
  end
  local index = nil
  local failure = nil

  -- Message Type: field 1
  index, failure = nseindia_nsefo_contractstream_csv_v7_1.message_type.dissect(buffer, starts[1], packet, parent, lengths[1])
  if failure ~= nil then
    return nil, failure
  end

  -- Stream Id: field 2
  index, failure = nseindia_nsefo_contractstream_csv_v7_1.stream_id.dissect(buffer, starts[2], packet, parent, lengths[2])
  if failure ~= nil then
    return nil, failure
  end

  -- Token Number: field 3
  index, failure = nseindia_nsefo_contractstream_csv_v7_1.token_number.dissect(buffer, starts[3], packet, parent, lengths[3])
  if failure ~= nil then
    return nil, failure
  end

  -- Instrument: field 4
  index, failure = nseindia_nsefo_contractstream_csv_v7_1.instrument.dissect(buffer, starts[4], packet, parent, lengths[4])
  if failure ~= nil then
    return nil, failure
  end

  -- Symbol: field 5
  index, failure = nseindia_nsefo_contractstream_csv_v7_1.symbol.dissect(buffer, starts[5], packet, parent, lengths[5])
  if failure ~= nil then
    return nil, failure
  end

  -- Expiry Date: field 6
  index, failure = nseindia_nsefo_contractstream_csv_v7_1.expiry_date.dissect(buffer, starts[6], packet, parent, lengths[6])
  if failure ~= nil then
    return nil, failure
  end

  -- Strike Price: field 7
  index, failure = nseindia_nsefo_contractstream_csv_v7_1.strike_price.dissect(buffer, starts[7], packet, parent, lengths[7])
  if failure ~= nil then
    return nil, failure
  end

  -- Option Type: field 8
  index, failure = nseindia_nsefo_contractstream_csv_v7_1.option_type.dissect(buffer, starts[8], packet, parent, lengths[8])
  if failure ~= nil then
    return nil, failure
  end

  return #nseindia_nsefo_contractstream_csv_v7_1.lines.current + 1
end

-- Dissect: Contract Stream
nseindia_nsefo_contractstream_csv_v7_1.record_contract_stream.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_nseindia_nsefo_contractstream_csv_v7_1.fields.record_contract_stream, buffer(), "Contract Stream", "Contract Stream")
  return nseindia_nsefo_contractstream_csv_v7_1.record_contract_stream.fields(buffer, offset, packet, element)
end


-----------------------------------------------------------------------
-- Protocol Lines
-----------------------------------------------------------------------

-- The text between a line's fields, its Packet rule's Delimiter: ","
nseindia_nsefo_contractstream_csv_v7_1.delimiter = ","

-- The character ending a line, its Packet rule's Terminator: 10
nseindia_nsefo_contractstream_csv_v7_1.terminator = "\010"

-- The layouts a file states in its header, in model order: the header lines each states
nseindia_nsefo_contractstream_csv_v7_1.variants = {
  {
    name = "",
    headers = {  },
  },
}

-- The file's first line, Stream File Header: values of its own, not its layout. A line of its fields, each
-- constant as itself, is that line
nseindia_nsefo_contractstream_csv_v7_1.opening = { pattern = "^[^%,]*%,[^%,]*%,$" }

-- Dissect the file's first line, Stream File Header, or a line outside the layout
nseindia_nsefo_contractstream_csv_v7_1.opening.line = function(buffer, packet, parent)
  local index, failure = nseindia_nsefo_contractstream_csv_v7_1.record_stream_file_header.fields(buffer, 0, packet, nil)
  if failure ~= nil then
    return nseindia_nsefo_contractstream_csv_v7_1.outside(buffer, packet, parent, failure)
  end
  packet.cols.info = "Stream File Header"
  nseindia_nsefo_contractstream_csv_v7_1.record_stream_file_header.dissect(buffer, 0, packet, parent)
end

-- The layout the file's lines are read by: the one its file handler found, the first where none did
nseindia_nsefo_contractstream_csv_v7_1.variant = function()
  if nseindia_nsefo_contractstream_csv_v7_1.file == nil or nseindia_nsefo_contractstream_csv_v7_1.file.variant == nil then
    return 1
  end
  return nseindia_nsefo_contractstream_csv_v7_1.file.variant
end

-- A header line: its layout, and its columns
nseindia_nsefo_contractstream_csv_v7_1.header = function(buffer, packet, parent, variant)
  packet.cols.info = "Header Row"
  local name = nseindia_nsefo_contractstream_csv_v7_1.variants[variant].name
  local item = parent:add(omi_nseindia_nsefo_contractstream_csv_v7_1.fields.header_row, buffer(), name, "Header Row: " .. name)
  local starts, lengths = nseindia_nsefo_contractstream_csv_v7_1.lines.split(0, nseindia_nsefo_contractstream_csv_v7_1.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Column " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- A line the layout does not read, and why: its fields, as they are
nseindia_nsefo_contractstream_csv_v7_1.outside = function(buffer, packet, parent, reason)
  packet.cols.info = "Line Outside Layout"
  local item = parent:add(omi_nseindia_nsefo_contractstream_csv_v7_1.fields.line_outside_layout, buffer(), reason, "Line Outside Layout: " .. reason)
  item:add_proto_expert_info(omi_nseindia_nsefo_contractstream_csv_v7_1.experts.line_outside_layout, reason)
  local starts, lengths = nseindia_nsefo_contractstream_csv_v7_1.lines.split(0, nseindia_nsefo_contractstream_csv_v7_1.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Field " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- Is a line one of the layout's header lines?
nseindia_nsefo_contractstream_csv_v7_1.headed = function(line, variant)
  for index, header in ipairs(nseindia_nsefo_contractstream_csv_v7_1.variants[variant].headers) do
    if line == header then
      return true
    end
  end
  return false
end

-- Does a line read as the layout's: a header line, or Contract Stream?
nseindia_nsefo_contractstream_csv_v7_1.reads = function(buffer, packet, line)
  nseindia_nsefo_contractstream_csv_v7_1.lines.current = line
  local variant = nseindia_nsefo_contractstream_csv_v7_1.variant()
  if nseindia_nsefo_contractstream_csv_v7_1.headed(line, variant) then
    return true
  end
  if string.find(line, nseindia_nsefo_contractstream_csv_v7_1.opening.pattern) ~= nil then
    return true
  end
  local index, failure = nseindia_nsefo_contractstream_csv_v7_1.record_contract_stream.fields(buffer, 0, packet, nil)
  return failure == nil
end

-- Dissect a line: a header line, or Contract Stream, or a line outside the layout
nseindia_nsefo_contractstream_csv_v7_1.line = function(buffer, packet, parent)
  local line = buffer:raw()
  nseindia_nsefo_contractstream_csv_v7_1.lines.current = line
  local variant = nseindia_nsefo_contractstream_csv_v7_1.variant()
  if nseindia_nsefo_contractstream_csv_v7_1.headed(line, variant) then
    return nseindia_nsefo_contractstream_csv_v7_1.header(buffer, packet, parent, variant)
  end
  if string.find(line, nseindia_nsefo_contractstream_csv_v7_1.opening.pattern) ~= nil then
    return nseindia_nsefo_contractstream_csv_v7_1.opening.line(buffer, packet, parent)
  end

  -- read first with no tree, so a line the layout does not read is shown whole
  local index, failure = nseindia_nsefo_contractstream_csv_v7_1.record_contract_stream.fields(buffer, 0, packet, nil)
  if failure ~= nil then
    return nseindia_nsefo_contractstream_csv_v7_1.outside(buffer, packet, parent, failure)
  end

  packet.cols.info = "Contract Stream"
  nseindia_nsefo_contractstream_csv_v7_1.record_contract_stream.dissect(buffer, 0, packet, parent)
end
-- Dissect NseIndia NseFo ContractStream Csv 7.1
function omi_nseindia_nsefo_contractstream_csv_v7_1.dissector(buffer, packet, parent)
  packet.cols.protocol = omi_nseindia_nsefo_contractstream_csv_v7_1.name

  local protocol = parent:add(omi_nseindia_nsefo_contractstream_csv_v7_1, buffer(), omi_nseindia_nsefo_contractstream_csv_v7_1.description, "(" .. buffer:len() .. " Bytes)")
  return nseindia_nsefo_contractstream_csv_v7_1.line(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- File Lines
-----------------------------------------------------------------------

-- A file's line, the one at an offset or with none the next, to the terminator: its offset, its text,
-- and its frame's time. The file is read a block at a time, the block kept in the capture's private
-- table; a line read again reads a block of its own
nseindia_nsefo_contractstream_csv_v7_1.read = function(file, capture, offset)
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
    local ends = string.find(block.data, nseindia_nsefo_contractstream_csv_v7_1.terminator, block.at, true)
    if ends ~= nil then
      start = block.offset + block.at - 1
      line = string.sub(block.data, block.at, ends - 1)
      block.at = ends + #nseindia_nsefo_contractstream_csv_v7_1.terminator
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
nseindia_nsefo_contractstream_csv_v7_1.recognize = function(file)
  if omi_nseindia_nsefo_contractstream_csv_v7_1.prefs.open then
    return 1
  end
  return nil
end


-----------------------------------------------------------------------
-- File Handler
-----------------------------------------------------------------------

-- File handler state
nseindia_nsefo_contractstream_csv_v7_1.file = {}

-- Exported pdu tags each frame starts with: the dissector it is for, then the end of the tags
nseindia_nsefo_contractstream_csv_v7_1.file.prefix = "\000\012\000\044omi.nseindia.nsefo.contractstream.csv.v7.1\000\000\000\000\000\000"

-- The layout a file is of, or nil for a file of no layout
nseindia_nsefo_contractstream_csv_v7_1.file.layout = nseindia_nsefo_contractstream_csv_v7_1.recognize

-- A record read into a frame, the one at an offset or with none the next: its offset, nil at the end of the file
nseindia_nsefo_contractstream_csv_v7_1.file.frame = function(file, capture, frame, offset)
  local at, data, seconds, nanoseconds = nseindia_nsefo_contractstream_csv_v7_1.read(file, capture, offset)
  if at == nil then
    return nil
  end
  data = nseindia_nsefo_contractstream_csv_v7_1.file.prefix .. data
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

-- NseIndia NseFo ContractStream Csv 7.1 (Omi) file handler: a heuristic reader, recognising a file by how its records frame
nseindia_nsefo_contractstream_csv_v7_1.file.handler = FileHandler.new("NseIndia NseFo ContractStream Csv 7.1 (Omi)", "omi_nseindia_nsefo_contractstream_csv_v7_1", "NseIndia NseFo ContractStream Csv 7.1 (Omi) file", "rh")

-- A file of a layout is this protocol's; read from its start, so its first line is the first frame
nseindia_nsefo_contractstream_csv_v7_1.file.handler.read_open = function(file, capture)
  local layout = nseindia_nsefo_contractstream_csv_v7_1.file.layout(file)
  if layout == nil then
    return false
  end
  nseindia_nsefo_contractstream_csv_v7_1.file.variant = layout
  file:seek("set", 0)
  capture.private_table = {}
  capture.encap = wtap_encaps.WIRESHARK_UPPER_PDU
  capture.time_precision = wtap_tsprecs.NSEC
  return true
end

-- The next record, returning its offset in the file
nseindia_nsefo_contractstream_csv_v7_1.file.handler.read = function(file, capture, frame)
  local offset = nseindia_nsefo_contractstream_csv_v7_1.file.frame(file, capture, frame, nil)
  if offset == nil then
    return false
  end
  return offset
end

-- The record at an offset read before
nseindia_nsefo_contractstream_csv_v7_1.file.handler.seek_read = function(file, capture, frame, offset)
  return nseindia_nsefo_contractstream_csv_v7_1.file.frame(file, capture, frame, offset) ~= nil
end

-- Nothing is held open beyond the file Wireshark closes
nseindia_nsefo_contractstream_csv_v7_1.file.handler.read_close = function(file, capture)
  return true
end

nseindia_nsefo_contractstream_csv_v7_1.file.handler.seq_read_close = function(file, capture)
  return true
end

-- Register NseIndia NseFo ContractStream Csv 7.1 (Omi) files
register_filehandler(nseindia_nsefo_contractstream_csv_v7_1.file.handler)
