-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Pse PseEquities News Itch 2.3 Protocol
local omi_pse_pseequities_news_itch_v2_3 = Proto("Omi.Pse.PseEquities.News.Itch.v2.3", "Pse PseEquities News Itch 2.3")

-- Protocol table
local pse_pseequities_news_itch_v2_3 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Pse PseEquities News Itch 2.3 Fields
omi_pse_pseequities_news_itch_v2_3.fields.currency = ProtoField.new("Currency", "pse.pseequities.news.itch.v2.3.currency", ftypes.STRING, nil, nil, nil, "Trading currency.")
omi_pse_pseequities_news_itch_v2_3.fields.delisting_date = ProtoField.new("Delisting Date", "pse.pseequities.news.itch.v2.3.delistingdate", ftypes.UINT32, nil, nil, nil, "YYYYMMDD.")
omi_pse_pseequities_news_itch_v2_3.fields.delisting_time = ProtoField.new("Delisting Time", "pse.pseequities.news.itch.v2.3.delistingtime", ftypes.UINT32, nil, nil, nil, "HHMMSS.")
omi_pse_pseequities_news_itch_v2_3.fields.event_code = ProtoField.new("Event Code", "pse.pseequities.news.itch.v2.3.eventcode", ftypes.STRING, nil, nil, nil, "Event Code.")
omi_pse_pseequities_news_itch_v2_3.fields.firm_id = ProtoField.new("Firm Id", "pse.pseequities.news.itch.v2.3.firmid", ftypes.STRING, nil, nil, nil, "Reference Firm.")
omi_pse_pseequities_news_itch_v2_3.fields.group = ProtoField.new("Group", "pse.pseequities.news.itch.v2.3.group", ftypes.STRING, nil, nil, nil, "Id for symbol grouping (Board level only).")
omi_pse_pseequities_news_itch_v2_3.fields.instrument_type = ProtoField.new("Instrument Type", "pse.pseequities.news.itch.v2.3.instrumenttype", ftypes.STRING, nil, nil, nil, "Instrument Type.")
omi_pse_pseequities_news_itch_v2_3.fields.isin = ProtoField.new("Isin", "pse.pseequities.news.itch.v2.3.isin", ftypes.STRING, nil, nil, nil, "ISIN code.")
omi_pse_pseequities_news_itch_v2_3.fields.lot_size = ProtoField.new("Lot Size", "pse.pseequities.news.itch.v2.3.lotsize", ftypes.UINT64, nil, nil, nil, "Lot size for the orderbook.")
omi_pse_pseequities_news_itch_v2_3.fields.message_count = ProtoField.new("Message Count", "pse.pseequities.news.itch.v2.3.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_pse_pseequities_news_itch_v2_3.fields.message_length = ProtoField.new("Message Length", "pse.pseequities.news.itch.v2.3.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_pse_pseequities_news_itch_v2_3.fields.message_type = ProtoField.new("Message Type", "pse.pseequities.news.itch.v2.3.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_pse_pseequities_news_itch_v2_3.fields.news_id = ProtoField.new("News Id", "pse.pseequities.news.itch.v2.3.newsid", ftypes.UINT32, nil, nil, nil, "Unique news item identifier.")
omi_pse_pseequities_news_itch_v2_3.fields.news_text = ProtoField.new("News Text", "pse.pseequities.news.itch.v2.3.newstext", ftypes.STRING, nil, nil, nil, "News data.")
omi_pse_pseequities_news_itch_v2_3.fields.orderbook = ProtoField.new("Orderbook", "pse.pseequities.news.itch.v2.3.orderbook", ftypes.UINT32, nil, nil, nil, "Used to identify if the event applies to a single orderbook within the Group.")
omi_pse_pseequities_news_itch_v2_3.fields.price_decimals = ProtoField.new("Price Decimals", "pse.pseequities.news.itch.v2.3.pricedecimals", ftypes.UINT32, nil, nil, nil, "Decimals for price fields across all messages for this orderbook.")
omi_pse_pseequities_news_itch_v2_3.fields.price_tick_size_table_id = ProtoField.new("Price Tick Size Table Id", "pse.pseequities.news.itch.v2.3.priceticksizetableid", ftypes.UINT32, nil, nil, nil, "Price Tick Size Table Id.")
omi_pse_pseequities_news_itch_v2_3.fields.price_type = ProtoField.new("Price Type", "pse.pseequities.news.itch.v2.3.pricetype", ftypes.STRING, nil, nil, nil, "Indicates 'per unit' price type or price as percentage.")
omi_pse_pseequities_news_itch_v2_3.fields.product_code = ProtoField.new("Product Code", "pse.pseequities.news.itch.v2.3.productcode", ftypes.STRING, nil, nil, nil, "The product code for the orderbook.")
omi_pse_pseequities_news_itch_v2_3.fields.quantity_tick_size_table_id = ProtoField.new("Quantity Tick Size Table Id", "pse.pseequities.news.itch.v2.3.quantityticksizetableid", ftypes.UINT32, nil, nil, nil, "Quantity Tick Size Table.")
omi_pse_pseequities_news_itch_v2_3.fields.reference = ProtoField.new("Reference", "pse.pseequities.news.itch.v2.3.reference", ftypes.STRING, nil, nil, nil, "Reference for news item associated object (e.g. a URL, file pathname).")
omi_pse_pseequities_news_itch_v2_3.fields.sec_code = ProtoField.new("Sec Code", "pse.pseequities.news.itch.v2.3.seccode", ftypes.STRING, nil, nil, nil, "Security code.")
omi_pse_pseequities_news_itch_v2_3.fields.second = ProtoField.new("Second", "pse.pseequities.news.itch.v2.3.second", ftypes.UINT32, nil, nil, nil, "Number of seconds since midnight.")
omi_pse_pseequities_news_itch_v2_3.fields.sequence_number = ProtoField.new("Sequence Number", "pse.pseequities.news.itch.v2.3.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_pse_pseequities_news_itch_v2_3.fields.session = ProtoField.new("Session", "pse.pseequities.news.itch.v2.3.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_pse_pseequities_news_itch_v2_3.fields.shares = ProtoField.new("Shares", "pse.pseequities.news.itch.v2.3.shares", ftypes.UINT64, nil, nil, nil, "The number of shares outstanding.")
omi_pse_pseequities_news_itch_v2_3.fields.timestamp = ProtoField.new("Timestamp", "pse.pseequities.news.itch.v2.3.timestamp", ftypes.UINT32, nil, nil, nil, "Nanoseconds since last Time Stamp seconds message.")
omi_pse_pseequities_news_itch_v2_3.fields.title = ProtoField.new("Title", "pse.pseequities.news.itch.v2.3.title", ftypes.STRING, nil, nil, nil, "News Title.")

-- Pse PseEquities News Itch 2.3 Framing
omi_pse_pseequities_news_itch_v2_3.fields.message = ProtoField.new("Message", "pse.pseequities.news.itch.v2.3.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_pse_pseequities_news_itch_v2_3.fields.message_header = ProtoField.new("Message Header", "pse.pseequities.news.itch.v2.3.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_pse_pseequities_news_itch_v2_3.fields.packet = ProtoField.new("Packet", "pse.pseequities.news.itch.v2.3.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_pse_pseequities_news_itch_v2_3.fields.packet_header = ProtoField.new("Packet Header", "pse.pseequities.news.itch.v2.3.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- Pse PseEquities News 2.3 Session Messages
omi_pse_pseequities_news_itch_v2_3.fields.end_of_session = ProtoField.new("End Of Session", "pse.pseequities.news.itch.v2.3.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_pse_pseequities_news_itch_v2_3.fields.heartbeat = ProtoField.new("Heartbeat", "pse.pseequities.news.itch.v2.3.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- Pse PseEquities News 2.3 Application Messages
omi_pse_pseequities_news_itch_v2_3.fields.news_item_message = ProtoField.new("News Item Message", "pse.pseequities.news.itch.v2.3.newsitemmessage", ftypes.STRING, nil, nil, nil, "News Item message.")
omi_pse_pseequities_news_itch_v2_3.fields.orderbook_directory_message = ProtoField.new("Orderbook Directory Message", "pse.pseequities.news.itch.v2.3.orderbookdirectorymessage", ftypes.STRING, nil, nil, nil, "Orderbook Directory Message.")
omi_pse_pseequities_news_itch_v2_3.fields.system_event_message = ProtoField.new("System Event Message", "pse.pseequities.news.itch.v2.3.systemeventmessage", ftypes.STRING, nil, nil, nil, "System Event Message.")
omi_pse_pseequities_news_itch_v2_3.fields.time_stamp_seconds_message = ProtoField.new("Time Stamp Seconds Message", "pse.pseequities.news.itch.v2.3.timestampsecondsmessage", ftypes.STRING, nil, nil, nil, "Time Stamp - Seconds Message.")

-- Pse PseEquities News Itch 2.3 Generated Fields
omi_pse_pseequities_news_itch_v2_3.fields.message_index = ProtoField.new("Message Index", "pse.pseequities.news.itch.v2.3.messageindex", ftypes.UINT16)
omi_pse_pseequities_news_itch_v2_3.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "pse.pseequities.news.itch.v2.3.messagesequencenumber", ftypes.UINT64)
omi_pse_pseequities_news_itch_v2_3.fields.event_time = ProtoField.new("Event Time", "pse.pseequities.news.itch.v2.3.eventtime", ftypes.UINT64)

-----------------------------------------------------------------------
-- Pse PseEquities News Itch 2.3 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
pse_pseequities_news_itch_v2_3.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Pse PseEquities News Itch 2.3 Element Dissection Options
show.records = true
show.structs = true
show.headers = true
show.application_messages = true
show.indexes = true
show.sequences = true

-- Register Pse PseEquities News Itch 2.3 Show Options
omi_pse_pseequities_news_itch_v2_3.prefs.resolve_records = Pref.bool("Orderbook Directory Message", show.records, "Cache records and resolve cross-packet lookups")
omi_pse_pseequities_news_itch_v2_3.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_pse_pseequities_news_itch_v2_3.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_pse_pseequities_news_itch_v2_3.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_pse_pseequities_news_itch_v2_3.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_pse_pseequities_news_itch_v2_3.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_pse_pseequities_news_itch_v2_3.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_pse_pseequities_news_itch_v2_3.prefs_changed()

  -- Check if preferences have changed
  if show.records ~= omi_pse_pseequities_news_itch_v2_3.prefs.resolve_records then
    show.records = omi_pse_pseequities_news_itch_v2_3.prefs.resolve_records
  end
  if show.application_messages ~= omi_pse_pseequities_news_itch_v2_3.prefs.show_application_messages then
    show.application_messages = omi_pse_pseequities_news_itch_v2_3.prefs.show_application_messages
  end
  if show.headers ~= omi_pse_pseequities_news_itch_v2_3.prefs.show_headers then
    show.headers = omi_pse_pseequities_news_itch_v2_3.prefs.show_headers
  end
  if show.structs ~= omi_pse_pseequities_news_itch_v2_3.prefs.show_structs then
    show.structs = omi_pse_pseequities_news_itch_v2_3.prefs.show_structs
  end
  if show.indexes ~= omi_pse_pseequities_news_itch_v2_3.prefs.show_indexes then
    show.indexes = omi_pse_pseequities_news_itch_v2_3.prefs.show_indexes
  end
  if show.sequences ~= omi_pse_pseequities_news_itch_v2_3.prefs.show_sequences then
    show.sequences = omi_pse_pseequities_news_itch_v2_3.prefs.show_sequences
  end
  if pse_pseequities_news_itch_v2_3.timestamp_format ~= omi_pse_pseequities_news_itch_v2_3.prefs.timestamp_format then
    pse_pseequities_news_itch_v2_3.timestamp_format = omi_pse_pseequities_news_itch_v2_3.prefs.timestamp_format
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
-- Protocol Conversation State
-----------------------------------------------------------------------

-- State, keyed by src/dst tuple
pse_pseequities_news_itch_v2_3.conversation = {}
pse_pseequities_news_itch_v2_3.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
pse_pseequities_news_itch_v2_3.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
pse_pseequities_news_itch_v2_3.conversation.data = function(packet)
  local key = pse_pseequities_news_itch_v2_3.conversation.key(packet)
  local data = pse_pseequities_news_itch_v2_3.conversation.flows[key]
  if data == nil then
    data = { second = { last = nil, frames = {} }, orderbook_directory_message = {} }
    pse_pseequities_news_itch_v2_3.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
pse_pseequities_news_itch_v2_3.conversation.current = nil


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


-----------------------------------------------------------------------
-- Pse PseEquities News Itch 2.3 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Currency: Trading currency.

pse_pseequities_news_itch_v2_3.currency = {}

-- Size: Currency
pse_pseequities_news_itch_v2_3.currency.size = 3

-- Display: Currency
pse_pseequities_news_itch_v2_3.currency.display = function(value)
  return "Currency: "..value
end

-- Dissect: Currency
pse_pseequities_news_itch_v2_3.currency.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = pse_pseequities_news_itch_v2_3.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Delisting Date: YYYYMMDD.

pse_pseequities_news_itch_v2_3.delisting_date = {}

-- Size: Delisting Date
pse_pseequities_news_itch_v2_3.delisting_date.size = 4

-- Parse: Delisting Date
pse_pseequities_news_itch_v2_3.delisting_date.parse = TvbRange.uint

-- Display: Delisting Date
pse_pseequities_news_itch_v2_3.delisting_date.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Delisting Date: No Delisting Date"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Delisting Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Delisting Date
pse_pseequities_news_itch_v2_3.delisting_date.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.delisting_date.size
  local range = buffer(offset, length)
  local value = pse_pseequities_news_itch_v2_3.delisting_date.parse(range)
  local display = pse_pseequities_news_itch_v2_3.delisting_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.delisting_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Delisting Time: HHMMSS.

pse_pseequities_news_itch_v2_3.delisting_time = {}

-- Size: Delisting Time
pse_pseequities_news_itch_v2_3.delisting_time.size = 4

-- Parse: Delisting Time
pse_pseequities_news_itch_v2_3.delisting_time.parse = TvbRange.uint

-- Display: Delisting Time
pse_pseequities_news_itch_v2_3.delisting_time.display = function(value)
  local hour = math.floor(value / 10000)
  local minute = math.floor(value / 100) % 100
  local second = value % 100

  return string.format("Delisting Time: %02d:%02d:%02d", hour, minute, second)
end

-- Dissect: Delisting Time
pse_pseequities_news_itch_v2_3.delisting_time.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.delisting_time.size
  local range = buffer(offset, length)
  local value = pse_pseequities_news_itch_v2_3.delisting_time.parse(range)
  local display = pse_pseequities_news_itch_v2_3.delisting_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.delisting_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: Event Code.

pse_pseequities_news_itch_v2_3.event_code = {}

-- Size: Event Code
pse_pseequities_news_itch_v2_3.event_code.size = 1

-- Parse: Event Code
pse_pseequities_news_itch_v2_3.event_code.parse = TvbRange.string

-- Display: Event Code
pse_pseequities_news_itch_v2_3.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["R"] = "Event Code: Pre Open No Cancellation Period (R)",
  ["Q"] = "Event Code: Start Of Market Hours (Q)",
  ["A"] = "Event Code: Scheduled Break Begins (A)",
  ["B"] = "Event Code: Scheduled Break Ends (B)",
  ["L"] = "Event Code: Pre Close Commences (L)",
  ["J"] = "Event Code: Pre Close No Cancellation Period (J)",
  ["P"] = "Event Code: Trading At Last (P)",
  ["M"] = "Event Code: End Of Market Hours (M)",
  ["E"] = "Event Code: End Of Trading (E)",
  ["C"] = "Event Code: End Of System Messages (C)",
}

pse_pseequities_news_itch_v2_3.event_code.display = function(value)
  return pse_pseequities_news_itch_v2_3.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
pse_pseequities_news_itch_v2_3.event_code.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.event_code.size
  local range = buffer(offset, length)
  local value = pse_pseequities_news_itch_v2_3.event_code.parse(range)
  local display = pse_pseequities_news_itch_v2_3.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Firm Id: Reference Firm.

pse_pseequities_news_itch_v2_3.firm_id = {}

-- Size: Firm Id
pse_pseequities_news_itch_v2_3.firm_id.size = 30

-- Display: Firm Id
pse_pseequities_news_itch_v2_3.firm_id.display = function(value)
  return "Firm Id: "..value
end

-- Dissect: Firm Id
pse_pseequities_news_itch_v2_3.firm_id.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.firm_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = pse_pseequities_news_itch_v2_3.firm_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.firm_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Group: Id for symbol grouping (Board level only).

pse_pseequities_news_itch_v2_3.group = {}

-- Size: Group
pse_pseequities_news_itch_v2_3.group.size = 8

-- Display: Group
pse_pseequities_news_itch_v2_3.group.labels = {
  ["N"] = "Group: Normal (N)",
  ["O"] = "Group: Oddlot (O)",
  ["I"] = "Group: Index (I)",
}

pse_pseequities_news_itch_v2_3.group.display = function(value)
  return pse_pseequities_news_itch_v2_3.group.labels[value] or "Group: Unknown("..value..")"
end

-- Dissect: Group
pse_pseequities_news_itch_v2_3.group.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.group.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = pse_pseequities_news_itch_v2_3.group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Type: Instrument Type.

pse_pseequities_news_itch_v2_3.instrument_type = {}

-- Size: Instrument Type
pse_pseequities_news_itch_v2_3.instrument_type.size = 1

-- Parse: Instrument Type
pse_pseequities_news_itch_v2_3.instrument_type.parse = TvbRange.string

-- Display: Instrument Type
pse_pseequities_news_itch_v2_3.instrument_type.labels = {
  ["C"] = "Instrument Type: Common Stock (C)",
  ["P"] = "Instrument Type: Preferred Stock (P)",
  ["W"] = "Instrument Type: Warrant (W)",
  ["E"] = "Instrument Type: Etf (E)",
  ["D"] = "Instrument Type: Pdr (D)",
  ["I"] = "Instrument Type: Index (I)",
}

pse_pseequities_news_itch_v2_3.instrument_type.display = function(value)
  return pse_pseequities_news_itch_v2_3.instrument_type.labels[value] or "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
pse_pseequities_news_itch_v2_3.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.instrument_type.size
  local range = buffer(offset, length)
  local value = pse_pseequities_news_itch_v2_3.instrument_type.parse(range)
  local display = pse_pseequities_news_itch_v2_3.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.instrument_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Isin: ISIN code.

pse_pseequities_news_itch_v2_3.isin = {}

-- Size: Isin
pse_pseequities_news_itch_v2_3.isin.size = 12

-- Display: Isin
pse_pseequities_news_itch_v2_3.isin.display = function(value)
  return "Isin: "..value
end

-- Dissect: Isin
pse_pseequities_news_itch_v2_3.isin.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = pse_pseequities_news_itch_v2_3.isin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.isin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Size: Lot size for the orderbook.

pse_pseequities_news_itch_v2_3.lot_size = {}

-- Size: Lot Size
pse_pseequities_news_itch_v2_3.lot_size.size = 8

-- Parse: Lot Size
pse_pseequities_news_itch_v2_3.lot_size.parse = TvbRange.uint64

-- Display: Lot Size
pse_pseequities_news_itch_v2_3.lot_size.display = function(value)
  return "Lot Size: "..value
end

-- Dissect: Lot Size
pse_pseequities_news_itch_v2_3.lot_size.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.lot_size.size
  local range = buffer(offset, length)
  local value = pse_pseequities_news_itch_v2_3.lot_size.parse(range)
  local display = pse_pseequities_news_itch_v2_3.lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

pse_pseequities_news_itch_v2_3.message_count = {}

-- Size: Message Count
pse_pseequities_news_itch_v2_3.message_count.size = 2

-- Parse: Message Count
pse_pseequities_news_itch_v2_3.message_count.parse = TvbRange.uint

-- Display: Message Count
pse_pseequities_news_itch_v2_3.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
pse_pseequities_news_itch_v2_3.message_count.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.message_count.size
  local range = buffer(offset, length)
  local value = pse_pseequities_news_itch_v2_3.message_count.parse(range)
  local display = pse_pseequities_news_itch_v2_3.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

pse_pseequities_news_itch_v2_3.message_length = {}

-- Size: Message Length
pse_pseequities_news_itch_v2_3.message_length.size = 2

-- Parse: Message Length
pse_pseequities_news_itch_v2_3.message_length.parse = TvbRange.uint

-- Display: Message Length
pse_pseequities_news_itch_v2_3.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
pse_pseequities_news_itch_v2_3.message_length.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.message_length.size
  local range = buffer(offset, length)
  local value = pse_pseequities_news_itch_v2_3.message_length.parse(range)
  local display = pse_pseequities_news_itch_v2_3.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

pse_pseequities_news_itch_v2_3.message_type = {}

-- Size: Message Type
pse_pseequities_news_itch_v2_3.message_type.size = 1

-- Parse: Message Type
pse_pseequities_news_itch_v2_3.message_type.parse = TvbRange.string

-- Display: Message Type
pse_pseequities_news_itch_v2_3.message_type.labels = {
  ["T"] = "Message Type: Time Stamp Seconds Message (T)",
  ["S"] = "Message Type: System Event Message (S)",
  ["R"] = "Message Type: Orderbook Directory Message (R)",
  ["N"] = "Message Type: News Item Message (N)",
}

pse_pseequities_news_itch_v2_3.message_type.display = function(value)
  return pse_pseequities_news_itch_v2_3.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
pse_pseequities_news_itch_v2_3.message_type.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.message_type.size
  local range = buffer(offset, length)
  local value = pse_pseequities_news_itch_v2_3.message_type.parse(range)
  local display = pse_pseequities_news_itch_v2_3.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- News Id: Unique news item identifier.

pse_pseequities_news_itch_v2_3.news_id = {}

-- Size: News Id
pse_pseequities_news_itch_v2_3.news_id.size = 4

-- Parse: News Id
pse_pseequities_news_itch_v2_3.news_id.parse = TvbRange.uint

-- Display: News Id
pse_pseequities_news_itch_v2_3.news_id.display = function(value)
  return "News Id: "..value
end

-- Dissect: News Id
pse_pseequities_news_itch_v2_3.news_id.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.news_id.size
  local range = buffer(offset, length)
  local value = pse_pseequities_news_itch_v2_3.news_id.parse(range)
  local display = pse_pseequities_news_itch_v2_3.news_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.news_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- News Text: News data.

pse_pseequities_news_itch_v2_3.news_text = {}

-- Size: News Text
pse_pseequities_news_itch_v2_3.news_text.size = function(buffer, offset)
  local maximum = 512
  local terminator = 0
  local length = 0
  while length < maximum and buffer(offset + length, 1):uint() ~= terminator do
    length = length + 1
  end
  -- consume the terminator byte itself when present
  if length < maximum and buffer:len() > offset + length and buffer(offset + length, 1):uint() == terminator then
    length = length + 1
  end

  return length
end

-- Display: News Text
pse_pseequities_news_itch_v2_3.news_text.display = function(value)
  -- Check if field has value
  if value == "" then
    return "News Text: No Value"
  end

  return "News Text: "..value
end

-- Dissect: News Text
pse_pseequities_news_itch_v2_3.news_text.dissect = function(buffer, offset, packet, parent)
  local maximum = 512
  local terminator = 0
  local length = 0
  while length < maximum and buffer(offset + length, 1):uint() ~= terminator do
    length = length + 1
  end
  -- consume the terminator byte itself when present
  if length < maximum and buffer:len() > offset + length and buffer(offset + length, 1):uint() == terminator then
    length = length + 1
  end

  local range = buffer(offset, length)
  local value = range:string()
  local display = pse_pseequities_news_itch_v2_3.news_text.display(value, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.news_text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orderbook: Used to identify if the event applies to a single orderbook within the Group.

pse_pseequities_news_itch_v2_3.orderbook = {}

-- Size: Orderbook
pse_pseequities_news_itch_v2_3.orderbook.size = 4

-- Parse: Orderbook
pse_pseequities_news_itch_v2_3.orderbook.parse = TvbRange.uint

-- Lookup: Orderbook
pse_pseequities_news_itch_v2_3.orderbook.lookup = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.orderbook.size
  local range = buffer(offset, length)
  local value = pse_pseequities_news_itch_v2_3.orderbook.parse(range)
  local display = pse_pseequities_news_itch_v2_3.orderbook.display(value, buffer, offset, packet, parent)

  if not show.records then
    pse_pseequities_news_itch_v2_3.orderbook_directory_message.current = nil
    tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.orderbook, range, value, display)

    return offset + length, value
  end

  -- Lookup Orderbook Directory Message record
  local record = pse_pseequities_news_itch_v2_3.conversation.current.orderbook_directory_message[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  pse_pseequities_news_itch_v2_3.orderbook_directory_message.current = record
  if record ~= nil and record.sec_code ~= nil then
    display = "Orderbook: " .. tostring(record.sec_code) .. " (" .. tostring(value) .. ")"
  end

  local field_tree = tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.orderbook, range, value, display)

  if record ~= nil then
    if record.sec_code ~= nil then
      local entry_sec_code = tree.add(field_tree, omi_pse_pseequities_news_itch_v2_3.fields.sec_code, record.sec_code)
      tree.set_generated(entry_sec_code)
    end
    if record.price_decimals ~= nil then
      local entry_price_decimals = tree.add(field_tree, omi_pse_pseequities_news_itch_v2_3.fields.price_decimals, record.price_decimals)
      tree.set_generated(entry_price_decimals)
    end
  end

  return offset + length, value, record
end

-- Display: Orderbook
pse_pseequities_news_itch_v2_3.orderbook.display = function(value)
  return "Orderbook: "..value
end

-- Dissect: Orderbook
pse_pseequities_news_itch_v2_3.orderbook.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.orderbook.size
  local range = buffer(offset, length)
  local value = pse_pseequities_news_itch_v2_3.orderbook.parse(range)
  local display = pse_pseequities_news_itch_v2_3.orderbook.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.orderbook, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Decimals: Decimals for price fields across all messages for this orderbook.

pse_pseequities_news_itch_v2_3.price_decimals = {}

-- Size: Price Decimals
pse_pseequities_news_itch_v2_3.price_decimals.size = 4

-- Parse: Price Decimals
pse_pseequities_news_itch_v2_3.price_decimals.parse = TvbRange.uint

-- Display: Price Decimals
pse_pseequities_news_itch_v2_3.price_decimals.display = function(value)
  return "Price Decimals: "..value
end

-- Dissect: Price Decimals
pse_pseequities_news_itch_v2_3.price_decimals.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.price_decimals.size
  local range = buffer(offset, length)
  local value = pse_pseequities_news_itch_v2_3.price_decimals.parse(range)
  local display = pse_pseequities_news_itch_v2_3.price_decimals.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.price_decimals, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Tick Size Table Id: Price Tick Size Table Id.

pse_pseequities_news_itch_v2_3.price_tick_size_table_id = {}

-- Size: Price Tick Size Table Id
pse_pseequities_news_itch_v2_3.price_tick_size_table_id.size = 4

-- Parse: Price Tick Size Table Id
pse_pseequities_news_itch_v2_3.price_tick_size_table_id.parse = TvbRange.uint

-- Display: Price Tick Size Table Id
pse_pseequities_news_itch_v2_3.price_tick_size_table_id.display = function(value)
  return "Price Tick Size Table Id: "..value
end

-- Dissect: Price Tick Size Table Id
pse_pseequities_news_itch_v2_3.price_tick_size_table_id.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.price_tick_size_table_id.size
  local range = buffer(offset, length)
  local value = pse_pseequities_news_itch_v2_3.price_tick_size_table_id.parse(range)
  local display = pse_pseequities_news_itch_v2_3.price_tick_size_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.price_tick_size_table_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Type: Indicates 'per unit' price type or price as percentage.

pse_pseequities_news_itch_v2_3.price_type = {}

-- Size: Price Type
pse_pseequities_news_itch_v2_3.price_type.size = 1

-- Parse: Price Type
pse_pseequities_news_itch_v2_3.price_type.parse = TvbRange.string

-- Display: Price Type
pse_pseequities_news_itch_v2_3.price_type.labels = {
  ["U"] = "Price Type: Per Unit (U)",
  ["P"] = "Price Type: Percentage (P)",
}

pse_pseequities_news_itch_v2_3.price_type.display = function(value)
  return pse_pseequities_news_itch_v2_3.price_type.labels[value] or "Price Type: Unknown("..value..")"
end

-- Dissect: Price Type
pse_pseequities_news_itch_v2_3.price_type.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.price_type.size
  local range = buffer(offset, length)
  local value = pse_pseequities_news_itch_v2_3.price_type.parse(range)
  local display = pse_pseequities_news_itch_v2_3.price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.price_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Code: The product code for the orderbook.

pse_pseequities_news_itch_v2_3.product_code = {}

-- Size: Product Code
pse_pseequities_news_itch_v2_3.product_code.size = 8

-- Display: Product Code
pse_pseequities_news_itch_v2_3.product_code.display = function(value)
  return "Product Code: "..value
end

-- Dissect: Product Code
pse_pseequities_news_itch_v2_3.product_code.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.product_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = pse_pseequities_news_itch_v2_3.product_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.product_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Tick Size Table Id: Quantity Tick Size Table.

pse_pseequities_news_itch_v2_3.quantity_tick_size_table_id = {}

-- Size: Quantity Tick Size Table Id
pse_pseequities_news_itch_v2_3.quantity_tick_size_table_id.size = 4

-- Parse: Quantity Tick Size Table Id
pse_pseequities_news_itch_v2_3.quantity_tick_size_table_id.parse = TvbRange.uint

-- Display: Quantity Tick Size Table Id
pse_pseequities_news_itch_v2_3.quantity_tick_size_table_id.display = function(value)
  return "Quantity Tick Size Table Id: "..value
end

-- Dissect: Quantity Tick Size Table Id
pse_pseequities_news_itch_v2_3.quantity_tick_size_table_id.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.quantity_tick_size_table_id.size
  local range = buffer(offset, length)
  local value = pse_pseequities_news_itch_v2_3.quantity_tick_size_table_id.parse(range)
  local display = pse_pseequities_news_itch_v2_3.quantity_tick_size_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.quantity_tick_size_table_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference: Reference for news item associated object (e.g. a URL, file pathname).

pse_pseequities_news_itch_v2_3.reference = {}

-- Size: Reference
pse_pseequities_news_itch_v2_3.reference.size = function(buffer, offset)
  local maximum = 256
  local terminator = 0
  local length = 0
  while length < maximum and buffer(offset + length, 1):uint() ~= terminator do
    length = length + 1
  end
  -- consume the terminator byte itself when present
  if length < maximum and buffer:len() > offset + length and buffer(offset + length, 1):uint() == terminator then
    length = length + 1
  end

  return length
end

-- Display: Reference
pse_pseequities_news_itch_v2_3.reference.display = function(value)
  -- Check if field has value
  if value == "" then
    return "Reference: No Value"
  end

  return "Reference: "..value
end

-- Dissect: Reference
pse_pseequities_news_itch_v2_3.reference.dissect = function(buffer, offset, packet, parent)
  local maximum = 256
  local terminator = 0
  local length = 0
  while length < maximum and buffer(offset + length, 1):uint() ~= terminator do
    length = length + 1
  end
  -- consume the terminator byte itself when present
  if length < maximum and buffer:len() > offset + length and buffer(offset + length, 1):uint() == terminator then
    length = length + 1
  end

  local range = buffer(offset, length)
  local value = range:string()
  local display = pse_pseequities_news_itch_v2_3.reference.display(value, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.reference, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sec Code: Security code.

pse_pseequities_news_itch_v2_3.sec_code = {}

-- Size: Sec Code
pse_pseequities_news_itch_v2_3.sec_code.size = 12

-- Display: Sec Code
pse_pseequities_news_itch_v2_3.sec_code.display = function(value)
  return "Sec Code: "..value
end

-- Dissect: Sec Code
pse_pseequities_news_itch_v2_3.sec_code.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.sec_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = pse_pseequities_news_itch_v2_3.sec_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.sec_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second: Number of seconds since midnight.

pse_pseequities_news_itch_v2_3.second = {}

-- Size: Second
pse_pseequities_news_itch_v2_3.second.size = 4

-- Parse: Second
pse_pseequities_news_itch_v2_3.second.parse = TvbRange.uint

-- Store: Second
pse_pseequities_news_itch_v2_3.second.current = nil

-- Generated: Second
pse_pseequities_news_itch_v2_3.second.generated = function(value, range, packet, parent)
  local display = pse_pseequities_news_itch_v2_3.second.display(value)
  local second = tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.second, range, value, display)
  tree.set_generated(second)
end

-- Display: Second
pse_pseequities_news_itch_v2_3.second.display = function(value)
  return "Second: "..value
end

-- Dissect: Second
pse_pseequities_news_itch_v2_3.second.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.second.size
  local range = buffer(offset, length)
  local value = pse_pseequities_news_itch_v2_3.second.parse(range)
  local display = pse_pseequities_news_itch_v2_3.second.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.second, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

pse_pseequities_news_itch_v2_3.sequence_number = {}

-- Size: Sequence Number
pse_pseequities_news_itch_v2_3.sequence_number.size = 8

-- Parse: Sequence Number
pse_pseequities_news_itch_v2_3.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
pse_pseequities_news_itch_v2_3.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
pse_pseequities_news_itch_v2_3.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.sequence_number.size
  local range = buffer(offset, length)
  local value = pse_pseequities_news_itch_v2_3.sequence_number.parse(range)
  local display = pse_pseequities_news_itch_v2_3.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

pse_pseequities_news_itch_v2_3.session = {}

-- Size: Session
pse_pseequities_news_itch_v2_3.session.size = 10

-- Display: Session
pse_pseequities_news_itch_v2_3.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
pse_pseequities_news_itch_v2_3.session.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.session.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = pse_pseequities_news_itch_v2_3.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Shares: The number of shares outstanding.

pse_pseequities_news_itch_v2_3.shares = {}

-- Size: Shares
pse_pseequities_news_itch_v2_3.shares.size = 8

-- Parse: Shares
pse_pseequities_news_itch_v2_3.shares.parse = TvbRange.uint64

-- Display: Shares
pse_pseequities_news_itch_v2_3.shares.display = function(value)
  return "Shares: "..value
end

-- Dissect: Shares
pse_pseequities_news_itch_v2_3.shares.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.shares.size
  local range = buffer(offset, length)
  local value = pse_pseequities_news_itch_v2_3.shares.parse(range)
  local display = pse_pseequities_news_itch_v2_3.shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Nanoseconds since last Time Stamp seconds message.

pse_pseequities_news_itch_v2_3.timestamp = {}

-- Size: Timestamp
pse_pseequities_news_itch_v2_3.timestamp.size = 4

-- Parse: Timestamp
pse_pseequities_news_itch_v2_3.timestamp.parse = TvbRange.uint

-- Display: Timestamp
pse_pseequities_news_itch_v2_3.timestamp.display = function(value)
  return "Timestamp: "..value
end

-- Dissect: Timestamp
pse_pseequities_news_itch_v2_3.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.timestamp.size
  local range = buffer(offset, length)
  local value = pse_pseequities_news_itch_v2_3.timestamp.parse(range)
  local display = pse_pseequities_news_itch_v2_3.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Title: News Title.

pse_pseequities_news_itch_v2_3.title = {}

-- Size: Title
pse_pseequities_news_itch_v2_3.title.size = function(buffer, offset)
  local maximum = 81
  local terminator = 0
  local length = 0
  while length < maximum and buffer(offset + length, 1):uint() ~= terminator do
    length = length + 1
  end
  -- consume the terminator byte itself when present
  if length < maximum and buffer:len() > offset + length and buffer(offset + length, 1):uint() == terminator then
    length = length + 1
  end

  return length
end

-- Display: Title
pse_pseequities_news_itch_v2_3.title.display = function(value)
  -- Check if field has value
  if value == "" then
    return "Title: No Value"
  end

  return "Title: "..value
end

-- Dissect: Title
pse_pseequities_news_itch_v2_3.title.dissect = function(buffer, offset, packet, parent)
  local maximum = 81
  local terminator = 0
  local length = 0
  while length < maximum and buffer(offset + length, 1):uint() ~= terminator do
    length = length + 1
  end
  -- consume the terminator byte itself when present
  if length < maximum and buffer:len() > offset + length and buffer(offset + length, 1):uint() == terminator then
    length = length + 1
  end

  local range = buffer(offset, length)
  local value = range:string()
  local display = pse_pseequities_news_itch_v2_3.title.display(value, packet, parent)

  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.title, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Time

pse_pseequities_news_itch_v2_3.event_time = {}

-- Translate: Event Time
pse_pseequities_news_itch_v2_3.event_time.translate = function(timestamp, stored_second)
  return UInt64.new(stored_second) * 1000000000 + timestamp
end

-- Display: Event Time
pse_pseequities_news_itch_v2_3.event_time.display = function(timestamp, stored_second, packet)
  -- Raw display mode
  if pse_pseequities_news_itch_v2_3.timestamp_format == 0 then
    return "Event Time: "..(stored_second * 1000000000 + timestamp)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_second + math.floor(timestamp / 1000000000)
  local fraction = timestamp % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if pse_pseequities_news_itch_v2_3.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = pse_pseequities_news_itch_v2_3.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Event Time: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Event Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Event Time
pse_pseequities_news_itch_v2_3.event_time.composite = function(buffer, offset, stored_second, packet, parent)
  local length = pse_pseequities_news_itch_v2_3.timestamp.size
  local range = buffer(offset, length)
  local timestamp = range:uint()
  local value = pse_pseequities_news_itch_v2_3.event_time.translate(timestamp, stored_second)
  local display = pse_pseequities_news_itch_v2_3.event_time.display(timestamp, stored_second, packet)
  parent = tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.event_time, range, value, display)

  pse_pseequities_news_itch_v2_3.second.generated(stored_second, range, packet, parent)

  display = pse_pseequities_news_itch_v2_3.timestamp.display(timestamp)
  tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.timestamp, range, timestamp, display)

  return offset + length, value
end

-- Dissect: Event Time
pse_pseequities_news_itch_v2_3.event_time.dissect = function(buffer, offset, packet, parent)
  if pse_pseequities_news_itch_v2_3.timestamp_format ~= 0 then
    local stored_second = pse_pseequities_news_itch_v2_3.second.current

    if stored_second ~= nil then
      return pse_pseequities_news_itch_v2_3.event_time.composite(buffer, offset, stored_second, packet, parent)
    end
  end

  return pse_pseequities_news_itch_v2_3.timestamp.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Pse PseEquities News Itch 2.3
-----------------------------------------------------------------------

-- ***********************************************************************
-- News Item Message: News Item message.

pse_pseequities_news_itch_v2_3.news_item_message = {}

-- Calculate size of: News Item Message
pse_pseequities_news_itch_v2_3.news_item_message.size = function(buffer, offset)
  local index = 0

  index = index + pse_pseequities_news_itch_v2_3.timestamp.size

  index = index + pse_pseequities_news_itch_v2_3.orderbook.size

  index = index + pse_pseequities_news_itch_v2_3.news_id.size

  index = index + pse_pseequities_news_itch_v2_3.firm_id.size

  index = index + pse_pseequities_news_itch_v2_3.title.size(buffer, offset + index)

  index = index + pse_pseequities_news_itch_v2_3.reference.size(buffer, offset + index)

  index = index + pse_pseequities_news_itch_v2_3.news_text.size(buffer, offset + index)

  return index
end

-- Display: News Item Message
pse_pseequities_news_itch_v2_3.news_item_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: News Item Message
pse_pseequities_news_itch_v2_3.news_item_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = pse_pseequities_news_itch_v2_3.event_time.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer (record lookup)
  index, orderbook, orderbook_record = pse_pseequities_news_itch_v2_3.orderbook.lookup(buffer, index, packet, parent)

  -- News Id: Integer
  index, news_id = pse_pseequities_news_itch_v2_3.news_id.dissect(buffer, index, packet, parent)

  -- Firm Id: Alpha
  index, firm_id = pse_pseequities_news_itch_v2_3.firm_id.dissect(buffer, index, packet, parent)

  -- Title: Null-Terminated Alpha
  index, title = pse_pseequities_news_itch_v2_3.title.dissect(buffer, index, packet, parent)

  -- Reference: Null-Terminated Alpha
  index, reference = pse_pseequities_news_itch_v2_3.reference.dissect(buffer, index, packet, parent)

  -- News Text: Null-Terminated Alpha
  index, news_text = pse_pseequities_news_itch_v2_3.news_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: News Item Message
pse_pseequities_news_itch_v2_3.news_item_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.news_item_message, buffer(offset, 0))
    local index = pse_pseequities_news_itch_v2_3.news_item_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = pse_pseequities_news_itch_v2_3.news_item_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return pse_pseequities_news_itch_v2_3.news_item_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Orderbook Directory Message: Orderbook Directory Message.

pse_pseequities_news_itch_v2_3.orderbook_directory_message = {}

-- Size: Orderbook Directory Message
pse_pseequities_news_itch_v2_3.orderbook_directory_message.size =
  pse_pseequities_news_itch_v2_3.timestamp.size + 
  pse_pseequities_news_itch_v2_3.orderbook.size + 
  pse_pseequities_news_itch_v2_3.price_type.size + 
  pse_pseequities_news_itch_v2_3.isin.size + 
  pse_pseequities_news_itch_v2_3.sec_code.size + 
  pse_pseequities_news_itch_v2_3.currency.size + 
  pse_pseequities_news_itch_v2_3.group.size + 
  pse_pseequities_news_itch_v2_3.lot_size.size + 
  pse_pseequities_news_itch_v2_3.quantity_tick_size_table_id.size + 
  pse_pseequities_news_itch_v2_3.price_tick_size_table_id.size + 
  pse_pseequities_news_itch_v2_3.price_decimals.size + 
  pse_pseequities_news_itch_v2_3.delisting_date.size + 
  pse_pseequities_news_itch_v2_3.delisting_time.size + 
  pse_pseequities_news_itch_v2_3.instrument_type.size + 
  pse_pseequities_news_itch_v2_3.shares.size + 
  pse_pseequities_news_itch_v2_3.product_code.size

-- Display: Orderbook Directory Message
pse_pseequities_news_itch_v2_3.orderbook_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Orderbook Directory Message
pse_pseequities_news_itch_v2_3.orderbook_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = pse_pseequities_news_itch_v2_3.event_time.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer
  index, orderbook = pse_pseequities_news_itch_v2_3.orderbook.dissect(buffer, index, packet, parent)

  -- Price Type: Alpha
  index, price_type = pse_pseequities_news_itch_v2_3.price_type.dissect(buffer, index, packet, parent)

  -- Isin: Alpha
  index, isin = pse_pseequities_news_itch_v2_3.isin.dissect(buffer, index, packet, parent)

  -- Sec Code: Alpha
  index, sec_code = pse_pseequities_news_itch_v2_3.sec_code.dissect(buffer, index, packet, parent)

  -- Currency: Alpha
  index, currency = pse_pseequities_news_itch_v2_3.currency.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = pse_pseequities_news_itch_v2_3.group.dissect(buffer, index, packet, parent)

  -- Lot Size: Integer
  index, lot_size = pse_pseequities_news_itch_v2_3.lot_size.dissect(buffer, index, packet, parent)

  -- Quantity Tick Size Table Id: Integer
  index, quantity_tick_size_table_id = pse_pseequities_news_itch_v2_3.quantity_tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Price Tick Size Table Id: Integer
  index, price_tick_size_table_id = pse_pseequities_news_itch_v2_3.price_tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Price Decimals: Integer
  index, price_decimals = pse_pseequities_news_itch_v2_3.price_decimals.dissect(buffer, index, packet, parent)

  -- Delisting Date: Integer
  index, delisting_date = pse_pseequities_news_itch_v2_3.delisting_date.dissect(buffer, index, packet, parent)

  -- Delisting Time: Integer
  index, delisting_time = pse_pseequities_news_itch_v2_3.delisting_time.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alpha
  index, instrument_type = pse_pseequities_news_itch_v2_3.instrument_type.dissect(buffer, index, packet, parent)

  -- Shares: Integer
  index, shares = pse_pseequities_news_itch_v2_3.shares.dissect(buffer, index, packet, parent)

  -- Product Code: Alpha
  index, product_code = pse_pseequities_news_itch_v2_3.product_code.dissect(buffer, index, packet, parent)

  -- Cache Orderbook Directory Message record by orderbook
  if show.records and not packet.visited then
    pse_pseequities_news_itch_v2_3.conversation.current.orderbook_directory_message[orderbook] = {
      record_frame = packet.number,
      record_previous = pse_pseequities_news_itch_v2_3.conversation.current.orderbook_directory_message[orderbook],
      orderbook = orderbook,
      sec_code = sec_code,
      price_decimals = price_decimals,
    }
  end

  return index
end

-- Dissect: Orderbook Directory Message
pse_pseequities_news_itch_v2_3.orderbook_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.orderbook_directory_message, buffer(offset, 0))
    local index = pse_pseequities_news_itch_v2_3.orderbook_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = pse_pseequities_news_itch_v2_3.orderbook_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return pse_pseequities_news_itch_v2_3.orderbook_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: System Event Message.

pse_pseequities_news_itch_v2_3.system_event_message = {}

-- Size: System Event Message
pse_pseequities_news_itch_v2_3.system_event_message.size =
  pse_pseequities_news_itch_v2_3.timestamp.size + 
  pse_pseequities_news_itch_v2_3.group.size + 
  pse_pseequities_news_itch_v2_3.event_code.size + 
  pse_pseequities_news_itch_v2_3.orderbook.size

-- Display: System Event Message
pse_pseequities_news_itch_v2_3.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
pse_pseequities_news_itch_v2_3.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = pse_pseequities_news_itch_v2_3.event_time.dissect(buffer, index, packet, parent)

  -- Group: Alpha
  index, group = pse_pseequities_news_itch_v2_3.group.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = pse_pseequities_news_itch_v2_3.event_code.dissect(buffer, index, packet, parent)

  -- Orderbook: Integer (record lookup)
  index, orderbook, orderbook_record = pse_pseequities_news_itch_v2_3.orderbook.lookup(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
pse_pseequities_news_itch_v2_3.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.system_event_message, buffer(offset, 0))
    local index = pse_pseequities_news_itch_v2_3.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = pse_pseequities_news_itch_v2_3.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return pse_pseequities_news_itch_v2_3.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Stamp Seconds Message: Time Stamp - Seconds Message.

pse_pseequities_news_itch_v2_3.time_stamp_seconds_message = {}

-- Size: Time Stamp Seconds Message
pse_pseequities_news_itch_v2_3.time_stamp_seconds_message.size =
  pse_pseequities_news_itch_v2_3.second.size

-- Display: Time Stamp Seconds Message
pse_pseequities_news_itch_v2_3.time_stamp_seconds_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Stamp Seconds Message
pse_pseequities_news_itch_v2_3.time_stamp_seconds_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Second: Integer
  index, second = pse_pseequities_news_itch_v2_3.second.dissect(buffer, index, packet, parent)

  -- Store Second Value
  pse_pseequities_news_itch_v2_3.second.current = second

  if not packet.visited then
    pse_pseequities_news_itch_v2_3.conversation.current.second.last = second
  end

  return index
end

-- Dissect: Time Stamp Seconds Message
pse_pseequities_news_itch_v2_3.time_stamp_seconds_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.time_stamp_seconds_message, buffer(offset, 0))
    local index = pse_pseequities_news_itch_v2_3.time_stamp_seconds_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = pse_pseequities_news_itch_v2_3.time_stamp_seconds_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return pse_pseequities_news_itch_v2_3.time_stamp_seconds_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

pse_pseequities_news_itch_v2_3.payload = {}

-- Dispatch: Payload
pse_pseequities_news_itch_v2_3.payload.dispatch = {
  ["T"] = pse_pseequities_news_itch_v2_3.time_stamp_seconds_message.dissect,
  ["S"] = pse_pseequities_news_itch_v2_3.system_event_message.dissect,
  ["R"] = pse_pseequities_news_itch_v2_3.orderbook_directory_message.dissect,
  ["N"] = pse_pseequities_news_itch_v2_3.news_item_message.dissect,
}

-- Dissect: Payload
pse_pseequities_news_itch_v2_3.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = pse_pseequities_news_itch_v2_3.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

pse_pseequities_news_itch_v2_3.message_header = {}

-- Size: Message Header
pse_pseequities_news_itch_v2_3.message_header.size =
  pse_pseequities_news_itch_v2_3.message_length.size + 
  pse_pseequities_news_itch_v2_3.message_type.size

-- Display: Message Header
pse_pseequities_news_itch_v2_3.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
pse_pseequities_news_itch_v2_3.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = pse_pseequities_news_itch_v2_3.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 4 values
  index, message_type = pse_pseequities_news_itch_v2_3.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
pse_pseequities_news_itch_v2_3.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.message_header, buffer(offset, 0))
    local index = pse_pseequities_news_itch_v2_3.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = pse_pseequities_news_itch_v2_3.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return pse_pseequities_news_itch_v2_3.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

pse_pseequities_news_itch_v2_3.message = {}

-- Read runtime size of: Message
pse_pseequities_news_itch_v2_3.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
pse_pseequities_news_itch_v2_3.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
pse_pseequities_news_itch_v2_3.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and pse_pseequities_news_itch_v2_3.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.message_sequence_number, UInt64.new(pse_pseequities_news_itch_v2_3.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = pse_pseequities_news_itch_v2_3.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 4 branches
  index = pse_pseequities_news_itch_v2_3.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
pse_pseequities_news_itch_v2_3.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = pse_pseequities_news_itch_v2_3.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.message, buffer(offset, 0))
    local current = pse_pseequities_news_itch_v2_3.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = pse_pseequities_news_itch_v2_3.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    pse_pseequities_news_itch_v2_3.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

pse_pseequities_news_itch_v2_3.end_of_session = {}

-- Display: End Of Session
pse_pseequities_news_itch_v2_3.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
pse_pseequities_news_itch_v2_3.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = pse_pseequities_news_itch_v2_3.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

pse_pseequities_news_itch_v2_3.heartbeat = {}

-- Display: Heartbeat
pse_pseequities_news_itch_v2_3.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
pse_pseequities_news_itch_v2_3.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = pse_pseequities_news_itch_v2_3.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

pse_pseequities_news_itch_v2_3.messages = {}

-- Dispatch: Messages
pse_pseequities_news_itch_v2_3.messages.dispatch = {
  [0] = pse_pseequities_news_itch_v2_3.heartbeat.dissect,
  [65535] = pse_pseequities_news_itch_v2_3.end_of_session.dissect,
}

-- Dissect: Messages
pse_pseequities_news_itch_v2_3.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = pse_pseequities_news_itch_v2_3.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 2):uint()

    -- Runtime Size Of: Message
    local size_of_message = message_length + 2

    -- Message: Struct of 2 fields
    offset = pse_pseequities_news_itch_v2_3.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

pse_pseequities_news_itch_v2_3.packet_header = {}

-- Size: Packet Header
pse_pseequities_news_itch_v2_3.packet_header.size =
  pse_pseequities_news_itch_v2_3.session.size + 
  pse_pseequities_news_itch_v2_3.sequence_number.size + 
  pse_pseequities_news_itch_v2_3.message_count.size

-- Display: Packet Header
pse_pseequities_news_itch_v2_3.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
pse_pseequities_news_itch_v2_3.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = pse_pseequities_news_itch_v2_3.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = pse_pseequities_news_itch_v2_3.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = pse_pseequities_news_itch_v2_3.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  pse_pseequities_news_itch_v2_3.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
pse_pseequities_news_itch_v2_3.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_pse_pseequities_news_itch_v2_3.fields.packet_header, buffer(offset, 0))
    local index = pse_pseequities_news_itch_v2_3.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = pse_pseequities_news_itch_v2_3.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return pse_pseequities_news_itch_v2_3.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

pse_pseequities_news_itch_v2_3.packet = {}

-- Verify required size of Udp packet
pse_pseequities_news_itch_v2_3.packet.requiredsize = function(buffer)
  return buffer:len() >= pse_pseequities_news_itch_v2_3.packet_header.size
end

-- Dissect Packet
pse_pseequities_news_itch_v2_3.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = pse_pseequities_news_itch_v2_3.conversation.data(packet)
  if not packet.visited then
    data.second.frames[packet.number] = data.second.last
  end
  pse_pseequities_news_itch_v2_3.second.current = data.second.frames[packet.number]
  pse_pseequities_news_itch_v2_3.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = pse_pseequities_news_itch_v2_3.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = pse_pseequities_news_itch_v2_3.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_pse_pseequities_news_itch_v2_3.init()
  pse_pseequities_news_itch_v2_3.second.current = nil
  pse_pseequities_news_itch_v2_3.conversation.current = nil
  pse_pseequities_news_itch_v2_3.conversation.flows = {}
end

-- Dissector for Pse PseEquities News Itch 2.3
function omi_pse_pseequities_news_itch_v2_3.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_pse_pseequities_news_itch_v2_3.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_pse_pseequities_news_itch_v2_3, buffer(), omi_pse_pseequities_news_itch_v2_3.description, "("..buffer:len().." Bytes)")
  return pse_pseequities_news_itch_v2_3.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Pse PseEquities News Itch 2.3 (Udp)
local function omi_pse_pseequities_news_itch_v2_3_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not pse_pseequities_news_itch_v2_3.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_pse_pseequities_news_itch_v2_3
  omi_pse_pseequities_news_itch_v2_3.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Pse PseEquities News Itch 2.3
omi_pse_pseequities_news_itch_v2_3:register_heuristic("udp", omi_pse_pseequities_news_itch_v2_3_udp_heuristic)

-- Register Pse PseEquities News Itch 2.3 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_pse_pseequities_news_itch_v2_3)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Philippine Stock Exchange
--   Version: 2.3
--   Date: Friday, October 5, 2018
--   Specification: PSE_Equities_Feed_Specification_v2.3.pdf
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
