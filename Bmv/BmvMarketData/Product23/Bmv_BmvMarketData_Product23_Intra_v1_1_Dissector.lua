-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Bmv BmvMarketData Product23 Intra 1.1 Protocol
local omi_bmv_bmvmarketdata_product23_intra_v1_1 = Proto("Omi.Bmv.BmvMarketData.Product23.Intra.v1.1", "Bmv BmvMarketData Product23 Intra 1.1")

-- Protocol table
local bmv_bmvmarketdata_product23_intra_v1_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Bmv BmvMarketData Product23 Intra 1.1 Fields
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.component = ProtoField.new("Component", "bmv.bmvmarketdata.product23.intra.v1.1.component", ftypes.STRING, nil, nil, nil, "See Indices Components Catalog on the Connections and Appendix document")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.datetime_utc = ProtoField.new("Datetime", "bmv.bmvmarketdata.product23.intra.v1.1.datetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date and time the packet is created")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.datetime = ProtoField.new("Datetime", "bmv.bmvmarketdata.product23.intra.v1.1.datetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date and time the packet is created")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.ending_time_utc = ProtoField.new("Ending Time", "bmv.bmvmarketdata.product23.intra.v1.1.endingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Recess official ending time. Only used when an official recess or automatic recess occurred.")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.ending_time = ProtoField.new("Ending Time", "bmv.bmvmarketdata.product23.intra.v1.1.endingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Recess official ending time. Only used when an official recess or automatic recess occurred.")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.event_code = ProtoField.new("Event Code", "bmv.bmvmarketdata.product23.intra.v1.1.eventcode", ftypes.STRING, nil, nil, nil, "See the table of System Event Codes Catalog on the Connections and Appendix document")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.indices = ProtoField.new("Indices", "bmv.bmvmarketdata.product23.intra.v1.1.indices", ftypes.DOUBLE, nil, nil, nil, "Indices value")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.indices_hour_utc = ProtoField.new("Indices Hour", "bmv.bmvmarketdata.product23.intra.v1.1.indiceshour.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time Indices was calculated")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.indices_hour = ProtoField.new("Indices Hour", "bmv.bmvmarketdata.product23.intra.v1.1.indiceshour", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time Indices was calculated")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.indices_status = ProtoField.new("Indices Status", "bmv.bmvmarketdata.product23.intra.v1.1.indicesstatus", ftypes.STRING, nil, nil, nil, "See Indices Status Catalog on the Connections and Appendix document")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.instrument_number = ProtoField.new("Instrument Number", "bmv.bmvmarketdata.product23.intra.v1.1.instrumentnumber", ftypes.INT32, nil, nil, nil, "Always zero")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.length = ProtoField.new("Length", "bmv.bmvmarketdata.product23.intra.v1.1.length", ftypes.INT16, nil, nil, nil, "Packet length, including header and all attached messages")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.market = ProtoField.new("Market", "bmv.bmvmarketdata.product23.intra.v1.1.market", ftypes.STRING, nil, nil, nil, "See the table of Markets Catalog (only used when there is an official recess) on the Connections and Appendix document")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.market_data_group = ProtoField.new("Market Data Group", "bmv.bmvmarketdata.product23.intra.v1.1.marketdatagroup", ftypes.INT8, nil, nil, nil, "See Market Data Groups Catalog")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.message_length = ProtoField.new("Message Length", "bmv.bmvmarketdata.product23.intra.v1.1.messagelength", ftypes.INT16, nil, nil, nil, "Indicates message length contained in this message block")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.message_type = ProtoField.new("Message Type", "bmv.bmvmarketdata.product23.intra.v1.1.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying the message")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.percentage = ProtoField.new("Percentage", "bmv.bmvmarketdata.product23.intra.v1.1.percentage", ftypes.DOUBLE, nil, nil, nil, "Percentage points")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.sector = ProtoField.new("Sector", "bmv.bmvmarketdata.product23.intra.v1.1.sector", ftypes.INT8, nil, nil, nil, "See Industry Classification on the Connections and Appendix document")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.sending_time_utc = ProtoField.new("Sending Time", "bmv.bmvmarketdata.product23.intra.v1.1.sendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Recess’s official sending time. Only used when official recess has occurred.")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.sending_time = ProtoField.new("Sending Time", "bmv.bmvmarketdata.product23.intra.v1.1.sendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Recess’s official sending time. Only used when official recess has occurred.")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.sequence_number = ProtoField.new("Sequence Number", "bmv.bmvmarketdata.product23.intra.v1.1.sequencenumber", ftypes.INT32, nil, nil, nil, "Sequence number of the first message attached to header")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.session = ProtoField.new("Session", "bmv.bmvmarketdata.product23.intra.v1.1.session", ftypes.INT8, nil, nil, nil, "Current session identifier")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.total_messages = ProtoField.new("Total Messages", "bmv.bmvmarketdata.product23.intra.v1.1.totalmessages", ftypes.INT8, nil, nil, nil, "Number of messages after the header")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.trend = ProtoField.new("Trend", "bmv.bmvmarketdata.product23.intra.v1.1.trend", ftypes.STRING, nil, nil, nil, "See Trend Catalog on the Connections and Appendix document")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.variation = ProtoField.new("Variation", "bmv.bmvmarketdata.product23.intra.v1.1.variation", ftypes.DOUBLE, nil, nil, nil, "Variation points")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.volume = ProtoField.new("Volume", "bmv.bmvmarketdata.product23.intra.v1.1.volume", ftypes.INT64, nil, nil, nil, "Traded volume in the sample")

-- Bmv BmvMarketData Product23 Intra 1.1 Framing
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.intra_multicast_header = ProtoField.new("INTRA Multicast Header", "bmv.bmvmarketdata.product23.intra.v1.1.intramulticastheader", ftypes.STRING, nil, nil, nil, "BMV INTRA Multicast Header")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.message_block = ProtoField.new("Message Block", "bmv.bmvmarketdata.product23.intra.v1.1.messageblock", ftypes.STRING, nil, nil, nil, "BMV INTRA Multicast message block")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.message_header = ProtoField.new("Message Header", "bmv.bmvmarketdata.product23.intra.v1.1.messageheader", ftypes.STRING, nil, nil, nil, "Message length and message type")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.packet = ProtoField.new("Packet", "bmv.bmvmarketdata.product23.intra.v1.1.packet", ftypes.STRING, nil, nil, nil, "Bmv INTRA Multicast Udp Packet")

-- Bmv BmvMarketData Product23 1.1 Application Messages
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.events_system_message = ProtoField.new("Events System Message", "bmv.bmvmarketdata.product23.intra.v1.1.eventssystemmessage", ftypes.STRING, nil, nil, nil, "The system of events message is used to inform that an event has occurred, which needs to be of public domain.")
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.general_indices_message = ProtoField.new("General Indices Message", "bmv.bmvmarketdata.product23.intra.v1.1.generalindicesmessage", ftypes.STRING, nil, nil, nil, "Information about the MSE Indices.")

-- Bmv BmvMarketData Product23 Intra 1.1 Generated Fields
omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.message_block_index = ProtoField.new("Message Block Index", "bmv.bmvmarketdata.product23.intra.v1.1.messageblockindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_bmv_bmvmarketdata_product23_intra_v1_1.experts.undecoded = ProtoExpert.new("bmv.bmvmarketdata.product23.intra.v1.1.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_bmv_bmvmarketdata_product23_intra_v1_1.experts.trailing_bytes = ProtoExpert.new("bmv.bmvmarketdata.product23.intra.v1.1.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_bmv_bmvmarketdata_product23_intra_v1_1.experts.message_length_too_small = ProtoExpert.new("bmv.bmvmarketdata.product23.intra.v1.1.messagelengthtoosmall", "Message Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_bmv_bmvmarketdata_product23_intra_v1_1.experts.uncounted = ProtoExpert.new("bmv.bmvmarketdata.product23.intra.v1.1.uncounted", "Bytes remain past the entries the count states", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Bmv BmvMarketData Product23 Intra 1.1 Formatting
-----------------------------------------------------------------------

-- Text field character encoding (Wireshark ENC_ constant)
bmv_bmvmarketdata_product23_intra_v1_1.text_encoding = ENC_ASCII

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
bmv_bmvmarketdata_product23_intra_v1_1.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Bmv BmvMarketData Product23 Intra 1.1 Element Dissection Options
show.application_messages = true
show.headers = true
show.structs = true
show.indexes = true

-- Register Bmv BmvMarketData Product23 Intra 1.1 Show Options
omi_bmv_bmvmarketdata_product23_intra_v1_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_bmv_bmvmarketdata_product23_intra_v1_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_bmv_bmvmarketdata_product23_intra_v1_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_bmv_bmvmarketdata_product23_intra_v1_1.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_bmv_bmvmarketdata_product23_intra_v1_1.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_bmv_bmvmarketdata_product23_intra_v1_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_bmv_bmvmarketdata_product23_intra_v1_1.prefs.show_application_messages then
    show.application_messages = omi_bmv_bmvmarketdata_product23_intra_v1_1.prefs.show_application_messages
  end
  if show.headers ~= omi_bmv_bmvmarketdata_product23_intra_v1_1.prefs.show_headers then
    show.headers = omi_bmv_bmvmarketdata_product23_intra_v1_1.prefs.show_headers
  end
  if show.structs ~= omi_bmv_bmvmarketdata_product23_intra_v1_1.prefs.show_structs then
    show.structs = omi_bmv_bmvmarketdata_product23_intra_v1_1.prefs.show_structs
  end
  if show.indexes ~= omi_bmv_bmvmarketdata_product23_intra_v1_1.prefs.show_indexes then
    show.indexes = omi_bmv_bmvmarketdata_product23_intra_v1_1.prefs.show_indexes
  end
  if bmv_bmvmarketdata_product23_intra_v1_1.timestamp_format ~= omi_bmv_bmvmarketdata_product23_intra_v1_1.prefs.timestamp_format then
    bmv_bmvmarketdata_product23_intra_v1_1.timestamp_format = omi_bmv_bmvmarketdata_product23_intra_v1_1.prefs.timestamp_format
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
-- Protocol Functions
-----------------------------------------------------------------------

-- trim trailing spaces
trim_right_spaces = function(str)
  local finish = str:len()

  while finish > 0 and str:byte(finish) == 0x20 do
    finish = finish - 1
  end

  return str:sub(1, finish)
end


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Bmv BmvMarketData Product23 Intra 1.1 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Component: See Indices Components Catalog on the Connections and Appendix document

bmv_bmvmarketdata_product23_intra_v1_1.component = {}

-- Size: Component
bmv_bmvmarketdata_product23_intra_v1_1.component.size = 2

-- Display: Component
bmv_bmvmarketdata_product23_intra_v1_1.component.display = function(value)
  return "Component: "..value
end

-- Dissect: Component
bmv_bmvmarketdata_product23_intra_v1_1.component.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.component.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = bmv_bmvmarketdata_product23_intra_v1_1.component.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.component, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Datetime: Date and time the packet is created

bmv_bmvmarketdata_product23_intra_v1_1.datetime = {}

-- Size: Datetime
bmv_bmvmarketdata_product23_intra_v1_1.datetime.size = 8

-- Parse: Datetime
bmv_bmvmarketdata_product23_intra_v1_1.datetime.parse = TvbRange.int64

-- Dissect: Datetime
bmv_bmvmarketdata_product23_intra_v1_1.datetime.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.datetime.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.datetime.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.datetime
  if bmv_bmvmarketdata_product23_intra_v1_1.timestamp_format == 3 then field = omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.datetime_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Ending Time: Recess official ending time. Only used when an official recess or automatic recess
-- occurred.

bmv_bmvmarketdata_product23_intra_v1_1.ending_time = {}

-- Size: Ending Time
bmv_bmvmarketdata_product23_intra_v1_1.ending_time.size = 8

-- Parse: Ending Time
bmv_bmvmarketdata_product23_intra_v1_1.ending_time.parse = TvbRange.int64

-- Dissect: Ending Time
bmv_bmvmarketdata_product23_intra_v1_1.ending_time.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.ending_time.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.ending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.ending_time
  if bmv_bmvmarketdata_product23_intra_v1_1.timestamp_format == 3 then field = omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.ending_time_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: See the table of System Event Codes Catalog on the Connections and Appendix document

bmv_bmvmarketdata_product23_intra_v1_1.event_code = {}

-- Size: Event Code
bmv_bmvmarketdata_product23_intra_v1_1.event_code.size = 1

-- Parse: Event Code
bmv_bmvmarketdata_product23_intra_v1_1.event_code.parse = TvbRange.string

-- Display: Event Code
bmv_bmvmarketdata_product23_intra_v1_1.event_code.labels = {
  ["A"] = "Event Code: Start Of System Hours (A)",
  ["B"] = "Event Code: Cancelation Of Offers (B)",
  ["C"] = "Event Code: Start Of Opening Auction (C)",
  ["D"] = "Event Code: Start Of Continuous Market (D)",
  ["E"] = "Event Code: Start Of Wap Period (E)",
  ["F"] = "Event Code: Continuous Market Ends (F)",
  ["G"] = "Event Code: Start Of After Closing Phase (G)",
  ["H"] = "Event Code: It Ends After Closing (H)",
  ["J"] = "Event Code: Transmission Of Final Prices Ends (J)",
  ["K"] = "Event Code: End Of System Hours (K)",
  ["M"] = "Event Code: Start Of Administrative Recess (M)",
  ["N"] = "Event Code: End Of Administrative Recess (N)",
  ["O"] = "Event Code: Start Dvmamx Markets (O)",
  ["P"] = "Event Code: End Of Dvma Markets (P)",
  ["Q"] = "Event Code: End Of Mx Markets (Q)",
  ["R"] = "Event Code: Start Of Opc Modality (R)",
  ["S"] = "Event Code: End Of Opc Modality (S)",
  ["T"] = "Event Code: Start Of Settlement Auction (T)",
  ["U"] = "Event Code: End Of Settlement Auction (U)",
  ["V"] = "Event Code: Final Register Of Settlement Prices (V)",
  ["W"] = "Event Code: Open Interest (W)",
}

bmv_bmvmarketdata_product23_intra_v1_1.event_code.display = function(value)
  return bmv_bmvmarketdata_product23_intra_v1_1.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
bmv_bmvmarketdata_product23_intra_v1_1.event_code.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.event_code.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.event_code.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product23_intra_v1_1.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indices: Indices value

bmv_bmvmarketdata_product23_intra_v1_1.indices = {}

-- Size: Indices
bmv_bmvmarketdata_product23_intra_v1_1.indices.size = 4

-- Parse: Indices
bmv_bmvmarketdata_product23_intra_v1_1.indices.parse = TvbRange.int

-- Display: Indices
bmv_bmvmarketdata_product23_intra_v1_1.indices.display = function(value)
  return "Indices: "..value
end

-- Translate: Indices
bmv_bmvmarketdata_product23_intra_v1_1.indices.translate = function(raw)
  return raw/10000
end

-- Dissect: Indices
bmv_bmvmarketdata_product23_intra_v1_1.indices.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.indices.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product23_intra_v1_1.indices.parse(range)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.indices.translate(raw)
  local display = bmv_bmvmarketdata_product23_intra_v1_1.indices.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.indices, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indices Hour: Time Indices was calculated

bmv_bmvmarketdata_product23_intra_v1_1.indices_hour = {}

-- Size: Indices Hour
bmv_bmvmarketdata_product23_intra_v1_1.indices_hour.size = 8

-- Parse: Indices Hour
bmv_bmvmarketdata_product23_intra_v1_1.indices_hour.parse = TvbRange.int64

-- Dissect: Indices Hour
bmv_bmvmarketdata_product23_intra_v1_1.indices_hour.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.indices_hour.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.indices_hour.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.indices_hour
  if bmv_bmvmarketdata_product23_intra_v1_1.timestamp_format == 3 then field = omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.indices_hour_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Indices Status: See Indices Status Catalog on the Connections and Appendix document

bmv_bmvmarketdata_product23_intra_v1_1.indices_status = {}

-- Size: Indices Status
bmv_bmvmarketdata_product23_intra_v1_1.indices_status.size = 1

-- Parse: Indices Status
bmv_bmvmarketdata_product23_intra_v1_1.indices_status.parse = TvbRange.string

-- Display: Indices Status
bmv_bmvmarketdata_product23_intra_v1_1.indices_status.labels = {
  ["A"] = "Indices Status: Previous (A)",
  ["P"] = "Indices Status: Preliminary (P)",
  ["C"] = "Indices Status: Preliminary Figures (C)",
  ["D"] = "Indices Status: Final (D)",
}

bmv_bmvmarketdata_product23_intra_v1_1.indices_status.display = function(value)
  return bmv_bmvmarketdata_product23_intra_v1_1.indices_status.labels[value] or "Indices Status: Unknown("..value..")"
end

-- Dissect: Indices Status
bmv_bmvmarketdata_product23_intra_v1_1.indices_status.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.indices_status.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.indices_status.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product23_intra_v1_1.indices_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.indices_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Number: Always zero

bmv_bmvmarketdata_product23_intra_v1_1.instrument_number = {}

-- Size: Instrument Number
bmv_bmvmarketdata_product23_intra_v1_1.instrument_number.size = 4

-- Parse: Instrument Number
bmv_bmvmarketdata_product23_intra_v1_1.instrument_number.parse = TvbRange.int

-- Display: Instrument Number
bmv_bmvmarketdata_product23_intra_v1_1.instrument_number.display = function(value)
  return "Instrument Number: "..value
end

-- Dissect: Instrument Number
bmv_bmvmarketdata_product23_intra_v1_1.instrument_number.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.instrument_number.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.instrument_number.parse(range)
  local display = bmv_bmvmarketdata_product23_intra_v1_1.instrument_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.instrument_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Packet length, including header and all attached messages

bmv_bmvmarketdata_product23_intra_v1_1.length = {}

-- Size: Length
bmv_bmvmarketdata_product23_intra_v1_1.length.size = 2

-- Parse: Length
bmv_bmvmarketdata_product23_intra_v1_1.length.parse = TvbRange.int

-- Display: Length
bmv_bmvmarketdata_product23_intra_v1_1.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
bmv_bmvmarketdata_product23_intra_v1_1.length.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.length.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.length.parse(range)
  local display = bmv_bmvmarketdata_product23_intra_v1_1.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market: See the table of Markets Catalog (only used when there is an official recess) on the
-- Connections and Appendix document

bmv_bmvmarketdata_product23_intra_v1_1.market = {}

-- Size: Market
bmv_bmvmarketdata_product23_intra_v1_1.market.size = 1

-- Parse: Market
bmv_bmvmarketdata_product23_intra_v1_1.market.parse = TvbRange.string

-- Display: Market
bmv_bmvmarketdata_product23_intra_v1_1.market.display = function(value)
  if value == "L" then
    return "Market: Local (L)"
  end
  if value == "G" then
    return "Market: Global (G)"
  end
  if value == "D" then
    return "Market: Local Debt (D)"
  end
  if value == "F" then
    return "Market: Global Debt (F)"
  end
  if value == "E" then
    return "Market: Money (E)"
  end
  if value == "M" then
    return "Market: Dollar Option Market (M)"
  end
  if value == "X" then
    return "Market: Stock Market (X)"
  end
  if value == "V" then
    return "Market: Forex And Rates Market (V)"
  end
  if value == "J" then
    return "Market: Fixed Income (J)"
  end
  if value == "B" then
    return "Market: Variable Income (B)"
  end
  if value == "T" then
    return "Market: Metals (T)"
  end
  if value == "I" then
    return "Market: Mutual Funds (I)"
  end
  if value == "W" then
    return "Market: Warrants (W)"
  end
  if value == " " then
    return "Market: All Markets (<whitespace>)"
  end

  return "Market: Unknown("..value..")"
end

-- Dissect: Market
bmv_bmvmarketdata_product23_intra_v1_1.market.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.market.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.market.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product23_intra_v1_1.market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Data Group: See Market Data Groups Catalog

bmv_bmvmarketdata_product23_intra_v1_1.market_data_group = {}

-- Size: Market Data Group
bmv_bmvmarketdata_product23_intra_v1_1.market_data_group.size = 1

-- Parse: Market Data Group
bmv_bmvmarketdata_product23_intra_v1_1.market_data_group.parse = TvbRange.int

-- Display: Market Data Group
bmv_bmvmarketdata_product23_intra_v1_1.market_data_group.labels = {
  [1] = "Market Data Group: Indepth Local Market (1)",
  [2] = "Market Data Group: Indepth Global Market (2)",
  [3] = "Market Data Group: Twenty Price Levels Of Local Market (3)",
  [4] = "Market Data Group: Twenty Price Levels Of Global Market (4)",
  [5] = "Market Data Group: Best Offers Of Local Market (5)",
  [6] = "Market Data Group: Best Offers Of Global Market (6)",
  [7] = "Market Data Group: Ten Price Levels Of Derivative Futures (7)",
  [8] = "Market Data Group: Ten Price Levels Of Derivative Options (8)",
  [9] = "Market Data Group: Best Offers For Derivative Futures (9)",
  [10] = "Market Data Group: Best Offers For Derivative Options (10)",
  [11] = "Market Data Group: Money Market (11)",
  [12] = "Market Data Group: Indices Components (12)",
  [13] = "Market Data Group: Level Of Indices (13)",
  [14] = "Market Data Group: Levels Of Inavs (14)",
  [15] = "Market Data Group: Indepth Local And Global Market (15)",
  [16] = "Market Data Group: Twenty Price Levels Of Local And Global Market (16)",
  [17] = "Market Data Group: Best Offers Of Local And Global Market With Money Market (17)",
  [18] = "Market Data Group: Twenty Price Levels Of Local And Global Market Indices Components Level Of Indices And Levels Of Inavs (18)",
  [19] = "Market Data Group: Ten Price Levels Of Derivative Futures And Derivative Options (19)",
  [20] = "Market Data Group: Best Offers For Derivative Futures And Derivative Options (20)",
  [21] = "Market Data Group: Added Value With Benchmark (21)",
  [22] = "Market Data Group: Added Value With Capitalization Rules (22)",
  [23] = "Market Data Group: Indices Levels With Delay (23)",
  [24] = "Market Data Group: Local And Global Market With Money Market Best Positions With Delay (24)",
  [25] = "Market Data Group: Equities Market Trades Consolidated Feed (25)",
  [26] = "Market Data Group: Best Bid Of The Equities Market Consolidated Feed (26)",
  [27] = "Market Data Group: Full Depth Consolidated Feed (27)",
  [28] = "Market Data Group: Closing Price Origin (28)",
  [29] = "Market Data Group: Analytics Price And Market Depth (29)",
  [32] = "Market Data Group: Analytics Market Quality (32)",
  [33] = "Market Data Group: Analytics Spread Performance (33)",
  [34] = "Market Data Group: Analytics Negotiation (34)",
  [35] = "Market Data Group: Indices Components Strategy (35)",
  [36] = "Market Data Group: Indices Components ESG (36)",
  [37] = "Market Data Group: MOC Local And Global Market (37)",
  [40] = "Market Data Group: Channel Zero Catalogs (40)",
}

bmv_bmvmarketdata_product23_intra_v1_1.market_data_group.display = function(value)
  return bmv_bmvmarketdata_product23_intra_v1_1.market_data_group.labels[value] or "Market Data Group: Unknown("..value..")"
end

-- Dissect: Market Data Group
bmv_bmvmarketdata_product23_intra_v1_1.market_data_group.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.market_data_group.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.market_data_group.parse(range)
  local display = bmv_bmvmarketdata_product23_intra_v1_1.market_data_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.market_data_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Indicates message length contained in this message block

bmv_bmvmarketdata_product23_intra_v1_1.message_length = {}

-- Size: Message Length
bmv_bmvmarketdata_product23_intra_v1_1.message_length.size = 2

-- Parse: Message Length
bmv_bmvmarketdata_product23_intra_v1_1.message_length.parse = TvbRange.int

-- Display: Message Length
bmv_bmvmarketdata_product23_intra_v1_1.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
bmv_bmvmarketdata_product23_intra_v1_1.message_length.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.message_length.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.message_length.parse(range)
  local display = bmv_bmvmarketdata_product23_intra_v1_1.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying the message

bmv_bmvmarketdata_product23_intra_v1_1.message_type = {}

-- Size: Message Type
bmv_bmvmarketdata_product23_intra_v1_1.message_type.size = 1

-- Parse: Message Type
bmv_bmvmarketdata_product23_intra_v1_1.message_type.parse = TvbRange.uint

-- Display: Message Type
bmv_bmvmarketdata_product23_intra_v1_1.message_type.display = function(value)
  if value == 0x53 then
    return "Message Type: Events System Message (0x53)"
  end
  if value == 0x55 then
    return "Message Type: General Indices Message (0x55)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
bmv_bmvmarketdata_product23_intra_v1_1.message_type.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.message_type.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.message_type.parse(range)
  local display = bmv_bmvmarketdata_product23_intra_v1_1.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Percentage: Percentage points

bmv_bmvmarketdata_product23_intra_v1_1.percentage = {}

-- Size: Percentage
bmv_bmvmarketdata_product23_intra_v1_1.percentage.size = 4

-- Parse: Percentage
bmv_bmvmarketdata_product23_intra_v1_1.percentage.parse = TvbRange.int

-- Display: Percentage
bmv_bmvmarketdata_product23_intra_v1_1.percentage.display = function(value)
  return "Percentage: "..value
end

-- Translate: Percentage
bmv_bmvmarketdata_product23_intra_v1_1.percentage.translate = function(raw)
  return raw/10000
end

-- Dissect: Percentage
bmv_bmvmarketdata_product23_intra_v1_1.percentage.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.percentage.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product23_intra_v1_1.percentage.parse(range)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.percentage.translate(raw)
  local display = bmv_bmvmarketdata_product23_intra_v1_1.percentage.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.percentage, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sector: See Industry Classification on the Connections and Appendix document

bmv_bmvmarketdata_product23_intra_v1_1.sector = {}

-- Size: Sector
bmv_bmvmarketdata_product23_intra_v1_1.sector.size = 1

-- Parse: Sector
bmv_bmvmarketdata_product23_intra_v1_1.sector.parse = TvbRange.int

-- Display: Sector
bmv_bmvmarketdata_product23_intra_v1_1.sector.display = function(value)
  return "Sector: "..value
end

-- Dissect: Sector
bmv_bmvmarketdata_product23_intra_v1_1.sector.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.sector.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.sector.parse(range)
  local display = bmv_bmvmarketdata_product23_intra_v1_1.sector.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.sector, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sending Time: Recess’s official sending time. Only used when official recess has occurred.

bmv_bmvmarketdata_product23_intra_v1_1.sending_time = {}

-- Size: Sending Time
bmv_bmvmarketdata_product23_intra_v1_1.sending_time.size = 8

-- Parse: Sending Time
bmv_bmvmarketdata_product23_intra_v1_1.sending_time.parse = TvbRange.int64

-- Dissect: Sending Time
bmv_bmvmarketdata_product23_intra_v1_1.sending_time.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.sending_time.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.sending_time
  if bmv_bmvmarketdata_product23_intra_v1_1.timestamp_format == 3 then field = omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.sending_time_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message attached to header

bmv_bmvmarketdata_product23_intra_v1_1.sequence_number = {}

-- Size: Sequence Number
bmv_bmvmarketdata_product23_intra_v1_1.sequence_number.size = 4

-- Parse: Sequence Number
bmv_bmvmarketdata_product23_intra_v1_1.sequence_number.parse = TvbRange.int

-- Display: Sequence Number
bmv_bmvmarketdata_product23_intra_v1_1.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
bmv_bmvmarketdata_product23_intra_v1_1.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.sequence_number.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.sequence_number.parse(range)
  local display = bmv_bmvmarketdata_product23_intra_v1_1.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Current session identifier

bmv_bmvmarketdata_product23_intra_v1_1.session = {}

-- Size: Session
bmv_bmvmarketdata_product23_intra_v1_1.session.size = 1

-- Parse: Session
bmv_bmvmarketdata_product23_intra_v1_1.session.parse = TvbRange.int

-- Display: Session
bmv_bmvmarketdata_product23_intra_v1_1.session.display = function(value)
  return "Session: "..value
end

-- Dissect: Session
bmv_bmvmarketdata_product23_intra_v1_1.session.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.session.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.session.parse(range)
  local display = bmv_bmvmarketdata_product23_intra_v1_1.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Messages: Number of messages after the header

bmv_bmvmarketdata_product23_intra_v1_1.total_messages = {}

-- Size: Total Messages
bmv_bmvmarketdata_product23_intra_v1_1.total_messages.size = 1

-- Parse: Total Messages
bmv_bmvmarketdata_product23_intra_v1_1.total_messages.parse = TvbRange.int

-- Display: Total Messages
bmv_bmvmarketdata_product23_intra_v1_1.total_messages.display = function(value)
  return "Total Messages: "..value
end

-- Dissect: Total Messages
bmv_bmvmarketdata_product23_intra_v1_1.total_messages.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.total_messages.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.total_messages.parse(range)
  local display = bmv_bmvmarketdata_product23_intra_v1_1.total_messages.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.total_messages, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trend: See Trend Catalog on the Connections and Appendix document

bmv_bmvmarketdata_product23_intra_v1_1.trend = {}

-- Size: Trend
bmv_bmvmarketdata_product23_intra_v1_1.trend.size = 1

-- Parse: Trend
bmv_bmvmarketdata_product23_intra_v1_1.trend.parse = TvbRange.string

-- Display: Trend
bmv_bmvmarketdata_product23_intra_v1_1.trend.display = function(value)
  if value == "A" then
    return "Trend: Increase (A)"
  end
  if value == "B" then
    return "Trend: Decrease (B)"
  end
  if value == "S" then
    return "Trend: Without Change (S)"
  end
  if value == " " then
    return "Trend: Without Operation (<whitespace>)"
  end

  return "Trend: Unknown("..value..")"
end

-- Dissect: Trend
bmv_bmvmarketdata_product23_intra_v1_1.trend.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.trend.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.trend.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product23_intra_v1_1.trend.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.trend, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Variation: Variation points

bmv_bmvmarketdata_product23_intra_v1_1.variation = {}

-- Size: Variation
bmv_bmvmarketdata_product23_intra_v1_1.variation.size = 4

-- Parse: Variation
bmv_bmvmarketdata_product23_intra_v1_1.variation.parse = TvbRange.int

-- Display: Variation
bmv_bmvmarketdata_product23_intra_v1_1.variation.display = function(value)
  return "Variation: "..value
end

-- Translate: Variation
bmv_bmvmarketdata_product23_intra_v1_1.variation.translate = function(raw)
  return raw/10000
end

-- Dissect: Variation
bmv_bmvmarketdata_product23_intra_v1_1.variation.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.variation.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product23_intra_v1_1.variation.parse(range)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.variation.translate(raw)
  local display = bmv_bmvmarketdata_product23_intra_v1_1.variation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.variation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume: Traded volume in the sample

bmv_bmvmarketdata_product23_intra_v1_1.volume = {}

-- Size: Volume
bmv_bmvmarketdata_product23_intra_v1_1.volume.size = 8

-- Parse: Volume
bmv_bmvmarketdata_product23_intra_v1_1.volume.parse = TvbRange.int64

-- Display: Volume
bmv_bmvmarketdata_product23_intra_v1_1.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
bmv_bmvmarketdata_product23_intra_v1_1.volume.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product23_intra_v1_1.volume.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product23_intra_v1_1.volume.parse(range)
  local display = bmv_bmvmarketdata_product23_intra_v1_1.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.volume, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Bmv BmvMarketData Product23 Intra 1.1
-----------------------------------------------------------------------

-- ***********************************************************************
-- General Indices Message: Information about the MSE Indices.

bmv_bmvmarketdata_product23_intra_v1_1.general_indices_message = {}

-- Size: General Indices Message
bmv_bmvmarketdata_product23_intra_v1_1.general_indices_message.size =
  bmv_bmvmarketdata_product23_intra_v1_1.component.size + 
  bmv_bmvmarketdata_product23_intra_v1_1.sector.size + 
  bmv_bmvmarketdata_product23_intra_v1_1.indices_hour.size + 
  bmv_bmvmarketdata_product23_intra_v1_1.volume.size + 
  bmv_bmvmarketdata_product23_intra_v1_1.indices.size + 
  bmv_bmvmarketdata_product23_intra_v1_1.variation.size + 
  bmv_bmvmarketdata_product23_intra_v1_1.percentage.size + 
  bmv_bmvmarketdata_product23_intra_v1_1.trend.size + 
  bmv_bmvmarketdata_product23_intra_v1_1.indices_status.size

-- Display: General Indices Message
bmv_bmvmarketdata_product23_intra_v1_1.general_indices_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: General Indices Message
bmv_bmvmarketdata_product23_intra_v1_1.general_indices_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Component: ALPHA
  index, component = bmv_bmvmarketdata_product23_intra_v1_1.component.dissect(buffer, index, packet, parent)

  -- Sector: Int8
  index, sector = bmv_bmvmarketdata_product23_intra_v1_1.sector.dissect(buffer, index, packet, parent)

  -- Indices Hour: Timestamp(2)
  index, indices_hour = bmv_bmvmarketdata_product23_intra_v1_1.indices_hour.dissect(buffer, index, packet, parent)

  -- Volume: Int64
  index, volume = bmv_bmvmarketdata_product23_intra_v1_1.volume.dissect(buffer, index, packet, parent)

  -- Indices: Price (4)
  index, indices = bmv_bmvmarketdata_product23_intra_v1_1.indices.dissect(buffer, index, packet, parent)

  -- Variation: Price (4)
  index, variation = bmv_bmvmarketdata_product23_intra_v1_1.variation.dissect(buffer, index, packet, parent)

  -- Percentage: Price (4)
  index, percentage = bmv_bmvmarketdata_product23_intra_v1_1.percentage.dissect(buffer, index, packet, parent)

  -- Trend: ALPHA
  index, trend = bmv_bmvmarketdata_product23_intra_v1_1.trend.dissect(buffer, index, packet, parent)

  -- Indices Status: ALPHA
  index, indices_status = bmv_bmvmarketdata_product23_intra_v1_1.indices_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: General Indices Message
bmv_bmvmarketdata_product23_intra_v1_1.general_indices_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.general_indices_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product23_intra_v1_1.general_indices_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product23_intra_v1_1.general_indices_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product23_intra_v1_1.general_indices_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Events System Message: The system of events message is used to inform that an event has occurred,
-- which needs to be of public domain.

bmv_bmvmarketdata_product23_intra_v1_1.events_system_message = {}

-- Size: Events System Message
bmv_bmvmarketdata_product23_intra_v1_1.events_system_message.size =
  bmv_bmvmarketdata_product23_intra_v1_1.instrument_number.size + 
  bmv_bmvmarketdata_product23_intra_v1_1.event_code.size + 
  bmv_bmvmarketdata_product23_intra_v1_1.market.size + 
  bmv_bmvmarketdata_product23_intra_v1_1.sending_time.size + 
  bmv_bmvmarketdata_product23_intra_v1_1.ending_time.size

-- Display: Events System Message
bmv_bmvmarketdata_product23_intra_v1_1.events_system_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Events System Message
bmv_bmvmarketdata_product23_intra_v1_1.events_system_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Number: Int32
  index, instrument_number = bmv_bmvmarketdata_product23_intra_v1_1.instrument_number.dissect(buffer, index, packet, parent)

  -- Event Code: ALPHA
  index, event_code = bmv_bmvmarketdata_product23_intra_v1_1.event_code.dissect(buffer, index, packet, parent)

  -- Market: ALPHA
  index, market = bmv_bmvmarketdata_product23_intra_v1_1.market.dissect(buffer, index, packet, parent)

  -- Sending Time: Timestamp(2)
  index, sending_time = bmv_bmvmarketdata_product23_intra_v1_1.sending_time.dissect(buffer, index, packet, parent)

  -- Ending Time: Timestamp(2)
  index, ending_time = bmv_bmvmarketdata_product23_intra_v1_1.ending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Events System Message
bmv_bmvmarketdata_product23_intra_v1_1.events_system_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.events_system_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product23_intra_v1_1.events_system_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product23_intra_v1_1.events_system_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product23_intra_v1_1.events_system_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

bmv_bmvmarketdata_product23_intra_v1_1.payload = {}

-- Dissect: Payload
bmv_bmvmarketdata_product23_intra_v1_1.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Events System Message
  if message_type == 0x53 then
    return bmv_bmvmarketdata_product23_intra_v1_1.events_system_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect General Indices Message
  if message_type == 0x55 then
    return bmv_bmvmarketdata_product23_intra_v1_1.general_indices_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Message length and message type

bmv_bmvmarketdata_product23_intra_v1_1.message_header = {}

-- Size: Message Header
bmv_bmvmarketdata_product23_intra_v1_1.message_header.size =
  bmv_bmvmarketdata_product23_intra_v1_1.message_length.size + 
  bmv_bmvmarketdata_product23_intra_v1_1.message_type.size

-- Display: Message Header
bmv_bmvmarketdata_product23_intra_v1_1.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
bmv_bmvmarketdata_product23_intra_v1_1.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: Int16
  index, message_length = bmv_bmvmarketdata_product23_intra_v1_1.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: ALPHA
  index, message_type = bmv_bmvmarketdata_product23_intra_v1_1.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
bmv_bmvmarketdata_product23_intra_v1_1.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.message_header, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product23_intra_v1_1.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product23_intra_v1_1.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product23_intra_v1_1.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Block: BMV INTRA Multicast message block

bmv_bmvmarketdata_product23_intra_v1_1.message_block = {}

-- Display: Message Block
bmv_bmvmarketdata_product23_intra_v1_1.message_block.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Block
bmv_bmvmarketdata_product23_intra_v1_1.message_block.fields = function(buffer, offset, packet, parent, size_of_message_block, message_block_index)
  local index = offset

  -- Implicit Message Block Index
  if message_block_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.message_block_index, message_block_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = bmv_bmvmarketdata_product23_intra_v1_1.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 2 branches
  index = bmv_bmvmarketdata_product23_intra_v1_1.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message Block
bmv_bmvmarketdata_product23_intra_v1_1.message_block.dissect = function(buffer, offset, packet, parent, size_of_message_block, message_block_index)
  local index = offset + size_of_message_block

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.message_block, buffer(offset, 0))
    local decoded, failure = pcall(bmv_bmvmarketdata_product23_intra_v1_1.message_block.fields, bounded, offset, packet, parent, size_of_message_block, message_block_index)
    if not decoded then
      undecoded(failure, parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.experts.undecoded, "Message Block does not decode within its "..size_of_message_block.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_bmv_bmvmarketdata_product23_intra_v1_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message Block reads "..(failure - offset).." of its "..size_of_message_block.." bytes")
    end
    tree.set_len(parent, size_of_message_block)
    local display = bmv_bmvmarketdata_product23_intra_v1_1.message_block.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(bmv_bmvmarketdata_product23_intra_v1_1.message_block.fields, bounded, offset, packet, parent, size_of_message_block, message_block_index)
    if not decoded then
      undecoded(failure, parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.experts.undecoded, "Message Block does not decode within its "..size_of_message_block.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_bmv_bmvmarketdata_product23_intra_v1_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message Block reads "..(failure - offset).." of its "..size_of_message_block.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- INTRA Multicast Header: BMV INTRA Multicast Header

bmv_bmvmarketdata_product23_intra_v1_1.intra_multicast_header = {}

-- Size: INTRA Multicast Header
bmv_bmvmarketdata_product23_intra_v1_1.intra_multicast_header.size =
  bmv_bmvmarketdata_product23_intra_v1_1.length.size + 
  bmv_bmvmarketdata_product23_intra_v1_1.total_messages.size + 
  bmv_bmvmarketdata_product23_intra_v1_1.market_data_group.size + 
  bmv_bmvmarketdata_product23_intra_v1_1.session.size + 
  bmv_bmvmarketdata_product23_intra_v1_1.sequence_number.size + 
  bmv_bmvmarketdata_product23_intra_v1_1.datetime.size

-- Display: INTRA Multicast Header
bmv_bmvmarketdata_product23_intra_v1_1.intra_multicast_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: INTRA Multicast Header
bmv_bmvmarketdata_product23_intra_v1_1.intra_multicast_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: Int16
  index, length = bmv_bmvmarketdata_product23_intra_v1_1.length.dissect(buffer, index, packet, parent)

  -- Total Messages: Int8
  index, total_messages = bmv_bmvmarketdata_product23_intra_v1_1.total_messages.dissect(buffer, index, packet, parent)

  -- Market Data Group: Int8
  index, market_data_group = bmv_bmvmarketdata_product23_intra_v1_1.market_data_group.dissect(buffer, index, packet, parent)

  -- Session: Int8
  index, session = bmv_bmvmarketdata_product23_intra_v1_1.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: Int32
  index, sequence_number = bmv_bmvmarketdata_product23_intra_v1_1.sequence_number.dissect(buffer, index, packet, parent)

  -- Datetime: Timestamp(3)
  index, datetime = bmv_bmvmarketdata_product23_intra_v1_1.datetime.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: INTRA Multicast Header
bmv_bmvmarketdata_product23_intra_v1_1.intra_multicast_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1.fields.intra_multicast_header, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product23_intra_v1_1.intra_multicast_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product23_intra_v1_1.intra_multicast_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product23_intra_v1_1.intra_multicast_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Bmv INTRA Multicast Udp Packet

bmv_bmvmarketdata_product23_intra_v1_1.packet = {}

-- Verify required size of Udp packet
bmv_bmvmarketdata_product23_intra_v1_1.packet.requiredsize = function(buffer)
  return buffer:len() >= bmv_bmvmarketdata_product23_intra_v1_1.intra_multicast_header.size
end

-- Dissect Packet
bmv_bmvmarketdata_product23_intra_v1_1.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- INTRA Multicast Header: Struct of 6 fields
  index, intra_multicast_header = bmv_bmvmarketdata_product23_intra_v1_1.intra_multicast_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message Block
  local end_of_payload = buffer:len()

  -- Message Block: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload and message_index < total_messages do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_bmv_bmvmarketdata_product23_intra_v1_1.experts.undecoded, "Message Length runs past the end of the payload")
      break
    end

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):int()

    -- Runtime Size Of: Message Block
    local size_of_message_block = message_length + 2

    -- Stop where the size cannot hold what it is read from
    if size_of_message_block < 3 then
      parent:add_proto_expert_info(omi_bmv_bmvmarketdata_product23_intra_v1_1.experts.message_length_too_small, "Message Block of "..size_of_message_block.." bytes ends inside its Message Header")
      break
    end

    -- Message Block: Struct of 2 fields
    index, message_block = bmv_bmvmarketdata_product23_intra_v1_1.message_block.dissect(buffer, index, packet, parent, size_of_message_block, message_block_index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Bytes the count leaves are no entry it states
  if message_index >= total_messages and index < end_of_payload then
    parent:add_proto_expert_info(omi_bmv_bmvmarketdata_product23_intra_v1_1.experts.uncounted, "Bytes remain past the "..total_messages.." Message Block the count states")
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_bmv_bmvmarketdata_product23_intra_v1_1.init()
end

-- Dissector for Bmv BmvMarketData Product23 Intra 1.1
function omi_bmv_bmvmarketdata_product23_intra_v1_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_bmv_bmvmarketdata_product23_intra_v1_1.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_bmv_bmvmarketdata_product23_intra_v1_1, buffer(), omi_bmv_bmvmarketdata_product23_intra_v1_1.description, "("..buffer:len().." Bytes)")
  return bmv_bmvmarketdata_product23_intra_v1_1.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
bmv_bmvmarketdata_product23_intra_v1_1.packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local message_type = buffer(19, 1):uint()

  -- Events System Message
  if message_type == 0x53 then
    return true
  end

  -- General Indices Message
  if message_type == 0x55 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Bmv BmvMarketData Product23 Intra 1.1 (Udp)
local function omi_bmv_bmvmarketdata_product23_intra_v1_1_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not bmv_bmvmarketdata_product23_intra_v1_1.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not bmv_bmvmarketdata_product23_intra_v1_1.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_bmv_bmvmarketdata_product23_intra_v1_1
  omi_bmv_bmvmarketdata_product23_intra_v1_1.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Bmv BmvMarketData Product23 Intra 1.1
omi_bmv_bmvmarketdata_product23_intra_v1_1:register_heuristic("udp", omi_bmv_bmvmarketdata_product23_intra_v1_1_udp_heuristic)

-- Register Bmv BmvMarketData Product23 Intra 1.1 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_bmv_bmvmarketdata_product23_intra_v1_1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Bolsa Mexicana de Valores
--   Version: 1.1
--   Specification: Market Data Multicast_P23_1_ENG.pdf
--   Specification: Connection_Appendix_6.pdf
--   Specification: Conexion_anexos_es_6.pdf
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
