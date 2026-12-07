-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- BruceAts BruceEquities LastSale Itch 3.3 Protocol
local omi_bruceats_bruceequities_lastsale_itch_v3_3 = Proto("Omi.BruceAts.BruceEquities.LastSale.Itch.v3.3", "BruceAts BruceEquities LastSale Itch 3.3")

-- Protocol table
local bruceats_bruceequities_lastsale_itch_v3_3 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- BruceAts BruceEquities LastSale Itch 3.3 Fields
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.authenticity = ProtoField.new("Authenticity", "bruceats.bruceequities.lastsale.itch.v3.3.authenticity", ftypes.STRING, nil, nil, nil, "Flags whether the issue is treated by the Bruce ATS as a live/production symbol or a test symbol")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.event_code = ProtoField.new("Event Code", "bruceats.bruceequities.lastsale.itch.v3.3.eventcode", ftypes.STRING, nil, nil, nil, "Denotes the type of event for which the message is being generated.")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.market_category = ProtoField.new("Market Category", "bruceats.bruceequities.lastsale.itch.v3.3.marketcategory", ftypes.STRING, nil, nil, nil, "Indicates Listing market for the issue")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.match_id = ProtoField.new("Match Id", "bruceats.bruceequities.lastsale.itch.v3.3.matchid", ftypes.UINT64, nil, nil, nil, "Unique identifier for the trade")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.message_count = ProtoField.new("Message Count", "bruceats.bruceequities.lastsale.itch.v3.3.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.message_length = ProtoField.new("Message Length", "bruceats.bruceequities.lastsale.itch.v3.3.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.message_type = ProtoField.new("Message Type", "bruceats.bruceequities.lastsale.itch.v3.3.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.price = ProtoField.new("Price", "bruceats.bruceequities.lastsale.itch.v3.3.price", ftypes.DOUBLE, nil, nil, nil, "Trade price")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.reg_sho_action = ProtoField.new("Reg Sho Action", "bruceats.bruceequities.lastsale.itch.v3.3.regshoaction", ftypes.STRING, nil, nil, nil, "Denotes the Reg SHO Short Sale Price Test Restriction status for the issue at the time of the message dissemination.")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.round_lot_size = ProtoField.new("Round Lot Size", "bruceats.bruceequities.lastsale.itch.v3.3.roundlotsize", ftypes.UINT32, nil, nil, nil, "Indicates the number of shares that represent a round lot for the issue")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.sequence_number = ProtoField.new("Sequence Number", "bruceats.bruceequities.lastsale.itch.v3.3.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.session = ProtoField.new("Session", "bruceats.bruceequities.lastsale.itch.v3.3.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.size = ProtoField.new("Size", "bruceats.bruceequities.lastsale.itch.v3.3.size", ftypes.UINT32, nil, nil, nil, "Trade size")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.stock = ProtoField.new("Stock", "bruceats.bruceequities.lastsale.itch.v3.3.stock", ftypes.STRING, nil, nil, nil, "The security symbol for the issue, in Nasdaq symbology.")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.stock_locate = ProtoField.new("Stock Locate", "bruceats.bruceequities.lastsale.itch.v3.3.stocklocate", ftypes.UINT16, nil, nil, nil, "Always 0")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.timestamp_utc = ProtoField.new("Timestamp", "bruceats.bruceequities.lastsale.itch.v3.3.timestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time stamp")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.timestamp = ProtoField.new("Timestamp", "bruceats.bruceequities.lastsale.itch.v3.3.timestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time stamp")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.trading_state = ProtoField.new("Trading State", "bruceats.bruceequities.lastsale.itch.v3.3.tradingstate", ftypes.STRING, nil, nil, nil, "The current trading state for the issue.")

-- BruceAts BruceEquities LastSale Itch 3.3 Framing
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.message = ProtoField.new("Message", "bruceats.bruceequities.lastsale.itch.v3.3.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.message_header = ProtoField.new("Message Header", "bruceats.bruceequities.lastsale.itch.v3.3.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.packet = ProtoField.new("Packet", "bruceats.bruceequities.lastsale.itch.v3.3.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.packet_header = ProtoField.new("Packet Header", "bruceats.bruceequities.lastsale.itch.v3.3.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- BruceAts BruceEquities LastSale 3.3 Session Messages
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.end_of_session = ProtoField.new("End Of Session", "bruceats.bruceequities.lastsale.itch.v3.3.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.heartbeat = ProtoField.new("Heartbeat", "bruceats.bruceequities.lastsale.itch.v3.3.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- BruceAts BruceEquities LastSale 3.3 Application Messages
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.reg_sho_short_sale_price_test_restricted_indicator_message = ProtoField.new("Reg Sho Short Sale Price Test Restricted Indicator Message", "bruceats.bruceequities.lastsale.itch.v3.3.regshoshortsalepricetestrestrictedindicatormessage", ftypes.STRING, nil, nil, nil, "For all exchange-listed issues, Bruce ATS relays the Reg SHO Short Sale Price Test Restricted Indicator message when it receives an update from the primary listing exchange.")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.stock_directory_message = ProtoField.new("Stock Directory Message", "bruceats.bruceequities.lastsale.itch.v3.3.stockdirectorymessage", ftypes.STRING, nil, nil, nil, "At the start of each trading session, Bruce ATS disseminates stock directory messages for all active symbols in its trading system.")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.stock_trading_action_message = ProtoField.new("Stock Trading Action Message", "bruceats.bruceequities.lastsale.itch.v3.3.stocktradingactionmessage", ftypes.STRING, nil, nil, nil, "Bruce ATS uses this administrative message to indicate the current trading status of a security to the trading community.")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.system_event_message = ProtoField.new("System Event Message", "bruceats.bruceequities.lastsale.itch.v3.3.systemeventmessage", ftypes.STRING, nil, nil, nil, "The System Event message is used to communicate key market or data feed control events.")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.trade_cancel_message = ProtoField.new("Trade Cancel Message", "bruceats.bruceequities.lastsale.itch.v3.3.tradecancelmessage", ftypes.STRING, nil, nil, nil, "BLS will broadcast a real-time update every time that the system cancels a trade during the trading day.")
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.trade_report_message = ProtoField.new("Trade Report Message", "bruceats.bruceequities.lastsale.itch.v3.3.tradereportmessage", ftypes.STRING, nil, nil, nil, "BLS will broadcast a real-time update every time that the system produces a trade during the trading day.")

-- BruceAts BruceEquities LastSale Itch 3.3 Generated Fields
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.message_index = ProtoField.new("Message Index", "bruceats.bruceequities.lastsale.itch.v3.3.messageindex", ftypes.UINT16)
omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "bruceats.bruceequities.lastsale.itch.v3.3.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- BruceAts BruceEquities LastSale Itch 3.3 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
bruceats_bruceequities_lastsale_itch_v3_3.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- BruceAts BruceEquities LastSale Itch 3.3 Element Dissection Options
show.structs = true
show.headers = true
show.application_messages = true
show.indexes = true
show.sequences = true

-- Register BruceAts BruceEquities LastSale Itch 3.3 Show Options
omi_bruceats_bruceequities_lastsale_itch_v3_3.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_bruceats_bruceequities_lastsale_itch_v3_3.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_bruceats_bruceequities_lastsale_itch_v3_3.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_bruceats_bruceequities_lastsale_itch_v3_3.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_bruceats_bruceequities_lastsale_itch_v3_3.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_bruceats_bruceequities_lastsale_itch_v3_3.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_bruceats_bruceequities_lastsale_itch_v3_3.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_bruceats_bruceequities_lastsale_itch_v3_3.prefs.show_application_messages then
    show.application_messages = omi_bruceats_bruceequities_lastsale_itch_v3_3.prefs.show_application_messages
  end
  if show.headers ~= omi_bruceats_bruceequities_lastsale_itch_v3_3.prefs.show_headers then
    show.headers = omi_bruceats_bruceequities_lastsale_itch_v3_3.prefs.show_headers
  end
  if show.structs ~= omi_bruceats_bruceequities_lastsale_itch_v3_3.prefs.show_structs then
    show.structs = omi_bruceats_bruceequities_lastsale_itch_v3_3.prefs.show_structs
  end
  if show.indexes ~= omi_bruceats_bruceequities_lastsale_itch_v3_3.prefs.show_indexes then
    show.indexes = omi_bruceats_bruceequities_lastsale_itch_v3_3.prefs.show_indexes
  end
  if show.sequences ~= omi_bruceats_bruceequities_lastsale_itch_v3_3.prefs.show_sequences then
    show.sequences = omi_bruceats_bruceequities_lastsale_itch_v3_3.prefs.show_sequences
  end
  if bruceats_bruceequities_lastsale_itch_v3_3.timestamp_format ~= omi_bruceats_bruceequities_lastsale_itch_v3_3.prefs.timestamp_format then
    bruceats_bruceequities_lastsale_itch_v3_3.timestamp_format = omi_bruceats_bruceequities_lastsale_itch_v3_3.prefs.timestamp_format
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


-----------------------------------------------------------------------
-- BruceAts BruceEquities LastSale Itch 3.3 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Authenticity: Flags whether the issue is treated by the Bruce ATS as a live/production symbol or
-- a test symbol

bruceats_bruceequities_lastsale_itch_v3_3.authenticity = {}

-- Size: Authenticity
bruceats_bruceequities_lastsale_itch_v3_3.authenticity.size = 1

-- Parse: Authenticity
bruceats_bruceequities_lastsale_itch_v3_3.authenticity.parse = TvbRange.string

-- Display: Authenticity
bruceats_bruceequities_lastsale_itch_v3_3.authenticity.labels = {
  ["P"] = "Authenticity: Live Production (P)",
  ["T"] = "Authenticity: Test (T)",
}

bruceats_bruceequities_lastsale_itch_v3_3.authenticity.display = function(value)
  return bruceats_bruceequities_lastsale_itch_v3_3.authenticity.labels[value] or "Authenticity: Unknown("..value..")"
end

-- Dissect: Authenticity
bruceats_bruceequities_lastsale_itch_v3_3.authenticity.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_lastsale_itch_v3_3.authenticity.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_lastsale_itch_v3_3.authenticity.parse(range)
  local display = bruceats_bruceequities_lastsale_itch_v3_3.authenticity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.authenticity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: Denotes the type of event for which the message is being generated.

bruceats_bruceequities_lastsale_itch_v3_3.event_code = {}

-- Size: Event Code
bruceats_bruceequities_lastsale_itch_v3_3.event_code.size = 1

-- Parse: Event Code
bruceats_bruceequities_lastsale_itch_v3_3.event_code.parse = TvbRange.string

-- Display: Event Code
bruceats_bruceequities_lastsale_itch_v3_3.event_code.labels = {
  ["O"] = "Event Code: Start Of Transmissions (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Market Hours (Q)",
  ["M"] = "Event Code: End Of Market Hours (M)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Transmissions (C)",
}

bruceats_bruceequities_lastsale_itch_v3_3.event_code.display = function(value)
  return bruceats_bruceequities_lastsale_itch_v3_3.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
bruceats_bruceequities_lastsale_itch_v3_3.event_code.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_lastsale_itch_v3_3.event_code.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_lastsale_itch_v3_3.event_code.parse(range)
  local display = bruceats_bruceequities_lastsale_itch_v3_3.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Category: Indicates Listing market for the issue

bruceats_bruceequities_lastsale_itch_v3_3.market_category = {}

-- Size: Market Category
bruceats_bruceequities_lastsale_itch_v3_3.market_category.size = 1

-- Parse: Market Category
bruceats_bruceequities_lastsale_itch_v3_3.market_category.parse = TvbRange.string

-- Display: Market Category
bruceats_bruceequities_lastsale_itch_v3_3.market_category.display = function(value)
  if value == "A" then
    return "Market Category: Nyse American (A)"
  end
  if value == "N" then
    return "Market Category: Nyse (N)"
  end
  if value == "P" then
    return "Market Category: Nyse Arca (P)"
  end
  if value == "Q" then
    return "Market Category: Nasdaq (Q)"
  end
  if value == "V" then
    return "Market Category: Investors Exchange Llc (V)"
  end
  if value == "Z" then
    return "Market Category: Cboe Bzx (Z)"
  end
  if value == " " then
    return "Market Category: Not Available (<whitespace>)"
  end

  return "Market Category: Unknown("..value..")"
end

-- Dissect: Market Category
bruceats_bruceequities_lastsale_itch_v3_3.market_category.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_lastsale_itch_v3_3.market_category.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_lastsale_itch_v3_3.market_category.parse(range)
  local display = bruceats_bruceequities_lastsale_itch_v3_3.market_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.market_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Id: Unique identifier for the trade

bruceats_bruceequities_lastsale_itch_v3_3.match_id = {}

-- Size: Match Id
bruceats_bruceequities_lastsale_itch_v3_3.match_id.size = 8

-- Parse: Match Id
bruceats_bruceequities_lastsale_itch_v3_3.match_id.parse = TvbRange.uint64

-- Display: Match Id
bruceats_bruceequities_lastsale_itch_v3_3.match_id.display = function(value)
  return "Match Id: "..value
end

-- Dissect: Match Id
bruceats_bruceequities_lastsale_itch_v3_3.match_id.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_lastsale_itch_v3_3.match_id.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_lastsale_itch_v3_3.match_id.parse(range)
  local display = bruceats_bruceequities_lastsale_itch_v3_3.match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.match_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

bruceats_bruceequities_lastsale_itch_v3_3.message_count = {}

-- Size: Message Count
bruceats_bruceequities_lastsale_itch_v3_3.message_count.size = 2

-- Parse: Message Count
bruceats_bruceequities_lastsale_itch_v3_3.message_count.parse = TvbRange.uint

-- Display: Message Count
bruceats_bruceequities_lastsale_itch_v3_3.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
bruceats_bruceequities_lastsale_itch_v3_3.message_count.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_lastsale_itch_v3_3.message_count.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_lastsale_itch_v3_3.message_count.parse(range)
  local display = bruceats_bruceequities_lastsale_itch_v3_3.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

bruceats_bruceequities_lastsale_itch_v3_3.message_length = {}

-- Size: Message Length
bruceats_bruceequities_lastsale_itch_v3_3.message_length.size = 2

-- Parse: Message Length
bruceats_bruceequities_lastsale_itch_v3_3.message_length.parse = TvbRange.uint

-- Display: Message Length
bruceats_bruceequities_lastsale_itch_v3_3.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
bruceats_bruceequities_lastsale_itch_v3_3.message_length.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_lastsale_itch_v3_3.message_length.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_lastsale_itch_v3_3.message_length.parse(range)
  local display = bruceats_bruceequities_lastsale_itch_v3_3.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

bruceats_bruceequities_lastsale_itch_v3_3.message_type = {}

-- Size: Message Type
bruceats_bruceequities_lastsale_itch_v3_3.message_type.size = 1

-- Parse: Message Type
bruceats_bruceequities_lastsale_itch_v3_3.message_type.parse = TvbRange.string

-- Display: Message Type
bruceats_bruceequities_lastsale_itch_v3_3.message_type.labels = {
  ["S"] = "Message Type: System Event Message (S)",
  ["R"] = "Message Type: Stock Directory Message (R)",
  ["H"] = "Message Type: Stock Trading Action Message (H)",
  ["Y"] = "Message Type: Reg Sho Short Sale Price Test Restricted Indicator Message (Y)",
  ["T"] = "Message Type: Trade Report Message (T)",
  ["X"] = "Message Type: Trade Cancel Message (X)",
}

bruceats_bruceequities_lastsale_itch_v3_3.message_type.display = function(value)
  return bruceats_bruceequities_lastsale_itch_v3_3.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
bruceats_bruceequities_lastsale_itch_v3_3.message_type.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_lastsale_itch_v3_3.message_type.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_lastsale_itch_v3_3.message_type.parse(range)
  local display = bruceats_bruceequities_lastsale_itch_v3_3.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Trade price

bruceats_bruceequities_lastsale_itch_v3_3.price = {}

-- Size: Price
bruceats_bruceequities_lastsale_itch_v3_3.price.size = 8

-- Parse: Price
bruceats_bruceequities_lastsale_itch_v3_3.price.parse = TvbRange.uint64

-- Display: Price
bruceats_bruceequities_lastsale_itch_v3_3.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
bruceats_bruceequities_lastsale_itch_v3_3.price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price
bruceats_bruceequities_lastsale_itch_v3_3.price.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_lastsale_itch_v3_3.price.size
  local range = buffer(offset, length)
  local raw = bruceats_bruceequities_lastsale_itch_v3_3.price.parse(range)
  local value = bruceats_bruceequities_lastsale_itch_v3_3.price.translate(raw)
  local display = bruceats_bruceequities_lastsale_itch_v3_3.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reg Sho Action: Denotes the Reg SHO Short Sale Price Test Restriction status for the issue at the
-- time of the message dissemination.

bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_action = {}

-- Size: Reg Sho Action
bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_action.size = 1

-- Parse: Reg Sho Action
bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_action.parse = TvbRange.string

-- Display: Reg Sho Action
bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_action.labels = {
  ["0"] = "Reg Sho Action: No Price Test In Place (0)",
  ["1"] = "Reg Sho Action: Reg Sho Restriction In Effect (1)",
  ["2"] = "Reg Sho Action: Reg Sho Restriction Remains In Effect (2)",
}

bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_action.display = function(value)
  return bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_action.labels[value] or "Reg Sho Action: Unknown("..value..")"
end

-- Dissect: Reg Sho Action
bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_action.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_action.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_action.parse(range)
  local display = bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.reg_sho_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Indicates the number of shares that represent a round lot for the issue

bruceats_bruceequities_lastsale_itch_v3_3.round_lot_size = {}

-- Size: Round Lot Size
bruceats_bruceequities_lastsale_itch_v3_3.round_lot_size.size = 4

-- Parse: Round Lot Size
bruceats_bruceequities_lastsale_itch_v3_3.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
bruceats_bruceequities_lastsale_itch_v3_3.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
bruceats_bruceequities_lastsale_itch_v3_3.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_lastsale_itch_v3_3.round_lot_size.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_lastsale_itch_v3_3.round_lot_size.parse(range)
  local display = bruceats_bruceequities_lastsale_itch_v3_3.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

bruceats_bruceequities_lastsale_itch_v3_3.sequence_number = {}

-- Size: Sequence Number
bruceats_bruceequities_lastsale_itch_v3_3.sequence_number.size = 8

-- Parse: Sequence Number
bruceats_bruceequities_lastsale_itch_v3_3.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
bruceats_bruceequities_lastsale_itch_v3_3.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
bruceats_bruceequities_lastsale_itch_v3_3.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_lastsale_itch_v3_3.sequence_number.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_lastsale_itch_v3_3.sequence_number.parse(range)
  local display = bruceats_bruceequities_lastsale_itch_v3_3.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

bruceats_bruceequities_lastsale_itch_v3_3.session = {}

-- Size: Session
bruceats_bruceequities_lastsale_itch_v3_3.session.size = 10

-- Display: Session
bruceats_bruceequities_lastsale_itch_v3_3.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
bruceats_bruceequities_lastsale_itch_v3_3.session.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_lastsale_itch_v3_3.session.size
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

  local display = bruceats_bruceequities_lastsale_itch_v3_3.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size: Trade size

bruceats_bruceequities_lastsale_itch_v3_3.size = {}

-- Size: Size
bruceats_bruceequities_lastsale_itch_v3_3.size.size = 4

-- Parse: Size
bruceats_bruceequities_lastsale_itch_v3_3.size.parse = TvbRange.uint

-- Display: Size
bruceats_bruceequities_lastsale_itch_v3_3.size.display = function(value)
  return "Size: "..value
end

-- Dissect: Size
bruceats_bruceequities_lastsale_itch_v3_3.size.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_lastsale_itch_v3_3.size.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_lastsale_itch_v3_3.size.parse(range)
  local display = bruceats_bruceequities_lastsale_itch_v3_3.size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock: The security symbol for the issue, in Nasdaq symbology.

bruceats_bruceequities_lastsale_itch_v3_3.stock = {}

-- Size: Stock
bruceats_bruceequities_lastsale_itch_v3_3.stock.size = 8

-- Display: Stock
bruceats_bruceequities_lastsale_itch_v3_3.stock.display = function(value)
  return "Stock: "..value
end

-- Dissect: Stock
bruceats_bruceequities_lastsale_itch_v3_3.stock.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_lastsale_itch_v3_3.stock.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = bruceats_bruceequities_lastsale_itch_v3_3.stock.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.stock, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock Locate: Always 0

bruceats_bruceequities_lastsale_itch_v3_3.stock_locate = {}

-- Size: Stock Locate
bruceats_bruceequities_lastsale_itch_v3_3.stock_locate.size = 2

-- Parse: Stock Locate
bruceats_bruceequities_lastsale_itch_v3_3.stock_locate.parse = TvbRange.uint

-- Display: Stock Locate
bruceats_bruceequities_lastsale_itch_v3_3.stock_locate.display = function(value)
  return "Stock Locate: "..value
end

-- Dissect: Stock Locate
bruceats_bruceequities_lastsale_itch_v3_3.stock_locate.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_lastsale_itch_v3_3.stock_locate.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_lastsale_itch_v3_3.stock_locate.parse(range)
  local display = bruceats_bruceequities_lastsale_itch_v3_3.stock_locate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.stock_locate, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

bruceats_bruceequities_lastsale_itch_v3_3.timestamp = {}

-- Size: Timestamp
bruceats_bruceequities_lastsale_itch_v3_3.timestamp.size = 8

-- Parse: Timestamp
bruceats_bruceequities_lastsale_itch_v3_3.timestamp.parse = TvbRange.uint64

-- Dissect: Timestamp
bruceats_bruceequities_lastsale_itch_v3_3.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_lastsale_itch_v3_3.timestamp.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_lastsale_itch_v3_3.timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.timestamp
  if bruceats_bruceequities_lastsale_itch_v3_3.timestamp_format == 3 then field = omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trading State: The current trading state for the issue.

bruceats_bruceequities_lastsale_itch_v3_3.trading_state = {}

-- Size: Trading State
bruceats_bruceequities_lastsale_itch_v3_3.trading_state.size = 1

-- Parse: Trading State
bruceats_bruceequities_lastsale_itch_v3_3.trading_state.parse = TvbRange.string

-- Display: Trading State
bruceats_bruceequities_lastsale_itch_v3_3.trading_state.labels = {
  ["H"] = "Trading State: Halted (H)",
  ["T"] = "Trading State: Trading (T)",
}

bruceats_bruceequities_lastsale_itch_v3_3.trading_state.display = function(value)
  return bruceats_bruceequities_lastsale_itch_v3_3.trading_state.labels[value] or "Trading State: Unknown("..value..")"
end

-- Dissect: Trading State
bruceats_bruceequities_lastsale_itch_v3_3.trading_state.dissect = function(buffer, offset, packet, parent)
  local length = bruceats_bruceequities_lastsale_itch_v3_3.trading_state.size
  local range = buffer(offset, length)
  local value = bruceats_bruceequities_lastsale_itch_v3_3.trading_state.parse(range)
  local display = bruceats_bruceequities_lastsale_itch_v3_3.trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.trading_state, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect BruceAts BruceEquities LastSale Itch 3.3
-----------------------------------------------------------------------

-- ***********************************************************************
-- Trade Cancel Message: BLS will broadcast a real-time update every time that the system cancels a
-- trade during the trading day.

bruceats_bruceequities_lastsale_itch_v3_3.trade_cancel_message = {}

-- Size: Trade Cancel Message
bruceats_bruceequities_lastsale_itch_v3_3.trade_cancel_message.size =
  bruceats_bruceequities_lastsale_itch_v3_3.stock_locate.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.timestamp.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.stock.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.match_id.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.price.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.size.size

-- Display: Trade Cancel Message
bruceats_bruceequities_lastsale_itch_v3_3.trade_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Message
bruceats_bruceequities_lastsale_itch_v3_3.trade_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = bruceats_bruceequities_lastsale_itch_v3_3.stock_locate.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = bruceats_bruceequities_lastsale_itch_v3_3.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alphanumeric
  index, stock = bruceats_bruceequities_lastsale_itch_v3_3.stock.dissect(buffer, index, packet, parent)

  -- Match Id: Integer
  index, match_id = bruceats_bruceequities_lastsale_itch_v3_3.match_id.dissect(buffer, index, packet, parent)

  -- Price: Price (4)
  index, price = bruceats_bruceequities_lastsale_itch_v3_3.price.dissect(buffer, index, packet, parent)

  -- Size: Integer
  index, size = bruceats_bruceequities_lastsale_itch_v3_3.size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Message
bruceats_bruceequities_lastsale_itch_v3_3.trade_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.trade_cancel_message, buffer(offset, 0))
    local index = bruceats_bruceequities_lastsale_itch_v3_3.trade_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_lastsale_itch_v3_3.trade_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_lastsale_itch_v3_3.trade_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Report Message: BLS will broadcast a real-time update every time that the system produces a
-- trade during the trading day.

bruceats_bruceequities_lastsale_itch_v3_3.trade_report_message = {}

-- Size: Trade Report Message
bruceats_bruceequities_lastsale_itch_v3_3.trade_report_message.size =
  bruceats_bruceequities_lastsale_itch_v3_3.stock_locate.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.timestamp.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.stock.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.match_id.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.price.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.size.size

-- Display: Trade Report Message
bruceats_bruceequities_lastsale_itch_v3_3.trade_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Report Message
bruceats_bruceequities_lastsale_itch_v3_3.trade_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = bruceats_bruceequities_lastsale_itch_v3_3.stock_locate.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = bruceats_bruceequities_lastsale_itch_v3_3.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alphanumeric
  index, stock = bruceats_bruceequities_lastsale_itch_v3_3.stock.dissect(buffer, index, packet, parent)

  -- Match Id: Integer
  index, match_id = bruceats_bruceequities_lastsale_itch_v3_3.match_id.dissect(buffer, index, packet, parent)

  -- Price: Price (4)
  index, price = bruceats_bruceequities_lastsale_itch_v3_3.price.dissect(buffer, index, packet, parent)

  -- Size: Integer
  index, size = bruceats_bruceequities_lastsale_itch_v3_3.size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Report Message
bruceats_bruceequities_lastsale_itch_v3_3.trade_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.trade_report_message, buffer(offset, 0))
    local index = bruceats_bruceequities_lastsale_itch_v3_3.trade_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_lastsale_itch_v3_3.trade_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_lastsale_itch_v3_3.trade_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reg Sho Short Sale Price Test Restricted Indicator Message: For all exchange-listed issues, Bruce
-- ATS relays the Reg SHO Short Sale Price Test Restricted Indicator message when it receives an
-- update from the primary listing exchange.

bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_short_sale_price_test_restricted_indicator_message = {}

-- Size: Reg Sho Short Sale Price Test Restricted Indicator Message
bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_short_sale_price_test_restricted_indicator_message.size =
  bruceats_bruceequities_lastsale_itch_v3_3.stock_locate.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.timestamp.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.stock.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_action.size

-- Display: Reg Sho Short Sale Price Test Restricted Indicator Message
bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_short_sale_price_test_restricted_indicator_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reg Sho Short Sale Price Test Restricted Indicator Message
bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_short_sale_price_test_restricted_indicator_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = bruceats_bruceequities_lastsale_itch_v3_3.stock_locate.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = bruceats_bruceequities_lastsale_itch_v3_3.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alphanumeric
  index, stock = bruceats_bruceequities_lastsale_itch_v3_3.stock.dissect(buffer, index, packet, parent)

  -- Reg Sho Action: Alphanumeric
  index, reg_sho_action = bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reg Sho Short Sale Price Test Restricted Indicator Message
bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_short_sale_price_test_restricted_indicator_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.reg_sho_short_sale_price_test_restricted_indicator_message, buffer(offset, 0))
    local index = bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_short_sale_price_test_restricted_indicator_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_short_sale_price_test_restricted_indicator_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_short_sale_price_test_restricted_indicator_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Trading Action Message: Bruce ATS uses this administrative message to indicate the current
-- trading status of a security to the trading community.

bruceats_bruceequities_lastsale_itch_v3_3.stock_trading_action_message = {}

-- Size: Stock Trading Action Message
bruceats_bruceequities_lastsale_itch_v3_3.stock_trading_action_message.size =
  bruceats_bruceequities_lastsale_itch_v3_3.stock_locate.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.timestamp.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.stock.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.trading_state.size

-- Display: Stock Trading Action Message
bruceats_bruceequities_lastsale_itch_v3_3.stock_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Trading Action Message
bruceats_bruceequities_lastsale_itch_v3_3.stock_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = bruceats_bruceequities_lastsale_itch_v3_3.stock_locate.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = bruceats_bruceequities_lastsale_itch_v3_3.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alphanumeric
  index, stock = bruceats_bruceequities_lastsale_itch_v3_3.stock.dissect(buffer, index, packet, parent)

  -- Trading State: Alphanumeric
  index, trading_state = bruceats_bruceequities_lastsale_itch_v3_3.trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Trading Action Message
bruceats_bruceequities_lastsale_itch_v3_3.stock_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.stock_trading_action_message, buffer(offset, 0))
    local index = bruceats_bruceequities_lastsale_itch_v3_3.stock_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_lastsale_itch_v3_3.stock_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_lastsale_itch_v3_3.stock_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stock Directory Message: At the start of each trading session, Bruce ATS disseminates stock
-- directory messages for all active symbols in its trading system.

bruceats_bruceequities_lastsale_itch_v3_3.stock_directory_message = {}

-- Size: Stock Directory Message
bruceats_bruceequities_lastsale_itch_v3_3.stock_directory_message.size =
  bruceats_bruceequities_lastsale_itch_v3_3.stock_locate.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.timestamp.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.stock.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.market_category.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.round_lot_size.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.authenticity.size

-- Display: Stock Directory Message
bruceats_bruceequities_lastsale_itch_v3_3.stock_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stock Directory Message
bruceats_bruceequities_lastsale_itch_v3_3.stock_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = bruceats_bruceequities_lastsale_itch_v3_3.stock_locate.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = bruceats_bruceequities_lastsale_itch_v3_3.timestamp.dissect(buffer, index, packet, parent)

  -- Stock: Alphanumeric
  index, stock = bruceats_bruceequities_lastsale_itch_v3_3.stock.dissect(buffer, index, packet, parent)

  -- Market Category: Alphanumeric
  index, market_category = bruceats_bruceequities_lastsale_itch_v3_3.market_category.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Integer
  index, round_lot_size = bruceats_bruceequities_lastsale_itch_v3_3.round_lot_size.dissect(buffer, index, packet, parent)

  -- Authenticity: Alphanumeric
  index, authenticity = bruceats_bruceequities_lastsale_itch_v3_3.authenticity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stock Directory Message
bruceats_bruceequities_lastsale_itch_v3_3.stock_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.stock_directory_message, buffer(offset, 0))
    local index = bruceats_bruceequities_lastsale_itch_v3_3.stock_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_lastsale_itch_v3_3.stock_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_lastsale_itch_v3_3.stock_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The System Event message is used to communicate key market or data feed
-- control events.

bruceats_bruceequities_lastsale_itch_v3_3.system_event_message = {}

-- Size: System Event Message
bruceats_bruceequities_lastsale_itch_v3_3.system_event_message.size =
  bruceats_bruceequities_lastsale_itch_v3_3.stock_locate.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.timestamp.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.event_code.size

-- Display: System Event Message
bruceats_bruceequities_lastsale_itch_v3_3.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
bruceats_bruceequities_lastsale_itch_v3_3.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stock Locate: Integer
  index, stock_locate = bruceats_bruceequities_lastsale_itch_v3_3.stock_locate.dissect(buffer, index, packet, parent)

  -- Timestamp: Timestamp
  index, timestamp = bruceats_bruceequities_lastsale_itch_v3_3.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alphanumeric
  index, event_code = bruceats_bruceequities_lastsale_itch_v3_3.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
bruceats_bruceequities_lastsale_itch_v3_3.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.system_event_message, buffer(offset, 0))
    local index = bruceats_bruceequities_lastsale_itch_v3_3.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_lastsale_itch_v3_3.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_lastsale_itch_v3_3.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

bruceats_bruceequities_lastsale_itch_v3_3.payload = {}

-- Dispatch: Payload
bruceats_bruceequities_lastsale_itch_v3_3.payload.dispatch = {
  ["S"] = bruceats_bruceequities_lastsale_itch_v3_3.system_event_message.dissect,
  ["R"] = bruceats_bruceequities_lastsale_itch_v3_3.stock_directory_message.dissect,
  ["H"] = bruceats_bruceequities_lastsale_itch_v3_3.stock_trading_action_message.dissect,
  ["Y"] = bruceats_bruceequities_lastsale_itch_v3_3.reg_sho_short_sale_price_test_restricted_indicator_message.dissect,
  ["T"] = bruceats_bruceequities_lastsale_itch_v3_3.trade_report_message.dissect,
  ["X"] = bruceats_bruceequities_lastsale_itch_v3_3.trade_cancel_message.dissect,
}

-- Dissect: Payload
bruceats_bruceequities_lastsale_itch_v3_3.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = bruceats_bruceequities_lastsale_itch_v3_3.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

bruceats_bruceequities_lastsale_itch_v3_3.message_header = {}

-- Size: Message Header
bruceats_bruceequities_lastsale_itch_v3_3.message_header.size =
  bruceats_bruceequities_lastsale_itch_v3_3.message_length.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.message_type.size

-- Display: Message Header
bruceats_bruceequities_lastsale_itch_v3_3.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
bruceats_bruceequities_lastsale_itch_v3_3.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = bruceats_bruceequities_lastsale_itch_v3_3.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 6 values
  index, message_type = bruceats_bruceequities_lastsale_itch_v3_3.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
bruceats_bruceequities_lastsale_itch_v3_3.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.message_header, buffer(offset, 0))
    local index = bruceats_bruceequities_lastsale_itch_v3_3.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_lastsale_itch_v3_3.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_lastsale_itch_v3_3.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

bruceats_bruceequities_lastsale_itch_v3_3.message = {}

-- Read runtime size of: Message
bruceats_bruceequities_lastsale_itch_v3_3.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
bruceats_bruceequities_lastsale_itch_v3_3.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
bruceats_bruceequities_lastsale_itch_v3_3.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and bruceats_bruceequities_lastsale_itch_v3_3.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.message_sequence_number, UInt64.new(bruceats_bruceequities_lastsale_itch_v3_3.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = bruceats_bruceequities_lastsale_itch_v3_3.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 6 branches
  index = bruceats_bruceequities_lastsale_itch_v3_3.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
bruceats_bruceequities_lastsale_itch_v3_3.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = bruceats_bruceequities_lastsale_itch_v3_3.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.message, buffer(offset, 0))
    local current = bruceats_bruceequities_lastsale_itch_v3_3.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = bruceats_bruceequities_lastsale_itch_v3_3.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    bruceats_bruceequities_lastsale_itch_v3_3.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

bruceats_bruceequities_lastsale_itch_v3_3.end_of_session = {}

-- Display: End Of Session
bruceats_bruceequities_lastsale_itch_v3_3.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
bruceats_bruceequities_lastsale_itch_v3_3.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = bruceats_bruceequities_lastsale_itch_v3_3.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

bruceats_bruceequities_lastsale_itch_v3_3.heartbeat = {}

-- Display: Heartbeat
bruceats_bruceequities_lastsale_itch_v3_3.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
bruceats_bruceequities_lastsale_itch_v3_3.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = bruceats_bruceequities_lastsale_itch_v3_3.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

bruceats_bruceequities_lastsale_itch_v3_3.messages = {}

-- Dispatch: Messages
bruceats_bruceequities_lastsale_itch_v3_3.messages.dispatch = {
  [0] = bruceats_bruceequities_lastsale_itch_v3_3.heartbeat.dissect,
  [65535] = bruceats_bruceequities_lastsale_itch_v3_3.end_of_session.dissect,
}

-- Dissect: Messages
bruceats_bruceequities_lastsale_itch_v3_3.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = bruceats_bruceequities_lastsale_itch_v3_3.messages.dispatch[message_count]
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
    offset = bruceats_bruceequities_lastsale_itch_v3_3.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

bruceats_bruceequities_lastsale_itch_v3_3.packet_header = {}

-- Size: Packet Header
bruceats_bruceequities_lastsale_itch_v3_3.packet_header.size =
  bruceats_bruceequities_lastsale_itch_v3_3.session.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.sequence_number.size + 
  bruceats_bruceequities_lastsale_itch_v3_3.message_count.size

-- Display: Packet Header
bruceats_bruceequities_lastsale_itch_v3_3.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
bruceats_bruceequities_lastsale_itch_v3_3.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = bruceats_bruceequities_lastsale_itch_v3_3.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = bruceats_bruceequities_lastsale_itch_v3_3.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = bruceats_bruceequities_lastsale_itch_v3_3.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  bruceats_bruceequities_lastsale_itch_v3_3.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
bruceats_bruceequities_lastsale_itch_v3_3.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3.fields.packet_header, buffer(offset, 0))
    local index = bruceats_bruceequities_lastsale_itch_v3_3.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bruceats_bruceequities_lastsale_itch_v3_3.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bruceats_bruceequities_lastsale_itch_v3_3.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

bruceats_bruceequities_lastsale_itch_v3_3.packet = {}

-- Verify required size of Udp packet
bruceats_bruceequities_lastsale_itch_v3_3.packet.requiredsize = function(buffer)
  return buffer:len() >= bruceats_bruceequities_lastsale_itch_v3_3.packet_header.size
end

-- Dissect Packet
bruceats_bruceequities_lastsale_itch_v3_3.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = bruceats_bruceequities_lastsale_itch_v3_3.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = bruceats_bruceequities_lastsale_itch_v3_3.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_bruceats_bruceequities_lastsale_itch_v3_3.init()
end

-- Dissector for BruceAts BruceEquities LastSale Itch 3.3
function omi_bruceats_bruceequities_lastsale_itch_v3_3.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_bruceats_bruceequities_lastsale_itch_v3_3.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_bruceats_bruceequities_lastsale_itch_v3_3, buffer(), omi_bruceats_bruceequities_lastsale_itch_v3_3.description, "("..buffer:len().." Bytes)")
  return bruceats_bruceequities_lastsale_itch_v3_3.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for BruceAts BruceEquities LastSale Itch 3.3 (Udp)
local function omi_bruceats_bruceequities_lastsale_itch_v3_3_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not bruceats_bruceequities_lastsale_itch_v3_3.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_bruceats_bruceequities_lastsale_itch_v3_3
  omi_bruceats_bruceequities_lastsale_itch_v3_3.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for BruceAts BruceEquities LastSale Itch 3.3
omi_bruceats_bruceequities_lastsale_itch_v3_3:register_heuristic("udp", omi_bruceats_bruceequities_lastsale_itch_v3_3_udp_heuristic)

-- Register BruceAts BruceEquities LastSale Itch 3.3 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_bruceats_bruceequities_lastsale_itch_v3_3)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Bruce ATS
--   Version: 3.3
--   Date: Tuesday, August 11, 2026
--   Specification: Bruce ATS BLS Specification v3.3.pdf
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
