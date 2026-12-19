-----------------------------------------------------------------------
-- NseIndia NseIx Participant Csv v2026.11.03 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: National Stock Exchange of India Ltd
--   Version: 2026.11.03
--   Publication: Tuesday, November 3, 2026
--   Model: NseIndia.NseIx.Participant.Csv.v2026.11.03
--   Specification: NSEIXMasters_Datav1_2_20260330145006.pdf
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

-- NseIndia NseIx Participant Csv 2026.11.03 Protocol
local omi_nseindia_nseix_participant_csv_v2026_11_03 = Proto("Omi.NseIndia.NseIx.Participant.Csv.v2026.11.03", "NseIndia NseIx Participant Csv 2026.11.03")

-- Protocol table
local nseindia_nseix_participant_csv_v2026_11_03 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- NseIndia NseIx Participant Csv 2026.11.03 Fields
omi_nseindia_nseix_participant_csv_v2026_11_03.fields.record_participant_file_header = ProtoField.new("Participant File Header", "nseindia.nseix.participant.csv.v2026.11.03.record.participantfileheader", ftypes.STRING, nil, nil, nil, "The file's first line, which holds values of its own")
omi_nseindia_nseix_participant_csv_v2026_11_03.fields.record_participant = ProtoField.new("Participant", "nseindia.nseix.participant.csv.v2026.11.03.record.participant", ftypes.STRING, nil, nil)
omi_nseindia_nseix_participant_csv_v2026_11_03.fields.market_string = ProtoField.new("Market String", "nseindia.nseix.participant.csv.v2026.11.03.marketstring", ftypes.STRING, nil, nil, nil, "The text the file opens with")
omi_nseindia_nseix_participant_csv_v2026_11_03.fields.version_number = ProtoField.new("Version Number", "nseindia.nseix.participant.csv.v2026.11.03.versionnumber", ftypes.STRING, nil, nil, nil, "The trading system's version the file is of")
omi_nseindia_nseix_participant_csv_v2026_11_03.fields.participant_id = ProtoField.new("Participant Id", "nseindia.nseix.participant.csv.v2026.11.03.participantid", ftypes.STRING, nil, nil, nil, "The participant's id")
omi_nseindia_nseix_participant_csv_v2026_11_03.fields.participant_name = ProtoField.new("Participant Name", "nseindia.nseix.participant.csv.v2026.11.03.participantname", ftypes.STRING, nil, nil, nil, "The participant's name")
omi_nseindia_nseix_participant_csv_v2026_11_03.fields.participant_status = ProtoField.new("Participant Status", "nseindia.nseix.participant.csv.v2026.11.03.participantstatus", ftypes.STRING, nil, nil, nil, "Whether the participant is suspended")
omi_nseindia_nseix_participant_csv_v2026_11_03.fields.participant_delete_flag = ProtoField.new("Participant Delete Flag", "nseindia.nseix.participant.csv.v2026.11.03.participantdeleteflag", ftypes.STRING, nil, nil, nil, "Whether the participant is deleted")
omi_nseindia_nseix_participant_csv_v2026_11_03.fields.last_update_time = ProtoField.new("Last Update Time", "nseindia.nseix.participant.csv.v2026.11.03.lastupdatetime", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "When the participant was last updated")
omi_nseindia_nseix_participant_csv_v2026_11_03.fields.header_row = ProtoField.new("Header Row", "nseindia.nseix.participant.csv.v2026.11.03.headerrow", ftypes.STRING, nil, nil, nil, "The line naming a file's columns, which states the layout its lines are read in")
omi_nseindia_nseix_participant_csv_v2026_11_03.fields.line_outside_layout = ProtoField.new("Line Outside Layout", "nseindia.nseix.participant.csv.v2026.11.03.lineoutsidelayout", ftypes.STRING, nil, nil, nil, "A line the layout does not read: no header row, and not the record")

-----------------------------------------------------------------------
-- Declare Dissection Experts
-----------------------------------------------------------------------

-- A line the layout does not read
omi_nseindia_nseix_participant_csv_v2026_11_03.experts.line_outside_layout = ProtoExpert.new("nseindia.nseix.participant.csv.v2026.11.03.lineoutsidelayout.expert", "Line Outside Layout", expert.group.MALFORMED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Protocol Primitives
-----------------------------------------------------------------------

-- The readings a field calls with its own traits, and the line being dissected
nseindia_nseix_participant_csv_v2026_11_03.lines = {}

-- A line split at a delimiter, from an offset: where each field starts, and its length
nseindia_nseix_participant_csv_v2026_11_03.lines.split = function(offset, delimiter)
  local line = nseindia_nseix_participant_csv_v2026_11_03.lines.current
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
nseindia_nseix_participant_csv_v2026_11_03.lines.scan = function(offset, delimiter)
  local line = nseindia_nseix_participant_csv_v2026_11_03.lines.current
  local at = string.find(line, delimiter, offset + 1, true)
  if at == nil then
    return #line - offset, #line + 1
  end
  return at - 1 - offset, at - 1 + #delimiter
end
-- A Unix timestamp's text, a count of its unit with up to a count of digits of a fraction of it after a
-- point (seconds to the nanosecond: 9): its seconds and nanoseconds since 1970-01-01 UTC, exactly, the
-- count read as digits so no double rounds it; nil and why where it is not one
nseindia_nseix_participant_csv_v2026_11_03.lines.unix = function(text, digits)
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
-- A zone's clock around a day: the offset in force before it and, where the zone changes offset near
-- the day, the change (UTC seconds) and the offset after it; no zone changes twice in days
nseindia_nseix_participant_csv_v2026_11_03.lines.reading = function(zone, days)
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
nseindia_nseix_participant_csv_v2026_11_03.lines.utc = function(reading, wall)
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
nseindia_nseix_participant_csv_v2026_11_03.lines.dos = function(text, digits, signed)
  local negative = false
  if signed and string.sub(text, 1, 1) == "-" then
    negative = true
    text = string.sub(text, 2)
  end
  local seconds, nanoseconds = nseindia_nseix_participant_csv_v2026_11_03.lines.unix(text, digits)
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
nseindia_nseix_participant_csv_v2026_11_03.lines.instant = function(zone, wall)
  if wall < zone.from or wall >= zone.to then
    return nil
  end
  return nseindia_nseix_participant_csv_v2026_11_03.lines.utc(nseindia_nseix_participant_csv_v2026_11_03.lines.reading(zone, math.floor(wall / 86400)), wall)
end

-----------------------------------------------------------------------
-- Protocol Zones
-----------------------------------------------------------------------

-- The zones Dos counts are read in: seconds east of UTC from 1990, then each change (its UTC second, the offset after it), to 2100
nseindia_nseix_participant_csv_v2026_11_03.zones = {}

-- Asia/Kolkata
nseindia_nseix_participant_csv_v2026_11_03.zones["Asia/Kolkata"] = {
  from = 631152000,
  to = 4102444800,
  first = 19800,
  changes = {
  },
}

-----------------------------------------------------------------------
-- Protocol Fields
-----------------------------------------------------------------------

-- Market String
nseindia_nseix_participant_csv_v2026_11_03.market_string = {}

-- Market String ends at "|"
nseindia_nseix_participant_csv_v2026_11_03.market_string.delimiter = "|"
-- Market String is text in Ascii
nseindia_nseix_participant_csv_v2026_11_03.market_string.encoding = ENC_ASCII

-- Display: Market String
nseindia_nseix_participant_csv_v2026_11_03.market_string.display = function(value)
  return "Market String: "..value
end

-- Dissect: Market String
nseindia_nseix_participant_csv_v2026_11_03.market_string.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nseix_participant_csv_v2026_11_03.lines.current then
    return nil, "the line stops before Market String"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nseix_participant_csv_v2026_11_03.lines.scan(offset, nseindia_nseix_participant_csv_v2026_11_03.market_string.delimiter)
  end
  local text = string.sub(nseindia_nseix_participant_csv_v2026_11_03.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nseix_participant_csv_v2026_11_03.fields.market_string, buffer(offset, length), text, nseindia_nseix_participant_csv_v2026_11_03.market_string.display(text))
  end
  return index
end

-- Version Number
nseindia_nseix_participant_csv_v2026_11_03.version_number = {}

-- Version Number ends at "|"
nseindia_nseix_participant_csv_v2026_11_03.version_number.delimiter = "|"
-- Version Number is text in Ascii
nseindia_nseix_participant_csv_v2026_11_03.version_number.encoding = ENC_ASCII

-- Display: Version Number
nseindia_nseix_participant_csv_v2026_11_03.version_number.display = function(value)
  return "Version Number: "..value
end

-- Dissect: Version Number
nseindia_nseix_participant_csv_v2026_11_03.version_number.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nseix_participant_csv_v2026_11_03.lines.current then
    return nil, "the line stops before Version Number"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nseix_participant_csv_v2026_11_03.lines.scan(offset, nseindia_nseix_participant_csv_v2026_11_03.version_number.delimiter)
  end
  local text = string.sub(nseindia_nseix_participant_csv_v2026_11_03.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nseix_participant_csv_v2026_11_03.fields.version_number, buffer(offset, length), text, nseindia_nseix_participant_csv_v2026_11_03.version_number.display(text))
  end
  return index
end

-- Participant Id
nseindia_nseix_participant_csv_v2026_11_03.participant_id = {}

-- Participant Id ends at "|"
nseindia_nseix_participant_csv_v2026_11_03.participant_id.delimiter = "|"
-- Participant Id is text in Ascii
nseindia_nseix_participant_csv_v2026_11_03.participant_id.encoding = ENC_ASCII

-- Display: Participant Id
nseindia_nseix_participant_csv_v2026_11_03.participant_id.display = function(value)
  return "Participant Id: "..value
end

-- Dissect: Participant Id
nseindia_nseix_participant_csv_v2026_11_03.participant_id.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nseix_participant_csv_v2026_11_03.lines.current then
    return nil, "the line stops before Participant Id"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nseix_participant_csv_v2026_11_03.lines.scan(offset, nseindia_nseix_participant_csv_v2026_11_03.participant_id.delimiter)
  end
  local text = string.sub(nseindia_nseix_participant_csv_v2026_11_03.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nseix_participant_csv_v2026_11_03.fields.participant_id, buffer(offset, length), text, nseindia_nseix_participant_csv_v2026_11_03.participant_id.display(text))
  end
  return index
end

-- Participant Name
nseindia_nseix_participant_csv_v2026_11_03.participant_name = {}

-- Participant Name ends at "|"
nseindia_nseix_participant_csv_v2026_11_03.participant_name.delimiter = "|"
-- Participant Name is text in Ascii
nseindia_nseix_participant_csv_v2026_11_03.participant_name.encoding = ENC_ASCII

-- Display: Participant Name
nseindia_nseix_participant_csv_v2026_11_03.participant_name.display = function(value)
  return "Participant Name: "..value
end

-- Dissect: Participant Name
nseindia_nseix_participant_csv_v2026_11_03.participant_name.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nseix_participant_csv_v2026_11_03.lines.current then
    return nil, "the line stops before Participant Name"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nseix_participant_csv_v2026_11_03.lines.scan(offset, nseindia_nseix_participant_csv_v2026_11_03.participant_name.delimiter)
  end
  local text = string.sub(nseindia_nseix_participant_csv_v2026_11_03.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nseix_participant_csv_v2026_11_03.fields.participant_name, buffer(offset, length), text, nseindia_nseix_participant_csv_v2026_11_03.participant_name.display(text))
  end
  return index
end

-- Participant Status
nseindia_nseix_participant_csv_v2026_11_03.participant_status = {}

-- Participant Status ends at "|"
nseindia_nseix_participant_csv_v2026_11_03.participant_status.delimiter = "|"
-- Participant Status is text in Ascii
nseindia_nseix_participant_csv_v2026_11_03.participant_status.encoding = ENC_ASCII

-- Display: Participant Status
nseindia_nseix_participant_csv_v2026_11_03.participant_status.labels = {
  ["S"] = "Participant Status: Suspended (S)",
  ["A"] = "Participant Status: Active (A)",
}

nseindia_nseix_participant_csv_v2026_11_03.participant_status.display = function(value)
  return nseindia_nseix_participant_csv_v2026_11_03.participant_status.labels[value] or "Participant Status: Unknown("..value..")"
end

-- Dissect: Participant Status
nseindia_nseix_participant_csv_v2026_11_03.participant_status.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nseix_participant_csv_v2026_11_03.lines.current then
    return nil, "the line stops before Participant Status"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nseix_participant_csv_v2026_11_03.lines.scan(offset, nseindia_nseix_participant_csv_v2026_11_03.participant_status.delimiter)
  end
  local text = string.sub(nseindia_nseix_participant_csv_v2026_11_03.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nseix_participant_csv_v2026_11_03.fields.participant_status, buffer(offset, length), text, nseindia_nseix_participant_csv_v2026_11_03.participant_status.display(text))
  end
  return index
end

-- Participant Delete Flag
nseindia_nseix_participant_csv_v2026_11_03.participant_delete_flag = {}

-- Participant Delete Flag ends at "|"
nseindia_nseix_participant_csv_v2026_11_03.participant_delete_flag.delimiter = "|"
-- Participant Delete Flag is text in Ascii
nseindia_nseix_participant_csv_v2026_11_03.participant_delete_flag.encoding = ENC_ASCII

-- Display: Participant Delete Flag
nseindia_nseix_participant_csv_v2026_11_03.participant_delete_flag.labels = {
  ["N"] = "Participant Delete Flag: Active (N)",
  ["Y"] = "Participant Delete Flag: Deleted (Y)",
}

nseindia_nseix_participant_csv_v2026_11_03.participant_delete_flag.display = function(value)
  return nseindia_nseix_participant_csv_v2026_11_03.participant_delete_flag.labels[value] or "Participant Delete Flag: Unknown("..value..")"
end

-- Dissect: Participant Delete Flag
nseindia_nseix_participant_csv_v2026_11_03.participant_delete_flag.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nseix_participant_csv_v2026_11_03.lines.current then
    return nil, "the line stops before Participant Delete Flag"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nseix_participant_csv_v2026_11_03.lines.scan(offset, nseindia_nseix_participant_csv_v2026_11_03.participant_delete_flag.delimiter)
  end
  local text = string.sub(nseindia_nseix_participant_csv_v2026_11_03.lines.current, offset + 1, offset + length)
  if parent ~= nil then
    -- Ascii: the line's own bytes
    parent:add(omi_nseindia_nseix_participant_csv_v2026_11_03.fields.participant_delete_flag, buffer(offset, length), text, nseindia_nseix_participant_csv_v2026_11_03.participant_delete_flag.display(text))
  end
  return index
end

-- Last Update Time
nseindia_nseix_participant_csv_v2026_11_03.last_update_time = {}

-- Last Update Time ends at "|"
nseindia_nseix_participant_csv_v2026_11_03.last_update_time.delimiter = "|"
-- Last Update Time is a timestamp: Unit Seconds, Epoch Dos, on the clock of Asia/Kolkata, 9 digits of a fraction of its unit
nseindia_nseix_participant_csv_v2026_11_03.last_update_time.digits = 9
nseindia_nseix_participant_csv_v2026_11_03.last_update_time.signed = true
nseindia_nseix_participant_csv_v2026_11_03.last_update_time.zone = nseindia_nseix_participant_csv_v2026_11_03.zones["Asia/Kolkata"]

-- Display: Last Update Time
nseindia_nseix_participant_csv_v2026_11_03.last_update_time.display = function(value)
  return "Last Update Time: "..value
end

-- Dissect: Last Update Time
nseindia_nseix_participant_csv_v2026_11_03.last_update_time.dissect = function(buffer, offset, packet, parent, length)
  if offset == nil or offset > #nseindia_nseix_participant_csv_v2026_11_03.lines.current then
    return nil, "the line stops before Last Update Time"
  end
  local index = nil
  if length == nil then
    length, index = nseindia_nseix_participant_csv_v2026_11_03.lines.scan(offset, nseindia_nseix_participant_csv_v2026_11_03.last_update_time.delimiter)
  end
  local text = string.sub(nseindia_nseix_participant_csv_v2026_11_03.lines.current, offset + 1, offset + length)
  local wall, nanoseconds = nseindia_nseix_participant_csv_v2026_11_03.lines.dos(text, nseindia_nseix_participant_csv_v2026_11_03.last_update_time.digits, nseindia_nseix_participant_csv_v2026_11_03.last_update_time.signed)
  if wall == nil then
    return nil, "Last Update Time \"" .. text .. "\" " .. nanoseconds
  end
  if parent ~= nil then
    local range = buffer(offset, length)
    -- its reading on the clock of Asia/Kolkata, and the UTC instant it is
    local value = os.date("!%Y-%m-%d %H:%M:%S", wall)
    if nanoseconds ~= 0 then
      value = value .. string.format(".%09d", nanoseconds)
    end
    value = value .. " Asia/Kolkata"
    local utc = nseindia_nseix_participant_csv_v2026_11_03.lines.instant(nseindia_nseix_participant_csv_v2026_11_03.last_update_time.zone, wall)
    if utc == nil then
      parent:add(range, "Last Update Time: " .. value .. ", outside the years its zone's offsets are written for")
    end
    if utc ~= nil then
      parent:add(omi_nseindia_nseix_participant_csv_v2026_11_03.fields.last_update_time, range, NSTime(utc, nanoseconds), nseindia_nseix_participant_csv_v2026_11_03.last_update_time.display(value))
    end
  end
  return index
end


-----------------------------------------------------------------------
-- Protocol Records
-----------------------------------------------------------------------

-- Participant File Header
nseindia_nseix_participant_csv_v2026_11_03.record_participant_file_header = {}

-- The delimiter every field of Participant File Header ends at, which its line is split at
nseindia_nseix_participant_csv_v2026_11_03.record_participant_file_header.delimiter = "|"

-- Dissect Fields: Participant File Header
-- Split: every field of Participant File Header ends at "|" and none is quoted, so its line is split once and each field handed its range
nseindia_nseix_participant_csv_v2026_11_03.record_participant_file_header.fields = function(buffer, offset, packet, parent)
  local starts, lengths = nseindia_nseix_participant_csv_v2026_11_03.lines.split(offset, nseindia_nseix_participant_csv_v2026_11_03.record_participant_file_header.delimiter)
  -- its line ends with a delimiter after its last field, which splits off an empty field 3
  if #starts ~= 3 or lengths[3] ~= 0 then
    return nil, "Participant File Header: the line has " .. #starts .. " fields, its layout 2 and a delimiter"
  end
  local index = nil
  local failure = nil

  -- Market String: field 1
  index, failure = nseindia_nseix_participant_csv_v2026_11_03.market_string.dissect(buffer, starts[1], packet, parent, lengths[1])
  if failure ~= nil then
    return nil, failure
  end

  -- Version Number: field 2
  index, failure = nseindia_nseix_participant_csv_v2026_11_03.version_number.dissect(buffer, starts[2], packet, parent, lengths[2])
  if failure ~= nil then
    return nil, failure
  end

  return #nseindia_nseix_participant_csv_v2026_11_03.lines.current + 1
end

-- Dissect: Participant File Header
nseindia_nseix_participant_csv_v2026_11_03.record_participant_file_header.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_nseindia_nseix_participant_csv_v2026_11_03.fields.record_participant_file_header, buffer(), "Participant File Header", "Participant File Header")
  return nseindia_nseix_participant_csv_v2026_11_03.record_participant_file_header.fields(buffer, offset, packet, element)
end

-- Participant
nseindia_nseix_participant_csv_v2026_11_03.record_participant = {}

-- The delimiter every field of Participant ends at, which its line is split at
nseindia_nseix_participant_csv_v2026_11_03.record_participant.delimiter = "|"

-- Dissect Fields: Participant
-- Split: every field of Participant ends at "|" and none is quoted, so its line is split once and each field handed its range
nseindia_nseix_participant_csv_v2026_11_03.record_participant.fields = function(buffer, offset, packet, parent)
  local starts, lengths = nseindia_nseix_participant_csv_v2026_11_03.lines.split(offset, nseindia_nseix_participant_csv_v2026_11_03.record_participant.delimiter)
  if #starts > 5 then
    return nil, "Participant: the line has " .. #starts .. " fields, its layout 5"
  end
  local index = nil
  local failure = nil

  -- Participant Id: field 1
  index, failure = nseindia_nseix_participant_csv_v2026_11_03.participant_id.dissect(buffer, starts[1], packet, parent, lengths[1])
  if failure ~= nil then
    return nil, failure
  end

  -- Participant Name: field 2
  index, failure = nseindia_nseix_participant_csv_v2026_11_03.participant_name.dissect(buffer, starts[2], packet, parent, lengths[2])
  if failure ~= nil then
    return nil, failure
  end

  -- Participant Status: field 3
  index, failure = nseindia_nseix_participant_csv_v2026_11_03.participant_status.dissect(buffer, starts[3], packet, parent, lengths[3])
  if failure ~= nil then
    return nil, failure
  end

  -- Participant Delete Flag: field 4
  index, failure = nseindia_nseix_participant_csv_v2026_11_03.participant_delete_flag.dissect(buffer, starts[4], packet, parent, lengths[4])
  if failure ~= nil then
    return nil, failure
  end

  -- Last Update Time: field 5
  index, failure = nseindia_nseix_participant_csv_v2026_11_03.last_update_time.dissect(buffer, starts[5], packet, parent, lengths[5])
  if failure ~= nil then
    return nil, failure
  end

  return #nseindia_nseix_participant_csv_v2026_11_03.lines.current + 1
end

-- Dissect: Participant
nseindia_nseix_participant_csv_v2026_11_03.record_participant.dissect = function(buffer, offset, packet, parent)
  local element = parent:add(omi_nseindia_nseix_participant_csv_v2026_11_03.fields.record_participant, buffer(), "Participant", "Participant")
  return nseindia_nseix_participant_csv_v2026_11_03.record_participant.fields(buffer, offset, packet, element)
end


-----------------------------------------------------------------------
-- Protocol Lines
-----------------------------------------------------------------------

-- The text between a line's fields, its Packet rule's Delimiter: "|"
nseindia_nseix_participant_csv_v2026_11_03.delimiter = "|"

-- The character ending a line, its Packet rule's Terminator: 10
nseindia_nseix_participant_csv_v2026_11_03.terminator = "\010"

-- The layouts a file states in its header, in model order: the header lines each states
nseindia_nseix_participant_csv_v2026_11_03.variants = {
  {
    name = "",
    headers = {  },
  },
}

-- The file's first line, Participant File Header: values of its own, not its layout. A line of its fields, each
-- constant as itself, is that line
nseindia_nseix_participant_csv_v2026_11_03.opening = { pattern = "^NEATNI%|[^%|]*%|$" }

-- Dissect the file's first line, Participant File Header, or a line outside the layout
nseindia_nseix_participant_csv_v2026_11_03.opening.line = function(buffer, packet, parent)
  local index, failure = nseindia_nseix_participant_csv_v2026_11_03.record_participant_file_header.fields(buffer, 0, packet, nil)
  if failure ~= nil then
    return nseindia_nseix_participant_csv_v2026_11_03.outside(buffer, packet, parent, failure)
  end
  packet.cols.info = "Participant File Header"
  nseindia_nseix_participant_csv_v2026_11_03.record_participant_file_header.dissect(buffer, 0, packet, parent)
end

-- The layout the file's lines are read by: the one its file handler found, the first where none did
nseindia_nseix_participant_csv_v2026_11_03.variant = function()
  if nseindia_nseix_participant_csv_v2026_11_03.file == nil or nseindia_nseix_participant_csv_v2026_11_03.file.variant == nil then
    return 1
  end
  return nseindia_nseix_participant_csv_v2026_11_03.file.variant
end

-- A header line: its layout, and its columns
nseindia_nseix_participant_csv_v2026_11_03.header = function(buffer, packet, parent, variant)
  packet.cols.info = "Header Row"
  local name = nseindia_nseix_participant_csv_v2026_11_03.variants[variant].name
  local item = parent:add(omi_nseindia_nseix_participant_csv_v2026_11_03.fields.header_row, buffer(), name, "Header Row: " .. name)
  local starts, lengths = nseindia_nseix_participant_csv_v2026_11_03.lines.split(0, nseindia_nseix_participant_csv_v2026_11_03.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Column " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- A line the layout does not read, and why: its fields, as they are
nseindia_nseix_participant_csv_v2026_11_03.outside = function(buffer, packet, parent, reason)
  packet.cols.info = "Line Outside Layout"
  local item = parent:add(omi_nseindia_nseix_participant_csv_v2026_11_03.fields.line_outside_layout, buffer(), reason, "Line Outside Layout: " .. reason)
  item:add_proto_expert_info(omi_nseindia_nseix_participant_csv_v2026_11_03.experts.line_outside_layout, reason)
  local starts, lengths = nseindia_nseix_participant_csv_v2026_11_03.lines.split(0, nseindia_nseix_participant_csv_v2026_11_03.delimiter)
  for index = 1, #starts do
    local range = buffer(starts[index], lengths[index])
    item:add(range, "Field " .. index .. ": " .. range:string(ENC_ASCII))
  end
end

-- Is a line one of the layout's header lines?
nseindia_nseix_participant_csv_v2026_11_03.headed = function(line, variant)
  for index, header in ipairs(nseindia_nseix_participant_csv_v2026_11_03.variants[variant].headers) do
    if line == header then
      return true
    end
  end
  return false
end

-- Does a line read as the layout's: a header line, or Participant?
nseindia_nseix_participant_csv_v2026_11_03.reads = function(buffer, packet, line)
  nseindia_nseix_participant_csv_v2026_11_03.lines.current = line
  local variant = nseindia_nseix_participant_csv_v2026_11_03.variant()
  if nseindia_nseix_participant_csv_v2026_11_03.headed(line, variant) then
    return true
  end
  if string.find(line, nseindia_nseix_participant_csv_v2026_11_03.opening.pattern) ~= nil then
    return true
  end
  local index, failure = nseindia_nseix_participant_csv_v2026_11_03.record_participant.fields(buffer, 0, packet, nil)
  return failure == nil
end

-- Dissect a line: a header line, or Participant, or a line outside the layout
nseindia_nseix_participant_csv_v2026_11_03.line = function(buffer, packet, parent)
  local line = buffer:raw()
  nseindia_nseix_participant_csv_v2026_11_03.lines.current = line
  local variant = nseindia_nseix_participant_csv_v2026_11_03.variant()
  if nseindia_nseix_participant_csv_v2026_11_03.headed(line, variant) then
    return nseindia_nseix_participant_csv_v2026_11_03.header(buffer, packet, parent, variant)
  end
  if string.find(line, nseindia_nseix_participant_csv_v2026_11_03.opening.pattern) ~= nil then
    return nseindia_nseix_participant_csv_v2026_11_03.opening.line(buffer, packet, parent)
  end

  -- read first with no tree, so a line the layout does not read is shown whole
  local index, failure = nseindia_nseix_participant_csv_v2026_11_03.record_participant.fields(buffer, 0, packet, nil)
  if failure ~= nil then
    return nseindia_nseix_participant_csv_v2026_11_03.outside(buffer, packet, parent, failure)
  end

  packet.cols.info = "Participant"
  nseindia_nseix_participant_csv_v2026_11_03.record_participant.dissect(buffer, 0, packet, parent)
end
-- Dissect NseIndia NseIx Participant Csv 2026.11.03
function omi_nseindia_nseix_participant_csv_v2026_11_03.dissector(buffer, packet, parent)
  packet.cols.protocol = omi_nseindia_nseix_participant_csv_v2026_11_03.name

  local protocol = parent:add(omi_nseindia_nseix_participant_csv_v2026_11_03, buffer(), omi_nseindia_nseix_participant_csv_v2026_11_03.description, "(" .. buffer:len() .. " Bytes)")
  return nseindia_nseix_participant_csv_v2026_11_03.line(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- File Lines
-----------------------------------------------------------------------

-- A file's line, the one at an offset or with none the next, to the terminator: its offset, its text,
-- and its frame's time. The file is read a block at a time, the block kept in the capture's private
-- table; a line read again reads a block of its own
nseindia_nseix_participant_csv_v2026_11_03.read = function(file, capture, offset)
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
    local ends = string.find(block.data, nseindia_nseix_participant_csv_v2026_11_03.terminator, block.at, true)
    if ends ~= nil then
      start = block.offset + block.at - 1
      line = string.sub(block.data, block.at, ends - 1)
      block.at = ends + #nseindia_nseix_participant_csv_v2026_11_03.terminator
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
-- The layout a file is of: its one where its first line is Participant File Header, each constant as itself; nil for
-- any other file
nseindia_nseix_participant_csv_v2026_11_03.recognize = function(file)
  local first = file:read("*l")
  if first == nil then
    return nil
  end
  if string.find(first, "^NEATNI%|[^%|]*%|$") ~= nil then
    return 1
  end
  return nil
end


-----------------------------------------------------------------------
-- File Handler
-----------------------------------------------------------------------

-- File handler state
nseindia_nseix_participant_csv_v2026_11_03.file = {}

-- Exported pdu tags each frame starts with: the dissector it is for, then the end of the tags
nseindia_nseix_participant_csv_v2026_11_03.file.prefix = "\000\012\000\048omi.nseindia.nseix.participant.csv.v2026.11.03\000\000\000\000\000\000"

-- The layout a file is of, or nil for a file of no layout
nseindia_nseix_participant_csv_v2026_11_03.file.layout = nseindia_nseix_participant_csv_v2026_11_03.recognize

-- A record read into a frame, the one at an offset or with none the next: its offset, nil at the end of the file
nseindia_nseix_participant_csv_v2026_11_03.file.frame = function(file, capture, frame, offset)
  local at, data, seconds, nanoseconds = nseindia_nseix_participant_csv_v2026_11_03.read(file, capture, offset)
  if at == nil then
    return nil
  end
  data = nseindia_nseix_participant_csv_v2026_11_03.file.prefix .. data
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

-- NseIndia NseIx Participant Csv 2026.11.03 (Omi) file handler: a magic number reader, its signatures the magic
nseindia_nseix_participant_csv_v2026_11_03.file.handler = FileHandler.new("NseIndia NseIx Participant Csv 2026.11.03 (Omi)", "omi_nseindia_nseix_participant_csv_v2026_11_03", "NseIndia NseIx Participant Csv 2026.11.03 (Omi) file", "rm")

-- A file of a layout is this protocol's; read from its start, so its first line is the first frame
nseindia_nseix_participant_csv_v2026_11_03.file.handler.read_open = function(file, capture)
  local layout = nseindia_nseix_participant_csv_v2026_11_03.file.layout(file)
  if layout == nil then
    return false
  end
  nseindia_nseix_participant_csv_v2026_11_03.file.variant = layout
  file:seek("set", 0)
  capture.private_table = {}
  capture.encap = wtap_encaps.WIRESHARK_UPPER_PDU
  capture.time_precision = wtap_tsprecs.NSEC
  return true
end

-- The next record, returning its offset in the file
nseindia_nseix_participant_csv_v2026_11_03.file.handler.read = function(file, capture, frame)
  local offset = nseindia_nseix_participant_csv_v2026_11_03.file.frame(file, capture, frame, nil)
  if offset == nil then
    return false
  end
  return offset
end

-- The record at an offset read before
nseindia_nseix_participant_csv_v2026_11_03.file.handler.seek_read = function(file, capture, frame, offset)
  return nseindia_nseix_participant_csv_v2026_11_03.file.frame(file, capture, frame, offset) ~= nil
end

-- Nothing is held open beyond the file Wireshark closes
nseindia_nseix_participant_csv_v2026_11_03.file.handler.read_close = function(file, capture)
  return true
end

nseindia_nseix_participant_csv_v2026_11_03.file.handler.seq_read_close = function(file, capture)
  return true
end

-- Register NseIndia NseIx Participant Csv 2026.11.03 (Omi) files
register_filehandler(nseindia_nseix_participant_csv_v2026_11_03.file.handler)
