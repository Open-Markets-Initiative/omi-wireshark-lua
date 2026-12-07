-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Bmv BmvMarketData Product34 Intra 1.1 Protocol
local omi_bmv_bmvmarketdata_product34_intra_v1_1 = Proto("Omi.Bmv.BmvMarketData.Product34.Intra.v1.1", "Bmv BmvMarketData Product34 Intra 1.1")

-- Protocol table
local bmv_bmvmarketdata_product34_intra_v1_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Bmv BmvMarketData Product34 Intra 1.1 Fields
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.average_traded_value = ProtoField.new("Average Traded Value", "bmv.bmvmarketdata.product34.intra.v1.1.averagetradedvalue", ftypes.DOUBLE, nil, nil, nil, "Average traded value per trade")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.average_volume = ProtoField.new("Average Volume", "bmv.bmvmarketdata.product34.intra.v1.1.averagevolume", ftypes.INT64, nil, nil, nil, "Average volume per trade")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.datetime_utc = ProtoField.new("Datetime", "bmv.bmvmarketdata.product34.intra.v1.1.datetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date and time the packet is created")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.datetime = ProtoField.new("Datetime", "bmv.bmvmarketdata.product34.intra.v1.1.datetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date and time the packet is created")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.indices = ProtoField.new("Indices", "bmv.bmvmarketdata.product34.intra.v1.1.indices", ftypes.STRING, nil, nil, nil, "See Indices Samples Catalog on the Connections and Appendix document")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.instrument_number = ProtoField.new("Instrument Number", "bmv.bmvmarketdata.product34.intra.v1.1.instrumentnumber", ftypes.INT32, nil, nil, nil, "Unique code during instruments life")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.length = ProtoField.new("Length", "bmv.bmvmarketdata.product34.intra.v1.1.length", ftypes.INT16, nil, nil, nil, "Packet length, including header and all attached messages")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.market = ProtoField.new("Market", "bmv.bmvmarketdata.product34.intra.v1.1.market", ftypes.STRING, nil, nil, nil, "L-Local / G-Global / T-ETF’s / F-REIT’s")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.market_data_group = ProtoField.new("Market Data Group", "bmv.bmvmarketdata.product34.intra.v1.1.marketdatagroup", ftypes.INT8, nil, nil, nil, "See Market Data Groups Catalog")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.market_share_amount = ProtoField.new("Market Share Amount", "bmv.bmvmarketdata.product34.intra.v1.1.marketshareamount", ftypes.DOUBLE, nil, nil, nil, "Market share in traded value")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.market_share_trades = ProtoField.new("Market Share Trades", "bmv.bmvmarketdata.product34.intra.v1.1.marketsharetrades", ftypes.DOUBLE, nil, nil, nil, "Market share in traded value")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.message_length = ProtoField.new("Message Length", "bmv.bmvmarketdata.product34.intra.v1.1.messagelength", ftypes.INT16, nil, nil, nil, "Indicates message length contained in this message block")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.message_type = ProtoField.new("Message Type", "bmv.bmvmarketdata.product34.intra.v1.1.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying the message")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.messages = ProtoField.new("Messages", "bmv.bmvmarketdata.product34.intra.v1.1.messages", ftypes.INT32, nil, nil, nil, "Number of messages received")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.messages_ask = ProtoField.new("Messages Ask", "bmv.bmvmarketdata.product34.intra.v1.1.messagesask", ftypes.INT32, nil, nil, nil, "Ask quotes messages received")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.messages_bid = ProtoField.new("Messages Bid", "bmv.bmvmarketdata.product34.intra.v1.1.messagesbid", ftypes.INT32, nil, nil, nil, "Bid quotes messages received")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.messages_canceled = ProtoField.new("Messages Canceled", "bmv.bmvmarketdata.product34.intra.v1.1.messagescanceled", ftypes.INT32, nil, nil, nil, "Number of canceled messages")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.messages_modified = ProtoField.new("Messages Modified", "bmv.bmvmarketdata.product34.intra.v1.1.messagesmodified", ftypes.INT32, nil, nil, nil, "Number of modified messages")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.origin = ProtoField.new("Origin", "bmv.bmvmarketdata.product34.intra.v1.1.origin", ftypes.STRING, nil, nil, nil, "M-BMV I-BIVA")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.ratio = ProtoField.new("Ratio", "bmv.bmvmarketdata.product34.intra.v1.1.ratio", ftypes.INT32, nil, nil, nil, "Message to trade conversion ratio")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.sector = ProtoField.new("Sector", "bmv.bmvmarketdata.product34.intra.v1.1.sector", ftypes.INT8, nil, nil, nil, "See Industry Classification on the Connections and Appendix document")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.sequence_number = ProtoField.new("Sequence Number", "bmv.bmvmarketdata.product34.intra.v1.1.sequencenumber", ftypes.INT32, nil, nil, nil, "Sequence number of the first message attached to header")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.session = ProtoField.new("Session", "bmv.bmvmarketdata.product34.intra.v1.1.session", ftypes.INT8, nil, nil, nil, "Current session identifier")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.spread_basis_points = ProtoField.new("Spread Basis Points", "bmv.bmvmarketdata.product34.intra.v1.1.spreadbasispoints", ftypes.DOUBLE, nil, nil, nil, "Spread expressed in basis points")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.spread_mxn = ProtoField.new("Spread Mxn", "bmv.bmvmarketdata.product34.intra.v1.1.spreadmxn", ftypes.DOUBLE, nil, nil, nil, "Spread expressed in monetary units (MXN)")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.total_messages = ProtoField.new("Total Messages", "bmv.bmvmarketdata.product34.intra.v1.1.totalmessages", ftypes.INT8, nil, nil, nil, "Number of messages after the header")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.traded_value = ProtoField.new("Traded Value", "bmv.bmvmarketdata.product34.intra.v1.1.tradedvalue", ftypes.DOUBLE, nil, nil, nil, "Traded value sum")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.trades = ProtoField.new("Trades", "bmv.bmvmarketdata.product34.intra.v1.1.trades", ftypes.INT32, nil, nil, nil, "Total number of trades")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.volume = ProtoField.new("Volume", "bmv.bmvmarketdata.product34.intra.v1.1.volume", ftypes.INT64, nil, nil, nil, "Volume sum")

-- Bmv BmvMarketData Product34 Intra 1.1 Framing
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.intra_multicast_header = ProtoField.new("INTRA Multicast Header", "bmv.bmvmarketdata.product34.intra.v1.1.intramulticastheader", ftypes.STRING, nil, nil, nil, "BMV INTRA Multicast Header")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.message_block = ProtoField.new("Message Block", "bmv.bmvmarketdata.product34.intra.v1.1.messageblock", ftypes.STRING, nil, nil, nil, "BMV INTRA Multicast message block")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.message_header = ProtoField.new("Message Header", "bmv.bmvmarketdata.product34.intra.v1.1.messageheader", ftypes.STRING, nil, nil, nil, "Message length and message type")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.packet = ProtoField.new("Packet", "bmv.bmvmarketdata.product34.intra.v1.1.packet", ftypes.STRING, nil, nil, nil, "Bmv INTRA Multicast Udp Packet")

-- Bmv BmvMarketData Product34 1.1 Application Messages
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.benchmark_trade_message = ProtoField.new("Benchmark Trade Message", "bmv.bmvmarketdata.product34.intra.v1.1.benchmarktrademessage", ftypes.STRING, nil, nil, nil, "Trading statistics by trade.")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.big_picture_message = ProtoField.new("Big Picture Message", "bmv.bmvmarketdata.product34.intra.v1.1.bigpicturemessage", ftypes.STRING, nil, nil, nil, "Market share summary of the stock exchanges.")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.hour_tracker_message = ProtoField.new("Hour Tracker Message", "bmv.bmvmarketdata.product34.intra.v1.1.hourtrackermessage", ftypes.STRING, nil, nil, nil, "Trading performance evolution per hour.")
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.message_ratio_message = ProtoField.new("Message Ratio Message", "bmv.bmvmarketdata.product34.intra.v1.1.messageratiomessage", ftypes.STRING, nil, nil, nil, "Message to trade ratio conversion.")

-- Bmv BmvMarketData Product34 Intra 1.1 Generated Fields
omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.message_block_index = ProtoField.new("Message Block Index", "bmv.bmvmarketdata.product34.intra.v1.1.messageblockindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_bmv_bmvmarketdata_product34_intra_v1_1.experts.undecoded = ProtoExpert.new("bmv.bmvmarketdata.product34.intra.v1.1.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_bmv_bmvmarketdata_product34_intra_v1_1.experts.trailing_bytes = ProtoExpert.new("bmv.bmvmarketdata.product34.intra.v1.1.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_bmv_bmvmarketdata_product34_intra_v1_1.experts.message_length_too_small = ProtoExpert.new("bmv.bmvmarketdata.product34.intra.v1.1.messagelengthtoosmall", "Message Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_bmv_bmvmarketdata_product34_intra_v1_1.experts.uncounted = ProtoExpert.new("bmv.bmvmarketdata.product34.intra.v1.1.uncounted", "Bytes remain past the entries the count states", expert.group.PROTOCOL, expert.severity.WARN)

-----------------------------------------------------------------------
-- Bmv BmvMarketData Product34 Intra 1.1 Formatting
-----------------------------------------------------------------------

-- Text field character encoding (Wireshark ENC_ constant)
bmv_bmvmarketdata_product34_intra_v1_1.text_encoding = ENC_ASCII

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
bmv_bmvmarketdata_product34_intra_v1_1.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Bmv BmvMarketData Product34 Intra 1.1 Element Dissection Options
show.application_messages = true
show.headers = true
show.structs = true
show.indexes = true

-- Register Bmv BmvMarketData Product34 Intra 1.1 Show Options
omi_bmv_bmvmarketdata_product34_intra_v1_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_bmv_bmvmarketdata_product34_intra_v1_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_bmv_bmvmarketdata_product34_intra_v1_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_bmv_bmvmarketdata_product34_intra_v1_1.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_bmv_bmvmarketdata_product34_intra_v1_1.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_bmv_bmvmarketdata_product34_intra_v1_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_bmv_bmvmarketdata_product34_intra_v1_1.prefs.show_application_messages then
    show.application_messages = omi_bmv_bmvmarketdata_product34_intra_v1_1.prefs.show_application_messages
  end
  if show.headers ~= omi_bmv_bmvmarketdata_product34_intra_v1_1.prefs.show_headers then
    show.headers = omi_bmv_bmvmarketdata_product34_intra_v1_1.prefs.show_headers
  end
  if show.structs ~= omi_bmv_bmvmarketdata_product34_intra_v1_1.prefs.show_structs then
    show.structs = omi_bmv_bmvmarketdata_product34_intra_v1_1.prefs.show_structs
  end
  if show.indexes ~= omi_bmv_bmvmarketdata_product34_intra_v1_1.prefs.show_indexes then
    show.indexes = omi_bmv_bmvmarketdata_product34_intra_v1_1.prefs.show_indexes
  end
  if bmv_bmvmarketdata_product34_intra_v1_1.timestamp_format ~= omi_bmv_bmvmarketdata_product34_intra_v1_1.prefs.timestamp_format then
    bmv_bmvmarketdata_product34_intra_v1_1.timestamp_format = omi_bmv_bmvmarketdata_product34_intra_v1_1.prefs.timestamp_format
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
-- Bmv BmvMarketData Product34 Intra 1.1 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Average Traded Value: Average traded value per trade

bmv_bmvmarketdata_product34_intra_v1_1.average_traded_value = {}

-- Size: Average Traded Value
bmv_bmvmarketdata_product34_intra_v1_1.average_traded_value.size = 8

-- Parse: Average Traded Value
bmv_bmvmarketdata_product34_intra_v1_1.average_traded_value.parse = TvbRange.int64

-- Display: Average Traded Value
bmv_bmvmarketdata_product34_intra_v1_1.average_traded_value.display = function(value)
  return "Average Traded Value: "..value
end

-- Translate: Average Traded Value
bmv_bmvmarketdata_product34_intra_v1_1.average_traded_value.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Average Traded Value
bmv_bmvmarketdata_product34_intra_v1_1.average_traded_value.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.average_traded_value.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product34_intra_v1_1.average_traded_value.parse(range)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.average_traded_value.translate(raw)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.average_traded_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.average_traded_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Average Volume: Average volume per trade

bmv_bmvmarketdata_product34_intra_v1_1.average_volume = {}

-- Size: Average Volume
bmv_bmvmarketdata_product34_intra_v1_1.average_volume.size = 8

-- Parse: Average Volume
bmv_bmvmarketdata_product34_intra_v1_1.average_volume.parse = TvbRange.int64

-- Display: Average Volume
bmv_bmvmarketdata_product34_intra_v1_1.average_volume.display = function(value)
  return "Average Volume: "..value
end

-- Dissect: Average Volume
bmv_bmvmarketdata_product34_intra_v1_1.average_volume.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.average_volume.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.average_volume.parse(range)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.average_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.average_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Datetime: Date and time the packet is created

bmv_bmvmarketdata_product34_intra_v1_1.datetime = {}

-- Size: Datetime
bmv_bmvmarketdata_product34_intra_v1_1.datetime.size = 8

-- Parse: Datetime
bmv_bmvmarketdata_product34_intra_v1_1.datetime.parse = TvbRange.int64

-- Dissect: Datetime
bmv_bmvmarketdata_product34_intra_v1_1.datetime.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.datetime.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.datetime.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.datetime
  if bmv_bmvmarketdata_product34_intra_v1_1.timestamp_format == 3 then field = omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.datetime_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Indices: See Indices Samples Catalog on the Connections and Appendix document

bmv_bmvmarketdata_product34_intra_v1_1.indices = {}

-- Size: Indices
bmv_bmvmarketdata_product34_intra_v1_1.indices.size = 2

-- Display: Indices
bmv_bmvmarketdata_product34_intra_v1_1.indices.display = function(value)
  return "Indices: "..value
end

-- Dissect: Indices
bmv_bmvmarketdata_product34_intra_v1_1.indices.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.indices.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = bmv_bmvmarketdata_product34_intra_v1_1.indices.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.indices, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Number: Unique code during instruments life

bmv_bmvmarketdata_product34_intra_v1_1.instrument_number = {}

-- Size: Instrument Number
bmv_bmvmarketdata_product34_intra_v1_1.instrument_number.size = 4

-- Parse: Instrument Number
bmv_bmvmarketdata_product34_intra_v1_1.instrument_number.parse = TvbRange.int

-- Display: Instrument Number
bmv_bmvmarketdata_product34_intra_v1_1.instrument_number.display = function(value)
  return "Instrument Number: "..value
end

-- Dissect: Instrument Number
bmv_bmvmarketdata_product34_intra_v1_1.instrument_number.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.instrument_number.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.instrument_number.parse(range)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.instrument_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.instrument_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Packet length, including header and all attached messages

bmv_bmvmarketdata_product34_intra_v1_1.length = {}

-- Size: Length
bmv_bmvmarketdata_product34_intra_v1_1.length.size = 2

-- Parse: Length
bmv_bmvmarketdata_product34_intra_v1_1.length.parse = TvbRange.int

-- Display: Length
bmv_bmvmarketdata_product34_intra_v1_1.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
bmv_bmvmarketdata_product34_intra_v1_1.length.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.length.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.length.parse(range)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market: L-Local / G-Global / T-ETF’s / F-REIT’s

bmv_bmvmarketdata_product34_intra_v1_1.market = {}

-- Size: Market
bmv_bmvmarketdata_product34_intra_v1_1.market.size = 1

-- Parse: Market
bmv_bmvmarketdata_product34_intra_v1_1.market.parse = TvbRange.string

-- Display: Market
bmv_bmvmarketdata_product34_intra_v1_1.market.labels = {
  ["L"] = "Market: Local (L)",
  ["G"] = "Market: Global (G)",
  ["T"] = "Market: Et Fs (T)",
  ["F"] = "Market: Rei Ts (F)",
}

bmv_bmvmarketdata_product34_intra_v1_1.market.display = function(value)
  return bmv_bmvmarketdata_product34_intra_v1_1.market.labels[value] or "Market: Unknown("..value..")"
end

-- Dissect: Market
bmv_bmvmarketdata_product34_intra_v1_1.market.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.market.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.market.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Data Group: See Market Data Groups Catalog

bmv_bmvmarketdata_product34_intra_v1_1.market_data_group = {}

-- Size: Market Data Group
bmv_bmvmarketdata_product34_intra_v1_1.market_data_group.size = 1

-- Parse: Market Data Group
bmv_bmvmarketdata_product34_intra_v1_1.market_data_group.parse = TvbRange.int

-- Display: Market Data Group
bmv_bmvmarketdata_product34_intra_v1_1.market_data_group.labels = {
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

bmv_bmvmarketdata_product34_intra_v1_1.market_data_group.display = function(value)
  return bmv_bmvmarketdata_product34_intra_v1_1.market_data_group.labels[value] or "Market Data Group: Unknown("..value..")"
end

-- Dissect: Market Data Group
bmv_bmvmarketdata_product34_intra_v1_1.market_data_group.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.market_data_group.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.market_data_group.parse(range)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.market_data_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.market_data_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Share Amount: Market share in traded value

bmv_bmvmarketdata_product34_intra_v1_1.market_share_amount = {}

-- Size: Market Share Amount
bmv_bmvmarketdata_product34_intra_v1_1.market_share_amount.size = 4

-- Parse: Market Share Amount
bmv_bmvmarketdata_product34_intra_v1_1.market_share_amount.parse = TvbRange.int

-- Display: Market Share Amount
bmv_bmvmarketdata_product34_intra_v1_1.market_share_amount.display = function(value)
  return "Market Share Amount: "..value
end

-- Translate: Market Share Amount
bmv_bmvmarketdata_product34_intra_v1_1.market_share_amount.translate = function(raw)
  return raw/10000
end

-- Dissect: Market Share Amount
bmv_bmvmarketdata_product34_intra_v1_1.market_share_amount.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.market_share_amount.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product34_intra_v1_1.market_share_amount.parse(range)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.market_share_amount.translate(raw)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.market_share_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.market_share_amount, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Share Trades: Market share in traded value

bmv_bmvmarketdata_product34_intra_v1_1.market_share_trades = {}

-- Size: Market Share Trades
bmv_bmvmarketdata_product34_intra_v1_1.market_share_trades.size = 4

-- Parse: Market Share Trades
bmv_bmvmarketdata_product34_intra_v1_1.market_share_trades.parse = TvbRange.int

-- Display: Market Share Trades
bmv_bmvmarketdata_product34_intra_v1_1.market_share_trades.display = function(value)
  return "Market Share Trades: "..value
end

-- Translate: Market Share Trades
bmv_bmvmarketdata_product34_intra_v1_1.market_share_trades.translate = function(raw)
  return raw/10000
end

-- Dissect: Market Share Trades
bmv_bmvmarketdata_product34_intra_v1_1.market_share_trades.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.market_share_trades.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product34_intra_v1_1.market_share_trades.parse(range)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.market_share_trades.translate(raw)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.market_share_trades.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.market_share_trades, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Indicates message length contained in this message block

bmv_bmvmarketdata_product34_intra_v1_1.message_length = {}

-- Size: Message Length
bmv_bmvmarketdata_product34_intra_v1_1.message_length.size = 2

-- Parse: Message Length
bmv_bmvmarketdata_product34_intra_v1_1.message_length.parse = TvbRange.int

-- Display: Message Length
bmv_bmvmarketdata_product34_intra_v1_1.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
bmv_bmvmarketdata_product34_intra_v1_1.message_length.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.message_length.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.message_length.parse(range)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying the message

bmv_bmvmarketdata_product34_intra_v1_1.message_type = {}

-- Size: Message Type
bmv_bmvmarketdata_product34_intra_v1_1.message_type.size = 1

-- Parse: Message Type
bmv_bmvmarketdata_product34_intra_v1_1.message_type.parse = TvbRange.uint

-- Display: Message Type
bmv_bmvmarketdata_product34_intra_v1_1.message_type.display = function(value)
  if value == 0x27 then
    return "Message Type: Big Picture Message (0x27)"
  end
  if value == 0x3A then
    return "Message Type: Benchmark Trade Message (0x3A)"
  end
  if value == 0x2F then
    return "Message Type: Hour Tracker Message (0x2F)"
  end
  if value == 0x7D then
    return "Message Type: Message Ratio Message (0x7D)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
bmv_bmvmarketdata_product34_intra_v1_1.message_type.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.message_type.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.message_type.parse(range)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Messages: Number of messages received

bmv_bmvmarketdata_product34_intra_v1_1.messages = {}

-- Size: Messages
bmv_bmvmarketdata_product34_intra_v1_1.messages.size = 4

-- Parse: Messages
bmv_bmvmarketdata_product34_intra_v1_1.messages.parse = TvbRange.int

-- Display: Messages
bmv_bmvmarketdata_product34_intra_v1_1.messages.display = function(value)
  return "Messages: "..value
end

-- Dissect: Messages
bmv_bmvmarketdata_product34_intra_v1_1.messages.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.messages.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.messages.parse(range)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.messages.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.messages, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Messages Ask: Ask quotes messages received

bmv_bmvmarketdata_product34_intra_v1_1.messages_ask = {}

-- Size: Messages Ask
bmv_bmvmarketdata_product34_intra_v1_1.messages_ask.size = 4

-- Parse: Messages Ask
bmv_bmvmarketdata_product34_intra_v1_1.messages_ask.parse = TvbRange.int

-- Display: Messages Ask
bmv_bmvmarketdata_product34_intra_v1_1.messages_ask.display = function(value)
  return "Messages Ask: "..value
end

-- Dissect: Messages Ask
bmv_bmvmarketdata_product34_intra_v1_1.messages_ask.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.messages_ask.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.messages_ask.parse(range)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.messages_ask.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.messages_ask, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Messages Bid: Bid quotes messages received

bmv_bmvmarketdata_product34_intra_v1_1.messages_bid = {}

-- Size: Messages Bid
bmv_bmvmarketdata_product34_intra_v1_1.messages_bid.size = 4

-- Parse: Messages Bid
bmv_bmvmarketdata_product34_intra_v1_1.messages_bid.parse = TvbRange.int

-- Display: Messages Bid
bmv_bmvmarketdata_product34_intra_v1_1.messages_bid.display = function(value)
  return "Messages Bid: "..value
end

-- Dissect: Messages Bid
bmv_bmvmarketdata_product34_intra_v1_1.messages_bid.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.messages_bid.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.messages_bid.parse(range)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.messages_bid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.messages_bid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Messages Canceled: Number of canceled messages

bmv_bmvmarketdata_product34_intra_v1_1.messages_canceled = {}

-- Size: Messages Canceled
bmv_bmvmarketdata_product34_intra_v1_1.messages_canceled.size = 4

-- Parse: Messages Canceled
bmv_bmvmarketdata_product34_intra_v1_1.messages_canceled.parse = TvbRange.int

-- Display: Messages Canceled
bmv_bmvmarketdata_product34_intra_v1_1.messages_canceled.display = function(value)
  return "Messages Canceled: "..value
end

-- Dissect: Messages Canceled
bmv_bmvmarketdata_product34_intra_v1_1.messages_canceled.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.messages_canceled.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.messages_canceled.parse(range)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.messages_canceled.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.messages_canceled, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Messages Modified: Number of modified messages

bmv_bmvmarketdata_product34_intra_v1_1.messages_modified = {}

-- Size: Messages Modified
bmv_bmvmarketdata_product34_intra_v1_1.messages_modified.size = 4

-- Parse: Messages Modified
bmv_bmvmarketdata_product34_intra_v1_1.messages_modified.parse = TvbRange.int

-- Display: Messages Modified
bmv_bmvmarketdata_product34_intra_v1_1.messages_modified.display = function(value)
  return "Messages Modified: "..value
end

-- Dissect: Messages Modified
bmv_bmvmarketdata_product34_intra_v1_1.messages_modified.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.messages_modified.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.messages_modified.parse(range)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.messages_modified.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.messages_modified, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Origin: M-BMV I-BIVA

bmv_bmvmarketdata_product34_intra_v1_1.origin = {}

-- Size: Origin
bmv_bmvmarketdata_product34_intra_v1_1.origin.size = 1

-- Parse: Origin
bmv_bmvmarketdata_product34_intra_v1_1.origin.parse = TvbRange.string

-- Display: Origin
bmv_bmvmarketdata_product34_intra_v1_1.origin.labels = {
  ["M"] = "Origin: Bmv (M)",
  ["I"] = "Origin: Biva (I)",
  ["A"] = "Origin: Both (A)",
}

bmv_bmvmarketdata_product34_intra_v1_1.origin.display = function(value)
  return bmv_bmvmarketdata_product34_intra_v1_1.origin.labels[value] or "Origin: Unknown("..value..")"
end

-- Dissect: Origin
bmv_bmvmarketdata_product34_intra_v1_1.origin.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.origin.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.origin.parse(range, ENC_ISO_8859_1)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.origin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.origin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ratio: Message to trade conversion ratio

bmv_bmvmarketdata_product34_intra_v1_1.ratio = {}

-- Size: Ratio
bmv_bmvmarketdata_product34_intra_v1_1.ratio.size = 4

-- Parse: Ratio
bmv_bmvmarketdata_product34_intra_v1_1.ratio.parse = TvbRange.int

-- Display: Ratio
bmv_bmvmarketdata_product34_intra_v1_1.ratio.display = function(value)
  return "Ratio: "..value
end

-- Dissect: Ratio
bmv_bmvmarketdata_product34_intra_v1_1.ratio.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.ratio.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.ratio.parse(range)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sector: See Industry Classification on the Connections and Appendix document

bmv_bmvmarketdata_product34_intra_v1_1.sector = {}

-- Size: Sector
bmv_bmvmarketdata_product34_intra_v1_1.sector.size = 1

-- Parse: Sector
bmv_bmvmarketdata_product34_intra_v1_1.sector.parse = TvbRange.int

-- Display: Sector
bmv_bmvmarketdata_product34_intra_v1_1.sector.display = function(value)
  return "Sector: "..value
end

-- Dissect: Sector
bmv_bmvmarketdata_product34_intra_v1_1.sector.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.sector.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.sector.parse(range)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.sector.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.sector, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message attached to header

bmv_bmvmarketdata_product34_intra_v1_1.sequence_number = {}

-- Size: Sequence Number
bmv_bmvmarketdata_product34_intra_v1_1.sequence_number.size = 4

-- Parse: Sequence Number
bmv_bmvmarketdata_product34_intra_v1_1.sequence_number.parse = TvbRange.int

-- Display: Sequence Number
bmv_bmvmarketdata_product34_intra_v1_1.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
bmv_bmvmarketdata_product34_intra_v1_1.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.sequence_number.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.sequence_number.parse(range)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Current session identifier

bmv_bmvmarketdata_product34_intra_v1_1.session = {}

-- Size: Session
bmv_bmvmarketdata_product34_intra_v1_1.session.size = 1

-- Parse: Session
bmv_bmvmarketdata_product34_intra_v1_1.session.parse = TvbRange.int

-- Display: Session
bmv_bmvmarketdata_product34_intra_v1_1.session.display = function(value)
  return "Session: "..value
end

-- Dissect: Session
bmv_bmvmarketdata_product34_intra_v1_1.session.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.session.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.session.parse(range)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spread Basis Points: Spread expressed in basis points

bmv_bmvmarketdata_product34_intra_v1_1.spread_basis_points = {}

-- Size: Spread Basis Points
bmv_bmvmarketdata_product34_intra_v1_1.spread_basis_points.size = 4

-- Parse: Spread Basis Points
bmv_bmvmarketdata_product34_intra_v1_1.spread_basis_points.parse = TvbRange.int

-- Display: Spread Basis Points
bmv_bmvmarketdata_product34_intra_v1_1.spread_basis_points.display = function(value)
  return "Spread Basis Points: "..value
end

-- Translate: Spread Basis Points
bmv_bmvmarketdata_product34_intra_v1_1.spread_basis_points.translate = function(raw)
  return raw/10000
end

-- Dissect: Spread Basis Points
bmv_bmvmarketdata_product34_intra_v1_1.spread_basis_points.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.spread_basis_points.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product34_intra_v1_1.spread_basis_points.parse(range)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.spread_basis_points.translate(raw)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.spread_basis_points.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.spread_basis_points, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spread Mxn: Spread expressed in monetary units (MXN)

bmv_bmvmarketdata_product34_intra_v1_1.spread_mxn = {}

-- Size: Spread Mxn
bmv_bmvmarketdata_product34_intra_v1_1.spread_mxn.size = 4

-- Parse: Spread Mxn
bmv_bmvmarketdata_product34_intra_v1_1.spread_mxn.parse = TvbRange.int

-- Display: Spread Mxn
bmv_bmvmarketdata_product34_intra_v1_1.spread_mxn.display = function(value)
  return "Spread Mxn: "..value
end

-- Translate: Spread Mxn
bmv_bmvmarketdata_product34_intra_v1_1.spread_mxn.translate = function(raw)
  return raw/10000
end

-- Dissect: Spread Mxn
bmv_bmvmarketdata_product34_intra_v1_1.spread_mxn.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.spread_mxn.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product34_intra_v1_1.spread_mxn.parse(range)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.spread_mxn.translate(raw)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.spread_mxn.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.spread_mxn, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Messages: Number of messages after the header

bmv_bmvmarketdata_product34_intra_v1_1.total_messages = {}

-- Size: Total Messages
bmv_bmvmarketdata_product34_intra_v1_1.total_messages.size = 1

-- Parse: Total Messages
bmv_bmvmarketdata_product34_intra_v1_1.total_messages.parse = TvbRange.int

-- Display: Total Messages
bmv_bmvmarketdata_product34_intra_v1_1.total_messages.display = function(value)
  return "Total Messages: "..value
end

-- Dissect: Total Messages
bmv_bmvmarketdata_product34_intra_v1_1.total_messages.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.total_messages.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.total_messages.parse(range)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.total_messages.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.total_messages, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Traded Value: Traded value sum

bmv_bmvmarketdata_product34_intra_v1_1.traded_value = {}

-- Size: Traded Value
bmv_bmvmarketdata_product34_intra_v1_1.traded_value.size = 8

-- Parse: Traded Value
bmv_bmvmarketdata_product34_intra_v1_1.traded_value.parse = TvbRange.int64

-- Display: Traded Value
bmv_bmvmarketdata_product34_intra_v1_1.traded_value.display = function(value)
  return "Traded Value: "..value
end

-- Translate: Traded Value
bmv_bmvmarketdata_product34_intra_v1_1.traded_value.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Traded Value
bmv_bmvmarketdata_product34_intra_v1_1.traded_value.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.traded_value.size
  local range = buffer(offset, length)
  local raw = bmv_bmvmarketdata_product34_intra_v1_1.traded_value.parse(range)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.traded_value.translate(raw)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.traded_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.traded_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trades: Total number of trades

bmv_bmvmarketdata_product34_intra_v1_1.trades = {}

-- Size: Trades
bmv_bmvmarketdata_product34_intra_v1_1.trades.size = 4

-- Parse: Trades
bmv_bmvmarketdata_product34_intra_v1_1.trades.parse = TvbRange.int

-- Display: Trades
bmv_bmvmarketdata_product34_intra_v1_1.trades.display = function(value)
  return "Trades: "..value
end

-- Dissect: Trades
bmv_bmvmarketdata_product34_intra_v1_1.trades.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.trades.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.trades.parse(range)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.trades.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.trades, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume: Volume sum

bmv_bmvmarketdata_product34_intra_v1_1.volume = {}

-- Size: Volume
bmv_bmvmarketdata_product34_intra_v1_1.volume.size = 8

-- Parse: Volume
bmv_bmvmarketdata_product34_intra_v1_1.volume.parse = TvbRange.int64

-- Display: Volume
bmv_bmvmarketdata_product34_intra_v1_1.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
bmv_bmvmarketdata_product34_intra_v1_1.volume.dissect = function(buffer, offset, packet, parent)
  local length = bmv_bmvmarketdata_product34_intra_v1_1.volume.size
  local range = buffer(offset, length)
  local value = bmv_bmvmarketdata_product34_intra_v1_1.volume.parse(range)
  local display = bmv_bmvmarketdata_product34_intra_v1_1.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.volume, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Bmv BmvMarketData Product34 Intra 1.1
-----------------------------------------------------------------------

-- ***********************************************************************
-- Message Ratio Message: Message to trade ratio conversion.

bmv_bmvmarketdata_product34_intra_v1_1.message_ratio_message = {}

-- Size: Message Ratio Message
bmv_bmvmarketdata_product34_intra_v1_1.message_ratio_message.size =
  bmv_bmvmarketdata_product34_intra_v1_1.origin.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.messages.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.messages_bid.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.messages_ask.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.messages_modified.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.messages_canceled.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.trades.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.ratio.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.market.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.sector.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.instrument_number.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.indices.size

-- Display: Message Ratio Message
bmv_bmvmarketdata_product34_intra_v1_1.message_ratio_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Ratio Message
bmv_bmvmarketdata_product34_intra_v1_1.message_ratio_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Origin: ALFA
  index, origin = bmv_bmvmarketdata_product34_intra_v1_1.origin.dissect(buffer, index, packet, parent)

  -- Messages: Int32
  index, messages = bmv_bmvmarketdata_product34_intra_v1_1.messages.dissect(buffer, index, packet, parent)

  -- Messages Bid: Int32
  index, messages_bid = bmv_bmvmarketdata_product34_intra_v1_1.messages_bid.dissect(buffer, index, packet, parent)

  -- Messages Ask: Int32
  index, messages_ask = bmv_bmvmarketdata_product34_intra_v1_1.messages_ask.dissect(buffer, index, packet, parent)

  -- Messages Modified: Int32
  index, messages_modified = bmv_bmvmarketdata_product34_intra_v1_1.messages_modified.dissect(buffer, index, packet, parent)

  -- Messages Canceled: Int32
  index, messages_canceled = bmv_bmvmarketdata_product34_intra_v1_1.messages_canceled.dissect(buffer, index, packet, parent)

  -- Trades: Int32
  index, trades = bmv_bmvmarketdata_product34_intra_v1_1.trades.dissect(buffer, index, packet, parent)

  -- Ratio: Int32
  index, ratio = bmv_bmvmarketdata_product34_intra_v1_1.ratio.dissect(buffer, index, packet, parent)

  -- Market: ALFA
  index, market = bmv_bmvmarketdata_product34_intra_v1_1.market.dissect(buffer, index, packet, parent)

  -- Sector: Int8
  index, sector = bmv_bmvmarketdata_product34_intra_v1_1.sector.dissect(buffer, index, packet, parent)

  -- Instrument Number: Int32
  index, instrument_number = bmv_bmvmarketdata_product34_intra_v1_1.instrument_number.dissect(buffer, index, packet, parent)

  -- Indices: ALFA
  index, indices = bmv_bmvmarketdata_product34_intra_v1_1.indices.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Ratio Message
bmv_bmvmarketdata_product34_intra_v1_1.message_ratio_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.message_ratio_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product34_intra_v1_1.message_ratio_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product34_intra_v1_1.message_ratio_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product34_intra_v1_1.message_ratio_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Hour Tracker Message: Trading performance evolution per hour.

bmv_bmvmarketdata_product34_intra_v1_1.hour_tracker_message = {}

-- Size: Hour Tracker Message
bmv_bmvmarketdata_product34_intra_v1_1.hour_tracker_message.size =
  bmv_bmvmarketdata_product34_intra_v1_1.origin.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.trades.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.volume.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.traded_value.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.spread_mxn.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.spread_basis_points.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.average_volume.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.average_traded_value.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.market.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.sector.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.instrument_number.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.indices.size

-- Display: Hour Tracker Message
bmv_bmvmarketdata_product34_intra_v1_1.hour_tracker_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Hour Tracker Message
bmv_bmvmarketdata_product34_intra_v1_1.hour_tracker_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Origin: ALFA
  index, origin = bmv_bmvmarketdata_product34_intra_v1_1.origin.dissect(buffer, index, packet, parent)

  -- Trades: Int32
  index, trades = bmv_bmvmarketdata_product34_intra_v1_1.trades.dissect(buffer, index, packet, parent)

  -- Volume: Int64
  index, volume = bmv_bmvmarketdata_product34_intra_v1_1.volume.dissect(buffer, index, packet, parent)

  -- Traded Value: Precio(8)
  index, traded_value = bmv_bmvmarketdata_product34_intra_v1_1.traded_value.dissect(buffer, index, packet, parent)

  -- Spread Mxn: Precio(4)
  index, spread_mxn = bmv_bmvmarketdata_product34_intra_v1_1.spread_mxn.dissect(buffer, index, packet, parent)

  -- Spread Basis Points: Precio(4)
  index, spread_basis_points = bmv_bmvmarketdata_product34_intra_v1_1.spread_basis_points.dissect(buffer, index, packet, parent)

  -- Average Volume: Int64
  index, average_volume = bmv_bmvmarketdata_product34_intra_v1_1.average_volume.dissect(buffer, index, packet, parent)

  -- Average Traded Value: Precio(8)
  index, average_traded_value = bmv_bmvmarketdata_product34_intra_v1_1.average_traded_value.dissect(buffer, index, packet, parent)

  -- Market: ALFA
  index, market = bmv_bmvmarketdata_product34_intra_v1_1.market.dissect(buffer, index, packet, parent)

  -- Sector: Int8
  index, sector = bmv_bmvmarketdata_product34_intra_v1_1.sector.dissect(buffer, index, packet, parent)

  -- Instrument Number: Int32
  index, instrument_number = bmv_bmvmarketdata_product34_intra_v1_1.instrument_number.dissect(buffer, index, packet, parent)

  -- Indices: ALFA
  index, indices = bmv_bmvmarketdata_product34_intra_v1_1.indices.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Hour Tracker Message
bmv_bmvmarketdata_product34_intra_v1_1.hour_tracker_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.hour_tracker_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product34_intra_v1_1.hour_tracker_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product34_intra_v1_1.hour_tracker_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product34_intra_v1_1.hour_tracker_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Benchmark Trade Message: Trading statistics by trade.

bmv_bmvmarketdata_product34_intra_v1_1.benchmark_trade_message = {}

-- Size: Benchmark Trade Message
bmv_bmvmarketdata_product34_intra_v1_1.benchmark_trade_message.size =
  bmv_bmvmarketdata_product34_intra_v1_1.origin.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.average_volume.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.average_traded_value.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.market.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.sector.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.instrument_number.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.indices.size

-- Display: Benchmark Trade Message
bmv_bmvmarketdata_product34_intra_v1_1.benchmark_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Benchmark Trade Message
bmv_bmvmarketdata_product34_intra_v1_1.benchmark_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Origin: ALFA
  index, origin = bmv_bmvmarketdata_product34_intra_v1_1.origin.dissect(buffer, index, packet, parent)

  -- Average Volume: Int64
  index, average_volume = bmv_bmvmarketdata_product34_intra_v1_1.average_volume.dissect(buffer, index, packet, parent)

  -- Average Traded Value: Precio(8)
  index, average_traded_value = bmv_bmvmarketdata_product34_intra_v1_1.average_traded_value.dissect(buffer, index, packet, parent)

  -- Market: ALFA
  index, market = bmv_bmvmarketdata_product34_intra_v1_1.market.dissect(buffer, index, packet, parent)

  -- Sector: Int8
  index, sector = bmv_bmvmarketdata_product34_intra_v1_1.sector.dissect(buffer, index, packet, parent)

  -- Instrument Number: Int32
  index, instrument_number = bmv_bmvmarketdata_product34_intra_v1_1.instrument_number.dissect(buffer, index, packet, parent)

  -- Indices: ALFA
  index, indices = bmv_bmvmarketdata_product34_intra_v1_1.indices.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Benchmark Trade Message
bmv_bmvmarketdata_product34_intra_v1_1.benchmark_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.benchmark_trade_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product34_intra_v1_1.benchmark_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product34_intra_v1_1.benchmark_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product34_intra_v1_1.benchmark_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Big Picture Message: Market share summary of the stock exchanges.

bmv_bmvmarketdata_product34_intra_v1_1.big_picture_message = {}

-- Size: Big Picture Message
bmv_bmvmarketdata_product34_intra_v1_1.big_picture_message.size =
  bmv_bmvmarketdata_product34_intra_v1_1.origin.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.trades.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.volume.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.traded_value.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.market_share_amount.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.market_share_trades.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.market.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.sector.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.instrument_number.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.indices.size

-- Display: Big Picture Message
bmv_bmvmarketdata_product34_intra_v1_1.big_picture_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Big Picture Message
bmv_bmvmarketdata_product34_intra_v1_1.big_picture_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Origin: ALFA
  index, origin = bmv_bmvmarketdata_product34_intra_v1_1.origin.dissect(buffer, index, packet, parent)

  -- Trades: Int32
  index, trades = bmv_bmvmarketdata_product34_intra_v1_1.trades.dissect(buffer, index, packet, parent)

  -- Volume: Int64
  index, volume = bmv_bmvmarketdata_product34_intra_v1_1.volume.dissect(buffer, index, packet, parent)

  -- Traded Value: Precio(8)
  index, traded_value = bmv_bmvmarketdata_product34_intra_v1_1.traded_value.dissect(buffer, index, packet, parent)

  -- Market Share Amount: Precio(4)
  index, market_share_amount = bmv_bmvmarketdata_product34_intra_v1_1.market_share_amount.dissect(buffer, index, packet, parent)

  -- Market Share Trades: Precio(4)
  index, market_share_trades = bmv_bmvmarketdata_product34_intra_v1_1.market_share_trades.dissect(buffer, index, packet, parent)

  -- Market: ALFA
  index, market = bmv_bmvmarketdata_product34_intra_v1_1.market.dissect(buffer, index, packet, parent)

  -- Sector: Int8
  index, sector = bmv_bmvmarketdata_product34_intra_v1_1.sector.dissect(buffer, index, packet, parent)

  -- Instrument Number: Int32
  index, instrument_number = bmv_bmvmarketdata_product34_intra_v1_1.instrument_number.dissect(buffer, index, packet, parent)

  -- Indices: ALFA
  index, indices = bmv_bmvmarketdata_product34_intra_v1_1.indices.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Big Picture Message
bmv_bmvmarketdata_product34_intra_v1_1.big_picture_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.big_picture_message, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product34_intra_v1_1.big_picture_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product34_intra_v1_1.big_picture_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product34_intra_v1_1.big_picture_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

bmv_bmvmarketdata_product34_intra_v1_1.payload = {}

-- Dissect: Payload
bmv_bmvmarketdata_product34_intra_v1_1.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Big Picture Message
  if message_type == 0x27 then
    return bmv_bmvmarketdata_product34_intra_v1_1.big_picture_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Benchmark Trade Message
  if message_type == 0x3A then
    return bmv_bmvmarketdata_product34_intra_v1_1.benchmark_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Hour Tracker Message
  if message_type == 0x2F then
    return bmv_bmvmarketdata_product34_intra_v1_1.hour_tracker_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Message Ratio Message
  if message_type == 0x7D then
    return bmv_bmvmarketdata_product34_intra_v1_1.message_ratio_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Message length and message type

bmv_bmvmarketdata_product34_intra_v1_1.message_header = {}

-- Size: Message Header
bmv_bmvmarketdata_product34_intra_v1_1.message_header.size =
  bmv_bmvmarketdata_product34_intra_v1_1.message_length.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.message_type.size

-- Display: Message Header
bmv_bmvmarketdata_product34_intra_v1_1.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
bmv_bmvmarketdata_product34_intra_v1_1.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: Int16
  index, message_length = bmv_bmvmarketdata_product34_intra_v1_1.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: ALPHA
  index, message_type = bmv_bmvmarketdata_product34_intra_v1_1.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
bmv_bmvmarketdata_product34_intra_v1_1.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.message_header, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product34_intra_v1_1.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product34_intra_v1_1.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product34_intra_v1_1.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Block: BMV INTRA Multicast message block

bmv_bmvmarketdata_product34_intra_v1_1.message_block = {}

-- Display: Message Block
bmv_bmvmarketdata_product34_intra_v1_1.message_block.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Block
bmv_bmvmarketdata_product34_intra_v1_1.message_block.fields = function(buffer, offset, packet, parent, size_of_message_block, message_block_index)
  local index = offset

  -- Implicit Message Block Index
  if message_block_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.message_block_index, message_block_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = bmv_bmvmarketdata_product34_intra_v1_1.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 4 branches
  index = bmv_bmvmarketdata_product34_intra_v1_1.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message Block
bmv_bmvmarketdata_product34_intra_v1_1.message_block.dissect = function(buffer, offset, packet, parent, size_of_message_block, message_block_index)
  local index = offset + size_of_message_block

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.message_block, buffer(offset, 0))
    local decoded, failure = pcall(bmv_bmvmarketdata_product34_intra_v1_1.message_block.fields, bounded, offset, packet, parent, size_of_message_block, message_block_index)
    if not decoded then
      undecoded(failure, parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.experts.undecoded, "Message Block does not decode within its "..size_of_message_block.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_bmv_bmvmarketdata_product34_intra_v1_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message Block reads "..(failure - offset).." of its "..size_of_message_block.." bytes")
    end
    tree.set_len(parent, size_of_message_block)
    local display = bmv_bmvmarketdata_product34_intra_v1_1.message_block.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(bmv_bmvmarketdata_product34_intra_v1_1.message_block.fields, bounded, offset, packet, parent, size_of_message_block, message_block_index)
    if not decoded then
      undecoded(failure, parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.experts.undecoded, "Message Block does not decode within its "..size_of_message_block.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_bmv_bmvmarketdata_product34_intra_v1_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message Block reads "..(failure - offset).." of its "..size_of_message_block.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- INTRA Multicast Header: BMV INTRA Multicast Header

bmv_bmvmarketdata_product34_intra_v1_1.intra_multicast_header = {}

-- Size: INTRA Multicast Header
bmv_bmvmarketdata_product34_intra_v1_1.intra_multicast_header.size =
  bmv_bmvmarketdata_product34_intra_v1_1.length.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.total_messages.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.market_data_group.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.session.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.sequence_number.size + 
  bmv_bmvmarketdata_product34_intra_v1_1.datetime.size

-- Display: INTRA Multicast Header
bmv_bmvmarketdata_product34_intra_v1_1.intra_multicast_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: INTRA Multicast Header
bmv_bmvmarketdata_product34_intra_v1_1.intra_multicast_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: Int16
  index, length = bmv_bmvmarketdata_product34_intra_v1_1.length.dissect(buffer, index, packet, parent)

  -- Total Messages: Int8
  index, total_messages = bmv_bmvmarketdata_product34_intra_v1_1.total_messages.dissect(buffer, index, packet, parent)

  -- Market Data Group: Int8
  index, market_data_group = bmv_bmvmarketdata_product34_intra_v1_1.market_data_group.dissect(buffer, index, packet, parent)

  -- Session: Int8
  index, session = bmv_bmvmarketdata_product34_intra_v1_1.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: Int32
  index, sequence_number = bmv_bmvmarketdata_product34_intra_v1_1.sequence_number.dissect(buffer, index, packet, parent)

  -- Datetime: Timestamp(3)
  index, datetime = bmv_bmvmarketdata_product34_intra_v1_1.datetime.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: INTRA Multicast Header
bmv_bmvmarketdata_product34_intra_v1_1.intra_multicast_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1.fields.intra_multicast_header, buffer(offset, 0))
    local index = bmv_bmvmarketdata_product34_intra_v1_1.intra_multicast_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bmv_bmvmarketdata_product34_intra_v1_1.intra_multicast_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bmv_bmvmarketdata_product34_intra_v1_1.intra_multicast_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Bmv INTRA Multicast Udp Packet

bmv_bmvmarketdata_product34_intra_v1_1.packet = {}

-- Verify required size of Udp packet
bmv_bmvmarketdata_product34_intra_v1_1.packet.requiredsize = function(buffer)
  return buffer:len() >= bmv_bmvmarketdata_product34_intra_v1_1.intra_multicast_header.size
end

-- Dissect Packet
bmv_bmvmarketdata_product34_intra_v1_1.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- INTRA Multicast Header: Struct of 6 fields
  index, intra_multicast_header = bmv_bmvmarketdata_product34_intra_v1_1.intra_multicast_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message Block
  local end_of_payload = buffer:len()

  -- Message Block: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload and message_index < total_messages do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_bmv_bmvmarketdata_product34_intra_v1_1.experts.undecoded, "Message Length runs past the end of the payload")
      break
    end

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):int()

    -- Runtime Size Of: Message Block
    local size_of_message_block = message_length + 2

    -- Stop where the size cannot hold what it is read from
    if size_of_message_block < 3 then
      parent:add_proto_expert_info(omi_bmv_bmvmarketdata_product34_intra_v1_1.experts.message_length_too_small, "Message Block of "..size_of_message_block.." bytes ends inside its Message Header")
      break
    end

    -- Message Block: Struct of 2 fields
    index, message_block = bmv_bmvmarketdata_product34_intra_v1_1.message_block.dissect(buffer, index, packet, parent, size_of_message_block, message_block_index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Bytes the count leaves are no entry it states
  if message_index >= total_messages and index < end_of_payload then
    parent:add_proto_expert_info(omi_bmv_bmvmarketdata_product34_intra_v1_1.experts.uncounted, "Bytes remain past the "..total_messages.." Message Block the count states")
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_bmv_bmvmarketdata_product34_intra_v1_1.init()
end

-- Dissector for Bmv BmvMarketData Product34 Intra 1.1
function omi_bmv_bmvmarketdata_product34_intra_v1_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_bmv_bmvmarketdata_product34_intra_v1_1.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_bmv_bmvmarketdata_product34_intra_v1_1, buffer(), omi_bmv_bmvmarketdata_product34_intra_v1_1.description, "("..buffer:len().." Bytes)")
  return bmv_bmvmarketdata_product34_intra_v1_1.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
bmv_bmvmarketdata_product34_intra_v1_1.packet.fingerprint = function(buffer)
  if buffer:len() < 20 then
    return false
  end

  local message_type = buffer(19, 1):uint()

  -- Big Picture Message
  if message_type == 0x27 then
    return true
  end

  -- Benchmark Trade Message
  if message_type == 0x3A then
    return true
  end

  -- Hour Tracker Message
  if message_type == 0x2F then
    return true
  end

  -- Message Ratio Message
  if message_type == 0x7D then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Bmv BmvMarketData Product34 Intra 1.1 (Udp)
local function omi_bmv_bmvmarketdata_product34_intra_v1_1_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not bmv_bmvmarketdata_product34_intra_v1_1.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not bmv_bmvmarketdata_product34_intra_v1_1.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_bmv_bmvmarketdata_product34_intra_v1_1
  omi_bmv_bmvmarketdata_product34_intra_v1_1.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Bmv BmvMarketData Product34 Intra 1.1
omi_bmv_bmvmarketdata_product34_intra_v1_1:register_heuristic("udp", omi_bmv_bmvmarketdata_product34_intra_v1_1_udp_heuristic)

-- Register Bmv BmvMarketData Product34 Intra 1.1 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_bmv_bmvmarketdata_product34_intra_v1_1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Bolsa Mexicana de Valores
--   Version: 1.1
--   Specification: Market Data Multicast_P34_1_ENG.pdf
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
