-----------------------------------------------------------------------
-- NseIndia NseCd SpreadContract Csv v6.4 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: National Stock Exchange of India Ltd
--   Version: 6.4
--   Publication: Saturday, December 19, 2026
--   Model: NseIndia.NseCd.SpreadContract.Csv.v6.4
--   Specification: TP_CUR_Trimmed_NNF_PROTOCOL_6.4_20260930174951.pdf
--   Specification: NSE_MasterData_Technical_Specifications.pdf
--
-- Script:
--   Compiler: 2.0
--   License: GPL-2.0-or-later
--   Authors: Omi Developers
--
-- Usage:
--   Its files state nothing to recognise them by: set Preferences > Protocols >
--   NseIndia NseCd SpreadContract Csv 6.4 > Open files, or tshark -o
--   omi.nseindia.nsecd.spreadcontract.csv.v6.4.open:TRUE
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

-- NseIndia NseCd SpreadContract Csv 6.4 Protocol
local omi_nseindia_nsecd_spreadcontract_csv_v6_4 = Proto("Omi.NseIndia.NseCd.SpreadContract.Csv.v6.4", "NseIndia NseCd SpreadContract Csv 6.4")

-- Protocol table
local nseindia_nsecd_spreadcontract_csv_v6_4 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- NseIndia NseCd SpreadContract Csv 6.4 Fields
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.record_spread_file_header = ProtoField.new("Spread File Header", "nseindia.nsecd.spreadcontract.csv.v6.4.record.spreadfileheader", ftypes.STRING, nil, nil, nil, "The file's first line, which holds values of its own")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.record_spread_contract = ProtoField.new("Spread Contract", "nseindia.nsecd.spreadcontract.csv.v6.4.record.spreadcontract", ftypes.STRING, nil, nil)
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.segment_indicator = ProtoField.new("Segment Indicator", "nseindia.nsecd.spreadcontract.csv.v6.4.segmentindicator", ftypes.STRING, nil, nil, nil, "The text the file opens with")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.version_number = ProtoField.new("Version Number", "nseindia.nsecd.spreadcontract.csv.v6.4.versionnumber", ftypes.STRING, nil, nil, nil, "The trading system's version the file is of")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.token_1 = ProtoField.new("Token 1", "nseindia.nsecd.spreadcontract.csv.v6.4.token1", ftypes.UINT64, nil, nil, nil, "Leg 1's token")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.token_2 = ProtoField.new("Token 2", "nseindia.nsecd.spreadcontract.csv.v6.4.token2", ftypes.UINT64, nil, nil, nil, "Leg 2's token")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.instrument_name_1 = ProtoField.new("Instrument Name 1", "nseindia.nsecd.spreadcontract.csv.v6.4.instrumentname1", ftypes.STRING, nil, nil, nil, "What kind of contract leg 1 is")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.symbol_1 = ProtoField.new("Symbol 1", "nseindia.nsecd.spreadcontract.csv.v6.4.symbol1", ftypes.STRING, nil, nil, nil, "Leg 1's underlying")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.series_1 = ProtoField.new("Series 1", "nseindia.nsecd.spreadcontract.csv.v6.4.series1", ftypes.STRING, nil, nil, nil, "Leg 1's series")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.expiry_date_1 = ProtoField.new("Expiry Date 1", "nseindia.nsecd.spreadcontract.csv.v6.4.expirydate1", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "When leg 1 expires")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.strike_price_1 = ProtoField.new("Strike Price 1", "nseindia.nsecd.spreadcontract.csv.v6.4.strikeprice1", ftypes.INT64, nil, nil, nil, "Leg 1's strike price, in ten-millionths of a rupee; -1 where it is no option")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.option_type_1 = ProtoField.new("Option Type 1", "nseindia.nsecd.spreadcontract.csv.v6.4.optiontype1", ftypes.STRING, nil, nil, nil, "Whether leg 1 is a call, a put or neither")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.ca_level_1 = ProtoField.new("CA Level 1", "nseindia.nsecd.spreadcontract.csv.v6.4.calevel1", ftypes.UINT64, nil, nil, nil, "Leg 1's corporate action level")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.instrument_name_2 = ProtoField.new("Instrument Name 2", "nseindia.nsecd.spreadcontract.csv.v6.4.instrumentname2", ftypes.STRING, nil, nil, nil, "What kind of contract leg 2 is")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.symbol_2 = ProtoField.new("Symbol 2", "nseindia.nsecd.spreadcontract.csv.v6.4.symbol2", ftypes.STRING, nil, nil, nil, "Leg 2's underlying")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.series_2 = ProtoField.new("Series 2", "nseindia.nsecd.spreadcontract.csv.v6.4.series2", ftypes.STRING, nil, nil, nil, "Leg 2's series")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.expiry_date_2 = ProtoField.new("Expiry Date 2", "nseindia.nsecd.spreadcontract.csv.v6.4.expirydate2", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "When leg 2 expires")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.strike_price_2 = ProtoField.new("Strike Price 2", "nseindia.nsecd.spreadcontract.csv.v6.4.strikeprice2", ftypes.INT64, nil, nil, nil, "Leg 2's strike price, in ten-millionths of a rupee; -1 where it is no option")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.option_type_2 = ProtoField.new("Option Type 2", "nseindia.nsecd.spreadcontract.csv.v6.4.optiontype2", ftypes.STRING, nil, nil, nil, "Whether leg 2 is a call, a put or neither")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.ca_level_2 = ProtoField.new("CA Level 2", "nseindia.nsecd.spreadcontract.csv.v6.4.calevel2", ftypes.UINT64, nil, nil, nil, "Leg 2's corporate action level")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.reference_price = ProtoField.new("Reference Price", "nseindia.nsecd.spreadcontract.csv.v6.4.referenceprice", ftypes.INT64, nil, nil, nil, "Leg 1's settlement price, the base of the price difference ranges, in ten-millionths of a rupee")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.day_low_price_diff_range = ProtoField.new("Day Low Price Diff Range", "nseindia.nsecd.spreadcontract.csv.v6.4.daylowpricediffrange", ftypes.INT64, nil, nil, nil, "The day's low price difference, in ten-millionths of a rupee")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.day_high_price_diff_range = ProtoField.new("Day High Price Diff Range", "nseindia.nsecd.spreadcontract.csv.v6.4.dayhighpricediffrange", ftypes.INT64, nil, nil, nil, "The day's high price difference, in ten-millionths of a rupee")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.op_low_price_diff_range = ProtoField.new("Op Low Price Diff Range", "nseindia.nsecd.spreadcontract.csv.v6.4.oplowpricediffrange", ftypes.INT64, nil, nil, nil, "The least price difference an order may have without being rejected, in ten-millionths of a rupee")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.op_high_price_diff_range = ProtoField.new("Op High Price Diff Range", "nseindia.nsecd.spreadcontract.csv.v6.4.ophighpricediffrange", ftypes.INT64, nil, nil, nil, "The highest price difference an order may have without being rejected, in ten-millionths of a rupee")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.board_lot_quantity_1 = ProtoField.new("Board Lot Quantity 1", "nseindia.nsecd.spreadcontract.csv.v6.4.boardlotquantity1", ftypes.UINT64, nil, nil, nil, "Leg 1's regular lot")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.minimum_lot_quantity_1 = ProtoField.new("Minimum Lot Quantity 1", "nseindia.nsecd.spreadcontract.csv.v6.4.minimumlotquantity1", ftypes.UINT64, nil, nil, nil, "Leg 1's least order")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.tick_size_1 = ProtoField.new("Tick Size 1", "nseindia.nsecd.spreadcontract.csv.v6.4.ticksize1", ftypes.INT64, nil, nil, nil, "Leg 1's tick, in ten-millionths of a rupee")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.board_lot_quantity_2 = ProtoField.new("Board Lot Quantity 2", "nseindia.nsecd.spreadcontract.csv.v6.4.boardlotquantity2", ftypes.UINT64, nil, nil, nil, "Leg 2's regular lot")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.minimum_lot_quantity_2 = ProtoField.new("Minimum Lot Quantity 2", "nseindia.nsecd.spreadcontract.csv.v6.4.minimumlotquantity2", ftypes.UINT64, nil, nil, nil, "Leg 2's least order")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.tick_size_2 = ProtoField.new("Tick Size 2", "nseindia.nsecd.spreadcontract.csv.v6.4.ticksize2", ftypes.INT64, nil, nil, nil, "Leg 2's tick, in ten-millionths of a rupee")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.eligibility = ProtoField.new("Eligibility", "nseindia.nsecd.spreadcontract.csv.v6.4.eligibility", ftypes.STRING, nil, nil, nil, "Whether the combination may trade")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.delete_flag = ProtoField.new("Delete Flag", "nseindia.nsecd.spreadcontract.csv.v6.4.deleteflag", ftypes.STRING, nil, nil, nil, "Whether the combination is deleted")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.header_row = ProtoField.new("Header Row", "nseindia.nsecd.spreadcontract.csv.v6.4.headerrow", ftypes.STRING, nil, nil, nil, "The line naming a file's columns, which states the layout its lines are read in")
omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.line_outside_layout = ProtoField.new("Line Outside Layout", "nseindia.nsecd.spreadcontract.csv.v6.4.lineoutsidelayout", ftypes.STRING, nil, nil, nil, "A line the layout does not read: no header row, and not the record")

-----------------------------------------------------------------------
-- Declare Dissection Experts
-----------------------------------------------------------------------

-- A line the layout does not read
omi_nseindia_nsecd_spreadcontract_csv_v6_4.experts.line_outside_layout = ProtoExpert.new("nseindia.nsecd.spreadcontract.csv.v6.4.lineoutsidelayout.expert", "Line Outside Layout", expert.group.MALFORMED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Protocol Preferences
-----------------------------------------------------------------------

-- Whether a file is opened as this protocol's: its files state nothing to recognise them by
omi_nseindia_nsecd_spreadcontract_csv_v6_4.prefs.open = Pref.bool("Open files", false, "Open a file no other reader recognises as NseIndia NseCd SpreadContract Csv 6.4: its files state nothing to recognise them by")

-----------------------------------------------------------------------
-- Protocol Primitives
-----------------------------------------------------------------------

-- The readings a field calls with its own traits, and the line being dissected
nseindia_nsecd_spreadcontract_csv_v6_4.lines = {}

-- A line split at a delimiter, from an offset: where each field starts, and its length
nseindia_nsecd_spreadcontract_csv_v6_4.lines.split = function(offset, delimiter)
  local line = nseindia_nsecd_spreadcontract_csv_v6_4.lines.current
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
nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan = function(offset, delimiter)
  local line = nseindia_nsecd_spreadcontract_csv_v6_4.lines.current
  local at = string.find(line, delimiter, offset + 1, true)
  if at == nil then
    return #line - offset, #line + 1
  end
  return at - 1 - offset, at - 1 + #delimiter
end
-- A Unix timestamp's text, a count of its unit with up to a count of digits of a fraction of it after a
-- point (seconds to the nanosecond: 9): its seconds and nanoseconds since 1970-01-01 UTC, exactly, the
-- count read as digits so no double rounds it; nil and why where it is not one
nseindia_nsecd_spreadcontract_csv_v6_4.lines.unix = function(text, digits)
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
nseindia_nsecd_spreadcontract_csv_v6_4.lines.unsigned = function(text)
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
nseindia_nsecd_spreadcontract_csv_v6_4.lines.signed = function(text)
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
nseindia_nsecd_spreadcontract_csv_v6_4.lines.reading = function(zone, days)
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
nseindia_nsecd_spreadcontract_csv_v6_4.lines.utc = function(reading, wall)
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
nseindia_nsecd_spreadcontract_csv_v6_4.lines.dos = function(text, digits, signed)
  local negative = false
  if signed and string.sub(text, 1, 1) == "-" then
    negative = true
    text = string.sub(text, 2)
  end
  local seconds, nanoseconds = nseindia_nsecd_spreadcontract_csv_v6_4.lines.unix(text, digits)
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
nseindia_nsecd_spreadcontract_csv_v6_4.lines.instant = function(zone, wall)
  if wall < zone.from or wall >= zone.to then
    return nil
  end
  return nseindia_nsecd_spreadcontract_csv_v6_4.lines.utc(nseindia_nsecd_spreadcontract_csv_v6_4.lines.reading(zone, math.floor(wall / 86400)), wall)
end

-----------------------------------------------------------------------
-- Protocol Zones
-----------------------------------------------------------------------

-- The zones Dos counts are read in: seconds east of UTC from 1990, then each change (its UTC second, the offset after it), to 2100
nseindia_nsecd_spreadcontract_csv_v6_4.zones = {}

-- Asia/Kolkata
nseindia_nsecd_spreadcontract_csv_v6_4.zones["Asia/Kolkata"] = {
  from = 631152000,
  to = 4102444800,
  first = 19800,
  changes = {
  },
}

-----------------------------------------------------------------------
-- Protocol Fields
-----------------------------------------------------------------------

-- Segment Indicator
nseindia_nsecd_spreadcontract_csv_v6_4.segment_indicator = {}

-- Segment Indicator ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.segment_indicator.delimiter = "|"
-- Segment Indicator is text in Ascii
nseindia_nsecd_spreadcontract_csv_v6_4.segment_indicator.encoding = ENC_ASCII

-- Display: Segment Indicator
nseindia_nsecd_spreadcontract_csv_v6_4.segment_indicator.display = function(value)
  return "Segment Indicator: "..value
end

-- Dissect: Segment Indicator
nseindia_nsecd_spreadcontract_csv_v6_4.segment_indicator.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Segment Indicator"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.segment_indicator.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.segment_indicator, buffer(offset, length), text, nseindia_nsecd_spreadcontract_csv_v6_4.segment_indicator.display(text))
  end
  return index
end

-- Version Number
nseindia_nsecd_spreadcontract_csv_v6_4.version_number = {}

-- Version Number ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.version_number.delimiter = "|"
-- Version Number is text in Ascii
nseindia_nsecd_spreadcontract_csv_v6_4.version_number.encoding = ENC_ASCII

-- Display: Version Number
nseindia_nsecd_spreadcontract_csv_v6_4.version_number.display = function(value)
  return "Version Number: "..value
end

-- Dissect: Version Number
nseindia_nsecd_spreadcontract_csv_v6_4.version_number.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Version Number"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.version_number.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.version_number, buffer(offset, length), text, nseindia_nsecd_spreadcontract_csv_v6_4.version_number.display(text))
  end
  return index
end

-- Token 1
nseindia_nsecd_spreadcontract_csv_v6_4.token_1 = {}

-- Token 1 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.token_1.delimiter = "|"
-- Token 1 is an unsigned integer

-- Display: Token 1
nseindia_nsecd_spreadcontract_csv_v6_4.token_1.display = function(value)
  return "Token 1: "..value
end

-- Dissect: Token 1
nseindia_nsecd_spreadcontract_csv_v6_4.token_1.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Token 1"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.token_1.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecd_spreadcontract_csv_v6_4.lines.unsigned(text)
  if value == nil then
    return nil, "Token 1 \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.token_1, buffer(offset, length), value, nseindia_nsecd_spreadcontract_csv_v6_4.token_1.display(tostring(value)))
  end
  return index
end

-- Token 2
nseindia_nsecd_spreadcontract_csv_v6_4.token_2 = {}

-- Token 2 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.token_2.delimiter = "|"
-- Token 2 is an unsigned integer

-- Display: Token 2
nseindia_nsecd_spreadcontract_csv_v6_4.token_2.display = function(value)
  return "Token 2: "..value
end

-- Dissect: Token 2
nseindia_nsecd_spreadcontract_csv_v6_4.token_2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Token 2"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.token_2.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecd_spreadcontract_csv_v6_4.lines.unsigned(text)
  if value == nil then
    return nil, "Token 2 \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.token_2, buffer(offset, length), value, nseindia_nsecd_spreadcontract_csv_v6_4.token_2.display(tostring(value)))
  end
  return index
end

-- Instrument Name 1
nseindia_nsecd_spreadcontract_csv_v6_4.instrument_name_1 = {}

-- Instrument Name 1 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.instrument_name_1.delimiter = "|"
-- Instrument Name 1 is text in Ascii
nseindia_nsecd_spreadcontract_csv_v6_4.instrument_name_1.encoding = ENC_ASCII

-- Display: Instrument Name 1
nseindia_nsecd_spreadcontract_csv_v6_4.instrument_name_1.display = function(value)
  return "Instrument Name 1: "..value
end

-- Dissect: Instrument Name 1
nseindia_nsecd_spreadcontract_csv_v6_4.instrument_name_1.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Instrument Name 1"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.instrument_name_1.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.instrument_name_1, buffer(offset, length), text, nseindia_nsecd_spreadcontract_csv_v6_4.instrument_name_1.display(text))
  end
  return index
end

-- Symbol 1
nseindia_nsecd_spreadcontract_csv_v6_4.symbol_1 = {}

-- Symbol 1 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.symbol_1.delimiter = "|"
-- Symbol 1 is text in Ascii
nseindia_nsecd_spreadcontract_csv_v6_4.symbol_1.encoding = ENC_ASCII

-- Display: Symbol 1
nseindia_nsecd_spreadcontract_csv_v6_4.symbol_1.display = function(value)
  return "Symbol 1: "..value
end

-- Dissect: Symbol 1
nseindia_nsecd_spreadcontract_csv_v6_4.symbol_1.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Symbol 1"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.symbol_1.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.symbol_1, buffer(offset, length), text, nseindia_nsecd_spreadcontract_csv_v6_4.symbol_1.display(text))
  end
  return index
end

-- Series 1
nseindia_nsecd_spreadcontract_csv_v6_4.series_1 = {}

-- Series 1 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.series_1.delimiter = "|"
-- Series 1 is text in Ascii
nseindia_nsecd_spreadcontract_csv_v6_4.series_1.encoding = ENC_ASCII

-- Display: Series 1
nseindia_nsecd_spreadcontract_csv_v6_4.series_1.display = function(value)
  return "Series 1: "..value
end

-- Dissect: Series 1
nseindia_nsecd_spreadcontract_csv_v6_4.series_1.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Series 1"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.series_1.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.series_1, buffer(offset, length), text, nseindia_nsecd_spreadcontract_csv_v6_4.series_1.display(text))
  end
  return index
end

-- Expiry Date 1
nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_1 = {}

-- Expiry Date 1 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_1.delimiter = "|"
-- Expiry Date 1 is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_1.digits = 9
nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_1.signed = true
nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_1.zone = nseindia_nsecd_spreadcontract_csv_v6_4.zones["Asia/Kolkata"]

-- Display: Expiry Date 1
nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_1.display = function(value)
  return "Expiry Date 1: "..value
end

-- Dissect: Expiry Date 1
nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_1.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Expiry Date 1"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_1.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  local wall, nanoseconds = nseindia_nsecd_spreadcontract_csv_v6_4.lines.dos(text, nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_1.digits, nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_1.signed)
  if wall == nil then
    return nil, "Expiry Date 1 \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsecd_spreadcontract_csv_v6_4.lines.instant(nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_1.zone, wall)
    if utc == nil then
      parent:add(range, "Expiry Date 1: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.expiry_date_1, range, NSTime(utc, nanoseconds), nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_1.display(value))
    end
  end
  return index
end

-- Strike Price 1
nseindia_nsecd_spreadcontract_csv_v6_4.strike_price_1 = {}

-- Strike Price 1 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.strike_price_1.delimiter = "|"
-- Strike Price 1 is a signed integer

-- Display: Strike Price 1
nseindia_nsecd_spreadcontract_csv_v6_4.strike_price_1.display = function(value)
  return "Strike Price 1: "..value
end

-- Dissect: Strike Price 1
nseindia_nsecd_spreadcontract_csv_v6_4.strike_price_1.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Strike Price 1"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.strike_price_1.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  if text == "-1" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Strike Price 1: No Strike")
    end
    return index
  end
  local value, failure = nseindia_nsecd_spreadcontract_csv_v6_4.lines.signed(text)
  if value == nil then
    return nil, "Strike Price 1 \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.strike_price_1, buffer(offset, length), value, nseindia_nsecd_spreadcontract_csv_v6_4.strike_price_1.display(tostring(value)))
  end
  return index
end

-- Option Type 1
nseindia_nsecd_spreadcontract_csv_v6_4.option_type_1 = {}

-- Option Type 1 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.option_type_1.delimiter = "|"
-- Option Type 1 is text in Ascii
nseindia_nsecd_spreadcontract_csv_v6_4.option_type_1.encoding = ENC_ASCII

-- Display: Option Type 1
nseindia_nsecd_spreadcontract_csv_v6_4.option_type_1.labels = {
  ["CE"] = "Option Type 1: Call (CE)",
  ["PE"] = "Option Type 1: Put (PE)",
  ["XX"] = "Option Type 1: None (XX)",
}

nseindia_nsecd_spreadcontract_csv_v6_4.option_type_1.display = function(value)
  return nseindia_nsecd_spreadcontract_csv_v6_4.option_type_1.labels[value] or "Option Type 1: Unknown("..value..")"
end

-- Dissect: Option Type 1
nseindia_nsecd_spreadcontract_csv_v6_4.option_type_1.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Option Type 1"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.option_type_1.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.option_type_1, buffer(offset, length), text, nseindia_nsecd_spreadcontract_csv_v6_4.option_type_1.display(text))
  end
  return index
end

-- CA Level 1
nseindia_nsecd_spreadcontract_csv_v6_4.ca_level_1 = {}

-- CA Level 1 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.ca_level_1.delimiter = "|"
-- CA Level 1 is an unsigned integer

-- Display: CA Level 1
nseindia_nsecd_spreadcontract_csv_v6_4.ca_level_1.display = function(value)
  return "CA Level 1: "..value
end

-- Dissect: CA Level 1
nseindia_nsecd_spreadcontract_csv_v6_4.ca_level_1.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before CA Level 1"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.ca_level_1.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecd_spreadcontract_csv_v6_4.lines.unsigned(text)
  if value == nil then
    return nil, "CA Level 1 \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.ca_level_1, buffer(offset, length), value, nseindia_nsecd_spreadcontract_csv_v6_4.ca_level_1.display(tostring(value)))
  end
  return index
end

-- Instrument Name 2
nseindia_nsecd_spreadcontract_csv_v6_4.instrument_name_2 = {}

-- Instrument Name 2 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.instrument_name_2.delimiter = "|"
-- Instrument Name 2 is text in Ascii
nseindia_nsecd_spreadcontract_csv_v6_4.instrument_name_2.encoding = ENC_ASCII

-- Display: Instrument Name 2
nseindia_nsecd_spreadcontract_csv_v6_4.instrument_name_2.display = function(value)
  return "Instrument Name 2: "..value
end

-- Dissect: Instrument Name 2
nseindia_nsecd_spreadcontract_csv_v6_4.instrument_name_2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Instrument Name 2"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.instrument_name_2.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.instrument_name_2, buffer(offset, length), text, nseindia_nsecd_spreadcontract_csv_v6_4.instrument_name_2.display(text))
  end
  return index
end

-- Symbol 2
nseindia_nsecd_spreadcontract_csv_v6_4.symbol_2 = {}

-- Symbol 2 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.symbol_2.delimiter = "|"
-- Symbol 2 is text in Ascii
nseindia_nsecd_spreadcontract_csv_v6_4.symbol_2.encoding = ENC_ASCII

-- Display: Symbol 2
nseindia_nsecd_spreadcontract_csv_v6_4.symbol_2.display = function(value)
  return "Symbol 2: "..value
end

-- Dissect: Symbol 2
nseindia_nsecd_spreadcontract_csv_v6_4.symbol_2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Symbol 2"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.symbol_2.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.symbol_2, buffer(offset, length), text, nseindia_nsecd_spreadcontract_csv_v6_4.symbol_2.display(text))
  end
  return index
end

-- Series 2
nseindia_nsecd_spreadcontract_csv_v6_4.series_2 = {}

-- Series 2 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.series_2.delimiter = "|"
-- Series 2 is text in Ascii
nseindia_nsecd_spreadcontract_csv_v6_4.series_2.encoding = ENC_ASCII

-- Display: Series 2
nseindia_nsecd_spreadcontract_csv_v6_4.series_2.display = function(value)
  return "Series 2: "..value
end

-- Dissect: Series 2
nseindia_nsecd_spreadcontract_csv_v6_4.series_2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Series 2"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.series_2.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.series_2, buffer(offset, length), text, nseindia_nsecd_spreadcontract_csv_v6_4.series_2.display(text))
  end
  return index
end

-- Expiry Date 2
nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_2 = {}

-- Expiry Date 2 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_2.delimiter = "|"
-- Expiry Date 2 is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_2.digits = 9
nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_2.signed = true
nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_2.zone = nseindia_nsecd_spreadcontract_csv_v6_4.zones["Asia/Kolkata"]

-- Display: Expiry Date 2
nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_2.display = function(value)
  return "Expiry Date 2: "..value
end

-- Dissect: Expiry Date 2
nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Expiry Date 2"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_2.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  local wall, nanoseconds = nseindia_nsecd_spreadcontract_csv_v6_4.lines.dos(text, nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_2.digits, nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_2.signed)
  if wall == nil then
    return nil, "Expiry Date 2 \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nsecd_spreadcontract_csv_v6_4.lines.instant(nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_2.zone, wall)
    if utc == nil then
      parent:add(range, "Expiry Date 2: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.expiry_date_2, range, NSTime(utc, nanoseconds), nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_2.display(value))
    end
  end
  return index
end

-- Strike Price 2
nseindia_nsecd_spreadcontract_csv_v6_4.strike_price_2 = {}

-- Strike Price 2 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.strike_price_2.delimiter = "|"
-- Strike Price 2 is a signed integer

-- Display: Strike Price 2
nseindia_nsecd_spreadcontract_csv_v6_4.strike_price_2.display = function(value)
  return "Strike Price 2: "..value
end

-- Dissect: Strike Price 2
nseindia_nsecd_spreadcontract_csv_v6_4.strike_price_2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Strike Price 2"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.strike_price_2.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  if text == "-1" then
    if parent ~= nil then
      parent:add(buffer(offset, length), "Strike Price 2: No Strike")
    end
    return index
  end
  local value, failure = nseindia_nsecd_spreadcontract_csv_v6_4.lines.signed(text)
  if value == nil then
    return nil, "Strike Price 2 \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.strike_price_2, buffer(offset, length), value, nseindia_nsecd_spreadcontract_csv_v6_4.strike_price_2.display(tostring(value)))
  end
  return index
end

-- Option Type 2
nseindia_nsecd_spreadcontract_csv_v6_4.option_type_2 = {}

-- Option Type 2 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.option_type_2.delimiter = "|"
-- Option Type 2 is text in Ascii
nseindia_nsecd_spreadcontract_csv_v6_4.option_type_2.encoding = ENC_ASCII

-- Display: Option Type 2
nseindia_nsecd_spreadcontract_csv_v6_4.option_type_2.labels = {
  ["CE"] = "Option Type 2: Call (CE)",
  ["PE"] = "Option Type 2: Put (PE)",
  ["XX"] = "Option Type 2: None (XX)",
}

nseindia_nsecd_spreadcontract_csv_v6_4.option_type_2.display = function(value)
  return nseindia_nsecd_spreadcontract_csv_v6_4.option_type_2.labels[value] or "Option Type 2: Unknown("..value..")"
end

-- Dissect: Option Type 2
nseindia_nsecd_spreadcontract_csv_v6_4.option_type_2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Option Type 2"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.option_type_2.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.option_type_2, buffer(offset, length), text, nseindia_nsecd_spreadcontract_csv_v6_4.option_type_2.display(text))
  end
  return index
end

-- CA Level 2
nseindia_nsecd_spreadcontract_csv_v6_4.ca_level_2 = {}

-- CA Level 2 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.ca_level_2.delimiter = "|"
-- CA Level 2 is an unsigned integer

-- Display: CA Level 2
nseindia_nsecd_spreadcontract_csv_v6_4.ca_level_2.display = function(value)
  return "CA Level 2: "..value
end

-- Dissect: CA Level 2
nseindia_nsecd_spreadcontract_csv_v6_4.ca_level_2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before CA Level 2"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.ca_level_2.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecd_spreadcontract_csv_v6_4.lines.unsigned(text)
  if value == nil then
    return nil, "CA Level 2 \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.ca_level_2, buffer(offset, length), value, nseindia_nsecd_spreadcontract_csv_v6_4.ca_level_2.display(tostring(value)))
  end
  return index
end

-- Reference Price
nseindia_nsecd_spreadcontract_csv_v6_4.reference_price = {}

-- Reference Price ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.reference_price.delimiter = "|"
-- Reference Price is a signed integer

-- Display: Reference Price
nseindia_nsecd_spreadcontract_csv_v6_4.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Dissect: Reference Price
nseindia_nsecd_spreadcontract_csv_v6_4.reference_price.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Reference Price"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.reference_price.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecd_spreadcontract_csv_v6_4.lines.signed(text)
  if value == nil then
    return nil, "Reference Price \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.reference_price, buffer(offset, length), value, nseindia_nsecd_spreadcontract_csv_v6_4.reference_price.display(tostring(value)))
  end
  return index
end

-- Day Low Price Diff Range
nseindia_nsecd_spreadcontract_csv_v6_4.day_low_price_diff_range = {}

-- Day Low Price Diff Range ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.day_low_price_diff_range.delimiter = "|"
-- Day Low Price Diff Range is a signed integer

-- Display: Day Low Price Diff Range
nseindia_nsecd_spreadcontract_csv_v6_4.day_low_price_diff_range.display = function(value)
  return "Day Low Price Diff Range: "..value
end

-- Dissect: Day Low Price Diff Range
nseindia_nsecd_spreadcontract_csv_v6_4.day_low_price_diff_range.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Day Low Price Diff Range"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.day_low_price_diff_range.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecd_spreadcontract_csv_v6_4.lines.signed(text)
  if value == nil then
    return nil, "Day Low Price Diff Range \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.day_low_price_diff_range, buffer(offset, length), value, nseindia_nsecd_spreadcontract_csv_v6_4.day_low_price_diff_range.display(tostring(value)))
  end
  return index
end

-- Day High Price Diff Range
nseindia_nsecd_spreadcontract_csv_v6_4.day_high_price_diff_range = {}

-- Day High Price Diff Range ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.day_high_price_diff_range.delimiter = "|"
-- Day High Price Diff Range is a signed integer

-- Display: Day High Price Diff Range
nseindia_nsecd_spreadcontract_csv_v6_4.day_high_price_diff_range.display = function(value)
  return "Day High Price Diff Range: "..value
end

-- Dissect: Day High Price Diff Range
nseindia_nsecd_spreadcontract_csv_v6_4.day_high_price_diff_range.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Day High Price Diff Range"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.day_high_price_diff_range.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecd_spreadcontract_csv_v6_4.lines.signed(text)
  if value == nil then
    return nil, "Day High Price Diff Range \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.day_high_price_diff_range, buffer(offset, length), value, nseindia_nsecd_spreadcontract_csv_v6_4.day_high_price_diff_range.display(tostring(value)))
  end
  return index
end

-- Op Low Price Diff Range
nseindia_nsecd_spreadcontract_csv_v6_4.op_low_price_diff_range = {}

-- Op Low Price Diff Range ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.op_low_price_diff_range.delimiter = "|"
-- Op Low Price Diff Range is a signed integer

-- Display: Op Low Price Diff Range
nseindia_nsecd_spreadcontract_csv_v6_4.op_low_price_diff_range.display = function(value)
  return "Op Low Price Diff Range: "..value
end

-- Dissect: Op Low Price Diff Range
nseindia_nsecd_spreadcontract_csv_v6_4.op_low_price_diff_range.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Op Low Price Diff Range"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.op_low_price_diff_range.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecd_spreadcontract_csv_v6_4.lines.signed(text)
  if value == nil then
    return nil, "Op Low Price Diff Range \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.op_low_price_diff_range, buffer(offset, length), value, nseindia_nsecd_spreadcontract_csv_v6_4.op_low_price_diff_range.display(tostring(value)))
  end
  return index
end

-- Op High Price Diff Range
nseindia_nsecd_spreadcontract_csv_v6_4.op_high_price_diff_range = {}

-- Op High Price Diff Range ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.op_high_price_diff_range.delimiter = "|"
-- Op High Price Diff Range is a signed integer

-- Display: Op High Price Diff Range
nseindia_nsecd_spreadcontract_csv_v6_4.op_high_price_diff_range.display = function(value)
  return "Op High Price Diff Range: "..value
end

-- Dissect: Op High Price Diff Range
nseindia_nsecd_spreadcontract_csv_v6_4.op_high_price_diff_range.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Op High Price Diff Range"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.op_high_price_diff_range.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecd_spreadcontract_csv_v6_4.lines.signed(text)
  if value == nil then
    return nil, "Op High Price Diff Range \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.op_high_price_diff_range, buffer(offset, length), value, nseindia_nsecd_spreadcontract_csv_v6_4.op_high_price_diff_range.display(tostring(value)))
  end
  return index
end

-- Board Lot Quantity 1
nseindia_nsecd_spreadcontract_csv_v6_4.board_lot_quantity_1 = {}

-- Board Lot Quantity 1 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.board_lot_quantity_1.delimiter = "|"
-- Board Lot Quantity 1 is an unsigned integer

-- Display: Board Lot Quantity 1
nseindia_nsecd_spreadcontract_csv_v6_4.board_lot_quantity_1.display = function(value)
  return "Board Lot Quantity 1: "..value
end

-- Dissect: Board Lot Quantity 1
nseindia_nsecd_spreadcontract_csv_v6_4.board_lot_quantity_1.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Board Lot Quantity 1"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.board_lot_quantity_1.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecd_spreadcontract_csv_v6_4.lines.unsigned(text)
  if value == nil then
    return nil, "Board Lot Quantity 1 \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.board_lot_quantity_1, buffer(offset, length), value, nseindia_nsecd_spreadcontract_csv_v6_4.board_lot_quantity_1.display(tostring(value)))
  end
  return index
end

-- Minimum Lot Quantity 1
nseindia_nsecd_spreadcontract_csv_v6_4.minimum_lot_quantity_1 = {}

-- Minimum Lot Quantity 1 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.minimum_lot_quantity_1.delimiter = "|"
-- Minimum Lot Quantity 1 is an unsigned integer

-- Display: Minimum Lot Quantity 1
nseindia_nsecd_spreadcontract_csv_v6_4.minimum_lot_quantity_1.display = function(value)
  return "Minimum Lot Quantity 1: "..value
end

-- Dissect: Minimum Lot Quantity 1
nseindia_nsecd_spreadcontract_csv_v6_4.minimum_lot_quantity_1.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Minimum Lot Quantity 1"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.minimum_lot_quantity_1.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecd_spreadcontract_csv_v6_4.lines.unsigned(text)
  if value == nil then
    return nil, "Minimum Lot Quantity 1 \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.minimum_lot_quantity_1, buffer(offset, length), value, nseindia_nsecd_spreadcontract_csv_v6_4.minimum_lot_quantity_1.display(tostring(value)))
  end
  return index
end

-- Tick Size 1
nseindia_nsecd_spreadcontract_csv_v6_4.tick_size_1 = {}

-- Tick Size 1 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.tick_size_1.delimiter = "|"
-- Tick Size 1 is a signed integer

-- Display: Tick Size 1
nseindia_nsecd_spreadcontract_csv_v6_4.tick_size_1.display = function(value)
  return "Tick Size 1: "..value
end

-- Dissect: Tick Size 1
nseindia_nsecd_spreadcontract_csv_v6_4.tick_size_1.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Tick Size 1"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.tick_size_1.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecd_spreadcontract_csv_v6_4.lines.signed(text)
  if value == nil then
    return nil, "Tick Size 1 \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.tick_size_1, buffer(offset, length), value, nseindia_nsecd_spreadcontract_csv_v6_4.tick_size_1.display(tostring(value)))
  end
  return index
end

-- Board Lot Quantity 2
nseindia_nsecd_spreadcontract_csv_v6_4.board_lot_quantity_2 = {}

-- Board Lot Quantity 2 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.board_lot_quantity_2.delimiter = "|"
-- Board Lot Quantity 2 is an unsigned integer

-- Display: Board Lot Quantity 2
nseindia_nsecd_spreadcontract_csv_v6_4.board_lot_quantity_2.display = function(value)
  return "Board Lot Quantity 2: "..value
end

-- Dissect: Board Lot Quantity 2
nseindia_nsecd_spreadcontract_csv_v6_4.board_lot_quantity_2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Board Lot Quantity 2"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.board_lot_quantity_2.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecd_spreadcontract_csv_v6_4.lines.unsigned(text)
  if value == nil then
    return nil, "Board Lot Quantity 2 \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.board_lot_quantity_2, buffer(offset, length), value, nseindia_nsecd_spreadcontract_csv_v6_4.board_lot_quantity_2.display(tostring(value)))
  end
  return index
end

-- Minimum Lot Quantity 2
nseindia_nsecd_spreadcontract_csv_v6_4.minimum_lot_quantity_2 = {}

-- Minimum Lot Quantity 2 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.minimum_lot_quantity_2.delimiter = "|"
-- Minimum Lot Quantity 2 is an unsigned integer

-- Display: Minimum Lot Quantity 2
nseindia_nsecd_spreadcontract_csv_v6_4.minimum_lot_quantity_2.display = function(value)
  return "Minimum Lot Quantity 2: "..value
end

-- Dissect: Minimum Lot Quantity 2
nseindia_nsecd_spreadcontract_csv_v6_4.minimum_lot_quantity_2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Minimum Lot Quantity 2"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.minimum_lot_quantity_2.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecd_spreadcontract_csv_v6_4.lines.unsigned(text)
  if value == nil then
    return nil, "Minimum Lot Quantity 2 \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.minimum_lot_quantity_2, buffer(offset, length), value, nseindia_nsecd_spreadcontract_csv_v6_4.minimum_lot_quantity_2.display(tostring(value)))
  end
  return index
end

-- Tick Size 2
nseindia_nsecd_spreadcontract_csv_v6_4.tick_size_2 = {}

-- Tick Size 2 ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.tick_size_2.delimiter = "|"
-- Tick Size 2 is a signed integer

-- Display: Tick Size 2
nseindia_nsecd_spreadcontract_csv_v6_4.tick_size_2.display = function(value)
  return "Tick Size 2: "..value
end

-- Dissect: Tick Size 2
nseindia_nsecd_spreadcontract_csv_v6_4.tick_size_2.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Tick Size 2"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.tick_size_2.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  local value, failure = nseindia_nsecd_spreadcontract_csv_v6_4.lines.signed(text)
  if value == nil then
    return nil, "Tick Size 2 \"" .. text .. "\" " .. failure
  end
  if parent ~= nil then
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.tick_size_2, buffer(offset, length), value, nseindia_nsecd_spreadcontract_csv_v6_4.tick_size_2.display(tostring(value)))
  end
  return index
end

-- Eligibility
nseindia_nsecd_spreadcontract_csv_v6_4.eligibility = {}

-- Eligibility ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.eligibility.delimiter = "|"
-- Eligibility is text in Ascii
nseindia_nsecd_spreadcontract_csv_v6_4.eligibility.encoding = ENC_ASCII

-- Display: Eligibility
nseindia_nsecd_spreadcontract_csv_v6_4.eligibility.labels = {
  ["1"] = "Eligibility: Eligible (1)",
  ["0"] = "Eligibility: Not Eligible (0)",
}

nseindia_nsecd_spreadcontract_csv_v6_4.eligibility.display = function(value)
  return nseindia_nsecd_spreadcontract_csv_v6_4.eligibility.labels[value] or "Eligibility: Unknown("..value..")"
end

-- Dissect: Eligibility
nseindia_nsecd_spreadcontract_csv_v6_4.eligibility.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Eligibility"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.eligibility.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.eligibility, buffer(offset, length), text, nseindia_nsecd_spreadcontract_csv_v6_4.eligibility.display(text))
  end
  return index
end

-- Delete Flag
nseindia_nsecd_spreadcontract_csv_v6_4.delete_flag = {}

-- Delete Flag ends at "|"
nseindia_nsecd_spreadcontract_csv_v6_4.delete_flag.delimiter = "|"
-- Delete Flag is text in Ascii
nseindia_nsecd_spreadcontract_csv_v6_4.delete_flag.encoding = ENC_ASCII

-- Display: Delete Flag
nseindia_nsecd_spreadcontract_csv_v6_4.delete_flag.labels = {
  ["N"] = "Delete Flag: Active (N)",
  ["Y"] = "Delete Flag: Deleted (Y)",
}

nseindia_nsecd_spreadcontract_csv_v6_4.delete_flag.display = function(value)
  return nseindia_nsecd_spreadcontract_csv_v6_4.delete_flag.labels[value] or "Delete Flag: Unknown("..value..")"
end

-- Dissect: Delete Flag
nseindia_nsecd_spreadcontract_csv_v6_4.delete_flag.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current then
    return nil, "the line stops before Delete Flag"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nsecd_spreadcontract_csv_v6_4.lines.scan(offset, nseindia_nsecd_spreadcontract_csv_v6_4.delete_flag.delimiter)
  end
  local text = string.sub(nseindia_nsecd_spreadcontract_csv_v6_4.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.delete_flag, buffer(offset, length), text, nseindia_nsecd_spreadcontract_csv_v6_4.delete_flag.display(text))
  end
  return index
end


-----------------------------------------------------------------------
-- Protocol Records
-----------------------------------------------------------------------

-- Spread File Header
nseindia_nsecd_spreadcontract_csv_v6_4.record_spread_file_header = {}

-- The delimiter every field of Spread File Header ends at, which its line is split at
nseindia_nsecd_spreadcontract_csv_v6_4.record_spread_file_header.delimiter = "|"

-- Dissect Fields: Spread File Header
-- Split: every field of Spread File Header ends at "|" and none is quoted, so its line is split once and each field handed its range
nseindia_nsecd_spreadcontract_csv_v6_4.record_spread_file_header.fields = function(buffer, offset, packet, parent)
  local starts, lengths = nseindia_nsecd_spreadcontract_csv_v6_4.lines.split(offset, nseindia_nsecd_spreadcontract_csv_v6_4.record_spread_file_header.delimiter)
  -- its line ends with a delimiter after its last field, which splits off an empty field 3
  if #starts ~= 3 or lengths[3] ~= 0 then
    return nil, "Spread File Header: the line has " .. #starts .. " fields, its layout 2 and a delimiter"
  end
  local index = nil
  local failure = nil

  -- Segment Indicator: field 1
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.segment_indicator.dissect(buffer, starts[1], packet, parent, lengths[1])
  if failure ~= nil then
    return nil, failure
  end

  -- Version Number: field 2
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.version_number.dissect(buffer, starts[2], packet, parent, lengths[2])
  if failure ~= nil then
    return nil, failure
  end

  return #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current + 1
end

-- Dissect: Spread File Header
nseindia_nsecd_spreadcontract_csv_v6_4.record_spread_file_header.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.record_spread_file_header, buffer(), "Spread File Header", "Spread File Header")
  return nseindia_nsecd_spreadcontract_csv_v6_4.record_spread_file_header.fields(buffer, offset, packet, element)
end

-- Spread Contract
nseindia_nsecd_spreadcontract_csv_v6_4.record_spread_contract = {}

-- The delimiter every field of Spread Contract ends at, which its line is split at
nseindia_nsecd_spreadcontract_csv_v6_4.record_spread_contract.delimiter = "|"

-- Dissect Fields: Spread Contract
-- Split: every field of Spread Contract ends at "|" and none is quoted, so its line is split once and each field handed its range
nseindia_nsecd_spreadcontract_csv_v6_4.record_spread_contract.fields = function(buffer, offset, packet, parent)
  local starts, lengths = nseindia_nsecd_spreadcontract_csv_v6_4.lines.split(offset, nseindia_nsecd_spreadcontract_csv_v6_4.record_spread_contract.delimiter)
  if #starts > 29 then
    return nil, "Spread Contract: the line has " .. #starts .. " fields, its layout 29"
  end
  local index = nil
  local failure = nil

  -- Token 1: field 1
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.token_1.dissect(buffer, starts[1], packet, parent, lengths[1])
  if failure ~= nil then
    return nil, failure
  end

  -- Token 2: field 2
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.token_2.dissect(buffer, starts[2], packet, parent, lengths[2])
  if failure ~= nil then
    return nil, failure
  end

  -- Instrument Name 1: field 3
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.instrument_name_1.dissect(buffer, starts[3], packet, parent, lengths[3])
  if failure ~= nil then
    return nil, failure
  end

  -- Symbol 1: field 4
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.symbol_1.dissect(buffer, starts[4], packet, parent, lengths[4])
  if failure ~= nil then
    return nil, failure
  end

  -- Series 1: field 5
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.series_1.dissect(buffer, starts[5], packet, parent, lengths[5])
  if failure ~= nil then
    return nil, failure
  end

  -- Expiry Date 1: field 6
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_1.dissect(buffer, starts[6], packet, parent, lengths[6])
  if failure ~= nil then
    return nil, failure
  end

  -- Strike Price 1: field 7
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.strike_price_1.dissect(buffer, starts[7], packet, parent, lengths[7])
  if failure ~= nil then
    return nil, failure
  end

  -- Option Type 1: field 8
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.option_type_1.dissect(buffer, starts[8], packet, parent, lengths[8])
  if failure ~= nil then
    return nil, failure
  end

  -- CA Level 1: field 9
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.ca_level_1.dissect(buffer, starts[9], packet, parent, lengths[9])
  if failure ~= nil then
    return nil, failure
  end

  -- Instrument Name 2: field 10
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.instrument_name_2.dissect(buffer, starts[10], packet, parent, lengths[10])
  if failure ~= nil then
    return nil, failure
  end

  -- Symbol 2: field 11
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.symbol_2.dissect(buffer, starts[11], packet, parent, lengths[11])
  if failure ~= nil then
    return nil, failure
  end

  -- Series 2: field 12
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.series_2.dissect(buffer, starts[12], packet, parent, lengths[12])
  if failure ~= nil then
    return nil, failure
  end

  -- Expiry Date 2: field 13
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.expiry_date_2.dissect(buffer, starts[13], packet, parent, lengths[13])
  if failure ~= nil then
    return nil, failure
  end

  -- Strike Price 2: field 14
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.strike_price_2.dissect(buffer, starts[14], packet, parent, lengths[14])
  if failure ~= nil then
    return nil, failure
  end

  -- Option Type 2: field 15
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.option_type_2.dissect(buffer, starts[15], packet, parent, lengths[15])
  if failure ~= nil then
    return nil, failure
  end

  -- CA Level 2: field 16
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.ca_level_2.dissect(buffer, starts[16], packet, parent, lengths[16])
  if failure ~= nil then
    return nil, failure
  end

  -- Reference Price: field 17
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.reference_price.dissect(buffer, starts[17], packet, parent, lengths[17])
  if failure ~= nil then
    return nil, failure
  end

  -- Day Low Price Diff Range: field 18
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.day_low_price_diff_range.dissect(buffer, starts[18], packet, parent, lengths[18])
  if failure ~= nil then
    return nil, failure
  end

  -- Day High Price Diff Range: field 19
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.day_high_price_diff_range.dissect(buffer, starts[19], packet, parent, lengths[19])
  if failure ~= nil then
    return nil, failure
  end

  -- Op Low Price Diff Range: field 20
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.op_low_price_diff_range.dissect(buffer, starts[20], packet, parent, lengths[20])
  if failure ~= nil then
    return nil, failure
  end

  -- Op High Price Diff Range: field 21
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.op_high_price_diff_range.dissect(buffer, starts[21], packet, parent, lengths[21])
  if failure ~= nil then
    return nil, failure
  end

  -- Board Lot Quantity 1: field 22
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.board_lot_quantity_1.dissect(buffer, starts[22], packet, parent, lengths[22])
  if failure ~= nil then
    return nil, failure
  end

  -- Minimum Lot Quantity 1: field 23
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.minimum_lot_quantity_1.dissect(buffer, starts[23], packet, parent, lengths[23])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 1: field 24
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.tick_size_1.dissect(buffer, starts[24], packet, parent, lengths[24])
  if failure ~= nil then
    return nil, failure
  end

  -- Board Lot Quantity 2: field 25
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.board_lot_quantity_2.dissect(buffer, starts[25], packet, parent, lengths[25])
  if failure ~= nil then
    return nil, failure
  end

  -- Minimum Lot Quantity 2: field 26
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.minimum_lot_quantity_2.dissect(buffer, starts[26], packet, parent, lengths[26])
  if failure ~= nil then
    return nil, failure
  end

  -- Tick Size 2: field 27
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.tick_size_2.dissect(buffer, starts[27], packet, parent, lengths[27])
  if failure ~= nil then
    return nil, failure
  end

  -- Eligibility: field 28
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.eligibility.dissect(buffer, starts[28], packet, parent, lengths[28])
  if failure ~= nil then
    return nil, failure
  end

  -- Delete Flag: field 29
  index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.delete_flag.dissect(buffer, starts[29], packet, parent, lengths[29])
  if failure ~= nil then
    return nil, failure
  end

  return #nseindia_nsecd_spreadcontract_csv_v6_4.lines.current + 1
end

-- Dissect: Spread Contract
nseindia_nsecd_spreadcontract_csv_v6_4.record_spread_contract.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.record_spread_contract, buffer(), "Spread Contract", "Spread Contract")
  return nseindia_nsecd_spreadcontract_csv_v6_4.record_spread_contract.fields(buffer, offset, packet, element)
end


-----------------------------------------------------------------------
-- Protocol Lines
-----------------------------------------------------------------------

-- The text between a line's fields, its Packet rule's Delimiter: "|"
nseindia_nsecd_spreadcontract_csv_v6_4.delimiter = "|"

-- The character ending a line, its Packet rule's Terminator: 10
nseindia_nsecd_spreadcontract_csv_v6_4.terminator = "\010"

-- The layouts a file states in its header, in model order: the header lines each states
nseindia_nsecd_spreadcontract_csv_v6_4.variants = {
  {
    name = "",
    headers = {  },
  },
}

-- The file's first line, Spread File Header: values of its own, not its layout. A line of its fields, each
-- constant as itself, is that line
nseindia_nsecd_spreadcontract_csv_v6_4.opening = { pattern = "^[^%|]*%|[^%|]*%|$" }

-- Dissect the file's first line, Spread File Header, or a line outside the layout
nseindia_nsecd_spreadcontract_csv_v6_4.opening.line = function(buffer, packet, parent)
  local index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.record_spread_file_header.fields(buffer, 0, packet, nil)
  if failure ~= nil then
    return nseindia_nsecd_spreadcontract_csv_v6_4.outside(buffer, packet, parent, failure)
  end
  packet.cols.info = "Spread File Header"
  nseindia_nsecd_spreadcontract_csv_v6_4.record_spread_file_header.dissect(buffer, 0, packet, parent)
end

-- The layout the file's lines are read by: the one its file handler found, the first where none did
nseindia_nsecd_spreadcontract_csv_v6_4.variant = function()
  if nseindia_nsecd_spreadcontract_csv_v6_4.file == nil or nseindia_nsecd_spreadcontract_csv_v6_4.file.variant == nil then
    return 1
  end
  return nseindia_nsecd_spreadcontract_csv_v6_4.file.variant
end

-- A header line: its layout, and its columns
nseindia_nsecd_spreadcontract_csv_v6_4.header = function(buffer, packet, parent, variant)
  packet.cols.info = "Header Row"
  local name = nseindia_nsecd_spreadcontract_csv_v6_4.variants[variant].name
  local item = parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.header_row, buffer(), name, "Header Row: " .. name)
  local starts, lengths = nseindia_nsecd_spreadcontract_csv_v6_4.lines.split(0, nseindia_nsecd_spreadcontract_csv_v6_4.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Column " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- A line the layout does not read, and why: its fields, as they are
nseindia_nsecd_spreadcontract_csv_v6_4.outside = function(buffer, packet, parent, reason)
  packet.cols.info = "Line Outside Layout"
  local item = parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4.fields.line_outside_layout, buffer(), reason, "Line Outside Layout: " .. reason)
  item:add_proto_expert_info(omi_nseindia_nsecd_spreadcontract_csv_v6_4.experts.line_outside_layout, reason)
  local starts, lengths = nseindia_nsecd_spreadcontract_csv_v6_4.lines.split(0, nseindia_nsecd_spreadcontract_csv_v6_4.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Field " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- Is a line one of the layout's header lines?
nseindia_nsecd_spreadcontract_csv_v6_4.headed = function(line, variant)
  for index, header in ipairs(nseindia_nsecd_spreadcontract_csv_v6_4.variants[variant].headers) do
    if line == header then
      return true
    end
  end
  return false
end

-- Does a line read as the layout's: a header line, or Spread Contract?
nseindia_nsecd_spreadcontract_csv_v6_4.reads = function(buffer, packet, line)
  nseindia_nsecd_spreadcontract_csv_v6_4.lines.current = line
  local variant = nseindia_nsecd_spreadcontract_csv_v6_4.variant()
  if nseindia_nsecd_spreadcontract_csv_v6_4.headed(line, variant) then
    return true
  end
  if string.find(line, nseindia_nsecd_spreadcontract_csv_v6_4.opening.pattern) ~= nil then
    return true
  end
  local index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.record_spread_contract.fields(buffer, 0, packet, nil)
  return failure == nil
end

-- Dissect a line: a header line, or Spread Contract, or a line outside the layout
nseindia_nsecd_spreadcontract_csv_v6_4.line = function(buffer, packet, parent)
  local line = buffer:raw()
  nseindia_nsecd_spreadcontract_csv_v6_4.lines.current = line
  local variant = nseindia_nsecd_spreadcontract_csv_v6_4.variant()
  if nseindia_nsecd_spreadcontract_csv_v6_4.headed(line, variant) then
    return nseindia_nsecd_spreadcontract_csv_v6_4.header(buffer, packet, parent, variant)
  end
  if string.find(line, nseindia_nsecd_spreadcontract_csv_v6_4.opening.pattern) ~= nil then
    return nseindia_nsecd_spreadcontract_csv_v6_4.opening.line(buffer, packet, parent)
  end

  -- read first with no tree, so a line the layout does not read is shown whole
  local index, failure = nseindia_nsecd_spreadcontract_csv_v6_4.record_spread_contract.fields(buffer, 0, packet, nil)
  if failure ~= nil then
    return nseindia_nsecd_spreadcontract_csv_v6_4.outside(buffer, packet, parent, failure)
  end

  packet.cols.info = "Spread Contract"
  nseindia_nsecd_spreadcontract_csv_v6_4.record_spread_contract.dissect(buffer, 0, packet, parent)
end
-- Dissect NseIndia NseCd SpreadContract Csv 6.4
function omi_nseindia_nsecd_spreadcontract_csv_v6_4.dissector(buffer, packet, parent)
  packet.cols.protocol = omi_nseindia_nsecd_spreadcontract_csv_v6_4.name

  local protocol = parent:add(omi_nseindia_nsecd_spreadcontract_csv_v6_4, buffer(), omi_nseindia_nsecd_spreadcontract_csv_v6_4.description, "(" .. buffer:len() .. " Bytes)")
  return nseindia_nsecd_spreadcontract_csv_v6_4.line(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- File Lines
-----------------------------------------------------------------------

-- A file's line, the one at an offset or with none the next, to the terminator: its offset, its text,
-- and its frame's time. The file is read a block at a time, the block kept in the capture's private
-- table; a line read again reads a block of its own
nseindia_nsecd_spreadcontract_csv_v6_4.read = function(file, capture, offset)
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
    local ends = string.find(block.data, nseindia_nsecd_spreadcontract_csv_v6_4.terminator, block.at, true)
    if ends ~= nil then
      start = block.offset + block.at - 1
      line = string.sub(block.data, block.at, ends - 1)
      block.at = ends + #nseindia_nsecd_spreadcontract_csv_v6_4.terminator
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
nseindia_nsecd_spreadcontract_csv_v6_4.recognize = function(file)
  if omi_nseindia_nsecd_spreadcontract_csv_v6_4.prefs.open then
    return 1
  end
  return nil
end


-----------------------------------------------------------------------
-- File Handler
-----------------------------------------------------------------------

-- File handler state
nseindia_nsecd_spreadcontract_csv_v6_4.file = {}

-- Exported pdu tags each frame starts with: the dissector it is for, then the end of the tags
nseindia_nsecd_spreadcontract_csv_v6_4.file.prefix = "\000\012\000\044omi.nseindia.nsecd.spreadcontract.csv.v6.4\000\000\000\000\000\000"

-- The layout a file is of, or nil for a file of no layout
nseindia_nsecd_spreadcontract_csv_v6_4.file.layout = nseindia_nsecd_spreadcontract_csv_v6_4.recognize

-- A record read into a frame, the one at an offset or with none the next: its offset, nil at the end of the file
nseindia_nsecd_spreadcontract_csv_v6_4.file.frame = function(file, capture, frame, offset)
  local at, data, seconds, nanoseconds = nseindia_nsecd_spreadcontract_csv_v6_4.read(file, capture, offset)
  if at == nil then
    return nil
  end
  data = nseindia_nsecd_spreadcontract_csv_v6_4.file.prefix .. data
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

-- NseIndia NseCd SpreadContract Csv 6.4 (Omi) file handler: a heuristic reader, recognising a file by how its records frame
nseindia_nsecd_spreadcontract_csv_v6_4.file.handler = FileHandler.new("NseIndia NseCd SpreadContract Csv 6.4 (Omi)", "omi_nseindia_nsecd_spreadcontract_csv_v6_4", "NseIndia NseCd SpreadContract Csv 6.4 (Omi) file", "rh")

-- A file of a layout is this protocol's; read from its start, so its first line is the first frame
nseindia_nsecd_spreadcontract_csv_v6_4.file.handler.read_open = function(file, capture)
  local layout = nseindia_nsecd_spreadcontract_csv_v6_4.file.layout(file)
  if layout == nil then
    return false
  end
  nseindia_nsecd_spreadcontract_csv_v6_4.file.variant = layout
  file:seek("set", 0)
  capture.private_table = {}
  capture.encap = wtap_encaps.WIRESHARK_UPPER_PDU
  capture.time_precision = wtap_tsprecs.NSEC
  return true
end

-- The next record, returning its offset in the file
nseindia_nsecd_spreadcontract_csv_v6_4.file.handler.read = function(file, capture, frame)
  local offset = nseindia_nsecd_spreadcontract_csv_v6_4.file.frame(file, capture, frame, nil)
  if offset == nil then
    return false
  end
  return offset
end

-- The record at an offset read before
nseindia_nsecd_spreadcontract_csv_v6_4.file.handler.seek_read = function(file, capture, frame, offset)
  return nseindia_nsecd_spreadcontract_csv_v6_4.file.frame(file, capture, frame, offset) ~= nil
end

-- Nothing is held open beyond the file Wireshark closes
nseindia_nsecd_spreadcontract_csv_v6_4.file.handler.read_close = function(file, capture)
  return true
end

nseindia_nsecd_spreadcontract_csv_v6_4.file.handler.seq_read_close = function(file, capture)
  return true
end

-- Register NseIndia NseCd SpreadContract Csv 6.4 (Omi) files
register_filehandler(nseindia_nsecd_spreadcontract_csv_v6_4.file.handler)
