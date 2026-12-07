-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe CboeEurope LatencyFeed Pitch 1.4 Protocol
local omi_cboe_cboeeurope_latencyfeed_pitch_v1_4 = Proto("Omi.Cboe.CboeEurope.LatencyFeed.Pitch.v1.4", "Cboe CboeEurope LatencyFeed Pitch 1.4")

-- Protocol table
local cboe_cboeeurope_latencyfeed_pitch_v1_4 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe CboeEurope LatencyFeed Pitch 1.4 Fields
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.average = ProtoField.new("Average", "cboe.cboeeurope.latencyfeed.pitch.v1.4.average", ftypes.DOUBLE, nil, nil, nil, "Average order processing latency (seconds) from Begin Time to End Time")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.begin_time = ProtoField.new("Begin Time", "cboe.cboeeurope.latencyfeed.pitch.v1.4.begintime", ftypes.UINT32, nil, nil, nil, "Number of milliseconds from midnight (London time)")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.count = ProtoField.new("Count", "cboe.cboeeurope.latencyfeed.pitch.v1.4.count", ftypes.UINT32, nil, nil, nil, "Count of orders used in calculation of all other metrics from Begin Time to End Time")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.end_time = ProtoField.new("End Time", "cboe.cboeeurope.latencyfeed.pitch.v1.4.endtime", ftypes.UINT32, nil, nil, nil, "Number of milliseconds from midnight (London time)")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.length = ProtoField.new("Length", "cboe.cboeeurope.latencyfeed.pitch.v1.4.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.matching_unit = ProtoField.new("Matching Unit", "cboe.cboeeurope.latencyfeed.pitch.v1.4.matchingunit", ftypes.UINT8, nil, nil, nil, "Refer to the Multicast PITCH specification for Matching Unit mappings")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.maximum = ProtoField.new("Maximum", "cboe.cboeeurope.latencyfeed.pitch.v1.4.maximum", ftypes.DOUBLE, nil, nil, nil, "Maximum order processing latency (seconds) from Begin Time to End Time")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.measurement_type = ProtoField.new("Measurement Type", "cboe.cboeeurope.latencyfeed.pitch.v1.4.measurementtype", ftypes.UINT8, nil, nil, nil, "0 (zero) = Order to Quote")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.message_count = ProtoField.new("Message Count", "cboe.cboeeurope.latencyfeed.pitch.v1.4.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.message_length = ProtoField.new("Message Length", "cboe.cboeeurope.latencyfeed.pitch.v1.4.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.message_type = ProtoField.new("Message Type", "cboe.cboeeurope.latencyfeed.pitch.v1.4.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.minimum = ProtoField.new("Minimum", "cboe.cboeeurope.latencyfeed.pitch.v1.4.minimum", ftypes.DOUBLE, nil, nil, nil, "Minimum order processing latency (seconds) from Begin Time to End Time")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.mode = ProtoField.new("Mode", "cboe.cboeeurope.latencyfeed.pitch.v1.4.mode", ftypes.DOUBLE, nil, nil, nil, "Mode of order processing latency (seconds) from Begin Time to End Time")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.percentile_25 = ProtoField.new("25%", "cboe.cboeeurope.latencyfeed.pitch.v1.4.percentile25", ftypes.DOUBLE, nil, nil, nil, "25 percentile of order processing latency (seconds) from Begin Time to End Time")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.percentile_50 = ProtoField.new("50% (Median)", "cboe.cboeeurope.latencyfeed.pitch.v1.4.percentile50", ftypes.DOUBLE, nil, nil, nil, "50 percentile of order processing latency (seconds) from Begin Time to End Time")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.percentile_75 = ProtoField.new("75%", "cboe.cboeeurope.latencyfeed.pitch.v1.4.percentile75", ftypes.DOUBLE, nil, nil, nil, "75 percentile of order processing latency (seconds) from Begin Time to End Time")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.percentile_90 = ProtoField.new("90%", "cboe.cboeeurope.latencyfeed.pitch.v1.4.percentile90", ftypes.DOUBLE, nil, nil, nil, "90 percentile of order processing latency (seconds) from Begin Time to End Time")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.percentile_95 = ProtoField.new("95%", "cboe.cboeeurope.latencyfeed.pitch.v1.4.percentile95", ftypes.DOUBLE, nil, nil, nil, "95 percentile of order processing latency (seconds) from Begin Time to End Time")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.percentile_99 = ProtoField.new("99%", "cboe.cboeeurope.latencyfeed.pitch.v1.4.percentile99", ftypes.DOUBLE, nil, nil, nil, "99 percentile of order processing latency (seconds) from Begin Time to End Time")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.percentile_99_point_9 = ProtoField.new("99.9%", "cboe.cboeeurope.latencyfeed.pitch.v1.4.percentile99point9", ftypes.DOUBLE, nil, nil, nil, "99.9 percentile of order processing latency (seconds) from Begin Time to End Time")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.sequence = ProtoField.new("Sequence", "cboe.cboeeurope.latencyfeed.pitch.v1.4.sequence", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.standard_deviation = ProtoField.new("Standard Deviation", "cboe.cboeeurope.latencyfeed.pitch.v1.4.standarddeviation", ftypes.DOUBLE)
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.unit = ProtoField.new("Unit", "cboe.cboeeurope.latencyfeed.pitch.v1.4.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")

-- Cboe CboeEurope LatencyFeed Pitch 1.4 Framing
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.message = ProtoField.new("Message", "cboe.cboeeurope.latencyfeed.pitch.v1.4.message", ftypes.STRING)
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.message_header = ProtoField.new("Message Header", "cboe.cboeeurope.latencyfeed.pitch.v1.4.messageheader", ftypes.STRING)
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.packet = ProtoField.new("Packet", "cboe.cboeeurope.latencyfeed.pitch.v1.4.packet", ftypes.STRING, nil, nil, nil, "Pitch Udp Packet")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.packet_header = ProtoField.new("Packet Header", "cboe.cboeeurope.latencyfeed.pitch.v1.4.packetheader", ftypes.STRING)

-- Cboe CboeEurope LatencyFeed 1.4 Application Messages
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.latency_stat_message = ProtoField.new("Latency Stat Message", "cboe.cboeeurope.latencyfeed.pitch.v1.4.latencystatmessage", ftypes.STRING, nil, nil, nil, "A Latency Stat Message demonstrates performance for a specific Matching Engine unit for a specific timeframe")

-- Cboe CboeEurope LatencyFeed Pitch 1.4 Generated Fields
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.message_index = ProtoField.new("Message Index", "cboe.cboeeurope.latencyfeed.pitch.v1.4.messageindex", ftypes.UINT16)
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cboe.cboeeurope.latencyfeed.pitch.v1.4.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Cboe CboeEurope LatencyFeed Pitch 1.4 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 },
  { 5, "DateTime Europe/London", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_cboeeurope_latencyfeed_pitch_v1_4.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe CboeEurope LatencyFeed Pitch 1.4 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Cboe CboeEurope LatencyFeed Pitch 1.4 Show Options
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.prefs.show_application_messages then
    show.application_messages = omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.prefs.show_headers then
    show.headers = omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.prefs.show_headers
  end
  if show.structs ~= omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.prefs.show_structs then
    show.structs = omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.prefs.show_indexes then
    show.indexes = omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.prefs.show_indexes
  end
  if show.sequences ~= omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.prefs.show_sequences then
    show.sequences = omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.prefs.show_sequences
  end
  if cboe_cboeeurope_latencyfeed_pitch_v1_4.timestamp_format ~= omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.prefs.timestamp_format then
    cboe_cboeeurope_latencyfeed_pitch_v1_4.timestamp_format = omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.prefs.timestamp_format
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
-- Cboe CboeEurope LatencyFeed Pitch 1.4 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Average: Average order processing latency (seconds) from Begin Time to End Time

cboe_cboeeurope_latencyfeed_pitch_v1_4.average = {}

-- Size: Average
cboe_cboeeurope_latencyfeed_pitch_v1_4.average.size = 8

-- Parse: Average
cboe_cboeeurope_latencyfeed_pitch_v1_4.average.parse = TvbRange.le_float

-- Display: Average
cboe_cboeeurope_latencyfeed_pitch_v1_4.average.display = function(value)
  return "Average: "..value
end

-- Dissect: Average
cboe_cboeeurope_latencyfeed_pitch_v1_4.average.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.average.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.average.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.average.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.average, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Begin Time: Number of milliseconds from midnight (London time)

cboe_cboeeurope_latencyfeed_pitch_v1_4.begin_time = {}

-- Size: Begin Time
cboe_cboeeurope_latencyfeed_pitch_v1_4.begin_time.size = 4

-- Parse: Begin Time
cboe_cboeeurope_latencyfeed_pitch_v1_4.begin_time.parse = TvbRange.le_uint

-- Display: Begin Time
cboe_cboeeurope_latencyfeed_pitch_v1_4.begin_time.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if cboe_cboeeurope_latencyfeed_pitch_v1_4.timestamp_format == 0 then
    return "Begin Time: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(value / 1000)
  local milliseconds = value % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if cboe_cboeeurope_latencyfeed_pitch_v1_4.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if cboe_cboeeurope_latencyfeed_pitch_v1_4.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Begin Time: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%03d", milliseconds).." Europe/London"
      end

      local format = cboe_cboeeurope_latencyfeed_pitch_v1_4.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Begin Time: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Begin Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Begin Time
cboe_cboeeurope_latencyfeed_pitch_v1_4.begin_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.begin_time.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.begin_time.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.begin_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.begin_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Count: Count of orders used in calculation of all other metrics from Begin Time to End Time

cboe_cboeeurope_latencyfeed_pitch_v1_4.count = {}

-- Size: Count
cboe_cboeeurope_latencyfeed_pitch_v1_4.count.size = 4

-- Parse: Count
cboe_cboeeurope_latencyfeed_pitch_v1_4.count.parse = TvbRange.le_uint

-- Display: Count
cboe_cboeeurope_latencyfeed_pitch_v1_4.count.display = function(value)
  return "Count: "..value
end

-- Dissect: Count
cboe_cboeeurope_latencyfeed_pitch_v1_4.count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.count.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.count.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Time: Number of milliseconds from midnight (London time)

cboe_cboeeurope_latencyfeed_pitch_v1_4.end_time = {}

-- Size: End Time
cboe_cboeeurope_latencyfeed_pitch_v1_4.end_time.size = 4

-- Parse: End Time
cboe_cboeeurope_latencyfeed_pitch_v1_4.end_time.parse = TvbRange.le_uint

-- Display: End Time
cboe_cboeeurope_latencyfeed_pitch_v1_4.end_time.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if cboe_cboeeurope_latencyfeed_pitch_v1_4.timestamp_format == 0 then
    return "End Time: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(value / 1000)
  local milliseconds = value % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if cboe_cboeeurope_latencyfeed_pitch_v1_4.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if cboe_cboeeurope_latencyfeed_pitch_v1_4.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "End Time: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%03d", milliseconds).." Europe/London"
      end

      local format = cboe_cboeeurope_latencyfeed_pitch_v1_4.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "End Time: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "End Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: End Time
cboe_cboeeurope_latencyfeed_pitch_v1_4.end_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.end_time.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.end_time.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.end_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.end_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_cboeeurope_latencyfeed_pitch_v1_4.length = {}

-- Size: Length
cboe_cboeeurope_latencyfeed_pitch_v1_4.length.size = 2

-- Parse: Length
cboe_cboeeurope_latencyfeed_pitch_v1_4.length.parse = TvbRange.le_uint

-- Display: Length
cboe_cboeeurope_latencyfeed_pitch_v1_4.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_cboeeurope_latencyfeed_pitch_v1_4.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.length.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.length.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Matching Unit: Refer to the Multicast PITCH specification for Matching Unit mappings

cboe_cboeeurope_latencyfeed_pitch_v1_4.matching_unit = {}

-- Size: Matching Unit
cboe_cboeeurope_latencyfeed_pitch_v1_4.matching_unit.size = 1

-- Parse: Matching Unit
cboe_cboeeurope_latencyfeed_pitch_v1_4.matching_unit.parse = TvbRange.uint

-- Display: Matching Unit
cboe_cboeeurope_latencyfeed_pitch_v1_4.matching_unit.display = function(value)
  return "Matching Unit: "..value
end

-- Dissect: Matching Unit
cboe_cboeeurope_latencyfeed_pitch_v1_4.matching_unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.matching_unit.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.matching_unit.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.matching_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.matching_unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maximum: Maximum order processing latency (seconds) from Begin Time to End Time

cboe_cboeeurope_latencyfeed_pitch_v1_4.maximum = {}

-- Size: Maximum
cboe_cboeeurope_latencyfeed_pitch_v1_4.maximum.size = 8

-- Parse: Maximum
cboe_cboeeurope_latencyfeed_pitch_v1_4.maximum.parse = TvbRange.le_float

-- Display: Maximum
cboe_cboeeurope_latencyfeed_pitch_v1_4.maximum.display = function(value)
  return "Maximum: "..value
end

-- Dissect: Maximum
cboe_cboeeurope_latencyfeed_pitch_v1_4.maximum.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.maximum.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.maximum.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.maximum.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.maximum, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Measurement Type: 0 (zero) = Order to Quote

cboe_cboeeurope_latencyfeed_pitch_v1_4.measurement_type = {}

-- Size: Measurement Type
cboe_cboeeurope_latencyfeed_pitch_v1_4.measurement_type.size = 1

-- Parse: Measurement Type
cboe_cboeeurope_latencyfeed_pitch_v1_4.measurement_type.parse = TvbRange.uint

-- Display: Measurement Type
cboe_cboeeurope_latencyfeed_pitch_v1_4.measurement_type.labels = {
  [0] = "Measurement Type: Order To Quote (0)",
}

cboe_cboeeurope_latencyfeed_pitch_v1_4.measurement_type.display = function(value)
  return cboe_cboeeurope_latencyfeed_pitch_v1_4.measurement_type.labels[value] or "Measurement Type: Unknown("..value..")"
end

-- Dissect: Measurement Type
cboe_cboeeurope_latencyfeed_pitch_v1_4.measurement_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.measurement_type.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.measurement_type.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.measurement_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.measurement_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_cboeeurope_latencyfeed_pitch_v1_4.message_count = {}

-- Size: Message Count
cboe_cboeeurope_latencyfeed_pitch_v1_4.message_count.size = 1

-- Parse: Message Count
cboe_cboeeurope_latencyfeed_pitch_v1_4.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_cboeeurope_latencyfeed_pitch_v1_4.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_cboeeurope_latencyfeed_pitch_v1_4.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.message_count.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.message_count.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_cboeeurope_latencyfeed_pitch_v1_4.message_length = {}

-- Size: Message Length
cboe_cboeeurope_latencyfeed_pitch_v1_4.message_length.size = 1

-- Parse: Message Length
cboe_cboeeurope_latencyfeed_pitch_v1_4.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_cboeeurope_latencyfeed_pitch_v1_4.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_cboeeurope_latencyfeed_pitch_v1_4.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.message_length.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.message_length.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_cboeeurope_latencyfeed_pitch_v1_4.message_type = {}

-- Size: Message Type
cboe_cboeeurope_latencyfeed_pitch_v1_4.message_type.size = 1

-- Parse: Message Type
cboe_cboeeurope_latencyfeed_pitch_v1_4.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_cboeeurope_latencyfeed_pitch_v1_4.message_type.display = function(value)
  if value == 0x90 then
    return "Message Type: Latency Stat Message (0x90)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_cboeeurope_latencyfeed_pitch_v1_4.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.message_type.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.message_type.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum: Minimum order processing latency (seconds) from Begin Time to End Time

cboe_cboeeurope_latencyfeed_pitch_v1_4.minimum = {}

-- Size: Minimum
cboe_cboeeurope_latencyfeed_pitch_v1_4.minimum.size = 8

-- Parse: Minimum
cboe_cboeeurope_latencyfeed_pitch_v1_4.minimum.parse = TvbRange.le_float

-- Display: Minimum
cboe_cboeeurope_latencyfeed_pitch_v1_4.minimum.display = function(value)
  return "Minimum: "..value
end

-- Dissect: Minimum
cboe_cboeeurope_latencyfeed_pitch_v1_4.minimum.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.minimum.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.minimum.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.minimum.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.minimum, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mode: Mode of order processing latency (seconds) from Begin Time to End Time

cboe_cboeeurope_latencyfeed_pitch_v1_4.mode = {}

-- Size: Mode
cboe_cboeeurope_latencyfeed_pitch_v1_4.mode.size = 8

-- Parse: Mode
cboe_cboeeurope_latencyfeed_pitch_v1_4.mode.parse = TvbRange.le_float

-- Display: Mode
cboe_cboeeurope_latencyfeed_pitch_v1_4.mode.display = function(value)
  return "Mode: "..value
end

-- Dissect: Mode
cboe_cboeeurope_latencyfeed_pitch_v1_4.mode.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.mode.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.mode.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.mode, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Percentile 25: 25 percentile of order processing latency (seconds) from Begin Time to End Time

cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_25 = {}

-- Size: Percentile 25
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_25.size = 8

-- Parse: Percentile 25
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_25.parse = TvbRange.le_float

-- Display: Percentile 25
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_25.display = function(value)
  return "25%: "..value
end

-- Dissect: Percentile 25
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_25.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_25.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_25.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_25.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.percentile_25, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Percentile 50: 50 percentile of order processing latency (seconds) from Begin Time to End Time

cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_50 = {}

-- Size: Percentile 50
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_50.size = 8

-- Parse: Percentile 50
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_50.parse = TvbRange.le_float

-- Display: Percentile 50
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_50.display = function(value)
  return "50% (Median): "..value
end

-- Dissect: Percentile 50
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_50.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_50.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_50.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_50.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.percentile_50, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Percentile 75: 75 percentile of order processing latency (seconds) from Begin Time to End Time

cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_75 = {}

-- Size: Percentile 75
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_75.size = 8

-- Parse: Percentile 75
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_75.parse = TvbRange.le_float

-- Display: Percentile 75
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_75.display = function(value)
  return "75%: "..value
end

-- Dissect: Percentile 75
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_75.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_75.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_75.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_75.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.percentile_75, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Percentile 90: 90 percentile of order processing latency (seconds) from Begin Time to End Time

cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_90 = {}

-- Size: Percentile 90
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_90.size = 8

-- Parse: Percentile 90
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_90.parse = TvbRange.le_float

-- Display: Percentile 90
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_90.display = function(value)
  return "90%: "..value
end

-- Dissect: Percentile 90
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_90.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_90.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_90.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_90.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.percentile_90, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Percentile 95: 95 percentile of order processing latency (seconds) from Begin Time to End Time

cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_95 = {}

-- Size: Percentile 95
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_95.size = 8

-- Parse: Percentile 95
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_95.parse = TvbRange.le_float

-- Display: Percentile 95
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_95.display = function(value)
  return "95%: "..value
end

-- Dissect: Percentile 95
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_95.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_95.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_95.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_95.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.percentile_95, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Percentile 99: 99 percentile of order processing latency (seconds) from Begin Time to End Time

cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_99 = {}

-- Size: Percentile 99
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_99.size = 8

-- Parse: Percentile 99
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_99.parse = TvbRange.le_float

-- Display: Percentile 99
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_99.display = function(value)
  return "99%: "..value
end

-- Dissect: Percentile 99
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_99.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_99.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_99.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_99.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.percentile_99, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Percentile 99 Point 9: 99.9 percentile of order processing latency (seconds) from Begin Time to
-- End Time

cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_99_point_9 = {}

-- Size: Percentile 99 Point 9
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_99_point_9.size = 8

-- Parse: Percentile 99 Point 9
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_99_point_9.parse = TvbRange.le_float

-- Display: Percentile 99 Point 9
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_99_point_9.display = function(value)
  return "99.9%: "..value
end

-- Dissect: Percentile 99 Point 9
cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_99_point_9.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_99_point_9.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_99_point_9.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_99_point_9.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.percentile_99_point_9, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Sequence Number of the first message to follow this header

cboe_cboeeurope_latencyfeed_pitch_v1_4.sequence = {}

-- Size: Sequence
cboe_cboeeurope_latencyfeed_pitch_v1_4.sequence.size = 4

-- Parse: Sequence
cboe_cboeeurope_latencyfeed_pitch_v1_4.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_cboeeurope_latencyfeed_pitch_v1_4.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_cboeeurope_latencyfeed_pitch_v1_4.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.sequence.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.sequence.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Standard Deviation

cboe_cboeeurope_latencyfeed_pitch_v1_4.standard_deviation = {}

-- Size: Standard Deviation
cboe_cboeeurope_latencyfeed_pitch_v1_4.standard_deviation.size = 8

-- Parse: Standard Deviation
cboe_cboeeurope_latencyfeed_pitch_v1_4.standard_deviation.parse = TvbRange.le_float

-- Display: Standard Deviation
cboe_cboeeurope_latencyfeed_pitch_v1_4.standard_deviation.display = function(value)
  return "Standard Deviation: "..value
end

-- Dissect: Standard Deviation
cboe_cboeeurope_latencyfeed_pitch_v1_4.standard_deviation.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.standard_deviation.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.standard_deviation.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.standard_deviation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.standard_deviation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_cboeeurope_latencyfeed_pitch_v1_4.unit = {}

-- Size: Unit
cboe_cboeeurope_latencyfeed_pitch_v1_4.unit.size = 1

-- Parse: Unit
cboe_cboeeurope_latencyfeed_pitch_v1_4.unit.parse = TvbRange.uint

-- Display: Unit
cboe_cboeeurope_latencyfeed_pitch_v1_4.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_cboeeurope_latencyfeed_pitch_v1_4.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cboeeurope_latencyfeed_pitch_v1_4.unit.size
  local range = buffer(offset, length)
  local value = cboe_cboeeurope_latencyfeed_pitch_v1_4.unit.parse(range)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.unit, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cboe CboeEurope LatencyFeed Pitch 1.4
-----------------------------------------------------------------------

-- ***********************************************************************
-- Latency Stat Message: A Latency Stat Message demonstrates performance for a specific Matching
-- Engine unit for a specific timeframe

cboe_cboeeurope_latencyfeed_pitch_v1_4.latency_stat_message = {}

-- Size: Latency Stat Message
cboe_cboeeurope_latencyfeed_pitch_v1_4.latency_stat_message.size =
  cboe_cboeeurope_latencyfeed_pitch_v1_4.measurement_type.size + 
  cboe_cboeeurope_latencyfeed_pitch_v1_4.matching_unit.size + 
  cboe_cboeeurope_latencyfeed_pitch_v1_4.begin_time.size + 
  cboe_cboeeurope_latencyfeed_pitch_v1_4.end_time.size + 
  cboe_cboeeurope_latencyfeed_pitch_v1_4.count.size + 
  cboe_cboeeurope_latencyfeed_pitch_v1_4.minimum.size + 
  cboe_cboeeurope_latencyfeed_pitch_v1_4.maximum.size + 
  cboe_cboeeurope_latencyfeed_pitch_v1_4.average.size + 
  cboe_cboeeurope_latencyfeed_pitch_v1_4.standard_deviation.size + 
  cboe_cboeeurope_latencyfeed_pitch_v1_4.mode.size + 
  cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_99_point_9.size + 
  cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_99.size + 
  cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_95.size + 
  cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_90.size + 
  cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_75.size + 
  cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_50.size + 
  cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_25.size

-- Display: Latency Stat Message
cboe_cboeeurope_latencyfeed_pitch_v1_4.latency_stat_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Latency Stat Message
cboe_cboeeurope_latencyfeed_pitch_v1_4.latency_stat_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Measurement Type: Binary
  index, measurement_type = cboe_cboeeurope_latencyfeed_pitch_v1_4.measurement_type.dissect(buffer, index, packet, parent)

  -- Matching Unit: Binary
  index, matching_unit = cboe_cboeeurope_latencyfeed_pitch_v1_4.matching_unit.dissect(buffer, index, packet, parent)

  -- Begin Time: Binary
  index, begin_time = cboe_cboeeurope_latencyfeed_pitch_v1_4.begin_time.dissect(buffer, index, packet, parent)

  -- End Time: Binary
  index, end_time = cboe_cboeeurope_latencyfeed_pitch_v1_4.end_time.dissect(buffer, index, packet, parent)

  -- Count: Binary
  index, count = cboe_cboeeurope_latencyfeed_pitch_v1_4.count.dissect(buffer, index, packet, parent)

  -- Minimum: Double
  index, minimum = cboe_cboeeurope_latencyfeed_pitch_v1_4.minimum.dissect(buffer, index, packet, parent)

  -- Maximum: Double
  index, maximum = cboe_cboeeurope_latencyfeed_pitch_v1_4.maximum.dissect(buffer, index, packet, parent)

  -- Average: Double
  index, average = cboe_cboeeurope_latencyfeed_pitch_v1_4.average.dissect(buffer, index, packet, parent)

  -- Standard Deviation: Double
  index, standard_deviation = cboe_cboeeurope_latencyfeed_pitch_v1_4.standard_deviation.dissect(buffer, index, packet, parent)

  -- Mode: Double
  index, mode = cboe_cboeeurope_latencyfeed_pitch_v1_4.mode.dissect(buffer, index, packet, parent)

  -- Percentile 99 Point 9: Double
  index, percentile_99_point_9 = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_99_point_9.dissect(buffer, index, packet, parent)

  -- Percentile 99: Double
  index, percentile_99 = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_99.dissect(buffer, index, packet, parent)

  -- Percentile 95: Double
  index, percentile_95 = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_95.dissect(buffer, index, packet, parent)

  -- Percentile 90: Double
  index, percentile_90 = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_90.dissect(buffer, index, packet, parent)

  -- Percentile 75: Double
  index, percentile_75 = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_75.dissect(buffer, index, packet, parent)

  -- Percentile 50: Double
  index, percentile_50 = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_50.dissect(buffer, index, packet, parent)

  -- Percentile 25: Double
  index, percentile_25 = cboe_cboeeurope_latencyfeed_pitch_v1_4.percentile_25.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Latency Stat Message
cboe_cboeeurope_latencyfeed_pitch_v1_4.latency_stat_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.latency_stat_message, buffer(offset, 0))
    local index = cboe_cboeeurope_latencyfeed_pitch_v1_4.latency_stat_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.latency_stat_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_latencyfeed_pitch_v1_4.latency_stat_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_cboeeurope_latencyfeed_pitch_v1_4.payload = {}

-- Dissect: Payload
cboe_cboeeurope_latencyfeed_pitch_v1_4.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Latency Stat Message
  if message_type == 0x90 then
    return cboe_cboeeurope_latencyfeed_pitch_v1_4.latency_stat_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_cboeeurope_latencyfeed_pitch_v1_4.message_header = {}

-- Size: Message Header
cboe_cboeeurope_latencyfeed_pitch_v1_4.message_header.size =
  cboe_cboeeurope_latencyfeed_pitch_v1_4.message_length.size + 
  cboe_cboeeurope_latencyfeed_pitch_v1_4.message_type.size

-- Display: Message Header
cboe_cboeeurope_latencyfeed_pitch_v1_4.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_cboeeurope_latencyfeed_pitch_v1_4.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_cboeeurope_latencyfeed_pitch_v1_4.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 1 values
  index, message_type = cboe_cboeeurope_latencyfeed_pitch_v1_4.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_cboeeurope_latencyfeed_pitch_v1_4.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.message_header, buffer(offset, 0))
    local index = cboe_cboeeurope_latencyfeed_pitch_v1_4.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_latencyfeed_pitch_v1_4.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_cboeeurope_latencyfeed_pitch_v1_4.message = {}

-- Read runtime size of: Message
cboe_cboeeurope_latencyfeed_pitch_v1_4.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_cboeeurope_latencyfeed_pitch_v1_4.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_cboeeurope_latencyfeed_pitch_v1_4.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and cboe_cboeeurope_latencyfeed_pitch_v1_4.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.message_sequence_number, UInt64.new(cboe_cboeeurope_latencyfeed_pitch_v1_4.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_cboeeurope_latencyfeed_pitch_v1_4.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 1 branches
  index = cboe_cboeeurope_latencyfeed_pitch_v1_4.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_cboeeurope_latencyfeed_pitch_v1_4.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_cboeeurope_latencyfeed_pitch_v1_4.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.message, buffer(offset, 0))
    local current = cboe_cboeeurope_latencyfeed_pitch_v1_4.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_cboeeurope_latencyfeed_pitch_v1_4.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_cboeeurope_latencyfeed_pitch_v1_4.heartbeat = {}

-- Display: Heartbeat
cboe_cboeeurope_latencyfeed_pitch_v1_4.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_cboeeurope_latencyfeed_pitch_v1_4.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_cboeeurope_latencyfeed_pitch_v1_4.messages = {}

-- Dispatch: Messages
cboe_cboeeurope_latencyfeed_pitch_v1_4.messages.dispatch = {
  [0] = cboe_cboeeurope_latencyfeed_pitch_v1_4.heartbeat.dissect,
}

-- Dissect: Messages
cboe_cboeeurope_latencyfeed_pitch_v1_4.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_cboeeurope_latencyfeed_pitch_v1_4.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_cboeeurope_latencyfeed_pitch_v1_4.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_cboeeurope_latencyfeed_pitch_v1_4.packet_header = {}

-- Size: Packet Header
cboe_cboeeurope_latencyfeed_pitch_v1_4.packet_header.size =
  cboe_cboeeurope_latencyfeed_pitch_v1_4.length.size + 
  cboe_cboeeurope_latencyfeed_pitch_v1_4.message_count.size + 
  cboe_cboeeurope_latencyfeed_pitch_v1_4.unit.size + 
  cboe_cboeeurope_latencyfeed_pitch_v1_4.sequence.size

-- Display: Packet Header
cboe_cboeeurope_latencyfeed_pitch_v1_4.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_cboeeurope_latencyfeed_pitch_v1_4.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_cboeeurope_latencyfeed_pitch_v1_4.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_cboeeurope_latencyfeed_pitch_v1_4.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_cboeeurope_latencyfeed_pitch_v1_4.unit.dissect(buffer, index, packet, parent)

  -- Sequence: 4 Byte Unsigned Fixed Width Integer
  index, sequence = cboe_cboeeurope_latencyfeed_pitch_v1_4.sequence.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  cboe_cboeeurope_latencyfeed_pitch_v1_4.packet_sequence = sequence

  return index
end

-- Dissect: Packet Header
cboe_cboeeurope_latencyfeed_pitch_v1_4.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.fields.packet_header, buffer(offset, 0))
    local index = cboe_cboeeurope_latencyfeed_pitch_v1_4.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cboeeurope_latencyfeed_pitch_v1_4.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cboeeurope_latencyfeed_pitch_v1_4.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Udp Packet

cboe_cboeeurope_latencyfeed_pitch_v1_4.packet = {}

-- Verify required size of Udp packet
cboe_cboeeurope_latencyfeed_pitch_v1_4.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_cboeeurope_latencyfeed_pitch_v1_4.packet_header.size
end

-- Dissect Packet
cboe_cboeeurope_latencyfeed_pitch_v1_4.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_cboeeurope_latencyfeed_pitch_v1_4.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_cboeeurope_latencyfeed_pitch_v1_4.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.init()
end

-- Dissector for Cboe CboeEurope LatencyFeed Pitch 1.4
function omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_cboeeurope_latencyfeed_pitch_v1_4, buffer(), omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.description, "("..buffer:len().." Bytes)")
  return cboe_cboeeurope_latencyfeed_pitch_v1_4.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe CboeEurope LatencyFeed Pitch 1.4 (Udp)
local function omi_cboe_cboeeurope_latencyfeed_pitch_v1_4_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_cboeeurope_latencyfeed_pitch_v1_4.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_cboeeurope_latencyfeed_pitch_v1_4
  omi_cboe_cboeeurope_latencyfeed_pitch_v1_4.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe CboeEurope LatencyFeed Pitch 1.4
omi_cboe_cboeeurope_latencyfeed_pitch_v1_4:register_heuristic("udp", omi_cboe_cboeeurope_latencyfeed_pitch_v1_4_udp_heuristic)

-- Register Cboe CboeEurope LatencyFeed Pitch 1.4 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cboe_cboeeurope_latencyfeed_pitch_v1_4)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.4
--   Date: Friday, February 19, 2016
--   Specification: BATS_Europe_Multicast_Latency_Feed_Specification.pdf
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
